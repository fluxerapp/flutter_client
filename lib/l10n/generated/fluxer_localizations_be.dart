// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class FluxerLocalizationsBe extends FluxerLocalizations {
  FluxerLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get chatJumpToPresent => 'Перайсці да апошніх паведамленняў';

  @override
  String get chatViewingOlderMessages =>
      'Вы праглядаеце старэйшыя паведамленні';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Перайсці да першага непрачытанага паведамлення';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Пазначыць як прачытанае';

  @override
  String get chatNewMessagesBarMarkRead => 'Пазначыць прачытаным';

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

    return '$unreadCountString+ новых паведамленняў з $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount новага паведамлення',
      many: '$unreadCount новых паведамленняў',
      few: '$unreadCount новыя паведамленні',
      one: '$unreadCount новае паведамленне',
    );
    return '$_temp0 з $compactTime';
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

    return '$unreadCountString+ новых з $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount новага',
      many: '$unreadCount новых',
      few: '$unreadCount новыя',
      one: '$unreadCount новае',
    );
    return '$_temp0 з $shortTime';
  }

  @override
  String get reconnectingBody =>
      'З экзэмплярам штосьці не так.\nХутка ўсё выправіцца!';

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
  String get gatewayReconnectingToast => 'Паўторнае падключэнне…';

  @override
  String get gatewayReconnectTryAgain => 'Паспрабаваць яшчэ раз';

  @override
  String get gatewayConnectedToast => 'Падключана';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Вы не ў сетцы. Fluxer падключыцца зноў, калі з’явіцца сетка.';

  @override
  String get sessionExpiredToast =>
      'Тэрмін дзеяння вашага сеанса скончыўся. Увайдзіце зноў.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Ваш уліковы запіс будзе выдалены $date. Калі ўвайсці да гэтай даты, выдаленне будзе скасавана.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Ваш уліковы запіс запланаваны на выдаленне. Калі ўвайсці да даты выдалення, яно будзе скасавана.';

  @override
  String get accountDeletionImmediateNotice =>
      'Мы выдаляем ваш уліковы запіс прама цяпер. Калі ў вашага ўліковага запісу ёсць адрас электроннай пошты, мы напішам вам, калі ўсё будзе завершана.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Мы выдаляем ваш уліковы запіс прама цяпер.';

  @override
  String get accountDisabledNotice =>
      'Ваш уліковы запіс адключаны. Увайдзіце зноў, калі захочаце ім карыстацца.';

  @override
  String splashStartupFailed(String error) {
    return 'Не ўдалося запусціць: $error';
  }

  @override
  String get retry => 'Паўтарыць';

  @override
  String get splashConnectionLost => 'Злучэнне страчана';

  @override
  String get splashViewOnStatusPage => 'Паглядзець на старонцы стану';

  @override
  String get splashConnectionIssuesPrompt => 'Праблемы са злучэннем?';

  @override
  String get splashStatusPageLink => 'Старонка стану';

  @override
  String get splashReadIncident => 'Прачытаць пра інцыдэнт';

  @override
  String get splashIncidentHistory => 'Гісторыя інцыдэнтаў';

  @override
  String get nagbarLearnMore => 'Даведацца больш';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Тэхнічнае абслугоўванне запланавана на $localizedTime. Чаканая працягласць: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Ідзе тэхнічнае абслугоўванне. Чаканая працягласць: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Тэхнічнае абслугоўванне завершана.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Прывітанне, $displayName! Замацуйце за сабой уліковы запіс, каб не страціць доступ.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Прывітанне, $displayName! Пацвердзіце, калі ласка, свой адрас электроннай пошты.';
  }

  @override
  String get verificationResendEmail => 'Адправіць ліст паўторна';

  @override
  String get verificationEmailSent =>
      'Ліст для пацвярджэння адпраўлены. Праверце паштовую скрыню.';

  @override
  String get verificationEmailRateLimited =>
      'Вы запыталі занадта шмат лістоў для пацвярджэння. Пачакайце крыху і паспрабуйце яшчэ раз.';

  @override
  String get nagbarOpenSettings => 'Адкрыць налады';

  @override
  String get systemPermissionSettingsTitle => 'Уключыце дазвол';

  @override
  String get systemPermissionSettingsOpenSettings => 'Адкрыць налады';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'У $productName няма доступу да вашага мікрафона. Яго можна ўключыць у наладах прыватнасці прылады.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'У $productName няма доступу да вашай камеры. Яго можна ўключыць у наладах прыватнасці прылады.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'У $productName няма доступу да вашай фотатэкі. Яго можна ўключыць у наладах прыватнасці прылады.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'У $productName няма дазволу адпраўляць апавяшчэнні. Яго можна ўключыць у наладах прылады.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Не ўдалося працягнуць вашу падпіску, але доступ да пераваг $productName у вас застаецца да $graceDate. Дзейнічайце зараз, інакш вы страціце ўсе перавагі.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Не ўдалося працягнуць вашу падпіску $productName. Перавагі $productName застаюцца ў вас да $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Тэрмін вашай падпіскі $productName скончыўся. Аднавіце яе зараз, каб захаваць перавагі.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Тэрмін вашай падпіскі $productName скончыўся.';
  }

  @override
  String get nagbarManageSubscription => 'Кіраваць падпіскай';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Сардэчна запрашаем у $productFullName. Азнаёмцеся з перавагамі $productName і кіруйце падпіскай.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Паглядзець функцыі $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'У вашым інвентары падарункаў чакае новы падарункавы код.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Новыя падарункавыя коды ў вашым інвентары падарункаў: $count.';
  }

  @override
  String get nagbarViewGiftInventory => 'Паглядзець інвентар падарункаў';

  @override
  String get nagbarVisionaryMfa =>
      'Уключыце двухфактарную аўтэнтыфікацыю, каб абараніць свой уліковы запіс Visionary.';

  @override
  String get nagbarEnableMfa => 'Уключыць 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Мадэрацыя ў $communityName патрабуе двухфактарнай аўтэнтыфікацыі. Уключыце 2FA, каб выганяць, баніць, даваць тайм-аўт або выдаляць паведамленні тут.';
  }

  @override
  String get nagbarPushNotification =>
      'Уключыце апавяшчэнні, каб не прапускаць паведамленні і згадванні.';

  @override
  String get nagbarEnableNotifications => 'Уключыць апавяшчэнні';

  @override
  String get email => 'Электронная пошта';

  @override
  String get emailInvalid => 'Увядзіце правільны адрас электроннай пошты.';

  @override
  String get password => 'Пароль';

  @override
  String get forgotPassword => 'Забылі пароль?';

  @override
  String get logIn => 'Увайсці';

  @override
  String get logInWithPasskey => 'Увайсці з ключом доступу';

  @override
  String get signInWithBrowser => 'Увайсці праз браўзер';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Каб выкарыстоўваць ключ доступу на гэтым экзэмпляры, увайдзіце праз браўзер.';

  @override
  String get browserSignInFailed =>
      'Не ўдалося ўвайсці праз браўзер. Паспрабуйце яшчэ раз.';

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
          'Уваходзячы, вы згаджаецеся з <terms>Умовамі выкарыстання</terms> і <privacy>Палітыкай прыватнасці</privacy>.',
      'terms':
          'Уваходзячы, вы згаджаецеся з <terms>Умовамі выкарыстання</terms>.',
      'other':
          'Уваходзячы, вы згаджаецеся з <privacy>Палітыкай прыватнасці</privacy>.',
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
    return 'Працягнуць праз $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Увайдзіце праз сістэму адзінага ўваходу вашай арганізацыі.';

  @override
  String get failedToStartSso => 'Не ўдалося запусціць SSO';

  @override
  String get ssoCancelled => 'Уваход праз SSO скасаваны';

  @override
  String preferSso(String provider) {
    return 'Хочаце ўвайсці праз SSO? Працягніце праз $provider.';
  }

  @override
  String get needAccountPrompt => 'Няма ўліковага запісу? ';

  @override
  String get register => 'Зарэгістравацца';

  @override
  String loginHeading(String productName) {
    return 'Увайсці ў $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'Упершыню ў $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Стварыць уліковы запіс';

  @override
  String get orDivider => 'АБО';

  @override
  String get cancel => 'Скасаваць';

  @override
  String get ipAuthCheckEmail => 'Праверце электронную пошту';

  @override
  String ipAuthDescription(String email) {
    return 'Мы адправілі на электронную пошту спасылку для аўтарызацыі гэтага ўваходу. Адкрыйце паштовую скрыню $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Злучэнне страчана';

  @override
  String get ipAuthConnectionLostDescription =>
      'Падчас чакання аўтарызацыі злучэнне страцілася. Паспрабуйце яшчэ раз.';

  @override
  String get ipAuthLinkExpired =>
      'Тэрмін дзеяння спасылкі для ўваходу скончыўся';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Тэрмін дзеяння гэтай спасылкі для аўтарызацыі скончыўся. Увайдзіце зноў.';

  @override
  String get ipAuthResendEmail => 'Адправіць ліст паўторна';

  @override
  String get ipAuthResent => 'Адпраўлена паўторна';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds с';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далей';

  @override
  String get create => 'Стварыць';

  @override
  String get mfaTitle => 'Двухфактарная аўтэнтыфікацыя';

  @override
  String get mfaChooseMethod => 'Выберыце спосаб праверкі';

  @override
  String get mfaMethodTotp => 'Праграма-аўтэнтыфікатар';

  @override
  String get mfaMethodWebauthn => 'Ключ бяспекі / ключ доступу';

  @override
  String get mfaTotpDescription =>
      'Увядзіце 6-значны код з праграмы-аўтэнтыфікатара або адзін з рэзервовых кодаў.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Выкарыстаць іншы спосаб';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключы доступу з гэтага экзэмпляра не працуюць у гэтай праграме, а іншых спосабаў праверкі ў вашым уліковым запісе няма. Увайдзіце праз браўзер.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Выкарыстаць ключ бяспекі / ключ доступу';

  @override
  String get mfaUseBackupCode => 'Выкарыстаць рэзервовы код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Выкарыстаць код з праграмы-аўтэнтыфікатара';

  @override
  String get accountSelectorTitle => 'Выберыце ўліковы запіс';

  @override
  String get accountSelectorDescription =>
      'Выберыце ўліковы запіс, каб працягнуць, або дадайце іншы.';

  @override
  String get accountAdd => 'Дадаць уліковы запіс';

  @override
  String get accountRemoveDescription =>
      'Захаваны сеанс гэтага ўліковага запісу будзе выдалены.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Выйсці з уліковага запісу $identifier?';
  }

  @override
  String get accountExpired => 'Тэрмін дзеяння скончыўся';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Тэрмін дзеяння сеанса $name скончыўся. Увайдзіце зноў.';
  }

  @override
  String get accountManageTitle => 'Кіраваць уліковымі запісамі';

  @override
  String get accountSwitchFailed =>
      'Не ўдалося пераключыць уліковы запіс. Паспрабуйце яшчэ раз.';

  @override
  String get profileTabMenuSwitchAccounts => 'Пераключыць уліковы запіс';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Задаць статус';

  @override
  String get statusOnlineStatusSection => 'Сеткавы статус';

  @override
  String get statusOnline => 'У сетцы';

  @override
  String get statusIdle => 'Неактыўны';

  @override
  String get statusDnd => 'Не турбаваць';

  @override
  String get statusInvisible => 'Нябачны';

  @override
  String get statusOffline => 'Не ў сетцы';

  @override
  String get statusUntilIChangeIt => 'Пакуль я не змяню';

  @override
  String get statusDontClear => 'Не ачышчаць';

  @override
  String get statusFor10Seconds => 'На 10 секунд';

  @override
  String get statusClearAfter10Seconds => '10 секунд';

  @override
  String get statusClearAfter15Minutes => '15 хвілін';

  @override
  String get statusClearAfter30Minutes => '30 хвілін';

  @override
  String get statusClearAfter1Hour => '1 гадзіна';

  @override
  String get statusClearAfter3Hours => '3 гадзіны';

  @override
  String get statusClearAfter4Hours => '4 гадзіны';

  @override
  String get statusClearAfter8Hours => '8 гадзін';

  @override
  String get statusClearAfter24Hours => '24 гадзіны';

  @override
  String get statusClearAfter3Days => '3 дні';

  @override
  String get statusDndDescription =>
      'Вы не будзеце атрымліваць апавяшчэнні на камп’ютары';

  @override
  String get statusInvisibleDescription => 'Для іншых вы будзеце не ў сетцы';

  @override
  String get customStatusSetTitle => 'Задаць уласны статус';

  @override
  String get customStatusCurrentHint => 'Уласны статус';

  @override
  String get customStatusClear => 'Ачысціць уласны статус';

  @override
  String get customStatusPlaceholder => 'Што адбываецца?';

  @override
  String get customStatusChooseEmoji => 'Выберыце эмодзі';

  @override
  String get customStatusClearAfter => 'Ачысціць праз';

  @override
  String get customStatusSave => 'Захаваць';

  @override
  String get accountActive => 'Актыўны ўліковы запіс';

  @override
  String get signOut => 'Выйсці';

  @override
  String get suspendedTemporaryTitle => 'Дзеянне ўліковага запісу прыпынена';

  @override
  String get suspendedBannedTitle => 'Уліковы запіс забанены';

  @override
  String get suspendedClosedTitle => 'Уліковы запіс закрыты';

  @override
  String get suspendedWhatHappened => 'Што адбылося';

  @override
  String get suspendedWhy => 'Чаму';

  @override
  String get suspendedHowWeDecided => 'Як мы прымалі рашэнне';

  @override
  String get suspendedHowToAppeal => 'Як абскардзіць';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Заўвага нашай каманды: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID рашэння: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правіла: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Калі вы лічыце, што мы памыліліся, напішыце на $email і ўкажыце сваё імя карыстальніка.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Калі вы лічыце, што мы памыліліся, напішыце на $email да $deadline. Укажыце ID рашэння і сваё імя карыстальніка. Апеляцыі бясплатныя, і кожную з іх разглядае чалавек.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Калі вы лічыце, што мы памыліліся, напішыце на $email да $deadline. Па магчымасці пішыце з адраса электроннай пошты вашага ўліковага запісу і ўкажыце ID рашэння. Апеляцыі бясплатныя, і кожную з іх разглядае чалавек.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Каб папрасіць нас выдаліць ваш уліковы запіс і даныя, напішыце на $email з адраса вашага ўліковага запісу.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Каб папрасіць нас выдаліць ваш уліковы запіс і даныя, напішыце на $email і ўкажыце сваё імя карыстальніка.';
  }

  @override
  String get suspendedBackToLogin => 'Назад да ўваходу';

  @override
  String get forgotPasswordTitle => 'Забылі пароль?';

  @override
  String get forgotPasswordDescription =>
      'Увядзіце свой адрас электроннай пошты, і мы адправім вам спасылку для скіду пароля.';

  @override
  String get forgotPasswordSubmit => 'Адправіць спасылку для скіду';

  @override
  String get forgotPasswordSentTitle => 'Праверце электронную пошту';

  @override
  String get forgotPasswordSentDescription =>
      'Мы адправілі інструкцыі па скідзе пароля на ваш адрас электроннай пошты. Праверце паштовую скрыню і перайдзіце па спасылцы, каб скінуць пароль.';

  @override
  String get forgotPasswordBackToLogin => 'Вярнуцца да ўваходу';

  @override
  String get resetPasswordTitle => 'Задаць новы пароль';

  @override
  String get resetPasswordDescription =>
      'Увядзіце новы пароль ніжэй, каб завяршыць скід.';

  @override
  String get resetPasswordNewPassword => 'Новы пароль';

  @override
  String get resetPasswordConfirm => 'Пацвердзіце новы пароль';

  @override
  String get resetPasswordSubmit => 'Скінуць пароль';

  @override
  String get resetPasswordMismatch => 'Паролі не супадаюць.';

  @override
  String get recoverAccountTitle => 'Аднавіце ўліковы запіс';

  @override
  String get recoverAccountDescription =>
      'Увядзіце імя карыстальніка і ключ аднаўлення з набору для аднаўлення, а потым задайце новы пароль.';

  @override
  String get recoverAccountNoKit =>
      'Няма набору для аднаўлення? Папрасіце адміністратара гэтага экзэмпляра даслаць спасылку для скіду пароля.';

  @override
  String get recoveryKitTitle => 'Ваш набор для аднаўлення';

  @override
  String get recoveryKitCreatedDescription =>
      'Калі вы забудзеце пароль, гэты набор будзе адзіным спосабам вярнуць доступ да ўліковага запісу. Захоўвайце яго ў надзейным месцы, напрыклад у менеджары пароляў або ў надрукаваным выглядзе.';

  @override
  String get recoveryKitReplacedDescription =>
      'Ваш стары набор для аднаўлення больш не дзейнічае. Захоўвайце гэты новы ў надзейным месцы.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Ваш пароль скінуты. Ваш стары набор для аднаўлення больш не дзейнічае. Захоўвайце гэты новы ў надзейным месцы.';

  @override
  String get recoveryKitWarning =>
      'Кожны, хто мае гэты ключ, можа скінуць ваш пароль. Ніколі нікому яго не перадавайце.';

  @override
  String get recoveryKitKeyLabel => 'Ключ аднаўлення';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Набор для аднаўлення $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Захоўвайце гэту старонку ў надзейным месцы. Калі вы забудзеце пароль, з яе дапамогай можна будзе вярнуць доступ да ўліковага запісу. Любы, у каго ёсць гэты ключ аднаўлення, можа скінуць ваш пароль, таму нікому яго не паказвайце.';

  @override
  String get recoveryKitInstanceLabel => 'Экзэмпляр';

  @override
  String get recoveryKitCreatedAtLabel => 'Створана';

  @override
  String get recoveryKitQrCaption =>
      'Адсканіруйце, каб адкрыць старонку аднаўлення з ужо запоўненымі звесткамі.';

  @override
  String get recoveryKitStepsTitle => 'Як аднавіць уліковы запіс';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Перайдзіце па адрасе $recoverUrl або адсканіруйце QR-код.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Увядзіце сваё імя карыстальніка і гэты ключ аднаўлення.';

  @override
  String get recoveryKitStepPassword =>
      'Прыдумайце новы пароль. Вы атрымаеце новы набор для аднаўлення, а гэты перастане працаваць.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Рэзервовыя коды двухфактарнай аўтэнтыфікацыі';

  @override
  String get recoveryKitBackupCodesNote =>
      'Кожны код можна выкарыстаць адзін раз замест праграмы-аўтэнтыфікатара.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не ўдалося загрузіць рэзервовыя коды.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Дадаць мае рэзервовыя коды двухфактарнай аўтэнтыфікацыі ў захаваную выяву';

  @override
  String get recoveryKitCopy => 'Скапіяваць';

  @override
  String get recoveryKitCopied => 'Ключ аднаўлення скапіяваны';

  @override
  String get recoveryKitSaveImage => 'Захаваць выяву';

  @override
  String get recoveryKitSaved => 'Набор для аднаўлення захаваны';

  @override
  String get recoveryKitSavedToPhotos =>
      'Набор для аднаўлення захаваны ў «Фота»';

  @override
  String get recoveryKitSaveFailed =>
      'Не ўдалося захаваць набор для аднаўлення. Паспрабуйце яшчэ раз або скапіюйце ключ.';

  @override
  String get recoveryKitAcknowledge =>
      'Мой набор для аднаўлення захаваны ў надзейным месцы';

  @override
  String get recoveryKitCreateFailed =>
      'Не ўдалося стварыць ваш набор для аднаўлення. Яго можна стварыць пазней у наладах уліковага запісу.';

  @override
  String get recoveryKitSectionTitle => 'Набор для аднаўлення';

  @override
  String get recoveryKitSectionDescription =>
      'Дазваляе скінуць пароль, калі вы яго забудзеце.';

  @override
  String get recoveryKitNone => 'У вас пакуль няма набору для аднаўлення';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Створаны $time';
  }

  @override
  String get recoveryKitCreate => 'Стварыць набор для аднаўлення';

  @override
  String get recoveryKitCreateNew => 'Стварыць новы набор';

  @override
  String get recoveryKitReplaceTitle => 'Стварыць новы набор для аднаўлення?';

  @override
  String get recoveryKitReplaceDescription =>
      'Ваш цяперашні набор перастане дзейнічаць, як толькі будзе створаны новы.';

  @override
  String get recoveryKitReminderTitle => 'Захавайце набор для аднаўлення';

  @override
  String get recoveryKitReminderBody =>
      'У вашага ўліковага запісу няма адраса электроннай пошты. Калі вы забудзеце пароль, вярнуць доступ можна будзе толькі з набору для аднаўлення. Гэта зойме ўсяго хвіліну.';

  @override
  String get registerUsernameSignInHint =>
      'Вы ўваходзіце з гэтым імем карыстальніка. Выберыце такое, якое запомніце.';

  @override
  String get registerUsernameTaken => 'Гэта імя карыстальніка ўжо занятае';

  @override
  String get registerUsernameAvailable => 'Гэта імя карыстальніка вольнае';

  @override
  String get claimAccountUsernameDescription =>
      'Замацуйце за сабой уліковы запіс, выбраўшы імя карыстальніка і пароль. З імі вы будзеце ўваходзіць, таму выберыце такія, якія запомніце.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Ваш уліковы запіс яшчэ не замацаваны. Без імені карыстальніка і пароля вы не зможаце ўваходзіць з іншых прылад і можаце страціць доступ да ўліковага запісу. Замацуйце яго за сабой зараз, каб абараніць.';

  @override
  String get registerTitle => 'Стварыць уліковы запіс';

  @override
  String get registerDisplayName => 'Бачнае імя (неабавязкова)';

  @override
  String get registerDisplayNameHint => 'Як вас называць?';

  @override
  String get registerUsername => 'Імя карыстальніка (неабавязкова)';

  @override
  String get registerUsernameHint =>
      'Пакіньце пустым, каб атрымаць выпадковае імя карыстальніка';

  @override
  String get registerUsernameTagHint =>
      'Для ўнікальнасці аўтаматычна дададзецца 4-значны тэг';

  @override
  String get registerDateOfBirth => 'Дата нараджэння';

  @override
  String get registerDateOfBirthDone => 'Гатова';

  @override
  String get registerDateOfBirthNotSet => 'Не зададзены';

  @override
  String get registerMonth => 'Месяц';

  @override
  String get registerDay => 'Дзень';

  @override
  String get registerYear => 'Год';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Я згаджаюся з <terms>Умовамі выкарыстання</terms> і <privacy>Палітыкай прыватнасці</privacy>',
      'terms': 'Я згаджаюся з <terms>Умовамі выкарыстання</terms>',
      'other': 'Я згаджаюся з <privacy>Палітыкай прыватнасці</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Я згаджаюся, што на гэтым экзэмпляры не цярпяць непрымальнага змесціва і карыстальнікаў, якія абражаюць іншых, і што яго адміністратары могуць выдаляць змесціва і ўліковыя запісы, якія парушаюць гэтыя правілы.';

  @override
  String get registerConfirmPassword => 'Пацвердзіце пароль';

  @override
  String get registerSubmit => 'Стварыць уліковы запіс';

  @override
  String get registerHaveAccount => 'Ужо ёсць уліковы запіс? ';

  @override
  String get registerPendingApproval =>
      'Ваш запыт на ўліковы запіс чакае ўхвалення. Увайсці можна будзе пасля таго, як адміністратар яго ўхваліць.';

  @override
  String get registerClosed =>
      'Рэгістрацыя цяпер закрыта. Каб стварыць уліковы запіс, выкарыстайце спасылку для рэгістрацыі ад адміністратара.';

  @override
  String get passkeyNoCredentials =>
      'Ключы доступу для гэтай праграмы не знойдзены. Увайдзіце з электроннай поштай і паролем.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На гэтай прыладзе няма ключа доступу для гэтага ўліковага запісу. Выкарыстайце прыладу або менеджар пароляў, дзе вы яго захавалі.';

  @override
  String get passkeyDeviceNotSupported =>
      'Ключы доступу не падтрымліваюцца на гэтай прыладзе.';

  @override
  String get passkeyDomainNotAssociated =>
      'Ключы доступу не наладжаны для гэтай праграмы. Увайдзіце з электроннай поштай і паролем.';

  @override
  String get passkeyTimeout =>
      'Час чакання аўтэнтыфікацыі праз ключ доступу скончыўся. Паспрабуйце яшчэ раз.';

  @override
  String get passkeyFailed =>
      'Не ўдалося прайсці аўтэнтыфікацыю праз ключ доступу. Паспрабуйце яшчэ раз.';

  @override
  String get errorUnableToCreateAccount =>
      'Не ўдалося стварыць уліковы запіс. Паспрабуйце яшчэ раз.';

  @override
  String get errorUnableToSignIn =>
      'Зараз не ўдаецца ўвайсці. Паспрабуйце яшчэ раз.';

  @override
  String get errorServiceUnavailable =>
      'Гэты экзэмпляр часова недаступны. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Няправільная электронная пошта або пароль.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Няправільнае імя карыстальніка або пароль.';

  @override
  String get errorUnableToSendResetLink =>
      'Не ўдалося адправіць спасылку для скіду. Паспрабуйце яшчэ раз.';

  @override
  String get errorUnableToResetPassword =>
      'Не ўдалося скінуць пароль. Паспрабуйце яшчэ раз.';

  @override
  String get embedInviteJoin => 'Далучыцца да суполкі';

  @override
  String get embedInviteGoTo => 'Перайсці ў суполку';

  @override
  String embedInviteOnline(String count) {
    return '$count у сетцы';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount удзельніка',
      many: '$formattedCount удзельнікаў',
      few: '$formattedCount удзельнікі',
      one: '$formattedCount удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Невядомае запрашэнне';

  @override
  String get embedInviteUnknownSubtitle =>
      'Паспрабуйце папрасіць новае запрашэнне.';

  @override
  String get embedInviteUnavailable => 'Запрашэнне недаступнае';

  @override
  String get embedInviteJoinGroup => 'Далучыцца да групы';

  @override
  String get embedInviteAlreadyJoined => 'Вы ўжо далучыліся';

  @override
  String get embedInviteDisabled => 'Запрашэнні адключаны';

  @override
  String get embedInvitePaused => 'Запрашэнні ў гэту суполку прыпынены.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName выявіў магчымы рэйд, таму новыя карыстальнікі цяпер не могуць далучыцца.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Гэта суполка прыпыніла запрашэнні. Можна паспрабаваць пазней.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName выявіў магчымы рэйд у гэтай суполцы. Запрашэнні прыпынены, таму новыя карыстальнікі цяпер не могуць далучыцца.';
  }

  @override
  String get inviteAcceptTitle => 'Вас запрасілі далучыцца да';

  @override
  String get inviteAcceptJoinButton => 'Далучыцца да суполкі';

  @override
  String get inviteAcceptGoToButton => 'Перайсці ў суполку';

  @override
  String get inviteAcceptInvitesPaused => 'Запрашэнні прыпынены';

  @override
  String get inviteAcceptNotFoundTitle => 'Запрашэнне не знойдзена';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Магчыма, тэрмін дзеяння гэтага запрашэння скончыўся або яго выдалілі.';

  @override
  String get invalidDeepLinkTitle => 'Не ўдалося адкрыць спасылку';

  @override
  String get invalidDeepLinkDescription =>
      'Магчыма, гэта спасылка пашкоджаная, даступная толькі ў вэб-версіі, або ў вас няма доступу. Праверце спасылку і паспрабуйце яшчэ раз.';

  @override
  String get invalidDeepLinkGoHomeButton => 'На галоўную';

  @override
  String get inviteAcceptJoinGroupButton => 'Далучыцца да групы';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Запрашэнне ў групавы чат ад $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'хтосьці';

  @override
  String get mentionUnknownChannel => 'невядомы-канал';

  @override
  String get channelAccessDeniedTitle => 'Доступ да канала забаронены';

  @override
  String get channelAccessDeniedDescription =>
      'У вас няма доступу да канала, у які адпраўлена гэта паведамленне.';

  @override
  String get messageJumpLinkNoAccess => 'Няма доступу';

  @override
  String get okay => 'Добра';

  @override
  String get embedThemeTitle => 'Абагуленая тэма';

  @override
  String get embedThemeWebOnly =>
      'Імпартаваць тэмы можна толькі ў вэб-версіі або на камп’ютары.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary ($productName назаўсёды)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня $productName',
      many: '$count дзён $productName',
      few: '$count дні $productName',
      one: '$count дзень $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тыдня $productName',
      many: '$count тыдняў $productName',
      few: '$count тыдні $productName',
      one: '$count тыдзень $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца $productName',
      many: '$count месяцаў $productName',
      few: '$count месяцы $productName',
      one: '$count месяц $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года $productName',
      many: '$count гадоў $productName',
      few: '$count гады $productName',
      one: '$count год $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Ад $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Націсніце, каб атрымаць падарунак!';

  @override
  String get embedGiftAlreadyRedeemed => 'Ужо актывавана';

  @override
  String get embedGiftClaimAccountHelp =>
      'Каб актываваць гэты падарунак, замацуйце за сабой уліковы запіс.';

  @override
  String get embedGiftClaim => 'Атрымаць падарунак';

  @override
  String get embedGiftClaimAccount =>
      'Замацаваць уліковы запіс, каб актываваць';

  @override
  String get embedGiftUnknownTitle => 'Невядомы падарунак';

  @override
  String get embedGiftUnknownSubtitle =>
      'Гэты падарункавы код няправільны або ўжо выкарыстаны.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Атрымайце падарунак, каб актываваць падпіску $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Гэты падарунак ужо атрыманы.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Гэты падарунак нельга атрымаць у праграме для iOS. Атрымаць яго можна ў настольнай праграме.';

  @override
  String get giftAcceptMaybeLater => 'Можа, пазней';

  @override
  String get giftRedeemedToast => 'Падарунак актываваны!';

  @override
  String get giftRedeemInvalidTitle => 'Няправільны падарункавы код';

  @override
  String get giftRedeemInvalidMessage =>
      'Гэты код няправільны або ўжо выкарыстаны.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Падарунак ужо актываваны';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Гэты код ужо актываваны.';

  @override
  String get giftRedeemNotFoundTitle => 'Падарунак не знойдзены';

  @override
  String get giftRedeemNotFoundMessage => 'Такога кода не існуе.';

  @override
  String get giftRedeemFailedTitle => 'Не ўдалося актываваць падарунак';

  @override
  String get giftRedeemFailedMessage =>
      'Не ўдалося актываваць гэты падарунак. Паспрабуйце яшчэ раз.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не ўдаецца актываваць гэты падарунак';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Уліковыя запісы Visionary не могуць актываваць падарункі Plutonium. Замест гэтага скапіюйце спасылку і падзяліцеся ёю з сябрам.';

  @override
  String get giftCopyLink => 'Скапіяваць спасылку на падарунак';

  @override
  String get privacySettings => 'Налады прыватнасці';

  @override
  String get privacyDirectMessages => 'Асабістыя паведамленні';

  @override
  String get privacyDirectMessagesDescription =>
      'Дазволіць асабістыя паведамленні ад іншых удзельнікаў гэтай суполкі';

  @override
  String get privacyBotDirectMessages => 'Асабістыя паведамленні ад ботаў';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Дазволіць ботам з гэтай суполкі пісаць вам асабістыя паведамленні';

  @override
  String get privacyMutualDmsDisabled =>
      'Адміністратары суполкі забаранілі асабістыя паведамленні ад удзельнікаў, з якімі ў вас агульная толькі гэта суполка.';

  @override
  String get communityDebug => 'Адладка суполкі';

  @override
  String get copiedToClipboard => 'Скапіявана ў буфер абмену';

  @override
  String get notificationSettings => 'Налады апавяшчэнняў';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Заглушыць $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Калі заглушыць суполку, яе значок непрачытаных знікне, а апавяшчэнні не будуць прыходзіць';

  @override
  String get notificationCommunitySettings => 'Налады апавяшчэнняў суполкі';

  @override
  String get notificationAllMessages => 'Усе паведамленні';

  @override
  String get notificationOnlyMentions => 'Толькі згадванні';

  @override
  String get notificationNothing => 'Нічога';

  @override
  String get notificationSuppressEveryone => 'Заглушыць @everyone і @here';

  @override
  String get notificationSuppressRoles => 'Заглушыць усе @згадванні роляў';

  @override
  String get notificationMobilePush => 'Мабільныя push-апавяшчэнні';

  @override
  String get notificationOverrides => 'Перавызначэнні апавяшчэнняў';

  @override
  String get notificationSelectChannel => 'Выберыце канал або катэгорыю';

  @override
  String get notificationOnlyAtMentions => 'Толькі @згадванні';

  @override
  String get notificationMuteChannel => 'Заглушыць канал';

  @override
  String get notificationUnmuteChannel => 'Уключыць апавяшчэнні канала';

  @override
  String get notificationUseCategoryDefault => 'Як у катэгорыі';

  @override
  String get notificationUseCommunityDefault => 'Як у суполцы';

  @override
  String get notificationNoCategory => 'Без катэгорыі';

  @override
  String get dmMarkAsRead => 'Пазначыць як прачытанае';

  @override
  String get dmMuteConversation => 'Заглушыць асабісты чат';

  @override
  String get dmUnmuteConversation => 'Уключыць апавяшчэнні асабістага чата';

  @override
  String get dmPinDm => 'Замацаваць асабісты чат';

  @override
  String get dmUnpinDm => 'Адмацаваць асабісты чат';

  @override
  String get dmAlwaysShowInSidebar => 'Заўсёды паказваць на бакавой панэлі';

  @override
  String get dmRemoveFromAlwaysShown => 'Прыбраць з «Заўсёды паказваць»';

  @override
  String get dmCloseDm => 'Закрыць асабісты чат';

  @override
  String get dmCloseDmConfirmTitle => 'Закрыць асабісты чат';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Вы сапраўды хочаце закрыць асабісты чат з $username? Яго заўсёды можна зноў адкрыць пазней.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Выдаліць вашы паведамленні ў гэтай размове?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Будуць назаўсёды выдалены ўсе паведамленні, якія вы калі-небудзь адпраўлялі ў гэтай размове. Гэта дзеянне нельга адмяніць.';

  @override
  String get dmCopyChannelId => 'Скапіяваць ID канала';

  @override
  String get dmChannelIdCopied => 'ID канала скапіяваны';

  @override
  String get dmCopyUserId => 'Скапіяваць ID карыстальніка';

  @override
  String get dmUserIdCopied => 'ID карыстальніка скапіяваны';

  @override
  String get dmViewProfile => 'Паглядзець профіль';

  @override
  String get dmVoiceCall => 'Пачаць галасавы выклік';

  @override
  String get incomingVoiceCallTitle => 'Уваходны галасавы выклік';

  @override
  String get incomingVoiceCallSubtitle => 'Галасавы выклік';

  @override
  String get incomingVoiceCallAccept => 'Прыняць';

  @override
  String get incomingVoiceCallDecline => 'Адхіліць';

  @override
  String get incomingVoiceCallLabel => 'Уваходны выклік';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ігнараваць';

  @override
  String get directVoiceCallNotEligible =>
      'Гэты выклік цяпер нельга пачаць. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get voiceJoinCallFailed =>
      'Не ўдалося падключыцца да гэтага выкліку. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не ўдалося далучыцца да гэтага выкліку. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не ўдалося абнавіць гэты выклік на серверы. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get dmAddNote => 'Дадаць нататку';

  @override
  String get dmEditGroup => 'Рэдагаваць групу';

  @override
  String get dmInviteToCommunity => 'Запрасіць у суполку';

  @override
  String get dmBlock => 'Заблакіраваць';

  @override
  String get dmLeaveGroup => 'Пакінуць групу';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Запрашэнне ў $communityName адпраўлена';
  }

  @override
  String get dmInviteSendFailed =>
      'Не ўдалося адправіць запрашэнне. Паспрабуйце яшчэ раз.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікі',
      one: '$count удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'На 15 хвілін';

  @override
  String get dmMuteFor30Min => 'На 30 хвілін';

  @override
  String get dmMuteFor1Hour => 'На 1 гадзіну';

  @override
  String get dmMuteFor3Hours => 'На 3 гадзіны';

  @override
  String get dmMuteFor4Hours => 'На 4 гадзіны';

  @override
  String get dmMuteFor8Hours => 'На 8 гадзін';

  @override
  String get dmMuteFor24Hours => 'На 24 гадзіны';

  @override
  String get dmMuteFor3Days => 'На 3 дні';

  @override
  String get dmMuteForever => 'Пакуль я зноў не ўключу';

  @override
  String get dmPinGroupDm => 'Замацаваць групавы чат';

  @override
  String get dmUnpinGroupDm => 'Адмацаваць групавы чат';

  @override
  String get dmUnnamedGroup => 'Група без назвы';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Група карыстальніка $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Змяніць псеўданім сябра';

  @override
  String get dmRemoveFriend => 'Выдаліць з сяброў';

  @override
  String get dmAddFriend => 'Дадаць у сябры';

  @override
  String get dmAcceptFriendRequest => 'Прыняць запыт у сябры';

  @override
  String get dmIgnoreFriendRequest => 'Ігнараваць запыт у сябры';

  @override
  String get dmFriendRequestSent => 'Запыт у сябры адпраўлены';

  @override
  String get dmUnblock => 'Разблакіраваць';

  @override
  String get dmDebugUser => 'Адладка карыстальніка';

  @override
  String get dmDebugChannel => 'Адладка канала';

  @override
  String get dmDebugCategory => 'Адладка катэгорыі';

  @override
  String get dmPinned => 'Асабісты чат замацаваны';

  @override
  String get dmUnpinned => 'Асабісты чат адмацаваны';

  @override
  String get dmMuted => 'Асабісты чат заглушаны';

  @override
  String get dmUnmuted => 'Заглушэнне асабістага чата знята';

  @override
  String get dmRemoveFriendConfirmTitle => 'Выдаліць з сяброў';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Вы сапраўды хочаце выдаліць $username з сяброў?';
  }

  @override
  String get dmBlockConfirmTitle => 'Заблакіраваць карыстальніка';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Вы сапраўды хочаце заблакіраваць $username? Гэты карыстальнік не зможа пісаць вам і адпраўляць запыты ў сябры.';
  }

  @override
  String get dmFriendRequestSentToast => 'Запыт у сябры адпраўлены';

  @override
  String get dmAddFriends => 'Дадаць сяброў';

  @override
  String get addFriendSheetTitle => 'Дадаць у сябры';

  @override
  String get addFriendUsernameLabel => 'Імя карыстальніка сябра';

  @override
  String get addFriendSendRequest => 'Адправіць запыт';

  @override
  String get addFriendNoUserFound => 'Карыстальнік з такім імем не знойдзены.';

  @override
  String get addFriendInvalidUsername =>
      'Увядзіце імя карыстальніка, потым # і 4-значны тэг.';

  @override
  String get addFriendOutgoingSuccess => 'Запыт у сябры адпраўлены';

  @override
  String get addFriendClaimTitle => 'Замацуйце за сабой уліковы запіс';

  @override
  String get addFriendClaimDescription =>
      'Замацуйце за сабой уліковы запіс, каб адпраўляць запыты ў сябры.';

  @override
  String get addFriendVerifyTitle => 'Пацвердзіце электронную пошту';

  @override
  String get addFriendVerifyDescription =>
      'Каб адпраўляць запыты ў сябры, трэба пацвердзіць адрас электроннай пошты.';

  @override
  String get addFriendVerifyEmail => 'Пацвердзіць электронную пошту';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Уваходныя запыты ў сябры ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Выходныя запыты ў сябры ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Уваходны запыт у сябры';

  @override
  String get addFriendOutgoingStatus => 'Запыт у сябры адпраўлены';

  @override
  String get addFriendViewProfile => 'Паглядзець профіль';

  @override
  String get addFriendAccept => 'Прыняць';

  @override
  String get addFriendIgnore => 'Ігнараваць';

  @override
  String get addFriendAcceptTitle => 'Прыняць запыт у сябры';

  @override
  String get addFriendIgnoreTitle => 'Ігнараваць запыт у сябры';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Прыняць запыт у сябры ад $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ігнараваць запыт у сябры ад $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Скасаваць запыт';

  @override
  String get addFriendCancelRequestFailed =>
      'Не ўдалося скасаваць запыт у сябры. Паспрабуйце яшчэ раз.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Гэты чалавек цяпер не прымае запыты ў сябры.';

  @override
  String get addFriendUnblockFirst =>
      'Каб адправіць запыт у сябры, спачатку разблакіруйце карыстальніка.';

  @override
  String get addFriendCannotSendToSelf =>
      'Нельга адправіць запыт у сябры сабе.';

  @override
  String get addFriendAlreadyFriends =>
      'Вы ўжо сябруеце з гэтым карыстальнікам.';

  @override
  String get addFriendClaimToSend =>
      'Завяршыце рэгістрацыю, каб адпраўляць запыты ў сябры.';

  @override
  String get addFriendVerifyToSend =>
      'Пацвердзіце электронную пошту, перш чым адпраўляць запыты ў сябры.';

  @override
  String get addFriendFriendsListFull =>
      'Ваш спіс сяброў або спіс іншага чалавека запоўнены. Выдаліце кагосьці і паспрабуйце яшчэ раз.';

  @override
  String get addFriendSendFailedTitle => 'Не ўдалося адправіць запыт у сябры';

  @override
  String get addFriendSendFailedMessage =>
      'Не ўдалося адправіць запыт у сябры. Паспрабуйце яшчэ раз.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Сістэма';

  @override
  String get userTagOp => 'ТС';

  @override
  String get emojiSearchPlaceholder => 'Знайдзіце эмодзі сваёй мары';

  @override
  String get emojiSearchEmpty => 'Па вашым запыце эмодзі не знойдзены';

  @override
  String get emojiAutocompleteDefaultLabel => 'Стандартнае эмодзі';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Гэта стандартнае эмодзі ў $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Гэта эмодзі з гэтай суполкі. Вы можаце выкарыстоўваць яго паўсюль.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Гэта ўласнае эмодзі з суполкі.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Гэта ўласнае эмодзі з суполкі. Каб выкарыстоўваць яго, папрасіце ў аўтара запрашэнне.';

  @override
  String get emojiInfoFromHeader => 'Гэта эмодзі з';

  @override
  String get emojiInfoDiscoverableCommunity => 'У раздзеле «Агляд»';

  @override
  String get emojiInfoPrivateCommunity => 'Прыватная суполка';

  @override
  String get emojiInfoVerifiedCommunity => 'Пацверджаная суполка';

  @override
  String get emojiFrequentlyUsed => 'Часта ўжываныя';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'Стыкеры';

  @override
  String get emojiTabEmojis => 'Эмодзі';

  @override
  String get gifPickerSearch => 'Пошук GIF';

  @override
  String get gifPickerSearchKlipy => 'Пошук у Klipy';

  @override
  String get gifPickerSearchTenor => 'Пошук у Tenor';

  @override
  String get gifPickerFavorites => 'Абранае';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Пакуль няма абраных GIF';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'Папулярныя GIF';

  @override
  String get gifPickerNoResultsTitle => 'Няма вынікаў пошуку';

  @override
  String get gifPickerNoResultsDescription => 'Паспрабуйце іншы пошукавы запыт';

  @override
  String get gifPickerLoadFailedTitle => 'Не ўдалося загрузіць GIF';

  @override
  String get gifPickerLoadFailedBody =>
      'Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get emojiCategoryPeople => 'Людзі';

  @override
  String get emojiCategoryNature => 'Прырода';

  @override
  String get emojiCategoryFood => 'Ежа і напоі';

  @override
  String get emojiCategoryActivity => 'Актыўнасці';

  @override
  String get emojiCategoryTravel => 'Падарожжы і месцы';

  @override
  String get emojiCategoryObjects => 'Прадметы';

  @override
  String get emojiCategorySymbols => 'Сімвалы';

  @override
  String get emojiCategoryFlags => 'Сцягі';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Адкрыйце $emojiCount з $communityCount з Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Больш не паказваць';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уласнага эмодзі',
      many: '$count уласных эмодзі',
      few: '$count уласныя эмодзі',
      one: '$count уласнае эмодзі',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count суполкі',
      many: '$count суполак',
      few: '$count суполак',
      one: '$count суполкі',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Знайдзіце ідэальны стыкер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Няма даступных стыкераў';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Далучыцеся да суполкі са стыкерамі, каб выкарыстоўваць іх тут.';

  @override
  String get stickerPickerEmptyHereTitle => 'Няма даступных стыкераў';

  @override
  String get stickerPickerEmptyHereBody =>
      'У гэтай размове няма даступных стыкераў.';

  @override
  String get stickerPickerNoResultsTitle => 'Стыкеры не знойдзены';

  @override
  String get stickerPickerNoResultsBody => 'Паспрабуйце іншы пошукавы запыт.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Адкрыйце $stickerCount з $communityCount з Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стыкера',
      many: '$count стыкераў',
      few: '$count стыкеры',
      one: '$count стыкер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Папярэджанне пра знешнюю спасылку';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Вы пакідаеце $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Знешнія спасылкі могуць быць небяспечнымі. Будзьце асцярожныя.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL прызначэння:';

  @override
  String get externalLinksSectionTitle => 'Знешнія спасылкі';

  @override
  String get externalLinksSectionDescription =>
      'Наладзьце, як апрацоўваць папярэджанні пра знешнія спасылкі.';

  @override
  String get externalLinkWarningTrustPrefix => 'Заўсёды давяраць ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — не паказваць гэта папярэджанне ў наступны раз';

  @override
  String get externalLinkVisitSite => 'Наведаць сайт';

  @override
  String get externalLinkTrustAllLabel => 'Давяраць усім знешнім спасылкам';

  @override
  String get externalLinkStripTrackingLabel =>
      'Прыбіраць з URL параметры адсочвання';

  @override
  String get externalLinkStripTrackingDescription =>
      'Аўтаматычна выдаляць параметры адсочвання (напрыклад, utm_source, fbclid, gclid) з URL у паведамленнях, якія вы адпраўляеце. Спасылка ачышчаецца раней, чым яе ўбачыць хтосьці іншы.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Давяраць усім знешнім спасылкам?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Усе знешнія спасылкі стануць даверанымі, і папярэджанне не будзе паказвацца ні для аднаго дамена. Вашы цяперашнія давераныя дамены будуць заменены. Гэта менш бяспечна.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Давяраць усім';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Больш не давяраць усім спасылкам?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Папярэджанні пра знешнія спасылкі зноў будуць паказвацца. Давераныя дамены трэба будзе дадаваць паасобку.';

  @override
  String get externalLinkStopTrustingAllAction => 'Адключыць «давяраць усім»';

  @override
  String get externalLinkTrustedAllDescription =>
      'Усе знешнія спасылкі лічацца даверанымі. Папярэджанні паказвацца не будуць.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Давераных даменаў: $count. Каб дадаць яшчэ, стаўце сцяжок, калі адкрываеце знешнія спасылкі.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Калі ўключана, папярэджанні пра знешнія спасылкі не паказваюцца. Гэта менш бяспечна.';

  @override
  String get imageFileTooLarge =>
      'Файл выявы занадта вялікі. Выберыце файл меншы за 10 МБ.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Для аніміраваных аватараў патрэбны Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Для аніміраваных банераў патрэбны Plutonium';

  @override
  String get animatedAvifNotSupported => 'Аніміраваныя AVIF не падтрымліваюцца';

  @override
  String get animatedAvifNotSupportedBody =>
      'Абразаць і паварочваць аніміраваныя файлы AVIF пакуль нельга. Калі працягнуць, файл будзе загружаны ў арыгінальным выглядзе.';

  @override
  String get uploadAsIs => 'Загрузіць як ёсць';

  @override
  String get croppingAnimatedNotSupported =>
      'Абразаць аніміраваныя выявы пакуль нельга. Будзе выкарыстаны арыгінальны файл.';

  @override
  String get cropAvatar => 'Абрэзаць аватар';

  @override
  String get cropBanner => 'Абрэзаць банер';

  @override
  String get skip => 'Прапусціць';

  @override
  String get crop => 'Абрэзаць';

  @override
  String get cropTouchHint =>
      'Звядзіце пальцы, каб змяніць маштаб, перацягніце, каб перамясціць';

  @override
  String get cropMouseHint =>
      'Перацягвайце вуглы, каб змяніць памер, і перацягвайце ўнутры, каб перамясціць';

  @override
  String get changeYourFluxerTag => 'Змяніць імя карыстальніка';

  @override
  String get fluxerTagDescriptionBase =>
      'Імёны карыстальнікаў могуць змяшчаць толькі літары (a-z, A-Z), лічбы (0-9) і падкрэсліванні. Вялікія і малыя літары ў імёнах не адрозніваюцца.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Імёны карыстальнікаў могуць змяшчаць толькі літары (a-z, A-Z), лічбы (0-9) і знак падкрэслівання. Вялікія і малыя літары ў імёнах не адрозніваюцца. Вы можаце выбраць любы вольны 4-значны тэг ад #0000 да #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Імёны карыстальнікаў могуць змяшчаць толькі літары (a-z, A-Z), лічбы (0-9) і знак падкрэслівання. Вялікія і малыя літары ў імёнах не адрозніваюцца. Вы можаце выбраць любы вольны 4-значны тэг ад #0001 да #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Ад $min да $max сімвалаў';
  }

  @override
  String get validationAllowedChars =>
      'Толькі літары (a-z, A-Z), лічбы (0-9) і падкрэсліванні (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Імя карыстальніка ўжо занятае';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Імя карыстальніка $username#$discriminator занятае. Калі працягнуць, ваш тэг аўтаматычна зменіцца.';
  }

  @override
  String get customTagIsTemporary => 'Уласны тэг часовы';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Ваш уласны 4-значны тэг даступны, толькі пакуль актыўная падпіска Plutonium. Калі падпіска скончыцца $date, пасля 3-дзённага льготнага перыяду тэг зменіцца на выпадковы нумар.';
  }

  @override
  String get customTagTemporaryBody =>
      'Ваш уласны 4-значны тэг даступны, толькі пакуль актыўная падпіска Plutonium. Калі падпіска скончыцца, пасля 3-дзённага льготнага перыяду тэг зменіцца на выпадковы нумар.';

  @override
  String get iUnderstandContinue => 'Зразумела, працягнуць';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Калі вы захаваеце гэта імя карыстальніка, ваш уласны 4-значны тэг зменіцца на выпадковы нумар, калі скончыцца падпіска Plutonium. Калі падпіску не ўдасца працягнуць, да змены тэга ў вас будзе 3-дзённы льготны перыяд.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Ваш уласны 4-значны тэг (#$discriminator) дзейнічае, пакуль актыўная падпіска Plutonium. Калі падпіска скончыцца або яе не ўдасца працягнуць, пасля 3-дзённага льготнага перыяду тэг зменіцца на выпадковы нумар.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Дапасоўвайце свой 4-значны тэг або захоўвайце яго пры змене імя карыстальніка';

  @override
  String get fluxerTagUpdated => 'Імя карыстальніка абноўлена';

  @override
  String get fluxerTagUpdateFailed =>
      'Не ўдалося абнавіць імя карыстальніка. Паспрабуйце яшчэ раз.';

  @override
  String get continueAction => 'Працягнуць';

  @override
  String get profileCustomizationTitle => 'Дапасаванне профілю';

  @override
  String get profileCustomizationDescription =>
      'Змяняйце выгляд профілю і адразу глядзіце, як ён выглядае';

  @override
  String get usernameLabel => 'Імя карыстальніка';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Замацуйце за сабой уліковы запіс, каб змяніць імя карыстальніка';

  @override
  String get changeFluxerTag => 'Змяніць імя карыстальніка';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Дапасоўвайце свой 4-значны тэг (#$discriminator) на свой густ з Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Змяніць імя карыстальніка і 4-значны тэг';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Ваш уласны тэг (#$discriminator) звязаны з падпіскай Plutonium і зменіцца на выпадковы, калі падпіска скончыцца.';
  }

  @override
  String get displayNameLabel => 'Бачнае імя';

  @override
  String get pronounsLabel => 'Займеннікі';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Змяніць аватар';

  @override
  String get removeAvatar => 'Выдаліць аватар';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Да 10 МБ. Рэкамендавана: 512×512 пкс';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get changeBanner => 'Змяніць банер';

  @override
  String get removeBanner => 'Выдаліць банер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Да 10 МБ. Мінімум: 960×540 пкс (16:9)';

  @override
  String get accentColorLabel => 'Акцэнтны колер';

  @override
  String get accentColorDescription =>
      'Дапасоўвае колер рамкі і банера ў вашым профілі';

  @override
  String get aboutMeLabel => 'Пра мяне';

  @override
  String get aboutMeHelperText =>
      'Можна выкарыстоўваць спасылкі, эмодзі і Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Эмодзі';

  @override
  String get profileBadgesSettingsTitle => 'Бэйджы';

  @override
  String get profileBadgesSettingsDescription =>
      'Выберыце, якія бэйджы іншыя бачаць у вашым профілі.';

  @override
  String get profileBadgesSettingsEmpty => 'У вас пакуль няма бэйджаў.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Не ўдалося загрузіць вашы бэйджы.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Паказваць $badgeLabel у вашым профілі';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Паказаць усе бэйджы';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Яшчэ +$count бэйджа, паказаць усе',
      many: 'Яшчэ +$count бэйджаў, паказаць усе',
      few: 'Яшчэ +$count бэйджы, паказаць усе',
      one: 'Яшчэ +$count бэйдж, паказаць усе',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Паказваецца, толькі калі ваш бэйдж Visionary бачны і не замаскаваны.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Прыватнасць бэйджа Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Выберыце, як іншыя бачаць ваш бэйдж Plutonium';

  @override
  String get hidePlutoniumBadgeLabel => 'Цалкам схаваць бэйдж Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Цалкам схаваць ваш бэйдж Plutonium ад іншых карыстальнікаў';

  @override
  String get hidePlutoniumPurchaseDate => 'Схаваць дату пакупкі Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Схаваць дату пакупкі Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Прыбраць з бэйджа дату першай пакупкі Plutonium';

  @override
  String get maskVisionaryAsSubscription => 'Паказваць Visionary як падпіску';

  @override
  String get maskVisionaryDescription =>
      'Паказваць ваш Visionary як звычайную падпіску';

  @override
  String get hideVisionaryIdBadge => 'Схаваць бэйдж Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Схаваць бэйдж Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Прыбраць ваш бэйдж Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass з $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Паказваць бэйдж у маім профілі';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Схаваць, калі вы атрымалі $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Схаваць, колькі ў вас пропускаў Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Да 10 МБ. Рэкамендавана: 512×512 пкс. Для аніміраваных аватараў (GIF) патрэбны Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Дапасуйце да свайго профілю статычны або анімаваны банер, каб ён вылучаўся.';

  @override
  String get getPlutonium => 'Атрымаць Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'У гэтай версіі праграмы Plutonium купіць нельга.';

  @override
  String get profilePreviewLabel => 'Папярэдні прагляд';

  @override
  String get profilePreviewMessage => 'Паведамленне';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'У $productName з';
  }

  @override
  String get unclaimedAccountTitle => 'Незамацаваны ўліковы запіс';

  @override
  String get unclaimedAccountDescription =>
      'Ваш уліковы запіс яшчэ не замацаваны. Без электроннай пошты і пароля вы можаце страціць доступ. Замацуйце ўліковы запіс за сабой зараз, каб абараніць яго.';

  @override
  String get claimAccount => 'Замацаваць уліковы запіс';

  @override
  String get profileTypeLabel => 'Тып профілю';

  @override
  String get profileTypeGlobal => 'Глабальны профіль';

  @override
  String get profileTypeGuildDescription =>
      'Вы рэдагуеце свой профіль у суполцы. Гэты профіль будзе бачны толькі ў гэтай суполцы і заменіць ваш глабальны профіль.';

  @override
  String get communityNicknameLabel => 'Псеўданім у суполцы';

  @override
  String get perGuildPremiumUpsellText =>
      'Каб дапасоўваць банер, акцэнтны колер і звесткі пра сябе для асобных суполак, патрабуецца падпіска Plutonium. Псеўданімы, аватары і займеннікі ў суполках бясплатныя для ўсіх. Для аніміраваных аватараў патрабуецца Plutonium.';

  @override
  String get avatarModeInherit => 'Выкарыстоўваць глабальны профіль';

  @override
  String get avatarModeCustom => 'Выкарыстаць уласную выяву';

  @override
  String get avatarModeUnset => 'Не паказваць';

  @override
  String get profileSavedToast => 'Профіль абноўлены';

  @override
  String get sudoTitle => 'Пацвердзіце, што гэта вы';

  @override
  String get sudoDescription =>
      'Каб працягнуць, гэта дзеянне трэба пацвердзіць.';

  @override
  String get sudoAuthenticatorCode => 'Код аўтэнтыфікатара';

  @override
  String get sudoMethodPassword => 'Пароль';

  @override
  String get sudoMethodTotp => 'Аўтэнтыфікатар';

  @override
  String get sudoVerificationFailed =>
      'Не ўдалося прайсці праверку. Паспрабуйце яшчэ раз.';

  @override
  String get sudoWrongPassword => 'Няправільны пароль. Паспрабуйце яшчэ раз.';

  @override
  String get sudoEmailCodeSend => 'Адправіць мне код на электронную пошту';

  @override
  String get sudoEmailCodeSent =>
      'Мы адправілі 6-значны код на ваш адрас электроннай пошты.';

  @override
  String get sudoEmailCodeLabel => 'Код з ліста';

  @override
  String get sudoEmailCodeResend => 'Адправіць новы код';

  @override
  String get sudoSsoReauthHint =>
      'Увайдзіце зноў, каб пацвердзіць, што гэта вы.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Увайсці зноў';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Увайсці праз $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Вы ўвайшлі ў іншы ўліковы запіс. Увайдзіце ў той уліковы запіс, якім карыстаецеся тут.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключы доступу з гэтага экзэмпляра не працуюць у гэтай праграме. Выкарыстайце праграму-аўтэнтыфікатар або рэзервовы код ці пацвердзіце ў вэб-версіі.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Уліковы запіс';

  @override
  String get securityAccountDescription =>
      'Кіруйце электроннай поштай, паролем і наладамі ўліковага запісу';

  @override
  String get securitySectionTitle => 'Бяспека';

  @override
  String get securitySectionDescription =>
      'Абараніце ўліковы запіс з дапамогай двухфактарнай аўтэнтыфікацыі і ключоў доступу';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Абараніце ўліковы запіс з дапамогай двухфактарнай аўтэнтыфікацыі';

  @override
  String get securityLoginEmailSectionTitle => 'Налады электроннай пошты';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Кіруйце адрасам электроннай пошты, з якім вы ўваходзіце ў $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Адрас электроннай пошты';

  @override
  String get securityLoginNoEmailSet => 'Электронная пошта не зададзена';

  @override
  String get securityLoginChangeEmail => 'Змяніць электронную пошту';

  @override
  String get securityLoginAddEmail => 'Дадаць электронную пошту';

  @override
  String get securityLoginReveal => 'Паказаць';

  @override
  String get securityLoginHide => 'Схаваць';

  @override
  String get securityLoginPasswordSectionTitle => 'Пароль';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Змяніце пароль, каб уліковы запіс заставаўся ў бяспецы';

  @override
  String get securityLoginCurrentPasswordLabel => 'Цяперашні пароль';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Апошняя змена: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Апошняя змена: ніколі';

  @override
  String get securityLoginNoPasswordSet => 'Пароль не зададзены';

  @override
  String get securityLoginChangePassword => 'Змяніць пароль';

  @override
  String get securityLoginSetPassword => 'Задаць пароль';

  @override
  String get passwordChangeTitle => 'Змяніць пароль';

  @override
  String get passwordChangeIntroDescription =>
      'Перш чым змяніць пароль, мы адправім на ваш адрас электроннай пошты код пацвярджэння, каб пераканацца, што гэта вы.';

  @override
  String get passwordChangeStart => 'Пачаць';

  @override
  String get passwordChangeVerifyTitle => 'Пацвердзіце электронную пошту';

  @override
  String get passwordChangeVerifyDescription =>
      'Увядзіце код пацвярджэння, адпраўлены на ваш адрас электроннай пошты.';

  @override
  String get passwordChangeVerificationCode => 'Код пацвярджэння';

  @override
  String get passwordChangeVerify => 'Пацвердзіць';

  @override
  String get passwordChangeNewPasswordTitle => 'Задаць новы пароль';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Увядзіце новы пароль ніжэй.';

  @override
  String get passwordChangeNewPassword => 'Новы пароль';

  @override
  String get passwordChangeConfirmPassword => 'Пацвердзіце новы пароль';

  @override
  String get passwordChangeSubmit => 'Змяніць пароль';

  @override
  String get passwordChangeSuccess => 'Пароль зменены';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Паролі не супадаюць';

  @override
  String get passwordChangeInvalidCode =>
      'Няправільны код або тэрмін яго дзеяння скончыўся';

  @override
  String get emailChangeTitle => 'Змяніць электронную пошту';

  @override
  String get emailChangeIntroDescription =>
      'Перш чым змяніць адрас электроннай пошты, мы адправім коды пацвярджэння, каб пераканацца, што гэта вы.';

  @override
  String get emailChangeStart => 'Пачаць';

  @override
  String get emailChangeVerifyOriginalTitle => 'Пацвердзіць цяперашнюю пошту';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Увядзіце код пацвярджэння, адпраўлены на ваш цяперашні адрас электроннай пошты.';

  @override
  String get emailChangeNewEmailTitle => 'Увядзіце новы адрас';

  @override
  String get emailChangeNewEmailDescription =>
      'Увядзіце новы адрас электроннай пошты, які хочаце выкарыстоўваць.';

  @override
  String get emailChangeNewEmailLabel => 'Новая электронная пошта';

  @override
  String get emailChangeNewEmailSubmit => 'Адправіць код пацвярджэння';

  @override
  String get emailChangeVerifyNewTitle => 'Пацвердзіць новую пошту';

  @override
  String get emailChangeVerifyNewDescription =>
      'Увядзіце код пацвярджэння, адпраўлены на ваш новы адрас электроннай пошты.';

  @override
  String get emailChangeSuccess => 'Электронная пошта зменена';

  @override
  String get emailChangeInvalidCode =>
      'Няправільны код або тэрмін яго дзеяння скончыўся';

  @override
  String get resend => 'Адправіць паўторна';

  @override
  String resendCountdown(int seconds) {
    return 'Адправіць зноў ($seconds с)';
  }

  @override
  String get verificationCode => 'Код пацвярджэння';

  @override
  String get verify => 'Пацвердзіць';

  @override
  String get enable => 'Уключыць';

  @override
  String get disable => 'Адключыць';

  @override
  String get delete => 'Выдаліць';

  @override
  String get save => 'Захаваць';

  @override
  String get securityTfaSectionTitle => 'Двухфактарная аўтэнтыфікацыя';

  @override
  String get securityTfaSectionDescription =>
      'Дадайце ўліковаму запісу дадатковы ўзровень абароны';

  @override
  String get securityTfaAuthenticatorApp => 'Праграма-аўтэнтыфікатар';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двухфактарная аўтэнтыфікацыя ўключана';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Выкарыстоўвайце праграму-аўтэнтыфікатар, каб атрымліваць коды для двухфактарнай аўтэнтыфікацыі';

  @override
  String get securityTfaBackupCodes => 'Рэзервовыя коды';

  @override
  String get securityTfaBackupCodesDescription =>
      'Праглядайце рэзервовыя коды для аднаўлення ўліковага запісу і кіруйце імі';

  @override
  String get securityTfaViewCodes => 'Паглядзець коды';

  @override
  String get securityPasskeysSectionTitle => 'Ключы доступу';

  @override
  String get securityPasskeysSectionDescription =>
      'Выкарыстоўвайце ключы доступу для ўваходу без пароля і для двухфактарнай аўтэнтыфікацыі';

  @override
  String get securityPasskeysRegistered => 'Зарэгістраваныя ключы доступу';

  @override
  String get securityPasskeysNone => 'Няма зарэгістраваных ключоў доступу';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ключа доступу зарэгістравана',
      many: 'ключоў доступу зарэгістравана',
      few: 'ключы доступу зарэгістраваны',
      one: 'ключ доступу зарэгістраваны',
    );
    return '$count $_temp0 (максімум 10)';
  }

  @override
  String get securityPasskeysAdd => 'Дадаць ключ доступу';

  @override
  String securityPasskeysAdded(String date) {
    return 'Дададзена: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Апошняе выкарыстанне: $date';
  }

  @override
  String get securityPasskeysRename => 'Перайменаваць';

  @override
  String get securityPasskeysDeleteTitle => 'Выдаліць ключ доступу';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Вы сапраўды хочаце выдаліць ключ доступу «$name»?';
  }

  @override
  String get securityPasskeyNameTitle => 'Назваць ключ доступу';

  @override
  String get securityPasskeyNameLabel => 'Назва ключа доступу';

  @override
  String get securityPasskeyNameHint =>
      'напрыклад, YubiKey, iPhone, працоўны камп’ютар';

  @override
  String get securityClaimTitle => 'Функцыі бяспекі';

  @override
  String get securityClaimDescription =>
      'Замацуйце за сабой уліковы запіс, каб атрымаць доступ да функцый бяспекі, такіх як двухфактарная аўтэнтыфікацыя і ключы доступу.';

  @override
  String get securityVerifyEmailRequired =>
      'Каб наладзіць двухфактарную аўтэнтыфікацыю або ключы доступу, спачатку пацвердзіце адрас электроннай пошты.';

  @override
  String get totpEnableTitle => 'Наладзіць праграму-аўтэнтыфікатар';

  @override
  String get totpEnableDescription =>
      'Адсканіруйце QR-код праграмай-аўтэнтыфікатарам, каб атрымліваць коды для двухфактарнай аўтэнтыфікацыі.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Увядзіце 6-значны код з праграмы-аўтэнтыфікатара';

  @override
  String get totpEnableSuccess => 'Двухфактарная аўтэнтыфікацыя ўключана';

  @override
  String get totpDisableTitle => 'Выдаліць праграму-аўтэнтыфікатар';

  @override
  String get totpDisableDescription =>
      'Каб выключыць двухфактарную аўтэнтыфікацыю, увядзіце 6-значны код з праграмы-аўтэнтыфікатара.';

  @override
  String get totpDisableSuccess => 'Двухфактарная аўтэнтыфікацыя выключана';

  @override
  String get backupCodesTitle => 'Рэзервовыя коды';

  @override
  String get backupCodesWarning =>
      'Калі вы страціце доступ да праграмы-аўтэнтыфікатара і ў вас не будзе гэтых кодаў, вы назаўсёды страціце доступ да ўліковага запісу. Спампуйце або скапіюйце іх зараз і захавайце ў надзейным месцы.';

  @override
  String get backupCodesCopy => 'Скапіяваць';

  @override
  String get backupCodesCopied => 'Рэзервовыя коды скапіяваны ў буфер абмену';

  @override
  String get backupCodesAcknowledge =>
      'Мае рэзервовыя коды спампаваныя або скапіяваныя і захоўваюцца ў надзейным месцы.';

  @override
  String get backupCodesDone => 'Гатова';

  @override
  String get dangerZoneSectionTitle => 'Небяспечная зона';

  @override
  String get dangerZoneSectionDescription =>
      'Незваротныя і разбуральныя дзеянні';

  @override
  String get dangerZoneDisableTitle => 'Адключыць уліковы запіс';

  @override
  String get dangerZoneDisableDescription =>
      'Часова адключыць уліковы запіс. Уключыць яго зноў можна пазней — проста ўвайдзіце.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Выдаліце свой уліковы запіс і асабістыя даныя. Можна выдаліць і свае паведамленні.';

  @override
  String get dangerZoneDeleteIntro =>
      'Ваш уліковы запіс, профіль і асабістыя даныя выдаляюцца. Паведамленні, якія вы не выдаліце, застануцца там, дзе вы іх адправілі, але без вашага імя і профілю.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Выдаліць і мае паведамленні';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Разам з уліковым запісам выдаляюцца ўсе паведамленні, якія вы адправілі ў асабістых чатах, групавых чатах і суполках.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Каб захаваць копію сваіх даных, спачатку запытайце экспарт у раздзеле $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Выдаліць праз 14 дзён';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Каб скасаваць выдаленне, увайдзіце на працягу гэтых 14 дзён.';

  @override
  String get dangerZoneDeleteSchedule => 'Запланаваць выдаленне';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Ваш уліковы запіс будзе выдалены пасля перыяду чакання гэтага экзэмпляра. Калі ўвайсці раней, выдаленне скасуецца.';

  @override
  String get dangerZoneDeleteNow => 'Выдаліць зараз';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Выдаліць уліковы запіс зараз?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Ваш уліковы запіс будзе выдалены адразу, і аднавіць яго будзе нельга.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Падпіска Plutonium аплачваецца праз Apple. Выдаленне ўліковага запісу яе не скасоўвае, таму спачатку скасуйце падпіску ў App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Падпіска Plutonium аплачваецца праз Google Play. Выдаленне ўліковага запісу яе не скасоўвае, таму спачатку скасуйце падпіску ў Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Пасля адключэння ўліковага запісу вы выйдзеце з усіх сеансаў. Уключыць уліковы запіс зноў можна ў любы час: проста ўвайдзіце.';

  @override
  String get dangerZoneDeleteTitle => 'Выдаліць уліковы запіс';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Нельга выдаліць уліковы запіс';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Вы ўладальнік гэтых суполак. Перш чым выдаліць уліковы запіс, выдаліце кожную з іх або перадайце іншаму ўдзельніку.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Націсніце на суполку, каб адкрыць яе налады. Кнопка «Выдаліць суполку» знаходзіцца ўнізе. Каб перадаць суполку, адкрыйце «Удзельнікі», націсніце на ўдзельніка, націсніце на тры кропкі ў яго профілі і выберыце «Перадаць правы ўладальніка».';

  @override
  String get claimAccountTitle => 'Замацуйце за сабой уліковы запіс';

  @override
  String get claimAccountDescription =>
      'Замацуйце за сабой уліковы запіс, дадаўшы электронную пошту і пароль. Перад завяршэннем мы дашлём код пацвярджэння, каб праверыць вашу электронную пошту.';

  @override
  String get claimAccountEmailLabel => 'Электронная пошта';

  @override
  String get claimAccountPasswordLabel => 'Пароль';

  @override
  String get claimAccountSendCode => 'Адправіць код';

  @override
  String get claimAccountVerifyDescription =>
      'Увядзіце код, які мы адправілі вам на электронную пошту, каб пацвердзіць яе. Пароль будзе зададзены, як толькі код будзе пацверджаны.';

  @override
  String get claimAccountSuccess => 'Уліковы запіс паспяхова замацаваны';

  @override
  String get genericError => 'Адбылася памылка';

  @override
  String get networkErrorMessage =>
      'Нешта пайшло не так. Паспрабуйце яшчэ раз.';

  @override
  String get invalidCode => 'Няправільны код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года таму',
      many: '$count гадоў таму',
      few: '$count гады таму',
      one: '$count год таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца таму',
      many: '$count месяцаў таму',
      few: '$count месяцы таму',
      one: '$count месяц таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня таму',
      many: '$count дзён таму',
      few: '$count дні таму',
      one: '$count дзень таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадзіны таму',
      many: '$count гадзін таму',
      few: '$count гадзіны таму',
      one: '$count гадзіну таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвіліны таму',
      many: '$count хвілін таму',
      few: '$count хвіліны таму',
      one: '$count хвіліну таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тыдня таму',
      many: '$count тыдняў таму',
      few: '$count тыдні таму',
      one: '$count тыдзень таму',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count хвіліны',
      many: 'праз $count хвілін',
      few: 'праз $count хвіліны',
      one: 'праз $count хвіліну',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count гадзіны',
      many: 'праз $count гадзін',
      few: 'праз $count гадзіны',
      one: 'праз $count гадзіну',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count дня',
      many: 'праз $count дзён',
      few: 'праз $count дні',
      one: 'праз $count дзень',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count тыдня',
      many: 'праз $count тыдняў',
      few: 'праз $count тыдні',
      one: 'праз $count тыдзень',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count месяца',
      many: 'праз $count месяцаў',
      few: 'праз $count месяцы',
      one: 'праз $count месяц',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'праз $count года',
      many: 'праз $count гадоў',
      few: 'праз $count гады',
      one: 'праз $count год',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'толькі што';

  @override
  String get authorizedAppsTitle => 'Аўтарызаваныя праграмы';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Гэтыя праграмы маюць доступ да вашага ўліковага запісу $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Няма аўтарызаваных праграм';

  @override
  String get authorizedAppsEmptyDescription =>
      'Вы яшчэ не аўтарызавалі ніводнай праграмы для доступу да вашага ўліковага запісу.';

  @override
  String get authorizedAppsLoadError =>
      'Не ўдалося загрузіць аўтарызаваныя праграмы';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Аўтарызавана $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Выдадзеныя дазволы';

  @override
  String get authorizedAppsRevoke => 'Адклікаць';

  @override
  String get authorizedAppsRevokeTitle => 'Адклікаць доступ праграмы';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Вы сапраўды хочаце адклікаць доступ у $appName? Гэта праграма больш не будзе мець доступу да вашага ўліковага запісу.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Доступ да асноўнай інфармацыі вашага профілю (імя карыстальніка, аватар і г. д.)';

  @override
  String get authorizedAppsScopeEmail =>
      'Праглядаць ваш адрас электроннай пошты';

  @override
  String get authorizedAppsScopeGuilds => 'Праглядаць суполкі, у якіх вы ёсць';

  @override
  String get authorizedAppsScopeConnections =>
      'Праглядаць вашы падключаныя ўліковыя запісы';

  @override
  String get authorizedAppsScopeBot =>
      'Дадаць бота ў суполку з запытанымі дазволамі';

  @override
  String get authorizedAppsScopeAdmin =>
      'Доступ да адміністрацыйных канцавых кропак';

  @override
  String get applicationsTitle => 'Праграмы';

  @override
  String get applicationsCreate => 'Стварыць праграму';

  @override
  String get applicationsCreateSubmit => 'Стварыць';

  @override
  String get applicationsCreateClaimTooltip =>
      'Замацуйце за сабой уліковы запіс, каб ствараць праграмы.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прачытаць дакументацыю ($domain)';
  }

  @override
  String get applicationsLoadError => 'Не ўдалося загрузіць праграмы';

  @override
  String get applicationsLoadErrorDescription =>
      'Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get applicationsEmptyTitle => 'Пакуль няма праграм';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Стварыце сваю першую праграму, каб пачаць працу з $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Створана $date';
  }

  @override
  String get applicationsName => 'Назва праграмы';

  @override
  String get applicationsNameHint => 'Мая праграма';

  @override
  String get applicationsNameRequired => 'Патрэбна назва праграмы';

  @override
  String get applicationsBackToList => 'Назад да спіса';

  @override
  String get applicationsDetailLoadError =>
      'Не ўдалося загрузіць гэту праграму';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Паспрабуйце яшчэ раз або вярніцеся да спіса праграм.';

  @override
  String get applicationsId => 'ID праграмы';

  @override
  String get applicationsCopyId => 'Скапіяваць ID';

  @override
  String get applicationsSecretsTitle => 'Сакрэты і маркёры';

  @override
  String get applicationsSecretsDescription =>
      'Захоўвайце іх у бяспецы. Калі стварыць іх нанава, цяперашнія інтэграцыі перастануць працаваць.';

  @override
  String get applicationsClientSecret => 'Сакрэт кліента';

  @override
  String get applicationsBotToken => 'Токен бота';

  @override
  String get applicationsRegenerate => 'Стварыць нанава';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Стварыць сакрэт кліента нанава?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Стварыць маркёр бота нанава?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Калі стварыць нанава, цяперашні сакрэт перастане дзейнічаць. Абнавіце ўвесь код, які выкарыстоўвае старое значэнне.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Калі стварыць нанава, цяперашні маркёр перастане дзейнічаць. Абнавіце ўвесь код, які выкарыстоўвае старое значэнне.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Сакрэт кліента створаны нанава. Абнавіце ўвесь код, які выкарыстоўвае стары сакрэт.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токен бота створаны нанава. Абнавіце ўвесь код, які выкарыстоўвае стары маркёр.';

  @override
  String get applicationsRegenerateFailed =>
      'Не ўдалося стварыць сакрэт нанава';

  @override
  String get applicationsInfoTitle => 'Інфармацыя пра праграму';

  @override
  String get applicationsInfoDescription =>
      'Асноўныя налады і дазволеныя URI перанакіравання.';

  @override
  String get applicationsPublicBot => 'Публічны бот';

  @override
  String get applicationsPublicBotDescription =>
      'Дазволіць усім запрашаць гэтага бота ў свае суполкі.';

  @override
  String get applicationsRequireCodeGrant => 'Патрабаваць выдачы кода OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Пры запрашэнні гэтага бота патрэбны URI перанакіравання і код аўтарызацыі.';

  @override
  String get applicationsRedirectUris => 'URI перанакіравання';

  @override
  String get applicationsAddRedirect => 'Дадаць перанакіраванне';

  @override
  String get applicationsDeleteRedirect => 'Выдаліць URI перанакіравання';

  @override
  String get applicationsBotProfileTitle => 'Профіль бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, тэг і пашыраныя звесткі профілю для вашага бота.';

  @override
  String get applicationsBotAvatar => 'Аватар бота';

  @override
  String get applicationsUsernameRequired => 'Патрэбна імя карыстальніка';

  @override
  String get applicationsUsernameTooLong =>
      'Імя карыстальніка мусіць змяшчаць не больш за 32 сімвалы';

  @override
  String get applicationsUsernameInvalid =>
      'Імя карыстальніка можа змяшчаць толькі літары, лічбы і падкрэсліванні';

  @override
  String get applicationsBotUsername => 'Імя карыстальніка бота';

  @override
  String get applicationsDiscriminator => 'Дыскрымінатар';

  @override
  String get applicationsBotBio => 'Пра бота';

  @override
  String get applicationsBotBioHint =>
      'Карысны бот, які робіць дзівосныя рэчы!';

  @override
  String get applicationsNoBotBanner => 'Няма банера бота';

  @override
  String get applicationsFriendlyBot => 'Сяброўскі бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Дазволіць карыстальнікам адпраўляць гэтаму боту запыты ў сябры для ручнога ўхвалення.';

  @override
  String get applicationsManualFriendApproval =>
      'Патрабаваць ручнога ўхвалення запытаў у сябры';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Запыты ў сябры да гэтага бота патрабуюць ручнога ўхвалення.';

  @override
  String get applicationsOauthBuilderTitle => 'Канструктар URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Складзіце URL аўтарызацыі з вобласцямі доступу і дазволамі.';

  @override
  String get applicationsScopes => 'Вобласці доступу';

  @override
  String get applicationsRedirectUri => 'URI перанакіравання';

  @override
  String get applicationsSelectRedirectUri => 'Выберыце URI перанакіравання';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI перанакіравання абавязковы, бо гэты бот патрабуе выдачы кода OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI перанакіравання абавязковы, калі выкарыстоўваецца не толькі вобласць доступу bot.';

  @override
  String get applicationsBotPermissions => 'Дазволы бота';

  @override
  String get applicationsAuthorizeUrl => 'URL аўтарызацыі';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Выберыце вобласці доступу (і URI перанакіравання, калі патрэбна)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Скапіяваць URL аўтарызацыі';

  @override
  String get applicationsCopiedUrl => 'URL скапіяваны ў буфер абмену';

  @override
  String get applicationsDangerTitle => 'Небяспечная зона';

  @override
  String get applicationsDangerSubtitle =>
      'Гэта дзеянне нельга адмяніць. Выдаленне праграмы выдаляе і яе бота.';

  @override
  String get applicationsDangerHelper =>
      'Пасля выдалення праграма і яе ўліковыя даныя будуць выдалены назаўсёды.';

  @override
  String get applicationsDelete => 'Выдаліць праграму';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Вы сапраўды хочаце выдаліць $name? Гэта дзеянне нельга адмяніць. Усе звязаныя даныя, у тым ліку карыстальнік-бот, будуць выдалены назаўсёды.';
  }

  @override
  String get applicationsDeleteFailed => 'Не ўдалося выдаліць праграму';

  @override
  String get applicationsUpdated => 'Праграма паспяхова абноўлена';

  @override
  String get applicationsNoChanges => 'Няма змен для захавання';

  @override
  String get applicationsSearchBots => 'Праграмы і боты';

  @override
  String get applicationsSearchBotsDescription =>
      'Стварайце праграмы і ботаў для свайго ўліковага запісу і кіруйце імі';

  @override
  String get applicationsSearchInfoDescription =>
      'Рэдагаваць асноўныя звесткі праграмы і URI перанакіравання';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Змяніць аватар, тэг, біяграфію і банер бота, а таксама паводзіны запытаў у сябры';

  @override
  String get applicationsSearchOauthDescription =>
      'Стварыце URL аўтарызацыі з абласцямі доступу, перанакіраваннямі і дазволамі бота';

  @override
  String get applicationsSearchSecretsDescription =>
      'Праглядаць і ствараць нанава сакрэты кліента і маркёры ботаў';

  @override
  String get applicationsSearchBotsKeyword => 'Боты';

  @override
  String get applicationsSearchDocumentation => 'Дакументацыя';

  @override
  String get blockedUsersTitle => 'Заблакіраваныя карыстальнікі';

  @override
  String get blockedUsersDescription =>
      'Заблакіраваныя карыстальнікі не могуць адпраўляць вам запыты ў сябры або пісаць вам асабістыя паведамленні.';

  @override
  String get blockedUsersEmptyTitle => 'Няма заблакіраваных карыстальнікаў';

  @override
  String get blockedUsersEmptyDescription => 'Вы яшчэ нікога не заблакіравалі.';

  @override
  String get blockedUsersLoadError =>
      'Не ўдалося загрузіць заблакіраваных карыстальнікаў';

  @override
  String get blockedUsersUnblock => 'Разблакіраваць';

  @override
  String get blockedUsersUnblockTitle => 'Разблакіраваць карыстальніка';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Вы сапраўды хочаце разблакіраваць $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Скапіяваць імя карыстальніка';

  @override
  String get blockedUsersCopyId => 'Скапіяваць ID карыстальніка';

  @override
  String get userProfileLoadError => 'Не ўдалося загрузіць профіль';

  @override
  String get userProfileLoading => 'Загрузка профілю';

  @override
  String get userProfileRetry => 'Паўтарыць';

  @override
  String get userProfileMessage => 'Паведамленне';

  @override
  String get userProfileVoiceCall => 'Галасавы выклік';

  @override
  String get userProfileVideoCall => 'Відэавыклік';

  @override
  String get userProfileEditProfile => 'Рэдагаваць профіль';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Супрацоўнік $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Каманда суполкі $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партнёр $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Паляўнічы за памылкамі $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Падпісчык $premiumProductFullName з $date';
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
    return '$productName Visionary з $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Агульныя сябры ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Агульныя суполкі ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Агульныя сябры';

  @override
  String get userProfileMutualCommunitiesTitle => 'Агульныя суполкі';

  @override
  String get userProfileNoMutualFriends => 'Агульныя сябры не знойдзены.';

  @override
  String get userProfileNoMutualCommunities => 'Агульныя суполкі не знойдзены.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Псеўданім: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Адкрыць асабісты чат';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Вы заблакіравалі $username. Вы не зможаце адпраўляць паведамленні, пакуль не разблакіруеце гэтага карыстальніка.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Разблакіраваць';

  @override
  String get userProfileOpenDm => 'Адкрыць асабісты чат';

  @override
  String get userProfileNoteTitle => 'Заўвага';

  @override
  String get userProfileNoteVisibility => '(бачна толькі вам)';

  @override
  String get userProfileNoteSave => 'Захаваць';

  @override
  String get userProfileNoteDelete => 'Выдаліць';

  @override
  String get userProfileMemberSince => 'Дата далучэння';

  @override
  String get userProfileAboutMe => 'Пра мяне';

  @override
  String get userProfileRoles => 'Ролі';

  @override
  String get memberRoleAdd => 'Дадаць ролю';

  @override
  String memberRoleRemove(String roleName) {
    return 'Прыбраць ролю $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'У гэтага карыстальніка няма роляў у гэтай суполцы.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Пакуль няма роляў. Дадайце ролі ў раздзеле $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Няма даступных роляў';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Зараз у гэтай суполцы няма роляў, якія можна прызначыць, але вы можаце стварыць новую ролю ў раздзеле $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Налады суполкі';

  @override
  String get guildSettingsRolesTab => 'Ролі';

  @override
  String get memberRolesConfirmOk => 'Добра';

  @override
  String get userProfileLocalTime => 'Мясцовы час';

  @override
  String get profileLocalTimeSettingsTitle => 'Мясцовы час у профілі';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Задайце часавы пояс адзін раз, каб $productName мог падтрымліваць ваша зрушэнне ад UTC актуальным пры пераходзе на летні і зімовы час. Іншыя бачаць толькі зрушэнне ад UTC, а не дакладны ідэнтыфікатар часавага пояса.';
  }

  @override
  String get profileLocalTimeEditButton => 'Змяніць мясцовы час у профілі';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часавы пояс';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Выберыце часавы пояс, паводле якога $productName вылічвае ваша зрушэнне ад UTC, каб паказваць мясцовы час у профілі.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Пошук часавых паясоў';

  @override
  String get profileLocalTimeNotSet => 'Не зададзены';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Іншыя бачаць толькі ваша цяперашняе зрушэнне ад UTC, калі вы вырашыце паказваць мясцовы час у профілі. Яны не бачаць дакладны ідэнтыфікатар вашага часавага пояса, напрыклад $timezoneIdentifierExample. $productName захоўвае гэты ідэнтыфікатар толькі для таго, каб зрушэнне аўтаматычна абнаўлялася пры пераходзе на летні і зімовы час.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Усе';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Дазволіць бачыць ваш мясцовы час усім, хто можа праглядаць ваш поўны профіль';

  @override
  String get profileLocalTimePrivacyFriends => 'Сябры';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Дазволіць сябрам бачыць ваш мясцовы час';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Удзельнікі суполкі';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Дазволіць бачыць ваш мясцовы час удзельнікам суполак, у якіх вы ёсць';

  @override
  String get userProfileSameTimeAsYou => 'Той жа час, што і ў вас';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Апярэджвае вас на $duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Адстае ад вас на $duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours гадзіны',
      many: '$hours гадзін',
      few: '$hours гадзіны',
      one: '$hours гадзіна',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвіліны',
      many: '$minutes хвілін',
      few: '$minutes хвіліны',
      one: '$minutes хвіліна',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours гадзіны',
      many: '$hours гадзін',
      few: '$hours гадзіны',
      one: '$hours гадзіна',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвіліны',
      many: '$minutes хвілін',
      few: '$minutes хвіліны',
      one: '$minutes хвіліна',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Скапіяваць імя карыстальніка';

  @override
  String get userProfileCopyUserId => 'Скапіяваць ID карыстальніка';

  @override
  String get userProfileViewMainProfile => 'Адкрыць асноўны профіль';

  @override
  String get userProfileViewCommunityProfile => 'Паглядзець профіль у суполцы';

  @override
  String get userProfileBlockUser => 'Заблакіраваць карыстальніка';

  @override
  String get userProfileUnblockUser => 'Разблакіраваць карыстальніка';

  @override
  String get userProfileRemoveFriend => 'Выдаліць з сяброў';

  @override
  String get userProfileBlockConfirmTitle => 'Заблакіраваць карыстальніка';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Вы сапраўды хочаце заблакіраваць $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Разблакіраваць карыстальніка';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Вы сапраўды хочаце разблакіраваць $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Выдаліць з сяброў';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Вы сапраўды хочаце выдаліць $username з сяброў?';
  }

  @override
  String get userProfileFailedSaveNote => 'Не ўдалося захаваць нататку';

  @override
  String get userProfileChangeNickname => 'Змяніць псеўданім';

  @override
  String get userProfileKick => 'Выгнаць';

  @override
  String get userProfileBan => 'Забаніць';

  @override
  String get userProfileTimeout => 'Тайм-аўт';

  @override
  String get userProfileRemoveTimeout => 'Зняць тайм-аўт';

  @override
  String get userProfileTransferOwnership => 'Перадаць правы ўладальніка';

  @override
  String get userProfileReportMessage => 'Паскардзіцца на паведамленне';

  @override
  String get userProfileReportUserProfile => 'Паскардзіцца на профіль';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Выгнаць $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Вы сапраўды хочаце выгнаць $username? Гэты карыстальнік зможа далучыцца зноў па новым запрашэнні.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Зняць тайм-аўт?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Пасля зняцця тайм-аўту $username зноў зможа адпраўляць паведамленні, ставіць рэакцыі і далучацца да галасавых каналаў.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Перадаць правы ўладальніка?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Перадаць правы ўладальніка гэтай суполкі карыстальніку $username? Гэта дзеянне незваротнае, і вы страціце ўсе правы ўладальніка.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Забаніць $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Працягласць бану';

  @override
  String get userProfileBanCustomSecondsLabel => 'Свая працягласць (секунды)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Любое значэнне ад $min да $max секунд';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Выдаліць гісторыю паведамленняў';

  @override
  String get userProfileBanDeleteNone => 'Нічога не выдаляць';

  @override
  String get userProfileBanDelete24h => 'За апошнія 24 гадзіны';

  @override
  String get userProfileBanDelete7d => 'За апошнія 7 дзён';

  @override
  String get userProfileBanReasonLabel => 'Прычына (неабавязкова)';

  @override
  String get userProfileBanReasonHint => 'Увядзіце прычыну бану';

  @override
  String get userProfileBanSubmit => 'Забаніць удзельніка';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Тайм-аўт для $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Працягласць тайм-аўту';

  @override
  String get userProfileTimeoutSubmit => 'Даць тайм-аўт удзельніку';

  @override
  String get userProfileNicknameLabel => 'Псеўданім';

  @override
  String get userProfileNicknameHint => 'Увядзіце псеўданім';

  @override
  String get userProfileNicknameSave => 'Захаваць';

  @override
  String userProfileKickSuccess(String username) {
    return 'Карыстальнік $username выгнаны';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Карыстальнік $username забанены';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Карыстальніку $username дадзены тайм-аўт';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Тайм-аўт для $username зняты';
  }

  @override
  String get userProfileNicknameSuccess => 'Псеўданім абноўлены';

  @override
  String get userProfileTransferSuccess => 'Правы ўладальніка перададзены';

  @override
  String get durationPermanent => 'Назаўсёды';

  @override
  String get duration60Seconds => '60 секунд';

  @override
  String get duration5Minutes => '5 хвілін';

  @override
  String get duration10Minutes => '10 хвілін';

  @override
  String get duration1Hour => '1 гадзіна';

  @override
  String get duration12Hours => '12 гадзін';

  @override
  String get duration1Day => '1 дзень';

  @override
  String get duration3Days => '3 дні';

  @override
  String get duration5Days => '5 дзён';

  @override
  String get duration1Week => '1 тыдзень';

  @override
  String get duration2Weeks => '2 тыдні';

  @override
  String get duration1Month => '1 месяц';

  @override
  String get durationCustom => 'Уласнае…';

  @override
  String typingIndicatorOne(String name) {
    return '$name піша...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 і $name2 пішуць...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 і $name3 пішуць...';
  }

  @override
  String get typingIndicatorMultiple => 'Некалькі чалавек набіраюць тэкст...';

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
      'Збіраецца жменька клавіятурных ваяўнікоў...';

  @override
  String get typingIndicatorSymphony => 'Пачалася сімфонія пстрычак клавіш...';

  @override
  String get typingIndicatorFiesta => 'Тут сапраўдная фіеста набору тэксту';

  @override
  String get typingIndicatorApocalypse => 'Ого, гэта апакаліпсіс набору тэксту';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Рады, што вы тут, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Вітаем, $username! Адчувайце сябе як дома.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Прывітанне, $username! Рады, што вы з намі.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Прывітанне, $username! Далучайцеся, калі будзеце гатовыя.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Прывітанне, $username! Рады вас тут бачыць!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Прывітанне, $username! Спадзяёмся, вам тут спадабаецца.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Прывітанне, $username! Сардэчна запрашаем на борт!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Добра, што вы да нас дабраліся, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Сардэчна запрашаем, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Вітаем, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Вітаем, $username! Мы рады, што вы тут.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Вітаем, $username! Спадзяёмся, вам тут спадабаецца.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Вітаем, $username! Ваша наступная размова пачынаецца тут.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Вітаем, $username. Мы рады, што вы з намі.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Рады вас бачыць, $username! Заходзьце.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Вы тут, $username! Рады, што вы з намі.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Вы тут, $username! Пачынаем.';
  }

  @override
  String get relativeTimeShortNow => 'цяпер';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
      many: '$count хв',
      few: '$count хв',
      one: '$count хв',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадз',
      many: '$count гадз',
      few: '$count гадз',
      one: '$count гадз',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дн',
      many: '$count дз',
      few: '$count дн',
      one: '$count дз',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мес',
      many: '$count мес',
      few: '$count мес',
      one: '$count мес',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count г.',
      many: '$count г.',
      few: '$count г.',
      one: '$count г.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Мае прылады';

  @override
  String get linkedDevicesDescription =>
      'Тут паказаны ўсе прылады, з якіх цяпер выкананы ўваход у ваш уліковы запіс. Адклічце сеансы, якіх вы не пазнаяце.';

  @override
  String get linkedDevicesCurrentDevice => 'Цяперашняя прылада';

  @override
  String get linkedDevicesOtherDevices => 'Іншыя прылады';

  @override
  String get linkedDevicesEnterSelection => 'Уключыць рэжым выбару';

  @override
  String get linkedDevicesExitSelection => 'Выйсці з рэжыму выбару';

  @override
  String get linkedDevicesSelectAll => 'Вылучыць усё';

  @override
  String get linkedDevicesClearSelection => 'Ачысціць выбар';

  @override
  String get linkedDevicesRevokeTooltip => 'Адклікаць прыладу';

  @override
  String get linkedDevicesSignOutAll => 'Выйсці на ўсіх іншых прыладах';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйсці на $count прылады',
      many: 'Выйсці на $count прыладах',
      few: 'Выйсці на $count прыладах',
      one: 'Выйсці на $count прыладзе',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выхад на $count прылады',
      many: 'Выхад на $count прыладах',
      few: 'Выхад на $count прыладах',
      one: 'Выхад на $count прыладзе',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Выйсці на ўсіх іншых прыладах';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'На выбраных прыладах будзе выкананы выхад з вашага ўліковага запісу. На іх трэба будзе ўвайсці зноў.',
      many:
          'На выбраных прыладах будзе выкананы выхад з вашага ўліковага запісу. На іх трэба будзе ўвайсці зноў.',
      few:
          'На выбраных прыладах будзе выкананы выхад з вашага ўліковага запісу. На іх трэба будзе ўвайсці зноў.',
      one:
          'На выбраных прыладах будзе выкананы выхад з вашага ўліковага запісу. На іх трэба будзе ўвайсці зноў.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Выбраныя прылады выйдуць з вашага ўліковага запісу. На іх трэба будзе ўвайсці зноў.';

  @override
  String get linkedDevicesSignOutConfirm => 'Працягнуць';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'На ўсіх прыладах, з якіх вы выйдзеце, трэба будзе ўвайсці зноў';

  @override
  String get linkedDevicesLoadErrorTitle => 'Памылка сеткі';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Узніклі праблемы з падключэннем да прасторава-часавага кантынууму. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прылады адключаны',
      many: 'Прылады адключаны',
      few: 'Прылады адключаны',
      one: 'Прылады адключаны',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Не ўдалося выйсці. Паспрабуйце яшчэ раз.';

  @override
  String get linkedDevicesUnknownOs => 'Невядомая АС';

  @override
  String get linkedDevicesUnknownPlatform => 'Невядомая платформа';

  @override
  String get linkedDevicesViewDetails => 'Паглядзець падрабязнасці';

  @override
  String get linkedDevicesDetailsTitle => 'Звесткі пра прыладу';

  @override
  String get linkedDevicesDetailsDevice => 'Прылада';

  @override
  String get linkedDevicesDetailsClient => 'Кліент';

  @override
  String get linkedDevicesDetailsLocation => 'Месцазнаходжанне';

  @override
  String get linkedDevicesDetailsIp => 'IP-адрас';

  @override
  String get linkedDevicesDetailsLastUsed => 'Апошняе выкарыстанне';

  @override
  String get linkedDevicesCurrentSession => 'Цяперашні сеанс';

  @override
  String get linkedDevicesUnknown => 'Невядома';

  @override
  String get slowmodeStatusEnabled => 'Уключаны павольны рэжым';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Павольны рэжым актыўны ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Зададзены павольны рэжым: $durationLabel, але на вас ён не распаўсюджваецца.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Зададзены павольны рэжым: $durationLabel. Пачакайце, перш чым адпраўляць наступнае паведамленне.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Для гэтага канала зададзены павольны рэжым: $durationLabel.';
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
      'Вы не можаце адпраўляць паведамленні ў гэтым канале.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Сістэмныя аб’явы ад каманды $productName. Адказваць тут нельга.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Перапіска ў гэтай суполцы часова прыпынена.';

  @override
  String get channelComposerBarrierTimedOut =>
      'У вас тайм-аўт. Паведамленні, рэакцыі і галасавая сувязь прыпынены да канца тайм-аўту.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Каб пісаць паведамленні ў гэтай суполцы, замацуйце за сабой уліковы запіс.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Каб пісаць паведамленні ў гэтай суполцы, пацвердзіце адрас электроннай пошты.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Ваш уліковы запіс занадта новы, каб адпраўляць паведамленні ў гэтай суполцы.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Вы яшчэ недастаткова доўга ў гэтай суполцы, каб адпраўляць паведамленні.';

  @override
  String get channelComposerBarrierVerifyEmail =>
      'Пацвердзіць электронную пошту';

  @override
  String get accountLimitedNotice =>
      'Адпраўка паведамленняў у вашым уліковым запісе прыпынена. Праверце электронную пошту: каб працягнуць, трэба зрабіць адзін хуткі крок.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Праблема з SMS';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Напішыце на $supportEmail, і чалавек з нашай каманды праверыць ваш уліковы запіс. Таксама можна адказаць на ліст, які мы вам адправілі.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Краіна, дзе вы знаходзіцеся';

  @override
  String get messagingPausedHelpCopyDetails => 'Скапіяваць звесткі';

  @override
  String get messagingPausedHelpEmailSupport => 'Напісаць у службу падтрымкі';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID уліковага запісу: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Імя карыстальніка: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Уліковы запіс створаны: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Краіна: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Гэтыя файлы занадта вялікія, каб адправіць іх разам';

  @override
  String get chatAttachmentDropToUpload => 'Адпусціце файлы, каб загрузіць іх';

  @override
  String get chatAttachmentDropToSend =>
      'Адпусціце файлы, каб адразу адправіць іх';

  @override
  String get voiceMessageTitle => 'Галасавое паведамленне';

  @override
  String get voiceMessageHoldHint =>
      'Утрымлівайце, каб запісаць. Перацягніце ў кошык, каб выдаліць, правядзіце ўверх, каб замацаваць запіс, або адпусціце, каб адправіць.';

  @override
  String get voiceMessageDiscard => 'Выдаліць галасавое паведамленне';

  @override
  String get voiceMessageSend => 'Адправіць галасавое паведамленне';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не ўдаецца пачаць запіс. Дазвольце доступ да мікрафона.';

  @override
  String get voiceMessageMicInUse =>
      'Каб запісаць галасавое паведамленне, пакіньце галасавы выклік.';

  @override
  String get voiceMessageRecordingFailed =>
      'Не ўдалося запісаць. Паспрабуйце яшчэ раз.';

  @override
  String get voiceMessageSendFailed =>
      'Не ўдалося адправіць галасавое паведамленне. Паспрабуйце яшчэ раз.';

  @override
  String get voiceMessagePlay => 'Прайграць';

  @override
  String get voiceMessagePause => 'Паўза';

  @override
  String get voiceMessageSeekForward => 'Перамотаць наперад';

  @override
  String get voiceMessageSeekBackward => 'Перамотаць назад';

  @override
  String get chatAttachmentEditTitle => 'Рэдагаваць далучэнне';

  @override
  String get chatAttachmentFilenameLabel => 'Назва файла';

  @override
  String get chatAttachmentDescriptionLabel => 'Апісанне';

  @override
  String get chatAttachmentDescriptionHint =>
      'Альтэрнатыўны тэкст (неабавязкова)';

  @override
  String get chatAttachmentSpoilerLabel => 'Пазначыць як спойлер';

  @override
  String get chatAttachmentRemove => 'Прыбраць далучэнне';

  @override
  String get chatAttachmentDownload => 'Спампаваць';

  @override
  String get chatAttachmentDownloadedToast => 'Захавана ў «Фота»';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Не ўдалося спампаваць далучэнне';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'Каб захаваць гэта далучэнне, дайце $productName доступ да фотатэкі.';
  }

  @override
  String get chatAttachmentExpiredTooltip =>
      'Тэрмін дзеяння далучэння скончыўся';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгарнуць ($count радка)',
      many: 'Разгарнуць ($count радкоў)',
      few: 'Разгарнуць ($count радкі)',
      one: 'Разгарнуць ($count радок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Згарнуць ($count радка)',
      many: 'Згарнуць ($count радкоў)',
      few: 'Згарнуць ($count радкі)',
      one: 'Згарнуць ($count радок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгарнуць ($count радка)',
      many: 'Разгарнуць ($count радкоў)',
      few: 'Разгарнуць ($count радкі)',
      one: 'Разгарнуць ($count радок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Згарнуць ($count радка)',
      many: 'Згарнуць ($count радкоў)',
      few: 'Згарнуць ($count радкі)',
      one: 'Згарнуць ($count радок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (засталося $count радка)',
      many: '... (засталося $count радкоў)',
      few: '... (засталіся $count радкі)',
      one: '... (застаўся $count радок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (засталося $count радка)',
      many: '... (засталося $count радкоў)',
      few: '... (засталіся $count радкі)',
      one: '... (застаўся $count радок)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Паглядзець увесь файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Змяніць мову';

  @override
  String get chatTextualPreviewSearchLanguage => 'Пошук мовы…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Падсвятленне сінтаксісу';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Нічога не знойдзена';

  @override
  String get chatTextualPreviewMoreOptions => 'Іншыя параметры';

  @override
  String get chatTextualPreviewWrapText => 'Пераносіць тэкст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файл занадта вялікі для папярэдняга прагляду (ліміт — $previewLimitKb КБ).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Не ўдалося загрузіць папярэдні прагляд.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Звычайны тэкст';

  @override
  String get chatTextualPreviewCopy => 'Скапіяваць';

  @override
  String get chatAttachmentSourceGallery => 'Галерэя';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Выбраць файлы';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Паказаць спойлер';

  @override
  String get matureMediaRevealButton => 'Паказаць';

  @override
  String get matureMediaRevealLabel => 'Паказаць адчувальныя медыя';

  @override
  String get matureMediaAppLockedLabel =>
      'Адчувальныя медыя на iPhone і iPad схаваны.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Адчувальныя медыя схаваны для вашага ўліковага запісу.';

  @override
  String get matureContentTitle => 'Змесціва для дарослых';

  @override
  String get matureCommunityTitle => 'Суполка для дарослых';

  @override
  String get matureCategoryTitle => 'Катэгорыя для дарослых';

  @override
  String get matureChannelTitle => 'Канал для дарослых';

  @override
  String get communityContentWarningTitle => 'Папярэджанне аб змесціве суполкі';

  @override
  String get categoryContentWarningTitle =>
      'Папярэджанне аб змесціве катэгорыі';

  @override
  String get channelContentWarningTitle => 'Папярэджанне аб змесціве канала';

  @override
  String get defaultContentWarningBody => 'Тут ёсць адчувальнае змесціва.';

  @override
  String get matureCommunityBody =>
      'Гэта суполка пазначана як суполка са змесцівам для дарослых і можа змяшчаць матэрыялы, якія некаторым карыстальнікам могуць не падысці.';

  @override
  String get matureCategoryBody =>
      'Гэта катэгорыя пазначана як катэгорыя са змесцівам для дарослых і можа змяшчаць матэрыялы, якія некаторым карыстальнікам могуць не падысці.';

  @override
  String get matureChannelBody =>
      'Гэты канал пазначаны як канал са змесцівам для дарослых і можа змяшчаць матэрыялы, якія некаторым карыстальнікам могуць не падысці.';

  @override
  String get matureVoiceChannelBody =>
      'Гэты галасавы канал пазначаны як канал са змесцівам для дарослых і можа змяшчаць матэрыялы, якія некаторым карыстальнікам могуць не падысці.';

  @override
  String get matureLinkChannelBody =>
      'Гэты канал-спасылка пазначаны як канал са змесцівам для дарослых і можа адкрываць матэрыялы, якія некаторым карыстальнікам могуць не падысці.';

  @override
  String get matureCommunityUnavailableBody =>
      'Гэта суполка для дарослых недаступная для вашага ўліковага запісу.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Уключыце суполкі і каналы з узроставымі абмежаваннямі на $webAddress у браўзеры або ў настольнай праграме. Да таго часу ў праграме для iOS яны застаюцца схаванымі.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Гэта катэгорыя для дарослых недаступная для вашага ўліковага запісу.';

  @override
  String get matureChannelUnavailableBody =>
      'Гэты канал для дарослых недаступны для вашага ўліковага запісу.';

  @override
  String get matureContentAppLockedBody =>
      'Змесціва 18+ на iPhone і iPad выключана. Каб праглядаць тут суполкі і каналы з адзнакай 18+, адкрыйце Fluxer у вэб-версіі або на камп’ютары, перайдзіце ў раздзел «Прыватнасць» у наладах і ўключыце «Дазволіць змесціва 18+ на iPhone і iPad».';

  @override
  String get matureMessageHiddenPreview => 'Паведамленне ў канале 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer недаступны для гэтага ўліковага запісу';

  @override
  String get ageRangeUnderMinimumBody =>
      'Паводле ўзроставага дыяпазону, які перадае ваш Apple Account, вам менш за 13 гадоў. Fluxer прызначаны толькі для людзей ад 13 гадоў.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Паводле ўзроставага дыяпазону, які перадае ваш Google Account, вам менш за 13 гадоў. Fluxer прызначаны толькі для людзей ад 13 гадоў.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Змесціва для дарослых застаецца выключаным, бо паводле ўзроставага дыяпазону ў вашым Apple Account вам менш за 18 гадоў. Дыяпазон застаецца на гэтай прыладзе і не адпраўляецца ў Fluxer.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Змесціва для дарослых застаецца выключаным, бо паводле ўзроставага дыяпазону ў вашым Google Account вам менш за 18 гадоў. Дыяпазон застаецца на гэтай прыладзе і не адпраўляецца ў Fluxer.';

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
      'Каб Fluxer мог выкарыстаць ваш узроставы дыяпазон, ва ўліковым запісе павінна быць указана дата нараджэння.';

  @override
  String get matureContentProceedButton => 'Працягнуць';

  @override
  String get matureContentUnderstandButton => 'Зразумела';

  @override
  String get matureContentOpenLinkButton => 'Адкрыць спасылку';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Асабістыя паведамленні ад сяброў';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Асабістыя паведамленні ад іншых';

  @override
  String get sensitiveContentGuildLabel => 'Паведамленні ў каналах суполак';

  @override
  String get sensitiveContentFilterShow => 'Паказаць';

  @override
  String get sensitiveContentFilterBlur => 'Размыццё';

  @override
  String get sensitiveContentFilterBlock => 'Заблакіраваць';

  @override
  String get sensitiveContentResetButton => 'Скінуць';

  @override
  String get sensitiveContentSaveButton => 'Захаваць';

  @override
  String get sensitiveContentAppLockedHint =>
      'Каб выбраць тут «Паказаць», адкрыйце Fluxer у вэб-версіі або на камп’ютары, перайдзіце ў раздзел «Прыватнасць» у наладах і ўключыце «Дазволіць змесціва 18+ на iPhone і iPad».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлаў',
      few: '$count файлаў',
      one: '$count файла',
    );
    return 'Запампоўванне $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Тэрмін дзеяння сканчаецца $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Тэрмін дзеяння сканчаецца паміж $start і $end';
  }

  @override
  String get connectionsTitle => 'Падключэнні';

  @override
  String connectionsDescription(String productName) {
    return 'Падключайце знешнія ўліковыя запісы і дамены да свайго профілю $productName. Пацверджаныя падключэнні будуць бачныя іншым у вашым профілі.';
  }

  @override
  String get connectionsEmptyTitle => 'Пакуль няма падключэнняў';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Падключыце ўліковы запіс Bluesky або пацвердзіце валоданне даменам, каб паказаць іх у сваім профілі.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Пацвердзіце валоданне даменам, каб паказваць яго ў сваім профілі.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Дамен';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Дадаць падключэнне Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Дадаць падключэнне дамена';

  @override
  String get connectionEdit => 'Рэдагаваць';

  @override
  String get connectionRemove => 'Прыбраць';

  @override
  String get connectionVerifiedLabel => 'Гэта падключэнне пацверджана.';

  @override
  String get connectionUnverifiedLabel => 'Гэта падключэнне не пацверджана.';

  @override
  String get connectionAddTitle => 'Дадаць падключэнне';

  @override
  String get connectionTypeLabel => 'Тып падключэння';

  @override
  String get connectionHandleLabel => 'Імя карыстальніка';

  @override
  String get connectionDomainLabel => 'Дамен';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'У вас ужо ёсць гэта падключэнне.';

  @override
  String get connectionConnectBluesky => 'Падключыць праз Bluesky';

  @override
  String get connectionContinue => 'Працягнуць';

  @override
  String get connectionVerifyTitle => 'Пацвердзіць падключэнне';

  @override
  String get connectionVerifyInstructions =>
      'Каб пацвердзіць валоданне даменам, выкарыстайце запіс ніжэй.';

  @override
  String get connectionDnsRecordTitle => 'Запіс DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Значэнне';

  @override
  String get connectionCopyHost => 'Скапіяваць хост';

  @override
  String get connectionCopyValue => 'Скапіяваць значэнне';

  @override
  String get connectionCopied => 'Скапіявана!';

  @override
  String get connectionTokenFileTitle => 'Размясціце файл маркёра';

  @override
  String get connectionTokenFileDescription =>
      'Спампуйце **fluxer-verification** і пакладзіце яго ў папку **.well-known**, каб мы маглі праверыць дамен.';

  @override
  String get connectionTokenFileDownload => 'Спампаваць fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'У файле ёсць маркёр праверкі, які мы атрымаем з **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Захаваць fluxer-verification';

  @override
  String get connectionVerifyButton => 'Пацвердзіць';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Рэдагаваць падключэнне';

  @override
  String get connectionEditDescription =>
      'Выберыце, хто можа бачыць гэта падключэнне ў вашым профілі.';

  @override
  String get connectionVisibilityEveryone => 'Усе';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Дазволіць усім бачыць гэта падключэнне ў вашым профілі';

  @override
  String get connectionVisibilityFriends => 'Сябры';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Дазволіць сябрам бачыць гэта падключэнне';

  @override
  String get connectionVisibilityCommunityMembers => 'Удзельнікі суполкі';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Дазволіць бачыць гэта падключэнне ўдзельнікам суполак, у якіх вы ёсць';

  @override
  String get connectionRemoveTitle => 'Выдаліць падключэнне';

  @override
  String get connectionRemoveDescription =>
      'Вы сапраўды хочаце выдаліць гэта падключэнне? Гэта дзеянне нельга адмяніць.';

  @override
  String get connectionRemoveConfirm => 'Прыбраць';

  @override
  String get connectionsLoadError => 'Не ўдалося загрузіць падключэнні';

  @override
  String get connectionsReorderError => 'Не ўдалося абнавіць парадак';

  @override
  String get connectionInitiateFailed =>
      'Не ўдалося пачаць праверку. Паспрабуйце яшчэ раз.';

  @override
  String get connectionVerifyFailed =>
      'Не ўдалося праверыць. Праверце запіс DNS і паспрабуйце яшчэ раз.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не ўдалося пачаць аўтарызацыю ў Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не ўдалося абнавіць падключэнне';

  @override
  String get connectionRemoveFailed => 'Не ўдалося выдаліць падключэнне';

  @override
  String get connectionTokenSavedToast => 'Файл fluxer-verification захаваны';

  @override
  String get connectionTokenSaveFailedToast => 'Не ўдалося захаваць файл';

  @override
  String get connectionEnterHandle => 'Увядзіце ідэнтыфікатар Bluesky.';

  @override
  String get connectionEnterDomain => 'Увядзіце дамен.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Прывяжыце свае ўліковыя запісы або пацвердзіце валоданне даменам, каб паказваць іх у сваім профілі.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Дадаць падключэнне $providerName';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Падключыць праз $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName адкрыецца ў браўзеры. Увайдзіце там, каб падключыць уліковы запіс.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Не ўдалося пачаць аўтарызацыю праз $providerName.';
  }

  @override
  String get connectionUnavailable => 'Больш недаступна';

  @override
  String get lookAndFeelThemeSectionTitle => 'Тэма';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Выберыце тэму: сістэмную, цёмную, «Вугаль» або светлую.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Высокі дынамічны дыяпазон';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Кіруйце тым, як HDR-выявы паказваюцца на маніторах з падтрымкай HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Поўны дынамічны дыяпазон';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Паказваць HDR-выявы з поўнай яркасцю і дыяпазонам колераў.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартны дыяпазон';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Пераводзіць HDR-выявы ў стандартны дыяпазон, змяншаючы пікавую яркасць.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Рэжым дысплэя з высокім дынамічным дыяпазонам';

  @override
  String get lookAndFeelThemeDark => 'Цёмная тэма';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Цёмная (састарэлая) тэма';

  @override
  String get lookAndFeelThemeCoal => 'Тэма «Вугаль»';

  @override
  String get lookAndFeelThemeLight => 'Светлая тэма';

  @override
  String get lookAndFeelThemeSystem => 'Сістэмная тэма';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Сінхранізаваць тэму паміж прыладамі';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Калі ўключана, змены тэмы сінхранізуюцца на ўсіх вашых прыладах. Калі выключана, гэта прылада выкарыстоўвае ўласную наладу тэмы.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Сістэмная тэма аўтаматычна выключае сінхранізацыю, каб на гэтай прыладзе тэма адпавядала сістэмнай наладзе.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Выкарыстоўваць колеры Material You';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Афарбоўваць тэму сістэмнымі колерамі прылады.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не ўдалося сінхранізаваць тэму з вашым уліковым запісам. Паспрабуйце яшчэ раз.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Колеры тэмы';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Дапасуйце асобныя колеры тэмы для гэтай прылады.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Рэдагаванне: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Сінхранізацыя з Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Выкарыстоўваць колеры з Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Калі ўключана, змены колераў у Theme Studio на камп’ютары прымяняюцца на гэтай прыладзе. Калі выключана, гэта прылада захоўвае свае колеры.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Адпраўляць змены колераў у Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Калі ўключана, колеры, якія вы змяняеце тут, сінхранізуюцца з Theme Studio на іншых вашых прыладах. Калі выключана, Theme Studio на камп’ютары захоўвае свае колеры.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Змены колераў з Theme Studio на камп’ютары не будуць прымяняцца на гэтай прыладзе.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Асноўныя колеры';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Калі ў вас усталяваны шпалеры чата, гэтага колеру не будзе відаць.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Скінуць усе колеры для $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Скінуць колеры тэмы?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Вашы ўласныя колеры для $mode на гэтай прыладзе будуць выдалены.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Брэнд і кнопкі';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат і паведамленні';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Бакавыя панэлі і навігацыя';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Тэкст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Загалоўкі';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Статус';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Убудаванні і згадванні';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Акцэнты і папярэджанні';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Паверхні і элементы кіравання';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Маштабаванне шрыфту чата';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Наладзьце памер шрыфту ў вобласці чата.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Памер шрыфту чата';

  @override
  String get lookAndFeelAppZoomTitle => 'Маштаб праграмы';

  @override
  String get lookAndFeelAppZoomDescription => 'Наладзьце маштаб праграмы.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Шпалеры чата';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Выберыце фон для чата. Ён захоўваецца толькі на гэтай прыладзе.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Гэта налада захоўваецца толькі на гэтай прыладзе';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Шпалеры чата захоўваюцца толькі на гэтай прыладзе і не сінхранізуюцца з іншымі прыладамі.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Прадвызначана';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Уласная выява';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Зорнае поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Колер $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градыент $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Зацямненне шпалер';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не ўдалося зрабіць гэту выяву шпалерамі.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Паведамленні';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Выберыце, як паказваюцца паведамленні ў каналах чата.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Прамежак паміж групамі паведамленняў';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing пкс';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return 'Пікселяў: $value';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Рэжым адлюстравання паведамленняў';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Зручны';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Прасторны макет з выразным візуальным падзелам паміж паведамленнямі.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Шчыльны';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Найбольш паведамленняў на экране з мінімальнымі водступамі.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Схаваць аватары карыстальнікаў';

  @override
  String get lookAndFeelInterfaceTitle => 'Інтэрфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Дапасуйце элементы інтэрфейсу і паводзіны.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Індыкатары набору ў спісе каналаў';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Выберыце, як індыкатары набору паказваюцца ў спісе каналаў, калі хтосьці піша ў канале.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Індыкатар набору + аватары';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Паказваць індыкатар набору з аватарамі карыстальнікаў у спісе каналаў';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Толькі індыкатар набору';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Паказваць толькі індыкатар набору без аватараў';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Схавана';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Не паказваць індыкатары набору ў спісе каналаў';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Паказваць набор у выбраным канале';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Калі выключана (прадвызначана), індыкатары набору не паказваюцца ў канале, які вы цяпер праглядаеце.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'агульны';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Падказкі для клавіятуры';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Выберыце, ці паказваць спалучэнні клавіш у падказках.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Не паказваць спалучэнні клавіш у падказках';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Калі ўключана, значкі спалучэнняў клавіш у падказках схаваныя.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Спіс суполак';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Наладзьце, як асабістыя чаты і суполкі паводзяць сябе на бакавой панэлі.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count суполкі часова недаступныя праз няспраўнасць «кандэнсатара патоку».',
      many:
          '$count суполак часова недаступныя праз няспраўнасць «кандэнсатара патоку».',
      few:
          '$count суполкі часова недаступныя праз няспраўнасць «кандэнсатара патоку».',
      one:
          '$count суполка часова недаступная праз няспраўнасць «кандэнсатара патоку».',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'Суполка часова недаступная';

  @override
  String get guildUnavailableDescription =>
      'Штосьці пайшло не так. Мы ўжо працуем над гэтым.';

  @override
  String get guildNotFoundTitle => 'Гэта не тая суполка, якую вы шукаеце.';

  @override
  String get guildNotFoundDescription =>
      'Магчыма, суполка, якую вы шукаеце, выдалена або ў вас няма да яе доступу.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Суполка $communityName цяпер даступная толькі супрацоўнікам $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'часова недаступна';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Згарнуць асабістыя чаты ў папку';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Калі ўключана, непрачытаныя асабістыя чаты ў спісе суполак згортваюцца ў папку на кнопцы $productName. Каб разгарнуць або згарнуць папку, націсніце кнопку $productName на старонцы асабістых чатаў.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Адкрываць суполкі на апошнім канале';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Калі націснуць на суполку, адразу адкрыецца апошні канал, які вы ў ёй праглядалі. Каб убачыць спіс яе каналаў, правядзіце ўправа.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Спіс каналаў';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Кіруйце паводзінамі індыкатара непрачытаных для заглушаных каналаў у спісах каналаў.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Паказваць індыкатар непрачытаных на заглушаных каналах';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Калі ўключана, у заглушаных каналаў злева паказваецца бляклы індыкатар непрачытаных. Згадванні з’яўляюцца незалежна ад гэтай налады.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Зараз актыўныя';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Выберыце, дзе ў праграме паказваецца «Зараз актыўныя».';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Паказваць «Зараз актыўныя» на галоўным экране';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Паказваць «Зараз актыўныя» на галоўным экране, каб бачыць сяброў, якія размаўляюць у галасавых каналах. Вы ўбачыце папярэдні прагляд, канал, хто ўжо там, і зможаце хутка далучыцца.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Кіруйце бачнасцю абранага ва ўсёй праграме.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Калі ўключана, вы можаце дадаваць каналы ў абранае, і яны будуць паказвацца ў раздзеле «Абранае». Калі выключана, усе элементы інтэрфейсу, звязаныя з абраным (кнопкі, пункты меню), будуць схаваныя. Ваша абранае захаваецца.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Пазначайце каналы зорачкай у загалоўку чата, каб яны былі тут.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Ваша асабістая прастора для хуткага доступу да любімых каналаў, асабістых чатаў і груп. Націсніце зорку на любым канале, каб дадаць яго сюды.';

  @override
  String get favoritesWelcomeTip => 'Не для вас? Выключыць можна ў любы час.';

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
  String get favoritesCreateCategory => 'Стварыць катэгорыю';

  @override
  String get favoritesCategoryNameLabel => 'Назва катэгорыі';

  @override
  String get favoritesHideMutedChannels => 'Схаваць заглушаныя каналы';

  @override
  String get favoritesShowMutedChannels => 'Паказваць заглушаныя каналы';

  @override
  String get favoritesSetNickname => 'Задаць псеўданім';

  @override
  String get favoritesNicknameLabel => 'Псеўданім';

  @override
  String get favoritesSaveNickname => 'Захаваць псеўданім';

  @override
  String get favoritesMoveToCategory => 'Перамясціць у катэгорыю';

  @override
  String get favoritesUncategorized => 'Без катэгорыі';

  @override
  String get favoritesOtherCategory => 'Іншае';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Усе элементы інтэрфейсу, звязаныя з абраным, у тым ліку кнопкі і пункты меню, будуць схаваныя. Ваша абранае захаваецца, і яго можна зноў уключыць у любы час у раздзеле Налады > Дадаткова > Выгляд.';

  @override
  String get favoritesDirectMessageSubtitle => 'Асабістае паведамленне';

  @override
  String get messagesMediaDisplayGroupTitle => 'Дысплэй';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Кіруйце тым, як паказваюцца паведамленні, медыя і іншае змесціва.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медыя';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Дапасуйце параметры памеру медыяфайлаў і кнопкі.';

  @override
  String get messagesMediaInputGroupTitle => 'Увод';

  @override
  String get messagesMediaInputGroupDescription =>
      'Дапасуйце поле ўводу паведамлення.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Бакавая панэль';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Наладзьце выгляд бакавой панэлі суполкі.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Прадвызначана хаваць заглушаныя каналы';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Аўтаматычна хаваць заглушаныя каналы на бакавой панэлі пры далучэнні да новых суполак';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Прадвызначана хаваць заглушаныя каналы?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'У новых суполках, да якіх вы далучыцеся, заглушаныя каналы будуць аўтаматычна схаваны. Ужыць гэту наладу і да ўсіх вашых цяперашніх суполак?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Больш не хаваць заглушаныя каналы прадвызначана?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'У новых суполках, да якіх вы далучыцеся, заглушаныя каналы больш не будуць аўтаматычна хавацца. Паказваць заглушаныя каналы і ва ўсіх вашых цяперашніх суполках?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Ужыць да ўсіх суполак';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Паказаць ва ўсіх суполках';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Толькі новыя суполкі';

  @override
  String get messagesMediaDisplaySectionTitle => 'Адлюстраванне медыя';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Кіруйце тым, як паказваюцца выявы, відэа і іншыя медыя. Усе медыя змяншаюцца і канвертуюцца. Вельмі вялікія файлы, якія нельга сціснуць да папярэдняга прагляду, не будуць убудоўвацца незалежна ад гэтых налад.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Калі адпраўлены ў чат як спасылкі';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Калі загружана непасрэдна ў $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle =>
      'Папярэдні прагляд спасылак';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Кіруйце папярэднім праглядам спасылак на сайты ў чаце';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Паказваць убудаванні і папярэдні прагляд спасылак на сайты';

  @override
  String get messagesMediaReactionsSectionTitle => 'Рэакцыі';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Наладзьце рэакцыі эмодзі на паведамленні';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Паказваць рэакцыі эмодзі на паведамленнях';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Змесціва спойлера';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Кіруйце паказам спойлераў';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Паказваць спойлеры';

  @override
  String get messagesMediaSpoilersOnClickName => 'Па націсканні';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Паказваць змесціва спойлера пасля націскання';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'У каналах, якія я мадэрую';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Заўсёды паказваць спойлеры ў каналах, дзе ў вас ёсць дазвол «Кіраваць паведамленнямі»';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Заўсёды';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Заўсёды паказваць змесціва пад спойлерам';

  @override
  String get messagesMediaSizeSectionTitle => 'Памеры медыя';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Дапасуйце максімальны памер убудаваных і далучаных медыяфайлаў. Меншыя памеры займаюць менш месца на экране, а большыя паказваюць больш падрабязнасцяў.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медыя са спасылак (убудаванні)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Загружаныя далучэнні';

  @override
  String get messagesMediaSizeCompactName => 'Кампактны (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Меншы памер медыя';

  @override
  String get messagesMediaSizeComfortableName => 'Зручны (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Большы памер медыя з больш дэталямі';

  @override
  String get messagesMediaGifsSectionTitle => 'Паводзіны GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Кіруйце тым, як GIF устаўляюцца ў чат';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Аўтаматычна адпраўляць GIF пасля выбару';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Загрузкі з камеры';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Выберыце, ці захоўваць на прыладзе фота і відэа, знятыя ўбудаванай камерай';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Захоўваць на прыладзе';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Аўтадапаўненне выразаў (праз двукроп’е)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Выберыце, што паказваецца ў аўтазапаўненні выразаў, калі вы ўводзіце двукроп’е. Дапасуйце прапановы да свайго густу.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Паказваць стандартныя эмодзі ў аўтадапаўненні выразаў';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Паказваць уласныя эмодзі ў аўтадапаўненні выразаў';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Паказваць стыкеры ў аўтадапаўненні выразаў';

  @override
  String get accessibilitySaturationTitle => 'Насычанасць';

  @override
  String get accessibilityVisualGroupTitle => 'Візуальныя';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Заўсёды падкрэсліваць спасылкі';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Паказваць альтэрнатыўны тэкст на выявах';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Паказваць альтэрнатыўны тэкст пад выявамі, калі ён ёсць.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Прыглушаць закрэслены тэкст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Папярэдні прагляд паведамленняў у асабістых чатах';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Рэжым папярэдняга прагляду паведамленняў у асабістых чатах';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Усе паведамленні';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Паказваць папярэдні прагляд паведамленняў для ўсіх асабістых чатаў';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Толькі непрачытаныя асабістыя чаты';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Паказваць папярэдні прагляд паведамленняў толькі для асабістых чатаў з непрачытанымі паведамленнямі';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Няма';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Не паказваць папярэдні прагляд паведамленняў у спісе асабістых чатаў';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Праграма чытання з экрана';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Кіруйце тым, як $productName працуе з праграмамі чытання з экрана.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Абвяшчаць новыя паведамленні';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Дазволіць праграмам чытання з экрана паведамляць пра новыя паведамленні, якія прыходзяць у адкрыты канал. На гукі апавяшчэнняў гэта не ўплывае.';

  @override
  String get accessibilityTtsGroupTitle => 'Агучванне тэксту';

  @override
  String get accessibilityTtsGroupDescription =>
      'Выберыце хуткасць агучвання тэксту.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'Хуткасць агучвання';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Прайграць узор';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Узор цішыні';

  @override
  String get accessibilityPreviewButtonLabel => 'Кнопка папярэдняга прагляду';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Так выглядаюць спасылкі: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Карыстальнік для прагляду';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавіятура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Паказваць рамку фокусу ў тэкставым полі чата';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавіша Escape выключае рэжым клавіятуры';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Паказваць спалучэнні клавіш у кантэкстным меню';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Пытаць пацвярджэнне перад пачаткам выклікаў';

  @override
  String get accessibilityAnimationGroupTitle => 'Анімацыя';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Памяншэнне руху ўключана, таму анімацыі змесціва прадвызначана прыпынены. Любую з іх можна зноў уключыць, каб яна прайгравалася.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Прайграваць аніміраваныя эмодзі';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Аўтаматычна прайграваць GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Аўтаматычна прайграваць GIF, калі $productName у фокусе';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Прайграецца, нягледзячы на памяншэнне руху.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Прыпынена праз памяншэнне руху. Уключыце, каб аніміраваныя эмодзі прайграваліся.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Прыпынена праз памяншэнне руху. Уключыце, каб GIF прайграваліся.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анімацыі стыкераў';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Налада анімацыі стыкераў';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Заўсёды аніміраваць';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стыкеры заўсёды будуць аніміраваныя';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Аніміраваць пры ўзаемадзеянні';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стыкеры будуць аніміравацца, калі вы на іх націскаеце';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стыкеры будуць аніміравацца, калі вы наводзіце на іх курсор або ўзаемадзейнічаеце з імі';

  @override
  String get accessibilityStickerNeverAnimateName => 'Ніколі не аніміраваць';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стыкеры ніколі не будуць аніміравацца';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Заўсёды аніміраваць, нягледзячы на зменшаны рух.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Пры памяншэнні руху стыкеры анімуюцца толькі пры ўзаемадзеянні. Каб змяніць гэта, выберыце «Заўсёды аніміраваць».';

  @override
  String get accessibilityMotionGroupTitle => 'Рух';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Сінхранізаваць наладу памяншэння руху з сістэмай';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Выкарыстоўвайце сістэмны параметр памяншэння руху на гэтай прыладзе або дапасуйце яго ніжэй.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Памяншаць рух';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Адключыць анімацыі і пераходы. Зараз гэтым кіруе сістэмная налада.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Адключыць анімацыі і пераходы ва ўсёй праграме.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Аніміраванымі эмодзі, GIF і стыкерамі вы кіруеце на ўкладцы «Анімацыя».';

  @override
  String get accessibilityConfirmStartCallTitle => 'Пачаць выклік?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Вы сапраўды хочаце пачаць гэты выклік?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Пачаць выклік';

  @override
  String get accessibilityTtsSampleDescription =>
      'Праслухайце ўзорны сказ з выбранай хуткасцю.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, я з будучыні. Я прыбыў сюды на машыне часу, якую вы вынайшлі. Цяпер мне патрэбна ваша дапамога, каб вярнуцца ў 1985 год.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Сінтэз маўлення на гэтай прыладзе недаступны.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Не ўдалося прайграць агучванне. Паспрабуйце яшчэ раз або праверце, ці працуе вывад гуку.';

  @override
  String get ttsSubstitutionUnknownUser => 'невядомы карыстальнік';

  @override
  String get ttsSubstitutionUnknownRole => 'невядомая роля';

  @override
  String get ttsSubstitutionUnknownChannel => 'невядомы канал';

  @override
  String get ttsSubstitutionCodeBlock => 'блок кода';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'эмодзі $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'слэш $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName кажа: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$authorName адказвае $replyAuthorName: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'адпраўляе стыкер';

  @override
  String get ttsSentAttachment => 'адпраўляе далучэнне';

  @override
  String ttsSentAttachments(int count) {
    return 'адпраўляе далучэнні: $count';
  }

  @override
  String get ttsSentEmbed => 'адпраўляе ўбудаванне';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author адпраўляе $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Адпраўлена далучэнне';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username замацоўвае паведамленне ў гэтым канале.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username дадае $userName у групу.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username дадае кагосьці ў групу.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username пакідае групу.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username выдаляе $userName з групы.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username выдаляе кагосьці з групы.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username змяняе назву канала на $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username змяняе назву канала.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username змяняе значок канала.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username пачынае выклік.';
  }

  @override
  String get systemCallJoinTheCall => 'Далучыцца да выкліку';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return 'Выклік ад $username доўжыўся $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Вы прапусцілі выклік ад $username, які доўжыўся $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Вы прапусцілі выклік ад $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'некалькі секунд';

  @override
  String get systemCallDurationMinute => 'хвіліна';

  @override
  String get systemCallDurationOneYear => '1 год';

  @override
  String get systemCallDurationOneMonth => '1 месяц';

  @override
  String get systemCallDurationOneWeek => '1 тыдзень';

  @override
  String get systemCallDurationOneDay => '1 дзень';

  @override
  String get systemCallDurationOneHour => '1 гадзіна';

  @override
  String systemCallDurationYears(int count) {
    return '$count г';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count мес';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count тыдз';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дн';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count гадз';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count хв';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Абнавіце $productName, каб убачыць гэта паведамленне.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Пацвярджэнне галасавога падключэння';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вы ўжо падлучыліся да гэтага галасавога канала з $count іншай прылады. Што вы хочаце зрабіць?',
      many:
          'Вы ўжо падлучыліся да гэтага галасавога канала з $count іншых прылад. Што вы хочаце зрабіць?',
      few:
          'Вы ўжо падлучыліся да гэтага галасавога канала з $count іншых прылад. Што вы хочаце зрабіць?',
      one:
          'Вы ўжо падлучыліся да гэтага галасавога канала з $count іншай прылады. Што вы хочаце зрабіць?',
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
  String get voiceConnectionConfirmSwitch => 'Перайсці на гэту прыладу';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Проста далучыцца (захаваць іншыя падключэнні)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Нічога не рабіць, я не хачу далучацца';

  @override
  String get voiceJoinFailedTitle =>
      'Не ўдалося далучыцца да галасавога канала';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не ўдалося адключыць іншыя вашы прылады. Паспрабуйце яшчэ раз крыху пазней.';

  @override
  String get voiceChannelJoin => 'Далучыцца да галасавога канала';

  @override
  String get voiceCallJoin => 'Далучыцца да выкліку';

  @override
  String get voiceChannelJoinConnect => 'Падключыцца да галасавога канала';

  @override
  String get voiceChannelNoConnectPermission =>
      'У вас няма дазволу далучацца да гэтага галасавога канала';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Мікрафон, камера і дэманстрацыя экрана абаронены скразным шыфраваннем.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Мікрафон, камера і дэманстрацыя экрана абаронены скразным шыфраваннем.';

  @override
  String get voiceChannelE2eeBroken =>
      'Скразное шыфраванне недаступнае, бо ў гэтым галасавым канале ёсць удзельнік, які яго не падтрымлівае.';

  @override
  String get voiceCallE2eeBroken =>
      'Скразное шыфраванне недаступнае, бо ў гэтым выкліку ёсць удзельнік, які яго не падтрымлівае.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Каб далучыцца да гэтага зашыфраванага выкліку, абнавіце кліент.';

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
      'Не ўдалося запусціць мікрафон. Вы ўсё яшчэ ў выкліку.';

  @override
  String get voiceChannelStatusConnecting => 'Падключэнне…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мабільная прылада';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Камп’ютар';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Мікрафон выключаны суполкай';

  @override
  String get voiceParticipantTooltipMuted => 'Заглушана';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Гук выключаны суполкай';

  @override
  String get voiceParticipantTooltipDeafened => 'Гук выключаны';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Падключэнне: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікі',
      one: '$count удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Выйсці';

  @override
  String get voiceControlMute => 'Заглушыць';

  @override
  String get voiceControlUnmute => 'Уключыць апавяшчэнні';

  @override
  String get voiceControlDeafen => 'Выключыць гук';

  @override
  String get voiceControlUndeafen => 'Уключыць гук';

  @override
  String get voiceControlVideo => 'Відэа';

  @override
  String get voiceControlMoreOptions => 'Іншыя параметры';

  @override
  String get voiceControlInputSettings => 'Налады ўводу';

  @override
  String get voiceControlOutputSettings => 'Налады вываду';

  @override
  String get voiceControlCameraSettings => 'Налады камеры';

  @override
  String get voiceControlScreenShareSettings => 'Налады дэманстрацыі экрана';

  @override
  String get voiceControlStartScreenShare => 'Паказаць экран';

  @override
  String get voiceControlStopScreenShare => 'Спыніць дэманстрацыю';

  @override
  String get voiceControlFlipCamera => 'Пераключыць камеру';

  @override
  String get voiceControlScreenShare => 'Дэманстрацыя экрана';

  @override
  String get voiceScreenShareNotificationText =>
      'Ідзе дэманстрацыя вашага экрана.';

  @override
  String get voiceControlDisconnect => 'Адключыцца';

  @override
  String get voiceInChat => 'У галасавым чаце';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Не ўдалося падключыцца';

  @override
  String get voiceConnectionRetry => 'Паспрабаваць яшчэ раз';

  @override
  String get voiceConnectionDismiss => 'Закрыць';

  @override
  String get voiceCallControlsSheetLabel => 'Кіраванне галасавым выклікам';

  @override
  String get voiceCallBarOpenCallHint => 'Адкрывае выклік';

  @override
  String get voiceParticipantSpeaking => 'Гаворыць';

  @override
  String get voiceParticipantOptionsAction => 'Параметры ўдзельніка';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Паказаць яшчэ $count прылады',
      many: 'Паказаць яшчэ $count прылад',
      few: 'Паказаць яшчэ $count прылады',
      one: 'Паказаць яшчэ $count прыладу',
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
  String get voicePipReturnToCallLabel => 'Вярнуцца да выкліку';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name далучаецца';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name выходзіць';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Далучыліся $count чалавека',
      many: 'Далучыліся $count чалавек',
      few: 'Далучыліся $count чалавекі',
      one: 'Далучыўся $count чалавек',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйшлі $count чалавека',
      many: 'Выйшлі $count чалавек',
      few: 'Выйшлі $count чалавекі',
      one: 'Выйшаў $count чалавек',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Хтосьці';

  @override
  String get voiceAnnounceConnected => 'Падключана да галасавога канала';

  @override
  String get voiceAnnounceReconnecting =>
      'Паўторнае падключэнне да галасавога канала';

  @override
  String get voiceAnnounceReconnected => 'Зноў падключана да галасавога канала';

  @override
  String get voiceAnnounceDisconnected => 'Адключана ад галасавога канала';

  @override
  String get voiceAnnounceMoved => 'Вы ў іншым галасавым канале';

  @override
  String get voiceAnnounceServerMuted => 'Мадэратар выключыў вам мікрафон';

  @override
  String get voiceAnnounceServerUnmuted => 'Мадэратар уключыў вам мікрафон';

  @override
  String get voiceAnnounceServerDeafened => 'Мадэратар выключыў вам гук';

  @override
  String get voiceAnnounceServerUndeafened => 'Мадэратар уключыў вам гук';

  @override
  String get voiceAnnounceMicMuted => 'Мікрафон выключаны';

  @override
  String get voiceAnnounceMicUnmuted => 'Мікрафон уключаны';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Абвяшчаць, хто далучаецца да выкліку і выходзіць з яго';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Дазволіць праграмам чытання з экрана паведамляць, хто далучаецца да вашага галасавога выкліку або выходзіць з яго. Пра змены злучэння і дзеянні мадэратараў паведамляецца заўсёды.';

  @override
  String get voiceConnectionDisconnected => 'Адключана';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пінг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Вымярэнне затрымкі...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Перайсці да $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Змяніць памер бакавой панэлі';

  @override
  String get voiceConnectionTitle => 'Галасавое падключэнне';

  @override
  String get voiceConnectionAdvancedStats => 'Дадаткова';

  @override
  String get voiceShowCallAvatars => 'Паказваць аватары ў выкліку';

  @override
  String get voiceShowConnectionId => 'Паказваць ID падключэння';

  @override
  String get voiceAudioProcessing => 'Апрацоўка гуку';

  @override
  String get voiceConnectionSessionSection => 'Сеанс';

  @override
  String get voiceConnectionDurationLabel => 'Працягласць';

  @override
  String get voiceConnectionParticipantsLabel => 'Удзельнікі';

  @override
  String get voiceConnectionNetworkSection => 'Сетка';

  @override
  String get voiceConnectionPingLabel => 'Пінг';

  @override
  String get voiceConnectionJitterLabel => 'Джытар';

  @override
  String get voiceConnectionSendLabel => 'Адправіць';

  @override
  String get voiceConnectionReceiveLabel => 'Атрымана';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes хв $seconds с';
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
    return '$bandwidth кбіт/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Выключыць мікрафон';

  @override
  String get userAreaUnmuteMicrophone => 'Уключыць мікрафон';

  @override
  String get userAreaUserSettings => 'Налады карыстальніка';

  @override
  String get voiceParticipantMenuViewProfile => 'Паглядзець профіль';

  @override
  String get voiceParticipantMenuReport => 'Паскардзіцца';

  @override
  String get voiceParticipantMenuFocus => 'Вылучыць гэтага чалавека';

  @override
  String get voiceParticipantMenuUnfocus => 'Зняць вылучэнне';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Выключыць мікрафон у суполцы';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Выключыць гук у суполцы';

  @override
  String get voiceParticipantMenuUserVolume => 'Гучнасць карыстальніка';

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
  String get voiceParticipantMenuStreamVolume => 'Гучнасць трансляцыі';

  @override
  String get voiceParticipantMenuStopStreaming => 'Спыніць трансляцыю';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Выгляд';

  @override
  String get voiceCallViewModeGrid => 'Сетка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Налады голасу';

  @override
  String get voicePanelUseEarpieceLabel =>
      'Выводзіць гук праз размоўны дынамік';

  @override
  String get voiceOutputRouteSpeaker => 'Дынамік';

  @override
  String get voiceOutputRouteEarpiece => 'Размоўны дынамік';

  @override
  String get voiceOutputRouteHeadset => 'Навушнікі';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Слыхавы апарат';

  @override
  String get voiceOutputRouteUsb => 'USB-гарнітура';

  @override
  String get voiceChangeAudioOutputLabel => 'Змяніць аўдыявыхад';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Паказваць толькі відэа';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Паказваць толькі ўдзельнікаў з уключанай камерай.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Паказваць маю камеру';

  @override
  String get voicePrioritizeSpeakersLabel => 'Прыярытэт тым, хто гаворыць';

  @override
  String get voiceTextChatShow => 'Паказаць чат';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрачытанага паведамлення',
      many: '$count непрачытаных паведамленняў',
      few: '$count непрачытаныя паведамленні',
      one: '$count непрачытанае паведамленне',
    );
    return 'Паказаць чат: $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Для відэа патрэбны дазвол на доступ да камеры.';

  @override
  String get voiceMicPermissionRequired =>
      'Каб уключыць мікрафон у гэтым выкліку, дайце доступ да мікрафона.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не ўдалося пачаць дэманстрацыю экрана. Паспрабуйце яшчэ раз.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Дазвол на дэманстрацыю экрана не дадзены.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'На гэтай прыладзе дэманстрацыя экрана недаступная.';

  @override
  String get voiceWatchStream => 'Глядзець трансляцыю';

  @override
  String get voiceStopWatching => 'Спыніць прагляд';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Спыніць прагляд цяперашняй трансляцыі';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'На ўвесь экран';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Выйсці з поўнаэкраннага рэжыму';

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
    return 'Маштаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Вы ведзяце трансляцыю';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Удзельнікі бачаць вашу трансляцыю.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Відэа ад карыстальніка, якога вы заблакіравалі';

  @override
  String get voiceLiveBadge => 'У эфіры';

  @override
  String get dmVoiceViewCall => 'Паглядзець выклік';

  @override
  String get dmVoiceCallFullScreen => 'На ўвесь экран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Адкрыць выклік на ўвесь экран';

  @override
  String get dmVoiceStripStatusConnecting => 'Падключэнне…';

  @override
  String get dmVoiceStripStatusInCall => 'У выкліку';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Галасавы выклік';

  @override
  String get dmVoiceCallBarConnecting => 'Падключэнне…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Асабісты выклік';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Групавы выклік';

  @override
  String get dmVoiceCallBarIssueFallback => 'Праблема з галасавой сувяззю';

  @override
  String get dmVoiceFullscreenTitle => 'Галасавы';

  @override
  String get voiceCallBarGuildConnectedFallback =>
      'Галасавая сувязь падключана';

  @override
  String get notificationsPageTitle => 'Апавяшчэнні';

  @override
  String get notificationsFilterUnreads => 'Непрачытанае';

  @override
  String get notificationsFilterMentions => 'Згадванні';

  @override
  String get notificationsBookmarksTooltip => 'Закладкі';

  @override
  String get notificationsMentionFilterTooltip => 'Фільтраваць згадванні';

  @override
  String get notificationsMentionFiltersTitle => 'Фільтры згадванняў';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Уключаць згадванні @everyone і @here';

  @override
  String get notificationsMentionIncludeRoles => 'Уключаць згадванні роляў';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Уключаць усе згадванні ў суполках';

  @override
  String get notificationsNoUnreadTitle => 'Няма непрачытаных паведамленняў';

  @override
  String get notificationsNoUnreadBody => 'Вы ўсё прагледзелі.';

  @override
  String get notificationsNoMentionsTitle => 'Няма нядаўніх згадванняў';

  @override
  String get notificationsNoMentionsBody =>
      'Тут на працягу 7 дзён будуць паказвацца ўсе @згадванні вас.';

  @override
  String get notificationsMentionsEndTitle => 'Вы дайшлі да канца';

  @override
  String get notificationsMentionsEndBody =>
      'Вы праглядзелі ўсе апошнія згадванні. Не хвалюйцеся, хутка тут з’явяцца новыя.';

  @override
  String get notificationsJump => 'Перайсці';

  @override
  String get notificationsRemoveMentionTooltip => 'Прыбраць згадванне';

  @override
  String get notificationsViewAllUnread => 'Паглядзець усё непрачытанае';

  @override
  String get notificationsMarkAsRead => 'Пазначыць як прачытанае';

  @override
  String get notificationsExpand => 'Разгарнуць';

  @override
  String get notificationsCollapse => 'Згарнуць';

  @override
  String get notificationsMessageUnavailable =>
      'Не ўдалося загрузіць гэта паведамленне.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author згадвае вас у $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author адказвае вам у $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author згадвае вас:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author адказвае вам:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Адказаць';

  @override
  String get notificationsRecentActivity => 'Нядаўняя актыўнасць';

  @override
  String get notificationsRemoveNotification => 'Выдаліць апавяшчэнне';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Засталося сімвалаў: $remaining';
  }

  @override
  String get characterCounterTooLong => 'Паведамленне занадта доўгае';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Паведамленне можа змяшчаць не больш за $maxLengthString сімвалаў. Скараціце гэта, каб адправіць яго.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return 'Засталося сімвалаў: $remaining. З $productName можна пісаць да $premiumMaxLength сімвалаў.';
  }

  @override
  String get chatMessageFailedToSend => 'Не ўдалося адправіць паведамленне';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Не ўдалося адправіць паведамленне. Націсніце, каб убачыць варыянты.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Не ўдалося даставіць ваша паведамленне. Звычайна гэта бывае, калі ў вас няма агульнай суполкі з атрымальнікам або атрымальнік прымае асабістыя паведамленні толькі ад сяброў. Магчыма, вам таксама трэба змяніць налады прыватнасці асабістых паведамленняў у раздзеле $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Ваша паведамленне не дастаўлена. Каб адпраўляць асабістыя паведамленні, трэба замацаваць за сабой уліковы запіс.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Ваша паведамленне не дастаўлена. Каб адпраўляць паведамленні, трэба замацаваць за сабой уліковы запіс.';

  @override
  String get chatSendFailureContentBlocked =>
      'Ваша паведамленне не дастаўлена, бо яго пазначылі нашы сістэмы бяспекі. Калі вы лічыце, што гэта памылка, звярніцеся ў службу падтрымкі.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Ваша паведамленне не дастаўлена, бо яго пазначылі нашы сістэмы бяспекі. Калі вы лічыце, што гэта памылка, звярніцеся да адміністратараў гэтага экзэмпляра.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Не ўдалося даставіць ваша паведамленне, бо ў ім ёсць эмодзі або стыкеры для дарослых, якія тут не дазволены.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Гэта паведамленне бачыце толькі вы.';

  @override
  String get chatClientSystemDismiss => 'Закрыць';

  @override
  String get privacyDashboardCommunicationSection => 'Зносіны';

  @override
  String get privacyDashboardProfilePrivacySection => 'Прыватнасць профілю';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Сябры і асабістыя паведамленні';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Абагульванне актыўнасці';

  @override
  String get privacyDashboardSensitiveContentSection => 'Адчувальнае змесціва';

  @override
  String get privacyDashboardDataExportSection => 'Экспарт даных';

  @override
  String get privacyDashboardDataDeletionSection => 'Выдаленне даных';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Хто можа бачыць ваш поўны профіль';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Сябры і ўсе суполкі';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Ваш поўны профіль бачаць сябры і ўсе ў вашых суполках';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Толькі сябры і невялікія суполкі';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Ваш поўны профіль бачаць сябры і ўдзельнікі вашых суполак, у якіх не больш за 200 удзельнікаў';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Толькі сябры';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Ваш поўны профіль бачаць толькі вашы сябры';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Запыты ў сябры';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Усе';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Сябры сяброў';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Удзельнікі суполкі';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Асабістыя паведамленні';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Дазволіць асабістыя паведамленні ад удзельнікаў суполкі';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Дазволіць асабістыя паведамленні ад ботаў суполкі';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Уваходныя выклікі';

  @override
  String get privacyDashboardAllowedCallers => 'Каму дазволена выклікаць';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блакіраваць усе ўваходныя выклікі';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Дазваляць выклікі толькі ад сяброў (рэкамендуецца)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Дазваляць выклікі ад сяброў і выбраных вамі дадатковых груп';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Дазваляць выклікі ад усіх, нават ад незнаёмых';

  @override
  String get privacyDashboardAdditionalGroups => 'Дадатковыя групы';

  @override
  String get privacyDashboardRingBehavior => 'Паводзіны званка';

  @override
  String get privacyDashboardSilentCalls => 'Бязгучныя выклікі ад усіх';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Хто можа дадаваць вас у групавыя чаты';

  @override
  String get privacyDashboardAllowedInvites => 'Каму дазволена запрашаць';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Нікому не дазваляць дадаваць вас у групавыя чаты без пытання';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Дазваляць дадаваць вас без пытання толькі сябрам (рэкамендуецца)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Дазваляць дадаваць вас сябрам і дадатковым групам';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Дазваляць усім дадаваць вас у групавыя чаты без пытання';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Галасавая актыўнасць у «Зараз актыўныя»';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Абагульваць галасавую актыўнасць з сябрамі';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Абагульваць галасавую актыўнасць з усімі сябрамі?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Спыніць абагульванне галасавой актыўнасці з усімі сябрамі?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Вы збіраецеся пачаць абагульваць сваю галасавую актыўнасць з усімі сябрамі, у тым ліку будучымі. Усе яны атрымаюць абнаўленне, а змяніць гэта зноў можна будзе толькі праз 24 гадзіны.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Вы збіраецеся спыніць абагульванне сваёй галасавой актыўнасці з усімі сябрамі, у тым ліку будучымі. Усе яны атрымаюць абнаўленне, а змяніць гэта зноў можна будзе толькі праз 24 гадзіны.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Так, абагуліць з усімі сябрамі';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Так, спыніць абагульванне';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Зноў будзе даступна праз $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Абагульванне галасавой актыўнасці абноўлена';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Зараз не ўдалося абнавіць абагульванне галасавой актыўнасці';

  @override
  String get privacyDashboardDataExportDesc =>
      'Стварыце архіў даных свайго ўліковага запісу для спампоўкі, у тым ліку паведамленні і URL далучэнняў. Большасць людзей хоча ўсё, але ніжэй можна звузіць аб’ём.';

  @override
  String get privacyDashboardExportMyData => 'Экспартаваць мае даныя';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Назаўсёды выдаліць адпраўленыя вамі паведамленні ў асабістых чатах, групавых чатах і суполках. Выдаленне ідзе ў фоне, і калі яно скончыцца, вы атрымаеце асабістае паведамленне.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Выдаліць мае паведамленні';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Дазволіць асабістыя паведамленні ад удзельнікаў суполкі?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Блакіраваць асабістыя паведамленні ад удзельнікаў суполкі?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Дазволіць ботам адпраўляць вам асабістыя паведамленні?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Забараніць ботам адпраўляць вам асабістыя паведамленні?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Ці хочаце вы таксама дазволіць асабістыя паведамленні ад удзельнікаў вашых цяперашніх суполак?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Ці хочаце вы таксама заблакіраваць асабістыя паведамленні ад удзельнікаў вашых цяперашніх суполак?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Ці хочаце вы таксама дазволіць ботам з вашых цяперашніх суполак адпраўляць вам асабістыя паведамленні?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Заблакіраваць таксама ботаў з суполак, у якіх вы ўжо ёсць?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Гэту наладу можна змяніць і для кожнай суполкі асобна: утрымлівайце назву суполкі і выберыце налады прыватнасці.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Дазволіць для ўсіх суполак';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Блакіраваць ва ўсіх суполках';

  @override
  String get privacyDashboardDmConfirmSkip => 'Прапусціць гэты крок';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Экспартаваць мае даныя';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Выдаліць мае паведамленні';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Мы апрацуем гэта як мага хутчэй. Калі ваш архіў будзе гатовы, вы атрымаеце ліст.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Мы апрацуем гэта як мага хутчэй. Калі ўсё будзе гатова, вы атрымаеце ад нас асабістае паведамленне.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Што ўключыць';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Усё';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Экспартаваць усе паведамленні, якія вы калі-небудзь адпраўлялі, а таксама ўсе налады ўліковага запісу, членства ў суполках і метаданыя.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Уласны выбар';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Выберыце, якія тыпы размоў, суполкі і перыяд часу ўключыць у архіў.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Выберыце, што ўключыць';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Выберыце, якія тыпы размоў ачысціць.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Толькі месцы, да якіх у мяне больш няма доступу';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Выдаліць паведамленні толькі з суполак і групавых чатаў, якія вы пакінулі або з якіх вас выдалілі.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Якія размовы';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Уключыце тыпы размоў, якія трэба ўключыць.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Адкрытыя асабістыя чаты';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Закрытыя асабістыя чаты';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групавыя чаты';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Суполкі';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Якія суполкі';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Фільтр суполак';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Уключыць усе, акрамя выбраных';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Толькі выбраныя';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Зараз вы не ўваходзіце ні ў адну суполку.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Перыяд часу';

  @override
  String get privacyDashboardDataRequestDateMode => 'Перыяд часу';

  @override
  String get privacyDashboardDataRequestAllTime => 'За ўвесь час';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Уласны дыяпазон';

  @override
  String get privacyDashboardDataRequestStartDate => 'Дата пачатку';

  @override
  String get privacyDashboardDataRequestEndDate => 'Дата заканчэння';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Каб не абмяжоўваць перыяд з аднаго боку, пакіньце адпаведнае поле пустым.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Выберыце хаця б адзін тып размоў.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Дата пачатку мусіць быць раней за дату заканчэння.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Праверце і пацвердзіце';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Мы створым архіў для спампоўкі з усімі паведамленнямі, якія вы калі-небудзь адпраўлялі, і напішам вам, калі ён будзе гатовы. Спасылка для спампоўкі ў лісце дзейнічае 7 дзён.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Мы створым архіў для спампоўкі паводле фільтраў ніжэй і напішам вам, калі ён будзе гатовы. Спасылка для спампоўкі ў лісце дзейнічае 7 дзён.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Назаўсёды выдаліць паведамленні, якія адпавядаюць фільтрам ніжэй. Гэта дзеянне нельга адмяніць.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Калі працэс пачнецца, адмяніць яго будзе нельга. Калі ён скончыцца, мы адправім вам асабістае паведамленне.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Запытаць экспарт';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Выдаліць паведамленні';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Вобласць';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Размовы';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Суполкі';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Перыяд часу';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Няма';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Ад $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Да $end';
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
      other: '$count суполкі',
      many: '$count суполак',
      few: '$count суполак',
      one: '$count суполкі',
    );
    return 'Усе, акрамя $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count суполкі',
      many: '$count суполак',
      few: '$count суполкі',
      one: '$count суполка',
    );
    return 'Толькі $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Адкрытыя асабістыя чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Закрытыя асабістыя чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Асабістыя паведамленні (адкрытыя і закрытыя)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групавыя чаты';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => 'Суполкі';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours гадзіны',
      many: '$hours гадзін',
      few: '$hours гадзіны',
      one: '$hours гадзіна',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвіліны',
      many: '$minutes хвілін',
      few: '$minutes хвіліны',
      one: '$minutes хвіліна',
    );
    return '$_temp0 і $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours гадзіны',
      many: '$hours гадзін',
      few: '$hours гадзіны',
      one: '$hours гадзіна',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвіліны',
      many: '$minutes хвілін',
      few: '$minutes хвіліны',
      one: '$minutes хвіліна',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Не ўдалося загрузіць налады прыватнасці';

  @override
  String get privacyDashboardRetry => 'Паўтарыць';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Не ўдалося захаваць налады адчувальнага змесціва.';

  @override
  String get privacyDashboardDataRequestFailed => 'Не ўдалося выканаць запыт.';

  @override
  String get chatMessageDeleteFailed => 'Выдаліць неадпраўленае паведамленне';

  @override
  String get chatMessageAddReaction => 'Дадаць рэакцыю';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Двойчы націсніце на паведамленне, каб';

  @override
  String get doubleTapEditHint =>
      'Двойчы націсніце на сваё паведамленне, каб адрэдагаваць яго';

  @override
  String get doubleTapReactionEdit => 'Рэдагаваць';

  @override
  String get doubleTapReactionEditTitle => 'Змяніць прадвызначанае';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Выберыце эмодзі для двайнога націскання';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жэсты';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Наладзьце двайное націсканне і правядзенне па паведамленнях.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Эмодзі рэакцыі';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Выкарыстоўваецца, калі двайное націсканне дадае рэакцыю.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Дзеянне пры двайным націсканні';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Дадаць рэакцыю';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Дадае ваша эмодзі для двайнога націскання як рэакцыю.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Рэдагаваць паведамленне';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Адкрывае рэдактар для паведамленняў, якія вы адправілі. На іншыя паведамленні не ўплывае.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Нічога';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Двайное націсканне выключана.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Правядзенне справа налева';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Адказ правядзеннем';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Правядзіце па паведамленні, каб адказаць, а каб адрэдагаваць сваё паведамленне, утрымлівайце яго.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Паказаць звесткі пра канал';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Правядзіце па паведамленні або націсніце на загаловак канала, каб адкрыць звесткі пра канал на бакавой панэлі.';

  @override
  String get chatMessageEdit => 'Рэдагаваць паведамленне';

  @override
  String get chatMessageReply => 'Адказаць';

  @override
  String get notificationReplyPlaceholder => 'Паведамленне';

  @override
  String get notificationReplyFailed => 'Не ўдалося адправіць адказ';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Паведамленні';

  @override
  String get notificationChannelDirectMessages => 'Асабістыя паведамленні';

  @override
  String get notificationChannelForumPosts => 'Новыя допісы на форуме';

  @override
  String get notificationChannelMessagesSilent => 'Паведамленні без гуку';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Асабістыя паведамленні без гуку';

  @override
  String get notificationChannelDescription => 'Паведамленні і апавяшчэнні';

  @override
  String get notificationNewMessageFallback => 'Новае паведамленне';

  @override
  String get notificationLocalUserName => 'Я';

  @override
  String get notificationGroupDmTitle => 'Групавы чат';

  @override
  String get notificationUnknownSender => 'Невядома';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Далучэнне: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Стыкер: $name';
  }

  @override
  String get notificationOpenAction => 'Open';

  @override
  String get chatMessageForward => 'Пераслаць';

  @override
  String get forwardMessageTitle => 'Пераслаць паведамленне';

  @override
  String get forwardSearchHint => 'Пошук каналаў або асабістых чатаў';

  @override
  String get forwardDirectMessagesSection => 'Асабістыя паведамленні';

  @override
  String get forwardCommentHint => 'Дадаць каментарый (неабавязкова)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Адправіць ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Каналы не знойдзены';

  @override
  String get forwardSuccessToast => 'Паведамленне перасланае';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Каментарыі недаступныя, бо ў адным з выбраных каналаў уключаны павольны рэжым.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Чакаем, пакуль скончыцца павольны рэжым у адным або некалькіх выбраных каналах.';

  @override
  String get slowmodeRateLimitedTitle => 'Павольны рэжым актыўны';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Уключаны павольны рэжым: пачакайце $duration, перш чым адправіць наступнае паведамленне.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Падчас павольнага рэжыму прамая загрузка адключана.';

  @override
  String get shareMediaTitle => 'Падзяліцца ў';

  @override
  String get shareMediaMessageHint => 'Дадайце паведамленне (неабавязкова)…';

  @override
  String get shareMediaSendButton => 'Адправіць';

  @override
  String get shareMediaSuccessToast => 'Медыя адпраўлены';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Адпраўлена адрасатам: $count';
  }

  @override
  String get shareMediaFailedToast => 'Не ўдалося адправіць медыя';

  @override
  String get forwardDestinationNoSendPermission =>
      'Тут нельга адпраўляць паведамленні';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Тут нельга ўбудоўваць спасылкі';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Тут нельга далучаць файлы';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Адпраўка паведамленняў у гэтай суполцы адключана';

  @override
  String get forwardDestinationTimedOut => 'У вас тайм-аўт у гэтай суполцы';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Павольны рэжым · пачакайце $remaining';
  }

  @override
  String get chatMessageCopyText => 'Скапіяваць паведамленне';

  @override
  String get chatMessageCopyEmbedText => 'Скапіяваць тэкст убудавання';

  @override
  String get chatMessageTranslate => 'Перакласці';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Перакладзена з мовы: $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Паказаць арыгінал';

  @override
  String get chatMessageSeeTranslation => 'Паказаць пераклад';

  @override
  String get chatMessageTranslating => 'Перакладаецца…';

  @override
  String get chatMessageTranslateFailed =>
      'Не ўдалося перакласці гэта паведамленне.';

  @override
  String get chatMessageTranslateUnavailable =>
      'На гэтай прыладзе пераклад недаступны.';

  @override
  String get chatMessageSpeak => 'Агучыць паведамленне';

  @override
  String get chatMessageStopSpeaking => 'Спыніць агучванне';

  @override
  String get chatMessagePin => 'Замацаваць паведамленне';

  @override
  String get chatMessageUnpin => 'Адмацаваць паведамленне';

  @override
  String get chatMessageUnpinIt => 'Адмацаваць';

  @override
  String get chatMessageBookmark => 'Дадаць у закладкі';

  @override
  String get chatMessageRemoveBookmark => 'Прыбраць з закладак';

  @override
  String get chatMessageMarkAsUnread => 'Пазначыць як непрачытанае';

  @override
  String get chatMessageCopyMessageLink =>
      'Скапіяваць спасылку на паведамленне';

  @override
  String get chatMessageOpenLink => 'Адкрыць спасылку';

  @override
  String get chatMessageCopyLink => 'Скапіяваць спасылку';

  @override
  String get chatMessageCopyMessageId => 'Скапіяваць ID паведамлення';

  @override
  String get chatMessageViewReactions => 'Паглядзець рэакцыі';

  @override
  String get chatMessageRemoveAllReactions => 'Прыбраць усе рэакцыі';

  @override
  String get chatMessageDebug => 'Адладка паведамлення';

  @override
  String get messageAlertNote => 'Заўвага';

  @override
  String get messageAlertTip => 'Парада';

  @override
  String get messageAlertImportant => 'Важна';

  @override
  String get messageAlertWarning => 'Папярэджанне';

  @override
  String get messageAlertCaution => 'Асцярожна';

  @override
  String get chatMessageDebugSheetTitle => 'Адладка паведамлення';

  @override
  String get chatMessageDebugCopyJson => 'Скапіяваць JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON паведамлення скапіяваны ў буфер абмену';

  @override
  String get chatReactionsSheetTitle => 'Рэакцыі';

  @override
  String get chatReactionsSheetEmpty =>
      'Такую рэакцыю пакуль ніхто не паставіў.';

  @override
  String get chatReactionAddFailed => 'Не ўдалося дадаць рэакцыю';

  @override
  String get chatReactionRemoveFailed => 'Не ўдалося прыбраць рэакцыю';

  @override
  String get chatMessageReport => 'Паскардзіцца на паведамленне';

  @override
  String get reportFlowTitleMessage => 'Паскардзіцца на паведамленне';

  @override
  String get reportFlowTitleUserProfile => 'Паскардзіцца на профіль';

  @override
  String get reportFlowTitleCommunity => 'Паскардзіцца на суполку';

  @override
  String get reportFlowSummaryTitle => 'Праверце сваю скаргу';

  @override
  String get reportFlowSummarySubtitle =>
      'Перш чым адправіць, праверце, ці ўсё правільна.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Скардзіцеся толькі на тое, што, на вашу шчырую думку, парушае правілы. Злоўжыванне скаргамі супярэчыць нашым $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'правілам супольнасці';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Скардзіцеся толькі на тое, што, на вашу шчырую думку, парушае правілы, і, калі ласка, не адпраўляйце адну і тую ж скаргу двойчы.';

  @override
  String get reportFlowSelectedMessage =>
      'Паведамленне, на якое вы скардзіцеся';

  @override
  String get reportFlowSelectedPerson => 'Чалавек, на якога вы скардзіцеся';

  @override
  String get reportFlowSelectedCommunity => 'Суполка, на якую вы скардзіцеся';

  @override
  String get reportFlowReportCategory => 'Вашы адказы';

  @override
  String get reportFlowSubmit => 'Адправіць скаргу';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Далей';

  @override
  String get reportFlowDone => 'Гатова';

  @override
  String get reportFlowThankYouTitle => 'Скарга адпраўлена';

  @override
  String get reportFlowThankYouNoReportTitle => 'Дзякуй, што паведамілі';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Каманда бяспекі $productName разгледзіць вашу скаргу. Мы не раскрыем, што яна ад вас.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Адміністратары гэтага экзэмпляра разгледзяць вашу скаргу. Мы не раскрыем, што яна ад вас.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Дзякуй, што паведамілі. Само па сабе гэта не парушае нашых правіл, таму скаргу мы не адправілі. Калі гэта скіравана супраць каго-небудзь або змяшчае абразлівыя словы, паскардзіцеся яшчэ раз і выберыце «Абразлівае або шкоднае змесціва».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Дзякуй, што паведамілі. Само па сабе гэта не парушае нашых правіл, таму скаргу мы не адправілі.';

  @override
  String get reportFlowMoreYouCanDo => 'Вашы варыянты';

  @override
  String reportFlowBlockName(String name) {
    return 'Заблакіраваць $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Хавае паведамленні гэтага карыстальніка і забараняе яму пісаць вам';

  @override
  String get reportFlowBlockButton => 'Заблакіраваць';

  @override
  String get reportFlowBlockedButton => 'Заблакіравана';

  @override
  String get reportFlowUrgentBanner =>
      'Калі камусьці пагражае непасрэдная небяспека, спачатку звярніцеся ў мясцовыя экстранныя службы.';

  @override
  String get reportFlowLoadFailed => 'Не ўдалося загрузіць форму скаргі.';

  @override
  String get reportFlowTryAgain => 'Паспрабаваць яшчэ раз';

  @override
  String get reportFlowOutdated =>
      'Форма скаргі змянілася. Калі ласка, пачніце спачатку.';

  @override
  String get reportFlowAlreadyReported =>
      'Вы ўжо скардзіліся на гэта паведамленне.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Вы ўжо скардзіліся на гэты профіль сёння.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Вы ўжо скардзіліся на гэту суполку.';

  @override
  String get reportFlowRateLimited =>
      'Вы адпраўляеце скаргі занадта хутка. Паспрабуйце пазней.';

  @override
  String get reportFlowSubmitFailed =>
      'Вашу скаргу не ўдалося адправіць. Паспрабуйце яшчэ раз.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Каб адпраўляць скаргі, замацуйце за сабой уліковы запіс і пацвердзіце электронную пошту.';

  @override
  String get chatMessageSuppressEmbeds => 'Схаваць убудаванні';

  @override
  String get chatMessageUnsuppressEmbeds => 'Паказаць убудаванні';

  @override
  String get chatMessageDelete => 'Выдаліць паведамленне';

  @override
  String get chatMessageDeleteConfirmTitle => 'Выдаліць паведамленне';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Вы сапраўды хочаце выдаліць гэта паведамленне?';

  @override
  String get chatMessageDeleteAttachment => 'Выдаліць далучэнне';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Вы сапраўды хочаце выдаліць гэта далучэнне?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Рэдагаваць альтэрнатыўны тэкст';

  @override
  String get chatMessageMore => 'Яшчэ';

  @override
  String get chatEditingMessage => 'Рэдагаванне паведамлення';

  @override
  String get chatReplyOriginalDeleted => 'Зыходнае паведамленне выдалена';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Не ўдалося загрузіць зыходнае паведамленне';

  @override
  String get chatReplyAttachedMedia => 'Паведамленне змяшчае далучаныя медыя';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заблакаванага паведамлення',
      many: '$count заблакаваных паведамленняў',
      few: '$count заблакаваныя паведамленні',
      one: '$count заблакаванае паведамленне',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count паведамлення магчымых спамераў',
      many: '$count паведамленняў магчымых спамераў',
      few: '$count паведамленні магчымых спамераў',
      one: '$count паведамленне магчымага спамера',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Адказ схаваны, бо аўтар зыходнага паведамлення заблакіраваны.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Адказ схаваны, бо аўтар зыходнага паведамлення пазначаны як спамер.';

  @override
  String get devMarkAsSpamLocally => 'Пазначыць як спам лакальна';

  @override
  String get devIgnoreSpamFlag => 'Ігнараваць адзнаку спаму';

  @override
  String get chatMessagesLoadError => 'Не ўдалося загрузіць паведамленні.';

  @override
  String get dmEmptyStateTitle => 'Паведамленняў пакуль няма';

  @override
  String get dmEmptyStateBody => 'Адпраўце паведамленне, каб пачаць размову.';

  @override
  String get chatMessagesFailedToLoad => 'Не ўдалося загрузіць паведамленні';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Перавызначыць наладу згадванняў?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname аддае перавагу адказам з @згадваннем. Усё роўна адправіць без згадвання?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname аддае перавагу адказам без @згадвання. Усё роўна адправіць са згадваннем?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ігнараваць наладу';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Націсніце, каб выключыць згадванне карыстальніка, якому вы адказваеце.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Націсніце, каб уключыць згадванне карыстальніка, якому вы адказваеце.';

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
      'Згадаць аўтара паведамлення, на якое вы адказваеце';

  @override
  String get chatReplyMentionOn => 'УКЛ';

  @override
  String get chatReplyMentionOff => 'ВЫКЛ';

  @override
  String chatReplyingTo(String authorName) {
    return 'Адказ для $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Пераслана з $source';
  }

  @override
  String get chatForwardedLabel => 'Пераслана';

  @override
  String get chatForwardedFromLabel => 'Пераслана з';

  @override
  String get chatReplyCancel => 'Скасаваць адказ';

  @override
  String get chatEditMessageHint => 'Рэдагаваць паведамленне';

  @override
  String get chatEditNoChanges => 'Няма змен для захавання';

  @override
  String get chatEditFailed => 'Ваша паведамленне не абнавілася';

  @override
  String get chatEditFailedEditAgain => 'Рэдагаваць зноў';

  @override
  String get chatChannelNotReady =>
      'Гэты канал яшчэ не гатовы. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get chatMessageEdited => '(зменена)';

  @override
  String get chatMessageSilent => 'Гэта было паведамленне @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Сёння ў $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Учора ў $time';
  }

  @override
  String get mediaViewerImagePreview => 'Папярэдні прагляд выявы';

  @override
  String get mediaViewerClose => 'Закрыць прагляд медыя';

  @override
  String get mediaViewerOpenInBrowser => 'Адкрыць у браўзеры';

  @override
  String get mediaViewerOptions => 'Параметры медыя';

  @override
  String get mediaViewerCopyLink => 'Скапіяваць спасылку';

  @override
  String get mediaViewerForward => 'Пераслаць';

  @override
  String get mediaViewerZoomIn => 'Павялічыць';

  @override
  String get mediaViewerZoomOut => 'Паменшыць';

  @override
  String get mediaViewerPreviousAttachment => 'Папярэдняе далучэнне';

  @override
  String get mediaViewerNextAttachment => 'Наступнае далучэнне';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Далучэнне $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Закрыць';

  @override
  String get videoPlayerPlay => 'Прайграць';

  @override
  String get videoPlayerPause => 'Паўза';

  @override
  String get videoPlayerVolume => 'Гучнасць';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Хуткасць прайгравання ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'На ўвесь экран';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Паказаць або схаваць кіраванне відэа';

  @override
  String get chatAttachmentVideoMute => 'Выключыць гук відэа';

  @override
  String get chatAttachmentVideoUnmute => 'Уключыць гук відэа';

  @override
  String get chatAttachmentVideoPlay => 'Прайграць відэа';

  @override
  String get chatAttachmentVideoPause => 'Прыпыніць відэа';

  @override
  String get chatAttachmentVideoProgress => 'Прагрэс відэа';

  @override
  String get chatVideoPlaybackFailed => 'Не ўдалося прайграць гэта відэа.';

  @override
  String get chatImageCouldNotLoad => 'Не ўдалося загрузіць гэту выяву.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Апавясціць карыстальнікаў з гэтай роляй, якія маюць дазвол праглядаць гэты канал.';

  @override
  String get composerAutocompleteSuggestions => 'Падказкі';

  @override
  String get composerAutocompleteCommandsHeading => 'Каманды';

  @override
  String get composerAutocompleteChoicesHeading => 'Варыянты';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Неабавязковыя аргументы';

  @override
  String get composerAutocompleteStickersHeading => 'Стыкеры';

  @override
  String get composerAutocompleteEmojisHeading => 'Эмодзі';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'GIF не знойдзены';

  @override
  String get composerCommandShrugDescription =>
      'Дадае ¯\\_(ツ)_/¯ да вашага паведамлення.';

  @override
  String get composerCommandTableflipDescription =>
      'Дадае (╯°□°)╯︵ ┻━┻ да вашага паведамлення.';

  @override
  String get composerCommandUnflipDescription =>
      'Дадае ┬─┬ ノ( ゜-゜ノ) да вашага паведамлення.';

  @override
  String get composerCommandMeDescription =>
      'Адправіць паведамленне-дзеянне (курсівам).';

  @override
  String get composerCommandSpoilerDescription =>
      'Адправіць паведамленне са спойлерам (абгортвае ў тэгі спойлера).';

  @override
  String get composerCommandTtsDescription =>
      'Адправіць паведамленне з агучваннем тэксту.';

  @override
  String get composerCommandNickDescription =>
      'Змяняць свой псеўданім у гэтай суполцы.';

  @override
  String get composerCommandKickDescription =>
      'Выгнаць удзельніка з гэтай суполкі.';

  @override
  String get composerCommandBanDescription =>
      'Забаніць удзельніка ў гэтай суполцы.';

  @override
  String get composerCommandMsgDescription =>
      'Адправіць асабістае паведамленне карыстальніку.';

  @override
  String get composerCommandSavedDescription => 'Адправіць захаванае медыя.';

  @override
  String get composerCommandStickerDescription => 'Адправіць стыкер.';

  @override
  String get composerCommandGifDescription => 'Знайсці і адправіць GIF.';

  @override
  String get composerCommandMemberOption =>
      'Удзельнік, да якога трэба ўжыць каманду.';

  @override
  String get composerCommandReasonOption => 'Прычына (неабавязкова).';

  @override
  String get composerCommandMessageOption =>
      'Паведамленне, якое трэба адправіць.';

  @override
  String get composerCommandQueryOption => 'Што шукаць.';

  @override
  String get composerCommandNicknameOption =>
      'Ваш новы псеўданім. Пакіньце пустым, каб скінуць.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Колькі нядаўніх паведамленняў удзельніка выдаліць.';

  @override
  String get composerCommandDeleteMessagesNone => 'Нічога не выдаляць';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Апошнія дні: $count';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'За апошнія 24 гадзіны';

  @override
  String get composerCommandOptionRequired =>
      'Гэты параметр абавязковы. Укажыце значэнне.';

  @override
  String get composerCommandClear => 'Ачысціць каманду';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Вы змянілі свой псеўданім у гэтай суполцы з **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Невядомы карыстальнік';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не ўдалося адправіць паведамленне карыстальніку **$username**. Магчыма, гэты карыстальнік выключыў асабістыя паведамленні або заблакіраваў вас.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return 'яшчэ +$count';
  }

  @override
  String get addGuildModalTitle => 'Дадаць суполку';

  @override
  String get addGuildModalLandingDescription =>
      'Стварыце новую суполку або далучыцеся да наяўнай.';

  @override
  String get addGuildCreateCommunity => 'Стварыць суполку';

  @override
  String get addGuildJoinCommunity => 'Далучыцца да суполкі';

  @override
  String get addGuildImportDiscordTemplate => 'Імпартаваць шаблон Discord';

  @override
  String get addGuildJoinTitle => 'Далучыцца да суполкі';

  @override
  String get addGuildJoinDescription =>
      'Увядзіце спасылку-запрашэнне, каб далучыцца да суполкі.';

  @override
  String get addGuildInviteLinkLabel => 'Спасылка-запрашэнне';

  @override
  String get addGuildJoinSubmit => 'Далучыцца да суполкі';

  @override
  String get addGuildInviteInvalid =>
      'Гэта запрашэнне несапраўднае або тэрмін яго дзеяння скончыўся.';

  @override
  String get addGuildCreateTitle => 'Стварыць суполку';

  @override
  String get addGuildCreateDescription =>
      'Стварыце суполку, дзе вы з сябрамі зможаце размаўляць.';

  @override
  String get addGuildCreateNameLabel => 'Назва суполкі';

  @override
  String get addGuildCreateSubmit => 'Стварыць суполку';

  @override
  String get addGuildCreateFailed =>
      'Не ўдалося стварыць суполку. Паспрабуйце яшчэ раз.';

  @override
  String get addGuildCreateClaimTitle => 'Замацуйце за сабой уліковы запіс';

  @override
  String get addGuildCreateClaimDescription =>
      'Каб стварыць суполку, замацуйце за сабой уліковы запіс.';

  @override
  String get addGuildCreateVerifyTitle => 'Пацвердзіце электронную пошту';

  @override
  String get addGuildCreateVerifyDescription =>
      'Каб стварыць суполку, пацвердзіце адрас электроннай пошты.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Аніміраваныя значкі не падтрымліваюцца пры стварэнні новай суполкі. Выкарыстайце статычную выяву.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Ствараючы суполку, вы згаджаецеся выконваць і падтрымліваць ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'правілы супольнасці $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Гэты экзэмпляр складаецца з адной суполкі, таму ствараць дадатковыя суполкі нельга.';

  @override
  String get addGuildCreateChangeIcon => 'Змяніць значок';

  @override
  String get addGuildCreateIconLabel => 'Значок суполкі';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Да 10 МБ. Рэкамендавана: 512×512 пкс';

  @override
  String get addGuildImportDescription =>
      'Устаўце URL шаблону Discord, каб імпартаваць яго структуру ў новую суполку.';

  @override
  String get addGuildImportUrlLabel => 'URL шаблона';

  @override
  String get addGuildImportUrlInvalid =>
      'Увядзіце правільны URL або код шаблону Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не ўдалося атрымаць шаблон суполкі. Магчыма, шаблон не існуе або знешні сэрвіс недаступны.';

  @override
  String get addGuildImportInvalidResponse =>
      'Гэта не падобна на правільны адказ з шаблонам.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return 'Тэкставыя каналы: $textChannelCount, галасавыя: $voiceChannelCount, катэгорыі: $categoryCount, ролі: $roleCount';
  }

  @override
  String get addGuildImportRemoveIcon => 'Выдаліць значок';

  @override
  String get addGuildImportTemplateInvalid =>
      'Даныя шаблона суполкі няправільныя або пашкоджаныя.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Прыбраць усе рэакцыі';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Вы сапраўды хочаце прыбраць усе рэакцыі з гэтага паведамлення?';

  @override
  String get chatMessagePinConfirm => 'Замацаваць';

  @override
  String get chatMessagePinConfirmDescription =>
      'Замацаваць гэта паведамленне ў канале, каб яго бачылі ўсе.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Адмацаваць паведамленне';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Адправіць гэта замацаванае паведамленне назад у мінулае?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username замацоўвае ў гэтым канале $messageLink. Глядзіце $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'паведамленне';

  @override
  String get systemPinMessageAllPinsLink => 'усе замацаваныя паведамленні';

  @override
  String get channelPinsEmptyTitle => 'Няма замацаваных паведамленняў';

  @override
  String get channelPinsEmptyDescription =>
      'Тут паказваюцца замацаваныя паведамленні.';

  @override
  String get channelDetailsFallbackTitle => 'Падрабязнасці';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Групавы чат · удзельнікаў: $count';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Закрыць размову з $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Пакінуць $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Налады канала';

  @override
  String get channelDetailsGroupSettingsTitle => 'Налады групы';

  @override
  String get channelDetailsDmSettingsTitle => 'Налады асабістага чата';

  @override
  String get channelDetailsInvitePeople => 'Запрасіць людзей';

  @override
  String get channelDetailsCopyLink => 'Скапіяваць спасылку';

  @override
  String get channelMenuCopyChannelLink => 'Скапіяваць спасылку на канал';

  @override
  String get channelMenuCopyRedirectLink =>
      'Скапіяваць спасылку перанакіравання';

  @override
  String get channelDetailsAddFriendsToGroup => 'Дадаць сяброў у групу';

  @override
  String get channelDetailsGroupInvites => 'Запрашэнні ў групу';

  @override
  String get channelDetailsEditChannel => 'Рэдагаваць канал';

  @override
  String get channelDetailsDeleteChannel => 'Выдаліць канал';

  @override
  String get channelSettingsEditCategory => 'Рэдагаваць катэгорыю';

  @override
  String get channelSettingsTabOverview => 'Агульныя звесткі';

  @override
  String get channelSettingsTabPermissions => 'Дазволы';

  @override
  String get channelSettingsTabInvites => 'Запрашэнні';

  @override
  String get channelSettingsTabWebhooks => 'Вэб-хукі';

  @override
  String get channelSettingsDeleteChannel => 'Выдаліць канал';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Вы сапраўды хочаце выдаліць $channelName? Гэта нельга адмяніць.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Вы сапраўды хочаце выдаліць $categoryName? Гэта нельга адмяніць.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Выдаліць катэгорыю';

  @override
  String get channelSettingsChannelUpdated => 'Канал абноўлены';

  @override
  String get channelSettingsChannelName => 'Назва канала';

  @override
  String get channelSettingsCategoryName => 'Назва катэгорыі';

  @override
  String get channelSettingsMyCategory => 'Мая катэгорыя';

  @override
  String get categoryExpandCategory => 'Разгарнуць катэгорыю';

  @override
  String get categoryCollapseCategory => 'Згарнуць катэгорыю';

  @override
  String get categoryExpandAllCategories => 'Разгарнуць усе катэгорыі';

  @override
  String get categoryCollapseAllCategories => 'Згарнуць усе катэгорыі';

  @override
  String get categoryMuteCategory => 'Заглушыць катэгорыю';

  @override
  String get categoryUnmuteCategory => 'Уключыць апавяшчэнні катэгорыі';

  @override
  String get categoryCopyCategoryId => 'Скапіяваць ID катэгорыі';

  @override
  String get categoryIdCopied => 'ID катэгорыі скапіяваны';

  @override
  String get channelSettingsChannelNamePlaceholder => 'агульны';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тэма';

  @override
  String get channelSettingsTopicPlaceholder => 'Дадаць тэму гэтаму каналу';

  @override
  String get channelSettingsInsertEmoji => 'Уставіць эмодзі';

  @override
  String get channelSettingsTopicTooLongTitle => 'Тэма канала занадта доўгая.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Скараціце тэму і паспрабуйце яшчэ раз.';

  @override
  String get channelSettingsSlowmode => 'Павольны рэжым';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Інтэрвал паміж паведамленнямі. Удзельнікі з дазволам «$bypassSlowmodePermissionLabel» могуць яго абыходзіць.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Выключана';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours гадз';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute хвіліна';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour гадзіна';
  }

  @override
  String get channelSettingsVoiceQuality => 'Якасць голасу';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Вышэйшы бітрэйт = лепшая якасць і большы расход трафіку.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits кбіт/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Ліміт удзельнікаў';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максімальная колькасць удзельнікаў, якія могуць далучыцца адначасова. 0 — без абмежаванняў.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікі',
      one: '$count удзельнік',
      zero: '∞ Без абмежаванняў',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ліміт падключэнняў';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максімальная колькасць актыўных падключэнняў аднаго ўдзельніка ў гэтым канале.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count падлучэння',
      many: '$count падлучэнняў',
      few: '$count падлучэнні',
      one: '$count падлучэнне',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Галасавы рэгіён';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Выберыце галасавы рэгіён для гэтага канала. Пры аўтаматычным выбары выкарыстоўваецца бліжэйшы рэгіён.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Аўтаматычна';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Не ўдалося загрузіць галасавыя рэгіёны';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Перавызначыць наладу ўзроўню «$scopeLevel» для гэтага канала. Змесціва для дарослых паказваецца толькі пасля бар’ера на ўваходзе.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Успадкаваць';

  @override
  String get channelSettingsMatureContentOn => 'Уключана';

  @override
  String get channelSettingsMatureContentOff => 'Выключана';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Пазначае гэты канал як канал са змесцівам для дарослых.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Не ставіць для гэтага канала бар’ер змесціва для дарослых.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Успадкавана ад $inheritedSourceLabel: уключана';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Успадкавана ад $inheritedSourceLabel: выключана';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Катэгорыя';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Суполка';

  @override
  String get channelSettingsContentWarningToggle =>
      'Паказваць папярэджанне аб змесціве ў гэтым канале';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Уключае запыт згоды перад уваходам у гэты канал.';

  @override
  String get channelSettingsContentWarningText => 'Уласны тэкст папярэджання';

  @override
  String get channelSettingsContentWarningDefault =>
      'Тут ёсць адчувальнае змесціва.';

  @override
  String get channelSettingsUnknownRole => 'Невядомая роля';

  @override
  String get channelSettingsUnknownUser => 'Невядомы карыстальнік';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Перавызначэнні доступу';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Змяніць доступ для $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад да перавызначэнняў';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Наладзьце базавы доступ да гэтага канала';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Наладзьце перавызначэнні для гэтай ролі';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Наладзьце перавызначэнні для гэтага ўдзельніка';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Пошук дазволаў…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Доступ да канала абноўлены';

  @override
  String get channelSettingsPermissionsTitle => 'Кіраванне доступам';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Гэты канал сінхранізаваны з бацькоўскай катэгорыяй ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Гэты канал не сінхранізаваны з бацькоўскай катэгорыяй ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Сінхранізаваць з катэгорыяй';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Канал сінхранізаваны з бацькоўскай катэгорыяй';

  @override
  String get channelSettingsPermissionsAddOverride => 'Дадаць перавызначэнне';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Пошук роляў або ўдзельнікаў…';

  @override
  String get channelSettingsDeleteInvite => 'Выдаліць запрашэнне';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Выдаліць гэта запрашэнне? Гэта дзеянне нельга адмяніць.';

  @override
  String get channelSettingsCopyInviteCode => 'Скапіяваць код запрашэння';

  @override
  String get channelSettingsCopyInviteUrl => 'Скапіяваць URL запрашэння';

  @override
  String get channelSettingsWebhookCreated => 'Вэб-хук створаны';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Не ўдалося стварыць вэб-хук';

  @override
  String get channelSettingsCreateWebhook => 'Стварыць вэб-хук';

  @override
  String get channelSettingsInvitesDescription =>
      'Кіраваць спасылкамі-запрашэннямі ў гэты канал.';

  @override
  String get channelSettingsInvitesCreate => 'Стварыць запрашэнне';

  @override
  String get channelSettingsInvitesEmpty => 'Няма спасылак-запрашэнняў';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'У гэтага канала пакуль няма спасылак-запрашэнняў. Стварыце спасылку, каб запрашаць людзей у гэты канал.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Пры загрузцы спасылак-запрашэнняў гэтага канала адбылася памылка. Паспрабуйце яшчэ раз.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Кіраваць уваходнымі вэб-хукамі, якія могуць публікаваць паведамленні ў гэты канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Няма вэб-хукаў';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Для гэтага канала не наладжана ніводнага вэб-хука. Стварыце вэб-хук, каб знешнія праграмы маглі публікаваць паведамленні.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Гэты канал не падтрымлівае вэб-хукі.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Каб праглядаць і змяняць вэб-хукі гэтага канала, патрэбны дазвол «$permission».';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Не ўдалося загрузіць вэб-хукі';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Пры загрузцы вэб-хукаў гэтага канала адбылася памылка. Паспрабуйце яшчэ раз.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Аўтар: $creator, $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Загрузіць выяву';

  @override
  String get channelSettingsWebhooksRemove => 'Прыбраць';

  @override
  String get channelSettingsWebhooksName => 'Імя';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Назва вэб-хука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL вэб-хука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Скапіяваць URL вэб-хука';

  @override
  String get channelSettingsWebhooksDelete => 'Выдаліць вэб-хук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Не ўдалося выдаліць гэты вэб-хук';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Выдаліць гэты вэб-хук? Гэта нельга адмяніць.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get channelMenuOpenChat => 'Адкрыць чат';

  @override
  String get channelMenuDuplicateChannel => 'Стварыць копію канала';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новы канал атрымае дазволы канала $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новы галасавы канал атрымае дазволы, ліміт карыстальнікаў і бітрэйт канала $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Перамясціць у катэгорыю';

  @override
  String get channelMenuNoCategory => 'Без катэгорыі';

  @override
  String get channelMoveCategoryFullTitle => 'Катэгорыя запоўнена';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Гэта катэгорыя ўжо змяшчае максімальную колькасць каналаў: $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Скінуць стан згоды на змесціва для дарослых';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Выдаліць вашы паведамленні ў гэтым канале?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Будуць назаўсёды выдалены ўсе паведамленні, якія вы калі-небудзь адпраўлялі ў гэтым канале. Гэта дзеянне нельга адмяніць.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Выдаліць мае паведамленні';

  @override
  String get channelMenuDeletedYourMessages => 'Вашы паведамленні выдалены';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Не ўдалося выдаліць вашы паведамленні';

  @override
  String get channelDetailsSystemMessage => 'Сістэмнае паведамленне';

  @override
  String get channelDetailsTextChannel => 'Тэкставы канал';

  @override
  String get channelDetailsVoiceChannel => 'Галасавы канал';

  @override
  String get channelDetailsCategory => 'Катэгорыя';

  @override
  String get channelDetailsLinkChannel => 'Канал-спасылка';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Размова заглушана';

  @override
  String get channelDetailsUnmutedConversation => 'Заглушэнне размовы знята';

  @override
  String get channelDetailsMutedChannel => 'Канал заглушаны';

  @override
  String get channelDetailsUnmutedChannel => 'Заглушэнне канала знята';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Налады апавяшчэнняў абноўлены';

  @override
  String get channelDetailsTabMembers => 'Удзельнікі';

  @override
  String get channelDetailsTabPins => 'Замацаваныя';

  @override
  String get channelDetailsActionMute => 'Заглушыць';

  @override
  String get channelDetailsActionUnmute => 'Уключыць апавяшчэнні';

  @override
  String get channelDetailsActionSearch => 'Пошук';

  @override
  String get channelDetailsActionMore => 'Яшчэ';

  @override
  String get channelDetailsMembersEmptyTitle => 'Няма ўдзельнікаў для паказу';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Удзельнікі з’явяцца тут, калі загрузяцца даныя суполкі.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Вы не можаце праглядаць удзельнікаў';

  @override
  String get memberListPermissionDeniedBody =>
      'Вы не можаце праглядаць удзельнікаў гэтага канала ў гэтай суполцы';

  @override
  String get memberListUnavailableTitle => 'Спіс удзельнікаў недаступны';

  @override
  String get memberListUnavailableBody =>
      'Спісы ўдзельнікаў часова недаступныя ў гэтай суполцы';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не ўдалося загрузіць замацаваныя паведамленні';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Удзельнікі з дазволам «Замацоўваць паведамленні» могуць замацоўваць паведамленні, каб іх бачылі ўсе.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'У гэтай размове вы можаце замацоўваць паведамленні, каб іх бачылі ўсе.';

  @override
  String get channelDetailsPinsEndReached => 'Вы дайшлі да канца';

  @override
  String get channelHeaderPinnedMessages => 'Замацаваныя паведамленні';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Замацаваныя паведамленні, ёсць непрачытаныя';

  @override
  String get channelHeaderMemberList => 'Спіс удзельнікаў';

  @override
  String get channelHeaderInbox => 'Уваходныя';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Налады апавяшчэнняў, заглушана';

  @override
  String get channelHeaderOpenDetails => 'Адкрыць звесткі пра канал';

  @override
  String get channelDetailsSearchTitle => 'Пошук';

  @override
  String get channelDetailsSearchHint => 'Пошук паведамленняў';

  @override
  String get channelDetailsSearchFilterFrom => 'Ад';

  @override
  String get channelDetailsSearchFilterHas => 'Змяшчае';

  @override
  String get channelDetailsSearchFilterIn => 'У';

  @override
  String get channelDetailsSearchFilterMentions => 'Згадванні';

  @override
  String get channelDetailsSearchFilterMore => 'Яшчэ';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Актыўна';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return 'Каналаў: $count';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return 'Карыстальнікаў: $count';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Карыстальнік';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Вэб-хук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Фільтраваць па канале';

  @override
  String get channelDetailsSearchChannelsHint => 'Пошук каналаў';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Каналы не знойдзены';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Замацавана';

  @override
  String get channelDetailsSearchPinnedTrue => 'Толькі замацаваныя';

  @override
  String get channelDetailsSearchPinnedFalse => 'Без замацаваных';

  @override
  String get channelDetailsSearchClearFilter => 'Ачысціць';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тып аўтара';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Рэжым даты';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Выберыце дату';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Хост спасылкі';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Назва файла змяшчае';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Пашырэнне файла';

  @override
  String get channelDetailsSearchContentPoll => 'Апытанне';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Паведамленні з апытаннем';

  @override
  String get channelDetailsSearchContentForward => 'Пераслаць';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Перасланыя паведамленні';

  @override
  String get channelDetailsSearchFilterSort => 'Сартаванне';

  @override
  String get channelHeaderSearchFiltersTitle => 'Фільтры пошуку';

  @override
  String get channelHeaderSearchRecentTitle => 'Нядаўнія пошукі';

  @override
  String get channelHeaderSearchUsersTitle => 'Карыстальнікі';

  @override
  String get channelHeaderSearchChannelsTitle => 'Каналы';

  @override
  String get channelHeaderSearchValuesTitle => 'Значэнні';

  @override
  String get channelHeaderSearchDatesTitle => 'Даты';

  @override
  String get channelHeaderSearchDefaultBadge => 'Прадвызначана';

  @override
  String get channelHeaderSearchClearHistory => 'Ачысціць';

  @override
  String get channelSearchRemoveRecent => 'Выдаліць з нядаўніх пошукаў';

  @override
  String get channelSearchFiltersButton => 'Фільтры';

  @override
  String get channelSearchFilterMenuTitle => 'Фільтраваць вынікі';

  @override
  String get channelSearchFilterFromLabel => 'Ад пэўнага чалавека';

  @override
  String get channelSearchFilterMentionsLabel => 'Згадвае пэўнага чалавека';

  @override
  String get channelSearchFilterHasLabel =>
      'Ёсць спасылка, файл або ўбудаванне';

  @override
  String get channelSearchFilterInLabel => 'У пэўным канале';

  @override
  String get channelSearchFilterDuringLabel => 'Адпраўлена ў пэўны дзень';

  @override
  String get channelSearchFilterBeforeLabel => 'Адпраўлена да пэўнай даты';

  @override
  String get channelSearchFilterAfterLabel => 'Адпраўлена пасля пэўнай даты';

  @override
  String get channelSearchFilterPinnedLabel => 'Замацаванае ці не';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Па тыпе аўтара';

  @override
  String get channelSearchDateToday => 'Сёння';

  @override
  String get channelSearchDateYesterday => 'Учора';

  @override
  String get channelSearchTabMessages => 'Паведамленні';

  @override
  String get channelSearchTabImages => 'Выявы';

  @override
  String get channelSearchTabPins => 'Замацаваныя';

  @override
  String get channelSearchTabLinks => 'Спасылкі';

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
  String get channelHeaderSearchFilterDescFrom => 'карыстальнік';

  @override
  String get channelHeaderSearchFilterDescMentions => 'карыстальнік';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'спасылка, убудаванне, выява, відэа, гук, файл, стыкер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата або дыяпазон дат';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата або дыяпазон дат';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата або дыяпазон дат';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата або дыяпазон дат';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'так або не';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'карыстальнік, бот або вэб-хук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'імя хоста, напрыклад example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'частка назвы файла далучэння';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'пашырэнне файла, напрыклад png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'па часе або па рэлевантнасці';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'па ўзрастанні або па змяншэнні';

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
      other: '$countString выніку',
      many: '$countString вынікаў',
      few: '$countString вынікі',
      one: '$countString вынік',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Фільтраваць па карыстальніку';

  @override
  String get channelDetailsSearchFilterByContent => 'Фільтраваць па змесціве';

  @override
  String get channelDetailsSearchSortBy => 'Сартаваць вынікі па';

  @override
  String get channelDetailsSearchIn => 'Шукаць у';

  @override
  String get channelDetailsSearchEmptyTitle => 'Пошук у гэтай размове';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Увядзіце тэкст, аўтара або фільтр змесціва, каб знайсці паведамленні.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Паведамленні індэксуюцца';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Паспрабуйце яшчэ раз крыху пазней, калі пошук скончыць індэксаваць гэту вобласць.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Няма вынікаў';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Паспрабуйце іншыя пошукавыя запыты або фільтры.';

  @override
  String get channelDetailsMembersOnline => 'У сетцы';

  @override
  String get channelDetailsMembersOffline => 'Не ў сетцы';

  @override
  String get channelDetailsMemberYou => 'Вы';

  @override
  String get channelDetailsSearchUsersHint => 'Шукаць карыстальнікаў';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Пачніце ўводзіць, каб шукаць удзельнікаў';

  @override
  String get channelDetailsSearchUsersEmpty => 'Карыстальнікі не знойдзены';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Няма даступных карыстальнікаў';

  @override
  String get channelDetailsDone => 'Гатова';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Паказаць паведамленні, якія змяшчаюць:';

  @override
  String get channelDetailsRetry => 'Паўтарыць';

  @override
  String get channelDetailsPinnedMessageTitle => 'Замацаванае паведамленне';

  @override
  String get channelDetailsSearchResultTitle => 'Вынік пошуку';

  @override
  String get channelDetailsJumpToMessage => 'Перайсці да паведамлення';

  @override
  String get channelDetailsUnpinMessage => 'Адмацаваць паведамленне';

  @override
  String get channelDetailsCopyMessageLink =>
      'Скапіяваць спасылку на паведамленне';

  @override
  String get channelDetailsCopyMessageId => 'Скапіяваць ID паведамлення';

  @override
  String get channelDetailsMessageUnpinned => 'Паведамленне адмацавана';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Цяперашняя суполка';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Цяперашні асабісты чат';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Усе суполкі';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Толькі ўсе асабістыя чаты';

  @override
  String get channelDetailsSearchScopeAllDms => 'Усе асабістыя чаты';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Толькі адкрытыя асабістыя чаты';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Адкрытыя асабістыя чаты';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Усе асабістыя чаты + суполкі';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Адкрытыя асабістыя чаты + суполкі';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Шукаць толькі ў цяперашняй суполцы';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Шукаць толькі ў цяперашнім асабістым чаце';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Ва ўсіх суполках, у якіх вы цяпер ёсць';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Толькі ва ўсіх асабістых чатах, у якіх вы калі-небудзь былі';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Ва ўсіх асабістых чатах, у якіх вы калі-небудзь былі';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Толькі ва ўсіх асабістых чатах, адкрытых цяпер';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Ва ўсіх асабістых чатах, адкрытых цяпер';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Ва ўсіх асабістых чатах, у якіх вы калі-небудзь былі, і ва ўсіх суполках, у якіх вы цяпер ёсць';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Ва ўсіх адкрытых цяпер асабістых чатах і ва ўсіх суполках, у якіх вы цяпер ёсць';

  @override
  String get channelDetailsSearchSortNewest => 'Спачатку найноўшыя';

  @override
  String get channelDetailsSearchSortOldest => 'Спачатку найстарэйшыя';

  @override
  String get channelDetailsSearchSortRelevance => 'Найбольш адпаведныя';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Спачатку паказваць найноўшыя паведамленні';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Спачатку паказваць найстарэйшыя паведамленні';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Спачатку паказваць найбольш адпаведныя паведамленні';

  @override
  String get channelDetailsSearchContentImage => 'Загрузка выявы';

  @override
  String get channelDetailsSearchContentVideo => 'Загрузка відэа';

  @override
  String get channelDetailsSearchContentAudio => 'Загрузка аўдыя';

  @override
  String get channelDetailsSearchContentFile => 'Загрузка файла';

  @override
  String get channelDetailsSearchContentLink => 'Спасылка';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Папярэдні прагляд спасылкі або ўбудаванне';

  @override
  String get channelDetailsSearchContentSticker => 'Стыкер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Толькі загружаныя выявы';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Толькі загружаныя відэафайлы';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Толькі загружаныя аўдыяфайлы';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Любое загружанае далучэнне';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL, набраны ў тэксце паведамлення';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Згенераваныя папярэднія прагляды і разгорнутыя ўбудаванні, а не загружаныя файлы';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стыкер, далучаны да паведамлення';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return 'Тыпаў: $count';
  }

  @override
  String get personalNotesTitle => 'Асабістыя нататкі';

  @override
  String get personalNotesSubtitle =>
      'Ваша прыватная прастора для думак і напамінаў';

  @override
  String groupDmWelcome(String displayName) {
    return 'Сардэчна запрашаем у $displayName. Дадайце сяброў, каб група ажыла.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Рэдагаваць групу';

  @override
  String get groupDmWelcomeAddFriends => 'Дадаць сяброў у групу';

  @override
  String get dmGroupInvites => 'Запрашэнні';

  @override
  String get groupDmEditTitle => 'Рэдагаваць групу';

  @override
  String get groupDmGroupName => 'Назва групы';

  @override
  String get groupDmMyGroup => 'Мая група';

  @override
  String get groupDmGroupNameMaxLength =>
      'Назва групы мусіць змяшчаць не больш за 100 сімвалаў';

  @override
  String get groupDmGroupIcon => 'Значок групы';

  @override
  String get groupDmUploadIcon => 'Загрузіць значок';

  @override
  String get groupDmChangeIcon => 'Змяніць значок';

  @override
  String get groupDmRemoveIcon => 'Выдаліць значок';

  @override
  String get groupDmUpdated => 'Група абноўлена';

  @override
  String get groupDmUpdateFailed =>
      'Не ўдалося абнавіць групу. Паспрабуйце яшчэ раз.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Аніміраваныя значкі не падтрымліваюцца. Выкарыстайце статычную выяву.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Аніміраваныя значкі не падтрымліваюцца';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файл значка занадта вялікі';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Файл значка занадта вялікі. Выберыце файл меншы за $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Фармат значка не падтрымліваецца';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Тып файла не падтрымліваецца.';

  @override
  String get groupDmInvalidImage => 'Няправільная выява';

  @override
  String get groupDmInvalidImageBody =>
      'Гэта выява няправільная. Паспрабуйце іншую.';

  @override
  String get groupDmAddFriends => 'Дадаць';

  @override
  String get groupDmOrSendInvite => 'або адпраўце сябру запрашэнне:';

  @override
  String get groupDmGenerateInviteLink => 'Стварыць спасылку-запрашэнне';

  @override
  String get groupDmCreateInvite => 'Стварыць';

  @override
  String get groupDmInviteExpires24Hours =>
      'Ваша запрашэнне дзейнічае 24 гадзіны';

  @override
  String get groupDmAddFriendFailed =>
      'Не ўдалося дадаць гэтага сябра ў групу. Паспрабуйце яшчэ раз.';

  @override
  String get groupDmGroupFull =>
      'Гэта група запоўнена. Каб дадаць іншых людзей, спачатку выдаліце кагосьці.';

  @override
  String get groupDmRateLimited =>
      'Вы занадта спяшаецеся. Пачакайце крыху і паспрабуйце яшчэ раз.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не ўдалося стварыць спасылку-запрашэнне. Паспрабуйце яшчэ раз.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не ўдалося стварыць спасылку-запрашэнне. Паспрабуйце яшчэ раз.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'У вас няма дазволу ствараць запрашэнні ў гэтым канале.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Суполка дасягнула ліміту запрашэнняў.';

  @override
  String get groupDmCopyInviteFailed =>
      'Не ўдалося скапіяваць спасылку-запрашэнне';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Кіраваць запрашэннямі можа толькі ўладальнік групы.';

  @override
  String get groupDmNoInvitesCreated => 'Запрашэнні не створаны';

  @override
  String get groupDmLoadingInvites => 'Загрузка запрашэнняў...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Не ўдалося загрузіць запрашэнні. Паспрабуйце яшчэ раз.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Адклікаць гэта запрашэнне? Гэта дзеянне нельга адмяніць.';

  @override
  String get groupDmInviteRevoked => 'Запрашэнне адклікана';

  @override
  String get groupDmRemoveFromGroup => 'Выдаліць з групы';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Выдаліць $userName з групы?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Прыбраць';

  @override
  String get groupDmRemovedFromGroup => 'Выдалены з групы';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return 'Карыстальнік $userName яшчэ ў групе. Паспрабуйце яшчэ раз праз хвіліну.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Аўтар: $name. Тэрмін дзеяння сканчаецца праз $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'У канале $channelName больш ранніх паведамленняў няма.';
  }

  @override
  String get personalNotesComposerHint => 'Напішыце сабе';

  @override
  String channelComposerHint(String channelName) {
    return 'Напісаць у #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Напісаць @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Напісаць у $groupName';
  }

  @override
  String get groupDmComposerHint => 'Група паведамленняў';

  @override
  String get composerHint => 'Паведамленне';

  @override
  String get composerOpenExpressionPicker => 'Адкрыць панэль выразаў';

  @override
  String get composerShowKeyboard => 'Паказаць клавіятуру';

  @override
  String get composerCloseAttachmentPanel => 'Закрыць выбар далучэнняў';

  @override
  String get composerSendMessage => 'Адправіць паведамленне';

  @override
  String get chatAttachmentPanelPhotos => 'Фота';

  @override
  String get chatAttachmentPanelFiles => 'Файлы';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Патрэбны доступ да фотатэкі';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Дайце доступ да фотатэкі, каб праглядаць і далучаць нядаўнія фота і відэа.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Адкрыць налады';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Тут паказаны толькі фота і відэа, якімі вы дазволілі дзяліцца.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Кіраваць';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', адпраўляецца';

  @override
  String get messageAccessibilityFailedSuffix => ', не ўдалося адправіць';

  @override
  String get messageAccessibilityAttachmentSummary => 'далучэнне';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return 'далучэнні: $count';
  }

  @override
  String get messageAccessibilityImageSummary => 'выява';

  @override
  String get messageAccessibilityVideoSummary => 'відэа';

  @override
  String get messageAccessibilityAudioSummary => 'аўдыяфайл';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'стыкер $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'файл $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'далучэнне-спойлер';

  @override
  String get messageAccessibilityEmbedSummary => 'убудаванне';

  @override
  String get messageAccessibilityEmptySummary => 'паведамленне';

  @override
  String get personalNotesPrivateSpace => 'Ваша прыватная прастора';

  @override
  String get purgePersonalNotes => 'Ачысціць асабістыя нататкі';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Усе паведамленні і далучэнні ў вашых асабістых нататках будуць выдалены назаўсёды. Гэта нельга адмяніць.';

  @override
  String get purgePersonalNotesConfirmButton => 'Ачысціць';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Выдалена паведамленняў з асабістых нататак: $count';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Асабістыя нататкі ўжо былі пустыя';

  @override
  String get purgePersonalNotesFailed =>
      'Не ўдалося ачысціць асабістыя нататкі';

  @override
  String get userSettingsGroupYourAccount => 'Ваш уліковы запіс';

  @override
  String get userSettingsGroupBilling => 'Аплата';

  @override
  String get userSettingsGroupApplication => 'Праграма';

  @override
  String get userSettingsGroupDeveloper => 'Распрацоўшчык';

  @override
  String get userSettingsGroupStaffOnly => 'Толькі для супрацоўнікаў';

  @override
  String get userSettingsSearchPlaceholder => 'Пошук налад...';

  @override
  String get userSettingsSearchClear => 'Ачысціць пошук';

  @override
  String get userSettingsSearchNoResults => 'Налады не знойдзены';

  @override
  String get userSettingsCopyLinkToSection => 'Скапіяваць спасылку на раздзел';

  @override
  String get userSettingsCopyLinkToPage => 'Скапіяваць спасылку на старонку';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Старонка $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профіль';

  @override
  String get userSettingsNavSecurityLogin => 'Бяспека і ўваход';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Падарункі';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Замацуйце за сабой уліковы запіс';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Замацуйце за сабой уліковы запіс, каб актываваць падарункавыя коды Plutonium або кіраваць імі.';

  @override
  String get giftSettingsRedeemTitle => 'Актываваць падарунак';

  @override
  String get giftSettingsRedeemDescription =>
      'Увядзіце падарункавы код, каб актываваць Plutonium для свайго ўліковага запісу.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Увядзіце падарункавы код…';

  @override
  String get giftSettingsRedeemButton => 'Актываваць';

  @override
  String get giftSettingsRedeemSuccess =>
      'Падарунак актываваны. Карыстайцеся Plutonium з задавальненнем.';

  @override
  String get giftSettingsPurchasedTitle => 'Купленыя падарункі';

  @override
  String get giftSettingsPurchasedDescription =>
      'Кіруйце купленымі падарункавымі кодамі Plutonium. Падзяліцеся спасылкай на падарунак з кімсьці асаблівым або актывуйце яго для сябе!';

  @override
  String get giftSettingsEmptyTitle => 'Пакуль няма падарункаў';

  @override
  String get giftSettingsEmptyDescription =>
      'Купіце падарунак Plutonium на ўкладцы Plutonium, каб падзяліцца з сябрамі.';

  @override
  String get giftSettingsGoToPlutonium => 'Перайсці да Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Не ўдалося загрузіць інвентар падарункаў';

  @override
  String get giftSettingsLoadFailedDescription => 'Паспрабуйце пазней.';

  @override
  String get giftSettingsTryAgain => 'Паспрабаваць яшчэ раз';

  @override
  String get giftSettingsGiftUrl => 'URL падарунка';

  @override
  String get giftSettingsCopy => 'Скапіяваць';

  @override
  String get giftSettingsCopied => 'Скапіявана';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Куплены $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Актываваны $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Актываваны карыстальнікам $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Гэты падарунак ужо актываваны';

  @override
  String get giftSettingsRedeemForYourself => 'Актываваць для сябе';

  @override
  String get giftSettingsShareWithFriend => 'Падзяліцца з сябрам';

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
  String get premiumMonthly => 'Штомесяц';

  @override
  String get premiumYearly => 'Штогод';

  @override
  String get premiumBuyGift => 'Купіць падарунак';

  @override
  String get premiumScrollPrompt =>
      'Пракруціце ўніз, каб убачыць усе перавагі Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Бясплатна ці Plutonium';

  @override
  String get premiumFreeColumn => 'Бясплатна';

  @override
  String get premiumGiftBannerOne => 'Вас чакае новы падарункавы код!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Новыя падарункавыя коды, якія вас чакаюць: $count!';
  }

  @override
  String get premiumViewGifts => 'Паглядзець падарункі';

  @override
  String get premiumReadyToUpgrade => 'Гатовыя да паляпшэння?';

  @override
  String get premiumReadyToBuyGift => 'Гатовыя купіць падарунак?';

  @override
  String get premiumManageSubscription => 'Кіраваць падпіскай';

  @override
  String get premiumRedeemGiftCode => 'Актываваць падарункавы код';

  @override
  String get premiumGiftBadge => 'Падарунак';

  @override
  String get premiumCancelSubscriptionTitle => 'Скасаваць падпіску?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Перавагі застаюцца ў вас да наступнай даты працягнення, а потым у вас будзе 3-дзённы льготны перыяд, каб падпісацца зноў і захаваць гісторыю падпіскі.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Скасаваць падпіску';

  @override
  String get premiumPurchaseHistoryTitle => 'Гісторыя пакупак';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Вашы апошнія рахункі. Каб змяніць спосаб аплаты падпіскі, дадайце або выберыце яго ў плацежным партале і зрабіце прадвызначаным.';

  @override
  String get premiumManagePaymentMethods => 'Кіраваць спосабамі аплаты';

  @override
  String get premiumSelfServeRefundButton => 'Вярнуць грошы за апошнюю пакупку';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Купляючы, вы згаджаецеся з нашымі <terms>Умовамі выкарыстання</terms> і <privacy>Палітыкай прыватнасці</privacy>.',
      'terms':
          'Купляючы, вы згаджаецеся з нашымі <terms>Умовамі выкарыстання</terms>.',
      'other':
          'Купляючы, вы згаджаецеся з нашай <privacy>Палітыкай прыватнасці</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Купляючы, вы пагадзіліся з нашымі <terms>Умовамі выкарыстання</terms> і <privacy>Палітыкай прыватнасці</privacy>.',
      'terms':
          'Купляючы, вы пагадзіліся з нашымі <terms>Умовамі выкарыстання</terms>.',
      'other':
          'Купляючы, вы пагадзіліся з нашай <privacy>Палітыкай прыватнасці</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Умовы выкарыстання</terms> і <privacy>Палітыка прыватнасці</privacy>',
      'terms': '<terms>Умовы выкарыстання</terms>',
      'other': '<privacy>Палітыка прыватнасці</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Актыўная да $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Скасоўваецца';

  @override
  String premiumCancelsOn(String date) {
    return 'Скасуецца $date. Да гэтага часу перавагі застаюцца актыўнымі.';
  }

  @override
  String get premiumReactivateSubscription => 'Аднавіць';

  @override
  String premiumGiftedUntil(String date) {
    return 'Падаравана да $date. Аўтаматычна не працягваецца.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Падараваны час скончыўся. Падпішыцеся, каб захаваць Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Пры афармленні падпіскі аплата спісваецца адразу. Рэшта падараванага часу дадасца пасля аплачанага перыяду.';

  @override
  String get premiumComparisonFeatureColumn => 'Функцыя';

  @override
  String get premiumDisclaimerRefund =>
      'Вярнуць грошы самастойна можна на працягу 3 дзён пасля аплаты, не часцей за раз у 30 дзён. Пасля вяртання грошай падпіска скасоўваецца. Пакупнікі з ЕС/ЕЭП пры афармленні пакупкі адмаўляюцца ад 14-дзённага права на адмову ад дагавора, каб атрымаць доступ адразу. Замест апратэставання плацяжу праз банк карыстайцеся кнопкай вяртання грошай у праграме. Апратэставанне плацяжу можа назаўсёды абмежаваць ваш уліковы запіс. Stripe бяспечна апрацоўвае плацяжы. Мы ніколі не бачым поўны нумар вашай карткі.';

  @override
  String get premiumTermsOfService => 'Умовы выкарыстання';

  @override
  String get premiumPrivacyPolicy => 'Палітыка прыватнасці';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Не ўдалося пачаць афармленне заказу';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Пры пачатку афармлення заказу штосьці пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get premiumPlanUnavailable =>
      'Гэты план недаступны. Звярніцеся ў службу падтрымкі.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Гэты план недаступны. Звярніцеся да адміністратараў гэтага экзэмпляра.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Цэны ў гэтай версіі праграмы крыху вышэйшыя, бо $percent кожнага плацяжу ідзе на выдаткі на яе распаўсюджванне.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завяршыць аплату';

  @override
  String get premiumCompletePaymentBody =>
      'Цяпер вы пяройдзеце ў Stripe, каб завяршыць аплату. Пасля аплаты вярніцеся ў Fluxer.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Выберыце спосаб аплаты';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Плаціце праз Pix automático, каб дазволіць рэгулярныя спісанні проста з вашага бразільскага банка. Або выберыце «Аплата карткай», каб увесці даныя крэдытнай карткі на наступным экране Stripe.';

  @override
  String get premiumUsePix => 'Выкарыстаць Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Плаціце праз UPI, каб аформіць у вашым індыйскім банку электроннае даручэнне паводле правіл RBI. Або выберыце «Аплата карткай», каб увесці даныя крэдытнай карткі на наступным экране Stripe.';

  @override
  String get premiumUseUpi => 'Выкарыстаць UPI';

  @override
  String get premiumUseCard => 'Выкарыстаць картку';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Не ўдалося адкрыць плацежны партал';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Пры адкрыцці плацежнага партала штосьці пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Вы ўжо Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary ужо дае бестэрміновы доступ, таму рэгулярная падпіска не патрэбна. Купляць падарункі для іншых па-ранейшаму можна.';

  @override
  String get premiumExistingSubscriptionTitle => 'Падпіска ўжо ёсць';

  @override
  String get premiumExistingSubscriptionBody =>
      'Мы знайшлі ў гэтага ўліковага запісу наяўную падпіску Fluxer Plutonium. Кіруйце ёю ў абароненым плацежным партале, каб абнавіць плацежныя даныя або праверыць стан працягнення. Калі вы толькі што аплацілі, пачакайце хвіліну і зноў адкрыйце гэту старонку.';

  @override
  String get premiumPurchasesDisabledTitle => 'Пакупкі недаступныя';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Пакупкі для гэтага ўліковага запісу адключаны. Калі гэта падобна на памылку, напішыце на $supportEmail.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Пакупкі для гэтага ўліковага запісу адключаны. Калі вам здаецца, што гэта памылка, звярніцеся да адміністратараў гэтага экзэмпляра.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Каб купіць Fluxer Plutonium, замацуйце за сабой уліковы запіс.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Каб купіць Fluxer Plutonium, пацвердзіце адрас электроннай пошты.';

  @override
  String get premiumPerkCommunities => 'Суполкі';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Ліміт сімвалаў у паведамленні';

  @override
  String get premiumPerkFileUploadSize => 'Памер файла для загрузкі';

  @override
  String get premiumPerkUseAnimatedEmojis =>
      'Выкарыстоўваць аніміраваныя эмодзі';

  @override
  String get premiumPerkVideoQuality => 'Якасць відэа';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Аніміраваныя аватары і банеры профілю';

  @override
  String get premiumPerkEarlyAccess => 'Ранні доступ да новых функцый';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30 кадр/с';

  @override
  String get premiumPerkVideoQualityStock => 'Да 4K/60 кадр/с';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly або $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'або';

  @override
  String get storePlutoniumManageHeading => 'Ваша падпіска';

  @override
  String get storePlutoniumCompareProfile =>
      'Асобны профіль для кожнай суполкі';

  @override
  String get storePlutoniumCompareBadge => 'Бэйдж падпісчыка ў вашым профілі';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фоны для відэавыклікаў, якія можна захаваць';

  @override
  String get storePlutoniumCompareCommunities =>
      'Суполкі, да якіх можна далучыцца';

  @override
  String get storePlutoniumCompareCharacters => 'Сімвалаў у адным паведамленні';

  @override
  String get storePlutoniumCompareUpload =>
      'Найбольшы файл, які можна загрузіць';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Выкарыстоўвайце аніміраваныя эмодзі ў паведамленнях';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Выкарыстоўвайце ўласныя эмодзі і стыкеры ў любой суполцы';

  @override
  String get storePlutoniumCompareAvatar =>
      'Аніміраваныя аватар і банер профілю';

  @override
  String get storePlutoniumCompareThemes => 'Уласныя тэмы для праграмы';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Даведайцеся больш пра Visionary.';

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
      'Уласныя эмодзі і стыкеры ў любым чаце';

  @override
  String get storePlutoniumHighlightProfile =>
      'Аніміраваны профіль і бэйдж, а таксама ўласны нумар тэга';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Асобны профіль для кожнай суполкі';

  @override
  String get storePlutoniumHighlightsMore => 'І яшчэ шмат чаго';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Аўтаматычна працягваецца праз Google Play, пакуль вы не скасуеце падпіску.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Аўтаматычна працягваецца праз App Store, пакуль вы не скасуеце падпіску.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартныя ўмовы выкарыстання Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Аднавіць пакупкі';

  @override
  String get storePlutoniumRestoreDone => 'Вашу падпіску Plutonium адноўлена.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Для гэтага Apple Account няма падпіскі Plutonium, якую можна аднавіць.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Не ўдалося аднавіць пакупкі. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'У вас ужо ёсць падпіска Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на гэтай прыладзе ўжо аплачвае Plutonium для іншага ўліковага запісу Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не дададзены';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store пацвердзіў вашу пакупку, але дадаць Plutonium да гэтага ўліковага запісу не ўдалося. Націсніце «Аднавіць пакупкі», каб паспрабаваць яшчэ раз, або звярніцеся ў службу падтрымкі, калі гэта не дапаможа.';

  @override
  String get storePlutoniumWaiting =>
      'Пакупка атрымана. Plutonium з’явіцца тут, як толькі актывуецца.';

  @override
  String get storePlutoniumApprovalPending =>
      'Ваша пакупка чакае ўхвалення. Plutonium дададуць да вашага ўліковага запісу, як толькі яе ўхваляць.';

  @override
  String get storePlutoniumLoadFailed =>
      'Не ўдалося загрузіць планы Plutonium. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get storePlutoniumRetry => 'Паспрабаваць яшчэ раз';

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
      'Visionary ужо дае бестэрміновы доступ, таму рэгулярная падпіска не патрэбна.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Панэль прыватнасці';

  @override
  String get userSettingsNavAuthorizedApps => 'Аўтарызаваныя праграмы';

  @override
  String get userSettingsNavBlockedUsers => 'Заблакіраваныя карыстальнікі';

  @override
  String get userSettingsNavLinkedDevices => 'Падключаныя прылады';

  @override
  String get userSettingsNavConnections => 'Падключэнні';

  @override
  String get userSettingsNavLookAndFeel => 'Выгляд';

  @override
  String get userSettingsNavAccessibility => 'Даступнасць';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аўдыя і відэа';

  @override
  String get userSettingsNavShortcuts => 'Спалучэнні клавіш';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аўдыя';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Наладзьце мікрафон, дынамікі і апрацоўку голасу.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Відэа';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Наладзьце якасць камеры і дэманстрацыі экрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Паводзіны падчас выкліку';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Кіруйце запытамі на пацвярджэнне падчас галасавых і відэавыклікаў.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Прылада ўводу';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Прылада вываду';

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
  String get audioAndVideoDefaultDeviceLabel => 'Прадвызначана';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Выводзіць гук праз гучны дынамік';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Калі выключана, гук прайграецца праз размоўны дынамік або падключаныя навушнікі.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Гучнасць уваходнага сігналу';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Гучнасць вываду';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Апрацоўка голасу';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Сфакусіраваны голас';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Рэкамендуецца. Ачышчае гук мікрафона, каб маўленне было выразным.';

  @override
  String get audioAndVideoDirectInputLabel => 'Прамы ўвод';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Адпраўляе ваш гук без змен. Найлепш падыходзіць, калі вы карыстаецеся знешнімі праграмамі для гуку.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Уласны';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Наладжвайце кожны параметр самі: шумапрыглушэнне, прыглушэнне рэха і ўзмацненне.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Шумапрыглушэнне';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Няма';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Прыглушэнне рэха';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Аўтаматычнае рэгуляванне ўзмацнення';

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
  String get audioAndVideoMicTestSectionTitle => 'Праверка мікрафона';

  @override
  String get audioAndVideoMicTestStartLabel => 'Пачаць праверку мікрафона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Спыніць праверку мікрафона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Люстраны выгляд камеры';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Якасць камеры';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Якасць дэманстрацыі экрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Частата кадраў';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадр/с';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадр/с';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадр/с';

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
      'Не пытаць, калі я хаваю сваю камеру';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не пытаць, калі я хаваю дэманстрацыю свайго экрана';

  @override
  String get userSettingsNavNotifications => 'Апавяшчэнні';

  @override
  String get notificationsGeneralSectionTitle => 'Агульны';

  @override
  String get notificationsEnableNotificationsLabel => 'Уключыць апавяшчэнні';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Атрымлівайце апавяшчэнні пра новыя паведамленні. Магчыма, трэба будзе дазволіць апавяшчэнні для $productName у наладах прылады. Каб наладжваць апавяшчэнні для асобных каналаў або суполак, адкрыйце налады апавяшчэнняў у меню суполкі.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Уключыць апавяшчэнні на камп’ютары';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Выкарыстоўвае цэнтр апавяшчэнняў АС. Каб наладжваць апавяшчэнні для асобных каналаў або суполак, націсніце правай кнопкай мышы на значок суполкі і адкрыйце налады апавяшчэнняў.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Час бяздзейнасці для push-апавяшчэнняў';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName не адпраўляе push-апавяшчэнні на мабільныя прылады, пакуль вы за камп’ютарам. Выберыце, колькі часу вы мусіце быць неактыўныя на камп’ютары, перш чым пачнуць прыходзіць push-апавяшчэнні.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute хвіліна';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Налада згадванняў';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Налада згадванняў у адказах';

  @override
  String get notificationsMentionNoPreferenceName => 'Без перавагі';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Са згадваннем праз @';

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
  String get notificationsMentionPreferNoMentionName => 'Без згадвання праз @';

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
  String get notificationsTtsSectionTitle => 'Апавяшчэнні з агучваннем тэксту';

  @override
  String get notificationsTtsEnableCommandLabel => 'Уключыць агучванне /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Дазволіць камандзе /tts зачытваць ваша паведамленне ўголас. Калі гэта выключыць, такія каманды застануцца звычайным тэкстам.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Хуткасць прайгравання можна змяніць у раздзеле ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Даступнасць';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Аўтаматычнае агучванне паведамленняў';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Агучвае ўваходнае змесціва незалежна ад таго, ці прыйшло яно праз /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Кожны канал';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Агучваць кожнае ўваходнае паведамленне незалежна ад таго, які канал адкрыты.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Толькі актыўны канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Агучваецца толькі канал, які вы праглядаеце. Агучванне пераходзіць разам з вамі паміж каналамі.';

  @override
  String get notificationsTtsModeNeverName => 'Ніколі аўтаматычна';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Нічога не агучваць, пакуль хтосьці не запусціць /tts уручную.';

  @override
  String get notificationsTtsModeAriaLabel => 'Агучваць усе паведамленні';

  @override
  String get notificationsSoundsSectionTitle => 'Гукі';

  @override
  String get notificationsMasterVolumeLabel => 'Агульная гучнасць';

  @override
  String get notificationsMasterVolumeDescription =>
      'Задае ўзровень для кожнага гукавога эфекту. Перавызначэнні для асобных гукаў гэта ігнаруюць.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Скінуць гучнасць да прадвызначанай';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Адключыць усе гукі апавяшчэнняў';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Вашы цяперашнія налады гукаў апавяшчэнняў будуць захаваны.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Паказаць больш гукавых эфектаў';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Паказаць менш гукавых эфектаў';

  @override
  String get notificationsPreviewSound => 'Праслухаць гук';

  @override
  String get notificationsPerSoundVolumeTitle => 'Гучнасць для кожнага гуку';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Задайце ўласную гучнасць для асобных гукаў. Гукі без перавызначэння выкарыстоўваюць агульную гучнасць.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Актыўныя перавызначэнні гучнасці ўласных гукаў: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Як агульная • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Скінуць $label да агульнай гучнасці';
  }

  @override
  String get notificationsResetAllOverrides => 'Скінуць усе перавызначэнні';

  @override
  String notificationsMuteSound(String label) {
    return 'Выключыць гук: $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Уключыць гук: $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Апавяшчэнні пра паведамленні суполкі';

  @override
  String get notificationsSoundDirectMessage =>
      'Апавяшчэнні пра асабістыя паведамленні';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Апавяшчэнні пра паведамленні цяперашняга канала';

  @override
  String get notificationsSoundMute => 'Выключэнне мікрафона';

  @override
  String get notificationsSoundUnmute => 'Уключэнне мікрафона';

  @override
  String get notificationsSoundDeaf => 'Выключэнне гуку ў галасавым чаце';

  @override
  String get notificationsSoundUndeaf => 'Уключэнне гуку ў галасавым чаце';

  @override
  String get notificationsSoundUserJoin => 'Карыстальнік далучаецца да канала';

  @override
  String get notificationsSoundUserLeave => 'Карыстальнік пакідае канал';

  @override
  String get notificationsSoundUserMove =>
      'Карыстальніка перамясцілі ў іншы канал';

  @override
  String get notificationsSoundViewerJoin => 'Глядач далучаецца да трансляцыі';

  @override
  String get notificationsSoundViewerLeave => 'Глядач пакідае трансляцыю';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Галасавое падключэнне перарвана';

  @override
  String get notificationsSoundIncomingRing => 'Уваходны выклік';

  @override
  String get notificationsSoundCameraOn => 'Камера ўключана';

  @override
  String get notificationsSoundCameraOff => 'Камера выключана';

  @override
  String get notificationsSoundScreenShareStart =>
      'Пачатак дэманстрацыі экрана';

  @override
  String get notificationsSoundScreenShareStop =>
      'Спыненне дэманстрацыі экрана';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не ўдалося абнавіць час бяздзейнасці для push-апавяшчэнняў. Паспрабуйце яшчэ раз.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не ўдалося абнавіць наладу згадванняў. Паспрабуйце яшчэ раз.';

  @override
  String get notificationsPermissionDeniedTitle => 'Апавяшчэнні заблакіраваны';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не ўдалося ўключыць апавяшчэнні. Каб працягнуць, дайце дазвол на апавяшчэнні.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Пастаўшчык push-апавяшчэнняў';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дыстрыб’ютар';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не выбраны';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Выберыце дыстрыб’ютара';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Змяніць дыстрыб’ютара push-апавяшчэнняў';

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
  String get notificationsPushDeliveryRelayLabel => 'Рэтранслятар Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Выкарыстоўваецца';

  @override
  String get notificationsPushDeliveryRelayOff => 'Выключана';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не выкарыстоўваецца';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Рэтранслятар push-апавяшчэнняў';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider дастаўляе push-апавяшчэнні толькі праз уласны сэрвіс, таму апавяшчэнні для гэтай прылады праходзяць праз рэтранслятар Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Выкарыстоўваць push-рэтранслятар Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Калі выключыць, рэгістрацыя push для гэтай прылады будзе выдалена і прылада перастане атрымліваць push-апавяшчэнні.';

  @override
  String get pushRelayConsentTitle => 'Рэтранслятар push-апавяшчэнняў';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider дастаўляе push-апавяшчэнні толькі праз уласны сэрвіс, таму апавяшчэнні для гэтай прылады праходзяць праз рэтранслятар Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Прыміце ';

  @override
  String get pushRelayConsentNoticeLink =>
      'паведамленне пра прыватнасць push-рэтранслятара';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' , каб уключыць push-апавяшчэнні на гэтай прыладзе. Прыняць яго трэба толькі адзін раз на кожнай прыладзе.';

  @override
  String get pushRelayConsentAgree => 'Прыняць і працягнуць';

  @override
  String get pushRelayConsentDecline => 'Не зараз';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Для гэтага ўліковага запісу на гэтай прыладзе push-апавяшчэнні застаюцца выключанымі. Уключыць іх пазней можна наладай «$settingLabel» у наладах апавяшчэнняў.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Адкрыць налады';

  @override
  String get userSettingsNavLanguageAndTime => 'Мова і час';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Мова інтэрфейсу';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Выберыце мову ўсёй праграмы';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Фармат часу';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Выберыце, як паказваецца час ва ўсёй праграме';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Выбар фармату часу';

  @override
  String get languageAndTimeTimeFormatAuto => 'Аўта';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-гадзінны';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-гадзінны';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Мова праграмы: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Рэгіянальныя налады сістэмы: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Выкарыстоўваць фармат часу з рэгіянальных налад сістэмы';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Не ўдалося абнавіць фармат часу';

  @override
  String get userSettingsNavDefaultApps => 'Прадвызначаныя праграмы';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Вэб-браўзер';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Выберыце браўзер, у якім адкрываюцца спасылкі.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Калі для сайта ўсталявана праграма, спасылкі спачатку адкрываюцца ў ёй.';

  @override
  String get defaultAppsWebBrowserInApp => 'Браўзер у праграме';

  @override
  String get defaultAppsWebBrowserExternal => 'Знешні браўзер';

  @override
  String get userSettingsNavAppIcon => 'Значок праграмы';

  @override
  String get appIconSectionTitle => 'Значок праграмы';

  @override
  String get appIconSectionDescription =>
      'Выберыце значок для галоўнага экрана.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Выберыце значок для галоўнага экрана. Пры змене значка праграма перазапусціцца.';

  @override
  String get appIconAndroidChangeTitle => 'Змяніць значок праграмы?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer перазапусціцца, каб прымяніць новы значок на галоўным экране.';

  @override
  String get appIconAndroidChangeConfirm => 'Змяніць значок';

  @override
  String get appIconOptionDefault => 'Прадвызначана';

  @override
  String get appIconOptionStarfield => 'Зорнае поле';

  @override
  String get appIconOptionSweden => 'Швецыя';

  @override
  String get appIconOptionGreyscale => 'Адценні шэрага';

  @override
  String get appIconOptionRainbow => 'Вясёлка';

  @override
  String get appIconOptionWaves => 'Хвалі';

  @override
  String get appIconOptionChromaticAberration => 'Храматычная аберацыя';

  @override
  String get appIconOptionDefaultBrutalist => 'Бруталізм';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Бруталізм у адценнях шэрага';

  @override
  String get appIconUnsupported =>
      'На гэтай прыладзе нельга змяніць значок праграмы.';

  @override
  String get userSettingsNavAdvanced => 'Дадаткова';

  @override
  String get advancedPerformanceReportingTitle =>
      'Справаздачы пра прадукцыйнасць';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Дапамажыце Fluxer выпраўляць памылкі ў гэтай праграме: дзяліцеся данымі пра збоі і прадукцыйнасць. Прадвызначана гэта выключана.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Адпраўляць справаздачы пра збоі і прадукцыйнасць';

  @override
  String get advancedCrashReportingDescription =>
      'Справаздачы трапляюць у сістэму адсочвання памылак Fluxer, нават калі вы ўвайшлі на іншым экзэмпляры. Яны звязаны з выпадковым ID гэтага ўсталявання і не ўтрымліваюць ID вашага ўліковага запісу, назваў экзэмпляраў або змесціва паведамленняў.';

  @override
  String get observabilityReportingConsentTitle => 'Дапамажыце выправіць збоі';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer нечакана закрыўся. Справаздача пра збой дапаможа нам хутчэй знайсці і выправіць праблему.';

  @override
  String get observabilityReportingConsentBody =>
      'Справаздачы ўтрымліваюць журналы збояў, памылкі, даныя пра прадукцыйнасць, час выканання сеткавых запытаў, а таксама экраны і націсканні, якія папярэднічалі праблеме, і звязаны з выпадковым ID гэтага ўсталявання. Яны ніколі не ўтрымліваюць змесціва паведамленняў і трапляюць толькі ва ўласную сістэму адсочвання памылак Fluxer. Выключыць гэта можна ў любы час.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Каб уключыць пазней, адкрыйце Налады → Дадаткова → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Адправіць справаздачы пра збоі';

  @override
  String get observabilityReportingConsentDecline => 'Больш не пытаць';

  @override
  String get observabilityReportingConsentNotNow => 'Не зараз';

  @override
  String get advancedSettingsConfigure => 'Наладзіць';

  @override
  String get advancedSettingsCategoryPrivacy => 'Прыватнасць';

  @override
  String get advancedSettingsCategoryAppearance => 'Выгляд';

  @override
  String get advancedSettingsCategoryAccessibility => 'Даступнасць';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медыя';

  @override
  String get advancedSettingsCategoryVoice => 'Галасавы';

  @override
  String get advancedSettingsCategoryDeveloper => 'Распрацоўшчык';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Уключыць вылучэнне тэксту';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Дазволіць вылучэнне тэксту ў праграме';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Уключыць мініяцюры перамоткі відэа';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Мініяцюра або жывы кадр пры перамотцы відэа';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Тактыльны водгук';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Вібрацыя пры націсканнях і дзеяннях. Не сінхранізуецца паміж прыладамі.';

  @override
  String get advancedSettingShowNekoLabel => 'Паказваць Нэка';

  @override
  String get advancedSettingShowNekoDescription =>
      'Кот Нэка, які гоніцца за курсорам';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Паказваць Нэка ў полі ўводу чата';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анімацыя маштабу на застаўцы';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Памяншаць лагатып пры выхадзе з застаўкі';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цытаты на застаўцы';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Паказваць выпадковую цытату на застаўцы. Не сінхранізуецца паміж прыладамі.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Падказкі для клавіятуры';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Спалучэнні клавіш у падказках';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Паводзіны пры далучэнні да галасавога канала';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Пацвярджэнне або падвойнае націсканне для далучэння да галасавых каналаў суполак';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Патрабаваць падвойнага націскання для далучэння да галасавых каналаў';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Пытаць пацвярджэнне перад далучэннем да галасавых каналаў';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Аўтаматычна адпраўляць GIF пасля выбару';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Аўтаматычна адпраўляць GIF з панэлі выбару без пацвярджэння';

  @override
  String get advancedSettingMediaButtonsLabel => 'Кнопкі медыя';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Дапасуйце, якія кнопкі і індыкатары паказваюцца на далучаных медыяфайлах і ўбудаваннях';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Загружаць далучэнні перад адпраўкай';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Пачынаць загрузку далучэнняў, як толькі яны дададзены ў поле ўводу паведамлення';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Прыбіраць з URL параметры адсочвання';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Аўтаматычна выдаляць параметры адсочвання з URL у паведамленнях, якія вы адпраўляеце';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Давяраць усім знешнім спасылкам';

  @override
  String get advancedSettingSearchEnginesLabel => 'Пошукавыя сістэмы';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Наладзьце пошукавыя сістэмы для пошуку вылучанага тэксту';

  @override
  String get advancedSettingTranslatorsLabel => 'Перакладчыкі';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Наладзьце пастаўшчыкоў перакладу для вылучанага тэксту';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Зваротны пошук выяў';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Пастаўшчыкі зваротнага пошуку выяў';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Панэль дзеянняў з паведамленнем';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Дапасуйце панэль дзеянняў, якая з’яўляецца, калі наводзіце на паведамленні';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Аўтадапаўненне выразаў';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Выберыце, што паказваецца, калі вы ўводзіце двукроп’е ў поле паведамлення';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Кнопкі поля ўводу паведамлення';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Выберыце, якія кнопкі паказваюцца ў полі ўводу паведамлення';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Пракручваць уніз пры адпраўцы паведамлення';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Выберыце, як пракручваецца чат пасля адпраўкі паведамлення';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Прапускаць пацвярджэнне «Пазначыць усё як прачытанае»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Пазначаць усе непрачытаныя каналы ва ўваходных як прачытаныя адразу, без пацвярджэння';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Прадвызначана хаваць заглушаныя каналы';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Не паказваць заглушаныя каналы на бакавых панэлях суполак';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Паказваць індыкатар GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Паказваць індыкатар заканчэння тэрміну дзеяння далучэння';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Паказваць кнопку выдалення';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Паказваць кнопку спампоўкі';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Паказваць кнопку хавання ўбудаванняў';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Паказваць панэль дзеянняў з паведамленнем';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Паказваць толькі кнопку «Яшчэ»';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Паказваць хуткія рэакцыі';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Разгортванне па Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Паказваць стандартныя эмодзі ў аўтадапаўненні выразаў';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Паказваць уласныя эмодзі ў аўтадапаўненні выразаў';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Паказваць стыкеры ў аўтадапаўненні выразаў';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Паказваць кнопку GIF';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Паказваць кнопку стыкераў';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Паказваць кнопку эмодзі';

  @override
  String get advancedSettingShowSendButtonLabel => 'Паказваць кнопку адпраўкі';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Паказваць абвесткі пра новыя прылады';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Пытаць пра новыя аўдыяпрылады';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Элементы кіравання гучнасцю падключэння';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Паказваць у галасавых меню паўзункі гучнасці ўдзельнікаў для кожнай прылады';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Паводзіны папярэдняга прагляду дэманстрацыі экрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Паводзіны папярэдняга прагляду, выплыўных вокнаў і мініяцюр трансляцыі';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодэк дэманстрацыі экрана';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Відэакодэк для дэманстрацыі экрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Аўтаматычна (рэкамендуецца)';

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
      'Прыпыняць папярэдні прагляд маёй дэманстрацыі экрана ў фоне';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Схаваць мініяцюру папярэдняга прагляду маёй трансляцыі';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Уключыць рэжым распрацоўшчыка';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Уключыць рэжым распрацоўшчыка';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Прадвызначаная пошукавая сістэма';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Выберыце, якая пошукавая сістэма выкарыстоўваецца прадвызначана пры пошуку вылучанага тэксту.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Убудаваныя пошукавыя сістэмы';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Уключайце або адключайце ўбудаваныя пошукавыя сістэмы. Уключаныя сістэмы з’яўляюцца ў кантэкстным меню паведамлення, калі вылучаны тэкст.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Уласныя пошукавыя сістэмы';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Дадавайце ўласныя пошукавыя сістэмы з уласным шаблонам URL. Выкарыстоўвайце \'$query\' як заменнік для тэксту пошуку.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Дадаць пошукавую сістэму';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Уключыце ніжэй хаця б адну пошукавую сістэму.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Выдаліць пошукавую сістэму';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'Прадвызначаны перакладчык';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Выберыце, які перакладчык выкарыстоўваецца прадвызначана пры перакладзе вылучанага тэксту.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel =>
      'Убудаваныя перакладчыкі';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Уключайце або адключайце ўбудаваныя перакладчыкі. Уключаныя перакладчыкі з’яўляюцца ў кантэкстным меню паведамлення, калі вылучаны тэкст.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Уласныя перакладчыкі';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Дадавайце ўласныя перакладчыкі з уласным шаблонам URL. Выкарыстоўвайце \'$query\' як заменнік для тэксту, які трэба перакласці.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Дадаць перакладчык';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Уключыце ніжэй хаця б адзін перакладчык.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Выдаліць перакладчык';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Прадвызначаны зваротны пошук выяў';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Выберыце, які сэрвіс зваротнага пошуку выяў выкарыстоўваецца прадвызначана пры пошуку выявы.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Убудаваны зваротны пошук выяў';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Уключайце або выключайце ўбудаваных пастаўшчыкоў зваротнага пошуку выяў. Уключаныя пастаўшчыкі з’яўляюцца ў параметрах выяў.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Уласны зваротны пошук выяў';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Дадавайце ўласных пастаўшчыкоў зваротнага пошуку выяў з уласным шаблонам URL. Выкарыстоўвайце \'$url\' як заменнік для URL выявы.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Дадаць зваротны пошук выяў';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Шукаць праз $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Перакласці праз $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Уключыце ніжэй хаця б адзін сэрвіс зваротнага пошуку выяў.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Выдаліць зваротны пошук выяў';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Дадаць пошукавую сістэму';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Рэдагаваць пошукавую сістэму';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Дадаць пастаўшчыка перакладу';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Рэдагаваць пастаўшчыка перакладу';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Дадаць сістэму зваротнага пошуку выяў';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Рэдагаваць сістэму зваротнага пошуку выяў';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Імя';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Шаблон URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Мая пошукавая сістэма';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Мой перакладчык';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Мой зваротны пошук выяў';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Выкарыстоўвайце \'$query\' там, дзе трэба ўставіць тэкст пошуку.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Выкарыстоўвайце \'$query\' там, дзе трэба ўставіць тэкст для перакладу.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Выкарыстоўвайце \'$url\' там, дзе трэба ўставіць URL выявы.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Увядзіце назву.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'Патрэбны шаблон URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Шаблон URL мусіць змяшчаць заменнік \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Шаблон URL мусіць змяшчаць заменнік \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Шаблон URL мусіць быць правільным URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Дадаць';

  @override
  String get advancedSettingEditSearchProviderAction => 'Рэдагаваць';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Прыбраць';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Вы сапраўды хочаце выдаліць $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Праграмы';

  @override
  String get userSettingsNavAppLogs => 'Журналы праграмы';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Палітыка прыватнасці праграмы Fluxer';

  @override
  String get userSettingsTitle => 'Налады';

  @override
  String get userSettingsCopyAppInfo => 'Скапіяваць звесткі пра праграму';

  @override
  String get userSettingsNavDeveloperTools => 'Інструменты распрацоўшчыка';

  @override
  String get userSettingsNavLimitsConfig => 'Канфігурацыя лімітаў';

  @override
  String get userSettingsNavFeatureFlags => 'Сцягі функцый';

  @override
  String get userSettingsNavHelp => 'Даведка і падтрымка';

  @override
  String get userSettingsNavWhatsNew => 'Што новага';

  @override
  String get userSettingsJoinFluxerLabs => 'Далучыцца да Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Пакінуць водгук';

  @override
  String get userSettingsNavAppLicenses => 'Ліцэнзіі праграмы';

  @override
  String get userSettingsAppLicensesDescription =>
      'Праграмнае забеспячэнне з адкрытым кодам, якое выкарыстоўвае гэта праграма. Праграма створана на Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не ўдалося загрузіць ліцэнзіі праграмы.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ліцэнзіі',
      many: '$count ліцэнзій',
      few: '$count ліцэнзіі',
      one: '$count ліцэнзія',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Выйсці';

  @override
  String get userSettingsLogOutConfirmTitle => 'Выйсці?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Увайсці зноў можна ў любы час.';

  @override
  String get quickSwitcherTabSearch => 'Пошук';

  @override
  String get quickSwitcherTabFriends => 'Сябры';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Шукаць каналы, людзей або суполкі';

  @override
  String get quickSwitcherSearchFriends => 'Пошук сяброў';

  @override
  String get quickSwitcherNoMatchesFound => 'Нічога не знойдзена';

  @override
  String get quickSwitcherEmptyHint =>
      'Паспрабуйце іншую назву або выкарыстайце прэфіксы @ / # / ! / *, каб адфільтраваць вынікі.';

  @override
  String get quickSwitcherTitle => 'Хуткі пераключальнік';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Пачынайце пошук з $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix, каб звузіць вынікі.';
  }

  @override
  String get discoverySidebarApps => 'Праграмы';

  @override
  String get discoverySidebarThemes => 'Тэмы';

  @override
  String get discoverySidebarComingSoon => 'Хутка будзе';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, хутка';
  }

  @override
  String get quickSwitcherSectionPeople => 'Людзі';

  @override
  String get quickSwitcherSectionTextChannels => 'Тэкставыя каналы';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Галасавыя каналы';

  @override
  String get quickSwitcherSectionCommunities => 'Суполкі';

  @override
  String get quickSwitcherHomeLabel => 'Галоўная';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Асабістыя паведамленні';

  @override
  String get quickSwitcherUserSettingsLabel => 'Налады карыстальніка';

  @override
  String get quickSwitcherNotificationsLabel => 'Апавяшчэнні';

  @override
  String get quickSwitcherBookmarksLabel => 'Закладкі';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Прыбраць з закладак';

  @override
  String get savedMessagesAddedToast => 'Дададзена ў закладкі';

  @override
  String get savedMessagesRemovedToast => 'Прыбрана з закладак';

  @override
  String get quickSwitcherMentionsLabel => 'Згадванні';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Пакуль няма сяброў';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Дадайце сябра, каб пачаць.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Няма сяброў, якія адпавядаюць гэтаму пошуку';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Паспрабуйце іншае імя.';

  @override
  String get uiClose => 'Закрыць';

  @override
  String get chatJumpToBottom => 'Перайсці ўніз';

  @override
  String get chatUnreadDividerNew => 'Новае';

  @override
  String get uiConfirm => 'Пацвердзіць';

  @override
  String get uiUnderstood => 'Зразумела';

  @override
  String get uiLoading => 'Загрузка';

  @override
  String get uiSearch => 'Пошук';

  @override
  String get uiStartCall => 'Пачаць выклік';

  @override
  String get uiStartVideoCall => 'Пачаць відэавыклік';

  @override
  String get uiPlay => 'Прайграць';

  @override
  String get uiPause => 'Паўза';

  @override
  String get uiDownload => 'Спампаваць';

  @override
  String get uiMoreActions => 'Іншыя дзеянні';

  @override
  String get uiUnsavedChanges => 'Незахаваныя змены';

  @override
  String get uiReset => 'Скінуць';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Адкрыць выбар колеру';

  @override
  String get uiSelectPlaceholder => 'Выбраць';

  @override
  String get uiSearchPlaceholder => 'Пошук';

  @override
  String get uiNoOptionsFound => 'Варыянтаў не знойдзена';

  @override
  String get uiDismissNotification => 'Закрыць апавяшчэнне';

  @override
  String get uiColorPickerTitle => 'Выбар колеру';

  @override
  String get mentionConfirmTitle => 'Згадаць усіх?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Апавяшчэнне атрымаюць удзельнікі: $count. Працягнуць?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Апавяшчэнне атрымаюць удзельнікі ў сетцы: $count. Працягнуць?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Апавяшчэнне атрымаюць удзельнікі з роляй $roleName: $count. Працягнуць?';
  }

  @override
  String get mentionConfirmButton => 'Згадаць';

  @override
  String get composerEmojiUnavailable =>
      'Тут нельга выкарыстоўваць гэта эмодзі.';

  @override
  String get instanceUrlLabel => 'URL экзэмпляра';

  @override
  String get instanceUrlPlaceholder => 'fluxer.com';

  @override
  String get instanceUrlHelper =>
      'Для афіцыйнага экзэмпляра ўвядзіце fluxer.com, а для ўласнага — дакладны URL экзэмпляра.';

  @override
  String get resetToDefaultInstance => 'Вярнуць Fluxer';

  @override
  String get instanceConnect => 'Падключыць';

  @override
  String get instanceConnecting => 'Падключэнне…';

  @override
  String get instanceConnectFailed => 'Не ўдалося падключыцца да экзэмпляра';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не ўдалося падключыцца да $domain. Паспрабуйце яшчэ раз.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не ўдалося прачытаць канфігурацыю гэтага экзэмпляра. Праверце адрас і паспрабуйце яшчэ раз.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Гэты экзэмпляр састарэў для гэтай праграмы. Папрасіце адміністратара $domain абнавіць Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return 'На $domain працуе навейшая версія Fluxer, чым гэта праграма. Абнавіце праграму і паспрабуйце яшчэ раз.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain не выкарыстоўвае абароненае злучэнне (https). Па http Fluxer падключаецца толькі да экзэмпляраў у вашай лакальнай сетцы.';
  }

  @override
  String get instanceCompatibilityTitle => 'Гэты экзэмпляр нельга выкарыстаць';

  @override
  String get instanceCompatibilityRetry => 'Паспрабаваць яшчэ раз';

  @override
  String get instanceCompatibilityUpdateApp => 'Абнавіць праграму';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Сачыце за навінамі на старонцы стану.';

  @override
  String get instanceCompatibilityStatusPageLink => 'старонка стану';

  @override
  String get recentInstances => 'Нядаўнія экзэмпляры';

  @override
  String removeRecentInstance(String domain) {
    return 'Выдаліць $domain з нядаўніх экзэмпляраў';
  }

  @override
  String get instanceSheetTitle => 'Падключыцца да экзэмпляра';

  @override
  String get changeInstance => 'Змяніць';

  @override
  String get instanceConnectionRequired =>
      'Каб увайсці, падключыцеся да экзэмпляра';

  @override
  String get guildNavbarDirectMessages => 'Асабістыя паведамленні';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Шукаць суполкі';

  @override
  String get discoveryExplore => 'Агляд';

  @override
  String get discoveryExplorePublicCommunities => 'Агляд публічных суполак';

  @override
  String get discoveryListingSubheading =>
      'Хочаце, каб ваша суполка была тут? Падайце заяўку, калі суполка адпавядае патрабаванням у раздзеле «Налады суполкі > Агляд».';

  @override
  String get discoverySearchCommunities => 'Пошук суполак';

  @override
  String get discoveryFilterByLanguage => 'Фільтраваць па мове';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Усе мовы';

  @override
  String get discoveryAllCategories => 'Усе';

  @override
  String get discoveryCategoryGaming => 'Гульні';

  @override
  String get discoveryCategoryMusic => 'Музыка';

  @override
  String get discoveryCategoryEntertainment => 'Забавы';

  @override
  String get discoveryCategoryEducation => 'Адукацыя';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Навука і тэхналогіі';

  @override
  String get discoveryCategoryContentCreator => 'Стваральнік кантэнту';

  @override
  String get discoveryCategoryAnimeAndManga => 'Анімэ і манга';

  @override
  String get discoveryCategoryMoviesAndTv => 'Фільмы і ТБ';

  @override
  String get discoveryCategoryOther => 'Іншае';

  @override
  String get discoveryNoCommunitiesMatch => 'Няма адпаведных суполак.';

  @override
  String get discoveryJoinCommunity => 'Далучыцца да суполкі';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Вы далучыліся';

  @override
  String discoveryOnlineCount(String count) {
    return '$count у сетцы';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString удзельніка',
      many: '$countString удзельнікаў',
      few: '$countString удзельнікі',
      one: '# удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Няма апісання.';

  @override
  String get discoveryCommunities => 'Суполкі';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Не ўдалося далучыцца да гэтай суполкі';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Штосьці пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get discoveryJoinErrorFullTitle => 'Гэта суполка запоўнена';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Суполка дасягнула ліміту ўдзельнікаў, таму цяпер далучыцца нельга.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Вы дасягнулі ліміту суполак';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Вы ўжо ў максімальнай колькасці суполак. Пакіньце адну і паспрабуйце яшчэ раз.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Вы не можаце далучыцца да гэтай суполкі';

  @override
  String get discoveryJoinErrorBannedMessage => 'У гэтай суполцы ў вас бан.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Гэта суполка больш недаступная';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Магчыма, суполка пакінула раздзел «Агляд» або адключыла новыя далучэнні. Абнавіце старонку, і яна больш не будзе паказвацца.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Вы занадта спяшаецеся';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Пачакайце крыху і паспрабуйце яшчэ раз.';

  @override
  String get guildNavbarAddCommunity => 'Дадаць суполку';

  @override
  String get guildNavbarHelp => 'Даведка';

  @override
  String get scrollIndicatorNew => 'Новае';

  @override
  String get scrollIndicatorNewMessages => 'Новыя паведамленні';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Згарнуць $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'выбрана';

  @override
  String get guildNavbarGuildUnread => 'непрачытанае';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count упаміна',
      many: '$count упамінаў',
      few: '$count упаміны',
      one: '$count упамін',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'заглушана';

  @override
  String get authShowPassword => 'Паказаць пароль';

  @override
  String get authHidePassword => 'Схаваць пароль';

  @override
  String get authCheckStillWorking => 'Яшчэ працуем…';

  @override
  String get authVerificationFailed =>
      'Не ўдалося завяршыць праверку. Паспрабуйце яшчэ раз.';

  @override
  String get chatLoadingMessages => 'Загрузка паведамленняў';

  @override
  String get friendsMessageFriend => 'Паведамленне';

  @override
  String get friendsFriendActions => 'Дзеянні з сябрам';

  @override
  String get friendsAcceptRequest => 'Прыняць запыт у сябры';

  @override
  String get friendsDeclineRequest => 'Адхіліць запыт у сябры';

  @override
  String get friendsCancelRequest => 'Скасаваць запыт у сябры';

  @override
  String get friendsOpenInbox => 'Уваходныя';

  @override
  String get friendsPageTitle => 'Мае сябры';

  @override
  String get friendsActiveNowTitle => 'Зараз у галасавых каналах';

  @override
  String get friendsActiveNowEmptyTitle => 'Нікога няма ў галасавых каналах';

  @override
  String get friendsActiveNowEmptyBody =>
      'Тут будуць паказвацца сябры, якія далучацца да галасавога канала.';

  @override
  String get friendsTabOnline => 'У сетцы';

  @override
  String get friendsTabAll => 'Усе';

  @override
  String get friendsTabPending => 'Чакае';

  @override
  String get friendsTabBlocked => 'Заблакіравана';

  @override
  String get friendsSearchOnline => 'Шукаць сяброў у сетцы';

  @override
  String get friendsSearchAll => 'Пошук сяброў';

  @override
  String get friendsSearchPending => 'Пошук запытаў, якія чакаюць адказу';

  @override
  String get friendsSearchBlocked => 'Пошук заблакіраваных карыстальнікаў';

  @override
  String get friendsEmptySearchTitle =>
      'Няма сяброў, якія адпавядаюць гэтаму пошуку';

  @override
  String get friendsEmptySearchBody =>
      'Паспрабуйце іншае імя або праверце правапіс.';

  @override
  String get friendsEmptyOnlineTitle => 'Няма сяброў у сетцы';

  @override
  String get friendsEmptyOnlineBody =>
      'Як толькі яны з’явяцца ў сетцы, вы ўбачыце іх тут.';

  @override
  String get friendsEmptyAllTitle => 'Пакуль няма сяброў';

  @override
  String get friendsEmptyAllBody =>
      'Дадайце сябра па імені карыстальніка і тэгу.';

  @override
  String get friendsEmptyPendingTitle => 'Няма запытаў, якія чакаюць адказу';

  @override
  String get friendsEmptyPendingBody =>
      'Тут паказваюцца запыты ў сябры, якія чакаюць адказу.';

  @override
  String get friendsEmptyBlockedBody => 'Вы нікога не заблакіравалі.';

  @override
  String get friendsOutgoingStatus => 'Выходны запыт у сябры';

  @override
  String get friendsBlockedStatus => 'Заблакіравана';

  @override
  String get profileRemoveFriend => 'Выдаліць з сяброў';

  @override
  String get profileUnblockUser => 'Разблакіраваць карыстальніка';

  @override
  String get profileAcceptFriendRequest => 'Прыняць запыт у сябры';

  @override
  String get profileCancelFriendRequest => 'Скасаваць запыт у сябры';

  @override
  String get profileSendFriendRequest => 'Дадаць у сябры';

  @override
  String get accountOverflowMenu => 'Параметры ўліковага запісу';

  @override
  String get navHome => 'Галоўная';

  @override
  String get navNotifications => 'Апавяшчэнні';

  @override
  String get navYou => 'Вы';

  @override
  String get guildFolderSettingsTitle => 'Налады папкі';

  @override
  String get guildFolderNameLabel => 'Назва папкі';

  @override
  String get guildFolderColorLabel => 'Колер папкі';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Паказваць значок, калі згорнута';

  @override
  String get guildFolderIconLabel => 'Значок папкі';

  @override
  String get guildFolderDelete => 'Выдаліць папку';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Зорка';

  @override
  String get guildFolderIconHeart => 'Сэрца';

  @override
  String get guildFolderIconBookmark => 'Закладка';

  @override
  String get guildFolderIconGameController => 'Гульнявы кантролер';

  @override
  String get guildFolderIconShield => 'Шчыт';

  @override
  String get guildFolderIconMusicNote => 'Нота';

  @override
  String get guildFolderMarkAsRead => 'Пазначыць папку як прачытаную';

  @override
  String get guildBulkMuteCommunities => 'Заглушыць суполкі';

  @override
  String get guildBulkUnmuteCommunities => 'Уключыць апавяшчэнні суполак';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Налады апавяшчэнняў суполкі';

  @override
  String get guildBulkCommunityPrivacySettings => 'Налады прыватнасці суполкі';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Дазволіць @everyone і @here';

  @override
  String get guildBulkAllowRoleMentions => 'Дазволіць згадванні роляў';

  @override
  String get guildBulkEnableMobilePush => 'Уключыць мабільныя push-апавяшчэнні';

  @override
  String get guildBulkDisableMobilePush =>
      'Адключыць мабільныя push-апавяшчэнні';

  @override
  String get guildBulkAllowDirectMessages => 'Дазволіць асабістыя паведамленні';

  @override
  String get guildBulkBlockDirectMessages =>
      'Блакіраваць асабістыя паведамленні';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Дазволіць асабістыя паведамленні ад ботаў';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блакіраваць асабістыя паведамленні ад ботаў';

  @override
  String get guildNavbarGroupDm => 'Групавы чат';

  @override
  String get guildNavbarCreateChannel => 'Стварыць канал';

  @override
  String get guildNavbarChannelType => 'Тып канала';

  @override
  String get guildNavbarTextChannel => 'Тэкст';

  @override
  String get guildNavbarTextChannelDescription =>
      'Адпраўляйце паведамленні, выявы, GIF і эмодзі';

  @override
  String get guildNavbarVoiceChannel => 'Галасавы';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Размаўляйце голасам, з відэа і дэманстрацыяй экрана';

  @override
  String get guildNavbarLinkChannel => 'Спасылка';

  @override
  String get guildNavbarLinkChannelDescription => 'Спасылка на знешні сайт';

  @override
  String get guildNavbarNameLabel => 'Імя';

  @override
  String get guildNavbarNewChannelHint => 'новы-канал';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Выбар тыпу канала';

  @override
  String get guildNavbarPrivateChannel => 'Прыватны канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Праглядаць гэты канал змогуць толькі выбраныя ўдзельнікі і ролі.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Дадаць удзельнікаў або ролі';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Шукаць удзельнікаў або ролі';

  @override
  String get guildNavbarCreateCategory => 'Стварыць катэгорыю';

  @override
  String get guildNavbarNewCategoryHint => 'Новая катэгорыя';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Запрасіце сяброў у $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Атрымальнікі патрапяць у #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Пошук сяброў';

  @override
  String get guildNavbarNoFriendsYet => 'Пакуль няма сяброў';

  @override
  String get guildNavbarNoResults => 'Няма вынікаў';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Або адпраўце сябру спасылку-запрашэнне:';

  @override
  String get guildNavbarInviteLink => 'Спасылка-запрашэнне';

  @override
  String get guildNavbarCopy => 'Скапіяваць';

  @override
  String get guildNavbarCopied => 'Скапіявана!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Тэрмін дзеяння вашай спасылкі-запрашэння скончыцца праз 7 дзён.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Гэта спасылка-запрашэнне бестэрміновая.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Тэрмін дзеяння вашай спасылкі-запрашэння скончыцца праз $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Рэдагаваць спасылку-запрашэнне';

  @override
  String get guildNavbarInviteLinkSettings => 'Налады спасылкі-запрашэння';

  @override
  String get guildNavbarExpireAfter => 'Тэрмін дзеяння';

  @override
  String get guildNavbarMaxUses => 'Максімальная колькасць выкарыстанняў';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Даць часовае членства';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Удзельнікі, якім не прызначылі ролю, будуць выдалены, калі выйдуць з сеткі';

  @override
  String get guildNavbarCreateNewLink => 'Стварыць новую спасылку';

  @override
  String get guildNavbarSent => 'Адпраўлена';

  @override
  String get guildNavbarInvite => 'Запрасіць';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Пакінуць суполку';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Вы сапраўды хочаце пакінуць гэту суполку? Вы больш не зможаце бачыць яе паведамленні.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Пакінуць суполку';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Выдаліць вашы паведамленні ў гэтай суполцы?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Назаўсёды выдаліць усе паведамленні, якія вы адправілі тут, ва ўсіх каналах. Гэта нельга адмяніць.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Выдаліць мае паведамленні';

  @override
  String get guildNavbarDeletedYourMessages => 'Вашы паведамленні выдалены';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Не ўдалося выдаліць вашы паведамленні';

  @override
  String get guildNavbarRemoveOverride => 'Прыбраць перавызначэнне';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Заглушана да $formattedDate';
  }

  @override
  String get channelMutedHint => 'Заглушана';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Даступна толькі супрацоўнікам $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Запрашэнні ў гэту суполку цяпер прыпынены';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Запрашэнні прыпынены праз падазрэнне на рэйд';

  @override
  String get guildNavbarDurationNever => 'ніколі';

  @override
  String get guildNavbarDuration30Minutes => '30 хвілін';

  @override
  String get guildNavbarDuration1Hour => '1 гадзіна';

  @override
  String get guildNavbarDuration6Hours => '6 гадзін';

  @override
  String get guildNavbarDuration12Hours => '12 гадзін';

  @override
  String get guildNavbarDuration1Day => '1 дзень';

  @override
  String get guildNavbarDuration7Days => '7 дзён';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count с';
  }

  @override
  String get guildNavbarNever => 'Ніколі';

  @override
  String get guildNavbarNoLimit => 'Без абмежаванняў';

  @override
  String get guildNavbarOneUse => '1 выкарыстанне';

  @override
  String guildNavbarUses(int count) {
    return 'Выкарыстанняў: $count';
  }

  @override
  String get guildMenuMarkAsRead => 'Пазначыць як прачытанае';

  @override
  String get guildMenuInviteMembers => 'Запрасіць удзельнікаў';

  @override
  String get guildMenuCommunitySettings => 'Налады суполкі';

  @override
  String get guildMenuEditCommunityProfile => 'Рэдагаваць профіль у суполцы';

  @override
  String get guildMenuUnmuteCommunity => 'Уключыць апавяшчэнні суполкі';

  @override
  String get guildMenuMuteCommunity => 'Заглушыць суполку';

  @override
  String get guildMenuHideMutedChannels => 'Схаваць заглушаныя каналы';

  @override
  String get guildMenuDebugCommunity => 'Адладка суполкі';

  @override
  String get guildMenuCopyCommunityId => 'Скапіяваць ID суполкі';

  @override
  String get guildMenuReportCommunity => 'Паскардзіцца на суполку';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Да $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Агульны';

  @override
  String get guildMenuSettingsRoles => 'Ролі і дазволы';

  @override
  String get guildMenuSettingsEmoji => 'Эмодзі';

  @override
  String get guildMenuSettingsStickers => 'Стыкеры';

  @override
  String get guildMenuSettingsSafetyModeration => 'Бяспека і мадэрацыя';

  @override
  String get guildMenuSettingsActivityLog => 'Журнал дзеянняў';

  @override
  String get guildMenuSettingsWebhooks => 'Вэб-хукі';

  @override
  String get guildMenuSettingsDiscovery => 'Агляд';

  @override
  String get guildMenuSettingsMembers => 'Удзельнікі';

  @override
  String get guildMenuSettingsInviteLinks => 'Запрашэнні';

  @override
  String get guildMenuSettingsBans => 'Баны';

  @override
  String get guildMenuSettingsChannels => 'Каналы';

  @override
  String get guildSettingsNoPermission =>
      'У вас няма дазволу праглядаць гэту ўкладку налад.';

  @override
  String get guildSettingsOverviewIconTitle => 'Значок';

  @override
  String get guildSettingsOverviewBannerTitle => 'Банер';

  @override
  String get guildSettingsOverviewNameTitle => 'Імя';

  @override
  String get guildSettingsOverviewNameHint => 'Мая выдатная суполка';

  @override
  String get guildSettingsCreateRole => 'Стварыць ролю';

  @override
  String get guildSettingsRolesListTitle => 'Ролі';

  @override
  String get guildSettingsRolesNewRole => 'Новая роля';

  @override
  String get guildSettingsRolesDeleteRole => 'Выдаліць ролю';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад да роляў';

  @override
  String get guildSettingsBackToSettings => 'Назад да налад';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Рэдагаваць «$name»';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Наладзьце параметры і дазволы ролі';

  @override
  String get guildSettingsRolesDisplaySection => 'Дысплэй';

  @override
  String get guildSettingsRolesRoleName => 'Назва ролі';

  @override
  String get guildSettingsRolesRoleColor => 'Колер ролі';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Увядзіце колер (hex, rgb(), hsl() або назву) або выберыце колер на палітры.';

  @override
  String get guildSettingsRolesShowSeparately => 'Паказваць гэту ролю асобна';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Паказвае ўдзельнікаў з гэтай роляй у асобным раздзеле спіса ўдзельнікаў.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Дазволіць згадванні гэтай ролі';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Удзельнікі з дазволам «$permission» заўсёды могуць згадваць ролі незалежна ад гэтай налады.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Значок ролі';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Загрузіце выяву або выберыце эмодзі. Удзельнікі атрымліваюць значок сваёй найвышэйшай ролі, у якой ён ёсць.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Не менш за $minimumSize, да $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Загрузіць значок ролі';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Цяперашні значок ролі, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Цяперашні значок ролі, загружаная выява';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Выбраць эмодзі';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Загрузіць выяву';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Выдаліць значок';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Аніміраваныя значкі не падтрымліваюцца. Выкарыстайце статычную выяву.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Гэты тып файла не падтрымліваецца. Падтрымліваюцца: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Не ўдалося загрузіць гэту выяву. Паспрабуйце іншую.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Так выглядаюць паведамленні';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Значок ролі, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Абрэзаць значок ролі';

  @override
  String get roleIconCropSave => 'Захаваць значок';

  @override
  String get roleIconCropSkip => 'Прапусціць абрэзку';

  @override
  String get roleIconCropFailed =>
      'Не ўдалося абрэзаць значок. Паспрабуйце яшчэ раз.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Перацягвайце, каб змяніць размяшчэнне значка ролі, і выкарыстоўвайце кола пракруткі або жэст звядзення пальцаў для маштабавання. Рэкамендаваны мінімальны памер — $minimumWidth×$minimumHeight пкс.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Выкарыстоўвайце гэту кнопку, каб хутка ачысціць усе дазволы.';

  @override
  String get guildSettingsRolesClearPermissions => 'Ачысціць дазволы';

  @override
  String get guildSettingsRolesPermissionsSection => 'Дазволы';

  @override
  String get guildSettingsRolesSearchPermissions => 'Пошук дазволаў';

  @override
  String get guildSettingsRolesDenseLayout => 'Шчыльны макет';

  @override
  String get guildSettingsRolesComfyLayout => 'Зручны макет';

  @override
  String get guildSettingsRolesSingleColumn => 'Адзін слупок';

  @override
  String get guildSettingsRolesTwoColumns => 'Два слупкі';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Дазволы не знойдзены';

  @override
  String get guildSettingsRolesHoistOrder => 'Парадак адлюстравання';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Скінуць да прадвызначанага';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Перацягвайце ролі, каб дапасаваць парадак, у якім яны паказваюцца ў спісе ўдзельнікаў.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Няма роляў, якія паказваюцца асобна. Уключыце для ролі «Паказваць гэту ролю асобна», каб яна з’явілася тут.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Каб рэдагаваць гэтыя дазволы, патрэбны дазвол «$permission»';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Нельга рэдагаваць ролю, якая на адным узроўні з вашай найвышэйшай роляй або вышэй за яе';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Нельга даць дазвол, якога ў вас няма';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Нельга прыбраць гэты дазвол, бо тады вы страціце яго самі';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Ролі паспяхова абноўлены';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Роля паспяхова створана';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Роля паспяхова выдалена';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Парадак адлюстравання скінуты да прадвызначанага';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Патрэбна назва ролі';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Перш чым захаваць, дайце ролі назву.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Не ўдалося стварыць ролю';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Не ўдалося абнавіць ролі';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Не ўдалося выдаліць ролю';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Не ўдалося выдаліць «$name». Паспрабуйце яшчэ раз.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Не ўдалося скінуць парадак адлюстравання';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Вы сапраўды хочаце выдаліць ролю $name? Усе ўдзельнікі з гэтай роляй страцяць яе.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Для ўсёй суполкі';

  @override
  String get permissionCategoryMessagesMedia => 'Паведамленні і медыя';

  @override
  String get permissionCategoryModeration => 'Мадэрацыя';

  @override
  String get permissionCategoryChannelAccess => 'Доступ да канала';

  @override
  String get permissionCategoryChannelManagement => 'Кіраванне каналамі';

  @override
  String get permissionCategoryAudioVideo => 'Аўдыя і відэа';

  @override
  String get permissionAdministrator => 'Адміністратар';

  @override
  String get permissionAdministratorDescription =>
      'Дае ўсе дазволы і абыходзіць абмежаванні каналаў. Вельмі небяспечна.';

  @override
  String get permissionViewActivityLog => 'Праглядаць журнал дзеянняў';

  @override
  String get permissionViewActivityLogDescription =>
      'Праглядаць журнал дзеянняў суполкі са зменамі і дзеяннямі мадэрацыі.';

  @override
  String get permissionManageCommunity => 'Кіраваць суполкай';

  @override
  String get permissionManageCommunityDescription =>
      'Рэдагуйце глабальныя налады, такія як назва, апісанне і значок.';

  @override
  String get permissionManageRoles => 'Кіраваць ролямі';

  @override
  String get permissionManageRolesDescription =>
      'Ствараць, рэдагаваць або выдаляць ролі, ніжэйшыя за вашу найвышэйшую ролю. Таксама дазваляе рэдагаваць перавызначэнні дазволаў каналаў.';

  @override
  String get permissionManageChannels => 'Кіраваць каналамі';

  @override
  String get permissionManageChannel => 'Кіраваць каналам';

  @override
  String get permissionManageChannelDescription =>
      'Пераймяноўваць канал і змяняць яго налады.';

  @override
  String get permissionManagePermissions => 'Кіраваць дазволамі';

  @override
  String get permissionManagePermissionsDescription =>
      'Рэдагаваць перавызначэнні дазволаў для роляў і ўдзельнікаў у гэтым канале.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Ствараць, рэдагаваць або выдаляць вэб-хукі гэтага канала.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Бачыць спіс удзельнікаў гэтага канала.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Кіраваць спасылкамі-запрашэннямі ў гэты канал.';

  @override
  String get permissionOverwriteDeny => 'Забараніць';

  @override
  String get permissionOverwriteInherit => 'Нейтральна (успадкаваць)';

  @override
  String get permissionOverwriteAllow => 'Дазволіць';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Выкарыстоўвайце гэтыя кнопкі, каб хутка задаць усе дазволы.';

  @override
  String get permissionManageChannelsDescription =>
      'Ствараць, рэдагаваць або выдаляць каналы і катэгорыі.';

  @override
  String get permissionKickMembers => 'Выганяць удзельнікаў';

  @override
  String get permissionBanMembers => 'Баніць удзельнікаў';

  @override
  String get permissionCreateInviteLinks => 'Ствараць спасылкі-запрашэнні';

  @override
  String get permissionChangeOwnNickname => 'Змяніць уласны псеўданім';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Змяняць свой псеўданім.';

  @override
  String get permissionManageNicknames => 'Кіраваць псеўданімамі';

  @override
  String get permissionManageNicknamesDescription =>
      'Змяняць псеўданімы іншых удзельнікаў.';

  @override
  String get permissionCreateEmojiStickers => 'Ствараць эмодзі і стыкеры';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Загружаць новыя эмодзі і стыкеры і кіраваць уласнымі.';

  @override
  String get permissionManageEmojiStickers => 'Кіраваць эмодзі і стыкерамі';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Рэдагаваць або выдаляць эмодзі і стыкеры, створаныя іншымі ўдзельнікамі.';

  @override
  String get permissionManageWebhooks => 'Кіраваць вэб-хукамі';

  @override
  String get permissionManageWebhooksDescription =>
      'Ствараць, рэдагаваць або выдаляць вэб-хукі.';

  @override
  String get permissionSendMessages => 'Адпраўляць паведамленні';

  @override
  String get permissionSendTtsMessages => 'Адпраўляць TTS-паведамленні';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Адпраўляць паведамленні з агучваннем тэксту.';

  @override
  String get permissionManageMessages => 'Кіраваць паведамленнямі';

  @override
  String get permissionManageMessagesDescription =>
      'Выдаляць паведамленні іншых удзельнікаў. Замацаванне наладжваецца асобна.';

  @override
  String get permissionPinMessages => 'Замацоўваць паведамленні';

  @override
  String get permissionEmbedLinks => 'Убудоўваць спасылкі';

  @override
  String get permissionAttachFiles => 'Далучаць файлы';

  @override
  String get permissionMentionEveryone =>
      'Выкарыстоўваць @everyone/@here і @роля';

  @override
  String get permissionMentionEveryoneDescription =>
      'Згадваць усіх або любую ролю (нават калі ролю не дазволена згадваць).';

  @override
  String get permissionUseExternalEmoji => 'Выкарыстоўваць знешнія эмодзі';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Выкарыстоўваць эмодзі з іншых суполак.';

  @override
  String get permissionUseExternalStickers => 'Выкарыстоўваць знешнія стыкеры';

  @override
  String get permissionAddReactions => 'Дадаваць рэакцыі';

  @override
  String get permissionAddReactionsDescription =>
      'Дадаваць новыя рэакцыі да паведамленняў.';

  @override
  String get permissionBypassSlowmode => 'Абыход павольнага рэжыму';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Не ўлічваць абмежаванні частаты паведамленняў у каналах.';

  @override
  String get permissionTimeOutMembers => 'Даваць тайм-аўт удзельнікам';

  @override
  String get permissionTimeOutMembersDescription =>
      'Забараняць удзельнікам на пэўны час адпраўляць паведамленні, рэагаваць і далучацца да галасавых каналаў.';

  @override
  String get permissionViewChannel => 'Праглядаць канал';

  @override
  String get permissionViewChannelMembers => 'Праглядаць удзельнікаў канала';

  @override
  String get permissionViewChannelMembersDescription =>
      'Бачыць спіс удзельнікаў каналаў у гэтай суполцы.';

  @override
  String get permissionConnect => 'Падключыць';

  @override
  String get permissionSpeak => 'Гаварыць';

  @override
  String get permissionStreamVideo => 'Трансляваць відэа';

  @override
  String get permissionUseVoiceActivity =>
      'Выкарыстоўваць галасавую актыўнасць';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без гэтага дазволу абавязковы рэжым рацыі.';

  @override
  String get permissionPrioritySpeaker => 'Прыярытэтны голас';

  @override
  String get permissionMuteMembers => 'Выключаць мікрафон удзельнікам';

  @override
  String get permissionDeafenMembers => 'Выключаць гук удзельнікам';

  @override
  String get permissionMoveMembers => 'Перамяшчаць удзельнікаў';

  @override
  String get permissionMoveMembersDescription =>
      'Перацягваць удзельнікаў паміж каналамі, да якіх у іх ёсць доступ.';

  @override
  String get permissionSetVoiceRegion => 'Змяняць галасавы рэгіён';

  @override
  String get permissionManageThreads => 'Кіраваць галінамі';

  @override
  String get permissionManageThreadsDescription =>
      'Пераймяноўваць, архіваваць, блакіраваць і выдаляць галіны, задаваць для іх павольны рэжым і праглядаць прыватныя галіны.';

  @override
  String get permissionCreatePublicThreads => 'Ствараць публічныя галіны';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Ствараць галіны, якія бачаць усе, хто можа праглядаць канал.';

  @override
  String get permissionCreatePrivateThreads => 'Ствараць прыватныя галіны';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Ствараць галіны толькі па запрашэнні.';

  @override
  String get permissionSendMessagesInThreads =>
      'Адпраўляць паведамленні ў галінах';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Адпраўляць паведамленні ў галінах і допісах на форуме.';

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
  String get threadErrorArchived => 'Гэта галіна архіваваная.';

  @override
  String get threadErrorLocked =>
      'Гэта галіна заблакіравана. Пісаць у ёй або зноў адкрыць яе могуць толькі мадэратары.';

  @override
  String get threadErrorAlreadyCreated =>
      'Для гэтага паведамлення ўжо ёсць галіна.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Суполка дасягнула ліміту актыўных галін.';

  @override
  String get threadErrorMaxMembers => 'Галіна дасягнула ліміту ўдзельнікаў.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'На гэтым форуме можна замацаваць толькі адзін допіс.';

  @override
  String get threadErrorMaxForumTags =>
      'На форуме можа быць не больш за 20 тэгаў.';

  @override
  String get threadErrorTagNamesUnique =>
      'Назвы тэгаў мусяць быць унікальнымі.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Перш чым патрабаваць тэгі, дадайце тэг, якім могуць карыстацца ўсе.';

  @override
  String get threadErrorTagRequired =>
      'Выберыце хаця б адзін тэг для гэтага допісу.';

  @override
  String get threadErrorUnknownTag => 'Аднаго з выбраных тэгаў больш не існуе.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Гэтыя налады апавяшчэнняў нельга прымяніць да галіны.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Допісы яшчэ індэксуюцца. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get threadErrorInvalidChannelType =>
      'Гэта дзеянне недаступнае ў гэтым канале.';

  @override
  String get threadCreate => 'Стварыць галіну';

  @override
  String get threadName => 'Назва галіны';

  @override
  String get threadNameRequired => 'Дайце галіне назву.';

  @override
  String get threadNewThreadPlaceholder => 'Новая галіна';

  @override
  String get threadPrivate => 'Прыватная галіна';

  @override
  String get threadPrivateDescription =>
      'Гэту галіну могуць бачыць толькі людзі, якіх вы запросіце, і мадэратары.';

  @override
  String get threadStarterMessage => 'Паведамленне';

  @override
  String get threadStarterMessagePlaceholder =>
      'Увядзіце паведамленне, каб пачаць размову!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Стварыць яшчэ адзін ланцужок можна будзе праз $seconds секунды.',
      many: 'Стварыць яшчэ адзін ланцужок можна будзе праз $seconds секунд.',
      few: 'Стварыць яшчэ адзін ланцужок можна будзе праз $seconds секунды.',
      one: 'Стварыць яшчэ адзін ланцужок можна будзе праз $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Не ўдалося стварыць галіну: $detail';
  }

  @override
  String get threadBrowserTitle => 'Галіны';

  @override
  String get threadBrowserActive => 'Актыўна';

  @override
  String get threadBrowserArchived => 'Закрытыя';

  @override
  String get threadBrowserJoined => 'Вы далучыліся';

  @override
  String get threadBrowserOtherActive => 'Іншыя актыўныя галіны';

  @override
  String get threadBrowserPublic => 'Публічныя галіны';

  @override
  String get threadBrowserPrivate => 'Прыватныя галіны';

  @override
  String get threadBrowserEmpty =>
      'Галін няма. Галіна — гэта часовы тэкставы канал, які дапамагае засяродзіцца на адной размове.';

  @override
  String get threadBrowserArchivedEmpty => 'Закрытых галін няма.';

  @override
  String get threadBrowserLoadMore => 'Загрузіць яшчэ';

  @override
  String get threadBrowserSearch => 'Пошук галін';

  @override
  String get threadBrowserSearchEmpty => 'Няма адпаведных галін';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Паспрабуйце іншую назву або праверце іншую ўкладку.';

  @override
  String get threadBrowserSearchFailed =>
      'Не ўдалося выканаць пошук па галінах. Паспрабуйце пазней.';

  @override
  String get threadBrowserSearchIndexing =>
      'Пошук у гэтай суполцы яшчэ рыхтуецца. Хутка паспрабуем зноў...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count паведамлення',
      many: '$count паведамленняў',
      few: '$count паведамленні',
      one: '$count паведамленне',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Некаторыя згаданыя ролі не дададзены ў гэту галіну.';

  @override
  String get threadMembers => 'Удзельнікі галіны';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікі',
      one: '$count удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Да гэтай галіны яшчэ ніхто не далучыўся.';

  @override
  String threadRemoveMember(String name) {
    return 'Выдаліць $name з галіны';
  }

  @override
  String get threadJoin => 'Далучыцца да галіны';

  @override
  String get threadLeave => 'Пакінуць галіну';

  @override
  String get threadJoinNotice =>
      'Далучыцеся да гэтай галіны, каб бачыць яе ў спісе каналаў і атрымліваць апавяшчэнні.';

  @override
  String get threadArchivedNotice =>
      'Гэта галіна закрыта. Калі адправіць паведамленне, яна зноў адкрыецца.';

  @override
  String get threadLockedNotice =>
      'Гэта галіна заблакіравана. Адпраўляць паведамленні могуць толькі мадэратары.';

  @override
  String get threadArchive => 'Закрыць галіну';

  @override
  String get threadUnarchive => 'Зноў адкрыць галіну';

  @override
  String get threadLock => 'Заблакіраваць галіну';

  @override
  String get threadUnlock => 'Разблакіраваць галіну';

  @override
  String get threadDelete => 'Выдаліць галіну';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Вы сапраўды хочаце выдаліць $threadName? Гэта дзеянне нельга адмяніць.';
  }

  @override
  String get threadDeleted => 'Галіна выдалена';

  @override
  String get threadMarkAsRead => 'Пазначыць як прачытанае';

  @override
  String get threadMute => 'Заглушыць галіну';

  @override
  String get threadUnmute => 'Уключыць апавяшчэнні галіны';

  @override
  String get threadMuted => 'Галіна заглушана';

  @override
  String get threadUnmuted => 'Заглушэнне галіны знята';

  @override
  String get threadNotificationSettings => 'Налады апавяшчэнняў';

  @override
  String get threadNotificationParentDefault => 'Як у канале';

  @override
  String get threadCopyLink => 'Скапіяваць спасылку';

  @override
  String get threadCopyId => 'Скапіяваць ID галіны';

  @override
  String get threadMoreOptions => 'Іншыя параметры';

  @override
  String get threadSettings => 'Налады галіны';

  @override
  String get threadSettingsSaved => 'Налады галіны захаваны';

  @override
  String get threadAutoArchive => 'Хаваць пасля бяздзейнасці';

  @override
  String get threadAutoArchiveDescription =>
      'Пасля такога перыяду бяздзейнасці галіна перастае паказвацца ў спісе каналаў.';

  @override
  String get threadDefaultAutoArchive =>
      'Прадвызначаны час схавання пасля бяздзейнасці';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Пасля такога перыяду бяздзейнасці новыя галіны перастаюць паказвацца ў спісе каналаў.';

  @override
  String get threadDefaultSlowmode => 'Прадвызначаны павольны рэжым у галінах';

  @override
  String get threadAutoArchiveOneHour => '1 гадзіна';

  @override
  String get threadAutoArchiveOneDay => '24 гадзіны';

  @override
  String get threadAutoArchiveThreeDays => '3 дні';

  @override
  String get threadAutoArchiveOneWeek => '1 тыдзень';

  @override
  String get threadInvitable => 'Дазволіць запрашаць усім';

  @override
  String get threadInvitableDescription =>
      'Удзельнікі гэтай прыватнай галіны могуць дадаваць іншых людзей.';

  @override
  String threadStartedBy(String name) {
    return 'Аўтар галіны: $name';
  }

  @override
  String get threadStarterDeleted => 'Зыходнае паведамленне выдалена.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username стварае галіну: $threadLink. Глядзіце $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'усе галіны';

  @override
  String get systemThreadCreatedThreadFallback => 'галіна';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username стварае галіну.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Уласных эмодзі пакуль няма.';

  @override
  String get guildSettingsStickersEmpty => 'Уласных стыкераў пакуль няма.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Праверка ўдзельнікаў';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Выберыце, што павінна быць ва ўдзельнікаў, перш чым яны змогуць пісаць у суполцы або адпраўляць асабістыя паведамленні яе ўдзельнікам.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Удзельнікі з ролямі могуць абыходзіць гэтыя праверкі. Для публічных прастор рэкамендуем уключыць праверку.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Суполкам з раздзела «Агляд» патрэбна прынамсі пацвярджэнне электроннай пошты. Варыянт «Няма» нельга выбраць, пакуль ваша суполка ёсць у раздзеле «Агляд».';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Змесціва для дарослых і папярэджанні аб змесціве';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Наладзьце адзнаку змесціва для дарослых і неабавязковыя папярэджанні аб змесціве для ўдзельнікаў.';

  @override
  String get guildSettingsModerationMatureToggle => 'Змесціва для дарослых';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Пазначыць гэту суполку як суполку са змесцівам для дарослых.';

  @override
  String get guildSettingsVerificationNone => 'Няма';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Праверка не патрабуецца.';

  @override
  String get guildSettingsVerificationLow => 'Нізкі';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Патрэбны пацверджаны адрас электроннай пошты.';

  @override
  String get guildSettingsVerificationMedium => 'Сярэдні';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Патрабуецца пацверджаны адрас электроннай пошты і ўліковы запіс, створаны не менш за 5 хвілін таму.';

  @override
  String get guildSettingsVerificationHigh => 'Высокі';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Патрэбна ўсё з узроўню «Сярэдні», а таксама членства ў суполцы не менш за 10 хвілін.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Сачыце за дзеяннямі мадэратараў у суполцы.';

  @override
  String get guildSettingsAuditLogEmpty => 'Журнал пакуль пусты';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Тут будуць паказвацца дзеянні мадэрацыі і змены ў суполцы.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Усе карыстальнікі';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Усе дзеянні';

  @override
  String get guildSettingsAuditLogNoReason => 'Прычына не ўказана.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Невядомы карыстальнік';

  @override
  String get guildSettingsAuditLogReason => 'Прычына';

  @override
  String get guildSettingsAuditLogSomeone => 'хтосьці';

  @override
  String get guildSettingsAuditLogSomething => 'штосьці';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'невядомы аб’ект';

  @override
  String get guildSettingsAuditLogNothing => 'нічога';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Невядомая мэта';

  @override
  String get auditLogActionGuildUpdate => 'Суполка абноўлена';

  @override
  String get auditLogActionChannelCreate => 'Канал створаны';

  @override
  String get auditLogActionChannelUpdate => 'Канал абноўлены';

  @override
  String get auditLogActionChannelDelete => 'Канал выдалены';

  @override
  String get auditLogActionThreadCreate => 'Галіна створана';

  @override
  String get auditLogActionThreadUpdate => 'Галіна абноўлена';

  @override
  String get auditLogActionThreadDelete => 'Галіна выдалена';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Дададзена перавызначэнне дазволаў канала';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Абноўлена перавызначэнне дазволаў канала';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Выдалена перавызначэнне дазволаў канала';

  @override
  String get auditLogActionMemberKick => 'Удзельнік выгнаны';

  @override
  String get auditLogActionMemberPrune => 'Неактыўныя ўдзельнікі выдалены';

  @override
  String get auditLogActionMemberBanAdd => 'Удзельнік забанены';

  @override
  String get auditLogActionMemberBanRemove => 'З удзельніка зняты бан';

  @override
  String get auditLogActionMemberUpdate => 'Удзельнік абноўлены';

  @override
  String get auditLogActionMemberRoleUpdate => 'Ролі ўдзельніка абноўлены';

  @override
  String get auditLogActionMemberMove => 'Удзельнік перамешчаны';

  @override
  String get auditLogActionMemberDisconnect => 'Удзельнік адключаны';

  @override
  String get auditLogActionBotAdd => 'Бот дададзены';

  @override
  String get auditLogActionRoleCreate => 'Роля створана';

  @override
  String get auditLogActionRoleUpdate => 'Роля абноўлена';

  @override
  String get auditLogActionRoleDelete => 'Роля выдалена';

  @override
  String get auditLogActionInviteCreate => 'Запрашэнне створана';

  @override
  String get auditLogActionInviteUpdate => 'Запрашэнне абноўлена';

  @override
  String get auditLogActionInviteDelete => 'Запрашэнне выдалена';

  @override
  String get auditLogActionWebhookCreate => 'Вэб-хук створаны';

  @override
  String get auditLogActionWebhookUpdate => 'Вэб-хук абноўлены';

  @override
  String get auditLogActionWebhookDelete => 'Вэб-хук выдалены';

  @override
  String get auditLogActionEmojiCreate => 'Эмодзі створана';

  @override
  String get auditLogActionEmojiUpdate => 'Эмодзі абноўлена';

  @override
  String get auditLogActionEmojiDelete => 'Эмодзі выдалена';

  @override
  String get auditLogActionStickerCreate => 'Стыкер створаны';

  @override
  String get auditLogActionStickerUpdate => 'Стыкер абноўлены';

  @override
  String get auditLogActionStickerDelete => 'Стыкер выдалены';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Паведамленне выдалена';

  @override
  String get auditLogActionMessageBulkDelete => 'Паведамленні выдалены';

  @override
  String get auditLogActionMessagePin => 'Паведамленне замацавана';

  @override
  String get auditLogActionMessageUnpin => 'Паведамленне адмацавана';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor абнаўляе налады суполкі.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor стварае канал $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor абнаўляе канал $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor выдаляе канал $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor стварае галіну $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor абнаўляе галіну $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor выдаляе галіну $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor дадае дазволы канала для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor дадае дазволы для $target у канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor абнаўляе дазволы канала для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor абнаўляе дазволы для $target у канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor выдаляе дазволы канала для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor выдаляе дазволы для $target у канале $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor выганяе $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor баніць $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor знімае бан з $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor абнаўляе $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor абнаўляе ролі $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor выдаляе неактыўных удзельнікаў.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor выдаляе ўдзельнікаў без актыўнасці на працягу дзён: $days.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor перамяшчае $target у іншы галасавы канал.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor перамяшчае $target у $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor адключае $target ад галасавога канала.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor дадае бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor стварае ролю $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor абнаўляе ролю $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor выдаляе ролю $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor стварае запрашэнне $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor стварае запрашэнне $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor абнаўляе запрашэнне $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor абнаўляе запрашэнне $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor выдаляе запрашэнне $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor выдаляе запрашэнне $target для канала $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor стварае вэб-хук $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor абнаўляе вэб-хук $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor выдаляе вэб-хук $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor дадае эмодзі $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor абнаўляе эмодзі $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor выдаляе эмодзі $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor дадае стыкер $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor абнаўляе стыкер $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor выдаляе стыкер $target.';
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
    return '$actor выдаляе паведамленне.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor выдаляе паведамленне ў канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor выдаляе некалькі паведамленняў.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor выдаляе паведамленні: $count.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor выдаляе некалькі паведамленняў у канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor выдаляе паведамленні ў канале $channel: $count.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor замацоўвае паведамленне.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor замацоўвае паведамленне ў канале $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor адмацоўвае паведамленне.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor адмацоўвае паведамленне ў канале $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor выконвае дзеянне над $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Поле $field зменена з $oldValue на $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Для поля $field зададзена значэнне $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Поле $field ачышчана (было $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Поле $field абноўлена.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Суполка перайменавана ў $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'Значок суполкі абноўлены.';

  @override
  String get auditLogChangePausedInvites => 'Запрашэнні прыпынены.';

  @override
  String get auditLogChangeResumedInvites => 'Запрашэнні адноўлены.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Асобны банер уключаны.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'Асобны банер выключаны.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Дазволены гнуткія назвы тэкставых каналаў.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Больш не дазволены гнуткія назвы тэкставых каналаў.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Схавана карона ўладальніка суполкі.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Карона ўладальніка суполкі больш не хаваецца.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Іншым дазволена кланіраваць эмодзі гэтай суполкі.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Іншым больш не дазволена кланіраваць эмодзі гэтай суполкі.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Іншым дазволена кланіраваць стыкеры гэтай суполкі.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Іншым больш не дазволена кланіраваць стыкеры гэтай суполкі.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Канал перайменаваны ў $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Тэма ачышчана.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Тэма зменена на $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Змесціва для дарослых уключана.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Змесціва для дарослых выключана.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Зададзены псеўданім $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Псеўданім $nickname прыбраны.';
  }

  @override
  String get auditLogChangeMutedMember => 'Удзельніку выключаны мікрафон.';

  @override
  String get auditLogChangeUnmutedMember => 'Удзельніку ўключаны мікрафон.';

  @override
  String get auditLogChangeDeafenedMember => 'Удзельніку выключаны гук.';

  @override
  String get auditLogChangeUndeafenedMember => 'Удзельніку ўключаны гук.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Дададзена: $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Прыбрана: $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Значок ролі зададзены: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Значок ролі зменены з $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Значок ролі прыбраны';

  @override
  String get auditLogChangeRoleIconSet => 'Зададзены ўласны значок ролі';

  @override
  String get auditLogChangeRoleIconChanged => 'Уласны значок ролі зменены';

  @override
  String get auditLogChangeRoleIconRemoved => 'Уласны значок ролі выдалены';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Паведамленне: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Хто запрасіў: $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выдалена $count паведамлення.',
      many: 'Выдалена $count паведамленняў.',
      few: 'Выдалена $count паведамленні.',
      one: 'Выдалена $count паведамленне.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выдалена $count удзельніка.',
      many: 'Выдалена $count удзельнікаў.',
      few: 'Выдалены $count удзельнікі.',
      one: 'Выдалены $count удзельнік.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Гэта запрашэнне бестэрміновае.';

  @override
  String get auditLogOptionTemporaryMembership => 'Дае часовае членства.';

  @override
  String get auditLogOptionPermanentMembership => 'Дае пастаяннае членства.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Праглядайце ўсе вэб-хукі, наладжаныя ў вашай суполцы, і кіруйце імі.';

  @override
  String get guildSettingsWebhooksEmpty => 'Няма вэб-хукаў';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'У гэтай суполцы пакуль няма вэб-хукаў. Каб стварыць вэб-хук, перайдзіце ў раздзел $channelSettingsPath.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Каб праглядаць і змяняць вэб-хукі гэтай суполкі, патрэбны дазвол «$permission».';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Не ўдалося загрузіць вэб-хукі';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Пры загрузцы вэб-хукаў адбылася памылка. Паспрабуйце яшчэ раз.';

  @override
  String get guildSettingsWebhooksUpdated => 'Вэб-хукі абноўлены';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Не ўдалося абнавіць вэб-хукі';

  @override
  String get guildSettingsUnknownChannel => 'Невядомы канал';

  @override
  String get guildSettingsCopiedUrl => 'URL скапіяваны ў буфер абмену';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Дадайце сваю суполку ў раздзел «Агляд», каб іншыя маглі знайсці яе і далучыцца.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Недастаткова ўдзельнікаў';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікаў',
      one: '$count удзельніка',
    );
    return 'Каб суполку можна было паказаць у раздзеле «Агляд», у ёй павінна быць не менш за $_temp0.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Статус:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Чакае';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Ухвалена';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Адхілена';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Выдалена';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Прычына: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Ваша суполка ёсць у раздзеле «Агляд». Ніжэй можна абнавіць звесткі пра яе або адклікаць заяўку, каб прыбраць суполку адтуль.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Ваша заяўка чакае разгляду. Вы па-ранейшаму можаце абнавіць звесткі заяўкі або адклікаць яе.';

  @override
  String get guildSettingsDiscoveryCategory => 'Катэгорыя';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Выберыце катэгорыю, якая найлепш апісвае вашу суполку. Гэта можна змяніць у любы час.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Асноўная мова';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Мова, на якой размаўляе большасць вашай суполкі. Па ёй фільтруюцца вынікі ў раздзеле «Агляд».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Апісанне';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Апішыце, пра што ваша суполка';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Патрэбна апісанне.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Апісанне павінна змяшчаць не менш за $minLength сімв.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Апісанне павінна змяшчаць не больш за $maxLength сімв.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Уласныя тэгі';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Тэгі (да $maxTags) дапамагаюць людзям знайсці вашу суполку. Яны ўлічваюцца пры пошуку ў раздзеле «Агляд».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Дадайце тэг і націсніце Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Дадаць';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Прыбраць тэг $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Не ўдалося дадаць тэг';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Тэгі мусяць змяшчаць ад 2 да $maxLength сімвалаў і складацца з літар і лічбаў.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Максімальная колькасць тэгаў: $maxTags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Ужыць';

  @override
  String get guildSettingsDiscoverySave => 'Захаваць';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Адклікаць';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заяўка ў раздзел «Агляд» адпраўлена';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Заяўка ў раздзеле «Агляд» абноўлена';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заяўка ў раздзел «Агляд» адклікана';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Не ўдалося адклікаць заяўку';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Пошук па імені карыстальніка або ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return 'Удзельнікаў: $count';
  }

  @override
  String get guildMembersRecentTitle => 'Нядаўнія ўдзельнікі';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Паказана $displayedCount з $totalCount удзельнікаў';
  }

  @override
  String get guildMembersSort => 'Сартаванне';

  @override
  String get guildSettingsMembersSortNewest => 'Спачатку найноўшыя';

  @override
  String get guildMembersSortOldest => 'Спачатку найстарэйшыя';

  @override
  String get guildMembersColumnName => 'Імя';

  @override
  String get guildMembersColumnMemberSince => 'Дата далучэння';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Дата далучэння да $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Спосаб далучэння';

  @override
  String get guildMembersColumnRoles => 'Ролі';

  @override
  String get guildMembersFilterMemberSince => 'Фільтраваць па даце далучэння';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Фільтраваць па даце стварэння ўліковага запісу';

  @override
  String get guildMembersFilterJoinMethod => 'Фільтраваць па спосабе далучэння';

  @override
  String get guildMembersFilterRoles => 'Фільтраваць па ролях';

  @override
  String get guildMembersFilterAll => 'Усе';

  @override
  String get guildMembersFilterPast1Hour => 'Апошняя гадзіна';

  @override
  String get guildMembersFilterPast24Hours => 'Апошнія 24 гадзіны';

  @override
  String get guildMembersFilterPast7Days => 'Апошнія 7 дзён';

  @override
  String get guildMembersFilterPast2Weeks => 'Апошнія 2 тыдні';

  @override
  String get guildMembersFilterPast3Weeks => 'Апошнія 3 тыдні';

  @override
  String get guildMembersFilterPast4Weeks => 'Апошнія 4 тыдні';

  @override
  String get guildMembersFilterPast3Months => 'Апошнія 3 месяцы';

  @override
  String get guildMembersFilterCustomRange => 'Уласны дыяпазон...';

  @override
  String get guildMembersDateRangeTitle => 'Уласны дыяпазон дат';

  @override
  String get guildMembersDateAfter => 'Пасля даты';

  @override
  String get guildMembersDateBefore => 'Да даты';

  @override
  String get guildMembersClearAll => 'Ачысціць усё';

  @override
  String get guildMembersRowsPerPage => 'Радкоў на старонцы';

  @override
  String get guildMembersEmptySearch => 'Па гэтым пошуку нікога не знойдзена.';

  @override
  String get guildMembersLoadError =>
      'Пры загрузцы ўдзельнікаў штосьці пайшло не так. Паспрабуйце пазней.';

  @override
  String get guildMembersIndexing => 'Індэксацыя ўдзельнікаў…';

  @override
  String get guildMembersJoinSourceCreator => 'Стваральнік суполкі';

  @override
  String get guildMembersJoinSourceInvite => 'Запрасіць';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Запрашэнне ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Запрашэнне ад $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Персаналізаваны URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Запрашэнне бота';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Адміністратар платформы';

  @override
  String get guildMembersJoinSourceDiscovery => 'Агляд';

  @override
  String get guildMembersJoinMethodUnknown => 'Невядома';

  @override
  String get guildMembersCommunityOwner => 'Уладальнік суполкі';

  @override
  String get guildMembersViewAllRoles => 'Паглядзець усе ролі';

  @override
  String get guildMembersJoinedJustNow => 'Толькі што';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвіліны таму',
      many: '$count хвілін таму',
      few: '$count хвіліны таму',
      one: '# хвіліну таму',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадзіны таму',
      many: '$count гадзін таму',
      few: '$count гадзіны таму',
      one: '# гадзіну таму',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Удзельнікі';

  @override
  String get guildSettingsInvitesTitle => 'Запрашэнні';

  @override
  String get guildSettingsInvitesDescription =>
      'Праглядайце ўсе запрашэнні ў гэту суполку. Каб стварыць новае запрашэнне, перайдзіце ў канал і націсніце кнопку запрашэння.';

  @override
  String get guildSettingsInvitesEmpty => 'Няма спасылак-запрашэнняў';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'У гэтай суполкі пакуль няма спасылак-запрашэнняў. Перайдзіце ў канал і стварыце запрашэнне, каб запрашаць людзей.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Не ўдалося загрузіць запрашэнні';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Пры загрузцы запрашэнняў адбылася памылка. Паспрабуйце яшчэ раз.';

  @override
  String get guildSettingsInvitesTryAgain => 'Паспрабаваць яшчэ раз';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Паказваць дату стварэння замест даты заканчэння';

  @override
  String get guildSettingsInvitesPauseInvites => 'Прыпыніць запрашэнні';

  @override
  String get guildSettingsInvitesEnableInvites => 'Уключыць запрашэнні';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Прыпыніць запрашэнні ў гэту суполку';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Уключыць запрашэнні ў гэту суполку';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Прыпыніць запрашэнні? Новыя карыстальнікі не змогуць далучацца па спасылках-запрашэннях, пакуль вы іх зноў не ўключыце. На цяперашніх удзельнікаў гэта не паўплывае.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Уключыць запрашэнні? Карыстальнікі зноў змогуць далучацца да гэтай суполкі па спасылках-запрашэннях.';

  @override
  String get guildSettingsInvitesPause => 'Паўза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Запрашэнні ў гэту суполку прыпынены.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Запрашэнні прыпынены, бо $productName выявіў магчымы рэйд. Новыя карыстальнікі цяпер не могуць далучыцца.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Хто запрасіў:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Выкарыстана разоў:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Створана:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Сканчаецца:';

  @override
  String get guildSettingsInvitesUnknown => 'Невядома';

  @override
  String get guildSettingsInvitesNoCategory => 'Без катэгорыі';

  @override
  String get guildSettingsInvitesExpired => 'Тэрмін дзеяння скончыўся';

  @override
  String get guildSettingsInvitesNever => 'Ніколі';

  @override
  String get guildSettingsInvitesCopyLink => 'Скапіяваць спасылку-запрашэнне';

  @override
  String get guildSettingsInvitesRevoke => 'Адклікаць запрашэнне';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Не ўдалося адклікаць запрашэнне';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Магчыма, спасылка яшчэ працуе. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get guildSettingsBansDescription =>
      'Праглядайце забаненых карыстальнікаў і кіруйце імі.';

  @override
  String get guildSettingsBansSearchHint => 'Пошук у банах';

  @override
  String get guildSettingsBansEmpty => 'Забаненых карыстальнікаў няма.';

  @override
  String get guildSettingsBanExpiresLabel => 'Сканчаецца';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Па вашым запыце баны не знойдзены.';

  @override
  String get guildSettingsBanDetailsTitle => 'Звесткі пра бан';

  @override
  String get guildSettingsBanViewDetails => 'Паглядзець падрабязнасці';

  @override
  String get guildSettingsBannedOn => 'Дата бану';

  @override
  String get guildSettingsBannedBy => 'Хто забаніў';

  @override
  String get guildSettingsRevokeBanTitle => 'Зняць бан';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Вы сапраўды хочаце зняць бан з $displayName? Гэты карыстальнік зможа зноў далучыцца да суполкі.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Бан з $displayName зняты';
  }

  @override
  String get guildSettingsCommunitySettings => 'Налады суполкі';

  @override
  String get guildSettingsDeleteCommunity => 'Выдаліць суполку';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Вы сапраўды хочаце выдаліць гэту суполку? Гэта дзеянне нельга адмяніць. Усе каналы, паведамленні і налады будуць выдалены назаўсёды.';

  @override
  String get guildSettingsCommunityDeleted => 'Суполка выдалена';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Не ўдалося выдаліць гэту суполку';

  @override
  String get guildSettingsCategoryExpressions => 'Выразы';

  @override
  String get guildSettingsCategoryCommunity => 'Суполка';

  @override
  String get guildSettingsCategoryIntegrations => 'Інтэграцыі';

  @override
  String get guildSettingsCategoryPeople => 'Людзі';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Брэндынг';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Абнавіце значок, назву, банер і фон запрашэння';

  @override
  String get guildSettingsOverviewBannerUpload => 'Загрузіць банер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Налады бяздзейнасці';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Наладзьце AFK-канал і час бяздзейнасці';

  @override
  String get guildSettingsOverviewSystemTitle => 'Сістэма і прывітанні';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Выберыце, куды трапляюць сістэмныя і вітальныя паведамленні';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Прадвызначаныя апавяшчэнні';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Суполкі, дзе больш за 250 чалавек, прымусова пераводзяцца на наладу «Толькі згадванні». Ваша першапачатковая налада захоўваецца і будзе вернута, калі ў суполцы стане менш за 250 удзельнікаў.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Дазволіць гнуткія назвы тэкставых каналаў';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Схаваць карону ўладальніка суполкі';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Асобны банер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Паказвае банер у асобным раздзеле пад загалоўкам суполкі.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Загрузіць значок';

  @override
  String get guildSettingsOverviewRemoveImage => 'Прыбраць';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон запрашэння';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Фон убудаванага чата';

  @override
  String get guildSettingsOverviewUploadBackground => 'Загрузіць фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Няма банера суполкі';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Няма фону запрашэння';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Папярэдні прагляд';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Паглядзіце, як ваша запрашэнне выглядае для наведвальнікаў.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Назвы тэкставых каналаў';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Карона ўладальніка суполкі';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Выберыце, ці паказваць карону побач з уладальнікам суполкі';

  @override
  String get guildSettingsSplashCardAlignment => 'Выраўноўванне карткі';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Па цэнтры';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Злева';

  @override
  String get guildSettingsSplashAlignmentRight => 'Справа';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Ужываецца толькі на шырокіх экранах.';

  @override
  String get permissionReadMessageHistory => 'Чытаць гісторыю паведамленняў';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Змяніць, што бачаць карыстальнікі без дазволу «$permission»';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Задайце ў асобным акне парог гісторыі паведамленняў для ўдзельнікаў без дазволу $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Адкрыць парог гісторыі паведамленняў';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Парог гісторыі паведамленняў';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Уключыць парог гісторыі паведамленняў';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Парогавая дата';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Удзельнікі без дазволу «Чытаць гісторыю паведамленняў» могуць праглядаць паведамленні, адпраўленыя пасля гэтай даты.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Парог гісторыі паведамленняў абноўлены';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Дазволіць вялікія літары і прабелы ў назвах тэкставых каналаў. Калі выключана, у назвах дазволены толькі малыя літары, злучкі і знакі падкрэслівання.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Хавае карону побач з уладальнікам суполкі ўсюды.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Для аніміраваных значкоў суполцы патрэбна функцыя «Аніміраваны значок».';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Для аніміраваных банераў суполцы патрэбна функцыя «Аніміраваны банер».';

  @override
  String get guildSettingsAfkChannel => 'Канал AFK / неактыўных';

  @override
  String get guildSettingsAfkChannelHint =>
      'Перамяшчаць удзельнікаў у гэты канал, калі яны AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Няма AFK-канала';

  @override
  String get guildSettingsAfkTimeout => 'Час бяздзейнасці (AFK)';

  @override
  String get guildSettingsAfkTimeout1Min => '1 хвіліна';

  @override
  String get guildSettingsAfkTimeout5Min => '5 хвілін';

  @override
  String get guildSettingsAfkTimeout15Min => '15 хвілін';

  @override
  String get guildSettingsAfkTimeout30Min => '30 хвілін';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 гадзіна';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String get guildSettingsSystemChannel => 'Канал прызначэння';

  @override
  String get guildSettingsSystemChannelHint =>
      'Тут будуць з’яўляцца вітальныя і сістэмныя паведамленні.';

  @override
  String get guildSettingsNoSystemChannel => 'Няма сістэмнага канала';

  @override
  String get guildSettingsHideJoinMessages =>
      'Схаваць паведамленні пра далучэнне';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Хавае паведамленні пра далучэнне ў выбраным канале.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Прадвызначаныя налады апавяшчэнняў';

  @override
  String get guildSettingsNotificationsAll => 'Усе паведамленні';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Апавяшчаць пра ўсе паведамленні';

  @override
  String get guildSettingsNotificationsMentions => 'Толькі згадванні';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Апавяшчаць толькі пра згадванні';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Да 10 МБ. Мінімум: 960×540 пкс (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Да 10 МБ. Мінімум: 960×540 пкс (16:9). Паказваецца ва ўбудаваных запрашэннях у чаце.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Фільтрацыя змесціва';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Аўтаматычна правяраць паведамленні на змесціва адкрытага характару ў каналах, не пазначаных як каналы для дарослых.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Суполкі ў раздзеле «Агляд» павінны правяраць паведамленні ўсіх удзельнікаў. Пакуль ваша суполка ёсць у раздзеле «Агляд», гэту наладу змяніць нельга.';

  @override
  String get guildSettingsContentFilterOff => 'Выключана';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Даверыць мадэрацыю самой суполцы';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Фільтраваць удзельнікаў без роляў';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Рэкамендуецца для большасці суполак';

  @override
  String get guildSettingsContentFilterAll => 'Фільтраваць усіх';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максімальная абарона для сямейных прастор';

  @override
  String get guildSettingsContentWarningToggle =>
      'Паказваць папярэджанне аб змесціве';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Уключае запыт згоды перад уваходам у любы канал.';

  @override
  String get guildSettingsContentWarningText => 'Уласны тэкст папярэджання';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Тут ёсць адчувальнае змесціва.';

  @override
  String get guildSettingsModeration2faTitle => 'Патрабаванне 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Патрабаваць ад мадэратараў двухфактарную аўтэнтыфікацыю, перш чым яны змогуць баніць, выганяць, даваць тайм-аўт або выдаляць паведамленні.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Патрабаваць 2FA для дзеянняў мадэрацыі';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Каб змяніць гэту наладу, уключыце 2FA у сваім уліковым запісе';

  @override
  String get guildSettingsEmojiSearchHint => 'Пошук эмодзі';

  @override
  String get guildSettingsEmojiUploadTitle => 'Загрузіць эмодзі';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Месцы для эмодзі';

  @override
  String get guildSettingsEmojiDropZone => 'Перацягніце сюды файлы эмодзі';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Не ўдалося загрузіць эмодзі. Паспрабуйце пазней.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Па вашым запыце эмодзі не знойдзены.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Вы дасягнулі максімальнай колькасці эмодзі. Каб вызваліць месца, выдаліце некаторыя з іх.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Назвы эмодзі мусяць змяшчаць не менш за 2 сімвалы і могуць складацца з літар, лічбаў і падкрэсліванняў. Памер эмодзі мусіць быць меншы за $maxSize. Статычныя выявы аўтаматычна памяншаюцца да 128x128 пікселяў і сціскаюцца. Аніміраваныя эмодзі і SVG мусяць адразу ўкладвацца ў ліміт.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Некаторыя эмодзі не ўдалося дадаць';

  @override
  String get guildSettingsEmojiRenameTitle => 'Перайменаваць эмодзі';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 сімвалы: літары, лічбы, знакі падкрэслівання.';

  @override
  String get guildSettingsEmojiColumnName => 'Імя';

  @override
  String get guildSettingsEmojiColumnUploader => 'Хто загрузіў';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Выдаліць эмодзі';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Выдаліць :$name:? Гэта нельга адмяніць.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Выдаліць гэта эмодзі са сховішча і CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Назва эмодзі мусіць змяшчаць не менш за 2 сімвалы';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Назва эмодзі мусіць змяшчаць не больш за 32 сімвалы';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Няправільная назва эмодзі';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Не ўдалося перайменаваць гэта эмодзі';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Не ўдалося выдаліць гэта эмодзі';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Дазволіць іншым кланіраваць вашы эмодзі';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Калі ўключана, удзельнікі іншых суполак могуць кланіраваць вашы ўласныя эмодзі адным націсканнем кнопкі «Кланіраваць» у праграме. Гэта не перашкаджае ім захаваць выяву і загрузіць яе самастойна.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Дазволіць іншым кланіраваць вашы стыкеры';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Калі ўключана, удзельнікі іншых суполак могуць кланіраваць вашы ўласныя стыкеры адным націсканнем кнопкі «Кланіраваць» у праграме. Гэта не перашкаджае ім захаваць выяву і загрузіць яе самастойна.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Змяніць гэта могуць толькі ўдзельнікі з дазволам «$permission».';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Не ўдалося абнавіць кланіраванне эмодзі';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Не ўдалося абнавіць кланіраванне стыкераў';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неаніміраваныя эмодзі ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Аніміраваныя эмодзі ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Пошук стыкераў';

  @override
  String get guildSettingsStickerSlotsTitle => 'Месцы для стыкераў';

  @override
  String get guildSettingsStickerUploadTitle => 'Загрузіць стыкер';

  @override
  String get guildSettingsStickerDropZone =>
      'Перацягніце сюды файл стыкера (па адным)';

  @override
  String get guildSettingsStickerDensity => 'Шчыльнасць стыкераў';

  @override
  String get guildSettingsStickerDensityCozy => 'Утульны';

  @override
  String get guildSettingsStickerDensityCompact => 'Кампактны';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Не ўдалося загрузіць стыкеры';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Пры загрузцы стыкераў адбылася памылка. Паспрабуйце яшчэ раз.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Па вашым запыце стыкеры не знойдзены.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Вы дасягнулі максімальнай колькасці стыкераў. Каб вызваліць месца, выдаліце некаторыя з іх.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стыкеры захоўваюцца памерам 320x320 пікселяў і мусяць быць меншыя за $maxSize. Статычныя выявы аўтаматычна памяншаюцца і сціскаюцца. Аніміраваныя стыкеры і SVG мусяць адразу ўкладвацца ў ліміт.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Дадаць стыкер';

  @override
  String get guildSettingsStickerEditTitle => 'Рэдагаваць стыкер';

  @override
  String get guildSettingsStickerNameLabel => 'Імя';

  @override
  String get guildSettingsStickerNameHint => 'Мой выдатны стыкер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Апісанне';

  @override
  String get guildSettingsStickerDescriptionHint => 'Апішыце стыкер';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Тэгі ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Дадаць тэг';

  @override
  String get guildSettingsStickerTagAdd => 'Дадаць';

  @override
  String get guildSettingsStickerNameRequired => 'Патрэбна назва';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Назва мусіць змяшчаць не менш за 2 сімвалы';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Назва павінна змяшчаць не больш за 30 сімвалаў';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Апісанне павінна змяшчаць не больш за 500 сімвалаў';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Не ўдалося стварыць гэты стыкер';

  @override
  String get guildSettingsStickerDeleteTitle => 'Выдаліць стыкер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Выдаліць «$name»? Гэта нельга адмяніць.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Выдаліць гэты стыкер са сховішча і CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не ўдалося выдаліць гэты стыкер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Каб стварыць вэб-хук, адкрыйце $channelSettingsPath. Тут можна рэдагаваць і ўпарадкоўваць усе наяўныя вэб-хукі.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Забаненыя карыстальнікі';

  @override
  String get guildSettingsInvitesTableInviter => 'Хто запрасіў';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Выкарыстанні';

  @override
  String get guildSettingsInvitesTableCreated => 'Створана';

  @override
  String get guildSettingsInvitesTableExpires => 'Сканчаецца';

  @override
  String get guildSettingsAuditLogFilterUser => 'Фільтраваць па карыстальніку';

  @override
  String get guildSettingsAuditLogFilterAction => 'Фільтраваць па дзеянні';

  @override
  String get createDm => 'Стварыць асабісты чат';

  @override
  String get createGroupDm => 'Стварыць групавы чат';

  @override
  String get createDmNewMessage => 'Новае паведамленне';

  @override
  String get createDmSelectFriends => 'Выбраць сяброў';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Выберыце сяброў, якім хочаце напісаць.';

  @override
  String get createDmSearchFriends => 'Пошук сяброў';

  @override
  String get createDmNoFriendsFound => 'Сябры не знойдзены';

  @override
  String get createDmNoFriendsYet => 'У вас пакуль няма сяброў';

  @override
  String get createDmClaimToStartDms =>
      'Каб пісаць асабістыя паведамленні, замацуйце за сабой уліковы запіс.';

  @override
  String get createDmVerifyToStartDms =>
      'Каб пісаць асабістыя паведамленні, пацвердзіце электронную пошту.';

  @override
  String get createDmVerifyYourEmail => 'Пацвердзіце электронную пошту';

  @override
  String get createDmNewGroup => 'Новая група';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Стварыць новую групу з $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Пацвердзіць новую групу';

  @override
  String get createDmCreateNewGroup => 'Стварыць новую групу';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Прыбраць $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'У вас ужо ёсць група з гэтымі карыстальнікамі. Сапраўды хочаце стварыць новую? Гэта таксама можна!';

  @override
  String get createDmNoActivityYet => 'Пакуль няма актыўнасці';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Некаторых карыстальнікаў нельга дадаць';

  @override
  String get createDmCreateWithoutThem => 'Стварыць без іх';

  @override
  String get createDmUnaddableIntro =>
      'Гэтых людзей нельга дадаць у гэты групавы чат:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Стварыць групавы чат з астатнімі ўдзельнікамі ($count) і прапусціць іншых?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Не засталося атрымальнікаў, з якімі можна стварыць групавы чат.';

  @override
  String get createDmUnaddableUserNotFound => 'Карыстальнік не знойдзены';

  @override
  String get createDmUnaddableBlocked => 'Гэтаму карыстальніку нельга напісаць';

  @override
  String get createDmUnaddableNotFriends => 'Не ў вашым спісе сяброў';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Не дазваляе дадаваць сябе ў групавыя чаты';

  @override
  String get dmListMessagesTitle => 'Паведамленні';

  @override
  String get dmListDirectMessagesTitle => 'Асабістыя паведамленні';

  @override
  String get dmListFriendsButton => 'Сябры';

  @override
  String get keybindsSearchShortcuts => 'Пошук спалучэнняў клавіш';

  @override
  String get keybindSectionDefaults => 'Прадвызначаныя';

  @override
  String get keybindSectionMessages => 'Паведамленні';

  @override
  String get keybindSectionNavigation => 'Навігацыя';

  @override
  String get keybindSectionDragAndDrop => 'Перацягванне';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Гук і відэа';

  @override
  String get keybindSectionMisc => 'Рознае';

  @override
  String get keybindActionShowShortcutsList =>
      'Паказаць спіс спалучэнняў клавіш';

  @override
  String get keybindActionCopyText => 'Скапіяваць тэкст';

  @override
  String get keybindActionMarkUnread => 'Пазначыць як непрачытанае';

  @override
  String get keybindActionFocusTextarea => 'Перавесці фокус на тэкставае поле';

  @override
  String get keybindActionSwitchCommunities => 'Пераключацца паміж суполкамі';

  @override
  String get keybindActionSwitchChannels => 'Пераключацца паміж каналамі';

  @override
  String get keybindActionHistoryBack =>
      'Назад па гісторыі прагледжаных каналаў';

  @override
  String get keybindActionHistoryForward =>
      'Наперад па гісторыі прагледжаных каналаў';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Пераходзіць паміж непрачытанымі каналамі';

  @override
  String get keybindActionJumpMentionChannels =>
      'Пераходзіць паміж непрачытанымі каналамі са згадваннямі';

  @override
  String get keybindActionJumpCurrentCall => 'Перайсці да цяперашняга выкліку';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Пераключацца паміж апошняй суполкай і асабістымі чатамі';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Перайсці да папярэдняй суполкі або асабістых чатаў';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Перайсці да наступнай суполкі або асабістых чатаў';

  @override
  String get keybindActionGoToDms => 'Перайсці да асабістых паведамленняў';

  @override
  String get keybindActionGoToFirstCommunity => 'Перайсці ў першую суполку';

  @override
  String get keybindActionGoToSecondCommunity => 'Перайсці ў другую суполку';

  @override
  String get keybindActionGoToThirdCommunity => 'Перайсці ў трэцюю суполку';

  @override
  String get keybindActionGoToFourthCommunity => 'Перайсці ў чацвёртую суполку';

  @override
  String get keybindActionGoToFifthCommunity => 'Перайсці ў пятую суполку';

  @override
  String get keybindActionGoToSixthCommunity => 'Перайсці ў шостую суполку';

  @override
  String get keybindActionGoToSeventhCommunity => 'Перайсці ў сёмую суполку';

  @override
  String get keybindActionGoToEighthCommunity => 'Перайсці ў восьмую суполку';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Адкрыць або закрыць хуткі пераключальнік';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Стварыць суполку або далучыцца да наяўнай';

  @override
  String get keybindActionStartDragAndDrop => 'Пачаць перацягванне';

  @override
  String get keybindActionMove => 'Перамясціць';

  @override
  String get keybindActionDropItem => 'Апусціць элемент';

  @override
  String get keybindActionCancel => 'Скасаваць';

  @override
  String get keybindActionMarkCommunityRead =>
      'Пазначыць суполку як прачытаную';

  @override
  String get keybindActionMarkChannelRead => 'Пазначыць канал як прачытаны';

  @override
  String get keybindActionStartGroupDm => 'Стварыць групавы чат';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Паказаць або схаваць замацаваныя паведамленні';

  @override
  String get keybindActionToggleInbox => 'Паказаць або схаваць уваходныя';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Пазначыць верхні канал ва ўваходных як прачытаны';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Пазначыць усе каналы ва ўваходных як прачытаныя';

  @override
  String get keybindActionToggleMemberList =>
      'Паказаць або схаваць спіс удзельнікаў або галасавы чат';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Адкрыць або закрыць панэль эмодзі';

  @override
  String get keybindActionToggleGifPicker => 'Адкрыць або закрыць панэль GIF';

  @override
  String get keybindActionToggleStickerPicker =>
      'Адкрыць або закрыць панэль стыкераў';

  @override
  String get keybindActionScrollChatUp => 'Пракруціць чат уверх';

  @override
  String get keybindActionScrollChatDown => 'Пракруціць чат уніз';

  @override
  String get keybindActionJumpOldestUnread =>
      'Перайсці да найстарэйшага непрачытанага паведамлення';

  @override
  String get keybindActionFocusComposer => 'Перавесці фокус на тэкставае поле';

  @override
  String get keybindActionUploadFile => 'Загрузіць файл';

  @override
  String get keybindActionCopyChannelLink => 'Скапіяваць спасылку на канал';

  @override
  String get keybindActionSendVoiceMessage =>
      'Адправіць галасавое паведамленне';

  @override
  String get keybindActionAnswerCall => 'Адказаць на ўваходны выклік';

  @override
  String get keybindActionDeclineCall => 'Адхіліць уваходны выклік';

  @override
  String get keybindActionStartDmCall =>
      'Пачаць выклік у асабістым або групавым чаце';

  @override
  String get keybindActionToggleSoundboard =>
      'Адкрыць або закрыць гукавую панэль';

  @override
  String get keybindActionToggleCompactCallView =>
      'Разгарнуць або згарнуць кампактны выгляд выкліку';

  @override
  String get keybindActionPushToTalkPriority => 'Рэжым рацыі (прыярытэт)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Прыярытэт галасавой актыўнасці';

  @override
  String get keybindActionOpenHelp => 'Адкрыць даведку';

  @override
  String get keybindActionSearchMessages => 'Пошук паведамленняў';

  @override
  String get keybindActionOpenContextMenu => 'Адкрыць кантэкстнае меню';

  @override
  String get keybindActionOpenSettings => 'Адкрыць налады';

  @override
  String get keybindActionOpenThemeStudio =>
      'Адкрыць асобнае акно Theme Studio';

  @override
  String get keybindActionZoomIn => 'Павялічыць';

  @override
  String get keybindActionZoomOut => 'Паменшыць';

  @override
  String get keybindActionZoomReset => 'Скінуць маштаб';

  @override
  String get clipboardPasteFailed =>
      'Не ўдалося ўставіць. Буфер абмену пусты або заблакіраваны для гэтай праграмы.';

  @override
  String get homeQuickActionDms => 'АЧ';

  @override
  String get assistantNeedsLogin => 'Спачатку адкрыйце Fluxer і ўвайдзіце.';

  @override
  String get assistantNotInVoice => 'Вы не ў выкліку.';

  @override
  String get assistantNotFound => 'Fluxer не ўдалося гэта знайсці.';

  @override
  String get assistantDmsDisabled =>
      'Асабістыя паведамленні адключаны на гэтым экзэмпляры.';

  @override
  String get assistantFailed => 'Fluxer не ўдалося гэта выканаць.';

  @override
  String get assistantOkMuted => 'Мікрафон выключаны.';

  @override
  String get assistantOkUnmuted => 'Мікрафон уключаны.';

  @override
  String get assistantOkLeftVoice => 'Вы выйшлі з галасавога канала.';

  @override
  String get assistantOkJoinedVoice => 'Падключэнне да галасавога канала.';

  @override
  String get assistantOkStartedCall => 'Пачынаецца выклік.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статус зменены на «$status».';
  }

  @override
  String get assistantOkOpened => 'Fluxer адкрываецца.';

  @override
  String get assistantOkMessageSent => 'Паведамленне адпраўлена.';

  @override
  String get assistantOkCustomStatusSet => 'Уласны статус абноўлены.';

  @override
  String get assistantOkCustomStatusCleared => 'Уласны статус ачышчаны.';

  @override
  String get guildNavbarAnnouncementChannel => 'Аб’ява';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публікуйце абнаўленні, на якія могуць падпісвацца іншыя суполкі';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал аб’яў';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал аб’яў';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Дазваляе іншым суполкам падпісвацца на гэты канал і атрымліваць копіі таго, што вы публікуеце.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle => 'Адключыць канал аб’яў?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'На гэты канал падпісана $count канала. Калі пераўтварыць яго ў тэкставы канал, гэтыя падпіскі будуць скасаваны.',
      many:
          'На гэты канал падпісана $count каналаў. Калі пераўтварыць яго ў тэкставы канал, гэтыя падпіскі будуць скасаваны.',
      few:
          'На гэты канал падпісаны $count каналы. Калі пераўтварыць яго ў тэкставы канал, гэтыя падпіскі будуць скасаваны.',
      one:
          'На гэты канал падпісаны $count канал. Калі пераўтварыць яго ў тэкставы канал, гэтыя падпіскі будуць скасаваны.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Калі пераўтварыць гэты канал у тэкставы, будуць прыбраны ўсе падпіскі каналаў на яго.';

  @override
  String get channelSettingsConvertChannel => 'Пераўтварыць';

  @override
  String get channelSettingsConvertFailed =>
      'Не ўдалося пераўтварыць гэты канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'На гэты канал яшчэ падпісаны іншыя каналы. Перш чым пераўтварыць яго, скасуйце гэтыя падпіскі.';

  @override
  String get channelMenuFollow => 'Падпісацца на канал';

  @override
  String get channelFollowTitle => 'Падпісацца на гэты канал';

  @override
  String get channelFollowBody =>
      'Выберыце, куды будуць трапляць яго апублікаваныя паведамленні. Адпісацца можна ў любы час: Налады суполкі → Вэб-хукі.';

  @override
  String get channelFollowCommunity => 'Суполка';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Гэта канал з узроставым абмежаваннем. Абнаўленні можна адпраўляць толькі ў каналы з узроставым абмежаваннем.';

  @override
  String get channelFollowContentWarning =>
      'У гэтага канала ёсць папярэджанне аб змесціве. Абнаўленні можна адпраўляць толькі ў каналы з папярэджаннем аб змесціве або ўзроставым абмежаваннем.';

  @override
  String get channelFollowHiddenHint =>
      'Суполкі і каналы, дзе вы не можаце кіраваць вэб-хукамі, схаваны.';

  @override
  String get channelFollowEmpty =>
      'Вы не можаце кіраваць вэб-хукамі ні ў адной суполцы. Папрасіце адміністратара падпісацца на гэты канал.';

  @override
  String get channelFollowSubmit => 'Падпісацца';

  @override
  String get channelFollowFailed => 'Не ўдалося падпісацца на гэты канал.';

  @override
  String get channelFollowSuccessTitle => 'Абнаўленні ўжо ў дарозе!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Паведамленні, апублікаваныя ў $sourceName, будуць з’яўляцца ў #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Зразумела!';

  @override
  String get channelFollowBarrier =>
      'Падпішыцеся, каб атрымліваць гэтыя аб’явы ў выбраны вамі канал.';

  @override
  String get channelHeaderFollow => 'Падпісацца на канал';

  @override
  String get chatMessagePublish => 'Апублікаваць';

  @override
  String get chatMessagePublished => 'Апублікавана';

  @override
  String get chatMessagePublishConfirmTitle => 'Апублікаваць паведамленне?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Копія будзе адпраўлена ва ўсе каналы, падпісаныя на гэты.';

  @override
  String get chatMessagePublishedToast => 'Паведамленне апублікавана';

  @override
  String get chatMessageAlreadyPublished =>
      'Гэта паведамленне ўжо апублікавана.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Не ўдалося апублікаваць гэта паведамленне';

  @override
  String get chatMessagePublishFailedBody =>
      'Нешта пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get chatMessagePublishLimitTitle => 'Не так хутка';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Апублікаваць зноў можна будзе праз $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Вы публікуеце занадта хутка. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get chatMessageDeletePublished =>
      'Таксама будуць выдалены копіі, адпраўленыя ў каналы, падпісаныя на гэты.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Рэдагаваць апублікаванае паведамленне?';

  @override
  String get chatMessageEditPublishedBody =>
      'Таксама будуць абноўлены копіі, адпраўленыя ў каналы, падпісаныя на гэты.';

  @override
  String get chatMessageEditPublishedSave => 'Захаваць';

  @override
  String get chatMessageEditLimitTitle => 'Не так хутка';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Рэдагаваць гэта апублікаванае паведамленне зноў можна будзе праз $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Вы рэдагуеце гэта апублікаванае паведамленне занадта хутка. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get chatMessageOriginalDeleted => '[Зыходнае паведамленне выдалена]';

  @override
  String get userTagCommunity => 'Суполка';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username падпісвае гэты канал на $source. Паведамленні, апублікаваныя там, будуць з’яўляцца тут.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username падпісвае гэты канал на $source.';
  }

  @override
  String get publishNudgeNotSent => 'Яшчэ не адпраўлена падпісчыкам.';

  @override
  String get publishNudgeHideForever => 'Больш не паказваць';

  @override
  String get publishNudgeDismiss => 'Закрыць';

  @override
  String get channelSettingsFollowedChannels => 'Каналы, на якія ёсць падпіска';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Каналы аб’яў, на якія падпісаны гэты канал. Каб больш не атрымліваць копіі, адпішыцеся.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Каналы аб’яў, на якія падпісаны каналы гэтай суполкі.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'З $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Абнаўленні прыпынены, бо канал-крыніца больш недаступны.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Адпісацца ад $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Гэты канал перастане атрымліваць копіі з таго канала аб’яў.';

  @override
  String get channelSettingsUnfollow => 'Адпісацца';

  @override
  String get crosspostCommunityTitle => 'Суполка';

  @override
  String get crosspostGoToCommunity => 'Перайсці ў суполку';

  @override
  String get crosspostJoinCommunity => 'Далучыцца да суполкі';

  @override
  String get crosspostSourceFailed =>
      'Не ўдалося загрузіць гэту суполку. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String crosspostMembers(int count) {
    return 'Удзельнікаў: $count';
  }

  @override
  String crosspostOnline(int count) {
    return '$count у сетцы';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвіліны',
      many: '$count хвілін',
      few: '$count хвіліны',
      one: '$count хвіліна',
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
  String get channelUnsupportedTitle => 'Тып канала не падтрымліваецца';

  @override
  String get channelUnsupportedBody =>
      'Гэта версія праграмы не падтрымлівае такі тып канала.';

  @override
  String get channelDetailsUnsupportedChannel => 'Канал не падтрымліваецца';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Допісы, упарадкаваныя па тэмах і тэгах';

  @override
  String get forumChannelTypeMedia => 'Медыя';

  @override
  String get forumChannelTypeMediaDescription =>
      'Допісы, пабудаваныя вакол выяў і відэа';

  @override
  String get forumNewPost => 'Новы допіс';

  @override
  String get forumNewMediaPost => 'Новы медыядопіс';

  @override
  String get forumSearchPosts => 'Шукаць допісы';

  @override
  String get forumViewOptions => 'Сартаванне і выгляд';

  @override
  String get forumSearchIndexing =>
      'Пошук для гэтай суполкі яшчэ рыхтуецца. Допісы з’явяцца тут, як толькі ён будзе гатовы.';

  @override
  String get forumNoPosts => 'Пакуль няма допісаў';

  @override
  String get forumNoPostsHint => 'Пачніце размову тут першымі.';

  @override
  String get forumNoSearchResults =>
      'Няма допісаў, якія адпавядаюць вашаму пошуку';

  @override
  String get forumNoSearchResultsHint =>
      'Паспрабуйце іншыя словы або ачысціце фільтр тэгаў.';

  @override
  String get forumCreateFirstPost => 'Стварыце першы допіс';

  @override
  String get forumOlderPosts => 'Старэйшыя допісы';

  @override
  String get forumPostsLoadFailed => 'Не ўдалося загрузіць допісы.';

  @override
  String get forumRetry => 'Паспрабаваць яшчэ раз';

  @override
  String get forumPostPinned => 'Замацавана';

  @override
  String get forumPostLocked => 'Заблакіравана';

  @override
  String get forumPostArchived => 'У архіве';

  @override
  String get forumPostNewBadge => 'Новы';

  @override
  String get forumPostStarterDeleted => 'Зыходнае паведамленне выдалена.';

  @override
  String get forumPostBlockedAuthor =>
      'Допіс ад карыстальніка, якога вы заблакіравалі';

  @override
  String get threadBlockedAuthor =>
      'Галіна ад карыстальніка, якога вы заблакіравалі';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новага паведамлення',
      many: '$count новых паведамленняў',
      few: '$count новыя паведамленні',
      one: '$count новае паведамленне',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новага',
      many: '$count новых',
      few: '$count новыя',
      one: '$count новае',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Новае';

  @override
  String get forumPostHasNewMessages => 'Новыя паведамленні';

  @override
  String get forumPostReact => 'Дадаць прадвызначаную рэакцыю';

  @override
  String get forumOpenPost => 'Адкрыць допіс';

  @override
  String get forumEditTags => 'Рэдагаваць тэгі';

  @override
  String get forumSaveTags => 'Захаваць тэгі';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выберыце не больш за $count цэтліка.',
      many: 'Выберыце не больш за $count цэтлікаў.',
      few: 'Выберыце не больш за $count цэтлікі.',
      one: 'Выберыце не больш за $count цэтлік.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Замацаваць допіс';

  @override
  String get forumUnpinPost => 'Адмацаваць допіс';

  @override
  String get forumMarkPostRead => 'Пазначыць як прачытанае';

  @override
  String get forumReportPost => 'Паскардзіцца на допіс';

  @override
  String get forumCopyPostLink => 'Скапіяваць спасылку';

  @override
  String get forumPostGuidelines => 'Правілы допісаў';

  @override
  String get forumGuidelinesPlaceholder =>
      'Раскажыце, што тут публікаваць і як гэта рабіць.';

  @override
  String get forumPostTitle => 'Назва';

  @override
  String get forumPostMessage => 'Паведамленне';

  @override
  String get forumPostMessagePlaceholder =>
      'Напішыце першае паведамленне свайго допісу';

  @override
  String get forumPostMediaPlaceholder => 'Дадайце подпіс';

  @override
  String get forumPostTags => 'Тэгі';

  @override
  String get forumPostTagsRequired => 'Тэгі (абавязкова)';

  @override
  String get forumPostAddMedia => 'Дадаць медыя';

  @override
  String get forumPostAddFile => 'Дадаць файл';

  @override
  String get forumPostRemoveAttachment => 'Прыбраць далучэнне';

  @override
  String get forumPostSubmit => 'Апублікаваць';

  @override
  String get forumPostTitleRequired => 'Дайце свайму допісу назву.';

  @override
  String get forumPostMediaRequired =>
      'Каб апублікаваць тут, дадайце хаця б адну выяву або відэа.';

  @override
  String get forumPostContentRequired =>
      'Напішыце паведамленне або дадайце файл.';

  @override
  String get forumSortLatestActivity => 'Нядаўна актыўныя';

  @override
  String get forumSortCreationTime => 'Дата публікацыі';

  @override
  String get forumLayoutList => 'Спіс';

  @override
  String get forumLayoutGallery => 'Галерэя';

  @override
  String get forumNewPostsUnread => 'Пазначаць новыя допісы як непрачытаныя';

  @override
  String get forumNewPostsUnreadDescription =>
      'Пазначаць гэты канал як непрачытаны, калі хтосьці стварае допіс.';

  @override
  String get forumPostSlowmode => 'Павольны рэжым для допісаў';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Інтэрвал паміж стварэннем допісаў. Удзельнікі з дазволам «$bypassSlowmodePermissionLabel» могуць яго абыходзіць.';
  }

  @override
  String get forumMessageSlowmode => 'Павольны рэжым паведамленняў у допісах';

  @override
  String get forumMessageSlowmodeDescription =>
      'Павольны рэжым для паведамленняў у новых допісах.';

  @override
  String get forumDefaultAutoArchive => 'Хаваць пасля бяздзейнасці';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Новыя допісы архівуюцца пасля такога перыяду без актыўнасці.';

  @override
  String get forumDefaultReaction => 'Прадвызначаная рэакцыя';

  @override
  String get forumSetDefaultReaction => 'Выбраць эмодзі';

  @override
  String get forumChangeDefaultReaction => 'Змяніць';

  @override
  String get forumRemoveDefaultReaction => 'Прыбраць';

  @override
  String get forumDefaultSortOrder => 'Прадвызначаны парадак сартавання';

  @override
  String get forumDefaultLayout => 'Прадвызначаны макет';

  @override
  String get forumTagMatchSetting => 'Фільтр па тэгах';

  @override
  String get forumTagMatchSome => 'Супадае з любым выбраным тэгам';

  @override
  String get forumTagMatchAll => 'Супадае з усімі выбранымі тэгамі';

  @override
  String get forumRequireTag => 'Патрабаваць тэгі';

  @override
  String get forumRequireTagDescription =>
      'Пры стварэнні допісу трэба выбраць хаця б адзін тэг.';

  @override
  String get forumHideMediaDownloads => 'Хаваць параметры спампоўкі медыя';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Схаваць спампоўку, адкрыццё ў браўзеры і капіяванне спасылкі для выяў і відэа ў допісах.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Тэгі ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Тэгі дапамагаюць знаходзіць і фільтраваць допісы. Мадэраваныя тэгі могуць ставіць толькі мадэратары.';

  @override
  String get forumCreateTag => 'Стварыць тэг';

  @override
  String get forumEditTag => 'Рэдагаваць тэг';

  @override
  String get forumSaveTag => 'Захаваць тэг';

  @override
  String get forumDeleteTag => 'Выдаліць тэг';

  @override
  String get forumTagName => 'Назва тэга';

  @override
  String get forumTagEmoji => 'Эмодзі';

  @override
  String get forumTagRemoveEmoji => 'Прыбраць эмодзі';

  @override
  String get forumTagModerated => 'Ставіць могуць толькі мадэратары';

  @override
  String get forumTagModeratedDescription =>
      'Ставіць і прыбіраць гэты тэг могуць толькі ўдзельнікі, якія могуць кіраваць галінамі.';

  @override
  String get forumTagModeratedBadge => 'Мадэраваны';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Апублікаваць зноў можна будзе праз $seconds секунды.',
      many: 'Апублікаваць зноў можна будзе праз $seconds секунд.',
      few: 'Апублікаваць зноў можна будзе праз $seconds секунды.',
      one: 'Апублікаваць зноў можна будзе праз $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Пачаць у рэжыме P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аўдыя і відэа перадаюцца напрамую паміж удзельнікамі з меншай затрымкай. Іншыя ўдзельнікі бачаць ваш IP-адрас. Удзельнічаць могуць да $maxParticipants чалавек. Хто не можа падключыцца напрамую, не зможа ўдзельнічаць, пакуль хтосьці не пераключыць выклік на стандартны.';
  }

  @override
  String get voiceP2pStartConfirm => 'Пачаць у рэжыме P2P';

  @override
  String get voiceP2pStartStandard => 'Пачаць звычайны выклік';

  @override
  String get voiceP2pJoinTitle => 'Далучыцца да P2P-выкліку?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Гэты выклік злучае ўдзельнікаў напрамую. Іншыя ўдзельнікі бачаць ваш IP-адрас. Удзельнічаць могуць да $maxParticipants чалавек. Калі вы не можаце падключыцца напрамую, вы не зможаце ўдзельнічаць, пакуль хтосьці не пераключыць выклік на стандартны.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'У гэтым канале дазволены толькі P2P-выклікі. Удзельнікі злучаюцца напрамую і бачаць ваш IP-адрас. Удзельнічаць могуць да $maxParticipants чалавек. Калі вы не можаце падключыцца напрамую, вы не зможаце ўдзельнічаць.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Далучыцца';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Больш не пытаць, заўсёды згаджацца';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Заўсёды пагаджацца далучацца да P2P-выклікаў';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Далучацца да P2P-выклікаў без пацвярджэння. Іншыя ўдзельнікі бачаць ваш IP-адрас.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Прамое злучэнне. Медыя шыфруюцца паміж удзельнікамі.';

  @override
  String get voiceP2pSwitchToStandard => 'Перайсці на звычайны выклік';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Усе ўдзельнікі выкліку пяройдуць на стандартны выклік праз сервер.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не ўдалося ўсталяваць прамое злучэнне. Выйдзіце з выкліку або пераключыце ўсіх на стандартны выклік.';

  @override
  String get voiceP2pUnavailableError => 'P2P-выклікі цяпер недаступныя.';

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
      'Гэта P2P-выклік, і каб далучыцца, патрэбна ваша згода.';

  @override
  String get voiceChannelFullError => 'Гэты выклік запоўнены.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'У P2P-выкліках дэманстрацыя экрана з гэтай прылады недаступная.';

  @override
  String get channelMenuJoinP2p => 'Пачаць P2P-выклік';

  @override
  String get channelSettingsRtcP2pLabel => 'Толькі P2P-выклікі';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Удзельнікі злучаюцца напрамую і бачаць IP-адрасы адно аднаго. Перад далучэннем кожны павінен даць згоду. Удзельнічаць могуць да $maxParticipants чалавек.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не ўдаецца злучыцца напрамую з $name';
  }

  @override
  String get favoritesRenameCategory => 'Перайменаваць катэгорыю';

  @override
  String get friendAcceptFailedTitle => 'Не ўдалося прыняць запыт у сябры';

  @override
  String get friendAcceptUnavailable =>
      'Гэты запыт у сябры больш недаступны. Абнавіце старонку і паспрабуйце яшчэ раз.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завяршыце рэгістрацыю, каб прымаць запыты ў сябры.';

  @override
  String get friendAcceptFailedMessage =>
      'Не ўдалося прыняць запыт у сябры. Паспрабуйце яшчэ раз.';

  @override
  String get friendCancelFailedTitle => 'Не ўдалося скасаваць запыт у сябры';

  @override
  String get friendIgnoreFailedTitle =>
      'Не ўдалося праігнараваць запыт у сябры';

  @override
  String get friendIgnoreFailedMessage =>
      'Не ўдалося праігнараваць запыт у сябры. Паспрабуйце яшчэ раз.';

  @override
  String get friendRemoveFailedTitle => 'Не ўдалося выдаліць з сяброў';

  @override
  String get friendRemoveFailedMessage =>
      'Не ўдалося выдаліць гэтага сябра. Паспрабуйце яшчэ раз.';

  @override
  String get userBlockFailedTitle => 'Не ўдалося заблакіраваць карыстальніка';

  @override
  String get userBlockSystemAccount =>
      'Гэты ўліковы запіс нельга заблакіраваць.';

  @override
  String get userBlockFailedMessage =>
      'Не ўдалося заблакіраваць гэтага карыстальніка. Паспрабуйце яшчэ раз.';

  @override
  String get userUnblockFailedTitle =>
      'Не ўдалося разблакіраваць карыстальніка';

  @override
  String get userUnblockFailedMessage =>
      'Не ўдалося разблакіраваць гэтага карыстальніка. Паспрабуйце яшчэ раз.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Скасаваць запыт у сябры для $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Штосьці пайшло не так';

  @override
  String get errorUnexpectedTryAgain =>
      'Адбылася нечаканая памылка. Паспрабуйце яшчэ раз.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Патрэбна двухфактарная аўтэнтыфікацыя';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Гэта суполка патрабуе двухфактарнай аўтэнтыфікацыі для дзеянняў мадэрацыі. Каб працягнуць, наладзьце 2FA для свайго ўліковага запісу.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Наладзіць 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Не ўдалося абнавіць ролі гэтага ўдзельніка. Паспрабуйце яшчэ раз.';

  @override
  String get errorMessagingPausedTitle => 'Адпраўка паведамленняў прыпынена';

  @override
  String get errorMessagingPausedMessage =>
      'Адпраўка паведамленняў у вашым уліковым запісе прыпынена. Праверце электронную пошту: каб працягнуць, трэба зрабіць адзін хуткі крок.';

  @override
  String get errorFeatureDisabledTitle => 'Функцыя часова адключана';

  @override
  String get errorFeatureDisabledMessage =>
      'Гэта функцыя прыпынена. Паспрабуйце пазней.';

  @override
  String get dmErrorStartConversationTitle => 'Не ўдалося пачаць гэту размову';

  @override
  String get dmErrorCannotMessageMessage =>
      'Магчыма, гэты чалавек не прымае ад вас паведамленні або ў вас больш няма агульнай суполкі.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Гэтага карыстальніка больш не існуе. Абнавіце старонку і паспрабуйце яшчэ раз.';

  @override
  String get dmErrorClaimMessage =>
      'Каб пачаць асабістую перапіску, трэба замацаваць за сабой уліковы запіс.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Каб пачаць асабісты чат, пацвердзіце адрас электроннай пошты.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'У гэтай групе занадта шмат людзей';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Вы дадалі больш людзей, чым дазваляе групавы чат. Выдаліце некалькі і паспрабуйце яшчэ раз.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Вы дасягнулі ліміту групавых чатаў';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'У вас або ў кагосьці з тых, каго вы дадаяце, ужо адкрыта максімальная колькасць групавых чатаў. Пакіньце адзін і паспрабуйце яшчэ раз.';

  @override
  String get groupDmAddFailedTitle => 'Не ўдалося дадаць у групу';

  @override
  String get groupDmInviteFailedTitle =>
      'Не ўдалося стварыць спасылку-запрашэнне';

  @override
  String get dmCloseFailedTitle => 'Не ўдалося закрыць асабісты чат';

  @override
  String get groupDmLeaveFailedTitle => 'Не ўдалося пакінуць групу';

  @override
  String get inviteJoinFailedTitle => 'Не ўдалося далучыцца да суполкі';

  @override
  String get inviteErrorPausedMessage =>
      'Адміністратары прыпынілі запрашэнні, таму цяпер далучыцца нельга.';

  @override
  String get inviteErrorAtCapacityTitle => 'Суполка запоўнена';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Суполка дасягнула максімальнай колькасці ўдзельнікаў і цяпер не прымае новых.';

  @override
  String get inviteErrorPresenceTitle => 'Патрэбна падключэнне да шлюза';

  @override
  String get inviteErrorPresenceMessage =>
      'Для часовых запрашэнняў патрэбна актыўнае злучэнне. Праверце яго і паспрабуйце яшчэ раз.';

  @override
  String get inviteErrorBannedTitle => 'У вас бан';

  @override
  String get inviteErrorBannedMessage =>
      'У гэтай суполцы ў вас бан, таму далучыцца нельга.';

  @override
  String get inviteErrorIpBannedTitle => 'Ваш IP-адрас забанены';

  @override
  String get inviteErrorIpBannedMessage =>
      'Ваш IP-адрас забанены ў гэтай суполцы, і вы не можаце далучыцца.';

  @override
  String get inviteErrorClaimTitle => 'Патрэбна пацвярджэнне ўліковага запісу';

  @override
  String get inviteErrorClaimMessage =>
      'Спачатку дадайце да ўліковага запісу электронную пошту і пароль.';

  @override
  String get leaveCommunityFailedTitle => 'Не ўдалося пакінуць суполку';

  @override
  String get leaveCommunityFailedMessage =>
      'Зараз не ўдалося выйсці. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get chatSendFailedTitle => 'Ваша паведамленне не адпраўлена';

  @override
  String get chatSendFailedMessage =>
      'Паспрабуйце адправіць паведамленне яшчэ раз.';

  @override
  String get chatSendTooQuickTitle =>
      'Вы адпраўляеце паведамленні занадта хутка';

  @override
  String get chatRateLimitedMessage =>
      'Не так хутка: пачакайце крыху, перш чым паспрабаваць зноў.';

  @override
  String get chatMatureContentTitle => 'Змесціва для дарослых забаронена';

  @override
  String get chatMatureContentGuildMessage =>
      'Гэты канал не пазначаны як канал са змесцівам для дарослых. Змесціва для дарослых можна адпраўляць толькі ў такія каналы. Калі трэба, папрасіце мадэратара змяніць наладу канала.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Вы або ваш суразмоўца вырашылі блакіраваць адчувальныя медыя ў асабістых паведамленнях. Кожны з вас можа змяніць гэта ў раздзеле $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Гэта група не пазначана як група са змесцівам для дарослых. Уладальнік групы можа ўключыць «Змесціва для дарослых» у наладах групы, калі ўсім удзельнікам 18 гадоў або больш.';

  @override
  String get chatFileTooLargeTitle => 'Файл занадта вялікі';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Адзін або некалькі файлаў, якія вы спрабуеце загрузіць, перавышаюць максімальны памер $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Ого, гэта цяжка';

  @override
  String get chatReactionsHeavyMessage =>
      'Гэта вельмі «цяжкае» паведамленне. Каб дадаць новыя рэакцыі, спачатку трэба прыбраць некаторыя.';

  @override
  String get chatReactionTimedOut =>
      'Пакуль у вас тайм-аўт, дадаваць новыя рэакцыі нельга.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлаў',
      few: '$count файлы',
      one: '$count файл',
    );
    return 'За адзін раз можна загрузіць не больш за $_temp0. Паспрабуйце яшчэ раз з меншай колькасцю файлаў.';
  }

  @override
  String get chatEditTooQuickTitle => 'Вы рэдагуеце паведамленні занадта хутка';

  @override
  String get chatEditFailedMessage =>
      'Паспрабуйце адрэдагаваць паведамленне яшчэ раз.';

  @override
  String get chatDeleteTooQuickTitle =>
      'Вы выдаляеце паведамленні занадта хутка';

  @override
  String get chatDeleteTooQuickMessage =>
      'Пачакайце крыху, перш чым выдаляць іншыя паведамленні.';

  @override
  String get chatDeleteFailedTitle => 'Не ўдалося выдаліць паведамленне';

  @override
  String get chatDeleteFailedMessage =>
      'Паспрабуйце выдаліць гэта паведамленне яшчэ раз.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Не ўдалося выдаліць далучэнне';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Паспрабуйце выдаліць гэта далучэнне яшчэ раз.';

  @override
  String get chatAltTextFailedTitle =>
      'Не ўдалося абнавіць альтэрнатыўны тэкст';

  @override
  String get chatAltTextUnknownMessage => 'Гэтага паведамлення больш няма.';

  @override
  String get chatAltTextNoPermission =>
      'Вы не можаце рэдагаваць гэта паведамленне.';

  @override
  String get chatAltTextUnavailable =>
      'Рэдагаванне часова недаступнае. Паспрабуйце пазней.';

  @override
  String get chatAltTextFailedMessage =>
      'Не ўдалося абнавіць альтэрнатыўны тэкст. Паспрабуйце яшчэ раз.';

  @override
  String get chatPinFailedTitle => 'Не ўдалося замацаваць паведамленне';

  @override
  String get chatUnpinFailedTitle => 'Не ўдалося адмацаваць паведамленне';

  @override
  String get chatPinFailedMessage =>
      'Штосьці пайшло не так. Паспрабуйце пазней.';

  @override
  String get chatPinBlockedMessage =>
      'Зараз вы не можаце ўзаемадзейнічаць з гэтым карыстальнікам.';

  @override
  String get bookmarkLimitTitle => 'Дасягнуты ліміт закладак';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закладкі',
      many: '$count закладак',
      few: '$count закладкі',
      one: '$count закладка',
    );
    return 'У вас ужо $_temp0. Выдаліце адну, каб дадаць новую.';
  }

  @override
  String get errorContentBlockedTitle => 'Змесціва заблакіравана';

  @override
  String get errorContentBlockedMessage =>
      'Ваша дзеянне не выканана, бо яго пазначылі нашы сістэмы бяспекі. Калі вы лічыце, што гэта памылка, звярніцеся ў службу падтрымкі.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Ваша дзеянне не выканана, бо яго пазначылі нашы сістэмы бяспекі. Калі вы лічыце, што гэта памылка, звярніцеся да адміністратараў гэтага экзэмпляра.';

  @override
  String get channelDeletedToast => 'Канал выдалены';

  @override
  String get categoryDeletedToast => 'Катэгорыя выдалена';

  @override
  String get channelDeleteNoPermissionTitle => 'Вы не можаце гэта выдаліць';

  @override
  String get channelDeleteNoPermissionChannel =>
      'У вас няма дазволу выдаляць гэты канал.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'У вас няма дазволу выдаляць гэту катэгорыю.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Ужо выдалена';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Гэтага канала больш няма. Магчыма, яго ўжо выдалілі.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Гэтай катэгорыі больш няма. Магчыма, яе ўжо выдалілі.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Не ўдалося выдаліць гэты канал';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Не ўдалося выдаліць гэту катэгорыю';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Не ўдалося абнавіць дазволы канала';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Не ўдалося захаваць налады канала';

  @override
  String get emojiSlotsFullTitle => 'Няма вольных месцаў для эмодзі';

  @override
  String get stickerSlotsFullTitle => 'Няма вольных месцаў для стыкераў';

  @override
  String get emojiSomeFailedMessage =>
      'Праверце гэтыя файлы і паспрабуйце яшчэ раз з меншымі або прасцейшымі выявамі.';

  @override
  String get emojiNameInvalidCharacters =>
      'Назвы эмодзі могуць змяшчаць толькі літары, лічбы і знакі падкрэслівання.';

  @override
  String get emojiErrorGoneTitle => 'Гэтага эмодзі больш няма';

  @override
  String get emojiRenameGoneMessage =>
      'Магчыма, яго выдалілі. Назва вернута да ранейшай.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Вы не можаце перайменаваць гэта эмодзі';

  @override
  String get emojiRenameNoPermissionMessage =>
      'У вас няма дазволу пераймяноўваць гэта эмодзі. Назва вернута да ранейшай.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Пачакайце крыху і паспрабуйце перайменаваць яшчэ раз.';

  @override
  String get emojiRenameFailedMessage =>
      'Назва вернута да ранейшай. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get emojiDeleteGoneMessage => 'Падобна, яго ўжо выдалілі.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Вы не можаце выдаліць гэта эмодзі';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'У вас няма дазволу выдаляць гэта эмодзі.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Пачакайце крыху і паспрабуйце выдаліць яшчэ раз.';

  @override
  String get stickerTooLargeTitle => 'Стыкер занадта вялікі';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Сэрвіс загрузкі адхіліў гэты стыкер як большы за $maxSize. Паспрабуйце меншы файл, прасцейшую выяву або карацейшую анімацыю.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Пры падрыхтоўцы гэтага стыкера штосьці пайшло не так. Паспрабуйце іншы файл або паўтарыце спробу праз хвіліну.';

  @override
  String get stickerUpdateFailedTitle => 'Не ўдалося абнавіць гэты стыкер';

  @override
  String get moderationTimeoutFailed =>
      'Не ўдалося даць удзельніку тайм-аўт. Паспрабуйце яшчэ раз.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Не ўдалося зняць тайм-аўт. Паспрабуйце яшчэ раз.';

  @override
  String get moderationKickFailed =>
      'Не ўдалося выгнаць удзельніка. Паспрабуйце яшчэ раз.';

  @override
  String get moderationBanFailed =>
      'Не ўдалося забаніць удзельніка. Паспрабуйце яшчэ раз.';

  @override
  String get transferOwnershipFailedTitle =>
      'Не ўдалося перадаць правы ўладальніка';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Зараз не ўдалося перадаць правы ўладальніка карыстальніку $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Не ўдалося зняць бан';

  @override
  String get voiceModerationNoPermissionTitle => 'Вы не можаце гэтага зрабіць';

  @override
  String get voiceModerationNoPermissionMessage =>
      'У вас няма дазволу рабіць гэта з гэтым удзельнікам.';

  @override
  String get voiceModerationLeftTitle => 'Удзельніка ўжо няма ў выкліку';

  @override
  String get voiceModerationLeftMessage =>
      'Гэты ўдзельнік больш не падключаны да галасавога канала.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Удзельнік не знойдзены';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Гэтага ўдзельніка больш няма ў суполцы. Абнавіце старонку і паспрабуйце яшчэ раз.';

  @override
  String get voiceJoinTimedOut => 'Пакуль у вас тайм-аўт, далучацца нельга.';

  @override
  String get voiceJoinClaimAccount =>
      'Каб далучыцца да гэтага галасавога канала, замацуйце за сабой уліковы запіс.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Каб пачынаць асабістыя выклікі або далучацца да іх, замацуйце за сабой уліковы запіс.';

  @override
  String get voiceJoinUserLimit =>
      'Гэты галасавы канал дасягнуў ліміту карыстальнікаў. Паспрабуйце пазней або далучыцеся да іншага канала.';

  @override
  String get voiceJoinConnectionLimit =>
      'Вы дасягнулі ліміту падключэнняў да гэтага галасавога канала.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Гэты галасавы канал больш недаступны.';

  @override
  String get avatarUploadFailedTitle => 'Не ўдалося загрузіць аватар';

  @override
  String get bannerUploadFailedTitle => 'Не ўдалося загрузіць банер';

  @override
  String get animatedImageUseStatic => 'Загрузіце замест яе статычную выяву.';

  @override
  String get passkeyDeleteFailedTitle => 'Не ўдалося выдаліць ключ доступу';

  @override
  String get premiumPaymentsUnavailableTitle => 'Плацяжы недаступныя';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Плацяжы часова недаступныя. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get premiumNoSubscriptionTitle => 'Няма актыўнай падпіскі';

  @override
  String get premiumNoSubscriptionMessage =>
      'На гэтым уліковым запісе не знойдзена актыўнай падпіскі. Абнавіце старонку і паспрабуйце яшчэ раз.';

  @override
  String get premiumAlreadyCancelingTitle => 'Скасаванне ўжо запланавана';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Скасаванне вашай падпіскі ўжо запланавана на канец плацежнага перыяду.';

  @override
  String get premiumNotCancelingTitle => 'Скасаванне падпіскі не запланавана';

  @override
  String get premiumNotCancelingMessage =>
      'Скасаванне вашай падпіскі не запланавана, таму аднаўляць няма чаго.';

  @override
  String get premiumCancelFailedTitle => 'Не ўдалося скасаваць падпіску';

  @override
  String get premiumCancelFailedMessage =>
      'Пры скасаванні падпіскі штосьці пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get premiumReactivateFailedTitle => 'Не ўдалося аднавіць падпіску';

  @override
  String get premiumReactivateFailedMessage =>
      'Пры аднаўленні падпіскі штосьці пайшло не так. Паспрабуйце яшчэ раз праз хвіліну.';

  @override
  String get premiumRefundConfirmTitle => 'Вярнуць грошы за апошнюю пакупку?';

  @override
  String get premiumRefundConfirmBody =>
      'Грошы за ваш апошні рахунак будуць вернуты, а звязаная з ім падпіска — скасавана. Наступныя 30 дзён вярнуць грошы самастойна яшчэ раз будзе нельга.';

  @override
  String get premiumRefundConfirm => 'Вярнуць грошы за пакупку';

  @override
  String get premiumRefundIssuedToast =>
      'Вяртанне грошай аформлена. Грошы могуць паступіць на працягу некалькіх рабочых дзён.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Тэрмін вяртання грошай мінуў';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Ваша апошняя пакупка ўжо па-за тэрмінам вяртання грошай. Па пытаннях аплаты звяртайцеся ў службу падтрымкі.';

  @override
  String get premiumRefundCooldownTitle => 'Вы нядаўна ўжо вярталі грошы';

  @override
  String get premiumRefundCooldownMessage =>
      'Вы ўжо нядаўна самастойна вярталі грошы. Зноў вярнуць грошы можна будзе пасля перыяду чакання.';

  @override
  String get premiumRefundNothingTitle => 'Няма чаго вяртаць';

  @override
  String get premiumRefundNothingMessage =>
      'На гэтым уліковым запісе не знойдзена нядаўняй пакупкі, за якую можна вярнуць грошы.';

  @override
  String get premiumRefundFailedTitle =>
      'Не ўдалося вярнуць грошы за гэту пакупку';

  @override
  String get premiumRefundFailedMessage =>
      'Пры вяртанні грошай штосьці пайшло не так. Калі гэта паўтараецца, звярніцеся ў службу падтрымкі.';

  @override
  String get premiumVerifyEmailTitle =>
      'Спачатку пацвердзіце электронную пошту';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Каб купіць $productName, пацвердзіце адрас электроннай пошты.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Афармленне заказу недаступнае';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Афармленне заказу для гэтага ўліковага запісу заблакіравана. Калі патрэбна дапамога, напішыце на $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Афармленне заказу для гэтага ўліковага запісу заблакіравана.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Не ўдаецца падключыцца да $domain. Праверце злучэнне з інтэрнэтам і паспрабуйце яшчэ раз.';
  }

  @override
  String get appLockSettingTitle => 'Блакіроўка праграмы';

  @override
  String get appLockConfigure => 'Наладзіць';

  @override
  String get appLockSettingDescription =>
      'Fluxer будзе пытацца ваш PIN-код, калі праграма прабудзе ў фоне выбраны вамі час. Блакіроўка дзейнічае для ўсіх уліковых запісаў на гэтай прыладзе.';

  @override
  String get appLockTimeoutLabel => 'Блакіраваць праз';

  @override
  String get appLockTimeoutImmediately => 'Адразу';

  @override
  String get appLockTimeoutThirtySeconds => '30 секунд';

  @override
  String get appLockTimeoutOneMinute => '1 хвіліна';

  @override
  String get appLockTimeoutFiveMinutes => '5 хвілін';

  @override
  String get appLockTimeoutFifteenMinutes => '15 хвілін';

  @override
  String get appLockTimeoutOneHour => '1 гадзіна';

  @override
  String get appLockTurnOff => 'Выключыць блакіроўку праграмы';

  @override
  String get appLockTurnOffConfirmTitle => 'Выключыць блакіроўку праграмы?';

  @override
  String get appLockTurnOffConfirmBody =>
      'Fluxer будзе адкрывацца без PIN-кода.';

  @override
  String get appLockEnterCurrentPinTitle => 'Увядзіце PIN-код';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Каб працягнуць, увядзіце цяперашні PIN-код (колькасць лічбаў: $digits).';
  }

  @override
  String get appLockSetPinTitle => 'Задайце PIN-код';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Прыдумайце PIN-код з такой колькасці лічбаў: $digits.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Увядзіце PIN-код яшчэ раз для пацвярджэння';

  @override
  String get appLockPinMismatch =>
      'PIN-коды не супадаюць. Паспрабуйце яшчэ раз.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Занадта шмат спроб. Пачакайце, перш чым паспрабаваць зноў.';

  @override
  String get appLockUnlockTitle => 'Разблакіраваць Fluxer';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Увядзіце PIN-код (колькасць лічбаў: $digits)';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Занадта шмат спроб. Паспрабуйце яшчэ раз праз $time.';
  }

  @override
  String get appLockWrongPin => 'Няправільны PIN-код';

  @override
  String get appLockForgotPin => 'Забылі PIN-код? Выйдзіце';

  @override
  String get appLockSignOutConfirmTitle =>
      'Выйсці і выключыць блакіроўку праграмы?';

  @override
  String get appLockSignOutConfirmBody =>
      'З усіх уліковых запісаў на гэтай прыладзе будзе выкананы выхад, а блакіроўка праграмы будзе выключана.';

  @override
  String get appLockBiometricReason => 'Разблакіраваць Fluxer';

  @override
  String get appLockPinFieldLabel => 'PIN-код';

  @override
  String get appLockBiometricFailed => 'Не супала. Паспрабуйце яшчэ раз.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'распазнаванне твару';

  @override
  String get appLockBiometricFingerprint => 'адбітак пальца';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'біяметрычныя даныя';

  @override
  String appLockUseBiometric(String method) {
    return 'Скарыстаць $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Скарыстайце $method або ўвядзіце PIN-код';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Разблакіраваць праз $method';
  }

  @override
  String get appLockSetPinButton => 'Задаць PIN-код';

  @override
  String get appLockChangePinButton => 'Змяніць PIN-код';

  @override
  String get appLockRowDescription => 'Патрабаваць PIN-код для адкрыцця Fluxer';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'Уключана. Блакіруецца пасля $duration у фоне.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'Уключана. Блакіруецца адразу, як толькі вы выходзіце з Fluxer.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Патрабаваць PIN-код або $method для адкрыцця Fluxer';
  }

  @override
  String get appLockBiometricSwitchHint => 'PIN-код таксама працуе';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first або $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Скапіяваць галасавую дыягностыку';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Падзяліцеся з распрацоўшчыкамі, каб дапамагчы выправіць праблемы з выклікамі';

  @override
  String get voiceDiagnosticsCopied =>
      'Дыягностыка галасавой сувязі скапіявана ў буфер абмену';

  @override
  String get voiceDiagnosticsInCallHint => 'У выкліку';

  @override
  String get oxygenUpdateAvailable => 'Ёсць абнаўленне';

  @override
  String get oxygenUpdating => 'Абнаўленне…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Абнаўленне… $percent%';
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
    return 'Паказаць $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Схаваць $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Непрачытаныя паведамленні: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Адкрыць налады';

  @override
  String get desktopTrayStatus => 'Статус';

  @override
  String get desktopTrayAccounts => 'Уліковыя запісы';

  @override
  String get desktopTrayMuteMic => 'Выключыць мікрафон';

  @override
  String get desktopTrayUnmuteMic => 'Уключыць мікрафон';

  @override
  String get desktopTrayDeafen => 'Выключыць гук';

  @override
  String get desktopTrayUndeafen => 'Уключыць гук';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Адключыцца ад $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Адключыцца ад галасавога канала';

  @override
  String get desktopTrayCheckForUpdates => 'Праверыць абнаўленні';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Абнавіць $productName зараз';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Скапіяваць звесткі пра зборку';

  @override
  String desktopTrayRestart(String productName) {
    return 'Перазапусціць $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Выйсці з $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Камп’ютар';

  @override
  String get desktopSettingsWindowSectionTitle => 'Акно настольнай праграмы';

  @override
  String get desktopSettingsShowTrayIcon => 'Паказваць значок у сістэмным трэі';

  @override
  String get desktopSettingsShowMenuBarIcon => 'Паказваць значок у радку меню';

  @override
  String get desktopSettingsMinimizeToTray => 'Згортваць у трэй';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Згортваць у радок меню';

  @override
  String get desktopSettingsCloseToTray => 'Закрываць у трэй';

  @override
  String get desktopSettingsCloseToMenuBar => 'Закрываць у радок меню';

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
  String get composerPlusCustomize => 'Дапасаваць';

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
