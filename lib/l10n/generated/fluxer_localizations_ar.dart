// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class FluxerLocalizationsAr extends FluxerLocalizations {
  FluxerLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get chatJumpToPresent => 'الانتقال إلى أحدث الرسائل';

  @override
  String get chatViewingOlderMessages => 'أنت تشاهد رسائل أقدم';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'الانتقال إلى أول رسالة غير مقروءة';

  @override
  String get chatNewMessagesBarMarkAsRead => 'وضع علامة كمقروءة';

  @override
  String get chatNewMessagesBarMarkRead => 'وضع علامة كمقروءة';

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

    return 'أكثر من $unreadCountString رسالة جديدة منذ $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount رسالة جديدة',
      many: '$unreadCount رسالة جديدة',
      few: '$unreadCount رسائل جديدة',
      two: 'رسالتان جديدتان',
      one: 'رسالة جديدة واحدة',
      zero: '$unreadCount رسالة جديدة',
    );
    return '$_temp0 منذ $compactTime';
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

    return 'أكثر من $unreadCountString رسالة جديدة منذ $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount رسالة جديدة',
      many: '$unreadCount رسالة جديدة',
      few: '$unreadCount رسائل جديدة',
      two: 'رسالتان جديدتان',
      one: 'رسالة جديدة واحدة',
      zero: 'لا رسائل جديدة',
    );
    return '$_temp0 منذ $shortTime';
  }

  @override
  String get reconnectingBody =>
      'هناك مشكلة في الخادم.\nسيتم إصلاحها في ثانية!';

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
  String get gatewayReconnectingToast => 'جارٍ إعادة الاتصال…';

  @override
  String get gatewayReconnectTryAgain => 'حاول مرة أخرى';

  @override
  String get gatewayConnectedToast => 'متصل';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'أنت غير متصل بالإنترنت. سيعيد Fluxer الاتصال عند عودتك إلى الإنترنت.';

  @override
  String get sessionExpiredToast =>
      'انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'سيُحذف حسابك في $date. يؤدي تسجيل الدخول قبل ذلك إلى إلغاء الحذف.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'حسابك مُجدول للحذف. يؤدي تسجيل الدخول قبل موعد الحذف إلى إلغائه.';

  @override
  String get accountDeletionImmediateNotice =>
      'نحن نحذف حسابك الآن. إذا كان لحسابك عنوان بريد إلكتروني، فسنرسل إليك رسالة عند الانتهاء.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'نحن نحذف حسابك الآن.';

  @override
  String get accountDisabledNotice =>
      'حسابك معطّل. سجّل الدخول مرة أخرى متى أردت استخدامه.';

  @override
  String splashStartupFailed(String error) {
    return 'فشل البدء: $error';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get splashConnectionLost => 'فُقد الاتصال';

  @override
  String get splashViewOnStatusPage => 'عرض على صفحة الحالة';

  @override
  String get splashConnectionIssuesPrompt => 'هل تواجه مشكلات في الاتصال؟';

  @override
  String get splashStatusPageLink => 'صفحة الحالة';

  @override
  String get splashReadIncident => 'قراءة الحادث';

  @override
  String get splashIncidentHistory => 'سجل الحوادث';

  @override
  String get nagbarLearnMore => 'معرفة المزيد';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'الصيانة مجدولة في $localizedTime. المدة المتوقعة: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'الصيانة جارية. المدة المتوقعة: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'اكتملت الصيانة.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'مرحباً $displayName، طالب بحسابك لتجنب فقدان الوصول إليه.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'مرحباً $displayName، يُرجى التحقق من عنوان بريدك الإلكتروني.';
  }

  @override
  String get verificationResendEmail => 'إعادة إرسال البريد الإلكتروني';

  @override
  String get verificationEmailSent =>
      'تم إرسال رسالة تحقق إلى بريدك الإلكتروني. تحقق من صندوق الوارد.';

  @override
  String get verificationEmailRateLimited =>
      'لقد طلبت عددًا كبيرًا جدًا من رسائل البريد الإلكتروني للتحقق. يُرجى الانتظار لحظة والمحاولة مرة أخرى.';

  @override
  String get nagbarOpenSettings => 'فتح الإعدادات';

  @override
  String get systemPermissionSettingsTitle => 'تمكين الإذن';

  @override
  String get systemPermissionSettingsOpenSettings => 'فتح الإعدادات';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'لا يمتلك $productName إمكانية الوصول إلى الميكروفون الخاص بك. يمكنك تمكينه في إعدادات خصوصية جهازك.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'لا يمتلك $productName إمكانية الوصول إلى الكاميرا الخاصة بك. يمكنك تمكينها في إعدادات خصوصية جهازك.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'لا يمتلك $productName إمكانية الوصول إلى مكتبة الصور الخاصة بك. يمكنك تمكين ذلك في إعدادات خصوصية جهازك.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'لا يملك $productName الإذن لإرسال الإشعارات. يمكنك تفعيله في إعدادات جهازك.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'لم يتم تجديد اشتراكك بنجاح، لكن لا يزال بإمكانك الوصول إلى مزايا $productName حتى تاريخ $graceDate. اتخذ إجراءً الآن وإلا ستفقد جميع المزايا.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'تعذّر تجديد اشتراكك في $productName. ستحتفظ بمزايا $productName حتى $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'انتهت صلاحية اشتراكك في $productName. جدّده الآن للاحتفاظ بمزاياك.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'انتهت صلاحية اشتراكك في $productName.';
  }

  @override
  String get nagbarManageSubscription => 'إدارة الاشتراك';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'مرحبًا بك في $productFullName. استكشف مزايا $productName الخاصة بك وأدر اشتراكك.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'عرض ميزات $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'لديك رمز هدية جديد ينتظر في مخزون الهدايا الخاص بك.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'لديك $count رمز هدية جديد بانتظارك في مخزون الهدايا الخاص بك.';
  }

  @override
  String get nagbarViewGiftInventory => 'عرض مخزون الهدايا';

  @override
  String get nagbarVisionaryMfa =>
      'قم بتمكين المصادقة الثنائية لحماية حسابك المميز.';

  @override
  String get nagbarEnableMfa => 'تمكين المصادقة الثنائية';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'فعّل الإشعارات حتى لا تفوتك الرسائل والإشارات.';

  @override
  String get nagbarEnableNotifications => 'تفعيل الإشعارات';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailInvalid => 'الرجاء إدخال عنوان بريد إلكتروني صالح.';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get logInWithPasskey => 'تسجيل الدخول باستخدام مفتاح المرور';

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
          'بتسجيل الدخول، فإنك توافق على <terms>شروط الخدمة</terms> و<privacy>سياسة الخصوصية</privacy>.',
      'terms': 'بتسجيل الدخول، فإنك توافق على <terms>شروط الخدمة</terms>.',
      'other':
          'بتسجيل الدخول، فإنك توافق على <privacy>سياسة الخصوصية</privacy>.',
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
    return 'متابعة باستخدام $provider';
  }

  @override
  String get organizationSsoProvider =>
      'تسجيل الدخول باستخدام موفر تسجيل الدخول الموحّد لمؤسستك.';

  @override
  String get failedToStartSso => 'تعذّر بدء تسجيل الدخول الموحّد';

  @override
  String get ssoCancelled => 'تم إلغاء تسجيل الدخول الموحد';

  @override
  String preferSso(String provider) {
    return 'تفضل استخدام تسجيل الدخول الموحد؟ تابع باستخدام $provider.';
  }

  @override
  String get needAccountPrompt => 'هل تحتاج إلى حساب؟ ';

  @override
  String get register => 'تسجيل';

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
  String get orDivider => 'أو';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ipAuthCheckEmail => 'تحقق من بريدك الإلكتروني';

  @override
  String ipAuthDescription(String email) {
    return 'لقد أرسلنا رابطًا عبر البريد الإلكتروني لتفويض هذا تسجيل الدخول. الرجاء فتح صندوق الوارد الخاص بك لـ $email.';
  }

  @override
  String get ipAuthConnectionLost => 'فُقد الاتصال';

  @override
  String get ipAuthConnectionLostDescription =>
      'فقدنا الاتصال أثناء انتظار التفويض. الرجاء المحاولة مرة أخرى.';

  @override
  String get ipAuthLinkExpired => 'انتهت صلاحية رابط تسجيل الدخول';

  @override
  String get ipAuthLinkExpiredDescription =>
      'انتهت صلاحية رابط التفويض هذا. الرجاء تسجيل الدخول مرة أخرى.';

  @override
  String get ipAuthResendEmail => 'إعادة إرسال البريد الإلكتروني';

  @override
  String get ipAuthResent => 'أُعيد الإرسال';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsث';
  }

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get create => 'إنشاء';

  @override
  String get mfaTitle => 'المصادقة الثنائية';

  @override
  String get mfaChooseMethod => 'اختر طريقة تحقق';

  @override
  String get mfaMethodTotp => 'تطبيق المصادقة';

  @override
  String get mfaMethodWebauthn => 'مفتاح الأمان / مفتاح المرور';

  @override
  String get mfaTotpDescription =>
      'أدخل الرمز المكون من 6 أرقام من تطبيق المصادقة الخاص بك أو أحد رموز النسخ الاحتياطي الخاصة بك.';

  @override
  String get mfaCodeLabel => 'الرمز';

  @override
  String get mfaTryAnotherMethod => 'جرب طريقة أخرى';

  @override
  String get mfaPasskeyUnavailable =>
      'مفاتيح المرور من هذا المثيل لا تعمل في هذا التطبيق، وليس لحسابك أي طريقة تحقق أخرى. سجّل الدخول عبر الويب بدلاً من ذلك.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'جرّب مفتاح الأمان / مفتاح المرور بدلاً من ذلك';

  @override
  String get mfaUseBackupCode => 'استخدم رمزًا احتياطيًا';

  @override
  String get mfaUseAuthenticatorCode => 'استخدم رمزًا من تطبيق المصادقة';

  @override
  String get accountSelectorTitle => 'اختر حسابًا';

  @override
  String get accountSelectorDescription =>
      'اختر حسابًا للمتابعة، أو أضف حسابًا آخر.';

  @override
  String get accountAdd => 'إضافة حساب';

  @override
  String get accountRemoveDescription =>
      'سيؤدي هذا إلى إزالة الجلسة المحفوظة لهذا الحساب.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'هل تريد تسجيل الخروج من $identifier؟';
  }

  @override
  String get accountExpired => 'انتهت الصلاحية';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'انتهت صلاحية جلستك للحساب $name. سجّل الدخول مرة أخرى.';
  }

  @override
  String get accountManageTitle => 'إدارة الحسابات';

  @override
  String get accountSwitchFailed => 'تعذّر تبديل الحسابات. حاول مرة أخرى.';

  @override
  String get profileTabMenuSwitchAccounts => 'تبديل الحسابات';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'تعيين الحالة';

  @override
  String get statusOnlineStatusSection => 'حالة الاتصال';

  @override
  String get statusOnline => 'متصل';

  @override
  String get statusIdle => 'خامل';

  @override
  String get statusDnd => 'عدم الإزعاج';

  @override
  String get statusInvisible => 'غير مرئي';

  @override
  String get statusOffline => 'غير متصل';

  @override
  String get statusUntilIChangeIt => 'حتى أغيّرها';

  @override
  String get statusDontClear => 'عدم المسح';

  @override
  String get statusFor10Seconds => 'لمدة 10 ثوانٍ';

  @override
  String get statusClearAfter10Seconds => '10 ثوانٍ';

  @override
  String get statusClearAfter15Minutes => '15 دقيقة';

  @override
  String get statusClearAfter30Minutes => '30 دقيقة';

  @override
  String get statusClearAfter1Hour => 'ساعة واحدة';

  @override
  String get statusClearAfter3Hours => '3 ساعات';

  @override
  String get statusClearAfter4Hours => '4 ساعات';

  @override
  String get statusClearAfter8Hours => '8 ساعات';

  @override
  String get statusClearAfter24Hours => '24 ساعة';

  @override
  String get statusClearAfter3Days => '3 أيام';

  @override
  String get statusDndDescription => 'لن تتلقى إشعارات على سطح المكتب';

  @override
  String get statusInvisibleDescription => 'ستظهر بحالة غير متصل';

  @override
  String get customStatusSetTitle => 'تعيين الحالة المخصصة';

  @override
  String get customStatusCurrentHint => 'الحالة المخصصة';

  @override
  String get customStatusClear => 'مسح الحالة المخصصة';

  @override
  String get customStatusPlaceholder => 'ماذا يحدث؟';

  @override
  String get customStatusChooseEmoji => 'اختر رمزًا تعبيريًا';

  @override
  String get customStatusClearAfter => 'مسح الحالة بعد';

  @override
  String get customStatusSave => 'حفظ';

  @override
  String get accountActive => 'الحساب النشط';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get suspendedTemporaryTitle => 'تم تعليق الحساب';

  @override
  String get suspendedBannedTitle => 'تم حظر الحساب';

  @override
  String get suspendedClosedTitle => 'تم إغلاق الحساب';

  @override
  String get suspendedWhatHappened => 'ما الذي حدث';

  @override
  String get suspendedWhy => 'السبب';

  @override
  String get suspendedHowWeDecided => 'كيف اتخذنا القرار';

  @override
  String get suspendedHowToAppeal => 'كيفية الطعن';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'ملاحظة من فريقنا: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'معرّف القرار: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'القاعدة: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'إذا كنت تعتقد أننا أخطأنا، فراسل $email وأرفق اسم المستخدم الخاص بك.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'إذا كنت تعتقد أننا أخطأنا، فراسل $email في موعد أقصاه $deadline. اذكر معرّف القرار واسم المستخدم الخاص بك. الطعون مجانية، ويراجع كل طعن شخصٌ من فريقنا.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'إذا كنت تعتقد أننا أخطأنا، فراسل $email في موعد أقصاه $deadline. اكتب من عنوان البريد الإلكتروني المرتبط بحسابك إن أمكن، واذكر معرّف القرار. الطعون مجانية، ويراجع كل طعن شخصٌ من فريقنا.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'لتطلب منا حذف حسابك وبياناتك، راسل $email من العنوان المرتبط بحسابك.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'لتطلب منا حذف حسابك وبياناتك، راسل $email وأرفق اسم المستخدم الخاص بك.';
  }

  @override
  String get suspendedBackToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get forgotPasswordTitle => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordDescription =>
      'أدخل عنوان بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيين كلمة المرور.';

  @override
  String get forgotPasswordSubmit => 'إرسال رابط إعادة التعيين';

  @override
  String get forgotPasswordSentTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get forgotPasswordSentDescription =>
      'لقد أرسلنا تعليمات إعادة تعيين كلمة المرور إلى عنوان بريدك الإلكتروني. يرجى التحقق من صندوق الوارد الخاص بك واتباع الرابط لإعادة تعيين كلمة المرور الخاصة بك.';

  @override
  String get forgotPasswordBackToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get resetPasswordTitle => 'تعيين كلمة مرور جديدة';

  @override
  String get resetPasswordDescription =>
      'أدخل كلمة المرور الجديدة أدناه لإكمال عملية إعادة التعيين.';

  @override
  String get resetPasswordNewPassword => 'كلمة مرور جديدة';

  @override
  String get resetPasswordConfirm => 'تأكيد كلمة المرور الجديدة';

  @override
  String get resetPasswordSubmit => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get recoverAccountTitle => 'استعادة حسابك';

  @override
  String get recoverAccountDescription =>
      'أدخل اسم المستخدم الخاص بك ومفتاح الاسترداد من مجموعة الاسترداد الخاصة بك، ثم اختر كلمة مرور جديدة.';

  @override
  String get recoverAccountNoKit =>
      'ليس لديك مجموعة استرداد؟ اطلب من مسؤول هذا المثيل رابطًا لإعادة تعيين كلمة المرور.';

  @override
  String get recoveryKitTitle => 'عدة الاسترداد الخاصة بك';

  @override
  String get recoveryKitCreatedDescription =>
      'إذا نسيت كلمة مرورك، فهذه المجموعة هي الطريقة الوحيدة للعودة إلى حسابك. قم بتخزينها في مكان آمن، مثل مدير كلمات المرور أو نسخة مطبوعة.';

  @override
  String get recoveryKitReplacedDescription =>
      'لم تعد مجموعة الاسترداد القديمة الخاصة بك تعمل. قم بتخزين هذه المجموعة الجديدة في مكان آمن.';

  @override
  String get recoveryKitRecoveredDescription =>
      'تمت إعادة تعيين كلمة المرور الخاصة بك. لم تعد مجموعة الاسترداد القديمة الخاصة بك تعمل. قم بتخزين هذه المجموعة الجديدة في مكان آمن.';

  @override
  String get recoveryKitWarning =>
      'يمكن لأي شخص يمتلك هذا المفتاح إعادة تعيين كلمة مرورك. لا تشاركه أبدًا.';

  @override
  String get recoveryKitKeyLabel => 'مفتاح الاسترداد';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'عدة استرداد $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'احتفظ بهذه الصفحة في مكان آمن. إذا نسيت كلمة مرورك، يمكنك استخدامها للعودة إلى حسابك. يمكن لأي شخص لديه مفتاح الاسترداد هذا إعادة تعيين كلمة مرورك، لذا لا تشاركه أبدًا.';

  @override
  String get recoveryKitInstanceLabel => 'المثيل';

  @override
  String get recoveryKitCreatedAtLabel => 'تم الإنشاء';

  @override
  String get recoveryKitQrCaption =>
      'امسح ضوئيًا لفتح صفحة الاسترداد مع ملء تفاصيلك.';

  @override
  String get recoveryKitStepsTitle => 'كيفية استعادة حسابك';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'انتقل إلى $recoverUrl أو امسح رمز الاستجابة السريعة.';
  }

  @override
  String get recoveryKitStepEnter =>
      'أدخل اسم المستخدم الخاص بك ومفتاح الاسترداد هذا.';

  @override
  String get recoveryKitStepPassword =>
      'اختر كلمة مرور جديدة. ستحصل على مجموعة استرداد جديدة وستتوقف هذه المجموعة عن العمل.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'رموز النسخ الاحتياطي للعاملين بخطوتين';

  @override
  String get recoveryKitBackupCodesNote =>
      'كل رمز يعمل مرة واحدة بدلاً من تطبيق المصادقة الخاص بك.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'تعذر تحميل رموز النسخ الاحتياطي الخاصة بك.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'تضمين رموز النسخ الاحتياطي للمصادقة الثنائية في الصورة المحفوظة';

  @override
  String get recoveryKitCopy => 'نسخ';

  @override
  String get recoveryKitCopied => 'تم نسخ مفتاح الاسترداد';

  @override
  String get recoveryKitSaveImage => 'حفظ الصورة';

  @override
  String get recoveryKitSaved => 'تم حفظ مجموعة الاسترداد';

  @override
  String get recoveryKitSavedToPhotos => 'تم حفظ مجموعة الاسترداد في الصور';

  @override
  String get recoveryKitSaveFailed =>
      'تعذر حفظ مجموعة الاسترداد. حاول مرة أخرى أو انسخ المفتاح بدلًا من ذلك.';

  @override
  String get recoveryKitAcknowledge =>
      'لقد خزنت مجموعة الاسترداد الخاصة بي في مكان آمن';

  @override
  String get recoveryKitCreateFailed =>
      'تعذر إنشاء مجموعة الاسترداد الخاصة بك. يمكنك إنشاؤها لاحقًا في إعدادات حسابك.';

  @override
  String get recoveryKitSectionTitle => 'عدة الاسترداد';

  @override
  String get recoveryKitSectionDescription =>
      'يتيح لك إعادة تعيين كلمة المرور الخاصة بك إذا نسيتها.';

  @override
  String get recoveryKitNone => 'ليس لديك مجموعة استرداد بعد';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'تم الإنشاء $time';
  }

  @override
  String get recoveryKitCreate => 'إنشاء مجموعة استرداد';

  @override
  String get recoveryKitCreateNew => 'إنشاء مجموعة جديدة';

  @override
  String get recoveryKitReplaceTitle => 'إنشاء مجموعة استرداد جديدة؟';

  @override
  String get recoveryKitReplaceDescription =>
      'ستتوقف مجموعتك الحالية عن العمل بمجرد إنشاء المجموعة الجديدة.';

  @override
  String get recoveryKitReminderTitle => 'احفظ مجموعة استرداد';

  @override
  String get recoveryKitReminderBody =>
      'ليس لحسابك عنوان بريد إلكتروني. إذا نسيت كلمة مرورك، فإن مجموعة الاسترداد هي الطريقة الوحيدة للعودة. يستغرق الأمر دقيقة واحدة فقط.';

  @override
  String get registerUsernameSignInHint =>
      'تسجل الدخول باستخدام اسم المستخدم هذا. اختر اسمًا تتذكره.';

  @override
  String get registerUsernameTaken => 'اسم المستخدم هذا مستخدم بالفعل';

  @override
  String get registerUsernameAvailable => 'اسم المستخدم هذا متاح';

  @override
  String get claimAccountUsernameDescription =>
      'قم بالمطالبة بحسابك عن طريق اختيار اسم مستخدم وكلمة مرور. ستقوم بتسجيل الدخول بهما، لذا اختر كلمات تتذكرها.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'حسابك لم تتم المطالبة به بعد. بدون اسم مستخدم وكلمة مرور، لن تتمكن من تسجيل الدخول من أجهزة أخرى وقد تفقد الوصول إلى حسابك. طالب بحسابك الآن لتأمينه.';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerDisplayName => 'اسم العرض (اختياري)';

  @override
  String get registerDisplayNameHint => 'بماذا تريد أن يناديك الناس؟';

  @override
  String get registerUsername => 'اسم المستخدم (اختياري)';

  @override
  String get registerUsernameHint => 'اتركه فارغًا لاختيار اسم مستخدم عشوائي';

  @override
  String get registerUsernameTagHint =>
      'سيتم إضافة علامة مكونة من 4 أرقام تلقائيًا لضمان التفرد';

  @override
  String get registerDateOfBirth => 'تاريخ الميلاد';

  @override
  String get registerDateOfBirthDone => 'تم';

  @override
  String get registerDateOfBirthNotSet => 'غير محدد';

  @override
  String get registerMonth => 'الشهر';

  @override
  String get registerDay => 'اليوم';

  @override
  String get registerYear => 'السنة';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'أوافق على <terms>شروط الخدمة</terms> و<privacy>سياسة الخصوصية</privacy>',
      'terms': 'أوافق على <terms>شروط الخدمة</terms>',
      'other': 'أوافق على <privacy>سياسة الخصوصية</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'أوافق على أن هذا المثيل لا يتسامح مطلقًا مع المحتوى المرفوض أو المستخدمين المسيئين، وأن مسؤوليه يمكنهم إزالة المحتوى والحسابات التي تخالف هذه القواعد.';

  @override
  String get registerConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get registerSubmit => 'إنشاء حساب';

  @override
  String get registerHaveAccount => 'هل لديك حساب بالفعل؟ ';

  @override
  String get registerPendingApproval =>
      'طلب حسابك بانتظار الموافقة. يمكنك تسجيل الدخول بعد أن يوافق عليه أحد المسؤولين.';

  @override
  String get registerClosed =>
      'التسجيل مغلق حاليًا. استخدم رابط تسجيل من أحد المسؤولين لإنشاء حساب.';

  @override
  String get passkeyNoCredentials =>
      'لم يتم العثور على مفاتيح مرور لهذا التطبيق. قم بتسجيل الدخول باستخدام البريد الإلكتروني وكلمة المرور بدلاً من ذلك.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'لا يحتوي هذا الجهاز على مفتاح مرور لهذا الحساب. استخدم الجهاز أو مدير كلمات المرور الذي حفظته فيه.';

  @override
  String get passkeyDeviceNotSupported =>
      'مفاتيح المرور غير مدعومة على هذا الجهاز.';

  @override
  String get passkeyDomainNotAssociated =>
      'لم يتم تكوين مفاتيح المرور لهذا التطبيق. قم بتسجيل الدخول باستخدام البريد الإلكتروني وكلمة المرور بدلاً من ذلك.';

  @override
  String get passkeyTimeout =>
      'انتهت مهلة مصادقة مفتاح المرور. يرجى المحاولة مرة أخرى.';

  @override
  String get passkeyFailed =>
      'فشل المصادقة باستخدام المفتاح السري. يرجى المحاولة مرة أخرى.';

  @override
  String get errorUnableToCreateAccount =>
      'تعذر إنشاء الحساب. يرجى المحاولة مرة أخرى.';

  @override
  String get errorUnableToSignIn =>
      'تعذر تسجيل الدخول الآن. يرجى المحاولة مرة أخرى.';

  @override
  String get errorServiceUnavailable =>
      'هذا المثيل غير متاح مؤقتًا. حاول مرة أخرى بعد لحظة.';

  @override
  String get errorInvalidEmailOrPassword =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'اسم المستخدم أو كلمة المرور غير صحيحة.';

  @override
  String get errorUnableToSendResetLink =>
      'تعذر إرسال رابط إعادة التعيين. يرجى المحاولة مرة أخرى.';

  @override
  String get errorUnableToResetPassword =>
      'تعذر إعادة تعيين كلمة المرور. يرجى المحاولة مرة أخرى.';

  @override
  String get embedInviteJoin => 'الانضمام إلى المجتمع';

  @override
  String get embedInviteGoTo => 'الانتقال إلى المجتمع';

  @override
  String embedInviteOnline(String count) {
    return '$count متصل';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount عضو',
      many: '$formattedCount عضوًا',
      few: '$formattedCount أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: '$formattedCount عضو',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'دعوة غير معروفة';

  @override
  String get embedInviteUnknownSubtitle => 'حاول طلب دعوة جديدة.';

  @override
  String get embedInviteUnavailable => 'الدعوة غير متاحة';

  @override
  String get embedInviteJoinGroup => 'الانضمام إلى المجموعة';

  @override
  String get embedInviteAlreadyJoined => 'انضممت بالفعل';

  @override
  String get embedInviteDisabled => 'الدعوات معطلة';

  @override
  String get embedInvitePaused => 'تم إيقاف الدعوات مؤقتًا لهذا المجتمع.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'اكتشف $productName هجومًا محتملاً، لذا لا يمكن للمستخدمين الجدد الانضمام الآن.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'أوقف هذا المجتمع الدعوات مؤقتًا. يمكنك المحاولة مرة أخرى لاحقًا.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'اكتشف $productName هجومًا محتملاً في هذا المجتمع. تم إيقاف الدعوات مؤقتًا، لذا لا يمكن للمستخدمين الجدد الانضمام الآن.';
  }

  @override
  String get inviteAcceptTitle => 'لقد تمت دعوتك للانضمام';

  @override
  String get inviteAcceptJoinButton => 'الانضمام إلى المجتمع';

  @override
  String get inviteAcceptGoToButton => 'الانتقال إلى المجتمع';

  @override
  String get inviteAcceptInvitesPaused => 'الدعوات متوقفة مؤقتًا';

  @override
  String get inviteAcceptNotFoundTitle => 'الدعوة غير صالحة';

  @override
  String get inviteAcceptNotFoundDescription =>
      'قد تكون هذه الدعوة منتهية الصلاحية أو غير صالحة.';

  @override
  String get invalidDeepLinkTitle => 'تعذر فتح الرابط';

  @override
  String get invalidDeepLinkDescription =>
      'قد يكون هذا الرابط معطلاً، أو متاحًا على الويب فقط، أو قد لا يكون لديك إذن بالوصول إليه. تحقق من الرابط وحاول مرة أخرى.';

  @override
  String get invalidDeepLinkGoHomeButton => 'الانتقال إلى الشاشة الرئيسية';

  @override
  String get inviteAcceptJoinGroupButton => 'الانضمام إلى المجموعة';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'لقد تمت دعوتك للانضمام إلى محادثة جماعية خاصة بواسطة $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'شخص ما';

  @override
  String get mentionUnknownChannel => 'قناة-غير-معروفة';

  @override
  String get channelAccessDeniedTitle => 'لا يمكن الوصول إلى القناة';

  @override
  String get channelAccessDeniedDescription =>
      'ليس لديك صلاحية الوصول إلى القناة التي أُرسلت فيها هذه الرسالة.';

  @override
  String get messageJumpLinkNoAccess => 'لا يمكن الوصول';

  @override
  String get okay => 'موافق';

  @override
  String get embedThemeTitle => 'سمة مشتركة';

  @override
  String get embedThemeWebOnly =>
      'يمكنك استيراد السمات على الويب أو سطح المكتب فقط.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'رؤيوي (مدى الحياة $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام من $productName',
      one: 'يوم واحد من $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسابيع من $productName',
      one: 'أسبوع واحد من $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أشهر من $productName',
      one: 'شهر واحد من $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنوات من $productName',
      one: 'سنة واحدة من $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'من $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'انقر لاستلام هديتك!';

  @override
  String get embedGiftAlreadyRedeemed => 'تم الاسترداد بالفعل';

  @override
  String get embedGiftClaimAccountHelp => 'طالب بحسابك لاسترداد هذه الهدية.';

  @override
  String get embedGiftClaim => 'استلام الهدية';

  @override
  String get embedGiftClaimAccount => 'المطالبة بالحساب للاسترداد';

  @override
  String get embedGiftUnknownTitle => 'هدية غير معروفة';

  @override
  String get embedGiftUnknownSubtitle =>
      'رمز الهدية هذا غير صالح أو تم استلامه بالفعل.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'طالب هديتك لتفعيل اشتراك $productName الخاص بك!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'تم استلام هذه الهدية بالفعل.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'لا يمكن المطالبة بهذه الهدية في تطبيق iOS. يمكنك المطالبة بها في تطبيق سطح المكتب.';

  @override
  String get giftAcceptMaybeLater => 'ربما لاحقًا';

  @override
  String get giftRedeemedToast => 'تم استرداد الهدية!';

  @override
  String get giftRedeemInvalidTitle => 'رمز الهدية غير صالح';

  @override
  String get giftRedeemInvalidMessage => 'هذا الرمز غير صالح أو مستخدم بالفعل.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'تم استرداد الهدية بالفعل';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'تم استرداد هذا الرمز بالفعل.';

  @override
  String get giftRedeemNotFoundTitle => 'لم يتم العثور على الهدية';

  @override
  String get giftRedeemNotFoundMessage => 'هذا الرمز غير موجود.';

  @override
  String get giftRedeemFailedTitle => 'فشل استرداد الهدية';

  @override
  String get giftRedeemFailedMessage =>
      'تعذّر استرداد هذه الهدية. حاول مرة أخرى.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'لا يمكن استرداد هذه الهدية';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'لا يمكن لحسابات Visionary استرداد هدايا Plutonium. انسخ الرابط لمشاركته مع صديق بدلاً من ذلك.';

  @override
  String get giftCopyLink => 'نسخ رابط الهدية';

  @override
  String get privacySettings => 'إعدادات الخصوصية';

  @override
  String get privacyDirectMessages => 'الرسائل المباشرة';

  @override
  String get privacyDirectMessagesDescription =>
      'السماح بالرسائل المباشرة من الأعضاء الآخرين في هذا المجتمع';

  @override
  String get privacyBotDirectMessages => 'الرسائل المباشرة من البوتات';

  @override
  String get privacyBotDirectMessagesDescription =>
      'السماح للروبوتات من هذا المجتمع بإرسال رسائل مباشرة إليك';

  @override
  String get privacyMutualDmsDisabled =>
      'قام مسؤولو المجتمع بتعطيل تلقي الرسائل المباشرة حصريًا من الأعضاء المتبادلين في هذا المجتمع.';

  @override
  String get communityDebug => 'تصحيح أخطاء المجتمع';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get notificationSettings => 'إعدادات الإشعارات';

  @override
  String notificationMuteGuild(String guildName) {
    return 'كتم $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'كتم صوت مجتمع يمنع ظهور مؤشرات غير مقروءة وإشعارات ما لم يتم ذكرك';

  @override
  String get notificationCommunitySettings => 'إعدادات إشعارات المجتمع';

  @override
  String get notificationAllMessages => 'كل الرسائل';

  @override
  String get notificationOnlyMentions => 'الإشارات فقط';

  @override
  String get notificationNothing => 'لا شيء';

  @override
  String get notificationSuppressEveryone => 'كبت إشارات @everyone و @here';

  @override
  String get notificationSuppressRoles => 'كتم جميع إشارات الأدوار';

  @override
  String get notificationMobilePush => 'إشعارات الدفع على الجوال';

  @override
  String get notificationOverrides => 'تجاوزات الإشعارات';

  @override
  String get notificationSelectChannel => 'اختر قناة أو فئة';

  @override
  String get notificationOnlyAtMentions => 'الإشارات فقط';

  @override
  String get notificationMuteChannel => 'كتم القناة';

  @override
  String get notificationUnmuteChannel => 'إلغاء كتم القناة';

  @override
  String get notificationUseCategoryDefault =>
      'استخدام الإعداد الافتراضي للفئة';

  @override
  String get notificationUseCommunityDefault =>
      'استخدام إعدادات المجتمع الافتراضية';

  @override
  String get notificationNoCategory => 'بلا فئة';

  @override
  String get dmMarkAsRead => 'وضع علامة كمقروءة';

  @override
  String get dmMuteConversation => 'كتم الرسالة المباشرة';

  @override
  String get dmUnmuteConversation => 'إلغاء كتم الرسالة المباشرة';

  @override
  String get dmPinDm => 'تثبيت الرسالة المباشرة';

  @override
  String get dmUnpinDm => 'إلغاء تثبيت الرسالة المباشرة';

  @override
  String get dmAlwaysShowInSidebar => 'إظهار دائمًا في الشريط الجانبي';

  @override
  String get dmRemoveFromAlwaysShown => 'إزالة من الإظهار الدائم';

  @override
  String get dmCloseDm => 'إغلاق الرسالة المباشرة';

  @override
  String get dmCloseDmConfirmTitle => 'إغلاق الرسالة المباشرة';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد إغلاق محادثتك الخاصة مع $username؟ يمكنك إعادة فتحها لاحقًا.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'هل تريد حذف رسائلك في هذه المحادثة؟';

  @override
  String get dmDeleteMyMessagesDescription =>
      'سيؤدي هذا إلى حذف جميع الرسائل التي أرسلتها في هذه المحادثة نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get dmCopyChannelId => 'نسخ معرف القناة';

  @override
  String get dmChannelIdCopied => 'تم نسخ معرف القناة';

  @override
  String get dmCopyUserId => 'نسخ معرف المستخدم';

  @override
  String get dmUserIdCopied => 'تم نسخ معرف المستخدم';

  @override
  String get dmViewProfile => 'عرض الملف الشخصي';

  @override
  String get dmVoiceCall => 'بدء مكالمة صوتية';

  @override
  String get incomingVoiceCallTitle => 'مكالمة صوتية واردة';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'قبول';

  @override
  String get incomingVoiceCallDecline => 'رفض';

  @override
  String get incomingVoiceCallLabel => 'مكالمة واردة';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'تجاهل';

  @override
  String get directVoiceCallNotEligible =>
      'لا يمكن بدء هذه المكالمة الآن. حاول مرة أخرى بعد قليل.';

  @override
  String get voiceJoinCallFailed =>
      'فشل الاتصال بهذه المكالمة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'فشل الانضمام إلى هذه المكالمة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'فشل تحديث هذه المكالمة على الخادم. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get dmAddNote => 'إضافة ملاحظة';

  @override
  String get dmEditGroup => 'تعديل المجموعة';

  @override
  String get dmInviteToCommunity => 'دعوة إلى المجتمع';

  @override
  String get dmBlock => 'حظر';

  @override
  String get dmLeaveGroup => 'مغادرة المجموعة';

  @override
  String dmInviteSentFor(String communityName) {
    return 'تم إرسال دعوة للانضمام إلى $communityName';
  }

  @override
  String get dmInviteSendFailed => 'تعذّر إرسال الدعوة. حاول مرة أخرى.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: '$count عضو',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'لمدة 15 دقيقة';

  @override
  String get dmMuteFor30Min => 'لمدة 30 دقيقة';

  @override
  String get dmMuteFor1Hour => 'لمدة ساعة واحدة';

  @override
  String get dmMuteFor3Hours => 'لمدة 3 ساعات';

  @override
  String get dmMuteFor4Hours => 'لمدة 4 ساعات';

  @override
  String get dmMuteFor8Hours => 'لمدة 8 ساعات';

  @override
  String get dmMuteFor24Hours => 'لمدة 24 ساعة';

  @override
  String get dmMuteFor3Days => 'لمدة 3 أيام';

  @override
  String get dmMuteForever => 'حتى أُلغي الكتم';

  @override
  String get dmPinGroupDm => 'تثبيت المحادثة الجماعية';

  @override
  String get dmUnpinGroupDm => 'إلغاء تثبيت المحادثة الجماعية';

  @override
  String get dmUnnamedGroup => 'مجموعة بلا اسم';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'مجموعة $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'تغيير الاسم المستعار للصديق';

  @override
  String get dmRemoveFriend => 'إزالة صديق';

  @override
  String get dmAddFriend => 'إضافة صديق';

  @override
  String get dmAcceptFriendRequest => 'قبول طلب الصداقة';

  @override
  String get dmIgnoreFriendRequest => 'تجاهل طلب الصداقة';

  @override
  String get dmFriendRequestSent => 'تم إرسال طلب الصداقة';

  @override
  String get dmUnblock => 'إلغاء الحظر';

  @override
  String get dmDebugUser => 'تصحيح أخطاء المستخدم';

  @override
  String get dmDebugChannel => 'تصحيح أخطاء القناة';

  @override
  String get dmDebugCategory => 'تصحيح بيانات الفئة';

  @override
  String get dmPinned => 'تم تثبيت الرسالة المباشرة';

  @override
  String get dmUnpinned => 'تم إلغاء تثبيت الرسالة المباشرة';

  @override
  String get dmMuted => 'تم كتم صوت المحادثة';

  @override
  String get dmUnmuted => 'تم إلغاء كتم صوت المحادثة';

  @override
  String get dmRemoveFriendConfirmTitle => 'إزالة صديق';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد إزالة $username كصديق؟';
  }

  @override
  String get dmBlockConfirmTitle => 'حظر المستخدم';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد حظر $username؟ لن يتمكن من مراسلتك أو إرسال طلبات صداقة إليك.';
  }

  @override
  String get dmFriendRequestSentToast => 'تم إرسال طلب الصداقة';

  @override
  String get dmAddFriends => 'إضافة أصدقاء';

  @override
  String get addFriendSheetTitle => 'إضافة صديق';

  @override
  String get addFriendUsernameLabel => 'اسم مستخدم الصديق';

  @override
  String get addFriendSendRequest => 'إرسال طلب';

  @override
  String get addFriendNoUserFound =>
      'لم يتم العثور على مستخدم باسم المستخدم هذا.';

  @override
  String get addFriendInvalidUsername =>
      'أدخل اسم مستخدم صالح (اسم المستخدم#0000).';

  @override
  String get addFriendOutgoingSuccess => 'تم إرسال طلب الصداقة';

  @override
  String get addFriendClaimTitle => 'المطالبة بحسابك';

  @override
  String get addFriendClaimDescription => 'طالب بحسابك لإرسال طلبات الصداقة.';

  @override
  String get addFriendVerifyTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get addFriendVerifyDescription =>
      'يجب عليك التحقق من عنوان بريدك الإلكتروني قبل أن تتمكن من إرسال طلبات الصداقة.';

  @override
  String get addFriendVerifyEmail => 'التحقق من البريد الإلكتروني';

  @override
  String addFriendIncomingRequests(int count) {
    return 'طلبات الصداقة الواردة ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'طلبات الصداقة الصادرة ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'طلب صداقة وارد';

  @override
  String get addFriendOutgoingStatus => 'تم إرسال طلب الصداقة';

  @override
  String get addFriendViewProfile => 'عرض الملف الشخصي';

  @override
  String get addFriendAccept => 'قبول';

  @override
  String get addFriendIgnore => 'تجاهل';

  @override
  String get addFriendAcceptTitle => 'قبول طلب الصداقة';

  @override
  String get addFriendIgnoreTitle => 'تجاهل طلب الصداقة';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'هل تريد قبول طلب الصداقة من $userName؟';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'هل تريد تجاهل طلب الصداقة من $displayName؟';
  }

  @override
  String get addFriendCancelRequest => 'إلغاء الطلب';

  @override
  String get addFriendCancelRequestFailed =>
      'تعذّر إلغاء طلب الصداقة. يُرجى المحاولة مرة أخرى.';

  @override
  String get addFriendNotAcceptingRequests =>
      'هذا المستخدم لا يقبل طلبات الصداقة حاليًا.';

  @override
  String get addFriendUnblockFirst =>
      'ألغِ حظر هذا المستخدم أولًا لإرسال طلب صداقة.';

  @override
  String get addFriendCannotSendToSelf => 'لا يمكنك إرسال طلب صداقة لنفسك.';

  @override
  String get addFriendAlreadyFriends => 'أنت صديق لهذا المستخدم بالفعل.';

  @override
  String get addFriendClaimToSend => 'أكمل التسجيل لإرسال طلبات الصداقة.';

  @override
  String get addFriendVerifyToSend =>
      'تحقق من بريدك الإلكتروني قبل إرسال طلبات الصداقة.';

  @override
  String get addFriendFriendsListFull =>
      'قائمة أصدقائك ممتلئة، أو قائمة أصدقائهم ممتلئة. أزل شخصًا ما وحاول مرة أخرى.';

  @override
  String get addFriendSendFailedTitle => 'تعذر إرسال طلب الصداقة';

  @override
  String get addFriendSendFailedMessage =>
      'تعذّر إرسال طلب الصداقة. حاول مرة أخرى.';

  @override
  String get userTagBot => 'بوت';

  @override
  String get userTagSystem => 'النظام';

  @override
  String get userTagOp => 'الناشر';

  @override
  String get emojiSearchPlaceholder => 'ابحث عن الرمز التعبيري الذي تحلم به';

  @override
  String get emojiSearchEmpty => 'لا توجد إيموجيات تطابق بحثك';

  @override
  String get emojiAutocompleteDefaultLabel => 'الرمز التعبيري الافتراضي';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'هذا إيموجي افتراضي على $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'هذا الرمز التعبيري من هذا المجتمع. يمكنك استخدامه في كل مكان.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'هذا رمز تعبيري مخصص من أحد المجتمعات.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'هذا إيموجي مخصص من مجتمع. اطلب من المؤلف دعوة لاستخدام هذا الإيموجي.';

  @override
  String get emojiInfoFromHeader => 'هذا الرمز التعبيري من';

  @override
  String get emojiInfoDiscoverableCommunity => 'مُدرج في «استكشاف»';

  @override
  String get emojiInfoPrivateCommunity => 'مجتمع خاص';

  @override
  String get emojiInfoVerifiedCommunity => 'مجتمع موثّق';

  @override
  String get emojiFrequentlyUsed => 'الأكثر استخدامًا';

  @override
  String get emojiTabGifs => 'صور GIF';

  @override
  String get emojiTabStickers => 'الملصقات';

  @override
  String get emojiTabEmojis => 'الرموز التعبيرية';

  @override
  String get gifPickerSearch => 'ابحث عن ملفات GIF';

  @override
  String get gifPickerSearchKlipy => 'ابحث في Klipy';

  @override
  String get gifPickerSearchTenor => 'ابحث في Tenor';

  @override
  String get gifPickerFavorites => 'المفضلة';

  @override
  String get gifPickerFavoritesEmptyTitle => 'لا توجد صور GIF مفضلة بعد';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'صور GIF رائجة';

  @override
  String get gifPickerNoResultsTitle => 'لا توجد نتائج بحث';

  @override
  String get gifPickerNoResultsDescription => 'جرّب مصطلح بحث آخر';

  @override
  String get gifPickerLoadFailedTitle => 'تعذر تحميل صور GIF';

  @override
  String get gifPickerLoadFailedBody => 'تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get emojiCategoryPeople => 'الأشخاص';

  @override
  String get emojiCategoryNature => 'الطبيعة';

  @override
  String get emojiCategoryFood => 'طعام وشراب';

  @override
  String get emojiCategoryActivity => 'الأنشطة';

  @override
  String get emojiCategoryTravel => 'سفر وأماكن';

  @override
  String get emojiCategoryObjects => 'أشياء';

  @override
  String get emojiCategorySymbols => 'رموز';

  @override
  String get emojiCategoryFlags => 'أعلام';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'افتح $emojiCount من أصل $communityCount باستخدام Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'عدم الإظهار مرة أخرى';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رموز تعبيرية مخصصة',
      one: '1 رمز تعبيري مخصص',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجتمعات',
      one: '1 مجتمع',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'ابحث عن الملصق المثالي';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'لا توجد ملصقات متاحة';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'انضم إلى مجتمع يحتوي على ملصقات لاستخدامها هنا.';

  @override
  String get stickerPickerEmptyHereTitle => 'لا توجد ملصقات متاحة';

  @override
  String get stickerPickerEmptyHereBody =>
      'لا توجد ملصقات متاحة في هذه المحادثة.';

  @override
  String get stickerPickerNoResultsTitle => 'لم يتم العثور على ملصقات';

  @override
  String get stickerPickerNoResultsBody => 'جرّب عبارة بحث مختلفة.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'افتح $stickerCount من أصل $communityCount باستخدام Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملصق',
      many: '$count ملصقًا',
      few: '$count ملصقات',
      two: 'ملصقان',
      one: 'ملصق واحد',
      zero: '$count ملصق',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'تحذير من رابط خارجي';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'أنت على وشك مغادرة $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'قد تكون الروابط الخارجية خطيرة. يرجى توخي الحذر.';

  @override
  String get externalLinkWarningDestinationUrl => 'رابط الوجهة:';

  @override
  String get externalLinksSectionTitle => 'الروابط الخارجية';

  @override
  String get externalLinksSectionDescription =>
      'تكوين كيفية التعامل مع تحذيرات الروابط الخارجية.';

  @override
  String get externalLinkWarningTrustPrefix => 'ثق دائمًا بـ ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — تخطي هذا التحذير في المرة القادمة';

  @override
  String get externalLinkVisitSite => 'زيارة الموقع';

  @override
  String get externalLinkTrustAllLabel => 'الوثوق بجميع الروابط الخارجية';

  @override
  String get externalLinkStripTrackingLabel => 'إزالة معلمات التتبع من الروابط';

  @override
  String get externalLinkStripTrackingDescription =>
      'إزالة معلمات التتبع تلقائيًا (مثل utm_source، fbclid، gclid) من الروابط في الرسائل التي ترسلها. ينظّف الرابط قبل أن يصل إلى أي شخص آخر.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'الوثوق بجميع الروابط الخارجية؟';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'سيؤدي هذا إلى الوثوق بجميع الروابط الخارجية وتجاوز التحذير لكل نطاق. سيتم استبدال نطاقاتك الموثوقة الحالية. هذا أقل أمانًا.';

  @override
  String get externalLinkTrustAllConfirmAction => 'الوثوق بالكل';

  @override
  String get externalLinkStopTrustingAllTitle => 'إيقاف الوثوق بجميع الروابط؟';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'ستظهر تحذيرات الروابط الخارجية مرة أخرى. ستحتاج إلى إضافة النطاقات الموثوقة بشكل فردي.';

  @override
  String get externalLinkStopTrustingAllAction => 'إيقاف الوثوق بجميع الروابط';

  @override
  String get externalLinkTrustedAllDescription =>
      'جميع الروابط الخارجية موثوقة. لن يتم عرض أي تحذيرات.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'لديك $count نطاق موثوق به. أضف المزيد عن طريق تحديد المربع عند زيارة الروابط الخارجية.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'عند تمكين هذا الخيار، لن يتم عرض أي تحذيرات للروابط الخارجية. هذا أقل أمانًا.';

  @override
  String get imageFileTooLarge =>
      'ملف الصورة كبير جدًا. يرجى اختيار ملف أصغر من 10 ميجابايت.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'الصور الرمزية المتحركة تتطلب Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'اللافتات المتحركة تتطلب Plutonium';

  @override
  String get animatedAvifNotSupported => 'ملفات AVIF المتحركة غير مدعومة';

  @override
  String get animatedAvifNotSupportedBody =>
      'قص وتدوير ملفات AVIF المتحركة غير مدعوم بعد. إذا تابعت، فسيتم تحميلها في شكلها الأصلي.';

  @override
  String get uploadAsIs => 'تحميل كما هو';

  @override
  String get croppingAnimatedNotSupported =>
      'قص الصور المتحركة غير مدعوم بعد. سيتم استخدام التحميل الأصلي.';

  @override
  String get cropAvatar => 'قص الصورة الرمزية';

  @override
  String get cropBanner => 'قص اللافتة';

  @override
  String get skip => 'تخطي';

  @override
  String get crop => 'قص';

  @override
  String get cropTouchHint => 'اقرص للتكبير واسحب لتغيير الموضع';

  @override
  String get cropMouseHint =>
      'اسحب الزوايا لتغيير الحجم واسحب من الداخل للتحريك';

  @override
  String get changeYourFluxerTag => 'تغيير اسم المستخدم';

  @override
  String get fluxerTagDescriptionBase =>
      'يمكن أن تتضمن أسماء المستخدمين أحرفًا (a-z, A-Z) وأرقامًا (0-9) وشرطات سفلية فقط. لا تميّز أسماء المستخدمين بين الأحرف الكبيرة والصغيرة.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'يمكن أن تحتوي أسماء المستخدمين على الأحرف (a-z، A-Z) والأرقام (0-9) والشرطات السفلية فقط. أسماء المستخدمين غير حساسة لحالة الأحرف. يمكنك اختيار أي علامة مكونة من 4 أرقام متاحة من #0000 إلى #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'يمكن أن تحتوي أسماء المستخدمين على الأحرف (a-z، A-Z) والأرقام (0-9) والشرطات السفلية فقط. أسماء المستخدمين غير حساسة لحالة الأحرف. يمكنك اختيار أي علامة مكونة من 4 أرقام متاحة من #0001 إلى #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'بين $min و $max حرفًا';
  }

  @override
  String get validationAllowedChars =>
      'الأحرف (a-z وA-Z) والأرقام (0-9) والشرطات السفلية (_) فقط';

  @override
  String get fluxerTagAlreadyTaken => 'اسم المستخدم هذا مُستخدَم بالفعل';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'علامة اسم المستخدم $username#$discriminator مأخوذة بالفعل. المتابعة ستعيد تعيين رقمك المميز تلقائيًا.';
  }

  @override
  String get customTagIsTemporary => 'العلامة المخصصة مؤقتة';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'علامتك المكونة من 4 أرقام متاحة فقط طالما أن اشتراك Plutonium الخاص بك نشط. عند انتهاء صلاحية اشتراكك في $date، ستعود علامتك إلى رقم عشوائي بعد فترة سماح مدتها 3 أيام.';
  }

  @override
  String get customTagTemporaryBody =>
      'علامتك المكونة من 4 أرقام متاحة فقط طالما أن اشتراك Plutonium الخاص بك نشط. عند انتهاء صلاحية اشتراكك، ستعود علامتك إلى رقم عشوائي بعد فترة سماح مدتها 3 أيام.';

  @override
  String get iUnderstandContinue => 'أتفهم، متابعة';

  @override
  String get premiumWarningPendingDiscriminator =>
      'إذا قمت بحفظ علامة اسم المستخدم هذه، فستعود علامتك المكونة من 4 أرقام إلى رقم عشوائي عند انتهاء اشتراك Plutonium الخاص بك. إذا فشل اشتراكك في التجديد، فستحصل على فترة سماح مدتها 3 أيام قبل تغيير العلامة.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'علامتك المكونة من 4 أرقام (#$discriminator) نشطة طالما أن اشتراك Plutonium الخاص بك نشط. إذا انتهى اشتراكك أو فشل في التجديد بعد فترة سماح مدتها 3 أيام، فستعود علامتك إلى رقم عشوائي.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'خصص علامتك المكونة من 4 أرقام أو احتفظ بها عند تغيير اسم المستخدم الخاص بك';

  @override
  String get fluxerTagUpdated => 'تم تحديث اسم المستخدم';

  @override
  String get fluxerTagUpdateFailed =>
      'فشل تحديث اسم المستخدم. يرجى المحاولة مرة أخرى.';

  @override
  String get continueAction => 'متابعة';

  @override
  String get profileCustomizationTitle => 'تخصيص الملف الشخصي';

  @override
  String get profileCustomizationDescription =>
      'عدّل مظهر ملفك الشخصي وشاهد معاينة مباشرة';

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get claimAccountToChangeFluxerTag =>
      'طالب بحسابك لتغيير اسم المستخدم الخاص بك';

  @override
  String get changeFluxerTag => 'تغيير اسم المستخدم';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'خصص علامة اسم المستخدم المكونة من 4 أرقام ($discriminator) كما تريد باستخدام Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'تغيير اسم المستخدم وعلامة اسم المستخدم المكونة من 4 أرقام';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'علامة اسم المستخدم المخصصة الخاصة بك ($discriminator) مرتبطة باشتراك Plutonium الخاص بك وستعود إلى علامة عشوائية إذا انتهت صلاحيتها.';
  }

  @override
  String get displayNameLabel => 'اسم العرض';

  @override
  String get pronounsLabel => 'الضمائر';

  @override
  String get avatarLabel => 'الصورة الرمزية';

  @override
  String get changeAvatar => 'تغيير الصورة الرمزية';

  @override
  String get removeAvatar => 'إزالة الصورة الرمزية';

  @override
  String get avatarDescription =>
      'PNG، JPEG، WebP، GIF. بحد أقصى 10 ميجابايت. موصى به: 512×512 بكسل';

  @override
  String get bannerLabel => 'لافتة';

  @override
  String get changeBanner => 'تغيير اللافتة';

  @override
  String get removeBanner => 'إزالة اللافتة';

  @override
  String get bannerDescription =>
      'PNG، JPEG، WebP، GIF. بحد أقصى 10 ميجابايت. الحد الأدنى: 960×540 بكسل (16:9)';

  @override
  String get accentColorLabel => 'لون التمييز';

  @override
  String get accentColorDescription =>
      'تخصيص لون الحدود واللافتة في ملفك الشخصي';

  @override
  String get aboutMeLabel => 'نبذة عني';

  @override
  String get aboutMeHelperText =>
      'يمكنك استخدام الروابط والرموز التعبيرية وتنسيق ماركداون.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'رموز تعبيرية';

  @override
  String get profileBadgesSettingsTitle => 'الشارات';

  @override
  String get profileBadgesSettingsDescription =>
      'اختر الشارات التي يراها الآخرون في ملفك الشخصي.';

  @override
  String get profileBadgesSettingsEmpty => 'ليست لديك أي شارات بعد.';

  @override
  String get profileBadgesSettingsLoadFailed => 'تعذّر تحميل شاراتك.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'إظهار $badgeLabel في ملفك الشخصي';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'عرض كل الشارات';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count شارة إضافية، عرض الكل',
      many: '+$count شارة إضافية، عرض الكل',
      few: '+$count شارات إضافية، عرض الكل',
      two: '+$count شارتان إضافيتان، عرض الكل',
      one: '+$count شارة إضافية، عرض الكل',
      zero: '+$count شارة إضافية، عرض الكل',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'يظهر فقط عندما تكون شارة Visionary ظاهرة وغير معروضة كاشتراك.';

  @override
  String get plutoniumBadgePrivacyTitle => 'خصوصية شارة Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'تحكم في كيفية عرض شارة Plutonium الخاصة بك للآخرين';

  @override
  String get hidePlutoniumBadgeLabel => 'إخفاء شارة Plutonium بالكامل';

  @override
  String get hidePlutoniumBadgeDescription =>
      'إخفاء شارة Plutonium الخاصة بك تمامًا عن المستخدمين الآخرين';

  @override
  String get hidePlutoniumPurchaseDate => 'إخفاء تاريخ شراء Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'إخفاء تاريخ شراء Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'إزالة تاريخ شراء Plutonium من شارتك';

  @override
  String get maskVisionaryAsSubscription => 'إظهار Visionary كاشتراك';

  @override
  String get maskVisionaryDescription =>
      'إظهار اشتراكك في Visionary كاشتراك عادي بدلاً من ذلك';

  @override
  String get hideVisionaryIdBadge => 'إخفاء شارة Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'إخفاء شارة معرف Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'إزالة شارة Visionary ID الخاصة بك';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass منذ $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'إظهار الشارة في ملفي الشخصي';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'إخفاء موعد حصولك على $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'إخفاء عدد Operator Pass لديك';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG، PNG، WebP. بحد أقصى 10 ميجابايت. موصى به: 512×512 بكسل. تتطلب الصور الرمزية المتحركة (GIF) Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'خصص ملفك الشخصي بشعار ثابت أو متحرك لجعله مميزًا.';

  @override
  String get getPlutonium => 'احصل على Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'لا يمكن شراء Plutonium في هذا الإصدار من التطبيق.';

  @override
  String get profilePreviewLabel => 'معاينة';

  @override
  String get profilePreviewMessage => 'رسالة';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'عضو في $productName منذ';
  }

  @override
  String get unclaimedAccountTitle => 'حساب غير مُطالَب به';

  @override
  String get unclaimedAccountDescription =>
      'لم يتم المطالبة بحسابك بعد. بدون بريد إلكتروني وكلمة مرور، قد تفقد الوصول. طالب بحسابك الآن لتأمينه.';

  @override
  String get claimAccount => 'المطالبة بالحساب';

  @override
  String get profileTypeLabel => 'نوع الملف الشخصي';

  @override
  String get profileTypeGlobal => 'الملف الشخصي العام';

  @override
  String get profileTypeGuildDescription =>
      'أنت تعدّل ملفك الشخصي الخاص بهذا المجتمع. سيظهر هذا الملف الشخصي في هذا المجتمع فقط وسيحل محل ملفك الشخصي العام.';

  @override
  String get communityNicknameLabel => 'الاسم المستعار في المجتمع';

  @override
  String get perGuildPremiumUpsellText =>
      'يتطلب تخصيص اللافتة ولون التمييز والنبذة الشخصية لكل مجتمع على حدة Plutonium. الأسماء المستعارة والصور الرمزية والضمائر في المجتمعات مجانية للجميع. تتطلب الصور الرمزية المتحركة Plutonium.';

  @override
  String get avatarModeInherit => 'استخدام الملف الشخصي العام';

  @override
  String get avatarModeCustom => 'استخدام صورة مخصصة';

  @override
  String get avatarModeUnset => 'عدم الإظهار';

  @override
  String get profileSavedToast => 'تم تحديث الملف الشخصي';

  @override
  String get sudoTitle => 'تحقق من هويتك';

  @override
  String get sudoDescription => 'يتطلب هذا الإجراء التحقق للمتابعة.';

  @override
  String get sudoAuthenticatorCode => 'رمز المصادقة';

  @override
  String get sudoMethodPassword => 'كلمة المرور';

  @override
  String get sudoMethodTotp => 'تطبيق المصادقة';

  @override
  String get sudoVerificationFailed => 'فشل التحقق. يرجى المحاولة مرة أخرى.';

  @override
  String get sudoWrongPassword => 'كلمة المرور هذه غير صحيحة. حاول مرة أخرى.';

  @override
  String get sudoEmailCodeSend => 'أرسل لي رمزًا عبر البريد الإلكتروني';

  @override
  String get sudoEmailCodeSent =>
      'أرسلنا رمزًا مكونًا من 6 أرقام إلى عنوان بريدك الإلكتروني.';

  @override
  String get sudoEmailCodeLabel => 'الرمز من البريد الإلكتروني';

  @override
  String get sudoEmailCodeResend => 'إرسال رمز جديد';

  @override
  String get sudoSsoReauthHint => 'سجّل الدخول مرة أخرى لتأكيد هويتك.';

  @override
  String get sudoSsoReauthButtonGeneric => 'سجّل الدخول مرة أخرى';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'تسجيل الدخول باستخدام $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'سجّلت الدخول إلى حساب مختلف. سجّل الدخول بالحساب الذي تستخدمه هنا.';

  @override
  String get sudoPasskeyUnavailable =>
      'مفاتيح المرور من هذا المثيل لا تعمل في هذا التطبيق. استخدم تطبيق المصادقة أو رمزًا احتياطيًا، أو أكّد عبر الويب.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'الحساب';

  @override
  String get securityAccountDescription =>
      'إدارة بريدك الإلكتروني وكلمة المرور وإعدادات حسابك';

  @override
  String get securitySectionTitle => 'الأمان';

  @override
  String get securitySectionDescription =>
      'احمِ حسابك بالمصادقة الثنائية ومفاتيح المرور';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'احمِ حسابك بالمصادقة الثنائية';

  @override
  String get securityLoginEmailSectionTitle => 'إعدادات البريد الإلكتروني';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'إدارة عنوان البريد الإلكتروني الذي تستخدمه لتسجيل الدخول إلى $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'عنوان البريد الإلكتروني';

  @override
  String get securityLoginNoEmailSet => 'لم يتم تعيين عنوان بريد إلكتروني';

  @override
  String get securityLoginChangeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get securityLoginAddEmail => 'إضافة بريد إلكتروني';

  @override
  String get securityLoginReveal => 'إظهار';

  @override
  String get securityLoginHide => 'إخفاء';

  @override
  String get securityLoginPasswordSectionTitle => 'كلمة المرور';

  @override
  String get securityLoginPasswordSectionDescription =>
      'غيّر كلمة المرور الخاصة بك للحفاظ على أمان حسابك';

  @override
  String get securityLoginCurrentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'آخر تغيير: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'آخر تغيير: لم يتم التغيير قط';

  @override
  String get securityLoginNoPasswordSet => 'لم يتم تعيين كلمة مرور';

  @override
  String get securityLoginChangePassword => 'تغيير كلمة المرور';

  @override
  String get securityLoginSetPassword => 'تعيين كلمة المرور';

  @override
  String get passwordChangeTitle => 'تغيير كلمة المرور';

  @override
  String get passwordChangeIntroDescription =>
      'سنرسل رمز تحقق إلى عنوان بريدك الإلكتروني لتأكيد هويتك قبل تغيير كلمة المرور.';

  @override
  String get passwordChangeStart => 'ابدأ';

  @override
  String get passwordChangeVerifyTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get passwordChangeVerifyDescription =>
      'أدخل رمز التحقق المرسل إلى عنوان بريدك الإلكتروني.';

  @override
  String get passwordChangeVerificationCode => 'رمز التحقق';

  @override
  String get passwordChangeVerify => 'تحقق';

  @override
  String get passwordChangeNewPasswordTitle => 'تعيين كلمة مرور جديدة';

  @override
  String get passwordChangeNewPasswordDescription =>
      'أدخل كلمة المرور الجديدة أدناه.';

  @override
  String get passwordChangeNewPassword => 'كلمة مرور جديدة';

  @override
  String get passwordChangeConfirmPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordChangeSubmit => 'تغيير كلمة المرور';

  @override
  String get passwordChangeSuccess => 'تم تغيير كلمة المرور';

  @override
  String get passwordChangePasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get passwordChangeInvalidCode => 'الرمز غير صالح أو منتهي الصلاحية';

  @override
  String get emailChangeTitle => 'تغيير البريد الإلكتروني';

  @override
  String get emailChangeIntroDescription =>
      'سنرسل رموز تحقق للتحقق من هويتك قبل تغيير عنوان بريدك الإلكتروني.';

  @override
  String get emailChangeStart => 'ابدأ';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'التحقق من البريد الإلكتروني الحالي';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'أدخل رمز التحقق المرسل إلى عنوان بريدك الإلكتروني الحالي.';

  @override
  String get emailChangeNewEmailTitle => 'أدخل بريدًا إلكترونيًا جديدًا';

  @override
  String get emailChangeNewEmailDescription =>
      'أدخل عنوان البريد الإلكتروني الجديد الذي ترغب في استخدامه.';

  @override
  String get emailChangeNewEmailLabel => 'بريد إلكتروني جديد';

  @override
  String get emailChangeNewEmailSubmit => 'إرسال رمز التحقق';

  @override
  String get emailChangeVerifyNewTitle => 'التحقق من البريد الإلكتروني الجديد';

  @override
  String get emailChangeVerifyNewDescription =>
      'أدخل رمز التحقق المرسل إلى عنوان بريدك الإلكتروني الجديد.';

  @override
  String get emailChangeSuccess => 'تم تغيير البريد الإلكتروني';

  @override
  String get emailChangeInvalidCode => 'الرمز غير صالح أو منتهي الصلاحية';

  @override
  String get resend => 'إعادة الإرسال';

  @override
  String resendCountdown(int seconds) {
    return 'إعادة الإرسال ($seconds ثانية)';
  }

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get verify => 'تحقق';

  @override
  String get enable => 'تمكين';

  @override
  String get disable => 'تعطيل';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get securityTfaSectionTitle => 'المصادقة الثنائية';

  @override
  String get securityTfaSectionDescription => 'أضف طبقة أمان إضافية إلى حسابك';

  @override
  String get securityTfaAuthenticatorApp => 'تطبيق المصادقة';

  @override
  String get securityTfaAuthenticatorEnabled => 'تم تفعيل المصادقة الثنائية';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'استخدم تطبيق مصادقة لإنشاء رموز للمصادقة الثنائية';

  @override
  String get securityTfaBackupCodes => 'الرموز الاحتياطية';

  @override
  String get securityTfaBackupCodesDescription =>
      'عرض رموزك الاحتياطية وإدارتها لاستعادة الحساب';

  @override
  String get securityTfaViewCodes => 'عرض الرموز';

  @override
  String get securityPasskeysSectionTitle => 'مفاتيح المرور';

  @override
  String get securityPasskeysSectionDescription =>
      'استخدم المفاتيح المرجعية لتسجيل الدخول بدون كلمة مرور والمصادقة الثنائية';

  @override
  String get securityPasskeysRegistered => 'مفاتيح المرور المسجلة';

  @override
  String get securityPasskeysNone => 'لم يتم تسجيل أي مفاتيح مرجعية';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مفاتيح مرجعية',
      one: 'مفتاح مرجعي',
    );
    return '$count $_temp0 مسجل (بحد أقصى 10)';
  }

  @override
  String get securityPasskeysAdd => 'إضافة مفتاح مرور';

  @override
  String securityPasskeysAdded(String date) {
    return 'تمت الإضافة: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'آخر استخدام: $date';
  }

  @override
  String get securityPasskeysRename => 'إعادة تسمية';

  @override
  String get securityPasskeysDeleteTitle => 'حذف مفتاح المرور';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'هل أنت متأكد أنك تريد حذف المفتاح المرجعي \"$name\"؟';
  }

  @override
  String get securityPasskeyNameTitle => 'تسمية مفتاح المرور';

  @override
  String get securityPasskeyNameLabel => 'اسم مفتاح المرور';

  @override
  String get securityPasskeyNameHint =>
      'مثال: YubiKey، أو iPhone، أو حاسوب العمل';

  @override
  String get securityClaimTitle => 'ميزات الأمان';

  @override
  String get securityClaimDescription =>
      'طالب بحسابك للوصول إلى ميزات الأمان مثل المصادقة الثنائية ومفاتيح المرور.';

  @override
  String get securityVerifyEmailRequired =>
      'يجب عليك التحقق من عنوان بريدك الإلكتروني قبل إعداد المصادقة الثنائية أو المفاتيح السرية.';

  @override
  String get totpEnableTitle => 'إعداد تطبيق المصادقة';

  @override
  String get totpEnableDescription =>
      'امسح رمز الاستجابة السريعة ضوئيًا باستخدام تطبيق المصادقة الخاص بك لإنشاء رموز للمصادقة الثنائية.';

  @override
  String get totpEnableCodeLabel => 'الرمز';

  @override
  String get totpEnableCodeHint =>
      'أدخل الرمز المكون من 6 أرقام من تطبيق المصادقة الخاص بك';

  @override
  String get totpEnableSuccess => 'تم تمكين المصادقة الثنائية';

  @override
  String get totpDisableTitle => 'إزالة تطبيق المصادقة';

  @override
  String get totpDisableDescription =>
      'أدخل الرمز المكون من 6 أرقام من تطبيق المصادقة الخاص بك لتعطيل المصادقة الثنائية.';

  @override
  String get totpDisableSuccess => 'تم تعطيل المصادقة الثنائية';

  @override
  String get backupCodesTitle => 'الرموز الاحتياطية';

  @override
  String get backupCodesWarning =>
      'إذا فقدت الوصول إلى تطبيق المصادقة الخاص بك ولم يكن لديك هذه الرموز، فسيتم قفل حسابك بشكل دائم. قم بتنزيلها أو نسخها الآن وقم بتخزينها في مكان آمن.';

  @override
  String get backupCodesCopy => 'نسخ';

  @override
  String get backupCodesCopied => 'تم نسخ رموز النسخ الاحتياطي إلى الحافظة';

  @override
  String get backupCodesAcknowledge =>
      'لقد قمت بتنزيل أو نسخ رموز النسخ الاحتياطي الخاصة بي وتخزينها في مكان آمن.';

  @override
  String get backupCodesDone => 'تم';

  @override
  String get dangerZoneSectionTitle => 'منطقة الخطر';

  @override
  String get dangerZoneSectionDescription => 'إجراءات لا رجعة فيها ومدمرة';

  @override
  String get dangerZoneDisableTitle => 'تعطيل الحساب';

  @override
  String get dangerZoneDisableDescription =>
      'تعطيل حسابك مؤقتًا. يمكنك إعادة تنشيطه لاحقًا بتسجيل الدخول مرة أخرى.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'احذف حسابك وبياناتك الشخصية. يمكنك حذف رسائلك أيضًا.';

  @override
  String get dangerZoneDeleteIntro =>
      'سيُحذف حسابك وملفك الشخصي وبياناتك الشخصية. الرسائل التي لا تحذفها تبقى حيث أرسلتها، بدون اسمك أو ملفك الشخصي.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'احذف رسائلي أيضًا';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'يحذف كل رسالة أرسلتها في الرسائل المباشرة والمحادثات الجماعية والمجتمعات، مع حسابك.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'للاحتفاظ بنسخة من بياناتك، اطلب تصديرًا من $privacyDashboard أولاً.';
  }

  @override
  String get dangerZoneDeleteLater => 'الحذف بعد 14 يومًا';

  @override
  String get dangerZoneDeleteLaterHint =>
      'يمكنك الإلغاء بتسجيل الدخول خلال الأيام الـ14.';

  @override
  String get dangerZoneDeleteSchedule => 'جدولة الحذف';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'سيُحذف حسابك بعد انقضاء فترة الانتظار الخاصة بهذا المثيل. يؤدي تسجيل الدخول قبل ذلك إلى إلغاء الحذف.';

  @override
  String get dangerZoneDeleteNow => 'الحذف الآن';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'هل تريد حذف حسابك الآن؟';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'سيُحذف حسابك فورًا ولا يمكن استعادته.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'تتم فوترة اشتراكك في Plutonium عن طريق Apple. حذف حسابك لا يلغي الاشتراك، لذا ألغِه في App Store أولاً.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'تتم فوترة اشتراكك في Plutonium عن طريق Google Play. حذف حسابك لا يلغي الاشتراك، لذا ألغِه في Google Play أولاً.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'سيؤدي تعطيل حسابك إلى تسجيل خروجك من جميع الجلسات. يمكنك إعادة تمكين حسابك في أي وقت عن طريق تسجيل الدخول مرة أخرى.';

  @override
  String get dangerZoneDeleteTitle => 'حذف الحساب';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'لا يمكن حذف الحساب';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'أنت تملك هذه المجتمعات. احذف كلاً منها، أو انقل ملكيته إلى عضو آخر، قبل حذف حسابك.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'انقر على مجتمع لفتح إعداداته. ستجد «حذف المجتمع» في الأسفل. لنقل ملكيته، افتح «الأعضاء»، وانقر على عضو، ثم انقر على النقاط الثلاث في ملفه الشخصي واختر «نقل الملكية».';

  @override
  String get claimAccountTitle => 'المطالبة بحسابك';

  @override
  String get claimAccountDescription =>
      'طالب بحسابك بإضافة بريد إلكتروني وكلمة مرور. سنرسل رمز تحقق لتأكيد بريدك الإلكتروني قبل الإتمام.';

  @override
  String get claimAccountEmailLabel => 'البريد الإلكتروني';

  @override
  String get claimAccountPasswordLabel => 'كلمة المرور';

  @override
  String get claimAccountSendCode => 'إرسال الرمز';

  @override
  String get claimAccountVerifyDescription =>
      'أدخل الرمز الذي أرسلناه إلى بريدك الإلكتروني للتحقق منه. سيتم تعيين كلمة مرورك بمجرد تأكيد الرمز.';

  @override
  String get claimAccountSuccess => 'تمت المطالبة بالحساب بنجاح';

  @override
  String get genericError => 'حدث خطأ';

  @override
  String get networkErrorMessage => 'حدث خطأ ما. يُرجى المحاولة مرة أخرى.';

  @override
  String get invalidCode => 'رمز غير صالح';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count عامًا',
      one: 'قبل عام واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count شهرًا',
      one: 'قبل شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يومًا',
      one: 'قبل يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعة',
      one: 'قبل ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقيقة',
      one: 'قبل دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count أسابيع',
      one: 'منذ أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count دقائق',
      one: 'في دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count ساعات',
      one: 'خلال ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count أيام',
      one: 'في يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count أسابيع',
      one: 'في أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count أشهر',
      one: 'في شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في غضون $count أعوام',
      one: 'في عام واحد',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'الآن';

  @override
  String get authorizedAppsTitle => 'التطبيقات المصرّح بها';

  @override
  String authorizedAppsDescription(String productName) {
    return 'تم منح هذه التطبيقات حق الوصول إلى حساب $productName الخاص بك.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'لا توجد تطبيقات مصرّح بها';

  @override
  String get authorizedAppsEmptyDescription =>
      'لم تسمح لأي تطبيقات بالوصول إلى حسابك.';

  @override
  String get authorizedAppsLoadError => 'تعذر تحميل التطبيقات المصرح بها';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'تم التفويض في $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'الأذونات الممنوحة';

  @override
  String get authorizedAppsRevoke => 'إلغاء الدعوة';

  @override
  String get authorizedAppsRevokeTitle => 'إلغاء وصول التطبيق';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'هل أنت متأكد أنك تريد إلغاء الوصول لـ $appName؟ لن يتمكن هذا التطبيق من الوصول إلى حسابك بعد الآن.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'الوصول إلى معلومات ملفك الشخصي الأساسية (اسم المستخدم، الصورة الرمزية، إلخ)';

  @override
  String get authorizedAppsScopeEmail => 'عرض عنوان بريدك الإلكتروني';

  @override
  String get authorizedAppsScopeGuilds => 'عرض المجتمعات التي أنت عضو فيها';

  @override
  String get authorizedAppsScopeConnections => 'عرض حساباتك المتصلة';

  @override
  String get authorizedAppsScopeBot => 'إضافة بوت إلى مجتمع بالأذونات المطلوبة';

  @override
  String get authorizedAppsScopeAdmin => 'الوصول إلى نقاط النهاية الإدارية';

  @override
  String get applicationsTitle => 'التطبيقات';

  @override
  String get applicationsCreate => 'إنشاء تطبيق';

  @override
  String get applicationsCreateSubmit => 'إنشاء';

  @override
  String get applicationsCreateClaimTooltip => 'طالب بحسابك لإنشاء التطبيقات.';

  @override
  String applicationsDocsLink(String domain) {
    return 'قراءة الوثائق ($domain)';
  }

  @override
  String get applicationsLoadError => 'تعذر تحميل التطبيقات';

  @override
  String get applicationsLoadErrorDescription =>
      'تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get applicationsEmptyTitle => 'لا توجد تطبيقات بعد';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'أنشئ تطبيقك الأول للبدء باستخدام $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'تم الإنشاء $date';
  }

  @override
  String get applicationsName => 'اسم التطبيق';

  @override
  String get applicationsNameHint => 'تطبيقي';

  @override
  String get applicationsNameRequired => 'اسم التطبيق مطلوب';

  @override
  String get applicationsBackToList => 'العودة إلى القائمة';

  @override
  String get applicationsDetailLoadError => 'تعذر تحميل هذا التطبيق';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'حاول مرة أخرى أو ارجع إلى قائمة التطبيقات.';

  @override
  String get applicationsId => 'معرف التطبيق';

  @override
  String get applicationsCopyId => 'نسخ المعرف';

  @override
  String get applicationsSecretsTitle => 'الأسرار والرموز المميّزة';

  @override
  String get applicationsSecretsDescription =>
      'حافظ على سريتها. ستؤدي إعادة الإنشاء إلى تعطيل عمليات التكامل الحالية.';

  @override
  String get applicationsClientSecret => 'سر العميل';

  @override
  String get applicationsBotToken => 'رمز البوت';

  @override
  String get applicationsRegenerate => 'إعادة إنشاء';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'هل تريد إعادة إنشاء سر العميل؟';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'هل تريد إعادة إنشاء رمز البوت؟';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'ستؤدي إعادة الإنشاء إلى إبطال السر الحالي. حدّث أي كود يستخدم القيمة القديمة.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'ستؤدي إعادة الإنشاء إلى إبطال الرمز الحالي. حدّث أي كود يستخدم القيمة القديمة.';

  @override
  String get applicationsClientSecretRegenerated =>
      'تم تجديد سر العميل. حدّث أي كود يستخدم السر القديم.';

  @override
  String get applicationsBotTokenRegenerated =>
      'تم تجديد رمز البوت. حدّث أي كود يستخدم الرمز القديم.';

  @override
  String get applicationsRegenerateFailed => 'تعذّرت إعادة إنشاء المفتاح السري';

  @override
  String get applicationsInfoTitle => 'معلومات التطبيق';

  @override
  String get applicationsInfoDescription =>
      'الإعدادات الأساسية وعناوين URI لإعادة التوجيه المسموح بها.';

  @override
  String get applicationsPublicBot => 'بوت عام';

  @override
  String get applicationsPublicBotDescription =>
      'السماح لأي شخص بدعوة هذا البوت إلى مجتمعاته.';

  @override
  String get applicationsRequireCodeGrant => 'اشتراط منح رمز التفويض في OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'يتطلب عنوان URI لإعادة التوجيه ورمز تفويض عند دعوة هذا البوت.';

  @override
  String get applicationsRedirectUris => 'عناوين URI لإعادة التوجيه';

  @override
  String get applicationsAddRedirect => 'إضافة رابط إعادة توجيه';

  @override
  String get applicationsDeleteRedirect => 'حذف عنوان URI لإعادة التوجيه';

  @override
  String get applicationsBotProfileTitle => 'ملف البوت الشخصي';

  @override
  String get applicationsBotProfileDescription =>
      'الصورة الرمزية والعلامة وتفاصيل إضافية للملف الشخصي لبوتك.';

  @override
  String get applicationsBotAvatar => 'صورة البوت الرمزية';

  @override
  String get applicationsUsernameRequired => 'اسم المستخدم مطلوب';

  @override
  String get applicationsUsernameTooLong =>
      'يجب ألا يتجاوز اسم المستخدم 32 حرفًا';

  @override
  String get applicationsUsernameInvalid =>
      'يمكن أن يحتوي اسم المستخدم على أحرف وأرقام وشرطات سفلية فقط';

  @override
  String get applicationsBotUsername => 'اسم مستخدم البوت';

  @override
  String get applicationsDiscriminator => 'المميّز';

  @override
  String get applicationsBotBio => 'نبذة عن البوت';

  @override
  String get applicationsBotBioHint => 'بوت مفيد يقوم بأشياء مذهلة!';

  @override
  String get applicationsNoBotBanner => 'لا توجد لافتة للبوت';

  @override
  String get applicationsFriendlyBot => 'بوت يقبل الصداقة';

  @override
  String get applicationsFriendlyBotDescription =>
      'السماح للمستخدمين بإرسال طلبات صداقة لهذا البوت للموافقة اليدوية.';

  @override
  String get applicationsManualFriendApproval =>
      'اشتراط الموافقة اليدوية على طلبات الصداقة';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'تتطلب طلبات الصداقة المرسلة إلى هذا البوت موافقة يدوية.';

  @override
  String get applicationsOauthBuilderTitle => 'أداة إنشاء رابط OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'أنشئ عنوان URL للتفويض باستخدام النطاقات والأذونات.';

  @override
  String get applicationsScopes => 'نطاقات الصلاحيات';

  @override
  String get applicationsRedirectUri => 'عنوان URI لإعادة التوجيه';

  @override
  String get applicationsSelectRedirectUri => 'اختر عنوان URI لإعادة التوجيه';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'عنوان URI لإعادة التوجيه مطلوب لأن هذا البوت يتطلب منح رمز OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'عنوان URI لإعادة التوجيه مطلوب عند عدم الاقتصار على نطاق bot.';

  @override
  String get applicationsBotPermissions => 'أذونات البوت';

  @override
  String get applicationsAuthorizeUrl => 'رابط التفويض';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'حدد النطاقات (وعنوان URI لإعادة التوجيه إذا لزم الأمر)';

  @override
  String get applicationsCopyAuthorizeUrl => 'نسخ رابط التفويض';

  @override
  String get applicationsCopiedUrl => 'تم نسخ الرابط إلى الحافظة';

  @override
  String get applicationsDangerTitle => 'منطقة الخطر';

  @override
  String get applicationsDangerSubtitle =>
      'لا يمكن التراجع عن هذا الإجراء. يؤدي حذف التطبيق أيضًا إلى حذف البوت الخاص به.';

  @override
  String get applicationsDangerHelper =>
      'بعد الحذف، ستتم إزالة التطبيق وبيانات اعتماده نهائيًا.';

  @override
  String get applicationsDelete => 'حذف التطبيق';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'هل أنت متأكد أنك تريد حذف $name؟ لا يمكن التراجع عن هذا الإجراء. سيتم حذف جميع البيانات المرتبطة، بما في ذلك مستخدم الروبوت، نهائيًا.';
  }

  @override
  String get applicationsDeleteFailed => 'تعذّر حذف التطبيق';

  @override
  String get applicationsUpdated => 'تم تحديث التطبيق بنجاح';

  @override
  String get applicationsNoChanges => 'لا توجد تغييرات لحفظها';

  @override
  String get applicationsSearchBots => 'التطبيقات والبوتات';

  @override
  String get applicationsSearchBotsDescription =>
      'إنشاء التطبيقات والبوتات لحسابك وإدارتها';

  @override
  String get applicationsSearchInfoDescription =>
      'تعديل أساسيات التطبيق وعناوين URI لإعادة التوجيه';

  @override
  String get applicationsSearchBotProfileDescription =>
      'تعديل صورة البوت الرمزية، والعلامة، والنبذة، واللافتة، وسلوك طلبات الصداقة';

  @override
  String get applicationsSearchOauthDescription =>
      'إنشاء رابط تفويض بالنطاقات وعناوين إعادة التوجيه وأذونات البوت';

  @override
  String get applicationsSearchSecretsDescription =>
      'عرض وإعادة إنشاء أسرار العميل ورموز البوت';

  @override
  String get applicationsSearchBotsKeyword => 'البوتات';

  @override
  String get applicationsSearchDocumentation => 'الوثائق';

  @override
  String get blockedUsersTitle => 'المستخدمون المحظورون';

  @override
  String get blockedUsersDescription =>
      'لا يمكن للمستخدمين المحظورين إرسال طلبات صداقة أو رسائل مباشرة إليك.';

  @override
  String get blockedUsersEmptyTitle => 'لا يوجد مستخدمون محظورون';

  @override
  String get blockedUsersEmptyDescription => 'لم تحظر أي شخص بعد.';

  @override
  String get blockedUsersLoadError => 'فشل تحميل المستخدمين المحظورين';

  @override
  String get blockedUsersUnblock => 'إلغاء الحظر';

  @override
  String get blockedUsersUnblockTitle => 'إلغاء حظر المستخدم';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'هل أنت متأكد أنك تريد إلغاء حظر $username؟';
  }

  @override
  String get blockedUsersCopyTag => 'نسخ اسم المستخدم';

  @override
  String get blockedUsersCopyId => 'نسخ معرف المستخدم';

  @override
  String get userProfileLoadError => 'تعذر تحميل الملف الشخصي';

  @override
  String get userProfileLoading => 'جارٍ تحميل الملف الشخصي';

  @override
  String get userProfileRetry => 'إعادة المحاولة';

  @override
  String get userProfileMessage => 'رسالة';

  @override
  String get userProfileVoiceCall => 'مكالمة صوتية';

  @override
  String get userProfileVideoCall => 'مكالمة فيديو';

  @override
  String get userProfileEditProfile => 'تعديل الملف الشخصي';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'فريق عمل $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'فريق مجتمع $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'شريك $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'صائد أخطاء $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'مشترك في $premiumProductFullName منذ $date';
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
    return '$productName رؤيوي منذ $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'معرّف Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'الأصدقاء المشتركون ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'المجتمعات المشتركة ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'الأصدقاء المشتركون';

  @override
  String get userProfileMutualCommunitiesTitle => 'المجتمعات المشتركة';

  @override
  String get userProfileNoMutualFriends => 'لم يتم العثور على أصدقاء مشتركين.';

  @override
  String get userProfileNoMutualCommunities =>
      'لم يتم العثور على مجتمعات مشتركة.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'الاسم المستعار: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'فتح رسالة مباشرة';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'لقد قمت بحظر $username. لن تتمكن من إرسال رسائل ما لم تقم بإلغاء الحظر.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'إلغاء الحظر';

  @override
  String get userProfileOpenDm => 'فتح رسالة مباشرة';

  @override
  String get userProfileNoteTitle => 'ملاحظة';

  @override
  String get userProfileNoteVisibility => '(مرئية لك فقط)';

  @override
  String get userProfileNoteSave => 'حفظ';

  @override
  String get userProfileNoteDelete => 'حذف';

  @override
  String get userProfileMemberSince => 'عضو منذ';

  @override
  String get userProfileAboutMe => 'نبذة عني';

  @override
  String get userProfileRoles => 'الأدوار';

  @override
  String get memberRoleAdd => 'إضافة دور';

  @override
  String memberRoleRemove(String roleName) {
    return 'إزالة الدور $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'ليس لدى هذا المستخدم أي أدوار في هذا المجتمع.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'لا توجد أدوار بعد. أضف أدوارًا في $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'لا توجد أدوار متاحة';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'لا توجد أدوار لتعيينها في هذا المجتمع في الوقت الحالي، ولكن يمكنك إنشاء دور جديد في $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'إعدادات المجتمع';

  @override
  String get guildSettingsRolesTab => 'الأدوار';

  @override
  String get memberRolesConfirmOk => 'حسنًا';

  @override
  String get userProfileLocalTime => 'التوقيت المحلي';

  @override
  String get profileLocalTimeSettingsTitle => 'الوقت المحلي في الملف الشخصي';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'حدّد منطقتك الزمنية مرة واحدة ليُبقي $productName فارق توقيتك عن UTC محدّثًا عند تغيّر التوقيت الصيفي. لا يرى الآخرون إلا فارق توقيتك عن UTC، وليس معرف منطقتك الزمنية الدقيق.';
  }

  @override
  String get profileLocalTimeEditButton => 'تعديل التوقيت المحلي للملف الشخصي';

  @override
  String get profileLocalTimeTimezoneLabel => 'المنطقة الزمنية';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'اختر المنطقة الزمنية التي يستخدمها $productName لحساب الإزاحة عن التوقيت العالمي المنسق (UTC) لعرض الوقت المحلي في ملفك الشخصي.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'البحث عن المناطق الزمنية';

  @override
  String get profileLocalTimeNotSet => 'غير محدد';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'لا يرى الآخرون إزاحتك الحالية عن التوقيت العالمي المنسق (UTC) إلا عندما تختار مشاركة الوقت المحلي في ملفك الشخصي. ولا يرون معرف منطقتك الزمنية الدقيق، مثل $timezoneIdentifierExample. يخزّن $productName هذا المعرف فقط لكي تُحدَّث الإزاحة تلقائيًا عند تغيّر التوقيت الصيفي.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'الجميع';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'السماح لأي شخص يمكنه عرض ملفك الشخصي بالكامل برؤية وقتك المحلي';

  @override
  String get profileLocalTimePrivacyFriends => 'الأصدقاء';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'السماح لأصدقائك برؤية توقيتك المحلي';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'أعضاء المجتمع';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'السماح لأعضاء المجتمعات التي تنتمي إليها برؤية توقيتك المحلي';

  @override
  String get userProfileSameTimeAsYou => 'نفس توقيتك';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'يسبق توقيتك بـ $duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'يتأخر عن توقيتك بـ $duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعات',
      one: 'ساعة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقائق',
      one: 'دقيقة واحدة',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعات',
      one: 'ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقائق',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'نسخ اسم المستخدم';

  @override
  String get userProfileCopyUserId => 'نسخ معرف المستخدم';

  @override
  String get userProfileViewMainProfile => 'عرض الملف الشخصي الرئيسي';

  @override
  String get userProfileViewCommunityProfile => 'عرض الملف الشخصي في المجتمع';

  @override
  String get userProfileBlockUser => 'حظر المستخدم';

  @override
  String get userProfileUnblockUser => 'إلغاء حظر المستخدم';

  @override
  String get userProfileRemoveFriend => 'إزالة صديق';

  @override
  String get userProfileBlockConfirmTitle => 'حظر المستخدم';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد حظر $username؟';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'إلغاء حظر المستخدم';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد إلغاء حظر $username؟';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'إزالة صديق';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد إزالة $username كصديق؟';
  }

  @override
  String get userProfileFailedSaveNote => 'فشل حفظ الملاحظة';

  @override
  String get userProfileChangeNickname => 'تغيير الاسم المستعار';

  @override
  String get userProfileKick => 'طرد';

  @override
  String get userProfileBan => 'حظر';

  @override
  String get userProfileTimeout => 'مهلة';

  @override
  String get userProfileRemoveTimeout => 'إزالة المهلة';

  @override
  String get userProfileTransferOwnership => 'نقل الملكية';

  @override
  String get userProfileReportMessage => 'الإبلاغ عن الرسالة';

  @override
  String get userProfileReportUserProfile => 'الإبلاغ عن الملف الشخصي';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'طرد $username؟';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'هل أنت متأكد أنك تريد طرد $username؟ يمكنهم الانضمام مرة أخرى بدعوة جديدة.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'إزالة حظر الكتابة؟';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'إزالة حظر الكتابة ستسمح لـ $username بإرسال الرسائل، والتفاعل، والانضمام إلى قنوات الصوت مرة أخرى.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'نقل الملكية؟';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'نقل ملكية هذا المجتمع إلى $username؟ هذا الإجراء لا رجعة فيه وستفقد جميع امتيازات المالك.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'حظر $username';
  }

  @override
  String get userProfileBanDurationLabel => 'مدة الحظر';

  @override
  String get userProfileBanCustomSecondsLabel => 'مدة مخصصة (بالثواني)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'أي قيمة من $min إلى $max ثانية';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'حذف سجل الرسائل';

  @override
  String get userProfileBanDeleteNone => 'عدم حذف أي رسالة';

  @override
  String get userProfileBanDelete24h => 'آخر 24 ساعة';

  @override
  String get userProfileBanDelete7d => 'آخر 7 أيام';

  @override
  String get userProfileBanReasonLabel => 'السبب (اختياري)';

  @override
  String get userProfileBanReasonHint => 'أدخل سبب الحظر';

  @override
  String get userProfileBanSubmit => 'حظر العضو';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'حظر كتابة $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'مدة المهلة';

  @override
  String get userProfileTimeoutSubmit => 'حظر العضو من الكتابة';

  @override
  String get userProfileNicknameLabel => 'الاسم المستعار';

  @override
  String get userProfileNicknameHint => 'أدخل اسمًا مستعارًا';

  @override
  String get userProfileNicknameSave => 'حفظ';

  @override
  String userProfileKickSuccess(String username) {
    return 'تم طرد $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'تم حظر $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'تم حظر $username من الكتابة';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'تمت إزالة حظر الكتابة عن $username';
  }

  @override
  String get userProfileNicknameSuccess => 'تم تحديث الاسم المستعار';

  @override
  String get userProfileTransferSuccess => 'تم نقل الملكية';

  @override
  String get durationPermanent => 'دائم';

  @override
  String get duration60Seconds => '60 ثانية';

  @override
  String get duration5Minutes => '5 دقائق';

  @override
  String get duration10Minutes => '10 دقائق';

  @override
  String get duration1Hour => 'ساعة واحدة';

  @override
  String get duration12Hours => '12 ساعة';

  @override
  String get duration1Day => 'يوم واحد';

  @override
  String get duration3Days => '3 أيام';

  @override
  String get duration5Days => '5 أيام';

  @override
  String get duration1Week => 'أسبوع واحد';

  @override
  String get duration2Weeks => 'أسبوعان';

  @override
  String get duration1Month => 'شهر واحد';

  @override
  String get durationCustom => 'مخصص…';

  @override
  String typingIndicatorOne(String name) {
    return 'يكتب $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'يكتب $name1 و $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'يكتب $name1 و $name2 و $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'عدة أشخاص يكتبون...';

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
      'مجموعة من محاربي لوحة المفاتيح يتجمعون...';

  @override
  String get typingIndicatorSymphony =>
      'سيمفونية من نقرات المفاتيح تجري حاليًا...';

  @override
  String get typingIndicatorFiesta => 'إنها حفلة كتابة كاملة هنا';

  @override
  String get typingIndicatorApocalypse => 'واو، إنها نهاية عالم الكتابة';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'سعداء بوجودك هنا يا $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'أهلاً بك، $username! تفضل، البيت بيتك.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'مرحباً، $username! سعيدون بوجودك معنا.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'مرحبًا، $username! شاركنا متى كنت مستعدًا.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'أهلًا $username، يسعدنا أن نراك هنا!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'مرحبًا بك يا $username! نتمنى أن تستمتع بوقتك معنا.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'مرحباً يا $username، أهلاً بك!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'سعيدون بانضمامك، $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'أهلاً بك، $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'مرحباً بك، $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'مرحباً بك، $username! يسعدنا وجودك معنا.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'أهلاً بك، $username! نتمنى لك قضاء وقت ممتع هنا.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'مرحباً بك، $username! محادثتك التالية تبدأ من هنا.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'مرحباً بك يا $username. يسعدنا وجودك معنا.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'سعداء برؤيتك يا $username! أهلًا بك.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'أهلاً بك، $username! سعيدون بانضمامك إلينا.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'لقد وصلت، $username! هيا بنا نبدأ.';
  }

  @override
  String get relativeTimeShortNow => 'الآن';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countد',
      one: '1د',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countس',
      one: '1س',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countي',
      one: '1ي',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countش',
      one: '1ش',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countس',
      one: '1س',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'أجهزتي';

  @override
  String get linkedDevicesDescription =>
      'شاهد جميع الأجهزة التي تم تسجيل الدخول إليها حاليًا في حسابك. قم بإلغاء أي جلسات لا تتعرف عليها.';

  @override
  String get linkedDevicesCurrentDevice => 'الجهاز الحالي';

  @override
  String get linkedDevicesOtherDevices => 'أجهزة أخرى';

  @override
  String get linkedDevicesEnterSelection => 'الدخول إلى وضع التحديد';

  @override
  String get linkedDevicesExitSelection => 'الخروج من وضع التحديد';

  @override
  String get linkedDevicesSelectAll => 'تحديد الكل';

  @override
  String get linkedDevicesClearSelection => 'مسح التحديد';

  @override
  String get linkedDevicesRevokeTooltip => 'إلغاء ربط الجهاز';

  @override
  String get linkedDevicesSignOutAll => 'تسجيل الخروج من جميع الأجهزة الأخرى';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تسجيل الخروج من $count أجهزة',
      one: 'تسجيل الخروج من جهاز واحد',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تسجيل الخروج من $count أجهزة',
      one: 'تسجيل الخروج من جهاز واحد',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'تسجيل الخروج من جميع الأجهزة الأخرى';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيؤدي هذا إلى تسجيل خروج الأجهزة المحددة من حسابك. ستحتاج إلى تسجيل الدخول مرة أخرى على تلك الأجهزة.',
      one:
          'سيؤدي هذا إلى تسجيل خروج الجهاز المحدد من حسابك. ستحتاج إلى تسجيل الدخول مرة أخرى على هذا الجهاز.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'سيؤدي هذا إلى تسجيل خروج الأجهزة المحددة من حسابك. ستحتاج إلى تسجيل الدخول مرة أخرى على تلك الأجهزة.';

  @override
  String get linkedDevicesSignOutConfirm => 'متابعة';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى على جميع الأجهزة التي تم تسجيل الخروج منها';

  @override
  String get linkedDevicesLoadErrorTitle => 'خطأ في الشبكة';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'نواجه مشكلة في الاتصال بالزمكان. يرجى التحقق من اتصالك والمحاولة مرة أخرى.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إلغاء الأجهزة',
      one: 'تم إلغاء الجهاز',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'تعذر تسجيل الخروج. حاول مرة أخرى.';

  @override
  String get linkedDevicesUnknownOs => 'نظام تشغيل غير معروف';

  @override
  String get linkedDevicesUnknownPlatform => 'منصة غير معروفة';

  @override
  String get linkedDevicesViewDetails => 'عرض التفاصيل';

  @override
  String get linkedDevicesDetailsTitle => 'تفاصيل الجهاز';

  @override
  String get linkedDevicesDetailsDevice => 'الجهاز';

  @override
  String get linkedDevicesDetailsClient => 'العميل';

  @override
  String get linkedDevicesDetailsLocation => 'الموقع';

  @override
  String get linkedDevicesDetailsIp => 'عنوان IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'آخر استخدام';

  @override
  String get linkedDevicesCurrentSession => 'الجلسة الحالية';

  @override
  String get linkedDevicesUnknown => 'غير معروف';

  @override
  String get slowmodeStatusEnabled => 'الوضع البطيء مُفعّل';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'الوضع البطيء نشط ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'الوضع البطيء مضبوط على $durationLabel، لكنك مستثنى منه.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'الوضع البطيء مضبوط على $durationLabel. انتظر قبل إرسال رسالة أخرى.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'الوضع البطيء مضبوط على $durationLabel لهذه القناة.';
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
      'لا يمكنك إرسال رسائل في هذه القناة.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'إعلانات النظام من فريق $productName. لا يمكنك الرد هنا.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'تم إيقاف المراسلة مؤقتًا في هذا المجتمع.';

  @override
  String get channelComposerBarrierTimedOut =>
      'أنت في المهلة. المراسلة والتفاعلات والصوت متوقفة مؤقتًا حتى تنتهي المهلة.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'يجب المطالبة بحسابك لإرسال الرسائل في هذا المجتمع.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'يجب عليك التحقق من بريدك الإلكتروني لإرسال الرسائل في هذا المجتمع.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'حسابك جديد جدًا ولا يمكنه إرسال رسائل في هذا المجتمع.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'لم تكن عضوًا في هذا المجتمع لفترة كافية لإرسال الرسائل.';

  @override
  String get channelComposerBarrierVerifyEmail => 'التحقق من البريد الإلكتروني';

  @override
  String get accountLimitedNotice =>
      'إرسال الرسائل متوقف مؤقتًا في حسابك. ستجد في بريدك الإلكتروني خطوة سريعة واحدة للمتابعة.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'لم تصل رسالتي النصية';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'راسل $supportEmail وسيراجع شخص من فريقنا حسابك. يمكنك أيضًا الرد على البريد الإلكتروني الذي أرسلناه إليك.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'البلد الذي تتواجد فيه';

  @override
  String get messagingPausedHelpCopyDetails => 'نسخ التفاصيل';

  @override
  String get messagingPausedHelpEmailSupport => 'مراسلة الدعم';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'معرّف الحساب: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'اسم المستخدم: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'تاريخ إنشاء الحساب: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'البلد: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'هذه الملفات كبيرة جدًا لإرسالها معًا';

  @override
  String get chatAttachmentDropToUpload => 'أسقط الملفات للتحميل';

  @override
  String get chatAttachmentDropToSend => 'أسقط الملفات للإرسال الآن';

  @override
  String get voiceMessageTitle => 'رسالة صوتية';

  @override
  String get voiceMessageHoldHint =>
      'اضغط مع الاستمرار للتسجيل. اسحب إلى سلة المهملات للحذف، أو اسحب للأعلى للقفل، أو أفلت للإرسال.';

  @override
  String get voiceMessageDiscard => 'تجاهل الرسالة الصوتية';

  @override
  String get voiceMessageSend => 'إرسال رسالة صوتية';

  @override
  String get voiceMessageMicPermissionDenied =>
      'تعذّر بدء التسجيل. اسمح بالوصول إلى الميكروفون.';

  @override
  String get voiceMessageMicInUse =>
      'غادر المكالمة الصوتية لتسجيل رسالة صوتية.';

  @override
  String get voiceMessageRecordingFailed => 'فشل التسجيل. حاول مرة أخرى.';

  @override
  String get voiceMessageSendFailed =>
      'تعذّر إرسال الرسالة الصوتية. حاول مرة أخرى.';

  @override
  String get voiceMessagePlay => 'تشغيل';

  @override
  String get voiceMessagePause => 'إيقاف مؤقت';

  @override
  String get voiceMessageSeekForward => 'تقديم للأمام';

  @override
  String get voiceMessageSeekBackward => 'تقديم للخلف';

  @override
  String get chatAttachmentEditTitle => 'تعديل المرفق';

  @override
  String get chatAttachmentFilenameLabel => 'اسم الملف';

  @override
  String get chatAttachmentDescriptionLabel => 'الوصف';

  @override
  String get chatAttachmentDescriptionHint => 'نص بديل اختياري';

  @override
  String get chatAttachmentSpoilerLabel => 'وضع علامة كمحتوى مخفي';

  @override
  String get chatAttachmentRemove => 'إزالة المرفق';

  @override
  String get chatAttachmentDownload => 'تنزيل';

  @override
  String get chatAttachmentDownloadedToast => 'تم الحفظ في الصور';

  @override
  String get chatAttachmentDownloadFailedToast => 'تعذر تنزيل المرفق';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'يحتاج $productName إلى الوصول إلى مكتبة الصور الخاصة بك لحفظ هذا المرفق.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'انتهت صلاحية المرفق';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توسيع ($count أسطر)',
      one: 'توسيع ($count سطر)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إخفاء ($count أسطر)',
      one: 'إخفاء ($count سطر)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض ($count صفوف)',
      one: 'عرض ($count صف)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إخفاء ($count صفوف)',
      one: 'إخفاء ($count صف)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (يتبقى $count أسطر)',
      one: '... (يتبقى سطر واحد)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count صفوف متبقية)',
      one: '... ($count صف متبقي)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'عرض الملف كاملاً';

  @override
  String get chatTextualPreviewChangeLanguage => 'تغيير اللغة';

  @override
  String get chatTextualPreviewSearchLanguage => 'ابحث عن اللغة…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'تمييز بناء الجملة';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'لم يتم العثور على نتائج';

  @override
  String get chatTextualPreviewMoreOptions => 'المزيد من الخيارات';

  @override
  String get chatTextualPreviewWrapText => 'التفاف النص';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'الملف كبير جدًا للمعاينة المضمنة (الحد الأقصى $previewLimitKb كيلوبايت).';
  }

  @override
  String get chatTextualPreviewLoadError => 'تعذر تحميل المعاينة.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'نص عادي';

  @override
  String get chatTextualPreviewCopy => 'نسخ';

  @override
  String get chatAttachmentSourceGallery => 'المعرض';

  @override
  String get chatAttachmentSourceCamera => 'الكاميرا';

  @override
  String get chatAttachmentSourceBrowse => 'تصفح الملفات';

  @override
  String get chatAttachmentSpoiler => 'محتوى مخفي';

  @override
  String get chatMediaSpoilerOverlayLabel => 'محتوى مخفي';

  @override
  String get chatMediaSpoilerRevealLabel => 'إظهار المحتوى المخفي';

  @override
  String get matureMediaRevealButton => 'إظهار';

  @override
  String get matureMediaRevealLabel => 'إظهار الوسائط الحساسة';

  @override
  String get matureMediaAppLockedLabel =>
      'الوسائط الحساسة مخفية على iPhone وiPad.';

  @override
  String get matureMediaMinorLockedLabel => 'الوسائط الحساسة مخفية لحسابك.';

  @override
  String get matureContentTitle => 'محتوى للبالغين';

  @override
  String get matureCommunityTitle => 'مجتمع للبالغين';

  @override
  String get matureCategoryTitle => 'فئة للبالغين';

  @override
  String get matureChannelTitle => 'قناة للبالغين';

  @override
  String get communityContentWarningTitle => 'تحذير بشأن محتوى المجتمع';

  @override
  String get categoryContentWarningTitle => 'تحذير محتوى الفئة';

  @override
  String get channelContentWarningTitle => 'تحذير محتوى القناة';

  @override
  String get defaultContentWarningBody => 'يحتوي هذا على محتوى حساس.';

  @override
  String get matureCommunityBody =>
      'تم وضع علامة على هذا المجتمع لاحتوائه على محتوى للبالغين وقد يتضمن مواد غير مناسبة لبعض المستخدمين.';

  @override
  String get matureCategoryBody =>
      'تم وضع علامة على هذه الفئة لاحتوائها على محتوى للبالغين وقد تتضمن مواد غير مناسبة لبعض المستخدمين.';

  @override
  String get matureChannelBody =>
      'تم وضع علامة على هذه القناة لاحتوائها على محتوى للبالغين وقد تتضمن مواد غير مناسبة لبعض المستخدمين.';

  @override
  String get matureVoiceChannelBody =>
      'هذه القناة الصوتية مصنّفة للبالغين وقد تحتوي على مواد قد تكون غير مناسبة لبعض المستخدمين.';

  @override
  String get matureLinkChannelBody =>
      'قناة الرابط هذه مصنفة للمحتوى للبالغين وقد تفتح مواد غير مناسبة لبعض المستخدمين.';

  @override
  String get matureCommunityUnavailableBody =>
      'هذا المجتمع المخصص للبالغين غير متاح لحسابك.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'هذه الفئة المخصصة للبالغين غير متاحة لحسابك.';

  @override
  String get matureChannelUnavailableBody =>
      'هذه القناة المخصصة للبالغين غير متاحة لحسابك.';

  @override
  String get matureContentAppLockedBody =>
      'محتوى 18+ معطّل على iPhone وiPad. لعرض المجتمعات والقنوات المصنّفة 18+ هنا، افتح Fluxer على الويب أو على سطح المكتب، وانتقل إلى «الخصوصية» في إعداداتك وفعّل «السماح بمحتوى 18+ على iPhone وiPad».';

  @override
  String get matureMessageHiddenPreview => 'رسالة في قناة 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer غير متاح على هذا الحساب';

  @override
  String get ageRangeUnderMinimumBody =>
      'الفئة العمرية التي يشاركها Apple Account الخاص بك أقل من 13 عامًا. Fluxer مخصص فقط للأشخاص الذين تبلغ أعمارهم 13 عامًا فأكثر.';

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
  String get matureContentProceedButton => 'متابعة';

  @override
  String get matureContentUnderstandButton => 'فهمت';

  @override
  String get matureContentOpenLinkButton => 'فتح الرابط';

  @override
  String get sensitiveContentFriendDmLabel => 'الرسائل المباشرة من الأصدقاء';

  @override
  String get sensitiveContentNonFriendDmLabel => 'الرسائل المباشرة من الآخرين';

  @override
  String get sensitiveContentGuildLabel => 'الرسائل في قنوات المجتمع';

  @override
  String get sensitiveContentFilterShow => 'إظهار';

  @override
  String get sensitiveContentFilterBlur => 'تمويه';

  @override
  String get sensitiveContentFilterBlock => 'حظر';

  @override
  String get sensitiveContentResetButton => 'إعادة تعيين';

  @override
  String get sensitiveContentSaveButton => 'حفظ';

  @override
  String get sensitiveContentAppLockedHint =>
      'لاختيار «إظهار» هنا، افتح Fluxer على الويب أو على سطح المكتب، وانتقل إلى «الخصوصية» في إعداداتك وفعّل «السماح بمحتوى 18+ على iPhone وiPad».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات',
      one: 'ملف واحد',
    );
    return 'جارٍ تحميل $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'تنتهي صلاحيته في $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'تنتهي الصلاحية بين $start و $end';
  }

  @override
  String get connectionsTitle => 'الاتصالات';

  @override
  String connectionsDescription(String productName) {
    return 'اربط الحسابات والنطاقات الخارجية بملف تعريف $productName الخاص بك. سيتم عرض الاتصالات التي تم التحقق منها في ملفك الشخصي ليراها الآخرون.';
  }

  @override
  String get connectionsEmptyTitle => 'لا توجد اتصالات بعد';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'اربط حساب Bluesky الخاص بك أو تحقق من ملكية النطاق لعرضها في ملفك الشخصي.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'تحقق من ملكية النطاق لعرضها في ملفك الشخصي.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'النطاق';

  @override
  String get connectionsAddBlueskyAriaLabel => 'إضافة اتصال Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'إضافة اتصال نطاق';

  @override
  String get connectionEdit => 'تعديل';

  @override
  String get connectionRemove => 'إزالة';

  @override
  String get connectionVerifiedLabel => 'تم التحقق من هذا الاتصال.';

  @override
  String get connectionUnverifiedLabel => 'لم يتم التحقق من هذا الاتصال.';

  @override
  String get connectionAddTitle => 'إضافة اتصال';

  @override
  String get connectionTypeLabel => 'نوع الاتصال';

  @override
  String get connectionHandleLabel => 'اسم المستخدم';

  @override
  String get connectionDomainLabel => 'النطاق';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'لديك هذا الاتصال بالفعل.';

  @override
  String get connectionConnectBluesky => 'الاتصال بـ Bluesky';

  @override
  String get connectionContinue => 'متابعة';

  @override
  String get connectionVerifyTitle => 'التحقق من الاتصال';

  @override
  String get connectionVerifyInstructions =>
      'استخدم السجل أدناه لإثبات ملكية النطاق.';

  @override
  String get connectionDnsRecordTitle => 'سجل DNS TXT';

  @override
  String get connectionDnsHostLabel => 'المضيف';

  @override
  String get connectionDnsValueLabel => 'القيمة';

  @override
  String get connectionCopyHost => 'نسخ المضيف';

  @override
  String get connectionCopyValue => 'نسخ القيمة';

  @override
  String get connectionCopied => 'تم النسخ!';

  @override
  String get connectionTokenFileTitle => 'استضِف ملف الرمز المميّز';

  @override
  String get connectionTokenFileDescription =>
      'قم بتنزيل **fluxer-verification** وضعه في مجلد **.well-known** الخاص بك حتى نتمكن من التحقق من صحة النطاق.';

  @override
  String get connectionTokenFileDownload => 'تنزيل fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'يحتوي الملف على رمز التحقق الذي سنقوم بجلبة من **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'حفظ fluxer-verification';

  @override
  String get connectionVerifyButton => 'تحقق';

  @override
  String get connectionBack => 'رجوع';

  @override
  String get connectionEditTitle => 'تعديل الاتصال';

  @override
  String get connectionEditDescription =>
      'اختر من يمكنه رؤية هذا الاتصال في ملفك الشخصي.';

  @override
  String get connectionVisibilityEveryone => 'الجميع';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'السماح لأي شخص برؤية هذا الاتصال في ملفك الشخصي';

  @override
  String get connectionVisibilityFriends => 'الأصدقاء';

  @override
  String get connectionVisibilityFriendsDesc =>
      'السماح لأصدقائك برؤية هذا الاتصال';

  @override
  String get connectionVisibilityCommunityMembers => 'أعضاء المجتمع';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'السماح لأعضاء المجتمعات التي تنتمي إليها برؤية هذا الاتصال';

  @override
  String get connectionRemoveTitle => 'إزالة الاتصال';

  @override
  String get connectionRemoveDescription =>
      'هل أنت متأكد أنك تريد إزالة هذا الاتصال؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get connectionRemoveConfirm => 'إزالة';

  @override
  String get connectionsLoadError => 'فشل تحميل الاتصالات';

  @override
  String get connectionsReorderError => 'فشل تحديث الترتيب';

  @override
  String get connectionInitiateFailed => 'تعذر بدء التحقق. حاول مرة أخرى.';

  @override
  String get connectionVerifyFailed =>
      'تعذر التحقق. تحقق من سجل DNS الخاص بك وحاول مرة أخرى.';

  @override
  String get connectionBlueskyAuthorizeFailed => 'تعذر بدء تفويض Bluesky.';

  @override
  String get connectionUpdateFailed => 'تعذر تحديث الاتصال';

  @override
  String get connectionRemoveFailed => 'تعذر إزالة الاتصال';

  @override
  String get connectionTokenSavedToast => 'تم حفظ fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'تعذر حفظ الملف';

  @override
  String get connectionEnterHandle => 'أدخل مقبض Bluesky.';

  @override
  String get connectionEnterDomain => 'أدخل نطاقًا.';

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
  String get lookAndFeelThemeSectionTitle => 'السمة';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'اختر بين مظهر النظام أو المظهر الداكن أو الفحمي أو الفاتح.';

  @override
  String get lookAndFeelHdrSectionTitle => 'النطاق الديناميكي العالي';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'تحكّم في كيفية عرض صور HDR على الشاشات المتوافقة مع HDR.';

  @override
  String get lookAndFeelHdrFullName => 'نطاق ديناميكي كامل';

  @override
  String get lookAndFeelHdrFullDescription =>
      'عرض صور HDR بكامل سطوعها ونطاق ألوانها.';

  @override
  String get lookAndFeelHdrStandardName => 'نطاق قياسي';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'تحويل درجات ألوان صور HDR إلى النطاق القياسي لتقليل ذروة السطوع.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'وضع العرض بالنطاق الديناميكي العالي';

  @override
  String get lookAndFeelThemeDark => 'السمة الداكنة';

  @override
  String get lookAndFeelThemeDarkLegacy => 'السمة الداكنة (القديمة)';

  @override
  String get lookAndFeelThemeCoal => 'سمة الفحم';

  @override
  String get lookAndFeelThemeLight => 'السمة الفاتحة';

  @override
  String get lookAndFeelThemeSystem => 'سمة النظام';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'مزامنة السمة عبر الأجهزة';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'عند التمكين، ستتم مزامنة تغييرات السمة إلى جميع أجهزتك. عند التعطيل، سيستخدم هذا الجهاز إعداد السمة الخاص به.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'تعطّل سمة النظام تلقائيًا المزامنة لتتبع تفضيلات نظامك على هذا الجهاز.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'لم نتمكن من مزامنة السمة إلى حسابك. يرجى المحاولة مرة أخرى.';

  @override
  String get lookAndFeelThemeColorsTitle => 'ألوان السمة';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'خصّص ألوان السمة الفردية لهذا الجهاز.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'تعديل $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'المزامنة مع Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'استخدام الألوان من Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'عند التفعيل، تُطبَّق تغييرات الألوان من Theme Studio على سطح المكتب على هذا الجهاز. عند التعطيل، يحتفظ هذا الجهاز بألوانه الخاصة.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'إرسال تغييرات الألوان إلى Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'عند التفعيل، تتم مزامنة الألوان التي تغيّرها هنا مع Theme Studio على أجهزتك الأخرى. عند التعطيل، يحتفظ Theme Studio على سطح المكتب بألوانه الخاصة.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'لن تُطبَّق تغييرات الألوان من Theme Studio على سطح المكتب على هذا الجهاز.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'الألوان الأساسية';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'إذا كانت لديك خلفية دردشة مُعيّنة، فلن ترى هذا اللون.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'إعادة تعيين كل الألوان لـ $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'هل تريد إعادة تعيين ألوان السمة؟';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'سيؤدي هذا إلى إزالة تخصيصات الألوان الخاصة بك لـ $mode على هذا الجهاز.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons =>
      'العلامة التجارية والأزرار';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'الدردشة والرسائل';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'الأشرطة الجانبية والتنقل';

  @override
  String get lookAndFeelThemeColorsGroupText => 'نص';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'الترويسات';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'الحالة';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'التضمينات والإشارات';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'ألوان التمييز والتنبيهات';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'الأسطح وعناصر التحكم';

  @override
  String get lookAndFeelChatFontScalingTitle => 'حجم خط الدردشة';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'اضبط حجم الخط في منطقة الدردشة.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'حجم خط الدردشة';

  @override
  String get lookAndFeelAppZoomTitle => 'مستوى تكبير التطبيق';

  @override
  String get lookAndFeelAppZoomDescription => 'اضبط مستوى تكبير التطبيق.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'خلفية الدردشة';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'اختر خلفية للمحادثة. ستبقى هذه الخلفية على هذا الجهاز.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'يبقى هذا الإعداد على هذا الجهاز';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'تم حفظ خلفية الدردشة على هذا الجهاز فقط ولا تتم مزامنتها مع الأجهزة الأخرى.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'افتراضي';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'صورة مخصصة';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'حقل النجوم';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'اللون $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'تدرج $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'تعتيم الخلفية';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'تعذر تعيين هذه الصورة كخلفية لك.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'الرسائل';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'اختر كيفية عرض الرسائل في قنوات الدردشة.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'المسافة بين مجموعات الرسائل';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing بكسل';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'وضع عرض الرسائل';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'مريح';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'تخطيط واسع مع فصل بصري واضح بين الرسائل.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'مكثف';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'يعرض أكبر عدد من الرسائل بأقل تباعد.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'إخفاء صور المستخدمين الرمزية';

  @override
  String get lookAndFeelInterfaceTitle => 'الواجهة';

  @override
  String get lookAndFeelInterfaceDescription =>
      'تخصيص عناصر الواجهة وسلوكياتها.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'مؤشرات الكتابة في قائمة القنوات';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'اختر كيف تظهر مؤشرات الكتابة في قائمة القنوات عندما يكتب شخص ما في قناة.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'مؤشر الكتابة + الصور الرمزية';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'إظهار مؤشر الكتابة مع صور المستخدمين الرمزية في قائمة القنوات';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'مؤشر الكتابة فقط';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'إظهار مؤشر الكتابة فقط بدون صور رمزية';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'مخفي';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'عدم إظهار مؤشرات الكتابة في قائمة القنوات';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'إظهار الكتابة في القناة المحددة';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'عند التعطيل (افتراضي)، لن تظهر مؤشرات الكتابة في القناة التي تشاهدها حاليًا.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'عام';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'تلميحات لوحة المفاتيح';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'تحكم فيما إذا كانت تلميحات اختصارات لوحة المفاتيح تظهر داخل التلميحات.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'إخفاء تلميحات لوحة المفاتيح في التلميحات';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'عند التمكين، يتم إخفاء شارات الاختصارات في نوافذ التلميحات المنبثقة.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'الشريط الجانبي للمجتمع';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'تكوين كيفية عرض الشريط الجانبي للمجتمع للرسائل المباشرة.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجتمعات غير متاحة مؤقتًا بسبب عطل في مكثف التدفق.',
      one: 'مجتمع واحد غير متاح مؤقتًا بسبب عطل في مكثف التدفق.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'المجتمع غير متاح مؤقتًا';

  @override
  String get guildUnavailableDescription => 'حدث خطأ ما. نحن نعمل على إصلاحه.';

  @override
  String get guildNotFoundTitle => 'هذا ليس المجتمع الذي تبحث عنه.';

  @override
  String get guildNotFoundDescription =>
      'ربما حُذف المجتمع الذي تبحث عنه أو ليس لديك صلاحية الوصول إليه.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'لا يمكن الوصول إلى $communityName حاليًا إلا لموظفي $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'غير متاح مؤقتًا';

  @override
  String get lookAndFeelCollapseDMsLabel => 'طي الرسائل المباشرة في مجلد';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'عند التمكين، يتم طي الرسائل المباشرة غير المقروءة في الشريط الجانبي للمجتمع في مجلد زر $productName. انقر فوق زر $productName أثناء وجودك في صفحة الرسائل المباشرة لتوسيع أو طي المجلد.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'فتح المجتمعات على آخر قناة زرتها';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'عند النقر على مجتمع، تنتقل مباشرةً إلى آخر قناة شاهدتها فيه. اسحب إلى اليمين لرؤية قائمة قنواته.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'قائمة القنوات';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'التحكم في سلوك مؤشر الرسائل غير المقروءة للقنوات المكتومة في قوائم القنوات.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'إظهار مؤشر الرسائل غير المقروءة في القنوات المكتومة';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'عند التمكين، تعرض القنوات المكتومة مؤشرًا باهتًا غير مقروء على الجانب الأيسر. تظهر الإشارات بغض النظر عن هذا الإعداد.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'نشط الآن';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'تحكم في كيفية ظهور النشط الآن عبر التطبيق.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'إظهار «نشط الآن» على الشاشة الرئيسية';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'اعرض «نشط الآن» على الشاشة الرئيسية لإبراز الأصدقاء النشطين في القنوات الصوتية. سترى معاينة وسياق القناة ومن هناك بالفعل وطريقة سريعة للانضمام.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'تحكم في رؤية المفضلة في جميع أنحاء التطبيق.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'عند التمكين، يمكنك تمييز القنوات كمفضلة وستظهر في قسم المفضلة. عند التعطيل، سيتم إخفاء جميع عناصر واجهة المستخدم المتعلقة بالمفضلة (الأزرار، عناصر القائمة). سيتم الاحتفاظ بالمفضلة الحالية.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'ضع علامة نجمة على القنوات من رأس الدردشة للاحتفاظ بها هنا.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'مساحتك الشخصية للوصول السريع إلى القنوات والرسائل المباشرة والمجموعات التي تحبها. اضغط على النجمة في أي قناة لإضافتها هنا.';

  @override
  String get favoritesWelcomeTip => 'ليست مناسبة لك؟ يمكنك تعطيلها في أي وقت.';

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
  String get favoritesCreateCategory => 'إنشاء فئة';

  @override
  String get favoritesCategoryNameLabel => 'اسم الفئة';

  @override
  String get favoritesHideMutedChannels => 'إخفاء القنوات المكتومة';

  @override
  String get favoritesShowMutedChannels => 'إظهار القنوات المكتومة';

  @override
  String get favoritesSetNickname => 'تعيين اسم مستعار';

  @override
  String get favoritesNicknameLabel => 'الاسم المستعار';

  @override
  String get favoritesSaveNickname => 'حفظ الاسم المستعار';

  @override
  String get favoritesMoveToCategory => 'نقل إلى فئة';

  @override
  String get favoritesUncategorized => 'غير مصنف';

  @override
  String get favoritesOtherCategory => 'أخرى';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'سيؤدي هذا إلى إخفاء جميع عناصر واجهة المستخدم المتعلقة بالمفضلة بما في ذلك الأزرار وعناصر القائمة. سيتم الاحتفاظ بالمفضلات الحالية الخاصة بك ويمكن إعادة تمكينها في أي وقت من الإعدادات > متقدم > المظهر.';

  @override
  String get favoritesDirectMessageSubtitle => 'رسالة مباشرة';

  @override
  String get messagesMediaDisplayGroupTitle => 'العرض';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'التحكم في كيفية عرض الرسائل والوسائط والمحتويات الأخرى.';

  @override
  String get messagesMediaMediaGroupTitle => 'الوسائط';

  @override
  String get messagesMediaMediaGroupDescription =>
      'تخصيص تفضيلات حجم الوسائط والأزرار.';

  @override
  String get messagesMediaInputGroupTitle => 'الإدخال';

  @override
  String get messagesMediaInputGroupDescription =>
      'تخصيص إعدادات إدخال الرسائل.';

  @override
  String get messagesMediaSidebarGroupTitle => 'الشريط الجانبي';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'تكوين كيفية عرض الشريط الجانبي للمجتمع.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'إخفاء القنوات المكتومة افتراضيًا';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'إخفاء القنوات المكتومة تلقائيًا في الشريط الجانبي عند الانضمام إلى مجتمعات جديدة';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'إخفاء القنوات المكتومة افتراضيًا؟';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'سيتم إخفاء القنوات المكتومة تلقائيًا في المجتمعات الجديدة التي تنضم إليها. هل ترغب أيضًا في تطبيق هذا الإعداد على جميع مجتمعاتك الحالية؟';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'إيقاف إخفاء القنوات المكتومة افتراضيًا؟';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'لن يتم إخفاء القنوات المكتومة تلقائيًا في المجتمعات الجديدة التي تنضم إليها. هل ترغب أيضًا في إظهار القنوات المكتومة في جميع مجتمعاتك الحالية؟';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'تطبيق على جميع المجتمعات';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'إظهار في كل المجتمعات';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'للمجتمعات الجديدة فقط';

  @override
  String get messagesMediaDisplaySectionTitle => 'عرض الوسائط';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'تحكم في كيفية عرض الصور ومقاطع الفيديو والوسائط الأخرى. يتم تغيير حجم جميع الوسائط وتحويلها. لن يتم تضمين الملفات الكبيرة جدًا التي لا يمكن ضغطها في معاينة بغض النظر عن هذه الإعدادات.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => 'عند نشرها كروابط للدردشة';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'عند الرفع مباشرة إلى $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'معاينات الروابط';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'تحكم في كيفية معاينة روابط مواقع الويب في الدردشة';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'إظهار التضمينات ومعاينة روابط المواقع';

  @override
  String get messagesMediaReactionsSectionTitle => 'التفاعلات';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'تكوين ردود فعل الرموز التعبيرية على الرسائل';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'إظهار التفاعلات بالرموز التعبيرية على الرسائل';

  @override
  String get messagesMediaSpoilersSectionTitle => 'محتوى مخفي';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'تحكم في كيفية عرض المحتوى المخفي';

  @override
  String get messagesMediaSpoilersRadioLabel => 'عرض المحتوى المخفي';

  @override
  String get messagesMediaSpoilersOnClickName => 'عند النقر';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'إظهار المحتوى المخفي عند النقر';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'في القنوات التي أشرف عليها';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'عرض المحتوى المخفي دائمًا في القنوات التي لديك فيها إذن \"إدارة الرسائل\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'دائمًا';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'إظهار المحتوى المخفي دائمًا';

  @override
  String get messagesMediaSizeSectionTitle => 'تفضيلات حجم الوسائط';

  @override
  String get messagesMediaSizeSectionDescription =>
      'تخصيص الحد الأقصى لحجم العرض للوسائط المضمنة والمرفقة. الأحجام الأصغر تشغل مساحة أقل، بينما تعرض الأحجام الأكبر مزيدًا من التفاصيل.';

  @override
  String get messagesMediaSizeEmbedLabel => 'الوسائط من الروابط (المضمنات)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'المرفقات التي تم تحميلها';

  @override
  String get messagesMediaSizeCompactName => 'مدمج (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'حجم وسائط أصغر';

  @override
  String get messagesMediaSizeComfortableName => 'مريح (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'حجم وسائط أكبر مع مزيد من التفاصيل';

  @override
  String get messagesMediaGifsSectionTitle => 'سلوك صور GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'تحكم في كيفية إدراج صور GIF في الدردشة';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'إرسال صور GIF تلقائيًا عند تحديدها';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'تحميلات الكاميرا';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'اختر ما إذا كان سيتم الاحتفاظ بالصور ومقاطع الفيديو الملتقطة بالكاميرا داخل التطبيق على جهازك';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'حفظ على الجهاز';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'الإكمال التلقائي للتعبيرات (الإكمال التلقائي للنقطتين)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'تحكم في ما يظهر في الإكمال التلقائي للتعبيرات عند كتابة نقطتين. قم بتخصيص الاقتراحات التي تظهر لتناسب تفضيلاتك.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'إظهار الرموز التعبيرية الافتراضية في الإكمال التلقائي للتعبيرات';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'إظهار الرموز التعبيرية المخصصة في الإكمال التلقائي للتعبيرات';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'إظهار الملصقات في الإكمال التلقائي للتعبيرات';

  @override
  String get accessibilitySaturationTitle => 'التشبع';

  @override
  String get accessibilityVisualGroupTitle => 'المرئيات';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'تسطير الروابط دائمًا';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'إظهار النص البديل على الصور';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'عرض النص البديل أسفل الصور عند توفره.';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'تعتيم النص المشطوب';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'معاينات الرسائل المباشرة';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'وضع معاينة الرسائل المباشرة';

  @override
  String get accessibilityDmMessagePreviewAllName => 'كل الرسائل';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'إظهار معاينات الرسائل لجميع محادثات الرسائل المباشرة';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'الرسائل المباشرة غير المقروءة فقط';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'إظهار معاينات الرسائل فقط للرسائل المباشرة التي تحتوي على رسائل غير مقروءة';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'لا شيء';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'عدم إظهار معاينات الرسائل في قائمة الرسائل المباشرة';

  @override
  String get accessibilityScreenReaderGroupTitle => 'قارئ الشاشة';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'تحكم في كيفية عمل $productName مع قارئات الشاشة.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'إعلان الرسائل الجديدة';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'السماح لقارئات الشاشة بالإعلان عن الرسائل الجديدة فور وصولها إلى القناة المفتوحة. لا تتأثر أصوات الإشعارات.';

  @override
  String get accessibilityTtsGroupTitle => 'تحويل النص إلى كلام';

  @override
  String get accessibilityTtsGroupDescription => 'اختر سرعة للنص المنطوق.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'سرعة تشغيل الكلام';

  @override
  String get accessibilityTtsPlaySampleLabel => 'تشغيل عينة';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'إيقاف العينة';

  @override
  String get accessibilityPreviewButtonLabel => 'زر المعاينة';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'هذا يوضح كيفية ظهور الروابط: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'معاينة المستخدم';

  @override
  String get accessibilityKeyboardGroupTitle => 'لوحة المفاتيح';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'إظهار حلقة التركيز على مربع نص الدردشة';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'الخروج من وضع لوحة المفاتيح بمفتاح الهروب';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'إظهار اختصارات قائمة السياق';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'التأكيد قبل بدء المكالمات';

  @override
  String get accessibilityAnimationGroupTitle => 'الرسوم المتحركة';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'تم تفعيل تقليل الحركة، لذا يتم إيقاف رسوم المحتوى المتحركة مؤقتًا بشكل افتراضي. لا يزال بإمكانك إعادة تشغيل أي منها لمواصلة العرض.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'تشغيل الرموز التعبيرية المتحركة';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'تشغيل صور GIF تلقائيًا';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'تشغيل صور GIF تلقائيًا عندما تكون نافذة $productName نشطة';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'يتم التشغيل على الرغم من تقليل الحركة.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'متوقفة مؤقتًا بسبب تقليل الحركة. فعّل هذا الخيار لمواصلة تشغيل الرموز التعبيرية المتحركة.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'متوقفة مؤقتًا بسبب تقليل الحركة. فعّل هذا الخيار لمواصلة تشغيل صور GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'رسوم الملصقات المتحركة';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'تفضيلات حركة الملصقات';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'تحريك دائمًا';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'ستتحرك الملصقات دائمًا';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'تحريك عند التفاعل';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'ستتحرك الملصقات عند الضغط عليها';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'ستتحرك الملصقات عند التمرير فوقها أو التفاعل معها';

  @override
  String get accessibilityStickerNeverAnimateName => 'عدم التحريك مطلقًا';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'لن تتحرك الملصقات أبدًا';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'يتم التحريك دائمًا على الرغم من تقليل الحركة.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'تحد حركة الرسوم المتحركة الملصقات لتتحرك عند التفاعل. اختر \"تحريك دائمًا\" للتجاوز.';

  @override
  String get accessibilityMotionGroupTitle => 'الحركة';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'مزامنة إعداد تقليل الحركة مع النظام';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'استخدم تفضيل تقليل الحركة في نظام هذا الجهاز، أو خصصه أدناه.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'تقليل الحركة';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'تعطيل الرسوم المتحركة والانتقالات. يتم التحكم بها حاليًا من خلال إعدادات نظامك.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'تعطيل الرسوم المتحركة والانتقالات في جميع أنحاء التطبيق.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'يمكنك التحكم في الرموز التعبيرية المتحركة وصور GIF والملصقات في علامة تبويب الرسوم المتحركة.';

  @override
  String get accessibilityConfirmStartCallTitle => 'بدء المكالمة؟';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'هل أنت متأكد أنك تريد بدء هذه المكالمة؟';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'بدء المكالمة';

  @override
  String get accessibilityTtsSampleDescription =>
      'استمع إلى السطر النموذجي بالسرعة التي اخترتها.';

  @override
  String get accessibilityTtsSampleText =>
      'يا دكتور، أنا من المستقبل. جئت إلى هنا بآلة زمن اخترعتها أنت. والآن، أحتاج مساعدتك للعودة إلى عام 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'التركيب الصوتي غير متاح على هذا الجهاز.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'فشل تشغيل الكلام. حاول مرة أخرى، أو تحقق من أن إخراج الصوت يعمل.';

  @override
  String get ttsSubstitutionUnknownUser => 'مستخدم غير معروف';

  @override
  String get ttsSubstitutionUnknownRole => 'دور غير معروف';

  @override
  String get ttsSubstitutionUnknownChannel => 'قناة غير معروفة';

  @override
  String get ttsSubstitutionCodeBlock => 'كتلة برمجية';

  @override
  String get ttsSubstitutionSpoiler => 'محتوى مخفي';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'رمز تعبيري $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'الأمر $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return 'قال $authorName: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'ردًا على $replyAuthorName، قال $authorName: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'أرسل ملصقًا';

  @override
  String get ttsSentAttachment => 'أرسل مرفقًا';

  @override
  String ttsSentAttachments(int count) {
    return 'تم إرسال $count مرفقات';
  }

  @override
  String get ttsSentEmbed => 'أرسل تضمينًا';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return 'أرسل $author $summary';
  }

  @override
  String get dmListSentAnAttachment => 'أرسل مرفقًا';

  @override
  String systemPreviewPinnedMessage(String username) {
    return 'ثبّت $username رسالة في هذه القناة.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return 'أضاف $username $userName إلى المجموعة.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return 'أضاف $username شخصًا إلى المجموعة.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return 'غادر $username المجموعة.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return 'أزال $username $userName من المجموعة.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return 'أزال $username شخصًا من المجموعة.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return 'غيّر $username اسم القناة إلى $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return 'غيّر $username اسم القناة.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return 'غيّر $username أيقونة القناة.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return 'بدأ $username مكالمة.';
  }

  @override
  String get systemCallJoinTheCall => 'الانضمام إلى المكالمة';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return 'بدأ $username مكالمة استمرت $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'لقد فاتتك مكالمة من $username استمرت $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'لقد فاتتك مكالمة من $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'بضع ثوانٍ';

  @override
  String get systemCallDurationMinute => 'دقيقة واحدة';

  @override
  String get systemCallDurationOneYear => 'سنة واحدة';

  @override
  String get systemCallDurationOneMonth => 'شهر واحد';

  @override
  String get systemCallDurationOneWeek => 'أسبوع واحد';

  @override
  String get systemCallDurationOneDay => 'يوم واحد';

  @override
  String get systemCallDurationOneHour => 'ساعة واحدة';

  @override
  String systemCallDurationYears(int count) {
    return '$count سنوات';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count أشهر';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count أسابيع';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count أيام';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ساعات';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count دقائق';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'حدّث $productName لعرض هذه الرسالة.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'تأكيد الاتصال الصوتي';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'أنت متصل بالفعل بهذه القناة الصوتية من $count أجهزة أخرى. ماذا تريد أن تفعل؟',
      one:
          'أنت متصل بالفعل بهذه القناة الصوتية من جهاز آخر. ماذا تريد أن تفعل؟',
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
  String get voiceConnectionConfirmSwitch => 'التبديل إلى هذا الجهاز';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'انضمام فقط (مع الاحتفاظ بالاتصالات الأخرى)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'لا تفعل شيئًا، لا أريد الانضمام';

  @override
  String get voiceJoinFailedTitle => 'تعذر الانضمام إلى المكالمة الصوتية';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'تعذر قطع الاتصال بأجهزتك الأخرى. حاول مرة أخرى بعد لحظة.';

  @override
  String get voiceChannelJoin => 'الانضمام إلى القناة الصوتية';

  @override
  String get voiceCallJoin => 'الانضمام إلى المكالمة';

  @override
  String get voiceChannelJoinConnect => 'الاتصال بالصوت';

  @override
  String get voiceChannelNoConnectPermission =>
      'ليس لديك إذن للانضمام إلى هذه القناة الصوتية';

  @override
  String get voiceChannelE2eeEncrypted =>
      'محتوى الميكروفون والكاميرا ومشاركة الشاشة مشفّر تشفيرًا تامًا بين الطرفين.';

  @override
  String get voiceCallE2eeEncrypted =>
      'محتوى الميكروفون والكاميرا ومشاركة الشاشة مشفّر تشفيرًا تامًا بين الطرفين.';

  @override
  String get voiceChannelE2eeBroken =>
      'التشفير التام بين الطرفين غير متاح لوجود مشارك غير مدعوم في هذه القناة الصوتية.';

  @override
  String get voiceCallE2eeBroken =>
      'التشفير التام بين الطرفين غير متاح لوجود مشارك غير مدعوم في هذه المكالمة.';

  @override
  String get voiceE2eeUpdateRequired =>
      'يجب تحديث هذا العميل قبل الانضمام إلى هذه المكالمة المشفرة.';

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
      'تعذر بدء تشغيل الميكروفون الخاص بك. ما زلت في المكالمة.';

  @override
  String get voiceChannelStatusConnecting => 'جارٍ الاتصال…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'جهاز جوال';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'جهاز كمبيوتر';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'كتم الصوت بواسطة المجتمع';

  @override
  String get voiceParticipantTooltipMuted => 'تم كتم الصوت';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'تم تعطيل الصوت بواسطة المجتمع';

  @override
  String get voiceParticipantTooltipDeafened => 'السمع معطّل';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'الاتصال: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشاركًا',
      one: 'مشارك واحد',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'مغادرة';

  @override
  String get voiceControlMute => 'كتم الصوت';

  @override
  String get voiceControlUnmute => 'إلغاء كتم الصوت';

  @override
  String get voiceControlDeafen => 'تعطيل السمع';

  @override
  String get voiceControlUndeafen => 'إلغاء تعطيل السمع';

  @override
  String get voiceControlVideo => 'الفيديو';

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
  String get voiceControlFlipCamera => 'تبديل الكاميرا';

  @override
  String get voiceControlScreenShare => 'مشاركة الشاشة';

  @override
  String get voiceScreenShareNotificationText => 'جارٍ مشاركة شاشتك.';

  @override
  String get voiceControlDisconnect => 'قطع الاتصال';

  @override
  String get voiceInChat => 'في الدردشة الصوتية';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'فشل الاتصال';

  @override
  String get voiceConnectionRetry => 'حاول مرة أخرى';

  @override
  String get voiceConnectionDismiss => 'تجاهل';

  @override
  String get voiceCallControlsSheetLabel => 'عناصر التحكم في المكالمة الصوتية';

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
  String get voiceConnectionDisconnected => 'غير متصل';

  @override
  String voicePingMs(int currentLatency) {
    return 'البينج: $currentLatency مللي ثانية';
  }

  @override
  String get voiceMeasuringLatency => 'جارٍ قياس زمن الاستجابة...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'الانتقال إلى $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'تغيير حجم الشريط الجانبي';

  @override
  String get voiceConnectionTitle => 'الاتصال الصوتي';

  @override
  String get voiceConnectionAdvancedStats => 'خيارات متقدمة';

  @override
  String get voiceShowCallAvatars => 'إظهار الصور الرمزية في المكالمة';

  @override
  String get voiceShowConnectionId => 'إظهار معرف الاتصال';

  @override
  String get voiceAudioProcessing => 'معالجة الصوت';

  @override
  String get voiceConnectionSessionSection => 'الجلسة';

  @override
  String get voiceConnectionDurationLabel => 'المدة';

  @override
  String get voiceConnectionParticipantsLabel => 'المشاركون';

  @override
  String get voiceConnectionNetworkSection => 'الشبكة';

  @override
  String get voiceConnectionPingLabel => 'البينج';

  @override
  String get voiceConnectionJitterLabel => 'التذبذب';

  @override
  String get voiceConnectionSendLabel => 'إرسال';

  @override
  String get voiceConnectionReceiveLabel => 'استلام';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes دقيقة $seconds ثانية';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency مللي ثانية';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ملي ثانية';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth كيلوبت في الثانية';
  }

  @override
  String get userAreaMuteMicrophone => 'كتم الميكروفون';

  @override
  String get userAreaUnmuteMicrophone => 'إلغاء كتم الميكروفون';

  @override
  String get userAreaUserSettings => 'إعدادات المستخدم';

  @override
  String get voiceParticipantMenuViewProfile => 'عرض الملف الشخصي';

  @override
  String get voiceParticipantMenuReport => 'إبلاغ';

  @override
  String get voiceParticipantMenuFocus => 'التركيز على هذا الشخص';

  @override
  String get voiceParticipantMenuUnfocus => 'إلغاء التركيز';

  @override
  String get voiceParticipantMenuCommunityMute => 'كتم صوت العضو في المجتمع';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'تعطيل سمع العضو في المجتمع';

  @override
  String get voiceParticipantMenuUserVolume => 'مستوى صوت المستخدم';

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
  String get voiceParticipantMenuStreamVolume => 'مستوى صوت البث';

  @override
  String get voiceParticipantMenuStopStreaming => 'إيقاف البث';

  @override
  String get voiceControlChat => 'الدردشة';

  @override
  String get voiceCallViewModeLabel => 'عرض';

  @override
  String get voiceCallViewModeGrid => 'شبكة';

  @override
  String get voiceCallViewModeFocus => 'التركيز';

  @override
  String get voicePanelSettingsSectionTitle => 'إعدادات الصوت';

  @override
  String get voicePanelUseEarpieceLabel => 'استخدام سماعة الأذن';

  @override
  String get voiceOutputRouteSpeaker => 'مكبر الصوت';

  @override
  String get voiceOutputRouteEarpiece => 'سماعة الأذن';

  @override
  String get voiceOutputRouteHeadset => 'سماعات الرأس';

  @override
  String get voiceOutputRouteBluetooth => 'بلوتوث';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'تغيير مخرج الصوت';

  @override
  String get voicePanelOnlyShowVideosLabel => 'إظهار مقاطع الفيديو فقط';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'عرض المشاركين الذين لديهم كاميراتهم قيد التشغيل فقط.';

  @override
  String get voicePanelShowOwnCameraLabel => 'إظهار الكاميرا الخاصة بي';

  @override
  String get voicePrioritizeSpeakersLabel => 'إعطاء الأولوية للمتحدثين';

  @override
  String get voiceTextChatShow => 'إظهار الدردشة';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      one: 'رسالة واحدة غير مقروءة',
    );
    return 'إظهار الدردشة مع $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired => 'إذن الكاميرا مطلوب للفيديو.';

  @override
  String get voiceMicPermissionRequired =>
      'اسمح بالوصول إلى الميكروفون لإلغاء الكتم في هذه المكالمة.';

  @override
  String get voiceErrorScreenShareToggle =>
      'تعذر بدء مشاركة الشاشة. يرجى المحاولة مرة أخرى.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'تم رفض إذن مشاركة الشاشة.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'مشاركة الشاشة غير متاحة على هذا الجهاز.';

  @override
  String get voiceWatchStream => 'مشاهدة البث';

  @override
  String get voiceStopWatching => 'إيقاف المشاهدة';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'إيقاف مشاهدة البث الحالي';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'ملء الشاشة';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'الخروج من ملء الشاشة';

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
    return 'التكبير $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'أنت تبث';

  @override
  String get voiceOwnScreenShareSubtitle => 'البث الخاص بك مباشر للمشاركين.';

  @override
  String get voiceBlockedParticipantVideoHidden => 'فيديو من شخص حظرته';

  @override
  String get voiceLiveBadge => 'مباشر';

  @override
  String get dmVoiceViewCall => 'عرض المكالمة';

  @override
  String get dmVoiceCallFullScreen => 'ملء الشاشة';

  @override
  String get dmVoiceCallFullScreenTooltip => 'فتح المكالمة بملء الشاشة';

  @override
  String get dmVoiceStripStatusConnecting => 'جارٍ الاتصال…';

  @override
  String get dmVoiceStripStatusInCall => 'في المكالمة';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'مكالمة صوتية';

  @override
  String get dmVoiceCallBarConnecting => 'جارٍ الاتصال…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'مكالمة مباشرة';

  @override
  String get dmVoiceCallBarGroupPrimary => 'مكالمة جماعية';

  @override
  String get dmVoiceCallBarIssueFallback => 'مشكلة صوتية';

  @override
  String get dmVoiceFullscreenTitle => 'صوت';

  @override
  String get voiceCallBarGuildConnectedFallback => 'تم الاتصال بالصوت';

  @override
  String get notificationsPageTitle => 'الإشعارات';

  @override
  String get notificationsFilterUnreads => 'غير المقروءة';

  @override
  String get notificationsFilterMentions => 'الإشارات';

  @override
  String get notificationsBookmarksTooltip => 'الإشارات المرجعية';

  @override
  String get notificationsMentionFilterTooltip => 'تصفية الإشارات';

  @override
  String get notificationsMentionFiltersTitle => 'مرشحات الإشارات';

  @override
  String get notificationsMentionIncludeEveryone =>
      'تضمين إشارة @everyone و @here';

  @override
  String get notificationsMentionIncludeRoles => 'تضمين إشارات الأدوار';

  @override
  String get notificationsMentionIncludeGuilds =>
      'تضمين جميع الإشارات في المجتمعات';

  @override
  String get notificationsNoUnreadTitle => 'لا توجد رسائل غير مقروءة';

  @override
  String get notificationsNoUnreadBody => 'لقد اطلعت على كل جديد.';

  @override
  String get notificationsNoMentionsTitle => 'لا توجد إشارات حديثة';

  @override
  String get notificationsNoMentionsBody =>
      'ستظهر جميع الإشارات @ لك هنا لمدة 7 أيام.';

  @override
  String get notificationsMentionsEndTitle => 'لقد وصلت إلى النهاية';

  @override
  String get notificationsMentionsEndBody =>
      'لقد رأيت جميع إشاراتك الحديثة. لا تقلق، ستظهر المزيد هنا قريبًا.';

  @override
  String get notificationsJump => 'انتقال';

  @override
  String get notificationsRemoveMentionTooltip => 'إزالة الإشارة';

  @override
  String get notificationsViewAllUnread => 'عرض كل الرسائل غير المقروءة';

  @override
  String get notificationsMarkAsRead => 'وضع علامة كمقروءة';

  @override
  String get notificationsExpand => 'توسيع';

  @override
  String get notificationsCollapse => 'طي';

  @override
  String get notificationsMessageUnavailable => 'لم يتم تحميل هذه الرسالة.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return 'أشار إليك $author في $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return 'ردّ عليك $author في $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return 'أشار إليك $author:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return 'ردّ عليك $author:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'إرسال رد';

  @override
  String get notificationsRecentActivity => 'النشاط الأخير';

  @override
  String get notificationsRemoveNotification => 'إزالة الإشعار';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining حرفًا متبقيًا';
  }

  @override
  String get characterCounterTooLong => 'الرسالة طويلة جدًا';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'يمكن أن تصل الرسائل إلى $maxLengthString حرف. اختصر هذه الرسالة لإرسالها.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining حرفًا متبقيًا. احصل على $productName للكتابة بما يصل إلى $premiumMaxLength حرفًا.';
  }

  @override
  String get chatMessageFailedToSend => 'فشل إرسال الرسالة';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'فشل إرسال الرسالة. اضغط للحصول على خيارات.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'لم يتم تسليم رسالتك. عادةً ما يكون ذلك بسبب عدم وجود مجتمع مشترك مع المستلم أو أن المستلم يقبل الرسائل المباشرة من الأصدقاء فقط. قد تحتاج أيضًا إلى تعديل إعدادات خصوصية الرسائل المباشرة الخاصة بك في $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'تعذّر تسليم رسالتك. يجب المطالبة بحسابك لإرسال رسائل مباشرة.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'تعذّر تسليم رسالتك. يجب المطالبة بحسابك لإرسال الرسائل.';

  @override
  String get chatSendFailureContentBlocked =>
      'تعذّر تسليم رسالتك لأن أنظمة الأمان لدينا وضعت عليها علامة. إذا كنت تعتقد أن هذا خطأ، فيُرجى التواصل مع الدعم.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'تعذّر تسليم رسالتك لأن أنظمة الأمان لدينا وضعت عليها علامة. إذا كنت تعتقد أن هذا خطأ، فيُرجى التواصل مع مسؤولي هذا المثيل.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'لم يتم تسليم رسالتك لأنها تحتوي على رموز تعبيرية أو ملصقات ناضجة غير مسموح بها في هذا السياق.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'يمكنك رؤية هذه الرسالة فقط.';

  @override
  String get chatClientSystemDismiss => 'تجاهل';

  @override
  String get privacyDashboardCommunicationSection => 'التواصل';

  @override
  String get privacyDashboardProfilePrivacySection => 'خصوصية الملف الشخصي';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'الأصدقاء والرسائل المباشرة';

  @override
  String get privacyDashboardActivitySharingSection => 'مشاركة النشاط';

  @override
  String get privacyDashboardSensitiveContentSection => 'المحتوى الحساس';

  @override
  String get privacyDashboardDataExportSection => 'تصدير البيانات';

  @override
  String get privacyDashboardDataDeletionSection => 'حذف البيانات';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'من يمكنه رؤية ملفك الشخصي بالكامل';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'الأصدقاء وجميع المجتمعات';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'ملفك الشخصي الكامل مرئي للأصدقاء ولأي شخص في مجتمعاتك';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'الأصدقاء والمجتمعات الصغيرة فقط';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'ملفك الشخصي الكامل مرئي للأصدقاء وأعضاء مجتمعاتك التي تضم 200 عضو أو أقل';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'الأصدقاء فقط';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'ملفك الشخصي الكامل مرئي لأصدقائك فقط';

  @override
  String get privacyDashboardFriendRequestsTitle => 'طلبات الصداقة';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'الجميع';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'أصدقاء الأصدقاء';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'أعضاء المجتمع';

  @override
  String get privacyDashboardDirectMessagesTitle => 'الرسائل المباشرة';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'السماح بالرسائل المباشرة من أعضاء المجتمع';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'السماح بالرسائل المباشرة من بوتات المجتمع';

  @override
  String get privacyDashboardIncomingCallsTitle => 'المكالمات الواردة';

  @override
  String get privacyDashboardAllowedCallers => 'المتصلون المسموح لهم';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'حظر جميع المكالمات الواردة';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'السماح للأصدقاء فقط بالاتصال بك (موصى به)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'السماح للأصدقاء بالإضافة إلى المجموعات الإضافية التي تختارها';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'السماح لأي شخص بالاتصال بك، حتى الغرباء';

  @override
  String get privacyDashboardAdditionalGroups => 'مجموعات إضافية';

  @override
  String get privacyDashboardRingBehavior => 'سلوك الرنين';

  @override
  String get privacyDashboardSilentCalls => 'مكالمات صامتة من الجميع';

  @override
  String get privacyDashboardGroupDmTitle =>
      'من يمكنه إضافتك إلى المحادثات الجماعية';

  @override
  String get privacyDashboardAllowedInvites => 'الدعوات المسموح بها';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'لا تسمح لأحد بإضافتك إلى الدردشات الجماعية دون إذن';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'السماح للأصدقاء فقط بإضافتك دون طلب (موصى به)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'السماح للأصدقاء والمجموعات الإضافية بإضافتك';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'السماح لأي شخص بإضافتك إلى الدردشات الجماعية دون طلب';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'النشاط الصوتي في \"نشط الآن\"';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'مشاركة نشاطك الصوتي مع الأصدقاء';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'مشاركة النشاط الصوتي مع جميع الأصدقاء؟';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'إيقاف مشاركة النشاط الصوتي مع جميع الأصدقاء؟';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'أنت على وشك البدء في مشاركة نشاطك الصوتي مع كل أصدقائك الحاليين والمستقبليين. سيؤدي هذا إلى إرسال تحديث إليهم جميعًا ولا يمكن تغييره مرة أخرى إلا بعد 24 ساعة.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'أنت على وشك إيقاف مشاركة نشاطك الصوتي مع جميع أصدقائك، بمن فيهم الأصدقاء المستقبليون. سيؤدي هذا إلى إرسال تحديث إليهم جميعًا ولا يمكن تغييره مرة أخرى إلا بعد 24 ساعة.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'نعم، شارك مع جميع الأصدقاء';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'نعم، إيقاف المشاركة';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'متاح مجددًا بعد $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'تم تحديث مشاركة النشاط الصوتي';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'تعذر تحديث مشاركة النشاط الصوتي الآن';

  @override
  String get privacyDashboardDataExportDesc =>
      'أنشئ أرشيفًا قابلاً للتنزيل لبيانات حسابك، بما في ذلك الرسائل وعناوين URL للمرفقات. يرغب معظم الأشخاص في الحصول على كل شيء، ولكن يمكنك تضييق النطاق أدناه.';

  @override
  String get privacyDashboardExportMyData => 'تصدير بياناتي';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'إزالة الرسائل التي أرسلتها نهائيًا من الرسائل المباشرة والمحادثات الجماعية والمجتمعات. تتم العملية في الخلفية، وستصلك رسالة مباشرة عند انتهائها.';

  @override
  String get privacyDashboardDeleteMyMessages => 'حذف رسائلي';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'السماح بالرسائل المباشرة من أعضاء المجتمع؟';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'حظر الرسائل المباشرة من أعضاء المجتمع؟';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'السماح للبوتات بإرسال رسائل مباشرة إليك؟';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'حظر البوتات من إرسال رسائل مباشرة إليك؟';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'هل تريد أيضًا السماح بالرسائل المباشرة من أعضاء مجتمعاتك الحالية؟';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'هل تريد أيضًا حظر الرسائل المباشرة من أعضاء مجتمعاتك الحالية؟';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'هل تريد أيضًا السماح للبوتات من مجتمعاتك الحالية بإرسال رسائل مباشرة إليك؟';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'هل تريد أيضًا حظر الروبوتات من مجتمعاتك الحالية؟';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'يمكنك أيضًا تغيير هذا الإعداد لكل مجتمع بالضغط المطول على اسم المجتمع واختيار إعدادات الخصوصية.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'السماح لكل المجتمعات';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'حظر لجميع المجتمعات';

  @override
  String get privacyDashboardDmConfirmSkip => 'تخطّي هذه الخطوة';

  @override
  String get privacyDashboardDataRequestGoBack => 'رجوع';

  @override
  String get privacyDashboardDataRequestExportTitle => 'تصدير بياناتي';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'حذف رسائلي';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'سنعالج هذا في أقرب وقت ممكن. ستتلقى رسالة بريد إلكتروني عندما يكون أرشيفك جاهزًا.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'سنعالج هذا في أقرب وقت ممكن. ستتلقى رسالة مباشرة منا عند الانتهاء.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'ما الذي تريد تضمينه';

  @override
  String get privacyDashboardDataRequestExportEverything => 'كل شيء';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'تصدير كل رسالة أرسلتها على الإطلاق، بالإضافة إلى جميع إعدادات حسابك وعضوياتك وبياناتك الوصفية.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'تحديد مخصص';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'اختر أنواع المحادثات والمجتمعات والنطاق الزمني المراد تضمينها في الأرشيف.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => 'اختر ما تريد تضمينه';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'اختر أنواع المحادثات التي تريد تنظيفها.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'الأماكن التي لم يعد بإمكاني الوصول إليها فقط';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'حذف الرسائل فقط من المجتمعات والمحادثات الجماعية التي غادرتها أو تمت إزالتك منها.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'أي المحادثات';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'فعّل أنواع المحادثات التي تريد تضمينها أو عطّلها.';

  @override
  String get privacyDashboardDataRequestKindDms => 'الرسائل المباشرة المفتوحة';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'الرسائل المباشرة المغلقة';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'المحادثات الجماعية';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'المجتمعات';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'أي المجتمعات';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'تصفية المجتمعات';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'تضمين الكل باستثناء المحدد';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'المحددة فقط';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'أنت لست عضوًا في أي مجتمعات حاليًا.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'النطاق الزمني';

  @override
  String get privacyDashboardDataRequestDateMode => 'النطاق الزمني';

  @override
  String get privacyDashboardDataRequestAllTime => 'كل الأوقات';

  @override
  String get privacyDashboardDataRequestCustomRange => 'نطاق مخصص';

  @override
  String get privacyDashboardDataRequestStartDate => 'تاريخ البدء';

  @override
  String get privacyDashboardDataRequestEndDate => 'تاريخ الانتهاء';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'اترك أيًّا من الحقلين فارغًا لإبقاء ذلك الطرف من النطاق الزمني مفتوحًا.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'اختر نوعًا واحدًا على الأقل من المحادثات لتضمينه.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'يجب أن يكون تاريخ البدء قبل تاريخ الانتهاء.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'مراجعة وتأكيد';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'سنُنشئ أرشيفًا قابلاً للتنزيل لكل رسالة أرسلتها على الإطلاق وسنرسل إليك بريدًا إلكترونيًا عندما يصبح جاهزًا. تنتهي صلاحية رابط التنزيل في ذلك البريد الإلكتروني بعد 7 أيام.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'سنُنشئ أرشيفًا قابلاً للتنزيل يطابق الفلاتر أدناه، وسنرسل إليك بريدًا إلكترونيًا عندما يصبح جاهزًا. تنتهي صلاحية رابط التنزيل في ذلك البريد الإلكتروني بعد 7 أيام.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'حذف الرسائل التي تطابق الفلاتر أدناه نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'لا يمكن التراجع عن هذه العملية بمجرد بدئها. سنرسل لك رسالة مباشرة عند انتهائها.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'طلب تصدير';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'حذف الرسائل';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'النطاق';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'المحادثات';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'المجتمعات';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'النطاق الزمني';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'لا شيء';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'بدءًا من $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'حتى $end';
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
      other: '$count مجتمعات',
      one: '$count مجتمع',
    );
    return 'الكل باستثناء $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجتمعات فقط',
      one: '$count مجتمع فقط',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'الرسائل المباشرة المفتوحة';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'الرسائل المباشرة المغلقة';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'الرسائل المباشرة (المفتوحة والمغلقة)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'المحادثات الجماعية';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'المجتمعات';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعات',
      one: '$hours ساعة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقائق',
      one: '$minutes دقيقة',
    );
    return '$_temp0 و$_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعات',
      many: '$hours ساعة',
      few: '$hours ساعات',
      one: '$hours ساعة',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقائق',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      one: '$minutes دقيقة',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      one: '$seconds ثانية',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'فشل تحميل إعدادات الخصوصية';

  @override
  String get privacyDashboardRetry => 'إعادة المحاولة';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'فشل حفظ إعدادات المحتوى الحساس.';

  @override
  String get privacyDashboardDataRequestFailed => 'فشل إكمال الطلب.';

  @override
  String get chatMessageDeleteFailed => 'فشل حذف الرسالة';

  @override
  String get chatMessageAddReaction => 'إضافة رد فعل';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'انقر نقرًا مزدوجًا على رسالة للتفاعل بـ';

  @override
  String get doubleTapEditHint => 'انقر نقرًا مزدوجًا على رسالتك لتعديلها';

  @override
  String get doubleTapReactionEdit => 'تعديل';

  @override
  String get doubleTapReactionEditTitle => 'تعديل الافتراضي';

  @override
  String get doubleTapReactionEditSubtitle =>
      'اختر رمزًا تعبيريًا للنقر المزدوج';

  @override
  String get messagesMediaGesturesSectionTitle => 'الإيماءات';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'اضبط النقر المزدوج والسحب على الرسائل.';

  @override
  String get messagesMediaGesturesReactionLabel => 'رمز التفاعل التعبيري';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'يُستخدم عندما يكون النقر المزدوج مضبوطًا لإضافة تفاعل.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'إجراء النقر المزدوج';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'إضافة رد فعل';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'يضيف رمزك التعبيري الافتراضي للنقر المزدوج كتفاعل.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'تعديل الرسالة';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'يفتح المحرر على الرسائل التي أرسلتها. لا يتغير شيء في الرسائل الأخرى.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'لا شيء';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'النقر المزدوج معطّل.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'السحب من اليمين إلى اليسار';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => 'السحب للرد';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'اسحب رسالة للرد عليها، واضغط مطولًا لتعديل رسائلك.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'عرض تفاصيل القناة';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'اسحب رسالة أو انقر على ترويسة القناة لفتح تفاصيل القناة في لوحة جانبية.';

  @override
  String get chatMessageEdit => 'تعديل الرسالة';

  @override
  String get chatMessageReply => 'رد';

  @override
  String get notificationReplyPlaceholder => 'رسالة';

  @override
  String get notificationReplyFailed => 'تعذّر إرسال الرد';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'الرسائل';

  @override
  String get notificationChannelDirectMessages => 'الرسائل المباشرة';

  @override
  String get notificationChannelForumPosts => 'منشورات المنتدى الجديدة';

  @override
  String get notificationChannelMessagesSilent => 'الرسائل بدون صوت';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'الرسائل المباشرة بدون صوت';

  @override
  String get notificationChannelDescription => 'الرسائل والتنبيهات';

  @override
  String get notificationNewMessageFallback => 'رسالة جديدة';

  @override
  String get notificationLocalUserName => 'أنا';

  @override
  String get notificationGroupDmTitle => 'رسالة جماعية';

  @override
  String get notificationUnknownSender => 'غير معروف';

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
  String get chatMessageForward => 'إعادة توجيه';

  @override
  String get forwardMessageTitle => 'إعادة توجيه الرسالة';

  @override
  String get forwardSearchHint => 'البحث عن قنوات أو رسائل مباشرة';

  @override
  String get forwardDirectMessagesSection => 'الرسائل المباشرة';

  @override
  String get forwardCommentHint => 'إضافة تعليق (اختياري)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'إرسال ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'لم يتم العثور على قنوات';

  @override
  String get forwardSuccessToast => 'تمت إعادة توجيه الرسالة';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'التعليقات غير متاحة لأن قناة محددة لديها وضع بطيء مفعل.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'في انتظار انتهاء الوضع البطيء في قناة واحدة أو أكثر من القنوات المحددة.';

  @override
  String get slowmodeRateLimitedTitle => 'الوضع البطيء نشط';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'الوضع البطيء قيد التشغيل — انتظر $duration قبل إرسال رسالة أخرى.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'تم تعطيل التحميل المباشر أثناء وضع البطء.';

  @override
  String get shareMediaTitle => 'مشاركة إلى';

  @override
  String get shareMediaMessageHint => 'أضف رسالة اختيارية…';

  @override
  String get shareMediaSendButton => 'إرسال';

  @override
  String get shareMediaSuccessToast => 'تمت مشاركة الوسائط';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'تمت المشاركة إلى $count وجهة';
  }

  @override
  String get shareMediaFailedToast => 'فشل مشاركة الوسائط';

  @override
  String get forwardDestinationNoSendPermission => 'لا يمكنك إرسال رسائل هنا';

  @override
  String get forwardDestinationNoEmbedPermission => 'لا يمكنك تضمين روابط هنا';

  @override
  String get forwardDestinationNoAttachPermission => 'لا يمكنك إرفاق ملفات هنا';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'تم تعطيل إرسال الرسائل في هذا المجتمع';

  @override
  String get forwardDestinationTimedOut => 'أنت في فترة انتظار في هذا المجتمع';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'وضع بطيء - انتظر $remaining';
  }

  @override
  String get chatMessageCopyText => 'نسخ الرسالة';

  @override
  String get chatMessageCopyEmbedText => 'نسخ نص التضمين';

  @override
  String get chatMessageTranslate => 'ترجمة';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'مترجم من $language';
  }

  @override
  String get chatMessageSeeOriginal => 'عرض الأصلي';

  @override
  String get chatMessageSeeTranslation => 'عرض الترجمة';

  @override
  String get chatMessageTranslating => 'جارٍ الترجمة…';

  @override
  String get chatMessageTranslateFailed => 'تعذر ترجمة هذه الرسالة.';

  @override
  String get chatMessageTranslateUnavailable =>
      'الترجمة غير متاحة على هذا الجهاز.';

  @override
  String get chatMessageSpeak => 'نطق الرسالة';

  @override
  String get chatMessageStopSpeaking => 'إيقاف النطق';

  @override
  String get chatMessagePin => 'تثبيت الرسالة';

  @override
  String get chatMessageUnpin => 'إلغاء تثبيت الرسالة';

  @override
  String get chatMessageUnpinIt => 'إلغاء التثبيت';

  @override
  String get chatMessageBookmark => 'وضع إشارة مرجعية على الرسالة';

  @override
  String get chatMessageRemoveBookmark => 'إزالة الإشارة المرجعية';

  @override
  String get chatMessageMarkAsUnread => 'وضع علامة كغير مقروءة';

  @override
  String get chatMessageCopyMessageLink => 'نسخ رابط الرسالة';

  @override
  String get chatMessageOpenLink => 'فتح الرابط';

  @override
  String get chatMessageCopyLink => 'نسخ الرابط';

  @override
  String get chatMessageCopyMessageId => 'نسخ معرف الرسالة';

  @override
  String get chatMessageViewReactions => 'عرض التفاعلات';

  @override
  String get chatMessageRemoveAllReactions => 'إزالة جميع التفاعلات';

  @override
  String get chatMessageDebug => 'تصحيح أخطاء الرسالة';

  @override
  String get messageAlertNote => 'ملاحظة';

  @override
  String get messageAlertTip => 'نصيحة';

  @override
  String get messageAlertImportant => 'مهم';

  @override
  String get messageAlertWarning => 'تحذير';

  @override
  String get messageAlertCaution => 'تنبيه';

  @override
  String get chatMessageDebugSheetTitle => 'تصحيح أخطاء الرسالة';

  @override
  String get chatMessageDebugCopyJson => 'نسخ JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'تم نسخ JSON الرسالة إلى الحافظة';

  @override
  String get chatReactionsSheetTitle => 'التفاعلات';

  @override
  String get chatReactionsSheetEmpty => 'لم يتفاعل أحد بهذا الرمز بعد.';

  @override
  String get chatReactionAddFailed => 'فشل إضافة رد الفعل';

  @override
  String get chatReactionRemoveFailed => 'فشل إزالة رد الفعل';

  @override
  String get chatMessageReport => 'الإبلاغ عن الرسالة';

  @override
  String get reportFlowTitleMessage => 'الإبلاغ عن الرسالة';

  @override
  String get reportFlowTitleUserProfile => 'الإبلاغ عن الملف الشخصي';

  @override
  String get reportFlowTitleCommunity => 'الإبلاغ عن المجتمع';

  @override
  String get reportFlowSummaryTitle => 'راجع بلاغك';

  @override
  String get reportFlowSummarySubtitle =>
      'تأكد من أن هذا يبدو صحيحًا قبل إرساله.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'لا تُبلغ إلا عما تعتقد بصدق أنه يخالف القواعد. إساءة استخدام البلاغات تتعارض مع $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'إرشادات المجتمع';

  @override
  String get reportFlowDisclaimerNoLink =>
      'لا تُبلغ إلا عما تعتقد بصدق أنه يخالف القواعد، ويرجى عدم إرسال البلاغ نفسه مرتين.';

  @override
  String get reportFlowSelectedMessage => 'الرسالة التي تبلغ عنها';

  @override
  String get reportFlowSelectedPerson => 'الشخص الذي تبلّغ عنه';

  @override
  String get reportFlowSelectedCommunity => 'المجتمع الذي تبلّغ عنه';

  @override
  String get reportFlowReportCategory => 'إجاباتك';

  @override
  String get reportFlowSubmit => 'إرسال البلاغ';

  @override
  String get reportFlowBack => 'رجوع';

  @override
  String get reportFlowNext => 'التالي';

  @override
  String get reportFlowDone => 'تم';

  @override
  String get reportFlowThankYouTitle => 'تم إرسال البلاغ';

  @override
  String get reportFlowThankYouNoReportTitle => 'شكرًا لك على الإبلاغ عن هذا';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'سيراجع فريق السلامة في $productName بلاغك. لن نكشف أن البلاغ جاء منك.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'سيراجع مسؤولو هذا المثيل بلاغك. لن نكشف أنه جاء منك.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'شكرًا لإخبارنا. هذا لا يخالف قواعدنا بمفرده، لذلك لم نرسل بلاغًا. إذا كان يستهدف شخصًا ما أو يستخدم ألفاظًا مهينة، فأبلغ عنه مرة أخرى واختر «محتوى مسيء أو ضار».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'شكرًا لإخبارنا. هذا لا يخالف قواعدنا بمفرده، لذلك لم نرسل بلاغًا.';

  @override
  String get reportFlowMoreYouCanDo => 'خياراتك';

  @override
  String reportFlowBlockName(String name) {
    return 'حظر $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'يخفي رسائلهم ويمنعهم من إرسال رسائل إليك';

  @override
  String get reportFlowBlockButton => 'حظر';

  @override
  String get reportFlowBlockedButton => 'محظور';

  @override
  String get reportFlowUrgentBanner =>
      'إذا كان شخص ما في خطر وشيك، فاتصل بخدمات الطوارئ المحلية أولًا.';

  @override
  String get reportFlowLoadFailed => 'تعذّر تحميل نموذج البلاغ.';

  @override
  String get reportFlowTryAgain => 'حاول مرة أخرى';

  @override
  String get reportFlowOutdated => 'تغير نموذج البلاغ. يرجى البدء من جديد.';

  @override
  String get reportFlowAlreadyReported => 'لقد أبلغت عن هذه الرسالة بالفعل.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'لقد أبلغت عن هذا الملف الشخصي بالفعل اليوم.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'لقد أبلغت عن هذا المجتمع بالفعل.';

  @override
  String get reportFlowRateLimited =>
      'ترسل البلاغات بسرعة كبيرة. حاول مرة أخرى لاحقًا.';

  @override
  String get reportFlowSubmitFailed => 'لم يتم إرسال بلاغك. حاول مرة أخرى.';

  @override
  String get reportFlowAccountSetupRequired =>
      'طالب بحسابك وتحقق من بريدك الإلكتروني لإرسال البلاغات.';

  @override
  String get chatMessageSuppressEmbeds => 'إخفاء التضمينات';

  @override
  String get chatMessageUnsuppressEmbeds => 'إظهار التضمينات';

  @override
  String get chatMessageDelete => 'حذف الرسالة';

  @override
  String get chatMessageDeleteConfirmTitle => 'حذف الرسالة';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'هل أنت متأكد أنك تريد حذف هذه الرسالة؟';

  @override
  String get chatMessageDeleteAttachment => 'حذف المرفق';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'هل أنت متأكد أنك تريد حذف هذا المرفق؟';

  @override
  String get chatMessageEditAttachmentAltText => 'تعديل النص البديل';

  @override
  String get chatMessageMore => 'المزيد';

  @override
  String get chatEditingMessage => 'جارٍ تعديل الرسالة';

  @override
  String get chatReplyOriginalDeleted => 'تم حذف الرسالة الأصلية';

  @override
  String get chatReplyOriginalFailedToLoad => 'تعذّر تحميل الرسالة الأصلية';

  @override
  String get chatReplyAttachedMedia => 'تحتوي الرسالة على وسائط مرفقة';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رسائل محظورة $count',
      one: 'رسالة محظورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسائل محتملة من مرسل رسائل مزعجة',
      one: 'رسالة واحدة محتملة من مرسل رسائل مزعجة',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'الرد مخفي لأن صاحب الرسالة الأصلية محظور.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'الرد مخفي لأن صاحب الرسالة الأصلية مصنّف كمرسل رسائل مزعجة.';

  @override
  String get devMarkAsSpamLocally => 'وضع علامة كرسالة مزعجة محليًا';

  @override
  String get devIgnoreSpamFlag => 'تجاهل تصنيف الرسائل المزعجة';

  @override
  String get chatMessagesLoadError => 'تعذر تحميل الرسائل.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'فشل تحميل الرسائل';

  @override
  String get chatReplyMentionOverrideTitle => 'تجاهل تفضيل الإشارة؟';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return 'يفضّل $authorNickname أن تتم الإشارة إليه بـ @ في الردود. هل تريد الإرسال دون الإشارة على أي حال؟';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return 'يفضّل $authorNickname الردود دون إشارة @. هل تريد الإرسال مع الإشارة على أي حال؟';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'تجاهل التفضيل';

  @override
  String get chatReplyMentionDisableTooltip =>
      'انقر لإيقاف الإشارة إلى المستخدم الذي ترد عليه.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'انقر لتفعيل الإشارة إلى المستخدم الذي ترد عليه.';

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
      'الإشارة إلى المستخدم الذي تم الرد عليه';

  @override
  String get chatReplyMentionOn => 'مفعّل';

  @override
  String get chatReplyMentionOff => 'معطّل';

  @override
  String chatReplyingTo(String authorName) {
    return 'ردًا على $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'مُعاد توجيهها من $source';
  }

  @override
  String get chatForwardedLabel => 'تمت إعادة توجيهها';

  @override
  String get chatForwardedFromLabel => 'مُعاد توجيهها من';

  @override
  String get chatReplyCancel => 'إلغاء الرد';

  @override
  String get chatEditMessageHint => 'تعديل الرسالة';

  @override
  String get chatEditNoChanges => 'لا توجد تغييرات لحفظها';

  @override
  String get chatEditFailed => 'لم يتم تحديث رسالتك';

  @override
  String get chatEditFailedEditAgain => 'التعديل مرة أخرى';

  @override
  String get chatChannelNotReady =>
      'هذه القناة غير جاهزة بعد. حاول مرة أخرى بعد لحظة.';

  @override
  String get chatMessageEdited => '(معدّلة)';

  @override
  String get chatMessageSilent => 'كانت هذه رسالة @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'اليوم في $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'أمس في $time';
  }

  @override
  String get mediaViewerImagePreview => 'معاينة الصورة';

  @override
  String get mediaViewerClose => 'إغلاق عارض الوسائط';

  @override
  String get mediaViewerOpenInBrowser => 'فتح في المتصفح';

  @override
  String get mediaViewerOptions => 'خيارات الوسائط';

  @override
  String get mediaViewerCopyLink => 'نسخ الرابط';

  @override
  String get mediaViewerForward => 'إعادة توجيه';

  @override
  String get mediaViewerZoomIn => 'تكبير';

  @override
  String get mediaViewerZoomOut => 'تصغير';

  @override
  String get mediaViewerPreviousAttachment => 'المرفق السابق';

  @override
  String get mediaViewerNextAttachment => 'المرفق التالي';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'مرفق $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'تجاهل';

  @override
  String get videoPlayerPlay => 'تشغيل';

  @override
  String get videoPlayerPause => 'إيقاف مؤقت';

  @override
  String get videoPlayerVolume => 'مستوى الصوت';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'سرعة التشغيل ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'ملء الشاشة';

  @override
  String get chatAttachmentVideoToggleControls => 'تبديل عناصر تحكم الفيديو';

  @override
  String get chatAttachmentVideoMute => 'كتم صوت الفيديو';

  @override
  String get chatAttachmentVideoUnmute => 'إلغاء كتم صوت الفيديو';

  @override
  String get chatAttachmentVideoPlay => 'تشغيل الفيديو';

  @override
  String get chatAttachmentVideoPause => 'إيقاف مؤقت للفيديو';

  @override
  String get chatAttachmentVideoProgress => 'تقدم الفيديو';

  @override
  String get chatVideoPlaybackFailed => 'تعذر تشغيل هذا الفيديو.';

  @override
  String get chatImageCouldNotLoad => 'تعذر تحميل هذه الصورة.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'إشعار أصحاب هذا الدور ممن لديهم إذن عرض هذه القناة.';

  @override
  String get composerAutocompleteSuggestions => 'اقتراحات';

  @override
  String get composerAutocompleteCommandsHeading => 'الأوامر';

  @override
  String get composerAutocompleteChoicesHeading => 'الخيارات';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => 'وسيطات اختيارية';

  @override
  String get composerAutocompleteStickersHeading => 'الملصقات';

  @override
  String get composerAutocompleteEmojisHeading => 'الرموز التعبيرية';

  @override
  String get composerAutocompleteGifsHeading => 'صور GIF';

  @override
  String get composerAutocompleteNoGifs => 'لم يتم العثور على صور GIF';

  @override
  String get composerCommandShrugDescription => 'يُلحق ¯\\_(ツ)_/¯ برسالتك.';

  @override
  String get composerCommandTableflipDescription =>
      'يُلحق (╯°□°)╯︵ ┻━┻ برسالتك.';

  @override
  String get composerCommandUnflipDescription => 'يُلحق ┬─┬ ノ( ゜-゜ノ) برسالتك.';

  @override
  String get composerCommandMeDescription =>
      'إرسال رسالة إجراء (تظهر بخط مائل).';

  @override
  String get composerCommandSpoilerDescription =>
      'إرسال رسالة مخفية (تُغلّف بعلامات إخفاء).';

  @override
  String get composerCommandTtsDescription =>
      'إرسال رسالة تحويل النص إلى كلام.';

  @override
  String get composerCommandNickDescription =>
      'غيّر اسمك المستعار في هذا المجتمع.';

  @override
  String get composerCommandKickDescription => 'طرد عضو من هذا المجتمع.';

  @override
  String get composerCommandBanDescription => 'حظر عضو من هذا المجتمع.';

  @override
  String get composerCommandMsgDescription => 'إرسال رسالة مباشرة إلى مستخدم.';

  @override
  String get composerCommandSavedDescription => 'إرسال عنصر وسائط محفوظ.';

  @override
  String get composerCommandStickerDescription => 'إرسال ملصق.';

  @override
  String get composerCommandGifDescription => 'ابحث عن صورة GIF وأرسلها.';

  @override
  String get composerCommandMemberOption => 'العضو المستهدف.';

  @override
  String get composerCommandReasonOption => 'السبب (اختياري).';

  @override
  String get composerCommandMessageOption => 'الرسالة المراد إرسالها.';

  @override
  String get composerCommandQueryOption => 'ما تريد البحث عنه.';

  @override
  String get composerCommandNicknameOption =>
      'اسمك المستعار الجديد، أو اتركه فارغًا لإعادة تعيينه.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'مقدار ما سيُحذف من سجل رسائل العضو الحديثة.';

  @override
  String get composerCommandDeleteMessagesNone => 'عدم حذف أي رسالة';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'السابق $count أيام';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'آخر 24 ساعة';

  @override
  String get composerCommandOptionRequired =>
      'هذا الخيار مطلوب. يرجى تقديم قيمة.';

  @override
  String get composerCommandClear => 'مسح الأمر';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'لقد غيرت اسمك المستعار في هذا المجتمع من **$previousNickname** إلى **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'مستخدم غير معروف';

  @override
  String composerCommandMsgFailed(String username) {
    return 'فشل إرسال رسالة إلى **$username**. قد يكونون قد عطّلوا الرسائل المباشرة أو قد تكون محظورًا.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count المزيد';
  }

  @override
  String get addGuildModalTitle => 'إضافة مجتمع';

  @override
  String get addGuildModalLandingDescription =>
      'أنشئ مجتمعًا جديدًا أو انضم إلى مجتمع موجود.';

  @override
  String get addGuildCreateCommunity => 'إنشاء مجتمع';

  @override
  String get addGuildJoinCommunity => 'الانضمام إلى المجتمع';

  @override
  String get addGuildImportDiscordTemplate => 'استيراد قالب Discord';

  @override
  String get addGuildJoinTitle => 'الانضمام إلى مجتمع';

  @override
  String get addGuildJoinDescription => 'أدخل رابط الدعوة للانضمام إلى مجتمع.';

  @override
  String get addGuildInviteLinkLabel => 'رابط الدعوة';

  @override
  String get addGuildJoinSubmit => 'الانضمام إلى المجتمع';

  @override
  String get addGuildInviteInvalid => 'هذه الدعوة غير صالحة أو انتهت صلاحيتها.';

  @override
  String get addGuildCreateTitle => 'إنشاء مجتمع';

  @override
  String get addGuildCreateDescription => 'أنشئ مجتمعًا لك ولأصدقائك للدردشة.';

  @override
  String get addGuildCreateNameLabel => 'اسم المجتمع';

  @override
  String get addGuildCreateSubmit => 'إنشاء مجتمع';

  @override
  String get addGuildCreateFailed =>
      'تعذر إنشاء المجتمع. يُرجى المحاولة مرة أخرى.';

  @override
  String get addGuildCreateClaimTitle => 'المطالبة بحسابك';

  @override
  String get addGuildCreateClaimDescription =>
      'يجب عليك المطالبة بحسابك قبل أن تتمكن من إنشاء مجتمع.';

  @override
  String get addGuildCreateVerifyTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get addGuildCreateVerifyDescription =>
      'يجب عليك التحقق من عنوان بريدك الإلكتروني قبل أن تتمكن من إنشاء مجتمع.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'الأيقونات المتحركة غير مدعومة عند إنشاء مجتمع جديد. استخدم صورة ثابتة.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'بإنشاء مجتمع، أنت توافق على اتباع والالتزام بـ ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'إرشادات مجتمع $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'هذا المثيل مجتمع واحد، لذا لا يمكن إنشاء مجتمعات إضافية.';

  @override
  String get addGuildCreateChangeIcon => 'تغيير الأيقونة';

  @override
  String get addGuildCreateIconLabel => 'أيقونة المجتمع';

  @override
  String get addGuildCreateIconHint =>
      'PNG، JPEG، WebP، AVIF، HEIC، HEIF، JXL، SVG. بحد أقصى 10 ميجابايت. موصى به: 512×512 بكسل';

  @override
  String get addGuildImportDescription =>
      'الصق رابط قالب Discord لاستيراد هيكله إلى مجتمع جديد.';

  @override
  String get addGuildImportUrlLabel => 'رابط القالب';

  @override
  String get addGuildImportUrlInvalid =>
      'أدخل عنوان URL أو رمز قالب Discord صالحًا.';

  @override
  String get addGuildImportFetchFailed =>
      'فشل في جلب قالب المجتمع. قد لا يكون القالب موجودًا أو أن الخدمة الخارجية غير متاحة.';

  @override
  String get addGuildImportInvalidResponse =>
      'هذا لا يبدو كاستجابة قالب صالحة.';

  @override
  String get addGuildImportTemplateLabel => 'قالب';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount قناة نصية، $voiceChannelCount قناة صوتية، $categoryCount فئات، $roleCount أدوار';
  }

  @override
  String get addGuildImportRemoveIcon => 'إزالة الأيقونة';

  @override
  String get addGuildImportTemplateInvalid =>
      'بيانات قالب المجتمع غير صالحة أو تالفة.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'إزالة جميع التفاعلات';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'هل أنت متأكد أنك تريد إزالة جميع ردود الفعل من هذه الرسالة؟';

  @override
  String get chatMessagePinConfirm => 'تثبيت';

  @override
  String get chatMessagePinConfirmDescription =>
      'ثبّت هذه الرسالة في القناة ليراها الجميع.';

  @override
  String get chatMessageUnpinConfirmTitle => 'إلغاء تثبيت الرسالة';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'هل تريد إعادة هذه الرسالة المثبتة إلى الماضي؟';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return 'قام $username بتثبيت $messageLink في هذه القناة. عرض $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'رسالة';

  @override
  String get systemPinMessageAllPinsLink => 'كل الرسائل المثبتة';

  @override
  String get channelPinsEmptyTitle => 'لا توجد رسائل مثبتة';

  @override
  String get channelPinsEmptyDescription => 'تظهر الرسائل المثبتة هنا.';

  @override
  String get channelDetailsFallbackTitle => 'التفاصيل';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'رسالة جماعية · $count أعضاء';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'هل تريد إغلاق محادثتك مع $name؟';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'مغادرة $name؟';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'إعدادات القناة';

  @override
  String get channelDetailsGroupSettingsTitle => 'إعدادات المجموعة';

  @override
  String get channelDetailsDmSettingsTitle => 'إعدادات الرسائل المباشرة';

  @override
  String get channelDetailsInvitePeople => 'دعوة أشخاص';

  @override
  String get channelDetailsCopyLink => 'نسخ الرابط';

  @override
  String get channelMenuCopyChannelLink => 'نسخ رابط القناة';

  @override
  String get channelMenuCopyRedirectLink => 'نسخ رابط إعادة التوجيه';

  @override
  String get channelDetailsAddFriendsToGroup => 'إضافة أصدقاء إلى المجموعة';

  @override
  String get channelDetailsGroupInvites => 'دعوات المجموعة';

  @override
  String get channelDetailsEditChannel => 'تعديل القناة';

  @override
  String get channelDetailsDeleteChannel => 'حذف القناة';

  @override
  String get channelSettingsEditCategory => 'تعديل الفئة';

  @override
  String get channelSettingsTabOverview => 'نظرة عامة';

  @override
  String get channelSettingsTabPermissions => 'الأذونات';

  @override
  String get channelSettingsTabInvites => 'الدعوات';

  @override
  String get channelSettingsTabWebhooks => 'الويب هوك';

  @override
  String get channelSettingsDeleteChannel => 'حذف القناة';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'هل أنت متأكد أنك تريد حذف $channelName؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'هل أنت متأكد أنك تريد حذف $categoryName؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get channelSettingsDeleteCategory => 'حذف الفئة';

  @override
  String get channelSettingsChannelUpdated => 'تم تحديث القناة';

  @override
  String get channelSettingsChannelName => 'اسم القناة';

  @override
  String get channelSettingsCategoryName => 'اسم الفئة';

  @override
  String get channelSettingsMyCategory => 'فئتي';

  @override
  String get categoryExpandCategory => 'توسيع الفئة';

  @override
  String get categoryCollapseCategory => 'طي الفئة';

  @override
  String get categoryExpandAllCategories => 'توسيع كل الفئات';

  @override
  String get categoryCollapseAllCategories => 'طي جميع الفئات';

  @override
  String get categoryMuteCategory => 'كتم الفئة';

  @override
  String get categoryUnmuteCategory => 'إلغاء كتم الفئة';

  @override
  String get categoryCopyCategoryId => 'نسخ معرف الفئة';

  @override
  String get categoryIdCopied => 'تم نسخ معرف الفئة';

  @override
  String get channelSettingsChannelNamePlaceholder => 'عام';

  @override
  String get channelSettingsUrl => 'عنوان URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'الموضوع';

  @override
  String get channelSettingsTopicPlaceholder => 'أضف موضوعًا إلى هذه القناة';

  @override
  String get channelSettingsInsertEmoji => 'إدراج رمز تعبيري';

  @override
  String get channelSettingsTopicTooLongTitle => 'موضوع القناة طويل جدًا.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'قصّر الموضوع وحاول مرة أخرى.';

  @override
  String get channelSettingsSlowmode => 'الوضع البطيء';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'الانتظار بين الرسائل. يمكن لـ \"$bypassSlowmodePermissionLabel\" تجاوز ذلك.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'إيقاف';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds ثانية';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ساعات';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute دقيقة';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour ساعة';
  }

  @override
  String get channelSettingsVoiceQuality => 'جودة الصوت';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'جودة أعلى = جودة أفضل واستخدام أعلى للنطاق الترددي.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits كيلوبت في الثانية';
  }

  @override
  String get channelSettingsParticipantLimit => 'حد المشاركين';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'الحد الأقصى للأعضاء الذين يمكنهم الانضمام في وقت واحد. 0 يعني غير محدود.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشاركين',
      one: 'مشارك واحد',
      zero: '∞ بلا حدود',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'حد الاتصالات';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'الحد الأقصى للاتصالات النشطة التي يمكن لعضو واحد الاحتفاظ بها في هذه القناة.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اتصالات',
      one: 'اتصال واحد',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'منطقة الصوت';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'اختر منطقة صوتية لهذه القناة. تلقائي يستخدم أقرب منطقة.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'تلقائي';

  @override
  String get channelSettingsVoiceRegionsLoadFailed => 'تعذر تحميل مناطق الصوت';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'حاول مرة أخرى بعد قليل.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'تجاوز إعداد مستوى $scopeLevel لهذا القناة. سيتم عرض المحتوى غير اللائق خلف بوابة قبل الدخول.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'موروث';

  @override
  String get channelSettingsMatureContentOn => 'تشغيل';

  @override
  String get channelSettingsMatureContentOff => 'إيقاف';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'يحدد هذه القناة للمحتوى غير اللائق.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'اترك هذه القناة متاحة للمحتوى غير اللائق.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'موروث من $inheritedSourceLabel: تشغيل';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'موروث من $inheritedSourceLabel: إيقاف';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'الفئة';

  @override
  String get channelSettingsMatureContentCommunityScope => 'المجتمع';

  @override
  String get channelSettingsContentWarningToggle =>
      'إظهار تحذير محتوى في هذه القناة';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'يعرض مطالبة موافقة قبل دخول هذه القناة.';

  @override
  String get channelSettingsContentWarningText => 'نص تحذير مخصص';

  @override
  String get channelSettingsContentWarningDefault =>
      'يحتوي هذا على محتوى حساس.';

  @override
  String get channelSettingsUnknownRole => 'دور غير معروف';

  @override
  String get channelSettingsUnknownUser => 'مستخدم غير معروف';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'تجاوزات الوصول';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'تعديل الوصول لـ $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'العودة إلى التجاوزات';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'تكوين الوصول الأساسي لهذه القناة';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'تكوين التجاوزات لهذا الدور';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'تكوين التجاوزات لهذا العضو';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'البحث في الأذونات…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'تم تحديث الوصول إلى القناة';

  @override
  String get channelSettingsPermissionsTitle => 'التحكم في الوصول';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'هذه القناة متزامنة مع الفئة الرئيسية ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'هذه القناة غير متزامنة مع الفئة الرئيسية ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'مزامنة مع الفئة';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'القناة متزامنة مع الفئة الرئيسية';

  @override
  String get channelSettingsPermissionsAddOverride => 'إضافة تجاوز';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'البحث عن الأدوار أو الأعضاء…';

  @override
  String get channelSettingsDeleteInvite => 'حذف الدعوة';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'هل تريد حذف هذه الدعوة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get channelSettingsCopyInviteCode => 'نسخ رمز الدعوة';

  @override
  String get channelSettingsCopyInviteUrl => 'نسخ رابط الدعوة';

  @override
  String get channelSettingsWebhookCreated => 'تم إنشاء الويب هوك';

  @override
  String get channelSettingsWebhookCreateFailed => 'تعذّر إنشاء الويب هوك';

  @override
  String get channelSettingsCreateWebhook => 'إنشاء ويب هوك';

  @override
  String get channelSettingsInvitesDescription =>
      'إدارة روابط الدعوة لهذه القناة.';

  @override
  String get channelSettingsInvitesCreate => 'إنشاء دعوة';

  @override
  String get channelSettingsInvitesEmpty => 'لا توجد روابط دعوة';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'لا تحتوي هذه القناة على أي روابط دعوة بعد. أنشئ رابطًا لدعوة الأشخاص إلى هذه القناة.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'حدث خطأ أثناء تحميل روابط الدعوة لهذه القناة. حاول مرة أخرى.';

  @override
  String get channelSettingsWebhooksDescription =>
      'إدارة الويب هوك الواردة التي يمكنها نشر الرسائل في هذه القناة.';

  @override
  String get channelSettingsWebhooksEmpty => 'لا يوجد أي ويب هوك';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'لم يتم إعداد أي ويب هوك لهذه القناة. أنشئ ويب هوك للسماح للتطبيقات الخارجية بنشر الرسائل.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'هذه القناة لا تدعم الويب هوك.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'تحتاج إلى صلاحية \"$permission\" لعرض وتعديل خطافات الويب لهذه القناة.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'تعذّر تحميل الويب هوك';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'حدث خطأ أثناء تحميل الويب هوك لهذه القناة. حاول مرة أخرى.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'تم الإنشاء بواسطة $creator في $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'الصورة الرمزية';

  @override
  String get channelSettingsWebhooksUploadImage => 'تحميل صورة';

  @override
  String get channelSettingsWebhooksRemove => 'إزالة';

  @override
  String get channelSettingsWebhooksName => 'الاسم';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'اسم الويب هوك';

  @override
  String get channelSettingsWebhooksChannel => 'القناة';

  @override
  String get channelSettingsWebhooksUrl => 'رابط الويب هوك';

  @override
  String get channelSettingsWebhooksCopyUrl => 'نسخ رابط الويب هوك';

  @override
  String get channelSettingsWebhooksDelete => 'حذف الويب هوك';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'تعذّر حذف هذا الويب هوك';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'حذف هذا الرابط؟ لا يمكن التراجع عنه.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'حاول مرة أخرى بعد قليل.';

  @override
  String get channelMenuOpenChat => 'فتح الدردشة';

  @override
  String get channelMenuDuplicateChannel => 'تكرار القناة';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'ستستخدم القناة الجديدة الأذونات نفسها من $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'ستستخدم القناة الصوتية الجديدة الأذونات وحد المستخدمين ومعدل البت نفسها من $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'نقل إلى فئة';

  @override
  String get channelMenuNoCategory => 'بلا فئة';

  @override
  String get channelMoveCategoryFullTitle => 'الفئة ممتلئة';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'تحتوي هذه الفئة بالفعل على الحد الأقصى من القنوات وهو $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'إعادة تعيين حالة الموافقة على المحتوى للبالغين';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'هل تريد حذف رسائلك في هذه القناة؟';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'سيؤدي هذا إلى حذف كل رسالة أرسلتها في هذه القناة نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'حذف رسائلي';

  @override
  String get channelMenuDeletedYourMessages => 'تم حذف رسائلك';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'تعذّر حذف رسائلك';

  @override
  String get channelDetailsSystemMessage => 'رسالة نظام';

  @override
  String get channelDetailsTextChannel => 'قناة نصية';

  @override
  String get channelDetailsVoiceChannel => 'قناة صوتية';

  @override
  String get channelDetailsCategory => 'الفئة';

  @override
  String get channelDetailsLinkChannel => 'ربط القناة';

  @override
  String get channelDetailsGenericChannel => 'القناة';

  @override
  String get channelDetailsMutedConversation => 'تم كتم المحادثة';

  @override
  String get channelDetailsUnmutedConversation => 'تم إلغاء كتم المحادثة';

  @override
  String get channelDetailsMutedChannel => 'تم كتم القناة';

  @override
  String get channelDetailsUnmutedChannel => 'تم إلغاء كتم القناة';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'تم تحديث إعدادات الإشعارات';

  @override
  String get channelDetailsTabMembers => 'الأعضاء';

  @override
  String get channelDetailsTabPins => 'الرسائل المثبتة';

  @override
  String get channelDetailsActionMute => 'كتم الصوت';

  @override
  String get channelDetailsActionUnmute => 'إلغاء كتم الصوت';

  @override
  String get channelDetailsActionSearch => 'بحث';

  @override
  String get channelDetailsActionMore => 'المزيد';

  @override
  String get channelDetailsMembersEmptyTitle => 'لا يوجد أعضاء لعرضهم';

  @override
  String get channelDetailsMembersEmptyBody =>
      'سيظهر الأعضاء هنا بمجرد تحميل بيانات المجتمع.';

  @override
  String get memberListPermissionDeniedTitle => 'لا يمكنك عرض الأعضاء';

  @override
  String get memberListPermissionDeniedBody =>
      'لا يمكنك عرض أعضاء هذه القناة في هذا المجتمع';

  @override
  String get memberListUnavailableTitle => 'قائمة الأعضاء غير متاحة';

  @override
  String get memberListUnavailableBody =>
      'قوائم الأعضاء غير متاحة مؤقتًا في هذا المجتمع';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'تعذر تحميل الدبابيس';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'يمكن للأعضاء الذين لديهم إذن \"تثبيت الرسائل\" تثبيت رسائل ليراها الجميع.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'يمكنك تثبيت الرسائل في هذه المحادثة ليراها الجميع.';

  @override
  String get channelDetailsPinsEndReached => 'لقد وصلت إلى النهاية';

  @override
  String get channelHeaderPinnedMessages => 'الرسائل المثبتة';

  @override
  String get channelHeaderPinnedMessagesUnread => 'رسائل مثبتة، غير مقروءة';

  @override
  String get channelHeaderMemberList => 'قائمة الأعضاء';

  @override
  String get channelHeaderInbox => 'صندوق الوارد';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'إعدادات الإشعارات، مكتوم';

  @override
  String get channelHeaderOpenDetails => 'فتح تفاصيل القناة';

  @override
  String get channelDetailsSearchTitle => 'بحث';

  @override
  String get channelDetailsSearchHint => 'البحث في الرسائل';

  @override
  String get channelDetailsSearchFilterFrom => 'من';

  @override
  String get channelDetailsSearchFilterHas => 'يحتوي على';

  @override
  String get channelDetailsSearchFilterIn => 'في';

  @override
  String get channelDetailsSearchFilterMentions => 'الإشارات';

  @override
  String get channelDetailsSearchFilterMore => 'المزيد';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'نشط';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count قنوات';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count مستخدمين';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'المستخدم';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'بوت';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'ويب هوك';

  @override
  String get channelDetailsSearchFilterByChannel => 'تصفية حسب القناة';

  @override
  String get channelDetailsSearchChannelsHint => 'البحث في القنوات';

  @override
  String get channelDetailsSearchChannelsEmpty => 'لم يتم العثور على قنوات';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'مثبتة';

  @override
  String get channelDetailsSearchPinnedTrue => 'مثبت فقط';

  @override
  String get channelDetailsSearchPinnedFalse => 'استبعاد المثبت';

  @override
  String get channelDetailsSearchClearFilter => 'مسح';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'نوع المؤلف';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'التاريخ';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'وضع التاريخ';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'اختر تاريخًا';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'رابط اسم المضيف';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'اسم الملف يحتوي على';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'امتداد الملف';

  @override
  String get channelDetailsSearchContentPoll => 'استطلاع';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'رسائل تحتوي على استطلاع';

  @override
  String get channelDetailsSearchContentForward => 'إعادة توجيه';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'الرسائل المعاد توجيهها';

  @override
  String get channelDetailsSearchFilterSort => 'فرز';

  @override
  String get channelHeaderSearchFiltersTitle => 'فلاتر البحث';

  @override
  String get channelHeaderSearchRecentTitle => 'عمليات البحث الأخيرة';

  @override
  String get channelHeaderSearchUsersTitle => 'المستخدمون';

  @override
  String get channelHeaderSearchChannelsTitle => 'القنوات';

  @override
  String get channelHeaderSearchValuesTitle => 'القيم';

  @override
  String get channelHeaderSearchDatesTitle => 'التواريخ';

  @override
  String get channelHeaderSearchDefaultBadge => 'افتراضي';

  @override
  String get channelHeaderSearchClearHistory => 'مسح';

  @override
  String get channelSearchRemoveRecent => 'إزالة من عمليات البحث الأخيرة';

  @override
  String get channelSearchFiltersButton => 'عوامل التصفية';

  @override
  String get channelSearchFilterMenuTitle => 'تصفية النتائج';

  @override
  String get channelSearchFilterFromLabel => 'من شخص محدد';

  @override
  String get channelSearchFilterMentionsLabel => 'تشير إلى شخص محدد';

  @override
  String get channelSearchFilterHasLabel => 'تحتوي على رابط أو ملف أو تضمين';

  @override
  String get channelSearchFilterInLabel => 'في قناة محددة';

  @override
  String get channelSearchFilterDuringLabel => 'أُرسلت في تاريخ';

  @override
  String get channelSearchFilterBeforeLabel => 'أُرسلت قبل تاريخ';

  @override
  String get channelSearchFilterAfterLabel => 'أُرسلت بعد تاريخ';

  @override
  String get channelSearchFilterPinnedLabel => 'مثبتة أو غير مثبتة';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'حسب نوع المؤلف';

  @override
  String get channelSearchDateToday => 'اليوم';

  @override
  String get channelSearchDateYesterday => 'أمس';

  @override
  String get channelSearchTabMessages => 'الرسائل';

  @override
  String get channelSearchTabImages => 'الصور';

  @override
  String get channelSearchTabPins => 'الرسائل المثبتة';

  @override
  String get channelSearchTabLinks => 'الروابط';

  @override
  String get channelSearchTabFiles => 'الملفات';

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
  String get channelHeaderSearchFilterDescFrom => 'مستخدم';

  @override
  String get channelHeaderSearchFilterDescMentions => 'مستخدم';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'رابط، تضمين، صورة، فيديو، صوت، ملف، ملصق، …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'تاريخ أو نطاق تواريخ';

  @override
  String get channelHeaderSearchFilterDescOn => 'تاريخ أو نطاق تواريخ';

  @override
  String get channelHeaderSearchFilterDescDuring => 'تاريخ أو نطاق تواريخ';

  @override
  String get channelHeaderSearchFilterDescAfter => 'تاريخ أو نطاق تواريخ';

  @override
  String get channelHeaderSearchFilterDescIn => 'قناة';

  @override
  String get channelHeaderSearchFilterDescPinned => 'صحيح أم خطأ';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'مستخدم أو بوت أو خطاف ويب';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'اسم مضيف، مثل example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'جزء من اسم ملف مرفق';

  @override
  String get channelHeaderSearchFilterDescFileType => 'امتداد ملف، مثل png';

  @override
  String get channelHeaderSearchFilterDescSort => 'التاريخ أو الصلة';

  @override
  String get channelHeaderSearchFilterDescOrder => 'تصاعدي أو تنازلي';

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
      other: '$countString نتائج',
      one: 'نتيجة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'تصفية حسب المستخدم';

  @override
  String get channelDetailsSearchFilterByContent => 'تصفية حسب المحتوى';

  @override
  String get channelDetailsSearchSortBy => 'ترتيب النتائج حسب';

  @override
  String get channelDetailsSearchIn => 'البحث في';

  @override
  String get channelDetailsSearchEmptyTitle => 'ابحث في هذه المحادثة';

  @override
  String get channelDetailsSearchEmptyBody =>
      'أدخل نصًا أو مؤلفًا أو فلتر محتوى للعثور على الرسائل.';

  @override
  String get channelDetailsSearchIndexingTitle => 'جارٍ فهرسة الرسائل';

  @override
  String get channelDetailsSearchIndexingBody =>
      'حاول مرة أخرى بعد فترة وجيزة بمجرد انتهاء البحث من فهرسة هذا النطاق.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'لا توجد نتائج';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'جرب مصطلحات بحث أو عوامل تصفية مختلفة.';

  @override
  String get channelDetailsMembersOnline => 'متصل';

  @override
  String get channelDetailsMembersOffline => 'غير متصل';

  @override
  String get channelDetailsMemberYou => 'أنت';

  @override
  String get channelDetailsSearchUsersHint => 'البحث عن مستخدمين';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'اكتب للبحث عن الأعضاء';

  @override
  String get channelDetailsSearchUsersEmpty => 'لم يتم العثور على مستخدمين';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'لا يوجد مستخدمون متاحون';

  @override
  String get channelDetailsDone => 'تم';

  @override
  String get channelDetailsHasFilterPrompt => 'إظهار الرسائل التي تحتوي على:';

  @override
  String get channelDetailsRetry => 'إعادة المحاولة';

  @override
  String get channelDetailsPinnedMessageTitle => 'رسالة مثبتة';

  @override
  String get channelDetailsSearchResultTitle => 'نتيجة البحث';

  @override
  String get channelDetailsJumpToMessage => 'الانتقال إلى الرسالة';

  @override
  String get channelDetailsUnpinMessage => 'إلغاء تثبيت الرسالة';

  @override
  String get channelDetailsCopyMessageLink => 'نسخ رابط الرسالة';

  @override
  String get channelDetailsCopyMessageId => 'نسخ معرف الرسالة';

  @override
  String get channelDetailsMessageUnpinned => 'تم إلغاء تثبيت الرسالة';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'المجتمع الحالي';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'الرسالة المباشرة الحالية';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'كل المجتمعات';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'كل الرسائل المباشرة فقط';

  @override
  String get channelDetailsSearchScopeAllDms => 'كل الرسائل المباشرة';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'الرسائل المباشرة المفتوحة فقط';

  @override
  String get channelDetailsSearchScopeOpenDms => 'الرسائل المباشرة المفتوحة';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'كل الرسائل المباشرة + المجتمعات';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'الرسائل المباشرة المفتوحة + المجتمعات';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'البحث في المجتمع الحالي فقط';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'البحث في الرسالة المباشرة الحالية فقط';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'عبر جميع المجتمعات التي تتواجد فيها حاليًا';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'في كل الرسائل المباشرة التي شاركت فيها فقط';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'في كل الرسائل المباشرة التي شاركت فيها';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'عبر جميع الرسائل المباشرة المفتوحة لديك حاليًا فقط';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'عبر جميع الرسائل المباشرة المفتوحة حاليًا';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'عبر جميع الرسائل الخاصة التي كنت فيها + جميع المجتمعات التي تتواجد فيها حاليًا';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'في جميع الرسائل المباشرة المفتوحة حاليًا + جميع المجتمعات التي أنت عضو فيها';

  @override
  String get channelDetailsSearchSortNewest => 'الأحدث أولاً';

  @override
  String get channelDetailsSearchSortOldest => 'الأقدم أولاً';

  @override
  String get channelDetailsSearchSortRelevance => 'الأكثر صلة';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'إظهار أحدث الرسائل أولاً';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'إظهار أقدم الرسائل أولاً';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'إظهار الرسائل الأكثر صلة أولاً';

  @override
  String get channelDetailsSearchContentImage => 'تحميل صورة';

  @override
  String get channelDetailsSearchContentVideo => 'فيديو مرفوع';

  @override
  String get channelDetailsSearchContentAudio => 'تحميل ملف صوتي';

  @override
  String get channelDetailsSearchContentFile => 'تحميل ملف';

  @override
  String get channelDetailsSearchContentLink => 'رابط';

  @override
  String get channelDetailsSearchContentEmbed => 'معاينة رابط أو محتوى مضمَّن';

  @override
  String get channelDetailsSearchContentSticker => 'ملصق';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'ملفات الصور التي تم تحميلها فقط';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'ملفات الفيديو التي تم تحميلها فقط';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'ملفات الصوت التي تم تحميلها فقط';

  @override
  String get channelDetailsSearchContentFileDescription => 'أي مرفق تم تحميله';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'عنوان URL مكتوب في نص الرسالة';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'معاينات الروابط والتضمينات الغنية، وليس الملفات المرفوعة';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'ملصق مرفق بالرسالة';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count أنواع';
  }

  @override
  String get personalNotesTitle => 'ملاحظات شخصية';

  @override
  String get personalNotesSubtitle => 'مساحتك الخاصة للأفكار والتذكيرات';

  @override
  String groupDmWelcome(String displayName) {
    return 'أهلاً بك في $displayName. أضف الأصدقاء لبدء المجموعة.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'تعديل المجموعة';

  @override
  String get groupDmWelcomeAddFriends => 'إضافة أصدقاء إلى المجموعة';

  @override
  String get dmGroupInvites => 'الدعوات';

  @override
  String get groupDmEditTitle => 'تعديل المجموعة';

  @override
  String get groupDmGroupName => 'اسم المجموعة';

  @override
  String get groupDmMyGroup => 'مجموعتي';

  @override
  String get groupDmGroupNameMaxLength => 'يجب ألا يتجاوز اسم المجموعة 100 حرف';

  @override
  String get groupDmGroupIcon => 'أيقونة المجموعة';

  @override
  String get groupDmUploadIcon => 'تحميل أيقونة';

  @override
  String get groupDmChangeIcon => 'تغيير الأيقونة';

  @override
  String get groupDmRemoveIcon => 'إزالة الأيقونة';

  @override
  String get groupDmUpdated => 'تم تحديث المجموعة';

  @override
  String get groupDmUpdateFailed => 'تعذر تحديث المجموعة. حاول مرة أخرى.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'الأيقونات المتحركة غير مدعومة. استخدم صورة ثابتة.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'الأيقونات المتحركة غير مدعومة';

  @override
  String get groupDmIconFileTooLargeTitle => 'ملف الأيقونة كبير جدًا';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'الملف كبير جدًا. اختر ملفًا أصغر من $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'تنسيق الأيقونة غير مدعوم';

  @override
  String get groupDmUnsupportedIconFormatBody => 'نوع ملف غير مدعوم.';

  @override
  String get groupDmInvalidImage => 'صورة غير صالحة';

  @override
  String get groupDmInvalidImageBody => 'هذه الصورة غير صالحة. جرب صورة أخرى.';

  @override
  String get groupDmAddFriends => 'إضافة';

  @override
  String get groupDmOrSendInvite => 'أو أرسل دعوة إلى صديق:';

  @override
  String get groupDmGenerateInviteLink => 'إنشاء رابط دعوة';

  @override
  String get groupDmCreateInvite => 'إنشاء';

  @override
  String get groupDmInviteExpires24Hours => 'تنتهي صلاحية دعوتك خلال 24 ساعة';

  @override
  String get groupDmAddFriendFailed =>
      'تعذر إضافة هذا الصديق إلى المجموعة. الرجاء المحاولة مرة أخرى.';

  @override
  String get groupDmGroupFull =>
      'هذه المجموعة ممتلئة. أزل شخصًا قبل إضافة المزيد من الأشخاص.';

  @override
  String get groupDmRateLimited =>
      'أنت تفعل ذلك بسرعة كبيرة. انتظر لحظة وحاول مرة أخرى.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'تعذر إنشاء رابط دعوة. يرجى المحاولة مرة أخرى.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'تعذر إنشاء رابط دعوة. يُرجى المحاولة مرة أخرى.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'ليس لديك إذن لإنشاء دعوة في هذه القناة.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'لقد وصل هذا المجتمع إلى الحد الأقصى للدعوات.';

  @override
  String get groupDmCopyInviteFailed => 'تعذّر نسخ رابط الدعوة';

  @override
  String get groupDmInvitesOwnerOnly =>
      'يمكن لمالك المجموعة فقط إدارة الدعوات.';

  @override
  String get groupDmNoInvitesCreated => 'لم يتم إنشاء أي دعوات';

  @override
  String get groupDmLoadingInvites => 'جارٍ تحميل الدعوات...';

  @override
  String get groupDmInvitesLoadFailed => 'تعذّر تحميل الدعوات. حاول مرة أخرى.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'هل تريد إلغاء هذه الدعوة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get groupDmInviteRevoked => 'تم إلغاء الدعوة';

  @override
  String get groupDmRemoveFromGroup => 'إزالة من المجموعة';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'هل تريد إزالة $userName من المجموعة؟';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'إزالة';

  @override
  String get groupDmRemovedFromGroup => 'تمت إزالته من المجموعة';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return 'لا يزال $userName في المجموعة. حاول مرة أخرى بعد لحظة.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'تم الإنشاء بواسطة $name. تنتهي صلاحيته خلال $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'هذه بداية $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'أرسل رسالة لنفسك';

  @override
  String channelComposerHint(String channelName) {
    return 'أرسل رسالة إلى #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'أرسل رسالة إلى @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'أرسل رسالة إلى $groupName';
  }

  @override
  String get groupDmComposerHint => 'مجموعة رسائل';

  @override
  String get composerHint => 'رسالة';

  @override
  String get composerOpenExpressionPicker => 'فتح مُنتقي التعبيرات';

  @override
  String get composerShowKeyboard => 'إظهار لوحة المفاتيح';

  @override
  String get composerCloseAttachmentPanel => 'إغلاق محدد المرفقات';

  @override
  String get composerSendMessage => 'إرسال الرسالة';

  @override
  String get chatAttachmentPanelPhotos => 'صور';

  @override
  String get chatAttachmentPanelFiles => 'ملفات';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'مطلوب الوصول إلى مكتبة الصور';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'السماح بالوصول إلى مكتبة الصور لتصفح وإرفاق الصور ومقاطع الفيديو الحديثة.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'فتح الإعدادات';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'تظهر هنا فقط الصور ومقاطع الفيديو التي اخترت مشاركتها.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'إدارة';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => '، قيد الإرسال';

  @override
  String get messageAccessibilityFailedSuffix => '، فشل الإرسال';

  @override
  String get messageAccessibilityAttachmentSummary => 'مرفق';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count مرفقات';
  }

  @override
  String get messageAccessibilityImageSummary => 'صورة';

  @override
  String get messageAccessibilityVideoSummary => 'فيديو';

  @override
  String get messageAccessibilityAudioSummary => 'ملف صوتي';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'ملصق $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'ملف $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'مرفق مخفي';

  @override
  String get messageAccessibilityEmbedSummary => 'تضمين';

  @override
  String get messageAccessibilityEmptySummary => 'رسالة';

  @override
  String get personalNotesPrivateSpace => 'مساحتك الخاصة';

  @override
  String get purgePersonalNotes => 'مسح الملاحظات الشخصية';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'سيؤدي هذا إلى حذف كل رسالة ومرفق بشكل دائم في ملاحظاتك الشخصية. لا يمكن التراجع عن هذا.';

  @override
  String get purgePersonalNotesConfirmButton => 'مسح';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'تم مسح $count رسالة من الملاحظات الشخصية';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'الملاحظات الشخصية فارغة بالفعل';

  @override
  String get purgePersonalNotesFailed => 'تعذر مسح الملاحظات الشخصية';

  @override
  String get userSettingsGroupYourAccount => 'حسابك';

  @override
  String get userSettingsGroupBilling => 'الفوترة';

  @override
  String get userSettingsGroupApplication => 'التطبيق';

  @override
  String get userSettingsGroupDeveloper => 'مطور';

  @override
  String get userSettingsGroupStaffOnly => 'للموظفين فقط';

  @override
  String get userSettingsSearchPlaceholder => 'ابحث في الإعدادات...';

  @override
  String get userSettingsSearchClear => 'مسح البحث';

  @override
  String get userSettingsSearchNoResults => 'لم يتم العثور على إعدادات';

  @override
  String get userSettingsCopyLinkToSection => 'نسخ رابط القسم';

  @override
  String get userSettingsCopyLinkToPage => 'نسخ رابط الصفحة';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'صفحة $productName';
  }

  @override
  String get userSettingsNavProfile => 'الملف الشخصي';

  @override
  String get userSettingsNavSecurityLogin => 'الأمان وتسجيل الدخول';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'الهدايا';

  @override
  String get giftSettingsClaimAccountTitle => 'المطالبة بحسابك';

  @override
  String get giftSettingsClaimAccountDescription =>
      'استلم حسابك لاسترداد أو إدارة رموز هدايا Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'استرداد هدية';

  @override
  String get giftSettingsRedeemDescription =>
      'أدخل رمز هدية لاسترداد Plutonium لحسابك.';

  @override
  String get giftSettingsRedeemPlaceholder => 'أدخل رمز الهدية…';

  @override
  String get giftSettingsRedeemButton => 'استرداد';

  @override
  String get giftSettingsRedeemSuccess =>
      'تم استرداد الهدية بنجاح. استمتع بـ Plutonium الخاص بك.';

  @override
  String get giftSettingsPurchasedTitle => 'الهدايا التي تم شراؤها';

  @override
  String get giftSettingsPurchasedDescription =>
      'إدارة رموز هدايا Plutonium التي اشتريتها. شارك رابط الهدية مع شخص مميز أو استردها لنفسك!';

  @override
  String get giftSettingsEmptyTitle => 'لا توجد هدايا بعد';

  @override
  String get giftSettingsEmptyDescription =>
      'اشترِ هدية Plutonium من علامة التبويب Plutonium لمشاركتها مع الأصدقاء.';

  @override
  String get giftSettingsGoToPlutonium => 'انتقل إلى Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'تعذّر تحميل مخزون الهدايا';

  @override
  String get giftSettingsLoadFailedDescription => 'حاول مرة أخرى لاحقًا.';

  @override
  String get giftSettingsTryAgain => 'حاول مرة أخرى';

  @override
  String get giftSettingsGiftUrl => 'رابط الهدية';

  @override
  String get giftSettingsCopy => 'نسخ';

  @override
  String get giftSettingsCopied => 'تم النسخ';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'تم الشراء في $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'تم الاستلام في $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'تم الاستلام بواسطة $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'تم استرداد هذه الهدية';

  @override
  String get giftSettingsRedeemForYourself => 'استرداد لنفسك';

  @override
  String get giftSettingsShareWithFriend => 'مشاركة مع صديق';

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
  String get premiumMonthly => 'شهريًا';

  @override
  String get premiumYearly => 'سنويًا';

  @override
  String get premiumBuyGift => 'شراء هدية';

  @override
  String get premiumScrollPrompt =>
      'مرر لأسفل لرؤية جميع المزايا المضمنة مع Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'مجاني مقابل Plutonium';

  @override
  String get premiumFreeColumn => 'مجاني';

  @override
  String get premiumGiftBannerOne => 'لديك رمز هدية جديد في انتظارك!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'لديك $count رمز هدية جديد في انتظارك!';
  }

  @override
  String get premiumViewGifts => 'عرض الهدايا';

  @override
  String get premiumReadyToUpgrade => 'هل أنت مستعد للترقية؟';

  @override
  String get premiumReadyToBuyGift => 'هل أنت مستعد لشراء هدية؟';

  @override
  String get premiumManageSubscription => 'إدارة الاشتراك';

  @override
  String get premiumRedeemGiftCode => 'استرداد رمز الهدية';

  @override
  String get premiumGiftBadge => 'هدية';

  @override
  String get premiumCancelSubscriptionTitle => 'هل تريد إلغاء الاشتراك؟';

  @override
  String get premiumCancelSubscriptionBody =>
      'ستحتفظ بمزاياك حتى تاريخ التجديد التالي، ثم تحصل على فترة سماح مدتها 3 أيام لإعادة الاشتراك والاحتفاظ بسجل اشتراكك.';

  @override
  String get premiumCancelSubscriptionConfirm => 'إلغاء الاشتراك';

  @override
  String get premiumPurchaseHistoryTitle => 'سجل الشراء';

  @override
  String get premiumPurchaseHistoryDescription =>
      'فواتيرك الأخيرة. لتغيير طريقة الدفع لاشتراكك، أضف واحدة أو اخترها في بوابة الفوترة واجعلها الافتراضية.';

  @override
  String get premiumManagePaymentMethods => 'إدارة طرق الدفع';

  @override
  String get premiumSelfServeRefundButton => 'استرداد آخر عملية شراء';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'بإتمام الشراء، فإنك توافق على <terms>شروط الخدمة</terms> و<privacy>سياسة الخصوصية</privacy>.',
      'terms': 'بإتمام الشراء، فإنك توافق على <terms>شروط الخدمة</terms>.',
      'other':
          'بإتمام الشراء، فإنك توافق على <privacy>سياسة الخصوصية</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'بإتمام الشراء، فقد وافقت على <terms>شروط الخدمة</terms> و<privacy>سياسة الخصوصية</privacy>.',
      'terms': 'بإتمام الشراء، فقد وافقت على <terms>شروط الخدمة</terms>.',
      'other':
          'بإتمام الشراء، فقد وافقت على <privacy>سياسة الخصوصية</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>شروط الخدمة</terms> و<privacy>سياسة الخصوصية</privacy>',
      'terms': '<terms>شروط الخدمة</terms>',
      'other': '<privacy>سياسة الخصوصية</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'نشط حتى $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'سيتم الإلغاء';

  @override
  String premiumCancelsOn(String date) {
    return 'يُلغى في $date. تظل المزايا نشطة حتى ذلك الحين.';
  }

  @override
  String get premiumReactivateSubscription => 'إعادة التفعيل';

  @override
  String premiumGiftedUntil(String date) {
    return 'مُهدى حتى $date. لا يتجدد تلقائيًا.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'انتهت فترة هديتك. اشترك للاحتفاظ بـ Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'سيتم محاسبتك الآن. تتم إضافة وقت هديتك المتبقي بعد فترة الدفع الخاصة بك، لذلك لن يُفقد أي منها.';

  @override
  String get premiumComparisonFeatureColumn => 'الميزة';

  @override
  String get premiumDisclaimerRefund =>
      'يمكنك استرداد أموالك بنفسك خلال 3 أيام من الدفع، مرة واحدة كل 30 يومًا. استرداد قيمة الاشتراك يلغيه. يتنازل المشترون في الاتحاد الأوروبي/المنطقة الاقتصادية الأوروبية عن حق الانسحاب خلال 14 يومًا عند إتمام الشراء، للوصول إلى المحتوى فورًا. استخدم زر الاسترداد داخل التطبيق بدلًا من طلب رد المبلغ عبر البنك. قد تؤدي طلبات رد المبالغ عبر البنك إلى تقييد حسابك نهائيًا. تتولى Stripe معالجة الدفع بأمان. لا نرى رقم بطاقتك كاملًا أبدًا.';

  @override
  String get premiumTermsOfService => 'شروط الخدمة';

  @override
  String get premiumPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get premiumCheckoutStartFailedTitle => 'تعذر بدء عملية الدفع';

  @override
  String get premiumCheckoutStartFailedBody =>
      'حدث خطأ ما أثناء بدء عملية الدفع. يرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get premiumPlanUnavailable => 'هذه الخطة غير متاحة. اتصل بالدعم.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'هذه الخطة غير متاحة. اتصل بمسؤولي هذا المثيل.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'الأسعار في هذا الإصدار من التطبيق أعلى قليلًا لأن $percent من كل دفعة يذهب إلى تكلفة توزيعه.';
  }

  @override
  String get premiumCompletePaymentTitle => 'إتمام الدفع';

  @override
  String get premiumCompletePaymentBody =>
      'أنت الآن تنتقل إلى Stripe لإكمال الدفع. عد إلى Fluxer بمجرد الانتهاء منه.';

  @override
  String get premiumChoosePaymentMethodTitle => 'اختيار طريقة الدفع';

  @override
  String get premiumPixPaymentPromptDescription =>
      'ادفع باستخدام Pix تلقائي لتفويض الرسوم المتكررة مباشرة من حسابك البنكي البرازيلي. أو اختر استخدام البطاقة لإدخال بطاقة ائتمان في الشاشة التالية لـ Stripe.';

  @override
  String get premiumUsePix => 'استخدم بيكس';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'ادفع باستخدام UPI لإعداد تفويض إلكتروني متوافق مع RBI من البنك الهندي الخاص بك. أو اختر استخدام البطاقة لإدخال بطاقة ائتمان في الشاشة التالية لـ Stripe.';

  @override
  String get premiumUseUpi => 'استخدم UPI';

  @override
  String get premiumUseCard => 'استخدام البطاقة';

  @override
  String get premiumCustomerPortalOpenFailedTitle => 'تعذر فتح بوابة الفوترة';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'حدث خطأ ما أثناء فتح بوابة الفوترة. يرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get premiumAlreadyVisionaryTitle => 'أنت من فئة Visionary بالفعل';

  @override
  String get premiumAlreadyVisionaryBody =>
      'يتضمن Visionary بالفعل وصولاً دائمًا، لذا لا يلزم اشتراك متكرر. لا يزال بإمكانك شراء هدايا للآخرين.';

  @override
  String get premiumExistingSubscriptionTitle => 'الاشتراك موجود بالفعل';

  @override
  String get premiumExistingSubscriptionBody =>
      'لقد وجدنا اشتراكًا حاليًا في Fluxer Plutonium لهذا الحساب. قم بإدارته في بوابة الفوترة الآمنة لتحديث تفاصيل الدفع أو التحقق من حالة التجديد. إذا دفعت للتو، انتظر دقيقة وأعد فتح هذه الصفحة.';

  @override
  String get premiumPurchasesDisabledTitle => 'المشتريات غير متاحة';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'تم تعطيل عمليات الشراء لهذا الحساب. اتصل بـ $supportEmail إذا بدا هذا الأمر خاطئًا.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'تم تعطيل عمليات الشراء لهذا الحساب. اتصل بمسؤولي هذا المثيل إذا بدا هذا الأمر خاطئًا.';

  @override
  String get premiumClaimAccountToPurchase =>
      'احصل على حسابك لشراء Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'تحتاج إلى التحقق من بريدك الإلكتروني قبل أن تتمكن من شراء Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'المجتمعات';

  @override
  String get premiumPerkMessageCharacterLimit => 'الحد الأقصى لأحرف الرسالة';

  @override
  String get premiumPerkFileUploadSize => 'حجم تحميل الملف';

  @override
  String get premiumPerkUseAnimatedEmojis =>
      'استخدام الرموز التعبيرية المتحركة';

  @override
  String get premiumPerkVideoQuality => 'جودة الفيديو';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'صور رمزية ولافتات ملف شخصي متحركة';

  @override
  String get premiumPerkEarlyAccess => 'وصول مبكر للميزات الجديدة';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'حتى 4K/60 إطارًا في الثانية';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly أو $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'أو';

  @override
  String get storePlutoniumManageHeading => 'اشتراكك';

  @override
  String get storePlutoniumCompareProfile => 'ملف شخصي منفصل لكل مجتمع';

  @override
  String get storePlutoniumCompareBadge => 'شارة المشترك في ملفك الشخصي';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'خلفيات مكالمات الفيديو التي يمكنك حفظها';

  @override
  String get storePlutoniumCompareCommunities =>
      'المجتمعات التي يمكنك الانضمام إليها';

  @override
  String get storePlutoniumCompareCharacters => 'الأحرف في رسالة واحدة';

  @override
  String get storePlutoniumCompareUpload => 'أكبر ملف يمكنك تحميله';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'استخدم الرموز التعبيرية المتحركة في الرسائل';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'استخدم الرموز التعبيرية والملصقات المخصصة في أي مجتمع';

  @override
  String get storePlutoniumCompareAvatar => 'صورة رمزية متحركة ولافتة ملف شخصي';

  @override
  String get storePlutoniumCompareThemes => 'سمات مخصصة للتطبيق';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'تعرّف على المزيد حول Visionary.';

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
      'رموز تعبيرية وملصقات مخصصة في أي محادثة';

  @override
  String get storePlutoniumHighlightProfile =>
      'ملف شخصي متحرك، وشارة، ورقم مخصص مكون من 4 أرقام';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'ملف شخصي منفصل لكل مجتمع';

  @override
  String get storePlutoniumHighlightsMore => 'والمزيد';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'يُجدّد تلقائيًا عبر Google Play حتى تقوم بالإلغاء.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'يتجدد تلقائيًا عبر App Store حتى تقوم بالإلغاء.';

  @override
  String get storePlutoniumAppleEula =>
      'شروط الاستخدام القياسية من Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'استعادة المشتريات';

  @override
  String get storePlutoniumRestoreDone => 'تمت استعادة اشتراكك في Plutonium.';

  @override
  String get storePlutoniumRestoreNothing =>
      'لا يوجد اشتراك Plutonium لاستعادته لحساب Apple Account هذا.';

  @override
  String get storePlutoniumRestoreFailed =>
      'تعذّرت استعادة المشتريات. حاول مرة أخرى بعد لحظة.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'لديك بالفعل اشتراك في Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'حساب Apple Account على هذا الجهاز يدفع بالفعل مقابل Plutonium على حساب Fluxer مختلف.';

  @override
  String get storePlutoniumClaimFailedTitle => 'لم تتم إضافة Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'أكّد App Store عملية الشراء، لكن تعذّرت إضافة Plutonium إلى هذا الحساب. انقر على «استعادة المشتريات» للمحاولة مرة أخرى، أو تواصل مع الدعم إذا استمرت المشكلة.';

  @override
  String get storePlutoniumWaiting =>
      'تم استلام عملية الشراء. سيظهر Plutonium هنا بمجرد تفعيله.';

  @override
  String get storePlutoniumApprovalPending =>
      'عملية الشراء بانتظار الموافقة. ستتم إضافة Plutonium إلى حسابك بمجرد الموافقة عليها.';

  @override
  String get storePlutoniumLoadFailed =>
      'تعذّر تحميل خطط Plutonium. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get storePlutoniumRetry => 'حاول مرة أخرى';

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
      'يتضمن Visionary بالفعل وصولاً دائمًا، لذا لا يلزم وجود اشتراك متكرر.';

  @override
  String get userSettingsNavPrivacyDashboard => 'لوحة تحكم الخصوصية';

  @override
  String get userSettingsNavAuthorizedApps => 'التطبيقات المصرّح بها';

  @override
  String get userSettingsNavBlockedUsers => 'المستخدمون المحظورون';

  @override
  String get userSettingsNavLinkedDevices => 'الأجهزة المرتبطة';

  @override
  String get userSettingsNavConnections => 'الاتصالات';

  @override
  String get userSettingsNavLookAndFeel => 'المظهر';

  @override
  String get userSettingsNavAccessibility => 'إمكانية الوصول';

  @override
  String get userSettingsNavChat => 'الدردشة';

  @override
  String get userSettingsNavAudioAndVideo => 'الصوت والفيديو';

  @override
  String get userSettingsNavShortcuts => 'اختصارات لوحة المفاتيح';

  @override
  String get audioAndVideoAudioSectionTitle => 'الصوت';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'اضبط الميكروفون ومكبرات الصوت ومعالجة الصوت لديك.';

  @override
  String get audioAndVideoVideoSectionTitle => 'فيديو';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'اضبط جودة الكاميرا ومشاركة الشاشة.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'سلوك أثناء المكالمة';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'التحكم في مطالبات التأكيد أثناء المكالمات الصوتية والمرئية.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'جهاز الإدخال';

  @override
  String get audioAndVideoOutputDeviceLabel => 'جهاز الإخراج';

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
  String get audioAndVideoDefaultDeviceLabel => 'افتراضي';

  @override
  String get audioAndVideoUseSpeakerLabel => 'استخدام مكبر الصوت';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'عند إيقاف التشغيل، يتم تشغيل الصوت عبر سماعة الأذن أو سماعات الرأس المتصلة.';

  @override
  String get audioAndVideoInputVolumeLabel => 'مستوى صوت الإدخال';

  @override
  String get audioAndVideoOutputVolumeLabel => 'مستوى صوت الإخراج';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'معالجة الصوت';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'صوت مركّز';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'مُوصى به. ينقّي صوت الميكروفون ليكون الكلام واضحًا.';

  @override
  String get audioAndVideoDirectInputLabel => 'إدخال مباشر';

  @override
  String get audioAndVideoDirectInputDescription =>
      'يرسل صوتك دون أي تعديل. مناسب إذا كنت تستخدم برامج صوت خارجية.';

  @override
  String get audioAndVideoCustomProfileLabel => 'مخصص';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'اضبط كل إعداد بنفسك: إزالة الضوضاء، وإلغاء الصدى، والكسب.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'إزالة الضوضاء';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'لا شيء';

  @override
  String get audioAndVideoEchoCancellationLabel => 'إلغاء الصدى';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'التحكم التلقائي في الكسب';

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
  String get audioAndVideoMicTestSectionTitle => 'اختبار الميكروفون';

  @override
  String get audioAndVideoMicTestStartLabel => 'بدء اختبار الميكروفون';

  @override
  String get audioAndVideoMicTestStopLabel => 'إيقاف اختبار الميكروفون';

  @override
  String get audioAndVideoCameraLabel => 'الكاميرا';

  @override
  String get audioAndVideoMirrorCameraLabel => 'عكس الكاميرا';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'جودة الكاميرا';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'جودة مشاركة الشاشة';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'معدل الإطارات';

  @override
  String get audioAndVideoFrameRate15Label => '15 إطارًا في الثانية';

  @override
  String get audioAndVideoFrameRate30Label => '30 إطارًا في الثانية';

  @override
  String get audioAndVideoFrameRate60Label => '60 إطارًا في الثانية';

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
      'لا تسأل عند إخفاء الكاميرا الخاصة بي';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'لا تسأل عند إخفاء مشاركة شاشتي';

  @override
  String get userSettingsNavNotifications => 'الإشعارات';

  @override
  String get notificationsGeneralSectionTitle => 'عام';

  @override
  String get notificationsEnableNotificationsLabel => 'تفعيل الإشعارات';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'تلقَّ إشعارات عند استلام الرسائل. قد تحتاج إلى السماح بالإشعارات لتطبيق $productName في إعدادات جهازك. للتحكم في الإشعارات لكل قناة/مجتمع، افتح إعدادات الإشعارات من قائمة المجتمع.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'تفعيل إشعارات سطح المكتب';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'يستخدم مركز إشعارات نظام التشغيل. للتحكم في الإشعارات لكل قناة/مجتمع، انقر بزر الماوس الأيمن على أيقونة المجتمع وافتح إعدادات الإشعارات.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'مهلة عدم النشاط لإشعارات الدفع';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return 'يتجنب $productName إرسال إشعارات الدفع إلى أجهزتك المحمولة عندما تكون أمام الكمبيوتر. اختر مدة عدم النشاط على سطح المكتب قبل أن تبدأ إشعارات الدفع بالوصول إليك.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute دقيقة';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'تفضيلات الإشارة';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'تفضيل الإشارة في الردود';

  @override
  String get notificationsMentionNoPreferenceName => 'بلا تفضيل';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'تفضيل الإشارة بـ @';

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
      'تفضيل عدم الإشارة بـ @';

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
  String get notificationsTtsSectionTitle => 'إشعارات تحويل النص إلى كلام';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'تفعيل تشغيل رسائل /tts صوتيًا';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'السماح للأمر /tts بقراءة رسالتك بصوت عالٍ. عند تعطيل هذا الإعداد تبقى هذه الأوامر نصًا عاديًا.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => 'اضبط سرعة التشغيل في ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'إمكانية الوصول';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'سرد الرسائل تلقائيًا';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'يحوّل المحتوى الوارد إلى كلام، بغض النظر عما إذا كان قد أتى من /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'كل القنوات';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'يقرأ كل رسالة واردة بصوت عالٍ، بغض النظر عن القناة المفتوحة.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'القناة النشطة فقط';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'يقرأ رسائل القناة التي تشاهدها فقط. تنتقل القراءة معك بين القنوات.';

  @override
  String get notificationsTtsModeNeverName => 'عدم القراءة تلقائيًا';

  @override
  String get notificationsTtsModeNeverDescription =>
      'يبقى صامتًا ما لم يستخدم أحدهم الأمر /tts يدويًا.';

  @override
  String get notificationsTtsModeAriaLabel => 'نطق جميع الرسائل بصوت عالٍ';

  @override
  String get notificationsSoundsSectionTitle => 'الأصوات';

  @override
  String get notificationsMasterVolumeLabel => 'مستوى الصوت الرئيسي';

  @override
  String get notificationsMasterVolumeDescription =>
      'يضبط مستوى صوت كل المؤثرات الصوتية. الإعدادات المخصصة لكل صوت لا تتأثر بهذا.';

  @override
  String get notificationsResetToDefaultVolume =>
      'إعادة ضبط مستوى الصوت إلى الافتراضي';

  @override
  String get notificationsDisableAllSoundsLabel => 'تعطيل جميع أصوات الإشعارات';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'سيتم الاحتفاظ بإعدادات صوت الإشعارات الحالية.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'إظهار المزيد من المؤثرات الصوتية';

  @override
  String get notificationsShowFewerSoundEffects =>
      'إظهار عدد أقل من المؤثرات الصوتية';

  @override
  String get notificationsPreviewSound => 'معاينة الصوت';

  @override
  String get notificationsPerSoundVolumeTitle => 'مستوى الصوت لكل صوت';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'عيّن مستوى صوت مخصصًا لكل صوت على حدة. الأصوات التي ليس لها مستوى مخصص تتبع مستوى الصوت الرئيسي.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'تجاوزات مستوى الصوت المخصصة النشطة: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'متابعة الرئيسي • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'إعادة ضبط $label إلى مستوى الصوت الرئيسي';
  }

  @override
  String get notificationsResetAllOverrides => 'إعادة ضبط كل التجاوزات';

  @override
  String notificationsMuteSound(String label) {
    return 'كتم صوت $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'إلغاء كتم صوت $label';
  }

  @override
  String get notificationsSoundMessage => 'إشعارات رسائل المجتمع';

  @override
  String get notificationsSoundDirectMessage => 'إشعارات الرسائل المباشرة';

  @override
  String get notificationsSoundSameChannelMessage =>
      'إشعارات رسائل القناة الحالية';

  @override
  String get notificationsSoundMute => 'كتم الصوت';

  @override
  String get notificationsSoundUnmute => 'إلغاء كتم الصوت';

  @override
  String get notificationsSoundDeaf => 'تعطيل السمع';

  @override
  String get notificationsSoundUndeaf => 'إلغاء تعطيل السمع';

  @override
  String get notificationsSoundUserJoin => 'انضمام مستخدم إلى القناة';

  @override
  String get notificationsSoundUserLeave => 'مغادرة مستخدم للقناة';

  @override
  String get notificationsSoundUserMove => 'نقل المستخدم القناة';

  @override
  String get notificationsSoundViewerJoin => 'انضمام مشاهد إلى البث';

  @override
  String get notificationsSoundViewerLeave => 'مغادرة مشاهد للبث';

  @override
  String get notificationsSoundVoiceDisconnect => 'تم قطع الاتصال الصوتي';

  @override
  String get notificationsSoundIncomingRing => 'مكالمة واردة';

  @override
  String get notificationsSoundCameraOn => 'تشغيل الكاميرا';

  @override
  String get notificationsSoundCameraOff => 'إيقاف الكاميرا';

  @override
  String get notificationsSoundScreenShareStart => 'بدء مشاركة الشاشة';

  @override
  String get notificationsSoundScreenShareStop => 'إيقاف مشاركة الشاشة';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'تعذر تحديث مهلة إشعارات الدفع. حاول مرة أخرى.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'تعذر تحديث تفضيل الإشارة. حاول مرة أخرى.';

  @override
  String get notificationsPermissionDeniedTitle => 'الإشعارات محظورة';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'تعذر تمكين الإشعارات. اسمح بإذن الإشعارات للمتابعة.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'مزوّد الإشعارات الفورية';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'الموزّع';

  @override
  String get notificationsPushDeliveryDistributorNone => 'غير محدد';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'اختيار الموزّع';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'تغيير موزّع الإشعارات الفورية';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'البوابة';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'مُرحِّل Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'قيد الاستخدام';

  @override
  String get notificationsPushDeliveryRelayOff => 'معطّل';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'غير مستخدم';

  @override
  String get notificationsPushRelaySectionTitle => 'مُرحِّل الإشعارات الفورية';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return 'لا يوصّل $pushProvider الإشعارات الفورية إلا عبر خدمته الخاصة، لذلك تمر إشعارات هذا الجهاز عبر مُرحِّل Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'استخدام مُرحِّل Fluxer للإشعارات';

  @override
  String get notificationsPushRelayConsentDescription =>
      'إيقاف هذا الخيار يزيل تسجيل الإشعارات لهذا الجهاز، فيتوقف عن تلقي الإشعارات الفورية.';

  @override
  String get pushRelayConsentTitle => 'مُرحِّل الإشعارات الفورية';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return 'لا يوصّل $pushProvider الإشعارات الفورية إلا عبر خدمته الخاصة، لذلك تمر إشعارات هذا الجهاز عبر مُرحِّل Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'وافق على ';

  @override
  String get pushRelayConsentNoticeLink => 'إشعار خصوصية مُرحِّل الإشعارات';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' لتفعيل الإشعارات الفورية على هذا الجهاز. تكفي الموافقة مرة واحدة لكل جهاز.';

  @override
  String get pushRelayConsentAgree => 'الموافقة والمتابعة';

  @override
  String get pushRelayConsentDecline => 'ليس الآن';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'اللغة والوقت';

  @override
  String get languageAndTimeLanguageSectionTitle => 'لغة الواجهة';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'اختر اللغة المستخدمة في التطبيق بأكمله';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'تنسيق الوقت';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'اختر كيفية عرض الأوقات في جميع أنحاء التطبيق';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'اختيار تنسيق الوقت';

  @override
  String get languageAndTimeTimeFormatAuto => 'تلقائي';

  @override
  String get languageAndTimeTimeFormat12Hour => 'نظام 12 ساعة';

  @override
  String get languageAndTimeTimeFormat24Hour => 'نظام 24 ساعة';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'تنسيق الوقت حسب لغة التطبيق: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'الإعدادات الإقليمية للنظام: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'استخدام لغة النظام لتنسيق الوقت';

  @override
  String get languageAndTimeTimeFormatSyncFailed => 'فشل تحديث تنسيق الوقت';

  @override
  String get userSettingsNavDefaultApps => 'التطبيقات الافتراضية';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'متصفح الويب';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'اختر المتصفح الذي سيتم فتحه عند النقر على رابط.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'إذا كان هناك تطبيق مثبت لموقع ما، فستُفتح الروابط في هذا التطبيق أولاً.';

  @override
  String get defaultAppsWebBrowserInApp => 'متصفح داخل التطبيق';

  @override
  String get defaultAppsWebBrowserExternal => 'المتصفح الخارجي';

  @override
  String get userSettingsNavAppIcon => 'أيقونة التطبيق';

  @override
  String get appIconSectionTitle => 'أيقونة التطبيق';

  @override
  String get appIconSectionDescription =>
      'اختر الأيقونة التي تظهر على شاشتك الرئيسية.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'اختر الأيقونة التي تظهر على شاشتك الرئيسية. يؤدي تغيير الأيقونة إلى إعادة تشغيل التطبيق.';

  @override
  String get appIconAndroidChangeTitle => 'هل تريد تغيير أيقونة التطبيق؟';

  @override
  String get appIconAndroidChangeDescription =>
      'ستتم إعادة تشغيل Fluxer لتطبيق أيقونة الشاشة الرئيسية الجديدة.';

  @override
  String get appIconAndroidChangeConfirm => 'تغيير الأيقونة';

  @override
  String get appIconOptionDefault => 'افتراضي';

  @override
  String get appIconOptionStarfield => 'حقل النجوم';

  @override
  String get appIconOptionSweden => 'السويد';

  @override
  String get appIconOptionGreyscale => 'تدرّج رمادي';

  @override
  String get appIconOptionRainbow => 'قوس قزح';

  @override
  String get appIconOptionWaves => 'أمواج';

  @override
  String get appIconOptionChromaticAberration => 'زيغ لوني';

  @override
  String get appIconOptionDefaultBrutalist => 'وحشي';

  @override
  String get appIconOptionGreyscaleBrutalist => 'وحشي بتدرّج رمادي';

  @override
  String get appIconUnsupported =>
      'تغيير أيقونة التطبيق غير متاح على هذا الجهاز.';

  @override
  String get userSettingsNavAdvanced => 'خيارات متقدمة';

  @override
  String get advancedPerformanceReportingTitle => 'تقارير الأداء';

  @override
  String get advancedCrashReportingSectionDescription =>
      'ساعد Fluxer على إصلاح الأخطاء في هذا التطبيق بمشاركة بيانات الأعطال والأداء. هذا الخيار معطّل افتراضيًا.';

  @override
  String get advancedPerformanceReportingLabel =>
      'إرسال تقارير الأعطال والأداء';

  @override
  String get advancedCrashReportingDescription =>
      'تُرسَل التقارير إلى متتبّع الأخطاء الخاص بـ Fluxer، حتى عندما تكون مسجّلًا الدخول إلى مثيل آخر. ترتبط بمعرّف عشوائي لهذا التثبيت، ولا تتضمن معرّف حسابك أو أسماء المثيلات أو محتوى الرسائل.';

  @override
  String get observabilityReportingConsentTitle => 'ساعد في إصلاح الأعطال';

  @override
  String get observabilityReportingConsentSubtitle =>
      'أُغلق Fluxer بشكل غير متوقع. يساعدنا إرسال تقرير عطل على العثور على المشكلة وإصلاحها بشكل أسرع.';

  @override
  String get observabilityReportingConsentBody =>
      'تتضمن التقارير سجلات الأعطال والأخطاء وبيانات الأداء وأوقات طلبات الشبكة والشاشات والنقرات التي سبقت المشكلة، مرتبطةً بمعرّف عشوائي لهذا التثبيت. لا تتضمن أبدًا محتوى الرسائل، ولا تُرسل إلا إلى أداة تتبع الأخطاء الخاصة بـ Fluxer. يمكنك إيقاف هذا في أي وقت.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'للتفعيل لاحقًا، افتح الإعدادات ← متقدم ← $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'إرسال تقارير الأعطال';

  @override
  String get observabilityReportingConsentDecline => 'لا تسألني مرة أخرى';

  @override
  String get observabilityReportingConsentNotNow => 'ليس الآن';

  @override
  String get advancedSettingsConfigure => 'تكوين';

  @override
  String get advancedSettingsCategoryPrivacy => 'الخصوصية';

  @override
  String get advancedSettingsCategoryAppearance => 'المظهر';

  @override
  String get advancedSettingsCategoryAccessibility => 'إمكانية الوصول';

  @override
  String get advancedSettingsCategoryChat => 'الدردشة';

  @override
  String get advancedSettingsCategoryMedia => 'الوسائط';

  @override
  String get advancedSettingsCategoryVoice => 'صوت';

  @override
  String get advancedSettingsCategoryDeveloper => 'مطور';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'تفعيل تحديد النص';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'السماح بتحديد النص في التطبيق';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'تفعيل الصور المصغّرة عند التنقل في الفيديو';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'صورة مصغرة أو إطار مباشر عند السحب على شريط تقدم الفيديو';

  @override
  String get advancedSettingHapticFeedbackLabel => 'الاهتزاز';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'اهتزاز للتنبيه عند النقر والإجراءات. لن تتم مزامنته عبر الأجهزة.';

  @override
  String get advancedSettingShowNekoLabel => 'إظهار Neko';

  @override
  String get advancedSettingShowNekoDescription => 'قط نيكو يطارد مؤشر الفأرة';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'إظهار Neko في مربع إدخال الدردشة لديك';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'رسوم متحركة لتكبير الشاشة';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'تصغير شعار التطبيق عند مغادرة شاشة البداية';

  @override
  String get advancedSettingSplashQuotesLabel => 'اقتباسات شاشة البداية';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'عرض اقتباس عشوائي على شاشة البداية. لا تتم مزامنته بين الأجهزة.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'تلميحات لوحة المفاتيح';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'إظهار اختصارات لوحة المفاتيح في التلميحات';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'سلوك الانضمام إلى القناة الصوتية';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'التأكيد أو النقر المزدوج للانضمام إلى القنوات الصوتية في المجتمعات';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'اشتراط النقر المزدوج للانضمام إلى القنوات الصوتية';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'التأكيد قبل الانضمام إلى القنوات الصوتية';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'إرسال صور GIF تلقائيًا عند تحديدها';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'إرسال صور GIF تلقائيًا من منتقي صور GIF بدون تأكيد';

  @override
  String get advancedSettingMediaButtonsLabel => 'أزرار الوسائط';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'تخصيص الأزرار والمؤشرات التي تظهر على مرفقات الوسائط والتضمينات';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'تحميل المرفقات قبل الإرسال';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'بدء تحميل المرفقات بمجرد إضافتها إلى حقل إدخال الرسالة';

  @override
  String get advancedSettingStripTrackingLabel =>
      'إزالة معلمات التتبع من الروابط';

  @override
  String get advancedSettingStripTrackingDescription =>
      'إزالة معلمات التتبع تلقائيًا من الروابط في الرسائل التي ترسلها';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'الوثوق بجميع الروابط الخارجية';

  @override
  String get advancedSettingSearchEnginesLabel => 'محركات البحث';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'تكوين محركات البحث المستخدمة من النص المحدد';

  @override
  String get advancedSettingTranslatorsLabel => 'المترجمون';

  @override
  String get advancedSettingTranslatorsDescription =>
      'تكوين موفري الترجمة المستخدمين من النص المحدد';

  @override
  String get advancedSettingReverseImageSearchLabel => 'البحث العكسي عن الصور';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'مزوّدو البحث العكسي عن الصور';

  @override
  String get advancedSettingMessageActionBarLabel => 'شريط إجراءات الرسالة';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'تخصيص شريط الإجراءات الذي يظهر عند تمرير المؤشر فوق الرسائل';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'الإكمال التلقائي للتعبيرات';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'اختر ما يظهر عند كتابة علامة النقطتين في مربع إدخال الرسائل';

  @override
  String get advancedSettingInputButtonsLabel => 'أزرار إدخال الرسائل';

  @override
  String get advancedSettingInputButtonsDescription =>
      'اختر الأزرار التي ستظهر في مربع إدخال الرسائل';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'التمرير للأسفل عند إرسال رسالة';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'اختر كيفية انتقال الدردشة بعد إرسال رسالة';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'تخطي تأكيد «وضع علامة على الكل كمقروء»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'وضع علامة على كل قنوات صندوق الوارد غير المقروءة كمقروءة فورًا دون طلب تأكيد';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'إخفاء القنوات المكتومة افتراضيًا';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'إخفاء القنوات التي كتمتها من الأشرطة الجانبية للمجتمعات';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'إظهار مؤشر GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'إظهار مؤشر انتهاء صلاحية المرفق';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'إظهار زر الحذف';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'إظهار زر التنزيل';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'إظهار زر «إخفاء التضمينات»';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'إظهار شريط إجراءات الرسالة';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'إظهار زر المزيد فقط';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'إظهار التفاعلات السريعة';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'تفعيل التوسيع بمفتاح Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'إظهار الرموز التعبيرية الافتراضية في الإكمال التلقائي للتعبيرات';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'إظهار الرموز التعبيرية المخصصة في الإكمال التلقائي للتعبيرات';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'إظهار الملصقات في الإكمال التلقائي للتعبيرات';

  @override
  String get advancedSettingShowGifsButtonLabel => 'إظهار زر صور GIF';

  @override
  String get advancedSettingShowStickersButtonLabel => 'إظهار زر الملصقات';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'إظهار زر الرموز التعبيرية';

  @override
  String get advancedSettingShowSendButtonLabel => 'إظهار زر الإرسال';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'إظهار تنبيهات الأجهزة الجديدة';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'السؤال عند توصيل أجهزة صوت جديدة';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'عناصر تحكم مستوى صوت الاتصال';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'إظهار عناصر تحكم مستوى صوت المشاركين لكل جهاز في قوائم الصوت';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'سلوك معاينة مشاركة الشاشة';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'سلوك المعاينة والنافذة المنفصلة والصورة المصغرة للبث';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'برنامج ترميز مشاركة الشاشة';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'برنامج ترميز الفيديو لمشاركة الشاشة';

  @override
  String get advancedSettingScreenShareCodecAuto => 'تلقائي (موصى به)';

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
      'إيقاف معاينة مشاركة الشاشة مؤقتًا في الخلفية';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'إخفاء الصورة المصغرة لمعاينة البث الخاص بي';

  @override
  String get advancedSettingDeveloperModeLabel => 'تفعيل وضع المطور';

  @override
  String get advancedSettingDeveloperModeDescription => 'تفعيل وضع المطور';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'محرك البحث الافتراضي';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'اختر محرك البحث الذي سيتم استخدامه افتراضيًا عند البحث عن النص المحدد.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'محركات البحث المضمّنة';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'تفعيل أو تعطيل محركات البحث المدمجة. تظهر المحركات المفعّلة في قائمة سياق الرسالة عند تحديد النص.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'محركات البحث المخصصة';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'أضف محركات البحث الخاصة بك بنمط عنوان URL مخصص. استخدم \"$query\" كعنصر نائب لنص البحث.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'إضافة محرك بحث';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'فعّل محرك بحث واحدًا على الأقل أدناه.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'إزالة محرك البحث';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'المترجم الافتراضي';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'اختر المترجم الذي سيُستخدم افتراضيًا عند ترجمة النص المحدد.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'أدوات الترجمة المضمّنة';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'تفعيل أو تعطيل أدوات الترجمة المدمجة. تظهر أدوات الترجمة المفعّلة في قائمة سياق الرسالة عند تحديد النص.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'المترجمون المخصصون';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'أضف مترجمين خاصين بك بنمط عنوان URL مخصص. استخدم \"$query\" كعنصر نائب للنص المراد ترجمته.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'إضافة مترجم';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'فعّل مترجمًا واحدًا على الأقل أدناه.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'إزالة المترجم';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'البحث العكسي الافتراضي عن الصور';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'اختر خدمة البحث العكسي عن الصور التي تُستخدم افتراضيًا عند البحث عن صورة.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'البحث العكسي عن الصور المضمّن';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'فعّل أو عطّل موفري البحث العكسي عن الصور المضمّنين. يظهر الموفرون المفعّلون في خيارات الصور.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'البحث العكسي المخصص عن الصور';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'أضف مزودي بحث الصور العكسية الخاصين بك بنمط عنوان URL مخصص. استخدم \"$url\" كعنصر نائب لرابط الصورة.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'إضافة بحث عكسي بالصور';

  @override
  String searchProviderSearchWith(String engine) {
    return 'البحث باستخدام $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'الترجمة باستخدام $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'فعّل مزودًا واحدًا على الأقل للبحث العكسي عن الصور أدناه.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'إزالة البحث العكسي عن الصور';

  @override
  String get advancedSettingAddSearchEngineTitle => 'إضافة محرك بحث';

  @override
  String get advancedSettingEditSearchEngineTitle => 'تعديل محرك البحث';

  @override
  String get advancedSettingAddTranslatorTitle => 'إضافة مزود ترجمة';

  @override
  String get advancedSettingEditTranslatorTitle => 'تعديل مزود الترجمة';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'إضافة محرك بحث عكسي بالصور';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'تعديل محرك البحث العكسي للصور';

  @override
  String get advancedSettingSearchProviderNameLabel => 'الاسم';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'نمط عنوان URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'محرك البحث الخاص بي';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'المترجم الخاص بي';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'بحثي العكسي عن الصور';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'استخدم \'$query\' حيث يجب إدراج نص البحث.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'استخدم \"$query\" حيث يجب إدراج النص المراد ترجمته.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'استخدم \'$url\' حيث يجب إدراج عنوان URL للصورة.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'الاسم مطلوب.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'نمط عنوان URL مطلوب.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'يجب أن يحتوي نمط عنوان URL على العنصر النائب \"$query\".';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'يجب أن يحتوي نمط عنوان URL على العنصر النائب \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'يجب أن يكون نمط عنوان URL صالحًا.';

  @override
  String get advancedSettingAddSearchProviderAction => 'إضافة';

  @override
  String get advancedSettingEditSearchProviderAction => 'تعديل';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'إزالة';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'هل أنت متأكد أنك تريد إزالة $engineName؟';
  }

  @override
  String get userSettingsNavApplications => 'التطبيقات';

  @override
  String get userSettingsNavAppLogs => 'سجلات التطبيق';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'سياسة خصوصية تطبيق Fluxer';

  @override
  String get userSettingsTitle => 'الإعدادات';

  @override
  String get userSettingsCopyAppInfo => 'نسخ معلومات التطبيق';

  @override
  String get userSettingsNavDeveloperTools => 'أدوات المطور';

  @override
  String get userSettingsNavLimitsConfig => 'تكوين الحدود';

  @override
  String get userSettingsNavFeatureFlags => 'علامات الميزات';

  @override
  String get userSettingsNavHelp => 'المساعدة والدعم';

  @override
  String get userSettingsNavWhatsNew => 'ما الجديد';

  @override
  String get userSettingsJoinFluxerLabs => 'انضم إلى مختبرات Fluxer';

  @override
  String get userSettingsGiveFeedback => 'إرسال ملاحظات';

  @override
  String get userSettingsNavAppLicenses => 'تراخيص التطبيق';

  @override
  String get userSettingsAppLicensesDescription =>
      'البرامج مفتوحة المصدر المستخدمة في هذا التطبيق. هذا التطبيق مبني باستخدام Flutter.';

  @override
  String get userSettingsAppLicensesLoadError => 'تعذر تحميل تراخيص التطبيق.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تراخيص',
      one: 'ترخيص واحد',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'تسجيل الخروج';

  @override
  String get userSettingsLogOutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'يمكنك تسجيل الدخول مرة أخرى في أي وقت.';

  @override
  String get quickSwitcherTabSearch => 'بحث';

  @override
  String get quickSwitcherTabFriends => 'الأصدقاء';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'البحث عن قنوات أو أشخاص أو مجتمعات';

  @override
  String get quickSwitcherSearchFriends => 'البحث في الأصدقاء';

  @override
  String get quickSwitcherNoMatchesFound => 'لم يتم العثور على نتائج مطابقة';

  @override
  String get quickSwitcherEmptyHint =>
      'جرّب اسمًا مختلفًا أو استخدم البادئات @ / # / ! / * لتصفية النتائج.';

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
  String get quickSwitcherSectionPeople => 'الأشخاص';

  @override
  String get quickSwitcherSectionTextChannels => 'القنوات النصية';

  @override
  String get quickSwitcherSectionVoiceChannels => 'القنوات الصوتية';

  @override
  String get quickSwitcherSectionCommunities => 'المجتمعات';

  @override
  String get quickSwitcherHomeLabel => 'الرئيسية';

  @override
  String get quickSwitcherDirectMessagesLabel => 'الرسائل المباشرة';

  @override
  String get quickSwitcherUserSettingsLabel => 'إعدادات المستخدم';

  @override
  String get quickSwitcherNotificationsLabel => 'الإشعارات';

  @override
  String get quickSwitcherBookmarksLabel => 'الإشارات المرجعية';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'إزالة الإشارة المرجعية';

  @override
  String get savedMessagesAddedToast => 'أُضيف إلى الإشارات المرجعية';

  @override
  String get savedMessagesRemovedToast => 'أُزيل من الإشارات المرجعية';

  @override
  String get quickSwitcherMentionsLabel => 'الإشارات';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'لا يوجد أصدقاء بعد';

  @override
  String get quickSwitcherFriendsEmptyHint => 'أضف صديقًا للبدء.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'لا يوجد أصدقاء يطابقون هذا البحث';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'جرّب اسمًا مختلفًا.';

  @override
  String get uiClose => 'إغلاق';

  @override
  String get chatJumpToBottom => 'الانتقال إلى الأسفل';

  @override
  String get chatUnreadDividerNew => 'جديد';

  @override
  String get uiConfirm => 'تأكيد';

  @override
  String get uiUnderstood => 'فهمت';

  @override
  String get uiLoading => 'جارٍ التحميل';

  @override
  String get uiSearch => 'بحث';

  @override
  String get uiStartCall => 'بدء المكالمة';

  @override
  String get uiStartVideoCall => 'بدء مكالمة فيديو';

  @override
  String get uiPlay => 'تشغيل';

  @override
  String get uiPause => 'إيقاف مؤقت';

  @override
  String get uiDownload => 'تنزيل';

  @override
  String get uiMoreActions => 'المزيد من الإجراءات';

  @override
  String get uiUnsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get uiReset => 'إعادة تعيين';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'فتح منتقي الألوان';

  @override
  String get uiSelectPlaceholder => 'تحديد';

  @override
  String get uiSearchPlaceholder => 'بحث';

  @override
  String get uiNoOptionsFound => 'لم يتم العثور على خيارات';

  @override
  String get uiDismissNotification => 'رفض الإشعار';

  @override
  String get uiColorPickerTitle => 'منتقي الألوان';

  @override
  String get mentionConfirmTitle => 'الإشارة إلى الجميع؟';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'سيؤدي هذا إلى إخطار $count عضوًا. هل تريد المتابعة؟';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'سيؤدي هذا إلى إخطار $count عضوًا متصلًا بالإنترنت. هل تريد المتابعة؟';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'سيؤدي هذا إلى إخطار $count من الأعضاء الذين لديهم دور $roleName. هل تريد المتابعة؟';
  }

  @override
  String get mentionConfirmButton => 'إشارة';

  @override
  String get composerEmojiUnavailable =>
      'لا يمكنك استخدام هذا الرمز التعبيري هنا.';

  @override
  String get instanceUrlLabel => 'عنوان URL للمثيل';

  @override
  String get instanceUrlPlaceholder => 'أدخل عنوان URL للمثيل (مثل fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'استخدم fluxer.com للمثيل الرسمي، أو عنوان URL الدقيق لمثيل مستضاف ذاتيًا.';

  @override
  String get resetToDefaultInstance => 'إعادة الضبط إلى Fluxer';

  @override
  String get instanceConnect => 'اتصال';

  @override
  String get instanceConnecting => 'جارٍ الاتصال…';

  @override
  String get instanceConnectFailed => 'فشل الاتصال بالخادم';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'تعذر الاتصال بـ $domain. حاول مرة أخرى.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'تعذّرت قراءة إعدادات هذا المثيل. تحقق من العنوان وحاول مرة أخرى.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'هذا المثيل قديم بالنسبة لهذا التطبيق. اطلب من المسؤول عن $domain تحديث Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return 'يعمل $domain بإصدار من Fluxer أحدث من هذا التطبيق. حدّث التطبيق، ثم حاول مرة أخرى.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return 'لا يستخدم $domain اتصالاً آمنًا (https). يتصل Fluxer عبر http فقط بالمثيلات الموجودة على شبكتك المحلية.';
  }

  @override
  String get instanceCompatibilityTitle => 'لا يمكن استخدام هذا المثيل';

  @override
  String get instanceCompatibilityRetry => 'حاول مرة أخرى';

  @override
  String get instanceCompatibilityUpdateApp => 'تحديث التطبيق';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'راجع صفحة الحالة للاطلاع على التحديثات.';

  @override
  String get instanceCompatibilityStatusPageLink => 'صفحة الحالة';

  @override
  String get recentInstances => 'الخوادم الأخيرة';

  @override
  String removeRecentInstance(String domain) {
    return 'إزالة $domain من الخوادم الأخيرة';
  }

  @override
  String get instanceSheetTitle => 'الاتصال بخادم';

  @override
  String get changeInstance => 'تغيير';

  @override
  String get instanceConnectionRequired => 'اتصل بالخادم لتسجيل الدخول';

  @override
  String get guildNavbarDirectMessages => 'الرسائل المباشرة';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'استكشاف المجتمعات';

  @override
  String get discoveryExplore => 'استكشاف';

  @override
  String get discoveryExplorePublicCommunities => 'استكشاف المجتمعات العامة';

  @override
  String get discoveryListingSubheading =>
      'هل ترغب في إدراج مجتمعك هنا؟ قدم طلبًا إذا كنت تستوفي المتطلبات في إعدادات مجتمعك > استكشاف.';

  @override
  String get discoverySearchCommunities => 'البحث عن مجتمعات';

  @override
  String get discoveryFilterByLanguage => 'تصفية حسب اللغة';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'كل اللغات';

  @override
  String get discoveryAllCategories => 'الكل';

  @override
  String get discoveryCategoryGaming => 'ألعاب';

  @override
  String get discoveryCategoryMusic => 'موسيقى';

  @override
  String get discoveryCategoryEntertainment => 'ترفيه';

  @override
  String get discoveryCategoryEducation => 'تعليم';

  @override
  String get discoveryCategoryScienceAndTechnology => 'العلوم والتكنولوجيا';

  @override
  String get discoveryCategoryContentCreator => 'صانع محتوى';

  @override
  String get discoveryCategoryAnimeAndManga => 'أنمي ومانغا';

  @override
  String get discoveryCategoryMoviesAndTv => 'أفلام وتلفزيون';

  @override
  String get discoveryCategoryOther => 'أخرى';

  @override
  String get discoveryNoCommunitiesMatch => 'لا توجد مجتمعات مطابقة.';

  @override
  String get discoveryJoinCommunity => 'الانضمام إلى المجتمع';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'منضم';

  @override
  String discoveryOnlineCount(String count) {
    return '$count متصل';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString أعضاء',
      one: 'عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'لا يوجد وصف.';

  @override
  String get discoveryCommunities => 'المجتمعات';

  @override
  String get discoveryJoinErrorGenericTitle => 'تعذّر الانضمام إلى هذا المجتمع';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'حدث خطأ ما. يرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get discoveryJoinErrorFullTitle => 'هذا المجتمع ممتلئ';

  @override
  String get discoveryJoinErrorFullMessage =>
      'لقد وصل هذا المجتمع إلى الحد الأقصى لعدد الأعضاء، لذا لا يمكنك الانضمام الآن.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'لقد وصلت إلى الحد الأقصى من المجتمعات';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'لقد بلغت الحد الأقصى لعدد المجتمعات. غادر أحدها وحاول مرة أخرى.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'لا يمكنك الانضمام إلى هذا المجتمع';

  @override
  String get discoveryJoinErrorBannedMessage => 'لقد تم حظرك من هذا المجتمع.';

  @override
  String get discoveryJoinErrorNotAvailableTitle => 'هذا المجتمع لم يعد متاحًا';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'ربما خرج هذا المجتمع من «استكشاف» أو أوقف انضمام أعضاء جدد. حدّث الصفحة ولن يظهر لك مرة أخرى.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'أنت تفعل ذلك بسرعة كبيرة';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'الرجاء الانتظار لحظة والمحاولة مرة أخرى.';

  @override
  String get guildNavbarAddCommunity => 'إضافة مجتمع';

  @override
  String get guildNavbarHelp => 'مساعدة';

  @override
  String get scrollIndicatorNew => 'جديد';

  @override
  String get scrollIndicatorNewMessages => 'رسائل جديدة';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'طي $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'محدد';

  @override
  String get guildNavbarGuildUnread => 'غير مقروءة';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منشنات',
      one: 'منشن واحد',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'مكتوم';

  @override
  String get authShowPassword => 'عرض كلمة المرور';

  @override
  String get authHidePassword => 'إخفاء كلمة المرور';

  @override
  String get authCheckStillWorking => 'لا يزال قيد المعالجة…';

  @override
  String get authVerificationFailed => 'تعذر إكمال التحقق. حاول مرة أخرى.';

  @override
  String get chatLoadingMessages => 'جارٍ تحميل الرسائل';

  @override
  String get friendsMessageFriend => 'رسالة';

  @override
  String get friendsFriendActions => 'إجراءات الصديق';

  @override
  String get friendsAcceptRequest => 'قبول طلب الصداقة';

  @override
  String get friendsDeclineRequest => 'رفض طلب صداقة';

  @override
  String get friendsCancelRequest => 'إلغاء طلب الصداقة';

  @override
  String get friendsOpenInbox => 'صندوق الوارد';

  @override
  String get friendsPageTitle => 'أصدقائي';

  @override
  String get friendsActiveNowTitle => 'نشط الآن';

  @override
  String get friendsActiveNowEmptyTitle => 'الجو هادئ حاليًا...';

  @override
  String get friendsActiveNowEmptyBody =>
      'عندما يكون أصدقاؤك نشطين في القنوات الصوتية، سيظهر نشاطهم هنا.';

  @override
  String get friendsTabOnline => 'متصل';

  @override
  String get friendsTabAll => 'الكل';

  @override
  String get friendsTabPending => 'معلّق';

  @override
  String get friendsTabBlocked => 'محظور';

  @override
  String get friendsSearchOnline => 'البحث عن الأصدقاء المتصلين';

  @override
  String get friendsSearchAll => 'البحث في الأصدقاء';

  @override
  String get friendsSearchPending => 'البحث عن الطلبات المعلقة';

  @override
  String get friendsSearchBlocked => 'البحث في المستخدمين المحظورين';

  @override
  String get friendsEmptySearchTitle => 'لا يوجد أصدقاء يطابقون هذا البحث';

  @override
  String get friendsEmptySearchBody => 'جرّب اسمًا آخر أو تحقق من الإملاء.';

  @override
  String get friendsEmptyOnlineTitle => 'لا يوجد أصدقاء متصلون';

  @override
  String get friendsEmptyOnlineBody => 'عندما يصبحون متصلين، سيظهرون هنا.';

  @override
  String get friendsEmptyAllTitle => 'لا يوجد أصدقاء بعد';

  @override
  String get friendsEmptyAllBody =>
      'حيث نحن ذاهبون، نحتاج إلى مزيد من الأصدقاء.';

  @override
  String get friendsEmptyPendingTitle => 'لا توجد طلبات معلقة';

  @override
  String get friendsEmptyPendingBody => 'تظهر طلبات الصداقة المعلقة هنا.';

  @override
  String get friendsEmptyBlockedBody => 'لم تحظر أي شخص.';

  @override
  String get friendsOutgoingStatus => 'طلب صداقة صادر';

  @override
  String get friendsBlockedStatus => 'محظور';

  @override
  String get profileRemoveFriend => 'إزالة صديق';

  @override
  String get profileUnblockUser => 'إلغاء حظر المستخدم';

  @override
  String get profileAcceptFriendRequest => 'قبول طلب الصداقة';

  @override
  String get profileCancelFriendRequest => 'إلغاء طلب الصداقة';

  @override
  String get profileSendFriendRequest => 'إضافة صديق';

  @override
  String get accountOverflowMenu => 'خيارات الحساب';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navNotifications => 'الإشعارات';

  @override
  String get navYou => 'أنت';

  @override
  String get guildFolderSettingsTitle => 'إعدادات المجلد';

  @override
  String get guildFolderNameLabel => 'اسم المجلد';

  @override
  String get guildFolderColorLabel => 'لون المجلد';

  @override
  String get guildFolderShowIconWhenCollapsed => 'إظهار الأيقونة عند الطي';

  @override
  String get guildFolderIconLabel => 'أيقونة المجلد';

  @override
  String get guildFolderDelete => 'حذف المجلد';

  @override
  String get guildFolderIconFolder => 'مجلد';

  @override
  String get guildFolderIconStar => 'نجمة';

  @override
  String get guildFolderIconHeart => 'قلب';

  @override
  String get guildFolderIconBookmark => 'إشارة مرجعية';

  @override
  String get guildFolderIconGameController => 'وحدة تحكم الألعاب';

  @override
  String get guildFolderIconShield => 'درع';

  @override
  String get guildFolderIconMusicNote => 'نوتة موسيقية';

  @override
  String get guildFolderMarkAsRead => 'وضع علامة على المجلد كمقروء';

  @override
  String get guildBulkMuteCommunities => 'كتم المجتمعات';

  @override
  String get guildBulkUnmuteCommunities => 'إلغاء كتم المجتمعات';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'إعدادات إشعارات المجتمع';

  @override
  String get guildBulkCommunityPrivacySettings => 'إعدادات خصوصية المجتمع';

  @override
  String get guildBulkAllowEveryoneAndHere => 'السماح لـ @everyone و @here';

  @override
  String get guildBulkAllowRoleMentions => 'السماح بالإشارة إلى الأدوار';

  @override
  String get guildBulkEnableMobilePush => 'تفعيل إشعارات الدفع على الجوال';

  @override
  String get guildBulkDisableMobilePush => 'تعطيل إشعارات الدفع على الجوال';

  @override
  String get guildBulkAllowDirectMessages => 'السماح بالرسائل المباشرة';

  @override
  String get guildBulkBlockDirectMessages => 'حظر الرسائل المباشرة';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'السماح بالرسائل المباشرة من البوتات';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'حظر الرسائل المباشرة من البوتات';

  @override
  String get guildNavbarGroupDm => 'محادثة جماعية';

  @override
  String get guildNavbarCreateChannel => 'إنشاء قناة';

  @override
  String get guildNavbarChannelType => 'نوع القناة';

  @override
  String get guildNavbarTextChannel => 'قناة نصية';

  @override
  String get guildNavbarTextChannelDescription =>
      'إرسال رسائل وصور وملفات GIF ورموز تعبيرية';

  @override
  String get guildNavbarVoiceChannel => 'قناة صوتية';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'تواصلوا معًا بالصوت والفيديو ومشاركة الشاشة';

  @override
  String get guildNavbarLinkChannel => 'ربط قناة';

  @override
  String get guildNavbarLinkChannelDescription =>
      'وصول سريع إلى موقع خارجي أو مورد';

  @override
  String get guildNavbarNameLabel => 'الاسم';

  @override
  String get guildNavbarNewChannelHint => 'قناة-جديدة';

  @override
  String get guildNavbarUrlLabel => 'عنوان URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'اختيار نوع القناة';

  @override
  String get guildNavbarPrivateChannel => 'قناة خاصة';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'سيتمكن الأعضاء والأدوار المحددة فقط من رؤية هذه القناة.';

  @override
  String get guildNavbarAddMembersOrRoles => 'إضافة أعضاء أو أدوار';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'ابحث عن أعضاء أو أدوار';

  @override
  String get guildNavbarCreateCategory => 'إنشاء فئة';

  @override
  String get guildNavbarNewCategoryHint => 'فئة جديدة';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'دعوة الأصدقاء إلى $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'سيتم توجيه المستلمين إلى #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'البحث في الأصدقاء';

  @override
  String get guildNavbarNoFriendsYet => 'لا يوجد أصدقاء بعد';

  @override
  String get guildNavbarNoResults => 'لا توجد نتائج';

  @override
  String get guildNavbarInviteLinkPrompt => 'أو، أرسل رابط دعوة لصديق:';

  @override
  String get guildNavbarInviteLink => 'رابط الدعوة';

  @override
  String get guildNavbarCopy => 'نسخ';

  @override
  String get guildNavbarCopied => 'تم النسخ!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'ينتهي رابط دعوتك خلال 7 أيام.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'رابط الدعوة هذا لا تنتهي صلاحيته أبدًا.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'ينتهي رابط دعوتك خلال $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'تعديل رابط الدعوة';

  @override
  String get guildNavbarInviteLinkSettings => 'إعدادات رابط الدعوة';

  @override
  String get guildNavbarExpireAfter => 'تنتهي الصلاحية بعد';

  @override
  String get guildNavbarMaxUses => 'الحد الأقصى لعدد مرات الاستخدام';

  @override
  String get guildNavbarGrantTemporaryMembership => 'منح عضوية مؤقتة';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'سيتم إزالة الأعضاء عند عدم الاتصال بالإنترنت ما لم يتم تعيين دور';

  @override
  String get guildNavbarCreateNewLink => 'إنشاء رابط جديد';

  @override
  String get guildNavbarSent => 'تم الإرسال';

  @override
  String get guildNavbarInvite => 'دعوة';

  @override
  String get guildNavbarLeaveCommunityTitle => 'مغادرة المجتمع';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'هل أنت متأكد أنك تريد مغادرة هذا المجتمع؟ لن تتمكن من رؤية أي رسائل بعد الآن.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'مغادرة المجتمع';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'هل تريد حذف رسائلك في هذا المجتمع؟';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'حذف نهائي لكل رسالة أرسلتها هنا، عبر كل القنوات. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'حذف رسائلي';

  @override
  String get guildNavbarDeletedYourMessages => 'تم حذف رسائلك';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'تعذّر حذف رسائلك';

  @override
  String get guildNavbarRemoveOverride => 'إزالة التجاوز';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'كتم حتى $formattedDate';
  }

  @override
  String get channelMutedHint => 'مكتوم';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'متاح لموظفي $productName فقط';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'تم إيقاف الدعوات مؤقتًا في هذا المجتمع';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'تم إيقاف الدعوات مؤقتًا بعد اشتباه في هجوم';

  @override
  String get guildNavbarDurationNever => 'أبدًا';

  @override
  String get guildNavbarDuration30Minutes => '30 دقيقة';

  @override
  String get guildNavbarDuration1Hour => 'ساعة واحدة';

  @override
  String get guildNavbarDuration6Hours => '6 ساعات';

  @override
  String get guildNavbarDuration12Hours => '12 ساعة';

  @override
  String get guildNavbarDuration1Day => 'يوم واحد';

  @override
  String get guildNavbarDuration7Days => '7 أيام';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count ثانية';
  }

  @override
  String get guildNavbarNever => 'أبدًا';

  @override
  String get guildNavbarNoLimit => 'بلا حدود';

  @override
  String get guildNavbarOneUse => 'استخدام واحد';

  @override
  String guildNavbarUses(int count) {
    return '$count استخدام';
  }

  @override
  String get guildMenuMarkAsRead => 'وضع علامة كمقروءة';

  @override
  String get guildMenuInviteMembers => 'دعوة أعضاء';

  @override
  String get guildMenuCommunitySettings => 'إعدادات المجتمع';

  @override
  String get guildMenuEditCommunityProfile => 'تعديل الملف الشخصي في المجتمع';

  @override
  String get guildMenuUnmuteCommunity => 'إلغاء كتم المجتمع';

  @override
  String get guildMenuMuteCommunity => 'كتم المجتمع';

  @override
  String get guildMenuHideMutedChannels => 'إخفاء القنوات المكتومة';

  @override
  String get guildMenuDebugCommunity => 'تصحيح أخطاء المجتمع';

  @override
  String get guildMenuCopyCommunityId => 'نسخ معرف المجتمع';

  @override
  String get guildMenuReportCommunity => 'الإبلاغ عن المجتمع';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'حتى $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'عام';

  @override
  String get guildMenuSettingsRoles => 'الأدوار والصلاحيات';

  @override
  String get guildMenuSettingsEmoji => 'الرموز التعبيرية';

  @override
  String get guildMenuSettingsStickers => 'الملصقات';

  @override
  String get guildMenuSettingsSafetyModeration => 'السلامة والإشراف';

  @override
  String get guildMenuSettingsActivityLog => 'سجل النشاط';

  @override
  String get guildMenuSettingsWebhooks => 'الويب هوك';

  @override
  String get guildMenuSettingsDiscovery => 'استكشاف';

  @override
  String get guildMenuSettingsMembers => 'الأعضاء';

  @override
  String get guildMenuSettingsInviteLinks => 'الدعوات';

  @override
  String get guildMenuSettingsBans => 'الحظر';

  @override
  String get guildMenuSettingsChannels => 'القنوات';

  @override
  String get guildSettingsNoPermission =>
      'ليس لديك الإذن لعرض علامة تبويب الإعدادات هذه.';

  @override
  String get guildSettingsOverviewIconTitle => 'أيقونة';

  @override
  String get guildSettingsOverviewBannerTitle => 'لافتة';

  @override
  String get guildSettingsOverviewNameTitle => 'الاسم';

  @override
  String get guildSettingsOverviewNameHint => 'مجتمعي الرائع';

  @override
  String get guildSettingsCreateRole => 'إنشاء دور';

  @override
  String get guildSettingsRolesListTitle => 'الأدوار';

  @override
  String get guildSettingsRolesNewRole => 'دور جديد';

  @override
  String get guildSettingsRolesDeleteRole => 'حذف الدور';

  @override
  String get guildSettingsRolesBackToRoles => 'العودة إلى الأدوار';

  @override
  String get guildSettingsBackToSettings => 'العودة إلى الإعدادات';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'تعديل \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'تكوين إعدادات الدور والأذونات';

  @override
  String get guildSettingsRolesDisplaySection => 'عرض';

  @override
  String get guildSettingsRolesRoleName => 'اسم الدور';

  @override
  String get guildSettingsRolesRoleColor => 'لون الدور';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'اكتب لونًا (hex أو rgb() أو hsl() أو اسمًا) أو استخدم منتقي الألوان.';

  @override
  String get guildSettingsRolesShowSeparately => 'إظهار هذا الدور بشكل منفصل';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'يعرض الأعضاء الذين لديهم هذا الدور في قسم خاص بهم ضمن قائمة الأعضاء.';

  @override
  String get guildSettingsRolesAllowMentions => 'السماح بالإشارة إلى هذا الدور';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'يمكن للأعضاء الذين لديهم صلاحية \"$permission\" دائمًا الإشارة إلى الأدوار، بغض النظر عن هذا الإعداد.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'أيقونة الدور';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'حمّل صورة أو اختر رمزًا تعبيريًا. يظهر بجانب اسم كل عضو أيقونة أعلى دور لديه يحمل أيقونة.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. بحجم $minimumSize على الأقل، وحتى $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'تحميل أيقونة الدور';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'أيقونة الدور الحالية، $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'أيقونة الدور الحالية، صورة مرفوعة';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'اختيار رمز تعبيري';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'تحميل صورة';

  @override
  String get guildSettingsRolesRoleIconRemove => 'إزالة الأيقونة';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'الأيقونات المتحركة غير مدعومة. استخدم صورة ثابتة.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'نوع هذا الملف غير مدعوم. الأنواع المدعومة هي $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'تعذّر تحميل هذه الصورة. جرّب صورة أخرى.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'هكذا تظهر الرسائل';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'أيقونة الدور، $roleName';
  }

  @override
  String get roleIconCropTitle => 'قص أيقونة الدور';

  @override
  String get roleIconCropSave => 'حفظ الأيقونة';

  @override
  String get roleIconCropSkip => 'تخطي الاقتصاص';

  @override
  String get roleIconCropFailed => 'تعذّر قص الأيقونة. حاول مرة أخرى.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'اسحب لتغيير موضع أيقونة الدور واستخدم عجلة التمرير أو إصبعين للتكبير والتصغير. الحد الأدنى الموصى به للحجم هو $minimumWidth×$minimumHeight بكسل.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'استخدم هذا الزر لمسح جميع الأذونات بسرعة.';

  @override
  String get guildSettingsRolesClearPermissions => 'مسح الأذونات';

  @override
  String get guildSettingsRolesPermissionsSection => 'الأذونات';

  @override
  String get guildSettingsRolesSearchPermissions => 'البحث عن الأذونات';

  @override
  String get guildSettingsRolesDenseLayout => 'تخطيط مكثف';

  @override
  String get guildSettingsRolesComfyLayout => 'تخطيط مريح';

  @override
  String get guildSettingsRolesSingleColumn => 'عمود واحد';

  @override
  String get guildSettingsRolesTwoColumns => 'عمودان';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'لم يتم العثور على أذونات';

  @override
  String get guildSettingsRolesHoistOrder => 'ترتيب الظهور';

  @override
  String get guildSettingsRolesResetHoistOrder => 'إعادة التعيين إلى الافتراضي';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'اسحب الأدوار لتخصيص ترتيب ظهورها في قائمة الأعضاء.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'لا توجد أدوار معروضة بشكل منفصل. فعّل «إظهار هذا الدور بشكل منفصل» لأحد الأدوار لتراه هنا.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'تحتاج إلى صلاحية \"$permission\" لتعديل هذه الصلاحيات';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'لا يمكنك تعديل دور مساوٍ لدورك الأعلى أو أعلى منه';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'لا يمكنك منح إذن لا تملكه';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'لا يمكنك إزالة هذا الإذن لأنه سيزيله منك';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'تم تحديث الأدوار بنجاح';

  @override
  String get guildSettingsRolesCreatedSuccess => 'تم إنشاء الدور بنجاح';

  @override
  String get guildSettingsRolesDeletedSuccess => 'تم حذف الدور بنجاح';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'تمت إعادة تعيين ترتيب الظهور إلى الافتراضي';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'اسم الدور مطلوب';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'امنح الدور اسمًا قبل الحفظ.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'تعذّر إنشاء الدور';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'تعذّر تحديث الأدوار';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'تعذّر حذف الدور';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'لم يتم حذف \"$name\". حاول مرة أخرى.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'تعذّر إعادة تعيين ترتيب الظهور';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'حاول مرة أخرى بعد قليل.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'هل أنت متأكد من رغبتك في حذف دور $name؟ أي أعضاء لديهم هذا الدور لن يعود لديهم.';
  }

  @override
  String get permissionCategoryCommunityWide => 'على مستوى المجتمع';

  @override
  String get permissionCategoryMessagesMedia => 'الرسائل والوسائط';

  @override
  String get permissionCategoryModeration => 'الإشراف';

  @override
  String get permissionCategoryChannelAccess => 'الوصول إلى القناة';

  @override
  String get permissionCategoryChannelManagement => 'إدارة القنوات';

  @override
  String get permissionCategoryAudioVideo => 'الصوت والفيديو';

  @override
  String get permissionAdministrator => 'مسؤول';

  @override
  String get permissionAdministratorDescription =>
      'يمنح جميع الأذونات ويتجاوز قيود القنوات. إذن حساس للغاية.';

  @override
  String get permissionViewActivityLog => 'عرض سجل النشاط';

  @override
  String get permissionViewActivityLogDescription =>
      'قراءة سجل نشاط المجتمع الذي يتضمن التغييرات وإجراءات الإشراف.';

  @override
  String get permissionManageCommunity => 'إدارة المجتمع';

  @override
  String get permissionManageCommunityDescription =>
      'تعديل الإعدادات العامة مثل الاسم والوصف والأيقونة.';

  @override
  String get permissionManageRoles => 'إدارة الأدوار';

  @override
  String get permissionManageRolesDescription =>
      'إنشاء الأدوار الأدنى من أعلى دور لديك أو تعديلها أو حذفها. يسمح أيضًا بتعديل تجاوزات أذونات القناة.';

  @override
  String get permissionManageChannels => 'إدارة القنوات';

  @override
  String get permissionManageChannel => 'إدارة القناة';

  @override
  String get permissionManageChannelDescription =>
      'إعادة تسمية هذه القناة وتعديل إعداداتها.';

  @override
  String get permissionManagePermissions => 'إدارة الأذونات';

  @override
  String get permissionManagePermissionsDescription =>
      'تعديل تجاوزات الأذونات للأدوار والأعضاء في هذه القناة.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'إنشاء ويب هوك لهذه القناة أو تعديله أو حذفه.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'الاطّلاع على قائمة أعضاء هذه القناة.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'إدارة روابط الدعوة لهذه القناة.';

  @override
  String get permissionOverwriteDeny => 'رفض';

  @override
  String get permissionOverwriteInherit => 'محايد (موروث)';

  @override
  String get permissionOverwriteAllow => 'سماح';

  @override
  String get permissionOverwriteSetAllHelp =>
      'استخدم هذه الأزرار لتعيين جميع الأذونات بسرعة.';

  @override
  String get permissionManageChannelsDescription =>
      'إنشاء القنوات والفئات أو تعديلها أو حذفها.';

  @override
  String get permissionKickMembers => 'طرد الأعضاء';

  @override
  String get permissionBanMembers => 'حظر الأعضاء';

  @override
  String get permissionCreateInviteLinks => 'إنشاء روابط دعوة';

  @override
  String get permissionChangeOwnNickname => 'تغيير الاسم المستعار الشخصي';

  @override
  String get permissionChangeOwnNicknameDescription => 'تعديل اسمك المستعار.';

  @override
  String get permissionManageNicknames => 'إدارة الأسماء المستعارة';

  @override
  String get permissionManageNicknamesDescription =>
      'تغيير الأسماء المستعارة للأعضاء الآخرين.';

  @override
  String get permissionCreateEmojiStickers => 'إنشاء رموز تعبيرية وملصقات';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'تحميل رموز تعبيرية وملصقات جديدة، وإدارة ما أنشأته بنفسك.';

  @override
  String get permissionManageEmojiStickers =>
      'إدارة الرموز التعبيرية والملصقات';

  @override
  String get permissionManageEmojiStickersDescription =>
      'تعديل أو حذف الرموز التعبيرية والملصقات التي أنشأها أعضاء آخرون.';

  @override
  String get permissionManageWebhooks => 'إدارة الويب هوك';

  @override
  String get permissionManageWebhooksDescription =>
      'إنشاء ويب هوك أو تعديله أو حذفه.';

  @override
  String get permissionSendMessages => 'إرسال الرسائل';

  @override
  String get permissionSendTtsMessages => 'إرسال رسائل تحويل النص إلى كلام';

  @override
  String get permissionSendTtsMessagesDescription =>
      'إرسال رسائل تحويل النص إلى كلام.';

  @override
  String get permissionManageMessages => 'إدارة الرسائل';

  @override
  String get permissionManageMessagesDescription =>
      'حذف رسائل الأعضاء الآخرين. للتثبيت إذن منفصل.';

  @override
  String get permissionPinMessages => 'تثبيت الرسائل';

  @override
  String get permissionEmbedLinks => 'تضمين الروابط';

  @override
  String get permissionAttachFiles => 'إرفاق ملفات';

  @override
  String get permissionMentionEveryone => 'استخدم @everyone أو @here أو @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'الإشارة إلى الجميع أو إلى أي دور (حتى لو لم يكن الدور قابلاً للإشارة إليه).';

  @override
  String get permissionUseExternalEmoji => 'استخدام الرموز التعبيرية الخارجية';

  @override
  String get permissionUseExternalEmojiDescription =>
      'استخدام الرموز التعبيرية من المجتمعات الأخرى.';

  @override
  String get permissionUseExternalStickers => 'استخدام الملصقات الخارجية';

  @override
  String get permissionAddReactions => 'إضافة ردود فعل';

  @override
  String get permissionAddReactionsDescription =>
      'إضافة ردود فعل جديدة على الرسائل.';

  @override
  String get permissionBypassSlowmode => 'تجاوز الوضع البطيء';

  @override
  String get permissionBypassSlowmodeDescription =>
      'تجاهل حدود معدل الرسائل لكل قناة.';

  @override
  String get permissionTimeOutMembers => 'فرض مهلة على الأعضاء';

  @override
  String get permissionTimeOutMembersDescription =>
      'منع الأعضاء من إرسال الرسائل وإضافة ردود الفعل والانضمام إلى القنوات الصوتية لمدة محددة.';

  @override
  String get permissionViewChannel => 'عرض القناة';

  @override
  String get permissionViewChannelMembers => 'عرض أعضاء القناة';

  @override
  String get permissionViewChannelMembersDescription =>
      'الاطّلاع على قائمة أعضاء القنوات في هذا المجتمع.';

  @override
  String get permissionConnect => 'اتصال';

  @override
  String get permissionSpeak => 'التحدث';

  @override
  String get permissionStreamVideo => 'بث الفيديو';

  @override
  String get permissionUseVoiceActivity => 'استخدام النشاط الصوتي';

  @override
  String get permissionUseVoiceActivityDescription =>
      'بدون هذا الإذن، يلزم استخدام الضغط للتحدث.';

  @override
  String get permissionPrioritySpeaker => 'متحدث ذو أولوية';

  @override
  String get permissionMuteMembers => 'كتم صوت الأعضاء';

  @override
  String get permissionDeafenMembers => 'تعطيل سمع الأعضاء';

  @override
  String get permissionMoveMembers => 'نقل الأعضاء';

  @override
  String get permissionMoveMembersDescription =>
      'اسحب الأعضاء بين القنوات التي يمكنهم الوصول إليها.';

  @override
  String get permissionSetVoiceRegion => 'تعيين منطقة الصوت';

  @override
  String get permissionManageThreads => 'إدارة السلاسل';

  @override
  String get permissionManageThreadsDescription =>
      'إعادة تسمية السلاسل وأرشفتها وقفلها وحذفها، وضبط الوضع البطيء لها، وعرض السلاسل الخاصة.';

  @override
  String get permissionCreatePublicThreads => 'إنشاء سلاسل عامة';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'بدء سلاسل يمكن لكل من يستطيع عرض القناة رؤيتها.';

  @override
  String get permissionCreatePrivateThreads => 'إنشاء سلاسل خاصة';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'بدء سلاسل بالدعوة فقط.';

  @override
  String get permissionSendMessagesInThreads => 'إرسال الرسائل في السلاسل';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'إرسال الرسائل في السلاسل ومنشورات المنتدى.';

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
  String get threadErrorArchived => 'هذه السلسلة مؤرشفة.';

  @override
  String get threadErrorLocked =>
      'هذه السلسلة مقفلة. يمكن للمشرفين فقط النشر فيها أو إعادة فتحها.';

  @override
  String get threadErrorAlreadyCreated => 'توجد سلسلة بالفعل لهذه الرسالة.';

  @override
  String get threadErrorMaxActiveThreads =>
      'وصل هذا المجتمع إلى الحد الأقصى للسلاسل النشطة.';

  @override
  String get threadErrorMaxMembers =>
      'وصلت هذه السلسلة إلى الحد الأقصى للأعضاء.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'يمكن تثبيت منشور واحد فقط في هذا المنتدى.';

  @override
  String get threadErrorMaxForumTags =>
      'يمكن أن يحتوي المنتدى على 20 وسمًا كحد أقصى.';

  @override
  String get threadErrorTagNamesUnique => 'يجب أن تكون أسماء الوسوم فريدة.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'أضف وسمًا يمكن للجميع استخدامه قبل جعل الوسوم مطلوبة.';

  @override
  String get threadErrorTagRequired =>
      'اختر وسمًا واحدًا على الأقل لهذا المنشور.';

  @override
  String get threadErrorUnknownTag => 'أحد الوسوم المحددة لم يعد موجودًا.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'إعدادات الإشعارات هذه غير صالحة للسلسلة.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'لا تزال المنشورات قيد الفهرسة. حاول مرة أخرى بعد لحظة.';

  @override
  String get threadErrorInvalidChannelType =>
      'هذا الإجراء غير متاح في هذه القناة.';

  @override
  String get threadCreate => 'إنشاء سلسلة';

  @override
  String get threadName => 'اسم السلسلة';

  @override
  String get threadNameRequired => 'أدخل اسمًا للسلسلة.';

  @override
  String get threadNewThreadPlaceholder => 'سلسلة جديدة';

  @override
  String get threadPrivate => 'سلسلة خاصة';

  @override
  String get threadPrivateDescription =>
      'لا يمكن رؤية هذه السلسلة إلا للأشخاص الذين تدعوهم وللمشرفين.';

  @override
  String get threadStarterMessage => 'رسالة';

  @override
  String get threadStarterMessagePlaceholder => 'أدخل رسالة لبدء المحادثة!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'يمكنك بدء سلسلة أخرى بعد $seconds ثانية.',
      many: 'يمكنك بدء سلسلة أخرى بعد $seconds ثانية.',
      few: 'يمكنك بدء سلسلة أخرى بعد $seconds ثوانٍ.',
      two: 'يمكنك بدء سلسلة أخرى بعد ثانيتين.',
      one: 'يمكنك بدء سلسلة أخرى بعد ثانية واحدة.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'تعذّر بدء السلسلة: $detail';
  }

  @override
  String get threadBrowserTitle => 'السلاسل';

  @override
  String get threadBrowserActive => 'النشطة';

  @override
  String get threadBrowserArchived => 'المغلقة';

  @override
  String get threadBrowserJoined => 'السلاسل التي انضممت إليها';

  @override
  String get threadBrowserOtherActive => 'سلاسل نشطة أخرى';

  @override
  String get threadBrowserPublic => 'السلاسل العامة';

  @override
  String get threadBrowserPrivate => 'السلاسل الخاصة';

  @override
  String get threadBrowserEmpty =>
      'لا توجد سلاسل. ابقَ مركّزًا على محادثة باستخدام سلسلة، وهي قناة نصية مؤقتة.';

  @override
  String get threadBrowserArchivedEmpty => 'لا توجد سلاسل مغلقة.';

  @override
  String get threadBrowserLoadMore => 'تحميل المزيد';

  @override
  String get threadBrowserSearch => 'البحث في السلاسل';

  @override
  String get threadBrowserSearchEmpty => 'لا توجد سلاسل مطابقة';

  @override
  String get threadBrowserSearchEmptyHint =>
      'جرب اسمًا مختلفًا أو تحقق من علامة التبويب الأخرى.';

  @override
  String get threadBrowserSearchFailed =>
      'تعذّر البحث في السلاسل. حاول مرة أخرى لاحقًا.';

  @override
  String get threadBrowserSearchIndexing =>
      'جارٍ تجهيز البحث لهذا المجتمع. سنحاول مرة أخرى بعد قليل...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة',
      many: '$count رسالة',
      few: '$count رسائل',
      two: 'رسالتان',
      one: 'رسالة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'لم تتم إضافة بعض الأدوار المُشار إليها إلى هذه السلسلة.';

  @override
  String get threadMembers => 'أعضاء السلسلة';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'لم ينضم أحد إلى هذه السلسلة بعد.';

  @override
  String threadRemoveMember(String name) {
    return 'إزالة $name من السلسلة';
  }

  @override
  String get threadJoin => 'الانضمام إلى السلسلة';

  @override
  String get threadLeave => 'مغادرة السلسلة';

  @override
  String get threadJoinNotice =>
      'انضم إلى هذه السلسلة لمتابعتها في قائمة قنواتك وتلقي الإشعارات.';

  @override
  String get threadArchivedNotice =>
      'هذه السلسلة مغلقة. سيؤدي إرسال رسالة إلى فتحها مرة أخرى.';

  @override
  String get threadLockedNotice =>
      'هذه السلسلة مقفلة. يمكن للمشرفين فقط إرسال الرسائل.';

  @override
  String get threadArchive => 'إغلاق السلسلة';

  @override
  String get threadUnarchive => 'إعادة فتح السلسلة';

  @override
  String get threadLock => 'قفل السلسلة';

  @override
  String get threadUnlock => 'إلغاء قفل السلسلة';

  @override
  String get threadDelete => 'حذف السلسلة';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'هل أنت متأكد أنك تريد حذف $threadName؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get threadDeleted => 'تم حذف السلسلة';

  @override
  String get threadMarkAsRead => 'وضع علامة كمقروءة';

  @override
  String get threadMute => 'كتم السلسلة';

  @override
  String get threadUnmute => 'إلغاء كتم السلسلة';

  @override
  String get threadMuted => 'تم كتم السلسلة';

  @override
  String get threadUnmuted => 'تم إلغاء كتم السلسلة';

  @override
  String get threadNotificationSettings => 'إعدادات الإشعارات';

  @override
  String get threadNotificationParentDefault =>
      'استخدام إعدادات القناة الافتراضية';

  @override
  String get threadCopyLink => 'نسخ الرابط';

  @override
  String get threadCopyId => 'نسخ معرف السلسلة';

  @override
  String get threadMoreOptions => 'المزيد من الخيارات';

  @override
  String get threadSettings => 'إعدادات السلسلة';

  @override
  String get threadSettingsSaved => 'تم حفظ إعدادات السلسلة';

  @override
  String get threadAutoArchive => 'إخفاء بعد عدم النشاط';

  @override
  String get threadAutoArchiveDescription =>
      'تتوقف السلسلة عن الظهور في قائمة القنوات بعد هذه المدة من عدم النشاط.';

  @override
  String get threadDefaultAutoArchive =>
      'مدة الإخفاء الافتراضية بعد عدم النشاط';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'تتوقف السلاسل الجديدة عن الظهور في قائمة القنوات بعد هذه المدة من عدم النشاط.';

  @override
  String get threadDefaultSlowmode => 'الوضع البطيء الافتراضي للسلاسل';

  @override
  String get threadAutoArchiveOneHour => 'ساعة واحدة';

  @override
  String get threadAutoArchiveOneDay => '24 ساعة';

  @override
  String get threadAutoArchiveThreeDays => '3 أيام';

  @override
  String get threadAutoArchiveOneWeek => 'أسبوع واحد';

  @override
  String get threadInvitable => 'السماح لأي شخص بالدعوة';

  @override
  String get threadInvitableDescription =>
      'يمكن لأعضاء هذه السلسلة الخاصة إضافة أشخاص آخرين.';

  @override
  String threadStartedBy(String name) {
    return 'بدأها $name';
  }

  @override
  String get threadStarterDeleted => 'تم حذف الرسالة الأصلية.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return 'بدأ $username سلسلة: $threadLink. اطّلع على $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'كل السلاسل';

  @override
  String get systemThreadCreatedThreadFallback => 'سلسلة';

  @override
  String systemPreviewThreadCreated(String username) {
    return 'بدأ $username سلسلة.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'لا توجد رموز تعبيرية مخصصة بعد.';

  @override
  String get guildSettingsStickersEmpty => 'لا توجد ملصقات مخصصة بعد.';

  @override
  String get guildSettingsModerationVerificationTitle => 'التحقق من الأعضاء';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'اختر ما يجب أن يستوفيه الأعضاء قبل أن يتمكنوا من النشر أو مراسلة أعضاء المجتمع مباشرة.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'يمكن للأعضاء ذوي الأدوار تجاوز هذه الفحوصات. للمساحات العامة، نوصي بتمكين التحقق.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'تحتاج المجتمعات المدرجة في «استكشاف» إلى التحقق من البريد الإلكتروني على الأقل. لا يمكنك اختيار «لا شيء» ما دام مجتمعك مُدرجًا في «استكشاف».';

  @override
  String get guildSettingsModerationMatureTitle =>
      'المحتوى للبالغين وتحذيرات المحتوى';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'قم بتكوين تسمية المحتوى الناضج وتحذيرات المحتوى الاختيارية للأعضاء.';

  @override
  String get guildSettingsModerationMatureToggle => 'محتوى للبالغين';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'ضع علامة على هذا المجتمع على أنه يحتوي على محتوى ناضج.';

  @override
  String get guildSettingsVerificationNone => 'لا شيء';

  @override
  String get guildSettingsVerificationNoneDescription => 'لا يلزم التحقق.';

  @override
  String get guildSettingsVerificationLow => 'منخفض';

  @override
  String get guildSettingsVerificationLowDescription =>
      'يتطلب عنوان بريد إلكتروني مُوثّق.';

  @override
  String get guildSettingsVerificationMedium => 'متوسط';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'يتطلب عنوان بريد إلكتروني تم التحقق منه، وحسابًا عمره 5 دقائق على الأقل.';

  @override
  String get guildSettingsVerificationHigh => 'مرتفع';

  @override
  String get guildSettingsVerificationHighDescription =>
      'يتطلب كل ما في المستوى المتوسط، بالإضافة إلى كونك عضوًا في المجتمع لمدة 10 دقائق على الأقل.';

  @override
  String get guildSettingsAuditLogDescription =>
      'تتبع إجراءات المشرفين في جميع أنحاء المجتمع.';

  @override
  String get guildSettingsAuditLogEmpty => 'لا توجد سجلات بعد';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'ستظهر إجراءات الإشراف وتغييرات المجتمع هنا.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'جميع المستخدمين';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'جميع الإجراءات';

  @override
  String get guildSettingsAuditLogNoReason => 'لم يتم تقديم سبب.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'مستخدم غير معروف';

  @override
  String get guildSettingsAuditLogReason => 'السبب';

  @override
  String get guildSettingsAuditLogSomeone => 'شخص ما';

  @override
  String get guildSettingsAuditLogSomething => 'شيء ما';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'كيان غير معروف';

  @override
  String get guildSettingsAuditLogNothing => 'لا شيء';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'هدف غير معروف';

  @override
  String get auditLogActionGuildUpdate => 'تم تحديث المجتمع';

  @override
  String get auditLogActionChannelCreate => 'تم إنشاء القناة';

  @override
  String get auditLogActionChannelUpdate => 'تم تحديث القناة';

  @override
  String get auditLogActionChannelDelete => 'تم حذف القناة';

  @override
  String get auditLogActionThreadCreate => 'تم إنشاء السلسلة';

  @override
  String get auditLogActionThreadUpdate => 'تم تحديث السلسلة';

  @override
  String get auditLogActionThreadDelete => 'تم حذف السلسلة';

  @override
  String get auditLogActionChannelOverwriteCreate => 'تمت إضافة تجاوز للقناة';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'تم تحديث تجاوز القناة';

  @override
  String get auditLogActionChannelOverwriteDelete => 'تمت إزالة تجاوز القناة';

  @override
  String get auditLogActionMemberKick => 'تم طرد العضو';

  @override
  String get auditLogActionMemberPrune => 'تم تقليم الأعضاء';

  @override
  String get auditLogActionMemberBanAdd => 'تم حظر العضو';

  @override
  String get auditLogActionMemberBanRemove => 'تم إلغاء حظر العضو';

  @override
  String get auditLogActionMemberUpdate => 'تم تحديث العضو';

  @override
  String get auditLogActionMemberRoleUpdate => 'تم تحديث أدوار العضو';

  @override
  String get auditLogActionMemberMove => 'تم نقل العضو';

  @override
  String get auditLogActionMemberDisconnect => 'تم قطع اتصال العضو';

  @override
  String get auditLogActionBotAdd => 'تمت إضافة بوت';

  @override
  String get auditLogActionRoleCreate => 'تم إنشاء الدور';

  @override
  String get auditLogActionRoleUpdate => 'تم تحديث الدور';

  @override
  String get auditLogActionRoleDelete => 'تم حذف الدور';

  @override
  String get auditLogActionInviteCreate => 'تم إنشاء الدعوة';

  @override
  String get auditLogActionInviteUpdate => 'تم تحديث الدعوة';

  @override
  String get auditLogActionInviteDelete => 'تم حذف الدعوة';

  @override
  String get auditLogActionWebhookCreate => 'تم إنشاء الويب هوك';

  @override
  String get auditLogActionWebhookUpdate => 'تم تحديث الويب هوك';

  @override
  String get auditLogActionWebhookDelete => 'تم حذف الويب هوك';

  @override
  String get auditLogActionEmojiCreate => 'تم إنشاء رمز تعبيري';

  @override
  String get auditLogActionEmojiUpdate => 'تم تحديث الرمز التعبيري';

  @override
  String get auditLogActionEmojiDelete => 'تم حذف الرمز التعبيري';

  @override
  String get auditLogActionStickerCreate => 'تم إنشاء الملصق';

  @override
  String get auditLogActionStickerUpdate => 'تم تحديث الملصق';

  @override
  String get auditLogActionStickerDelete => 'تم حذف الملصق';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'تم حذف الرسالة';

  @override
  String get auditLogActionMessageBulkDelete => 'تم حذف الرسائل';

  @override
  String get auditLogActionMessagePin => 'تم تثبيت الرسالة';

  @override
  String get auditLogActionMessageUnpin => 'تم إلغاء تثبيت الرسالة';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return 'قام $actor بتحديث إعدادات المجتمع.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return 'قام $actor بإنشاء القناة $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return 'قام $actor بتحديث القناة $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return 'قام $actor بحذف القناة $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return 'قام $actor ببدء السلسلة $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return 'قام $actor بتحديث السلسلة $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return 'قام $actor بحذف السلسلة $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return 'قام $actor بإضافة أذونات القناة لـ $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بإضافة أذونات القناة لـ $target في $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return 'قام $actor بتحديث أذونات القناة لـ $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بتحديث أذونات القناة لـ $target في $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return 'قام $actor بإزالة أذونات القناة لـ $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بإزالة أذونات القناة لـ $target في $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return 'قام $actor بطرد $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return 'قام $actor بحظر $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return 'قام $actor بإلغاء حظر $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return 'قام $actor بتحديث $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return 'قام $actor بتحديث الأدوار لـ $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return 'قام $actor بتقليم الأعضاء غير النشطين.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return 'قام $actor بتقليم الأعضاء غير النشطين لمدة $days أيام.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return 'قام $actor بنقل $target إلى قناة صوتية أخرى.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بنقل $target إلى $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return 'قام $actor بفصل $target عن الصوت.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return 'قام $actor بإضافة البوت $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return 'قام $actor بإنشاء الدور $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return 'قام $actor بتحديث الدور $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return 'قام $actor بحذف الدور $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return 'قام $actor بإنشاء الدعوة $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بإنشاء الدعوة $target للقناة $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return 'قام $actor بتحديث الدعوة $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بتحديث الدعوة $target للقناة $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return 'قام $actor بحذف الدعوة $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'قام $actor بحذف الدعوة $target للقناة $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return 'قام $actor بإنشاء الويب هوك $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return 'قام $actor بتحديث الويب هوك $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return 'قام $actor بحذف الويب هوك $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return 'قام $actor بإضافة الرمز التعبيري $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return 'قام $actor بتحديث الرمز التعبيري $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return 'قام $actor بحذف الرمز التعبيري $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return 'قام $actor بإضافة الملصق $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return 'قام $actor بتحديث الملصق $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return 'قام $actor بحذف الملصق $target.';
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
    return 'قام $actor بحذف رسالة.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return 'قام $actor بحذف رسالة في $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return 'قام $actor بحذف عدة رسائل.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return 'قام $actor بحذف $count من الرسائل.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return 'قام $actor بحذف عدة رسائل في $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return 'قام $actor بحذف $count من الرسائل في $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return 'قام $actor بتثبيت رسالة.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return 'قام $actor بتثبيت رسالة في $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return 'قام $actor بإلغاء تثبيت رسالة.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return 'قام $actor بإلغاء تثبيت رسالة في $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return 'نفّذ $actor إجراءً على $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'تم تحديث $field من $oldValue إلى $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'تم تعيين $field إلى $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'تم مسح $field (كانت القيمة $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'تم تحديث $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'تمت إعادة تسمية المجتمع إلى $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'تم تحديث أيقونة المجتمع.';

  @override
  String get auditLogChangePausedInvites => 'تم إيقاف الدعوات مؤقتًا.';

  @override
  String get auditLogChangeResumedInvites => 'تم استئناف الدعوات.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'تم تشغيل اللافتة المنفصلة.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'تم إيقاف اللافتة المنفصلة.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'تم السماح بأسماء مرنة للقنوات النصية.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'تم إيقاف السماح بأسماء مرنة للقنوات النصية.';

  @override
  String get auditLogChangeHidOwnerCrown => 'تم إخفاء تاج مالك المجتمع.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'تم إيقاف إخفاء تاج مالك المجتمع.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'تم السماح للآخرين بنسخ الرموز التعبيرية لهذا المجتمع.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'تم إيقاف السماح للآخرين بنسخ الرموز التعبيرية لهذا المجتمع.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'تم السماح للآخرين بنسخ ملصقات هذا المجتمع.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'تم إيقاف السماح للآخرين بنسخ ملصقات هذا المجتمع.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'تمت إعادة تسمية القناة إلى $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'تم مسح الموضوع.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'تم تحديث الموضوع إلى $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'تم تفعيل محتوى البالغين.';

  @override
  String get auditLogChangeDisabledMatureContent => 'تم تعطيل محتوى البالغين.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'تم تعيين اللقب إلى $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'تمت إزالة اللقب $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'تم كتم صوت العضو.';

  @override
  String get auditLogChangeUnmutedMember => 'تم إلغاء كتم صوت العضو.';

  @override
  String get auditLogChangeDeafenedMember => 'تم تعطيل سمع العضو.';

  @override
  String get auditLogChangeUndeafenedMember => 'تم إلغاء تعطيل سمع العضو.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'تمت إضافة $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'تمت إزالة $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'تم تعيين أيقونة الدور إلى $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'تم تغيير أيقونة الدور من $oldEmoji إلى $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'تمت إزالة أيقونة الدور';

  @override
  String get auditLogChangeRoleIconSet => 'تم تعيين أيقونة مخصصة للدور';

  @override
  String get auditLogChangeRoleIconChanged => 'تم تغيير أيقونة الدور المخصص';

  @override
  String get auditLogChangeRoleIconRemoved => 'تمت إزالة أيقونة الدور المخصصة';

  @override
  String auditLogOptionChannel(String value) {
    return 'القناة: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'الرسالة: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'بدعوة من $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count رسالة.',
      many: 'تم حذف $count رسالة.',
      few: 'تم حذف $count رسائل.',
      two: 'تم حذف رسالتين.',
      one: 'تم حذف رسالة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إزالة $count عضو.',
      many: 'تمت إزالة $count عضوًا.',
      few: 'تمت إزالة $count أعضاء.',
      two: 'تمت إزالة عضوين.',
      one: 'تمت إزالة عضو واحد.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'لا تنتهي صلاحية هذه الدعوة أبدًا.';

  @override
  String get auditLogOptionTemporaryMembership => 'تمنح عضوية مؤقتة.';

  @override
  String get auditLogOptionPermanentMembership => 'تمنح عضوية دائمة.';

  @override
  String get guildSettingsWebhooksDescription =>
      'عرض كل الويب هوك المُعدّة في مجتمعك وإدارتها.';

  @override
  String get guildSettingsWebhooksEmpty => 'لا يوجد أي ويب هوك';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'لا يحتوي هذا المجتمع على أي خطافات ويب حتى الآن. انتقل إلى $channelSettingsPath لإنشاء واحد.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'تحتاج إلى صلاحية \"$permission\" لعرض وتعديل خطافات الويب لهذا المجتمع.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'تعذّر تحميل الويب هوك';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'حدث خطأ أثناء تحميل الويب هوك. حاول مرة أخرى.';

  @override
  String get guildSettingsWebhooksUpdated => 'تم تحديث الويب هوك';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'تعذّر تحديث الويب هوك';

  @override
  String get guildSettingsUnknownChannel => 'قناة غير معروفة';

  @override
  String get guildSettingsCopiedUrl => 'تم نسخ الرابط إلى الحافظة';

  @override
  String get guildSettingsDiscoveryDescription =>
      'أدرج مجتمعك في «استكشاف» ليتمكن الآخرون من العثور عليه والانضمام إليه.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'عدد الأعضاء غير كافٍ';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوين',
      one: 'عضو واحد',
      zero: '$count عضو',
    );
    return 'يحتاج مجتمعك إلى $_temp0 على الأقل قبل أن يمكن إدراجه في «استكشاف».';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'الحالة:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'معلّق';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'تمت الموافقة';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'مرفوض';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'تمت الإزالة';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'مجتمعك مُدرج في «استكشاف». يمكنك تحديث تفاصيل الإدراج أدناه أو سحبه لإزالته.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'طلبك قيد المراجعة. لا يزال بإمكانك تحديث تفاصيل الإدراج أو سحب الطلب.';

  @override
  String get guildSettingsDiscoveryCategory => 'الفئة';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'اختر الفئة التي تصف مجتمعك بشكل أفضل. يمكنك تغيير هذا في أي وقت.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'اللغة الأساسية';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'اللغة التي يتحدثها معظم أفراد مجتمعك. تُستخدم لتصفية النتائج في «استكشاف».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'الوصف';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder => 'صف موضوع مجتمعك';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'الوصف مطلوب.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'يجب أن يكون الوصف بطول $minLength أحرف على الأقل.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'يجب ألا يتجاوز الوصف $maxLength حرفًا.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'وسوم مخصصة';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'تساعد الوسوم الناس في العثور على مجتمعك، ويمكنك إضافة ما يصل إلى $maxTags. تظهر الوسوم عندما يبحث الناس في «استكشاف».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'أضف وسمًا واضغط على Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'إضافة';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'إزالة الوسم $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'تعذر إضافة العلامة';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'يجب أن يتراوح طول الوسوم بين 2 و$maxLength من الأحرف، وأن تحتوي على حروف وأرقام فقط.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'يمكنك إضافة ما يصل إلى $maxTags علامة فقط.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'تطبيق';

  @override
  String get guildSettingsDiscoverySave => 'حفظ';

  @override
  String get guildSettingsDiscoveryWithdraw => 'سحب الطلب';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'تم إرسال طلب الإدراج في «استكشاف»';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'تم تحديث إدراجك في «استكشاف»';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'تم سحب طلب الإدراج في «استكشاف»';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => 'تعذر سحب الطلب';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'حاول مرة أخرى بعد قليل.';

  @override
  String get guildSettingsMembersSearchHint => 'البحث باسم المستخدم أو المعرف';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count عضوًا';
  }

  @override
  String get guildMembersRecentTitle => 'أحدث الأعضاء';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'عرض $displayedCount من إجمالي $totalCount عضو';
  }

  @override
  String get guildMembersSort => 'فرز';

  @override
  String get guildSettingsMembersSortNewest => 'الأحدث أولاً';

  @override
  String get guildMembersSortOldest => 'الأقدم أولاً';

  @override
  String get guildMembersColumnName => 'الاسم';

  @override
  String get guildMembersColumnMemberSince => 'عضو منذ';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'تاريخ الانضمام إلى $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'طريقة الانضمام';

  @override
  String get guildMembersColumnRoles => 'الأدوار';

  @override
  String get guildMembersFilterMemberSince => 'تصفية حسب تاريخ الانضمام';

  @override
  String get guildMembersFilterJoinedProduct => 'تصفية حسب تاريخ إنشاء الحساب';

  @override
  String get guildMembersFilterJoinMethod => 'تصفية حسب طريقة الانضمام';

  @override
  String get guildMembersFilterRoles => 'تصفية حسب الأدوار';

  @override
  String get guildMembersFilterAll => 'الكل';

  @override
  String get guildMembersFilterPast1Hour => 'آخر ساعة';

  @override
  String get guildMembersFilterPast24Hours => 'آخر 24 ساعة';

  @override
  String get guildMembersFilterPast7Days => 'آخر 7 أيام';

  @override
  String get guildMembersFilterPast2Weeks => 'آخر أسبوعين';

  @override
  String get guildMembersFilterPast3Weeks => 'آخر 3 أسابيع';

  @override
  String get guildMembersFilterPast4Weeks => 'آخر 4 أسابيع';

  @override
  String get guildMembersFilterPast3Months => 'آخر 3 أشهر';

  @override
  String get guildMembersFilterCustomRange => 'نطاق مخصص...';

  @override
  String get guildMembersDateRangeTitle => 'نطاق تاريخ مخصص';

  @override
  String get guildMembersDateAfter => 'بعد تاريخ';

  @override
  String get guildMembersDateBefore => 'قبل التاريخ';

  @override
  String get guildMembersClearAll => 'مسح الكل';

  @override
  String get guildMembersRowsPerPage => 'الصفوف لكل صفحة';

  @override
  String get guildMembersEmptySearch => 'لا يوجد أحد يطابق هذا البحث.';

  @override
  String get guildMembersLoadError =>
      'حدث خطأ أثناء تحميل الأعضاء. حاول مرة أخرى لاحقًا.';

  @override
  String get guildMembersIndexing => 'جارٍ فهرسة الأعضاء…';

  @override
  String get guildMembersJoinSourceCreator => 'منشئ المجتمع';

  @override
  String get guildMembersJoinSourceInvite => 'دعوة';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'دعوة ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'تمت الدعوة بواسطة $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'عنوان URL المخصص';

  @override
  String get guildMembersJoinSourceBotInvite => 'دعوة بوت';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'مسؤول المنصة';

  @override
  String get guildMembersJoinSourceDiscovery => 'استكشاف';

  @override
  String get guildMembersJoinMethodUnknown => 'غير معروف';

  @override
  String get guildMembersCommunityOwner => 'مالك المجتمع';

  @override
  String get guildMembersViewAllRoles => 'عرض كل الأدوار';

  @override
  String get guildMembersJoinedJustNow => 'الآن';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقائق',
      one: 'قبل دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعات',
      one: 'منذ ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'الأعضاء';

  @override
  String get guildSettingsInvitesTitle => 'الدعوات';

  @override
  String get guildSettingsInvitesDescription =>
      'عرض جميع دعوات هذا المجتمع. لإنشاء دعوة جديدة، انتقل إلى قناة واستخدم زر الدعوة.';

  @override
  String get guildSettingsInvitesEmpty => 'لا توجد روابط دعوة';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'لا يحتوي هذا المجتمع على أي روابط دعوة حتى الآن. انتقل إلى قناة وأنشئ دعوة لدعوة الأشخاص.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'تعذّر تحميل الدعوات';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'حدث خطأ أثناء تحميل الدعوات. حاول مرة أخرى.';

  @override
  String get guildSettingsInvitesTryAgain => 'حاول مرة أخرى';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'إظهار تاريخ الإنشاء بدلاً من تاريخ انتهاء الصلاحية';

  @override
  String get guildSettingsInvitesPauseInvites => 'إيقاف الدعوات مؤقتًا';

  @override
  String get guildSettingsInvitesEnableInvites => 'تفعيل الدعوات';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'إيقاف الدعوات مؤقتًا لهذا المجتمع';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'تفعيل الدعوات لهذا المجتمع';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'إيقاف الدعوات مؤقتًا؟ لن يتمكن المستخدمون الجدد من الانضمام عبر روابط الدعوة حتى تعيد تمكينها. لن يتأثر الأعضاء الحاليون.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'تفعيل الدعوات؟ سيتمكن المستخدمون من الانضمام إلى هذا المجتمع عبر روابط الدعوة مرة أخرى.';

  @override
  String get guildSettingsInvitesPause => 'إيقاف مؤقت';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'تم إيقاف الدعوات مؤقتًا لهذا المجتمع.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'تم إيقاف الدعوات مؤقتًا لأن $productName اكتشف هجومًا محتملاً. لا يمكن للمستخدمين الجدد الانضمام الآن.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'الداعي:';

  @override
  String get guildSettingsInvitesLabelChannel => 'القناة:';

  @override
  String get guildSettingsInvitesLabelCode => 'الرمز:';

  @override
  String get guildSettingsInvitesLabelUses => 'الاستخدامات:';

  @override
  String get guildSettingsInvitesLabelCreated => 'تم الإنشاء:';

  @override
  String get guildSettingsInvitesLabelExpires => 'تنتهي الصلاحية:';

  @override
  String get guildSettingsInvitesUnknown => 'غير معروف';

  @override
  String get guildSettingsInvitesNoCategory => 'بلا فئة';

  @override
  String get guildSettingsInvitesExpired => 'انتهت الصلاحية';

  @override
  String get guildSettingsInvitesNever => 'أبدًا';

  @override
  String get guildSettingsInvitesCopyLink => 'نسخ رابط الدعوة';

  @override
  String get guildSettingsInvitesRevoke => 'إلغاء الدعوة';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'تعذّر إلغاء الدعوة';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'قد يظل الرابط يعمل. حاول مرة أخرى بعد قليل.';

  @override
  String get guildSettingsBansDescription =>
      'عرض المستخدمين المحظورين وإدارتهم.';

  @override
  String get guildSettingsBansSearchHint => 'البحث في قائمة الحظر';

  @override
  String get guildSettingsBansEmpty => 'لا يوجد مستخدمون محظورون.';

  @override
  String get guildSettingsBanExpiresLabel => 'تاريخ الانتهاء';

  @override
  String get guildSettingsBansNoSearchResults =>
      'لم يتم العثور على عمليات حظر مطابقة لبحثك.';

  @override
  String get guildSettingsBanDetailsTitle => 'تفاصيل الحظر';

  @override
  String get guildSettingsBanViewDetails => 'عرض التفاصيل';

  @override
  String get guildSettingsBannedOn => 'تم الحظر في';

  @override
  String get guildSettingsBannedBy => 'تم الحظر بواسطة';

  @override
  String get guildSettingsRevokeBanTitle => 'إلغاء الحظر';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'هل أنت متأكد أنك تريد إلغاء حظر $displayName؟ سيتمكن من إعادة الانضمام إلى المجتمع.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'تم إلغاء حظر $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'إعدادات المجتمع';

  @override
  String get guildSettingsDeleteCommunity => 'حذف المجتمع';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'هل أنت متأكد أنك تريد حذف هذا المجتمع؟ لا يمكن التراجع عن هذا الإجراء. سيتم حذف جميع القنوات والرسائل والإعدادات نهائيًا.';

  @override
  String get guildSettingsCommunityDeleted => 'تم حذف المجتمع';

  @override
  String get guildSettingsDeleteCommunityFailed => 'تعذر حذف هذا المجتمع';

  @override
  String get guildSettingsCategoryExpressions => 'التعبيرات';

  @override
  String get guildSettingsCategoryCommunity => 'المجتمع';

  @override
  String get guildSettingsCategoryIntegrations => 'التكاملات';

  @override
  String get guildSettingsCategoryPeople => 'الأشخاص';

  @override
  String get guildSettingsOverviewBrandingTitle => 'العلامة التجارية';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'تحديث الأيقونة والاسم والشعار وخلفية الدعوة';

  @override
  String get guildSettingsOverviewBannerUpload => 'تحميل لافتة';

  @override
  String get guildSettingsOverviewIdleTitle => 'إعدادات الخمول';

  @override
  String get guildSettingsOverviewIdleDescription => 'تكوين قناة AFK والمهلة';

  @override
  String get guildSettingsOverviewSystemTitle => 'النظام والترحيب';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'اختيار وجهة رسائل النظام والترحيب';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'الإشعارات الافتراضية';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'يُفرض إعداد \"الإشارات فقط\" على المجتمعات التي يزيد عدد أعضائها على 250 شخصًا. نحتفظ بإعدادك الأصلي وسنعيده إذا انخفض عدد أعضاء المجتمع إلى أقل من 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'السماح بأسماء قنوات نصية مرنة';

  @override
  String get guildSettingsOverviewHideOwnerCrown => 'إخفاء تاج مالك المجتمع';

  @override
  String get guildSettingsOverviewDetachedBanner => 'لافتة منفصلة';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'يعرض اللافتة في قسم خاص بها أسفل رأس المجتمع.';

  @override
  String get guildSettingsOverviewUploadIcon => 'تحميل أيقونة';

  @override
  String get guildSettingsOverviewRemoveImage => 'إزالة';

  @override
  String get guildSettingsOverviewSplashTitle => 'خلفية الدعوة';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'خلفية التضمين في الدردشة';

  @override
  String get guildSettingsOverviewUploadBackground => 'تحميل الخلفية';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'لا توجد لافتة للمجتمع';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'لا توجد خلفية دعوة';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'معاينة';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'شاهد كيف تبدو دعوتك للزوار.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'أسماء القنوات النصية';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'تاج مالك المجتمع';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'تكوين ما إذا كان سيتم عرض أيقونة التاج بجوار مالك المجتمع';

  @override
  String get guildSettingsSplashCardAlignment => 'محاذاة البطاقة';

  @override
  String get guildSettingsSplashAlignmentCenter => 'توسيط';

  @override
  String get guildSettingsSplashAlignmentLeft => 'يسار';

  @override
  String get guildSettingsSplashAlignmentRight => 'يمين';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'ينطبق على الشاشات العريضة فقط.';

  @override
  String get permissionReadMessageHistory => 'قراءة سجل الرسائل';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'تغيير ما يمكن للمستخدمين الذين لا يملكون \"$permission\" رؤيته';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'استخدم نافذة منبثقة مخصصة لتعيين تاريخ حد لسجل الرسائل للأعضاء الذين لا يملكون إذن $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen => 'فتح حد سجل الرسائل';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'حد سجل الرسائل';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'تفعيل حد سجل الرسائل';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'تاريخ الحد';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'يمكن للأعضاء الذين لا يملكون إذن قراءة سجل الرسائل رؤية الرسائل المرسلة بعد هذا التاريخ.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'تم تحديث حد سجل الرسائل';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'السماح بالأحرف الكبيرة والمسافات في أسماء القنوات النصية. عند الإيقاف تقتصر الأسماء على الأحرف الصغيرة مع الواصلات والشرطات السفلية.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'يخفي أيقونة التاج بجوار مالك المجتمع عبر جميع الأسطح.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'الأيقونات المتحركة تتطلب ميزة المجتمع \"الأيقونة المتحركة\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'الشعارات المتحركة تتطلب ميزة المجتمع \"الشعار المتحرك\".';

  @override
  String get guildSettingsAfkChannel => 'قناة الخمول (AFK)';

  @override
  String get guildSettingsAfkChannelHint =>
      'انقل الأعضاء إلى هذه القناة عندما يكونون غير نشطين.';

  @override
  String get guildSettingsNoAfkChannel => 'لا توجد قناة خمول';

  @override
  String get guildSettingsAfkTimeout => 'مهلة الخمول';

  @override
  String get guildSettingsAfkTimeout1Min => 'دقيقة واحدة';

  @override
  String get guildSettingsAfkTimeout5Min => '5 دقائق';

  @override
  String get guildSettingsAfkTimeout15Min => '15 دقيقة';

  @override
  String get guildSettingsAfkTimeout30Min => '30 دقيقة';

  @override
  String get guildSettingsAfkTimeout1Hour => 'ساعة واحدة';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds ثانية';
  }

  @override
  String get guildSettingsSystemChannel => 'قناة الوجهة';

  @override
  String get guildSettingsSystemChannelHint =>
      'ستظهر رسائل الترحيب والنظام هنا.';

  @override
  String get guildSettingsNoSystemChannel => 'لا توجد قناة نظام';

  @override
  String get guildSettingsHideJoinMessages => 'إخفاء رسائل الانضمام';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'يمنع ظهور رسائل الانضمام في القناة الوجهة.';

  @override
  String get guildSettingsDefaultNotifications =>
      'إعدادات الإشعارات الافتراضية';

  @override
  String get guildSettingsNotificationsAll => 'كل الرسائل';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'الإشعار بجميع الرسائل';

  @override
  String get guildSettingsNotificationsMentions => 'الإشارات فقط';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'الإشعار بالإشارات فقط';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG، PNG، WebP، AVIF. بحد أقصى 10 ميجابايت. الحد الأدنى: 960×540 بكسل (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG، PNG، WebP، AVIF. بحد أقصى 10 ميجابايت. الحد الأدنى: 960×540 بكسل (16:9). تُعرض في تضمينات الدعوة في الدردشة.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'فلترة المحتوى';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'فحص الرسائل تلقائيًا بحثًا عن المحتوى الصريح في القنوات غير المصنفة للبالغين.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'يجب على المجتمعات المدرجة في «استكشاف» فحص رسائل جميع الأعضاء. لا يمكنك تغيير هذا الإعداد ما دام مجتمعك مُدرجًا في «استكشاف».';

  @override
  String get guildSettingsContentFilterOff => 'إيقاف';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'ترك الإشراف للمجتمع نفسه';

  @override
  String get guildSettingsContentFilterNoRole =>
      'تصفية رسائل الأعضاء بدون أدوار';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'مقترح لمعظم المجتمعات';

  @override
  String get guildSettingsContentFilterAll => 'تصفية رسائل الجميع';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'أقصى حماية للمساحات الملائمة للعائلة';

  @override
  String get guildSettingsContentWarningToggle => 'إظهار تحذير محتوى';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'تبديل موجه الموافقة قبل دخول أي قناة.';

  @override
  String get guildSettingsContentWarningText => 'نص تحذير مخصص';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'يحتوي هذا على محتوى حساس.';

  @override
  String get guildSettingsModeration2faTitle => 'اشتراط المصادقة الثنائية';

  @override
  String get guildSettingsModeration2faDescription =>
      'طلب المصادقة الثنائية للمشرفين قبل أن يتمكنوا من حظر أو طرد أو تقييد الوقت أو إزالة الرسائل.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'اشتراط المصادقة الثنائية لإجراءات الإشراف';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'فعّل المصادقة الثنائية (2FA) على حسابك لتغيير هذا الإعداد';

  @override
  String get guildSettingsEmojiSearchHint => 'البحث عن الرموز التعبيرية';

  @override
  String get guildSettingsEmojiUploadTitle => 'تحميل رمز تعبيري';

  @override
  String get guildSettingsEmojiSlotsTitle => 'خانات الرموز التعبيرية';

  @override
  String get guildSettingsEmojiDropZone =>
      'اسحب ملفات الرموز التعبيرية وأفلتها هنا';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'تعذّر تحميل الرموز التعبيرية. حاول مرة أخرى لاحقًا.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'لم يتم العثور على أي رموز تعبيرية مطابقة لبحثك.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'لقد وصلت إلى الحد الأقصى لعدد الرموز التعبيرية. احذف بعض الرموز التعبيرية الموجودة لإفساح المجال.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'يجب أن تتكون أسماء الرموز التعبيرية من حرفين على الأقل، ويمكن أن تحتوي على أحرف وأرقام وشرطات سفلية. يجب ألا يتجاوز حجم الرمز التعبيري $maxSize. يُغيَّر حجم الصور الثابتة إلى 128 × 128 بكسل وتُضغط تلقائيًا. يجب أن تكون الرموز التعبيرية المتحركة وملفات SVG ضمن الحد مسبقًا.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'تعذر إضافة بعض الرموز التعبيرية';

  @override
  String get guildSettingsEmojiRenameTitle => 'إعادة تسمية الرمز التعبيري';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 حرفًا أو رقمًا أو شرطة سفلية.';

  @override
  String get guildSettingsEmojiColumnName => 'الاسم';

  @override
  String get guildSettingsEmojiColumnUploader => 'تم التحميل بواسطة';

  @override
  String get guildSettingsEmojiDeleteTitle => 'حذف الرمز التعبيري';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'هل تريد حذف :$name:؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'حذف هذا الرمز التعبيري نهائيًا من التخزين وشبكة CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'يجب أن يتكون اسم الرمز التعبيري من حرفين على الأقل';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'يجب ألا يتجاوز اسم الرمز التعبيري 32 حرفًا';

  @override
  String get guildSettingsEmojiInvalidNameTitle =>
      'اسم الرمز التعبيري غير صالح';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'تعذّر تغيير اسم هذا الرمز التعبيري';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'تعذّر حذف هذا الرمز التعبيري';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'السماح للآخرين بنسخ رموزك التعبيرية';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'عند التمكين، يمكن لأعضاء المجتمعات الأخرى استخدام اختصار \"الاستنساخ\" بنقرة واحدة داخل التطبيق على الرموز التعبيرية المخصصة لديك. هذا لا يمنعهم من حفظ الصورة وتحميلها بأنفسهم.';

  @override
  String get guildSettingsCloneStickerTitle => 'السماح للآخرين بنسخ ملصقاتك';

  @override
  String get guildSettingsCloneStickerDescription =>
      'عند التفعيل، يمكن لأعضاء المجتمعات الأخرى استخدام اختصار \"الاستنساخ\" بنقرة واحدة داخل التطبيق على ملصقاتك المخصصة. هذا لا يمنعهم من حفظ الصورة ورفعها بأنفسهم.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'يمكن فقط للأعضاء الذين لديهم صلاحية \"$permission\" تغيير هذا.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'تعذر تحديث استنساخ الرموز التعبيرية';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'تعذر تحديث استنساخ الملصقات';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'رموز تعبيرية غير متحركة ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'رموز تعبيرية متحركة ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'البحث عن الملصقات';

  @override
  String get guildSettingsStickerSlotsTitle => 'خانات الملصقات';

  @override
  String get guildSettingsStickerUploadTitle => 'تحميل ملصق';

  @override
  String get guildSettingsStickerDropZone =>
      'اسحب ملف ملصق وأفلته هنا (واحد في كل مرة)';

  @override
  String get guildSettingsStickerDensity => 'كثافة الملصقات';

  @override
  String get guildSettingsStickerDensityCozy => 'مريح';

  @override
  String get guildSettingsStickerDensityCompact => 'مضغوط';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'تعذّر تحميل الملصقات';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'حدث خطأ أثناء تحميل الملصقات. حاول مرة أخرى.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'لم يتم العثور على ملصقات مطابقة لبحثك.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'لقد وصلت إلى الحد الأقصى لعدد الملصقات. احذف بعض الملصقات الموجودة لإفساح المجال.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'تُحفظ الملصقات بدقة 320×320 بكسل ويجب أن يكون حجمها أقل من $maxSize. يُغيَّر حجم الصور الثابتة وتُضغط تلقائيًا. أما الملصقات المتحركة وملفات SVG فيجب أن تكون ضمن الحد مسبقًا.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'إضافة ملصق';

  @override
  String get guildSettingsStickerEditTitle => 'تعديل الملصق';

  @override
  String get guildSettingsStickerNameLabel => 'الاسم';

  @override
  String get guildSettingsStickerNameHint => 'ملصقي الرائع';

  @override
  String get guildSettingsStickerDescriptionLabel => 'الوصف';

  @override
  String get guildSettingsStickerDescriptionHint => 'صف الملصق';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'العلامات ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'إضافة وسم';

  @override
  String get guildSettingsStickerTagAdd => 'إضافة';

  @override
  String get guildSettingsStickerNameRequired => 'الاسم مطلوب';

  @override
  String get guildSettingsStickerNameTooShort =>
      'يجب أن يتكون الاسم من حرفين على الأقل';

  @override
  String get guildSettingsStickerNameTooLong =>
      'يجب أن يكون الاسم 30 حرفًا أو أقل';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'يجب أن يكون الوصف 500 حرف أو أقل';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'تعذّر إنشاء هذا الملصق';

  @override
  String get guildSettingsStickerDeleteTitle => 'حذف الملصق';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'هل تريد حذف \"$name\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'حذف هذا الملصق نهائيًا من التخزين وشبكة CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle => 'تعذر حذف هذا الملصق';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'لإنشاء خطاف ويب، افتح $channelSettingsPath. لا يزال بإمكانك تعديل وتنظيم جميع خطافات الويب الموجودة هنا.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'المستخدمون المحظورون';

  @override
  String get guildSettingsInvitesTableInviter => 'الداعي';

  @override
  String get guildSettingsInvitesTableChannel => 'القناة';

  @override
  String get guildSettingsInvitesTableCode => 'الرمز';

  @override
  String get guildSettingsInvitesTableUses => 'الاستخدامات';

  @override
  String get guildSettingsInvitesTableCreated => 'تم الإنشاء';

  @override
  String get guildSettingsInvitesTableExpires => 'تاريخ الانتهاء';

  @override
  String get guildSettingsAuditLogFilterUser => 'تصفية حسب المستخدم';

  @override
  String get guildSettingsAuditLogFilterAction => 'تصفية حسب الإجراء';

  @override
  String get createDm => 'إنشاء رسالة مباشرة';

  @override
  String get createGroupDm => 'إنشاء محادثة جماعية';

  @override
  String get createDmNewMessage => 'رسالة جديدة';

  @override
  String get createDmSelectFriends => 'اختر الأصدقاء';

  @override
  String get createDmChooseFriendsSubtitle => 'اختر الأصدقاء للمراسلة.';

  @override
  String get createDmSearchFriends => 'البحث في الأصدقاء';

  @override
  String get createDmNoFriendsFound => 'لم يتم العثور على أصدقاء';

  @override
  String get createDmNoFriendsYet => 'ليس لديك أصدقاء بعد';

  @override
  String get createDmClaimToStartDms => 'طالب بحسابك لبدء رسائل مباشرة.';

  @override
  String get createDmVerifyToStartDms =>
      'تحقق من بريدك الإلكتروني لبدء الرسائل المباشرة.';

  @override
  String get createDmVerifyYourEmail => 'تحقق من بريدك الإلكتروني';

  @override
  String get createDmNewGroup => 'مجموعة جديدة';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'إنشاء مجموعة جديدة مع $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'تأكيد المحادثة الجماعية الجديدة';

  @override
  String get createDmCreateNewGroup => 'إنشاء مجموعة جديدة';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'إزالة $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'لديك بالفعل مجموعة مع هؤلاء المستخدمين. هل تريد إنشاء مجموعة جديدة حقًا؟ هذا جيد أيضًا!';

  @override
  String get createDmNoActivityYet => 'لا يوجد نشاط بعد';

  @override
  String get createDmSomeUsersCantBeAdded => 'لا يمكن إضافة بعض المستخدمين';

  @override
  String get createDmCreateWithoutThem => 'إنشاء بدونهم';

  @override
  String get createDmUnaddableIntro =>
      'لا يمكن إضافة الأشخاص التالين إلى هذه المحادثة الجماعية:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'إنشاء محادثة جماعية مع المستلمين المتبقين ($count) وتخطي الآخرين؟';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'لا يوجد مستلمون متبقون لإنشاء محادثة جماعية معهم.';

  @override
  String get createDmUnaddableUserNotFound => 'المستخدم غير موجود';

  @override
  String get createDmUnaddableBlocked => 'لا يمكنك مراسلة هذا المستخدم';

  @override
  String get createDmUnaddableNotFriends => 'ليس في قائمة أصدقائك';

  @override
  String get createDmUnaddableGroupDisabled =>
      'لا يسمح بإضافته إلى المحادثات الجماعية';

  @override
  String get dmListMessagesTitle => 'الرسائل';

  @override
  String get dmListDirectMessagesTitle => 'الرسائل المباشرة';

  @override
  String get dmListFriendsButton => 'الأصدقاء';

  @override
  String get keybindsSearchShortcuts => 'البحث عن الاختصارات';

  @override
  String get keybindSectionDefaults => 'الافتراضيات';

  @override
  String get keybindSectionMessages => 'الرسائل';

  @override
  String get keybindSectionNavigation => 'التنقل';

  @override
  String get keybindSectionDragAndDrop => 'السحب والإفلات';

  @override
  String get keybindSectionChat => 'الدردشة';

  @override
  String get keybindSectionVoiceAndVideo => 'الصوت والفيديو';

  @override
  String get keybindSectionMisc => 'متفرقات';

  @override
  String get keybindActionShowShortcutsList =>
      'عرض قائمة اختصارات لوحة المفاتيح';

  @override
  String get keybindActionCopyText => 'نسخ النص';

  @override
  String get keybindActionMarkUnread => 'وضع علامة كغير مقروءة';

  @override
  String get keybindActionFocusTextarea => 'التركيز على مربع النص';

  @override
  String get keybindActionSwitchCommunities => 'التبديل بين المجتمعات';

  @override
  String get keybindActionSwitchChannels => 'التبديل بين القنوات';

  @override
  String get keybindActionHistoryBack =>
      'الرجوع في سجل القنوات التي تمت مشاهدتها';

  @override
  String get keybindActionHistoryForward =>
      'التقدم في سجل القنوات التي تمت مشاهدتها';

  @override
  String get keybindActionJumpUnreadChannels =>
      'التنقل بين القنوات غير المقروءة';

  @override
  String get keybindActionJumpMentionChannels =>
      'التنقل بين القنوات غير المقروءة التي تحتوي على إشارات';

  @override
  String get keybindActionJumpCurrentCall => 'الانتقال إلى المكالمة الحالية';

  @override
  String get keybindActionToggleLastGuildDms =>
      'التبديل بين آخر مجتمع والرسائل المباشرة';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'التبديل إلى المجتمع السابق أو الرسائل المباشرة';

  @override
  String get keybindActionNextCommunityOrDms =>
      'التبديل إلى المجتمع التالي أو الرسائل المباشرة';

  @override
  String get keybindActionGoToDms => 'الانتقال إلى الرسائل المباشرة';

  @override
  String get keybindActionGoToFirstCommunity => 'الانتقال إلى المجتمع الأول';

  @override
  String get keybindActionGoToSecondCommunity => 'الانتقال إلى المجتمع الثاني';

  @override
  String get keybindActionGoToThirdCommunity => 'الانتقال إلى المجتمع الثالث';

  @override
  String get keybindActionGoToFourthCommunity => 'الانتقال إلى المجتمع الرابع';

  @override
  String get keybindActionGoToFifthCommunity => 'الانتقال إلى المجتمع الخامس';

  @override
  String get keybindActionGoToSixthCommunity => 'الانتقال إلى المجتمع السادس';

  @override
  String get keybindActionGoToSeventhCommunity => 'الانتقال إلى المجتمع السابع';

  @override
  String get keybindActionGoToEighthCommunity => 'الانتقال إلى المجتمع الثامن';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'إظهار التبديل السريع أو إخفاؤه';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'إنشاء مجتمع أو الانضمام إليه';

  @override
  String get keybindActionStartDragAndDrop => 'بدء السحب والإفلات';

  @override
  String get keybindActionMove => 'نقل';

  @override
  String get keybindActionDropItem => 'إفلات العنصر';

  @override
  String get keybindActionCancel => 'إلغاء';

  @override
  String get keybindActionMarkCommunityRead => 'وضع علامة على المجتمع كمقروء';

  @override
  String get keybindActionMarkChannelRead => 'وضع علامة على القناة كمقروءة';

  @override
  String get keybindActionStartGroupDm => 'بدء محادثة جماعية';

  @override
  String get keybindActionTogglePinnedMessages => 'تبديل الرسائل المثبتة';

  @override
  String get keybindActionToggleInbox => 'تبديل صندوق الوارد';

  @override
  String get keybindActionMarkTopInboxRead =>
      'وضع علامة على أعلى قناة في صندوق الوارد كمقروءة';

  @override
  String get keybindActionMarkAllInboxRead =>
      'وضع علامة على كل قنوات صندوق الوارد كمقروءة';

  @override
  String get keybindActionToggleMemberList =>
      'تبديل قائمة الأعضاء أو الدردشة الصوتية';

  @override
  String get keybindActionToggleEmojiPicker => 'تبديل منتقي الرموز التعبيرية';

  @override
  String get keybindActionToggleGifPicker => 'تبديل منتقي صور GIF';

  @override
  String get keybindActionToggleStickerPicker => 'تبديل منتقي الملصقات';

  @override
  String get keybindActionScrollChatUp => 'تمرير الدردشة للأعلى';

  @override
  String get keybindActionScrollChatDown => 'تمرير الدردشة للأسفل';

  @override
  String get keybindActionJumpOldestUnread =>
      'الانتقال إلى أقدم رسالة غير مقروءة';

  @override
  String get keybindActionFocusComposer => 'التركيز على مربع النص';

  @override
  String get keybindActionUploadFile => 'تحميل ملف';

  @override
  String get keybindActionCopyChannelLink => 'نسخ رابط القناة';

  @override
  String get keybindActionSendVoiceMessage => 'إرسال رسالة صوتية';

  @override
  String get keybindActionAnswerCall => 'الرد على المكالمة الواردة';

  @override
  String get keybindActionDeclineCall => 'رفض المكالمة الواردة';

  @override
  String get keybindActionStartDmCall =>
      'بدء مكالمة في رسالة مباشرة أو محادثة جماعية';

  @override
  String get keybindActionToggleSoundboard => 'تبديل لوحة الصوت';

  @override
  String get keybindActionToggleCompactCallView =>
      'توسيع أو طي عرض المكالمة المصغر';

  @override
  String get keybindActionPushToTalkPriority => 'اضغط للتحدث (أولوية)';

  @override
  String get keybindActionVoiceActivityPriority => 'أولوية النشاط الصوتي';

  @override
  String get keybindActionOpenHelp => 'فتح المساعدة';

  @override
  String get keybindActionSearchMessages => 'البحث في الرسائل';

  @override
  String get keybindActionOpenContextMenu => 'فتح قائمة السياق';

  @override
  String get keybindActionOpenSettings => 'فتح إعداداتك';

  @override
  String get keybindActionOpenThemeStudio =>
      'فتح نافذة استوديو السمات المنبثقة';

  @override
  String get keybindActionZoomIn => 'تكبير';

  @override
  String get keybindActionZoomOut => 'تصغير';

  @override
  String get keybindActionZoomReset => 'إعادة ضبط التكبير';

  @override
  String get clipboardPasteFailed =>
      'تعذر اللصق. الحافظة فارغة أو محظورة لهذا التطبيق.';

  @override
  String get homeQuickActionDms => 'الرسائل المباشرة';

  @override
  String get assistantNeedsLogin => 'افتح Fluxer وسجّل الدخول أولاً.';

  @override
  String get assistantNotInVoice => 'أنت لست في مكالمة.';

  @override
  String get assistantNotFound => 'لم يتمكن Fluxer من العثور على ذلك.';

  @override
  String get assistantDmsDisabled => 'الرسائل المباشرة معطلة في هذا المثيل.';

  @override
  String get assistantFailed => 'تعذر على Fluxer إكمال ذلك.';

  @override
  String get assistantOkMuted => 'تم كتم الميكروفون.';

  @override
  String get assistantOkUnmuted => 'تم إلغاء كتم الميكروفون.';

  @override
  String get assistantOkLeftVoice => 'غادرت القناة الصوتية.';

  @override
  String get assistantOkJoinedVoice => 'جارٍ الانضمام إلى القناة الصوتية.';

  @override
  String get assistantOkStartedCall => 'جارٍ بدء المكالمة.';

  @override
  String assistantOkStatusSet(String status) {
    return 'تم تعيين الحالة إلى $status.';
  }

  @override
  String get assistantOkOpened => 'جارٍ فتح Fluxer.';

  @override
  String get assistantOkMessageSent => 'تم إرسال الرسالة.';

  @override
  String get assistantOkCustomStatusSet => 'تم تحديث الحالة المخصصة.';

  @override
  String get assistantOkCustomStatusCleared => 'تم مسح الحالة المخصصة.';

  @override
  String get guildNavbarAnnouncementChannel => 'قناة إعلانات';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'انشر التحديثات التي يمكن للمجتمعات الأخرى متابعتها في قنواتها الخاصة';

  @override
  String get channelDetailsAnnouncementChannel => 'قناة إعلانات';

  @override
  String get channelSettingsAnnouncementChannel => 'قناة إعلانات';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'يتيح لمجتمعات أخرى متابعة هذه القناة والحصول على نسخ مما تنشره.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'هل تريد إيقاف كونها قناة إعلانات؟';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count قناة تتابع هذه القناة. تحويلها إلى قناة نصية يزيل هذه المتابعات.',
      many:
          '$count قناة تتابع هذه القناة. تحويلها إلى قناة نصية يزيل هذه المتابعات.',
      few:
          '$count قنوات تتابع هذه القناة. تحويلها إلى قناة نصية يزيل هذه المتابعات.',
      two:
          'قناتان تتابعان هذه القناة. تحويلها إلى قناة نصية يزيل هاتين المتابعتين.',
      one:
          'قناة واحدة تتابع هذه القناة. تحويلها إلى قناة نصية يزيل هذه المتابعة.',
      zero: 'لا توجد قنوات تتابع هذه القناة.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'سيؤدي تحويل هذه القناة إلى قناة نصية إلى إلغاء متابعة كل القنوات التي تتابعها.';

  @override
  String get channelSettingsConvertChannel => 'تحويل';

  @override
  String get channelSettingsConvertFailed => 'تعذر تحويل هذه القناة';

  @override
  String get channelSettingsChannelHasFollowers =>
      'لا تزال قنوات أخرى تتابع هذه القناة. أزل هذه المتابعات قبل تحويلها.';

  @override
  String get channelMenuFollow => 'متابعة القناة';

  @override
  String get channelFollowTitle => 'متابعة هذه القناة';

  @override
  String get channelFollowBody =>
      'اختر أين تذهب رسائلها المنشورة. يمكنك إلغاء المتابعة في أي وقت من إعدادات المجتمع ← الويب هوك.';

  @override
  String get channelFollowCommunity => 'المجتمع';

  @override
  String get channelFollowChannel => 'القناة';

  @override
  String get channelFollowAgeWarning =>
      'هذه قناة مقيدة بالعمر. لا يمكن إرسال التحديثات إلا إلى القنوات المقيدة بالعمر.';

  @override
  String get channelFollowContentWarning =>
      'هذه القناة لديها تحذير محتوى. يمكن إرسال التحديثات فقط إلى القنوات التي لديها تحذير محتوى أو تقييد عمري.';

  @override
  String get channelFollowHiddenHint =>
      'تم إخفاء المجتمعات والقنوات التي لا يمكنك إدارة الويب هوك فيها.';

  @override
  String get channelFollowEmpty =>
      'لا يمكنك إدارة الويب هوك في أي مجتمع. اطلب من المسؤول متابعة هذه القناة.';

  @override
  String get channelFollowSubmit => 'متابعة';

  @override
  String get channelFollowFailed => 'تعذر متابعة هذه القناة.';

  @override
  String get channelFollowSuccessTitle => 'التحديثات في طريقها!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'ستظهر الرسائل المنشورة في $sourceName في #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'تمام!';

  @override
  String get channelFollowBarrier =>
      'تابع هذه القناة لتلقي هذه الإعلانات في قناة من اختيارك.';

  @override
  String get channelHeaderFollow => 'متابعة القناة';

  @override
  String get chatMessagePublish => 'نشر';

  @override
  String get chatMessagePublished => 'تم النشر';

  @override
  String get chatMessagePublishConfirmTitle => 'نشر الرسالة؟';

  @override
  String get chatMessagePublishConfirmBody =>
      'سيؤدي هذا إلى إرسال نسخة إلى كل قناة تتابع هذه القناة.';

  @override
  String get chatMessagePublishedToast => 'تم نشر الرسالة';

  @override
  String get chatMessageAlreadyPublished => 'هذه الرسالة منشورة بالفعل.';

  @override
  String get chatMessagePublishFailedTitle => 'تعذر نشر هذه الرسالة';

  @override
  String get chatMessagePublishFailedBody =>
      'حدث خطأ ما. حاول مرة أخرى بعد قليل.';

  @override
  String get chatMessagePublishLimitTitle => 'تمهل';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'يمكنك النشر مرة أخرى خلال $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'أنت تنشر بسرعة كبيرة. حاول مرة أخرى بعد قليل.';

  @override
  String get chatMessageDeletePublished =>
      'سيؤدي هذا أيضًا إلى إزالة النسخ التي تم إرسالها إلى القنوات التي تتابع هذه القناة.';

  @override
  String get chatMessageEditPublishedTitle => 'تعديل الرسالة المنشورة؟';

  @override
  String get chatMessageEditPublishedBody =>
      'سيؤدي هذا إلى تحديث النسخ التي تم إرسالها إلى القنوات التي تتابع هذه القناة.';

  @override
  String get chatMessageEditPublishedSave => 'حفظ';

  @override
  String get chatMessageEditLimitTitle => 'تمهل';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'يمكنك تعديل هذه الرسالة المنشورة مرة أخرى في $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'أنت تعدّل هذه الرسالة المنشورة بسرعة كبيرة. حاول مرة أخرى بعد قليل.';

  @override
  String get chatMessageOriginalDeleted => '[تم حذف الرسالة الأصلية]';

  @override
  String get userTagCommunity => 'المجتمع';

  @override
  String systemFollowAdd(String username, String source) {
    return 'جعل $username هذه القناة تتابع $source. ستظهر هنا الرسائل المنشورة هناك.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return 'جعل $username هذه القناة تتابع $source.';
  }

  @override
  String get publishNudgeNotSent => 'لم يتم الإرسال إلى المتابعين بعد.';

  @override
  String get publishNudgeHideForever => 'عدم الإظهار مرة أخرى';

  @override
  String get publishNudgeDismiss => 'تجاهل';

  @override
  String get channelSettingsFollowedChannels => 'القنوات المتابَعة';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'قنوات الإعلانات التي تتابعها هذه القناة. ألغِ المتابعة لإيقاف تلقي النسخ.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'قنوات الإعلانات التي تتابعها القنوات في هذا المجتمع.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'من $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'تم إيقاف التحديثات مؤقتًا لأن القناة المصدر لم تعد متاحة.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'هل ترغب في إلغاء متابعة $name؟';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'ستتوقف هذه القناة عن تلقي نسخ من قناة الإعلانات تلك.';

  @override
  String get channelSettingsUnfollow => 'إلغاء المتابعة';

  @override
  String get crosspostCommunityTitle => 'المجتمع';

  @override
  String get crosspostGoToCommunity => 'الانتقال إلى المجتمع';

  @override
  String get crosspostJoinCommunity => 'انضم إلى المجتمع';

  @override
  String get crosspostSourceFailed =>
      'تعذر تحميل هذا المجتمع. حاول مرة أخرى بعد لحظة.';

  @override
  String crosspostMembers(int count) {
    return 'عدد الأعضاء: $count';
  }

  @override
  String crosspostOnline(int count) {
    return 'المتصلون: $count';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '$count دقيقة',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: '$count ثانية',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'نوع قناة غير مدعوم';

  @override
  String get channelUnsupportedBody =>
      'هذا الإصدار من التطبيق لا يدعم نوع القناة هذا.';

  @override
  String get channelDetailsUnsupportedChannel => 'قناة غير مدعومة';

  @override
  String get forumChannelTypeForum => 'منتدى';

  @override
  String get forumChannelTypeForumDescription =>
      'منشورات منظمة حسب الموضوع والوسوم';

  @override
  String get forumChannelTypeMedia => 'الوسائط';

  @override
  String get forumChannelTypeMediaDescription =>
      'منشورات مبنية حول الصور ومقاطع الفيديو';

  @override
  String get forumNewPost => 'منشور جديد';

  @override
  String get forumNewMediaPost => 'منشور وسائط جديد';

  @override
  String get forumSearchPosts => 'البحث في المنشورات';

  @override
  String get forumViewOptions => 'الترتيب والعرض';

  @override
  String get forumSearchIndexing =>
      'لا يزال البحث قيد التجهيز لهذا المجتمع. ستظهر المنشورات هنا بمجرد أن يصبح جاهزًا.';

  @override
  String get forumNoPosts => 'لا توجد منشورات بعد';

  @override
  String get forumNoPostsHint => 'كن أول من يبدأ محادثة هنا.';

  @override
  String get forumNoSearchResults => 'لا توجد منشورات تطابق بحثك';

  @override
  String get forumNoSearchResultsHint =>
      'جرّب كلمات مختلفة أو امسح عامل تصفية الوسوم.';

  @override
  String get forumCreateFirstPost => 'أنشئ أول منشور';

  @override
  String get forumOlderPosts => 'المنشورات الأقدم';

  @override
  String get forumPostsLoadFailed => 'تعذّر تحميل المنشورات.';

  @override
  String get forumRetry => 'حاول مرة أخرى';

  @override
  String get forumPostPinned => 'مثبت';

  @override
  String get forumPostLocked => 'مقفل';

  @override
  String get forumPostArchived => 'مؤرشف';

  @override
  String get forumPostNewBadge => 'جديد';

  @override
  String get forumPostStarterDeleted => 'تم حذف الرسالة الأصلية.';

  @override
  String get forumPostBlockedAuthor => 'منشور من شخص حظرته';

  @override
  String get threadBlockedAuthor => 'سلسلة من شخص حظرته';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسائل جديدة',
      one: '$count رسالة جديدة',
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
  String get forumPostReact => 'إضافة رد الفعل الافتراضي';

  @override
  String get forumOpenPost => 'فتح المنشور';

  @override
  String get forumEditTags => 'تعديل الوسوم';

  @override
  String get forumSaveTags => 'حفظ الوسوم';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اختر $count وسم كحد أقصى.',
      many: 'اختر $count وسمًا كحد أقصى.',
      few: 'اختر $count وسوم كحد أقصى.',
      two: 'اختر وسمين كحد أقصى.',
      one: 'اختر وسمًا واحدًا كحد أقصى.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'تثبيت المنشور';

  @override
  String get forumUnpinPost => 'إلغاء تثبيت المنشور';

  @override
  String get forumMarkPostRead => 'وضع علامة كمقروءة';

  @override
  String get forumReportPost => 'الإبلاغ عن المنشور';

  @override
  String get forumCopyPostLink => 'نسخ الرابط';

  @override
  String get forumPostGuidelines => 'إرشادات النشر';

  @override
  String get forumGuidelinesPlaceholder =>
      'أخبر الأشخاص بما ينشرونه هنا وكيف ينشرونه.';

  @override
  String get forumPostTitle => 'العنوان';

  @override
  String get forumPostMessage => 'الرسالة';

  @override
  String get forumPostMessagePlaceholder => 'اكتب الرسالة الأولى في منشورك';

  @override
  String get forumPostMediaPlaceholder => 'أضف تعليقًا توضيحيًا';

  @override
  String get forumPostTags => 'الوسوم';

  @override
  String get forumPostTagsRequired => 'الوسوم (مطلوبة)';

  @override
  String get forumPostAddMedia => 'إضافة وسائط';

  @override
  String get forumPostAddFile => 'إضافة ملف';

  @override
  String get forumPostRemoveAttachment => 'إزالة المرفق';

  @override
  String get forumPostSubmit => 'نشر';

  @override
  String get forumPostTitleRequired => 'أضف عنوانًا لمنشورك.';

  @override
  String get forumPostMediaRequired =>
      'أضف صورة أو فيديو واحدًا على الأقل للنشر هنا.';

  @override
  String get forumPostContentRequired => 'اكتب رسالة أو أضف ملفًا.';

  @override
  String get forumSortLatestActivity => 'آخر نشاط';

  @override
  String get forumSortCreationTime => 'تاريخ النشر';

  @override
  String get forumLayoutList => 'عرض القائمة';

  @override
  String get forumLayoutGallery => 'عرض المعرض';

  @override
  String get forumNewPostsUnread => 'إظهار المنشورات الجديدة كغير مقروءة';

  @override
  String get forumNewPostsUnreadDescription =>
      'تمييز هذه القناة كغير مقروءة عندما ينشئ أحدهم منشورًا.';

  @override
  String get forumPostSlowmode => 'الوضع البطيء للمنشورات';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'الانتظار بين إنشاء المنشورات. يمكن لمن لديهم \"$bypassSlowmodePermissionLabel\" تجاوزه.';
  }

  @override
  String get forumMessageSlowmode => 'الوضع البطيء للرسائل في المنشورات';

  @override
  String get forumMessageSlowmodeDescription =>
      'الوضع البطيء المطبّق على الرسائل في المنشورات الجديدة.';

  @override
  String get forumDefaultAutoArchive => 'إخفاء بعد عدم النشاط';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'تُؤرشف المنشورات الجديدة بعد مرور هذه المدة دون نشاط.';

  @override
  String get forumDefaultReaction => 'رد الفعل الافتراضي';

  @override
  String get forumSetDefaultReaction => 'اختر رمزًا تعبيريًا';

  @override
  String get forumChangeDefaultReaction => 'تغيير';

  @override
  String get forumRemoveDefaultReaction => 'إزالة';

  @override
  String get forumDefaultSortOrder => 'ترتيب الفرز الافتراضي';

  @override
  String get forumDefaultLayout => 'التخطيط الافتراضي';

  @override
  String get forumTagMatchSetting => 'تصفية الوسوم';

  @override
  String get forumTagMatchSome => 'مطابقة أي وسم محدد';

  @override
  String get forumTagMatchAll => 'مطابقة جميع الوسوم المحددة';

  @override
  String get forumRequireTag => 'اشتراط الوسوم';

  @override
  String get forumRequireTagDescription =>
      'يجب على الأشخاص اختيار وسم واحد على الأقل عند إنشاء منشور.';

  @override
  String get forumHideMediaDownloads => 'إخفاء خيارات تنزيل الوسائط';

  @override
  String get forumHideMediaDownloadsDescription =>
      'إخفاء خيارات التنزيل والفتح في المتصفح ونسخ الرابط للصور ومقاطع الفيديو في المنشورات.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'الوسوم ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'تساعد الوسوم الأشخاص على العثور على المنشورات وتصفيتها. يمكن للمشرفين فقط تطبيق الوسوم الخاضعة للإشراف.';

  @override
  String get forumCreateTag => 'إنشاء وسم';

  @override
  String get forumEditTag => 'تعديل الوسم';

  @override
  String get forumSaveTag => 'حفظ الوسم';

  @override
  String get forumDeleteTag => 'حذف الوسم';

  @override
  String get forumTagName => 'اسم الوسم';

  @override
  String get forumTagEmoji => 'رمز تعبيري';

  @override
  String get forumTagRemoveEmoji => 'إزالة الرمز التعبيري';

  @override
  String get forumTagModerated => 'يمكن للمشرفين فقط تطبيقه';

  @override
  String get forumTagModeratedDescription =>
      'يمكن فقط للأعضاء الذين يستطيعون إدارة السلاسل تطبيق هذا الوسم أو إزالته.';

  @override
  String get forumTagModeratedBadge => 'خاضع للإشراف';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'يمكنك النشر مرة أخرى بعد $seconds ثانية.',
      many: 'يمكنك النشر مرة أخرى بعد $seconds ثانية.',
      few: 'يمكنك النشر مرة أخرى بعد $seconds ثوانٍ.',
      two: 'يمكنك النشر مرة أخرى بعد ثانيتين.',
      one: 'يمكنك النشر مرة أخرى بعد ثانية واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'هل تريد البدء في وضع P2P؟';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'ينتقل الصوت والفيديو مباشرة بين المشاركين، مع زمن انتقال أقل. يمكن للمشاركين الآخرين رؤية عنوان IP الخاص بك. الحد الأقصى لعدد المشاركين هو $maxParticipants. لا يمكن لمن يتعذر عليه الاتصال المباشر المشاركة حتى يحوّل أحدهم المكالمة إلى مكالمة عادية.';
  }

  @override
  String get voiceP2pStartConfirm => 'البدء في وضع P2P';

  @override
  String get voiceP2pStartStandard => 'بدء مكالمة عادية';

  @override
  String get voiceP2pJoinTitle => 'هل تريد الانضمام إلى مكالمة P2P؟';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'تربط هذه المكالمة المشاركين مباشرة. يمكن للمشاركين الآخرين رؤية عنوان IP الخاص بك. الحد الأقصى لعدد المشاركين هو $maxParticipants. إذا تعذّر عليك الاتصال المباشر، فلن تتمكن من المشاركة حتى يحوّل أحدهم المكالمة إلى مكالمة عادية.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'تسمح هذه القناة بمكالمات P2P فقط. يتصل المشاركون مباشرة ويمكنهم رؤية عنوان IP الخاص بك. الحد الأقصى لعدد المشاركين هو $maxParticipants. إذا تعذّر عليك الاتصال المباشر، فلن تتمكن من المشاركة.';
  }

  @override
  String get voiceP2pJoinConfirm => 'انضمام';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'لا تسأل مرة أخرى، وافق دائمًا';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'الموافقة دائمًا على الانضمام إلى مكالمات P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'الانضمام إلى مكالمات P2P دون سؤال. يمكن للمشاركين الآخرين رؤية عنوان IP الخاص بك.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'اتصال مباشر. الوسائط مشفرة بين المشاركين.';

  @override
  String get voiceP2pSwitchToStandard => 'التبديل إلى مكالمة عادية';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'ينتقل جميع من في المكالمة إلى مكالمة عادية عبر الخادم.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'تعذّر إنشاء اتصال مباشر. غادر المكالمة أو حوّل الجميع إلى مكالمة عادية.';

  @override
  String get voiceP2pUnavailableError => 'مكالمات P2P غير متاحة حاليًا.';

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
      'هذه المكالمة من نوع P2P وتتطلب موافقتك للانضمام.';

  @override
  String get voiceChannelFullError => 'هذه المكالمة ممتلئة.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'مشاركة الشاشة من هذا الجهاز غير متاحة في مكالمات P2P.';

  @override
  String get channelMenuJoinP2p => 'بدء مكالمة P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'مكالمات P2P فقط';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'يتصل المشاركون مباشرة ويمكنهم رؤية عناوين IP الخاصة ببعضهم. يجب على الجميع الموافقة قبل الانضمام. الحد الأقصى لعدد المشاركين هو $maxParticipants.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'يتعذّر الاتصال مباشرة بـ $name';
  }

  @override
  String get favoritesRenameCategory => 'إعادة تسمية الفئة';

  @override
  String get friendAcceptFailedTitle => 'تعذّر قبول طلب الصداقة';

  @override
  String get friendAcceptUnavailable =>
      'طلب الصداقة هذا لم يعد متاحًا. حدّث الصفحة وحاول مرة أخرى.';

  @override
  String get friendAcceptClaimToAccept => 'أكمل التسجيل لقبول طلبات الصداقة.';

  @override
  String get friendAcceptFailedMessage =>
      'تعذّر قبول طلب الصداقة. حاول مرة أخرى.';

  @override
  String get friendCancelFailedTitle => 'تعذّر إلغاء طلب الصداقة';

  @override
  String get friendIgnoreFailedTitle => 'تعذر تجاهل طلب الصداقة';

  @override
  String get friendIgnoreFailedMessage =>
      'تعذّر تجاهل طلب الصداقة. يُرجى المحاولة مرة أخرى.';

  @override
  String get friendRemoveFailedTitle => 'تعذّرت إزالة الصديق';

  @override
  String get friendRemoveFailedMessage =>
      'تعذرت إزالة هذا الصديق. حاول مرة أخرى.';

  @override
  String get userBlockFailedTitle => 'تعذّر حظر المستخدم';

  @override
  String get userBlockSystemAccount => 'لا يمكن حظر هذا الحساب.';

  @override
  String get userBlockFailedMessage => 'تعذّر حظر هذا المستخدم. حاول مرة أخرى.';

  @override
  String get userUnblockFailedTitle => 'تعذّر إلغاء حظر المستخدم';

  @override
  String get userUnblockFailedMessage =>
      'تعذّر إلغاء حظر هذا المستخدم. يُرجى المحاولة مرة أخرى.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'هل تريد إلغاء طلب الصداقة المرسل إلى $userName؟';
  }

  @override
  String get errorSomethingWentWrongTitle => 'حدث خطأ ما';

  @override
  String get errorUnexpectedTryAgain =>
      'حدث خطأ غير متوقع. يُرجى المحاولة مرة أخرى.';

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
  String get errorMessagingPausedTitle => 'إرسال الرسائل متوقف مؤقتًا';

  @override
  String get errorMessagingPausedMessage =>
      'إرسال الرسائل متوقف مؤقتًا في حسابك. ستجد في بريدك الإلكتروني خطوة سريعة واحدة للمتابعة.';

  @override
  String get errorFeatureDisabledTitle => 'الميزة معطلة مؤقتًا';

  @override
  String get errorFeatureDisabledMessage =>
      'هذه الميزة متوقفة مؤقتًا. حاول مرة أخرى لاحقًا.';

  @override
  String get dmErrorStartConversationTitle => 'تعذر بدء هذه المحادثة';

  @override
  String get dmErrorCannotMessageMessage =>
      'قد لا يقبل هذا المستخدم رسائل منك، أو لم يعد بينكما مجتمع مشترك.';

  @override
  String get dmErrorUnknownUserMessage =>
      'لم يعد هذا المستخدم موجودًا. يُرجى التحديث والمحاولة مرة أخرى.';

  @override
  String get dmErrorClaimMessage =>
      'يجب المطالبة بحسابك قبل أن تتمكن من بدء رسالة مباشرة.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'يجب عليك التحقق من عنوان بريدك الإلكتروني قبل أن تتمكن من بدء رسالة مباشرة.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'عدد الأشخاص في هذه المجموعة كبير جدًا';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'لقد أضفت أشخاصًا أكثر مما تسمح به المحادثة الجماعية. أزل بعضهم وحاول مرة أخرى.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'لقد وصلت إلى الحد الأقصى للمحادثات الجماعية';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'لقد وصلت أنت أو أحد الأشخاص الذين تضيفهم إلى الحد الأقصى لعدد المحادثات الجماعية المفتوحة. غادر إحداها وحاول مرة أخرى.';

  @override
  String get groupDmAddFailedTitle => 'تعذّر الإضافة إلى المجموعة';

  @override
  String get groupDmInviteFailedTitle => 'تعذّر إنشاء رابط الدعوة';

  @override
  String get dmCloseFailedTitle => 'تعذّر إغلاق الرسالة المباشرة';

  @override
  String get groupDmLeaveFailedTitle => 'تعذّر مغادرة المجموعة';

  @override
  String get inviteJoinFailedTitle => 'تعذّر الانضمام إلى المجتمع';

  @override
  String get inviteErrorPausedMessage =>
      'أوقف المسؤولون الدعوات مؤقتًا، لذا لا يمكنك الانضمام الآن.';

  @override
  String get inviteErrorAtCapacityTitle => 'المجتمع ممتلئ';

  @override
  String get inviteErrorAtCapacityMessage =>
      'لقد وصل هذا المجتمع إلى الحد الأقصى لعدد الأعضاء ولا يقبل أعضاء جددًا في الوقت الحالي.';

  @override
  String get inviteErrorPresenceTitle => 'يلزم الاتصال بالبوابة';

  @override
  String get inviteErrorPresenceMessage =>
      'تتطلب الدعوات المؤقتة اتصالًا نشطًا. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get inviteErrorBannedTitle => 'لقد تم حظرك';

  @override
  String get inviteErrorBannedMessage =>
      'لقد تم حظرك من هذا المجتمع ولا يمكنك الانضمام إليه.';

  @override
  String get inviteErrorIpBannedTitle => 'تم حظر عنوان IP الخاص بك';

  @override
  String get inviteErrorIpBannedMessage =>
      'تم حظر عنوان IP الخاص بك من هذا المجتمع ولا يمكنك الانضمام.';

  @override
  String get inviteErrorClaimTitle => 'يلزم التحقق من الحساب';

  @override
  String get inviteErrorClaimMessage =>
      'أضف بريدًا إلكترونيًا وكلمة مرور إلى حسابك أولًا.';

  @override
  String get leaveCommunityFailedTitle => 'تعذّر مغادرة المجتمع';

  @override
  String get leaveCommunityFailedMessage =>
      'تعذّر المغادرة الآن. يُرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get chatSendFailedTitle => 'تعذّر إرسال رسالتك';

  @override
  String get chatSendFailedMessage => 'حاول إرسال رسالتك مرة أخرى.';

  @override
  String get chatSendTooQuickTitle => 'أنت ترسل الرسائل بسرعة كبيرة';

  @override
  String get chatRateLimitedMessage =>
      'تمهّل، وانتظر لحظة قبل المحاولة مرة أخرى.';

  @override
  String get chatMatureContentTitle => 'المحتوى للبالغين غير مسموح به';

  @override
  String get chatMatureContentGuildMessage =>
      'هذه القناة غير مصنفة للمحتوى للبالغين. لا يمكن إرسال المحتوى للبالغين إلا في القنوات المصنفة لذلك. اطلب من أحد المشرفين تحديث هذه القناة إذا كان ذلك مناسبًا.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'لقد اخترت أنت أو الشخص الذي تراسله حظر الوسائط الحساسة في الرسائل المباشرة. يمكن لكل منكما تغيير هذا في $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'هذه المجموعة غير مصنّفة للمحتوى للبالغين. يمكن لمالك المجموعة تفعيل «محتوى للبالغين» في إعدادات المجموعة إذا كان جميع أعضائها في سن 18 عامًا أو أكبر.';

  @override
  String get chatFileTooLargeTitle => 'حجم الملف كبير جدًا';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'يتجاوز ملف واحد أو أكثر تحاول تحميله الحد الأقصى للحجم وهو $maxSize لكل ملف.';
  }

  @override
  String get chatHeavyTitle => 'يا للهول، هذا كثير جدًا';

  @override
  String get chatReactionsHeavyMessage =>
      'هذه رسالة ثقيلة جدًا. يجب إزالة بعض التفاعلات قبل أن تتمكن من إضافة المزيد.';

  @override
  String get chatReactionTimedOut =>
      'لا يمكنك إضافة ردود فعل جديدة أثناء المهلة.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
    );
    return 'يمكنك رفع $_temp0 فقط في كل مرة. حاول مرة أخرى بعدد أقل من الملفات.';
  }

  @override
  String get chatEditTooQuickTitle => 'أنت تعدّل الرسائل بسرعة كبيرة';

  @override
  String get chatEditFailedMessage => 'حاول تعديل رسالتك مرة أخرى.';

  @override
  String get chatDeleteTooQuickTitle => 'أنت تحذف الرسائل بسرعة كبيرة';

  @override
  String get chatDeleteTooQuickMessage =>
      'انتظر لحظة قبل حذف المزيد من الرسائل.';

  @override
  String get chatDeleteFailedTitle => 'تعذّر حذف هذه الرسالة';

  @override
  String get chatDeleteFailedMessage => 'حاول حذف هذه الرسالة مرة أخرى.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'تعذّر حذف المرفق';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'حاول حذف ذلك المرفق مرة أخرى.';

  @override
  String get chatAltTextFailedTitle => 'تعذر تحديث النص البديل';

  @override
  String get chatAltTextUnknownMessage => 'لم تعد هذه الرسالة موجودة.';

  @override
  String get chatAltTextNoPermission => 'لا يمكنك تعديل هذه الرسالة.';

  @override
  String get chatAltTextUnavailable =>
      'التعديل غير متاح مؤقتًا. يُرجى المحاولة مرة أخرى لاحقًا.';

  @override
  String get chatAltTextFailedMessage =>
      'تعذر تحديث النص البديل. الرجاء المحاولة مرة أخرى.';

  @override
  String get chatPinFailedTitle => 'تعذّر تثبيت الرسالة';

  @override
  String get chatUnpinFailedTitle => 'تعذّر إلغاء تثبيت الرسالة';

  @override
  String get chatPinFailedMessage =>
      'حدث خطأ ما. يُرجى المحاولة مرة أخرى لاحقًا.';

  @override
  String get chatPinBlockedMessage => 'لا يمكنك التفاعل مع هذا المستخدم الآن.';

  @override
  String get bookmarkLimitTitle => 'تم بلوغ الحد الأقصى من الإشارات المرجعية';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشارة مرجعية',
      many: '$count إشارة مرجعية',
      few: '$count إشارات مرجعية',
      two: 'إشارتان مرجعيتان',
      one: 'إشارة مرجعية واحدة',
    );
    return 'لديك $_temp0. أزل واحدة لإضافة أخرى.';
  }

  @override
  String get errorContentBlockedTitle => 'المحتوى محظور';

  @override
  String get errorContentBlockedMessage =>
      'تعذّر إكمال الإجراء الذي طلبته لأن أنظمة الأمان لدينا وضعت عليه علامة. إذا كنت تعتقد أن هذا خطأ، فيُرجى التواصل مع الدعم.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'تعذّر إكمال الإجراء الذي طلبته لأن أنظمة الأمان لدينا وضعت عليه علامة. إذا كنت تعتقد أن هذا خطأ، فيُرجى التواصل مع مسؤولي هذا المثيل.';

  @override
  String get channelDeletedToast => 'تم حذف القناة';

  @override
  String get categoryDeletedToast => 'تم حذف الفئة';

  @override
  String get channelDeleteNoPermissionTitle => 'لا يمكنك حذف هذا';

  @override
  String get channelDeleteNoPermissionChannel =>
      'ليس لديك إذن لحذف هذه القناة.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'ليس لديك إذن لحذف هذه الفئة.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'تم الحذف بالفعل';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'لم تعد هذه القناة موجودة. ربما تكون قد حُذفت بالفعل.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'لم تعد هذه الفئة موجودة. ربما تم حذفها بالفعل.';

  @override
  String get channelDeleteFailedChannelTitle => 'تعذّر حذف هذه القناة';

  @override
  String get channelDeleteFailedCategoryTitle => 'تعذر حذف هذه الفئة';

  @override
  String get channelPermissionsUpdateFailedTitle => 'تعذر تحديث أذونات القناة';

  @override
  String get channelSettingsSaveFailedTitle => 'تعذر حفظ إعدادات القناة';

  @override
  String get emojiSlotsFullTitle => 'لا توجد خانات رموز تعبيرية متاحة';

  @override
  String get stickerSlotsFullTitle => 'لا توجد خانات ملصقات متاحة';

  @override
  String get emojiSomeFailedMessage =>
      'راجع هذه الملفات وحاول مرة أخرى باستخدام صور أصغر أو أبسط.';

  @override
  String get emojiNameInvalidCharacters =>
      'يمكن أن تحتوي أسماء الرموز التعبيرية على أحرف وأرقام وشرطات سفلية فقط.';

  @override
  String get emojiErrorGoneTitle => 'لم يعد هذا الرمز التعبيري موجودًا';

  @override
  String get emojiRenameGoneMessage =>
      'ربما تم حذفه. تمت إعادة الاسم إلى ما كان عليه من قبل.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'لا يمكنك إعادة تسمية هذا الرمز التعبيري';

  @override
  String get emojiRenameNoPermissionMessage =>
      'ليس لديك إذن لإعادة تسمية هذا الرمز التعبيري. أُعيد الاسم إلى ما كان عليه.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'الرجاء الانتظار لحظة ثم حاول إعادة التسمية مرة أخرى.';

  @override
  String get emojiRenameFailedMessage =>
      'تمت إعادة الاسم إلى ما كان عليه سابقًا. يرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get emojiDeleteGoneMessage => 'يبدو أنه تم حذفه بالفعل.';

  @override
  String get emojiDeleteNoPermissionTitle => 'لا يمكنك حذف هذا الرمز التعبيري';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'ليس لديك إذن لحذف هذا الرمز التعبيري.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'الرجاء الانتظار لحظة ثم حاول الحذف مرة أخرى.';

  @override
  String get stickerTooLargeTitle => 'الملصق كبير جدًا';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'رفضت خدمة التحميل هذا الملصق لأنه أكبر من $maxSize. جرّب ملفًا أصغر، أو صورة أبسط، أو رسومًا متحركة أقصر.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'حدث خطأ أثناء إعداد هذا الملصق. جرّب ملفًا آخر أو أعد المحاولة بعد قليل.';

  @override
  String get stickerUpdateFailedTitle => 'تعذّر تحديث هذا الملصق';

  @override
  String get moderationTimeoutFailed =>
      'تعذّر فرض مهلة على العضو. حاول مرة أخرى.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'تعذّر إزالة المهلة. حاول مرة أخرى.';

  @override
  String get moderationKickFailed => 'تعذّر طرد العضو. حاول مرة أخرى.';

  @override
  String get moderationBanFailed => 'تعذّر حظر العضو. حاول مرة أخرى.';

  @override
  String get transferOwnershipFailedTitle => 'تعذّر نقل الملكية';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'تعذّر نقل الملكية إلى $username في الوقت الحالي.';
  }

  @override
  String get revokeBanFailedTitle => 'تعذر إلغاء الحظر';

  @override
  String get voiceModerationNoPermissionTitle => 'لا يمكنك فعل ذلك';

  @override
  String get voiceModerationNoPermissionMessage =>
      'ليس لديك إذن لتنفيذ هذا الإجراء على هذا العضو.';

  @override
  String get voiceModerationLeftTitle => 'غادر العضو المكالمة';

  @override
  String get voiceModerationLeftMessage =>
      'لم يعد هذا العضو متصلًا بالقناة الصوتية.';

  @override
  String get voiceModerationUnknownMemberTitle => 'لم يتم العثور على العضو';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'لم يعد هذا العضو موجودًا في المجتمع. حدّث الصفحة وحاول مرة أخرى.';

  @override
  String get voiceJoinTimedOut => 'لا يمكنك الانضمام أثناء المهلة.';

  @override
  String get voiceJoinClaimAccount =>
      'طالب بحسابك للانضمام إلى هذه القناة الصوتية.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'طالب بحسابك لبدء مكالمات فردية أو الانضمام إليها.';

  @override
  String get voiceJoinUserLimit =>
      'وصلت هذه القناة الصوتية إلى الحد الأقصى لعدد المستخدمين. حاول مرة أخرى لاحقًا أو انضم إلى قناة مختلفة.';

  @override
  String get voiceJoinConnectionLimit =>
      'لقد وصلت إلى الحد الأقصى للاتصالات في هذه القناة الصوتية.';

  @override
  String get voiceJoinChannelUnavailable => 'هذه القناة الصوتية لم تعد متاحة.';

  @override
  String get avatarUploadFailedTitle => 'تعذر تحميل الصورة الرمزية';

  @override
  String get bannerUploadFailedTitle => 'تعذّر تحميل اللافتة';

  @override
  String get animatedImageUseStatic => 'ارفع صورة ثابتة بدلًا من ذلك.';

  @override
  String get passkeyDeleteFailedTitle => 'تعذّر حذف مفتاح المرور';

  @override
  String get premiumPaymentsUnavailableTitle => 'المدفوعات غير متاحة';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'المدفوعات غير متاحة مؤقتًا. يُرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get premiumNoSubscriptionTitle => 'لا يوجد اشتراك نشط';

  @override
  String get premiumNoSubscriptionMessage =>
      'لم نتمكن من العثور على اشتراك نشط في هذا الحساب. يُرجى التحديث والمحاولة مرة أخرى.';

  @override
  String get premiumAlreadyCancelingTitle => 'الإلغاء مجدول بالفعل';

  @override
  String get premiumAlreadyCancelingMessage =>
      'تم بالفعل تعيين اشتراكك للإلغاء في نهاية فترة الفوترة.';

  @override
  String get premiumNotCancelingTitle => 'الاشتراك غير مجدول للإلغاء';

  @override
  String get premiumNotCancelingMessage =>
      'اشتراكك ليس مُعدًا للإلغاء، لذا لا يوجد ما يمكن إعادة تفعيله.';

  @override
  String get premiumCancelFailedTitle => 'تعذّر إلغاء اشتراكك';

  @override
  String get premiumCancelFailedMessage =>
      'حدث خطأ أثناء إلغاء اشتراكك. يرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get premiumReactivateFailedTitle => 'تعذر إعادة تنشيط اشتراكك';

  @override
  String get premiumReactivateFailedMessage =>
      'حدث خطأ ما أثناء إعادة تنشيط اشتراكك. يُرجى المحاولة مرة أخرى بعد قليل.';

  @override
  String get premiumRefundConfirmTitle =>
      'هل تريد استرداد قيمة آخر عملية شراء؟';

  @override
  String get premiumRefundConfirmBody =>
      'سيؤدي هذا إلى استرداد فاتورتك الأخيرة وإلغاء أي اشتراك مرتبط بها. لن تتمكن من استرداد المبلغ بنفسك مرة أخرى لمدة 30 يومًا.';

  @override
  String get premiumRefundConfirm => 'استرداد قيمة الشراء';

  @override
  String get premiumRefundIssuedToast =>
      'تم رد المبلغ. قد يستغرق ظهوره بضعة أيام عمل.';

  @override
  String get premiumRefundOutsideWindowTitle => 'خارج فترة الاسترداد';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'لم يعد آخر شراء لك ضمن فترة استرداد الأموال. اتصل بالدعم بخصوص مشكلات الفوترة.';

  @override
  String get premiumRefundCooldownTitle => 'لقد استرددت أموالك مؤخرًا';

  @override
  String get premiumRefundCooldownMessage =>
      'لقد استخدمت الاسترداد الذاتي مؤخرًا. يمكنك طلب استرداد آخر بعد انتهاء فترة الانتظار.';

  @override
  String get premiumRefundNothingTitle => 'لا توجد مشتريات قابلة للاسترداد';

  @override
  String get premiumRefundNothingMessage =>
      'لم نتمكن من العثور على عملية شراء حديثة لاسترداد ثمنها في هذا الحساب.';

  @override
  String get premiumRefundFailedTitle => 'تعذر استرداد ثمن عملية الشراء هذه';

  @override
  String get premiumRefundFailedMessage =>
      'حدث خطأ أثناء إصدار استرداد المبلغ. تواصل مع الدعم إذا تكررت المشكلة.';

  @override
  String get premiumVerifyEmailTitle => 'تحقق من بريدك الإلكتروني أولاً';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'يجب عليك التحقق من بريدك الإلكتروني قبل أن تتمكن من شراء $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'الدفع غير متاح';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'عملية الدفع محظورة لهذا الحساب. تواصل مع $supportEmail إذا كنت بحاجة إلى مساعدة.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'تم حظر الدفع لهذا الحساب.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'تعذّر الاتصال بـ $domain. تحقّق من اتصالك بالإنترنت ثم حاول مرة أخرى.';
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
