// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class FluxerLocalizationsHe extends FluxerLocalizations {
  FluxerLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get chatJumpToPresent => 'קפוץ להודעה האחרונה';

  @override
  String get chatViewingOlderMessages => 'אתה מציג הודעות ישנות יותר';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'קפיצה להודעה הראשונה שלא נקראה';

  @override
  String get chatNewMessagesBarMarkAsRead => 'סמן כנקרא';

  @override
  String get chatNewMessagesBarMarkRead => 'סמן כנקרא';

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

    return '$unreadCountString+ הודעות חדשות מאז $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount הודעות חדשות',
      one: '$unreadCount הודעה חדשה',
    );
    return '$_temp0 מאז $compactTime';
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

    return '$unreadCountString+ חדשות מאז $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount הודעות חדשות',
      two: '$unreadCount הודעות חדשות',
      one: 'הודעה חדשה אחת',
    );
    return '$_temp0 מאז $shortTime';
  }

  @override
  String get reconnectingBody =>
      'משהו השתבש עם המופע.\nזה אמור להסתדר תוך שנייה!';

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
  String get gatewayReconnectingToast => 'מתחבר מחדש…';

  @override
  String get gatewayReconnectTryAgain => 'נסה שוב';

  @override
  String get gatewayConnectedToast => 'מחובר';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'אין חיבור לאינטרנט. Fluxer יתחבר מחדש כשהחיבור יחזור.';

  @override
  String get sessionExpiredToast => 'פג תוקף ההפעלה שלך. אנא היכנס שוב.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'החשבון שלך יימחק ב-$date. התחברות לפני מועד זה מבטלת את המחיקה.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'החשבון שלך מתוזמן למחיקה. התחברות לפני מועד המחיקה מבטלת אותה.';

  @override
  String get accountDeletionImmediateNotice =>
      'אנחנו מוחקים את החשבון שלך עכשיו. אם יש בחשבון כתובת אימייל, נשלח לך אימייל כשהמחיקה תסתיים.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'אנחנו מוחקים את החשבון שלך עכשיו.';

  @override
  String get accountDisabledNotice =>
      'החשבון שלך מושבת. אפשר להתחבר שוב בכל פעם שתרצה להשתמש בו.';

  @override
  String splashStartupFailed(String error) {
    return 'נכשל בהפעלה: $error';
  }

  @override
  String get retry => 'נסה שוב';

  @override
  String get splashConnectionLost => 'החיבור אבד';

  @override
  String get splashViewOnStatusPage => 'הצג בדף הסטטוס';

  @override
  String get splashConnectionIssuesPrompt => 'בעיות חיבור?';

  @override
  String get splashStatusPageLink => 'דף סטטוס';

  @override
  String get splashReadIncident => 'קרא את התקרית';

  @override
  String get splashIncidentHistory => 'היסטוריית תקלות';

  @override
  String get nagbarLearnMore => 'מידע נוסף';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'תחזוקה מתוכננת ל-$localizedTime. משך זמן צפוי: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'מתבצעת תחזוקה. משך זמן צפוי: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'התחזוקה הושלמה.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'היי $displayName, תבע בעלות על החשבון שלך כדי למנוע אובדן גישה.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'היי $displayName, אנא אמת את כתובת האימייל שלך.';
  }

  @override
  String get verificationResendEmail => 'שלח אימייל שוב';

  @override
  String get verificationEmailSent =>
      'נשלחה הודעת אימות. יש לבדוק את תיבת הדואר הנכנס.';

  @override
  String get verificationEmailRateLimited =>
      'ביקשת יותר מדי אימיילי אימות. המתן רגע ונסה שוב.';

  @override
  String get nagbarOpenSettings => 'פתח הגדרות';

  @override
  String get systemPermissionSettingsTitle => 'אפשר הרשאה';

  @override
  String get systemPermissionSettingsOpenSettings => 'פתח הגדרות';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'ל-`$productName` אין גישה למיקרופון שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר שלך.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'ל-`$productName` אין גישה למצלמה שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'ל-`$productName` אין גישה לספריית התמונות שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר שלך.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'ל-$productName אין הרשאה לשלוח התראות. ניתן להפעיל אותה בהגדרות המכשיר שלך.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'המנוי שלך לא חודש, אך עדיין יש לך גישה להטבות של $productName עד $graceDate. פעל כעת או שתאבד את כל ההטבות.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'חידוש המנוי שלך ל-$productName נכשל. ההטבות של $productName יישארו אצלך עד $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'מנוי ה-$productName שלך פג. חדש עכשיו כדי לשמור על ההטבות שלך.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'המנוי שלך ל-$productName פג.';
  }

  @override
  String get nagbarManageSubscription => 'ניהול המנוי';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'ברוכים הבאים ל-$productFullName. גלו את ההטבות שלכם ב-$productName ונהלו את המנוי שלכם.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'הצג את התכונות של $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'יש לך קוד מתנה חדש שמחכה במלאי המתנות שלך.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'יש לך $count קודי מתנה חדשים שמחכים במלאי המתנות שלך.';
  }

  @override
  String get nagbarViewGiftInventory => 'הצגת מלאי המתנות';

  @override
  String get nagbarVisionaryMfa =>
      'הפעל אימות דו-שלבי כדי להגן על חשבון ה-Visionary שלך.';

  @override
  String get nagbarEnableMfa => 'הפעל אימות דו-שלבי';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'אפשר התראות כדי שלא תפספס הודעות ואזכורים.';

  @override
  String get nagbarEnableNotifications => 'הפעלת התראות';

  @override
  String get email => 'אימייל';

  @override
  String get emailInvalid => 'הזן כתובת אימייל תקינה.';

  @override
  String get password => 'סיסמה';

  @override
  String get forgotPassword => 'שכחת את הסיסמה?';

  @override
  String get logIn => 'כניסה';

  @override
  String get logInWithPasskey => 'התחבר באמצעות מפתח גישה';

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
          'בהתחברות, אתה מסכים ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'בהתחברות, אתה מסכים ל<terms>תנאי השירות</terms>.',
      'other': 'בהתחברות, אתה מסכים ל<privacy>מדיניות הפרטיות</privacy>.',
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
    return 'המשך עם $provider';
  }

  @override
  String get organizationSsoProvider =>
      'התחבר באמצעות ספק ה-SSO של הארגון שלך.';

  @override
  String get failedToStartSso => 'הפעלת ההתחברות באמצעות SSO נכשלה';

  @override
  String get ssoCancelled => 'כניסת SSO בוטלה';

  @override
  String preferSso(String provider) {
    return 'להעדיף שימוש ב-SSO? המשך עם $provider.';
  }

  @override
  String get needAccountPrompt => 'צריך חשבון? ';

  @override
  String get register => 'הרשמה';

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
  String get orDivider => 'או';

  @override
  String get cancel => 'ביטול';

  @override
  String get ipAuthCheckEmail => 'בדוק את האימייל שלך';

  @override
  String ipAuthDescription(String email) {
    return 'שלחנו קישור לאישור הכניסה הזו. אנא פתח את תיבת הדואר הנכנס שלך בכתובת $email.';
  }

  @override
  String get ipAuthConnectionLost => 'החיבור אבד';

  @override
  String get ipAuthConnectionLostDescription =>
      'איבדנו את החיבור בזמן ההמתנה לאישור. נסה שוב.';

  @override
  String get ipAuthLinkExpired => 'קישור הכניסה פג';

  @override
  String get ipAuthLinkExpiredDescription =>
      'קישור האישור הזה פג. אנא היכנס שוב.';

  @override
  String get ipAuthResendEmail => 'שלח אימייל שוב';

  @override
  String get ipAuthResent => 'נשלח שוב';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get back => 'חזרה';

  @override
  String get next => 'הבא';

  @override
  String get create => 'יצירה';

  @override
  String get mfaTitle => 'אימות דו-שלבי';

  @override
  String get mfaChooseMethod => 'בחר שיטת אימות';

  @override
  String get mfaMethodTotp => 'אפליקציית אימות';

  @override
  String get mfaMethodWebauthn => 'מפתח אבטחה / מפתח גישה';

  @override
  String get mfaTotpDescription =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך או אחד מקודי הגיבוי שלך.';

  @override
  String get mfaCodeLabel => 'קוד';

  @override
  String get mfaTryAnotherMethod => 'נסה שיטה אחרת';

  @override
  String get mfaPasskeyUnavailable =>
      'מפתחות גישה מהמופע הזה לא עובדים באפליקציה הזו, ואין לחשבון שלך שיטת אימות אחרת. התחבר דרך האתר במקום זאת.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'נסה במקום זאת מפתח אבטחה / מפתח גישה';

  @override
  String get mfaUseBackupCode => 'שימוש בקוד גיבוי';

  @override
  String get mfaUseAuthenticatorCode => 'שימוש בקוד מאפליקציית האימות';

  @override
  String get accountSelectorTitle => 'בחר חשבון';

  @override
  String get accountSelectorDescription =>
      'בחר חשבון כדי להמשיך, או הוסף חשבון אחר.';

  @override
  String get accountAdd => 'הוספת חשבון';

  @override
  String get accountRemoveDescription =>
      'פעולה זו תסיר את הסשן השמור עבור חשבון זה.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'להתנתק מ-$identifier?';
  }

  @override
  String get accountExpired => 'פג תוקף';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'פג התוקף של ההפעלה שלך עבור $name. התחבר מחדש.';
  }

  @override
  String get accountManageTitle => 'ניהול חשבונות';

  @override
  String get accountSwitchFailed => 'לא ניתן היה להחליף חשבונות. יש לנסות שוב.';

  @override
  String get profileTabMenuSwitchAccounts => 'החלף חשבונות';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'הגדר סטטוס';

  @override
  String get statusOnlineStatusSection => 'סטטוס נוכחות';

  @override
  String get statusOnline => 'מחובר';

  @override
  String get statusIdle => 'לא פעיל';

  @override
  String get statusDnd => 'נא לא להפריע';

  @override
  String get statusInvisible => 'בלתי נראה';

  @override
  String get statusOffline => 'לא מחובר';

  @override
  String get statusUntilIChangeIt => 'עד שאשנה זאת';

  @override
  String get statusDontClear => 'אל תנקה';

  @override
  String get statusFor10Seconds => 'ל-10 שניות';

  @override
  String get statusClearAfter10Seconds => '10 שניות';

  @override
  String get statusClearAfter15Minutes => '15 דקות';

  @override
  String get statusClearAfter30Minutes => '30 דקות';

  @override
  String get statusClearAfter1Hour => 'שעה אחת';

  @override
  String get statusClearAfter3Hours => '3 שעות';

  @override
  String get statusClearAfter4Hours => '4 שעות';

  @override
  String get statusClearAfter8Hours => '8 שעות';

  @override
  String get statusClearAfter24Hours => '24 שעות';

  @override
  String get statusClearAfter3Days => '3 ימים';

  @override
  String get statusDndDescription => 'לא תקבל התראות שולחן עבודה';

  @override
  String get statusInvisibleDescription => 'תופיע במצב לא מקוון';

  @override
  String get customStatusSetTitle => 'הגדר סטטוס מותאם אישית';

  @override
  String get customStatusCurrentHint => 'סטטוס מותאם אישית';

  @override
  String get customStatusClear => 'נקה סטטוס מותאם אישית';

  @override
  String get customStatusPlaceholder => 'מה קורה?';

  @override
  String get customStatusChooseEmoji => 'בחר אימוג\'י';

  @override
  String get customStatusClearAfter => 'ניקוי לאחר';

  @override
  String get customStatusSave => 'שמירה';

  @override
  String get accountActive => 'חשבון פעיל';

  @override
  String get signOut => 'התנתקות';

  @override
  String get suspendedTemporaryTitle => 'החשבון הושעה';

  @override
  String get suspendedBannedTitle => 'החשבון נחסם';

  @override
  String get suspendedClosedTitle => 'החשבון נסגר';

  @override
  String get suspendedWhatHappened => 'מה קרה';

  @override
  String get suspendedWhy => 'למה';

  @override
  String get suspendedHowWeDecided => 'איך החלטנו';

  @override
  String get suspendedHowToAppeal => 'איך לערער';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'הערה מהצוות שלנו: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'מזהה החלטה: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'כלל: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email וציין את שם המשתמש שלך.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email עד $deadline. ציין את מזהה ההחלטה ואת שם המשתמש שלך. ערעורים הם בחינם, ואדם בודק כל אחד מהם.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email עד $deadline. אם אפשר, כתוב מכתובת האימייל של החשבון שלך, וציין את מזהה ההחלטה. ערעורים הם בחינם, ואדם בודק כל אחד מהם.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'כדי לבקש מאיתנו למחוק את החשבון והנתונים שלך, שלח אימייל אל $email מהכתובת של החשבון שלך.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'כדי לבקש מאיתנו למחוק את החשבון והנתונים שלך, שלח אימייל אל $email וציין את שם המשתמש שלך.';
  }

  @override
  String get suspendedBackToLogin => 'חזרה לכניסה';

  @override
  String get forgotPasswordTitle => 'שכחת את הסיסמה?';

  @override
  String get forgotPasswordDescription =>
      'הזן את כתובת האימייל שלך ונשלח לך קישור לאיפוס הסיסמה.';

  @override
  String get forgotPasswordSubmit => 'שלח קישור איפוס';

  @override
  String get forgotPasswordSentTitle => 'בדוק את האימייל שלך';

  @override
  String get forgotPasswordSentDescription =>
      'שלחנו הוראות לאיפוס סיסמה לכתובת האימייל שלך. אנא בדוק את תיבת הדואר הנכנס שלך ופעל לפי הקישור כדי לאפס את הסיסמה.';

  @override
  String get forgotPasswordBackToLogin => 'חזור לכניסה';

  @override
  String get resetPasswordTitle => 'הגדרת סיסמה חדשה';

  @override
  String get resetPasswordDescription =>
      'הזן את הסיסמה החדשה שלך למטה כדי להשלים את תהליך האיפוס.';

  @override
  String get resetPasswordNewPassword => 'סיסמה חדשה';

  @override
  String get resetPasswordConfirm => 'אישור סיסמה חדשה';

  @override
  String get resetPasswordSubmit => 'איפוס סיסמה';

  @override
  String get resetPasswordMismatch => 'הסיסמאות אינן תואמות.';

  @override
  String get recoverAccountTitle => 'שחזר את החשבון שלך';

  @override
  String get recoverAccountDescription =>
      'הזן את שם המשתמש שלך ואת מפתח השחזור מתוך ערכת השחזור שלך, ואז בחר סיסמה חדשה.';

  @override
  String get recoverAccountNoKit =>
      'אין לך ערכת שחזור? בקש ממנהל המערכת של המופע הזה קישור לאיפוס סיסמה.';

  @override
  String get recoveryKitTitle => 'ערכת השחזור שלך';

  @override
  String get recoveryKitCreatedDescription =>
      'אם תשכח את הסיסמה שלך, הקיט הזה הוא הדרך היחידה לחזור לחשבון שלך. שמור אותו במקום בטוח, כמו מנהל סיסמאות או עותק מודפס.';

  @override
  String get recoveryKitReplacedDescription =>
      'ערכת השחזור הישנה שלך כבר לא עובדת. שמור את החדשה במקום בטוח.';

  @override
  String get recoveryKitRecoveredDescription =>
      'סיסמתך אופסה. ערכת השחזור הישנה שלך כבר לא עובדת. שמור את הערכה החדשה הזו במקום בטוח.';

  @override
  String get recoveryKitWarning =>
      'כל מי שיש לו את המפתח הזה יכול לאפס את הסיסמה שלך. לעולם אל תשתף אותו.';

  @override
  String get recoveryKitKeyLabel => 'מפתח שחזור';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'ערכת שחזור של $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'שמור דף זה במקום בטוח. אם תשכח את הסיסמה שלך, תוכל להשתמש בו כדי לחזור לחשבונך. כל מי שיש לו את מפתח השחזור הזה יכול לאפס את הסיסמה שלך, אז לעולם אל תשתף אותו.';

  @override
  String get recoveryKitInstanceLabel => 'מופע';

  @override
  String get recoveryKitCreatedAtLabel => 'נוצר';

  @override
  String get recoveryKitQrCaption =>
      'סרוק כדי לפתוח את דף השחזור עם הפרטים שלך ממולאים.';

  @override
  String get recoveryKitStepsTitle => 'איך לשחזר את החשבון שלך';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'עבור אל $recoverUrl או סרוק את קוד ה-QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'הזן את שם המשתמש שלך ואת מפתח השחזור הזה.';

  @override
  String get recoveryKitStepPassword =>
      'בחר סיסמה חדשה. תקבל ערכת שחזור חדשה והערכה הנוכחית תפסיק לעבוד.';

  @override
  String get recoveryKitBackupCodesTitle => 'קודי גיבוי דו-שלביים';

  @override
  String get recoveryKitBackupCodesNote =>
      'כל קוד עובד פעם אחת במקום אפליקציית האימות שלך.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'לא ניתן היה לטעון את קודי הגיבוי שלך.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'לכלול את קודי הגיבוי שלי לאימות דו-שלבי בתמונה השמורה';

  @override
  String get recoveryKitCopy => 'העתקה';

  @override
  String get recoveryKitCopied => 'מפתח השחזור הועתק';

  @override
  String get recoveryKitSaveImage => 'שמירת תמונה';

  @override
  String get recoveryKitSaved => 'ערכת השחזור נשמרה';

  @override
  String get recoveryKitSavedToPhotos => 'ערכת השחזור נשמרה בתמונות';

  @override
  String get recoveryKitSaveFailed =>
      'לא ניתן היה לשמור את ערכת השחזור. נסה שוב או העתק את המפתח במקום זאת.';

  @override
  String get recoveryKitAcknowledge => 'שמרתי את ערכת השחזור שלי במקום בטוח';

  @override
  String get recoveryKitCreateFailed =>
      'לא הצלחנו ליצור את ערכת השחזור שלך. תוכל ליצור אחת מאוחר יותר בהגדרות החשבון שלך.';

  @override
  String get recoveryKitSectionTitle => 'ערכת שחזור';

  @override
  String get recoveryKitSectionDescription =>
      'מאפשר לך לאפס את הסיסמה שלך אם תשכח אותה.';

  @override
  String get recoveryKitNone => 'עדיין אין לך ערכת שחזור';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'נוצר $time';
  }

  @override
  String get recoveryKitCreate => 'צור ערכת שחזור';

  @override
  String get recoveryKitCreateNew => 'צור ערכה חדשה';

  @override
  String get recoveryKitReplaceTitle => 'צור ערכת שחזור חדשה?';

  @override
  String get recoveryKitReplaceDescription =>
      'הערכה הנוכחית שלך תפסיק לעבוד ברגע שהחדשה תיצור.';

  @override
  String get recoveryKitReminderTitle => 'שמור ערכת שחזור';

  @override
  String get recoveryKitReminderBody =>
      'לחשבונך אין כתובת אימייל. אם תשכח את הסיסמה שלך, ערכת שחזור היא הדרך היחידה לחזור. זה לוקח רק דקה.';

  @override
  String get registerUsernameSignInHint =>
      'אתה נכנס עם שם המשתמש הזה. בחר אחד שתזכור.';

  @override
  String get registerUsernameTaken => 'שם המשתמש הזה כבר תפוס';

  @override
  String get registerUsernameAvailable => 'השם הזה זמין';

  @override
  String get claimAccountUsernameDescription =>
      'אמת את החשבון שלך על ידי בחירת שם משתמש וסיסמה. תתחבר איתם, אז בחר כאלה שתזכור.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'החשבון שלך עדיין לא נתבע. ללא שם משתמש וסיסמה, לא תוכל להתחבר ממכשירים אחרים ועלול לאבד גישה לחשבון שלך. תבע את החשבון שלך עכשיו כדי לאבטח אותו.';

  @override
  String get registerTitle => 'צור חשבון';

  @override
  String get registerDisplayName => 'שם לתצוגה (אופציונלי)';

  @override
  String get registerDisplayNameHint => 'איך אנשים יקראו לך?';

  @override
  String get registerUsername => 'שם משתמש (אופציונלי)';

  @override
  String get registerUsernameHint => 'השאר ריק כדי לקבל שם משתמש אקראי';

  @override
  String get registerUsernameTagHint =>
      'תווית בת 4 ספרות תתווסף אוטומטית כדי להבטיח ייחודיות';

  @override
  String get registerDateOfBirth => 'תאריך לידה';

  @override
  String get registerDateOfBirthDone => 'בוצע';

  @override
  String get registerDateOfBirthNotSet => 'לא מוגדר';

  @override
  String get registerMonth => 'חודש';

  @override
  String get registerDay => 'יום';

  @override
  String get registerYear => 'שנה';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'אני מסכים/ה ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>',
      'terms': 'אני מסכים/ה ל<terms>תנאי השירות</terms>',
      'other': 'אני מסכים/ה ל<privacy>מדיניות הפרטיות</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'אני מסכים שבמופע הזה אין סובלנות לתוכן פוגעני או למשתמשים פוגעניים, ושהמנהלים שלו יכולים להסיר תוכן וחשבונות שמפרים את הכללים האלה.';

  @override
  String get registerConfirmPassword => 'אישור סיסמה';

  @override
  String get registerSubmit => 'יצירת חשבון';

  @override
  String get registerHaveAccount => 'כבר יש לך חשבון? ';

  @override
  String get registerPendingApproval =>
      'בקשת החשבון שלך ממתינה לאישור. אפשר להתחבר לאחר שמנהל יאשר אותה.';

  @override
  String get registerClosed =>
      'ההרשמה סגורה כרגע. יש להשתמש בקישור הרשמה ממנהל כדי ליצור חשבון.';

  @override
  String get passkeyNoCredentials =>
      'לא נמצאו מפתחות גישה עבור אפליקציה זו. התחבר/י באמצעות דוא\"ל וסיסמה במקום זאת.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'למכשיר הזה אין מפתח גישה לחשבון הזה. השתמש במכשיר או במנהל הסיסמאות שבו שמרת אותו.';

  @override
  String get passkeyDeviceNotSupported => 'ה-Passkeys אינם נתמכים במכשיר זה.';

  @override
  String get passkeyDomainNotAssociated =>
      'לא הוגדרו מפתחות מעבר עבור אפליקציה זו. התחבר באמצעות דוא\"ל וסיסמה במקום זאת.';

  @override
  String get passkeyTimeout => 'אימות מפתח הכניסה פג. נסה שוב.';

  @override
  String get passkeyFailed => 'אימות מפתח כניסה נכשל. אנא נסה שוב.';

  @override
  String get errorUnableToCreateAccount => 'לא ניתן ליצור חשבון. אנא נסה שוב.';

  @override
  String get errorUnableToSignIn => 'לא ניתן להיכנס כרגע. נסה שוב.';

  @override
  String get errorServiceUnavailable =>
      'המופע הזה אינו זמין באופן זמני. נסה שוב בעוד רגע.';

  @override
  String get errorInvalidEmailOrPassword => 'כתובת אימייל או סיסמה שגויים.';

  @override
  String get errorInvalidUsernameOrPassword => 'שם משתמש או סיסמה לא חוקיים.';

  @override
  String get errorUnableToSendResetLink =>
      'לא ניתן לשלוח קישור לאיפוס. אנא נסה שוב.';

  @override
  String get errorUnableToResetPassword =>
      'לא ניתן לאפס את הסיסמה. אנא נסה שוב.';

  @override
  String get embedInviteJoin => 'הצטרפות לקהילה';

  @override
  String get embedInviteGoTo => 'מעבר לקהילה';

  @override
  String embedInviteOnline(String count) {
    return '$count מחוברים';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount חברים',
      one: '$formattedCount חבר',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'הזמנה לא ידועה';

  @override
  String get embedInviteUnknownSubtitle => 'נסה לבקש הזמנה חדשה.';

  @override
  String get embedInviteUnavailable => 'ההזמנה לא זמינה';

  @override
  String get embedInviteJoinGroup => 'הצטרף לקבוצה';

  @override
  String get embedInviteAlreadyJoined => 'כבר הצטרפת';

  @override
  String get embedInviteDisabled => 'ההזמנות מושבתות';

  @override
  String get embedInvitePaused => 'ההזמנות מושהות בקהילה זו.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName זיהה פשיטה אפשרית, ולכן משתמשים חדשים לא יכולים להצטרף כרגע.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'הקהילה הזו השהתה הזמנות. אפשר לנסות שוב מאוחר יותר.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName זיהה פשיטה אפשרית בקהילה זו. ההזמנות מושהות, כך שמשתמשים חדשים אינם יכולים להצטרף כרגע.';
  }

  @override
  String get inviteAcceptTitle => 'הוזמנת להצטרף אל';

  @override
  String get inviteAcceptJoinButton => 'הצטרפות לקהילה';

  @override
  String get inviteAcceptGoToButton => 'מעבר לקהילה';

  @override
  String get inviteAcceptInvitesPaused => 'ההזמנות מושהות';

  @override
  String get inviteAcceptNotFoundTitle => 'ההזמנה לא חוקית';

  @override
  String get inviteAcceptNotFoundDescription =>
      'ההזמנה הזו אולי פגה או לא תקינה.';

  @override
  String get invalidDeepLinkTitle => 'הקישור לא נפתח';

  @override
  String get invalidDeepLinkDescription =>
      'הקישור הזה עלול להיות שבור, זמין רק באינטרנט, או שאין לך גישה אליו. בדוק את הקישור ונסה שוב.';

  @override
  String get invalidDeepLinkGoHomeButton => 'עבור לדף הבית';

  @override
  String get inviteAcceptJoinGroupButton => 'הצטרף לקבוצה';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'הוזמנת להצטרף לשיחת קבוצה על ידי $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'מישהו';

  @override
  String get mentionUnknownChannel => 'ערוץ-לא-ידוע';

  @override
  String get channelAccessDeniedTitle => 'הגישה לערוץ נדחתה';

  @override
  String get channelAccessDeniedDescription =>
      'אין לך גישה לערוץ שבו נשלחה ההודעה הזו.';

  @override
  String get messageJumpLinkNoAccess => 'אין גישה';

  @override
  String get okay => 'אישור';

  @override
  String get embedThemeTitle => 'ערכת נושא משותפת';

  @override
  String get embedThemeWebOnly => 'אפשר לייבא ערכות נושא רק באינטרנט או במחשב.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (לכל החיים עם $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים של $productName',
      one: 'יום אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שבועות של $productName',
      one: 'שבוע אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חודשים של $productName',
      one: 'חודש אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שנים של $productName',
      one: 'שנה אחת של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'מאת $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'יש ללחוץ כדי לקבל את המתנה שלך!';

  @override
  String get embedGiftAlreadyRedeemed => 'כבר מומש';

  @override
  String get embedGiftClaimAccountHelp =>
      'תבע את החשבון שלך כדי לממש את המתנה הזו.';

  @override
  String get embedGiftClaim => 'קבל את המתנה';

  @override
  String get embedGiftClaimAccount => 'תבע את החשבון כדי לממש';

  @override
  String get embedGiftUnknownTitle => 'מתנה לא ידועה';

  @override
  String get embedGiftUnknownSubtitle => 'קוד המתנה הזה שגוי או שכבר מומש.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'קבל את המתנה שלך כדי להפעיל את המנוי שלך ל-$productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'המתנה הזו כבר מומשה.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'אי אפשר לממש את המתנה הזו באפליקציית iOS. אפשר לממש אותה באפליקציה למחשב.';

  @override
  String get giftAcceptMaybeLater => 'אולי אחר כך';

  @override
  String get giftRedeemedToast => 'המתנה מומשה!';

  @override
  String get giftRedeemInvalidTitle => 'קוד מתנה שגוי';

  @override
  String get giftRedeemInvalidMessage => 'קוד זה שגוי או שכבר נעשה בו שימוש.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'המתנה כבר מומשה';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'קוד זה כבר מומש.';

  @override
  String get giftRedeemNotFoundTitle => 'המתנה לא נמצאה';

  @override
  String get giftRedeemNotFoundMessage => 'הקוד הזה לא קיים.';

  @override
  String get giftRedeemFailedTitle => 'נכשל בעת מימוש המתנה';

  @override
  String get giftRedeemFailedMessage =>
      'לא ניתן לממש את המתנה הזו. יש לנסות שוב.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'לא ניתן לממש את המתנה הזו';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'חשבונות Visionary אינם יכולים לממש מתנות Plutonium. העתק את הקישור כדי לשתף אותו עם חבר במקום זאת.';

  @override
  String get giftCopyLink => 'העתקת קישור למתנה';

  @override
  String get privacySettings => 'הגדרות פרטיות';

  @override
  String get privacyDirectMessages => 'הודעות פרטיות';

  @override
  String get privacyDirectMessagesDescription =>
      'אפשר הודעות ישירות מחברי קהילה אחרים בקהילה זו';

  @override
  String get privacyBotDirectMessages => 'הודעות פרטיות מבוטים';

  @override
  String get privacyBotDirectMessagesDescription =>
      'אפשר לבקש מבוטים מהקהילה הזו לשלוח לך הודעות ישירות';

  @override
  String get privacyMutualDmsDisabled =>
      'מנהלי הקהילה השביתו את האפשרות לקבל הודעות פרטיות מחברים משותפים בלבד בקהילה זו.';

  @override
  String get communityDebug => 'ניפוי באגים של קהילה';

  @override
  String get copiedToClipboard => 'הועתק ללוח הגזירים';

  @override
  String get notificationSettings => 'הגדרות התראות';

  @override
  String notificationMuteGuild(String guildName) {
    return 'השתקת $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'השתקת קהילה תמנע הופעת אינדיקטורים של הודעות שלא נקראו והתראות, אלא אם כן הוזכרת';

  @override
  String get notificationCommunitySettings => 'הגדרות התראות קהילה';

  @override
  String get notificationAllMessages => 'כל ההודעות';

  @override
  String get notificationOnlyMentions => 'רק אזכורים';

  @override
  String get notificationNothing => 'כלום';

  @override
  String get notificationSuppressEveryone => 'השתק @everyone ו-@here';

  @override
  String get notificationSuppressRoles => 'השתק כל אזכורי התפקידים';

  @override
  String get notificationMobilePush => 'התראות פוש לנייד';

  @override
  String get notificationOverrides => 'הגדרות התראות מותאמות אישית';

  @override
  String get notificationSelectChannel => 'בחר ערוץ או קטגוריה';

  @override
  String get notificationOnlyAtMentions => 'רק @אזכורים';

  @override
  String get notificationMuteChannel => 'השתקת ערוץ';

  @override
  String get notificationUnmuteChannel => 'בטל השתקת ערוץ';

  @override
  String get notificationUseCategoryDefault => 'השתמש בברירת המחדל של הקטגוריה';

  @override
  String get notificationUseCommunityDefault =>
      'השתמש בהגדרות ברירת המחדל של הקהילה';

  @override
  String get notificationNoCategory => 'ללא קטגוריה';

  @override
  String get dmMarkAsRead => 'סמן כנקרא';

  @override
  String get dmMuteConversation => 'השתקת צ\'אט';

  @override
  String get dmUnmuteConversation => 'בטל השתקת צ\'אט';

  @override
  String get dmPinDm => 'הצמד צ\'אט';

  @override
  String get dmUnpinDm => 'הסר הצמדה של צ\'אט';

  @override
  String get dmAlwaysShowInSidebar => 'הצג תמיד בסרגל הצד';

  @override
  String get dmRemoveFromAlwaysShown => 'הסר מהמוצגים תמיד';

  @override
  String get dmCloseDm => 'סגירת צ\'אט';

  @override
  String get dmCloseDmConfirmTitle => 'סגירת צ\'אט';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לסגור את ההודעה הישירה עם $username? תמיד תוכל לפתוח אותה מחדש מאוחר יותר.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'למחוק את ההודעות שלך בשיחה זו?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה ששלחת אי פעם בשיחה זו. לא ניתן לבטל פעולה זו.';

  @override
  String get dmCopyChannelId => 'העתקת מזהה ערוץ';

  @override
  String get dmChannelIdCopied => 'מזהה הערוץ הועתק';

  @override
  String get dmCopyUserId => 'העתקת מזהה משתמש';

  @override
  String get dmUserIdCopied => 'מזהה המשתמש הועתק';

  @override
  String get dmViewProfile => 'הצגת פרופיל';

  @override
  String get dmVoiceCall => 'התחלת שיחה קולית';

  @override
  String get incomingVoiceCallTitle => 'שיחת קול נכנסת';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'קבל';

  @override
  String get incomingVoiceCallDecline => 'דחה';

  @override
  String get incomingVoiceCallLabel => 'שיחה נכנסת';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'התעלם';

  @override
  String get directVoiceCallNotEligible =>
      'לא ניתן להתחיל שיחה זו כעת. נסה שוב בעוד רגע.';

  @override
  String get voiceJoinCallFailed =>
      'לא הצלחנו להתחבר לשיחה זו. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'לא ניתן היה להצטרף לשיחה זו. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'לא ניתן לעדכן שיחה זו בשרת. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get dmAddNote => 'הוספת הערה';

  @override
  String get dmEditGroup => 'עריכת קבוצה';

  @override
  String get dmInviteToCommunity => 'הזמן לקהילה';

  @override
  String get dmBlock => 'חסימה';

  @override
  String get dmLeaveGroup => 'יציאה מהקבוצה';

  @override
  String dmInviteSentFor(String communityName) {
    return 'נשלחה הזמנה להצטרף אל $communityName';
  }

  @override
  String get dmInviteSendFailed => 'לא ניתן לשלוח הזמנה. יש לנסות שוב.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      one: '$count חבר',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'ל-15 דקות';

  @override
  String get dmMuteFor30Min => 'ל-30 דקות';

  @override
  String get dmMuteFor1Hour => 'לשעה';

  @override
  String get dmMuteFor3Hours => 'ל-3 שעות';

  @override
  String get dmMuteFor4Hours => 'ל-4 שעות';

  @override
  String get dmMuteFor8Hours => 'ל-8 שעות';

  @override
  String get dmMuteFor24Hours => 'ל-24 שעות';

  @override
  String get dmMuteFor3Days => 'ל-3 ימים';

  @override
  String get dmMuteForever => 'עד שאפעיל מחדש';

  @override
  String get dmPinGroupDm => 'הצמד צ\'אט קבוצתי';

  @override
  String get dmUnpinGroupDm => 'הסר הצמדה של צ\'אט קבוצתי';

  @override
  String get dmUnnamedGroup => 'קבוצה ללא שם';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'הקבוצה של $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'שינוי כינוי של חבר';

  @override
  String get dmRemoveFriend => 'הסר חבר';

  @override
  String get dmAddFriend => 'הוסף חבר';

  @override
  String get dmAcceptFriendRequest => 'אישור בקשת חברות';

  @override
  String get dmIgnoreFriendRequest => 'התעלם מבקשת חברות';

  @override
  String get dmFriendRequestSent => 'בקשת חברות נשלחה';

  @override
  String get dmUnblock => 'בטל חסימה';

  @override
  String get dmDebugUser => 'ניפוי באגים של משתמש';

  @override
  String get dmDebugChannel => 'ניפוי באגים בערוץ';

  @override
  String get dmDebugCategory => 'דיבאג קטגוריה';

  @override
  String get dmPinned => 'צ\'אט מוצמד';

  @override
  String get dmUnpinned => 'צ\'אט לא מוצמד';

  @override
  String get dmMuted => 'הודעה מושתקת';

  @override
  String get dmUnmuted => 'העברת ההתראות מחדש';

  @override
  String get dmRemoveFriendConfirmTitle => 'הסר חבר';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username מחבריך?';
  }

  @override
  String get dmBlockConfirmTitle => 'חסימת משתמש';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לחסום את $username? הם לא יוכלו לשלוח לך הודעות או בקשות חבר.';
  }

  @override
  String get dmFriendRequestSentToast => 'בקשת חברות נשלחה';

  @override
  String get dmAddFriends => 'הוספת חברים';

  @override
  String get addFriendSheetTitle => 'הוסף חבר';

  @override
  String get addFriendUsernameLabel => 'שם המשתמש של החבר';

  @override
  String get addFriendSendRequest => 'שלח בקשה';

  @override
  String get addFriendNoUserFound => 'לא נמצא משתמש עם שם המשתמש הזה.';

  @override
  String get addFriendInvalidUsername => 'הזן שם משתמש תקין (שם משתמש#0000).';

  @override
  String get addFriendOutgoingSuccess => 'בקשת חברות נשלחה';

  @override
  String get addFriendClaimTitle => 'תבע את החשבון שלך';

  @override
  String get addFriendClaimDescription =>
      'תבע את החשבון שלך כדי לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get addFriendVerifyDescription =>
      'עליך לאמת את כתובת האימייל שלך לפני שתוכל לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyEmail => 'אימות אימייל';

  @override
  String addFriendIncomingRequests(int count) {
    return 'בקשות חברות נכנסות ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'בקשות חברות יוצאות ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'בקשת חברות נכנסת';

  @override
  String get addFriendOutgoingStatus => 'בקשת חברות נשלחה';

  @override
  String get addFriendViewProfile => 'הצגת פרופיל';

  @override
  String get addFriendAccept => 'קבל';

  @override
  String get addFriendIgnore => 'התעלם';

  @override
  String get addFriendAcceptTitle => 'אישור בקשת חברות';

  @override
  String get addFriendIgnoreTitle => 'התעלם מבקשת חברות';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'לאשר את בקשת החברות מ-$userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'להתעלם מבקשת החברות מ-$displayName?';
  }

  @override
  String get addFriendCancelRequest => 'ביטול הבקשה';

  @override
  String get addFriendCancelRequestFailed =>
      'לא ניתן לבטל את בקשת החברות. יש לנסות שוב.';

  @override
  String get addFriendNotAcceptingRequests => 'הם לא מקבלים בקשות חברות כרגע.';

  @override
  String get addFriendUnblockFirst =>
      'בטל תחילה את החסימה כדי לשלוח בקשת חברות.';

  @override
  String get addFriendCannotSendToSelf => 'אינך יכול לשלוח לעצמך בקשת חברות.';

  @override
  String get addFriendAlreadyFriends => 'אתה כבר חבר של המשתמש הזה.';

  @override
  String get addFriendClaimToSend =>
      'יש לסיים את ההרשמה כדי לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyToSend =>
      'יש לאמת את כתובת האימייל שלך לפני שליחת בקשות חברות.';

  @override
  String get addFriendFriendsListFull =>
      'רשימת החברים שלך מלאה, או של המשתמש השני. הסר מישהו ונסה שוב.';

  @override
  String get addFriendSendFailedTitle => 'לא ניתן היה לשלוח בקשת חברות';

  @override
  String get addFriendSendFailedMessage =>
      'לא ניתן לשלוח את בקשת החברות. יש לנסות שוב.';

  @override
  String get userTagBot => 'בוט';

  @override
  String get userTagSystem => 'מערכת';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'מצא את האימוג\'י המושלם';

  @override
  String get emojiSearchEmpty => 'לא נמצאו אימוג\'ים התואמים לחיפוש שלך';

  @override
  String get emojiAutocompleteDefaultLabel => 'אימוג\'י ברירת מחדל';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'זהו אימוג\'י ברירת מחדל ב- $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'האימוג\'י הזה מגיע מהקהילה הזו. אפשר להשתמש בו בכל מקום.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'זהו אימוג\'י מותאם אישית מקהילה.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'זהו אימוג\'י מותאם אישית מקהילה. בקש/י מהיוצר/ת הזמנה כדי להשתמש באימוג\'י זה.';

  @override
  String get emojiInfoFromHeader => 'האימוג\'י הזה מגיע מ-';

  @override
  String get emojiInfoDiscoverableCommunity => 'מופיעה בגילוי';

  @override
  String get emojiInfoPrivateCommunity => 'קהילה פרטית';

  @override
  String get emojiInfoVerifiedCommunity => 'קהילה מאומתת';

  @override
  String get emojiFrequentlyUsed => 'בשימוש תדיר';

  @override
  String get emojiTabGifs => 'קובצי GIF';

  @override
  String get emojiTabStickers => 'מדבקות';

  @override
  String get emojiTabEmojis => 'אימוג\'ים';

  @override
  String get gifPickerSearch => 'חפש GIFים';

  @override
  String get gifPickerSearchKlipy => 'חפש ב-Klipy';

  @override
  String get gifPickerSearchTenor => 'חפש ב-Tenor';

  @override
  String get gifPickerFavorites => 'מועדפים';

  @override
  String get gifPickerFavoritesEmptyTitle => 'אין עדיין קובצי GIF מועדפים';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'קובצי GIF פופולריים';

  @override
  String get gifPickerNoResultsTitle => 'אין תוצאות חיפוש';

  @override
  String get gifPickerNoResultsDescription => 'נסה מונח חיפוש אחר';

  @override
  String get gifPickerLoadFailedTitle => 'לא ניתן היה לטעון GIFים';

  @override
  String get gifPickerLoadFailedBody => 'בדוק את החיבור ונסה שוב.';

  @override
  String get emojiCategoryPeople => 'אנשים';

  @override
  String get emojiCategoryNature => 'טבע';

  @override
  String get emojiCategoryFood => 'אוכל ושתייה';

  @override
  String get emojiCategoryActivity => 'פעילויות';

  @override
  String get emojiCategoryTravel => 'נסיעות ומקומות';

  @override
  String get emojiCategoryObjects => 'חפצים';

  @override
  String get emojiCategorySymbols => 'סמלים';

  @override
  String get emojiCategoryFlags => 'דגלים';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'פתח $emojiCount מתוך $communityCount עם Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'אל תציג זאת שוב';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אימוג\'ים מותאמים אישית',
      one: 'אימוג\'י מותאם אישית אחד',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות',
      one: 'קהילה אחת',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'מצא את המדבקה המושלמת';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'אין מדבקות זמינות';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'הצטרף לקהילה שיש בה מדבקות כדי להשתמש בהן כאן.';

  @override
  String get stickerPickerEmptyHereTitle => 'אין מדבקות זמינות';

  @override
  String get stickerPickerEmptyHereBody => 'אין מדבקות זמינות בשיחה הזו.';

  @override
  String get stickerPickerNoResultsTitle => 'לא נמצאו מדבקות';

  @override
  String get stickerPickerNoResultsBody => 'נסה מונח חיפוש אחר.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'שחרר $stickerCount מ-$communityCount עם Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדבקות',
      two: '$count מדבקות',
      one: 'מדבקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'אזהרת קישור חיצוני';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'אתה עומד לעזוב את $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'קישורים חיצוניים עלולים להיות מסוכנים. אנא היזהר.';

  @override
  String get externalLinkWarningDestinationUrl => 'כתובת היעד:';

  @override
  String get externalLinksSectionTitle => 'קישורים חיצוניים';

  @override
  String get externalLinksSectionDescription =>
      'הגדר כיצד יטופלו אזהרות לגבי קישורים חיצוניים.';

  @override
  String get externalLinkWarningTrustPrefix => 'תמיד לסמוך על ';

  @override
  String get externalLinkWarningTrustSuffix => ' — דלג על אזהרה זו בפעם הבאה';

  @override
  String get externalLinkVisitSite => 'ביקור באתר';

  @override
  String get externalLinkTrustAllLabel => 'בטח בכל הקישורים החיצוניים';

  @override
  String get externalLinkStripTrackingLabel => 'הסרת פרמטרי מעקב מכתובות URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'הסרה אוטומטית של פרמטרי מעקב (כמו utm_source, fbclid, gclid) מכתובות URL בהודעות שאתה שולח. הקישור מנוקה לפני שהוא מגיע למישהו אחר.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'לבטוח בכל הקישורים החיצוניים?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'פעולה זו תאפשר אמון בכל הקישורים החיצוניים ותדלג על האזהרה עבור כל דומיין. הדומיינים המהימנים הקיימים שלך יוחלפו. אפשרות זו פחות מאובטחת.';

  @override
  String get externalLinkTrustAllConfirmAction => 'בטח הכל';

  @override
  String get externalLinkStopTrustingAllTitle => 'להפסיק לבטוח בכל הקישורים?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'אזהרות על קישורים חיצוניים יוצגו שוב. יהיה עליך להוסיף דומיינים מהימנים באופן פרטני.';

  @override
  String get externalLinkStopTrustingAllAction => 'בטל אמון מלא';

  @override
  String get externalLinkTrustedAllDescription =>
      'כל הקישורים החיצוניים מהימנים. אזהרות לא יוצגו.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'יש לך $count דומיין(ים) מהימנים. הוסף עוד על ידי סימון התיבה בעת ביקור בקישורים חיצוניים.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'כאשר מופעל, לא יוצגו אזהרות לגבי קישורים חיצוניים. זה פחות מאובטח.';

  @override
  String get imageFileTooLarge =>
      'קובץ התמונה גדול מדי. בחר קובץ שגודלו קטן מ-10MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'אווטארים מונפשים דורשים Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'באנרים מונפשים דורשים Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF מונפש אינו נתמך';

  @override
  String get animatedAvifNotSupportedBody =>
      'עדיין לא ניתן לחתוך או לסובב קבצי AVIF מונפשים. אם תמשיך, הקובץ יועלה בצורתו המקורית.';

  @override
  String get uploadAsIs => 'העלאה כפי שהיא';

  @override
  String get croppingAnimatedNotSupported =>
      'לא ניתן לחתוך תמונות מונפשות כרגע. נעשה שימוש בהעלאה המקורית.';

  @override
  String get cropAvatar => 'חיתוך תמונת פרופיל';

  @override
  String get cropBanner => 'חיתוך באנר';

  @override
  String get skip => 'דלג';

  @override
  String get crop => 'חתוך';

  @override
  String get cropTouchHint => 'צבוט כדי להגדיל, גרור כדי למקם מחדש';

  @override
  String get cropMouseHint => 'גרור פינות לשינוי גודל, גרור בפנים להזזה';

  @override
  String get changeYourFluxerTag => 'שינוי שם המשתמש שלך';

  @override
  String get fluxerTagDescriptionBase =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויי רישיות.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויי רישיות. ניתן לבחור כל תג זמין בן 4 ספרות מ-#0000 עד #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויים באותיות רישיות. ניתן לבחור כל תג זמין בן 4 ספרות מ-#0001 עד #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'בין $min ל-$max תווים';
  }

  @override
  String get validationAllowedChars =>
      'אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים (_) בלבד';

  @override
  String get fluxerTagAlreadyTaken => 'שם המשתמש כבר תפוס';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'שם המשתמש $username#$discriminator כבר תפוס. המשך יגלגל מחדש את הדיסקרימינטור שלך באופן אוטומטי.';
  }

  @override
  String get customTagIsTemporary => 'התגיה מותאמת אישית זמנית';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'התג המותאם אישית בן 4 ספרות שלך זמין רק כל עוד המנוי שלך ל-Plutonium פעיל. כאשר המנוי שלך יפוג בתאריך $date, התג שלך יוחזר למספר אקראי לאחר תקופת חסד של 3 ימים.';
  }

  @override
  String get customTagTemporaryBody =>
      'התג המותאם אישית שלך בן 4 ספרות זמין רק כל עוד המנוי שלך ל-Plutonium פעיל. כאשר המנוי שלך יפוג, התג שלך יוחזר למספר שמוקצה באופן אקראי לאחר תקופת חסד של 3 ימים.';

  @override
  String get iUnderstandContinue => 'אני מבין/ה, המשך';

  @override
  String get premiumWarningPendingDiscriminator =>
      'אם תשמור שם משתמש זה, התגית המותאמת אישית שלך בת 4 ספרות תחזור למספר אקראי כשיסתיים המנוי שלך ל־Plutonium. אם המנוי שלך לא יתחדש, יהיו לך 3 ימי חסד לפני שהתגית תשתנה.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'התג המותאם אישית שלך בן 4 ספרות (#$discriminator) פעיל כל עוד המנוי שלך ל-Plutonium פעיל. אם המנוי שלך יסתיים או לא יחודש לאחר תקופת חסד של 3 ימים, התג שלך יוחזר למספר אקראי.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'התאם אישית את התג שלך בן 4 ספרות או שמור אותו בעת שינוי שם המשתמש שלך';

  @override
  String get fluxerTagUpdated => 'שם המשתמש עודכן';

  @override
  String get fluxerTagUpdateFailed => 'נכשל עדכון שם המשתמש. אנא נסה שוב.';

  @override
  String get continueAction => 'המשך';

  @override
  String get profileCustomizationTitle => 'התאמה אישית של הפרופיל';

  @override
  String get profileCustomizationDescription =>
      'ערוך את מראה הפרופיל שלך וצפה בתצוגה מקדימה חיה';

  @override
  String get usernameLabel => 'שם משתמש';

  @override
  String get claimAccountToChangeFluxerTag =>
      'תבע את החשבון שלך כדי לשנות את שם המשתמש';

  @override
  String get changeFluxerTag => 'שינוי שם משתמש';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'התאם אישית את תג ה-4 ספרות שלך (#$discriminator) כרצונך עם Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'שנה את שם המשתמש והתג בן 4 הספרות שלך';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'התג המותאם אישית שלך (#$discriminator) קשור למנוי ה-Plutonium שלך ויוחזר לתג אקראי אם יפוג.';
  }

  @override
  String get displayNameLabel => 'שם לתצוגה';

  @override
  String get pronounsLabel => 'כינויי גוף';

  @override
  String get avatarLabel => 'תמונת פרופיל';

  @override
  String get changeAvatar => 'שינוי תמונת פרופיל';

  @override
  String get removeAvatar => 'הסר תמונת פרופיל';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. מקסימום 10MB. מומלץ: 512×512px';

  @override
  String get bannerLabel => 'באנר';

  @override
  String get changeBanner => 'שינוי באנר';

  @override
  String get removeBanner => 'הסר באנר';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. מקסימום 10MB. מינימום: 960×540px (יחס 16:9)';

  @override
  String get accentColorLabel => 'צבע הדגשה';

  @override
  String get accentColorDescription =>
      'התאמה אישית של צבע המסגרת והבאנר בפרופיל שלך';

  @override
  String get aboutMeLabel => 'אודותיי';

  @override
  String get aboutMeHelperText =>
      'אפשר להשתמש בקישורים, אימוג\'י ועיצוב טקסט (Markdown).';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'אימוג\'י';

  @override
  String get profileBadgesSettingsTitle => 'תגים';

  @override
  String get profileBadgesSettingsDescription =>
      'אפשר לבחור אילו תגים אחרים יראו בפרופיל שלך.';

  @override
  String get profileBadgesSettingsEmpty => 'עדיין אין לך תגים.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'לא ניתן היה לטעון את התגים שלך.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'הצגת $badgeLabel בפרופיל שלך';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'הצגת כל התגים';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count תגים נוספים, הצגת הכל',
      two: '+$count תגים נוספים, הצגת הכל',
      one: '+$count תג נוסף, הצגת הכל',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'מוצג רק כשתג ה-Visionary שלך גלוי ולא מוצג כמנוי.';

  @override
  String get plutoniumBadgePrivacyTitle => 'פרטיות תג ה-Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'קבע כיצד תג ה-Plutonium שלך יוצג לאחרים';

  @override
  String get hidePlutoniumBadgeLabel => 'הסתר את תגית Plutonium לחלוטין';

  @override
  String get hidePlutoniumBadgeDescription =>
      'הסתר את תג ה-Plutonium שלך לחלוטין ממשתמשים אחרים';

  @override
  String get hidePlutoniumPurchaseDate => 'הסתר תאריך רכישת Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'הסתר תאריך רכישת Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'הסר מתי קנית לראשונה Plutonium מהתג שלך';

  @override
  String get maskVisionaryAsSubscription => 'הצגת Visionary כמנוי';

  @override
  String get maskVisionaryDescription =>
      'הצג את Visionary כמנוי רגיל במקום זאת';

  @override
  String get hideVisionaryIdBadge => 'הסתרת תג Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'הסתר תג מזהה Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'מסיר את תג ה-Visionary ID שלך';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass מאז $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'הצגת התג בפרופיל שלי';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'הסתרת המועד שבו קיבלת את ה-$operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'הסתרת מספר ה-Operator Pass שיש לך';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. מקסימום 10MB. מומלץ: 512×512px. אווטארים מונפשים (GIF) דורשים Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'התאם אישית את הפרופיל שלך עם תמונת באנר סטטית או מונפשת כדי לגרום לו לבלוט.';

  @override
  String get getPlutonium => 'קבל Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'אי אפשר לקנות Plutonium בגרסה הזו של האפליקציה.';

  @override
  String get profilePreviewLabel => 'תצוגה מקדימה';

  @override
  String get profilePreviewMessage => 'הודעה';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'חבר/ה ב-$productName מאז';
  }

  @override
  String get unclaimedAccountTitle => 'חשבון שלא נתבע';

  @override
  String get unclaimedAccountDescription =>
      'החשבון שלך עדיין לא נתבע. ללא כתובת אימייל וסיסמה, אתה עלול לאבד גישה. תבע את החשבון שלך כעת כדי לאבטח אותו.';

  @override
  String get claimAccount => 'תבע את החשבון';

  @override
  String get profileTypeLabel => 'סוג פרופיל';

  @override
  String get profileTypeGlobal => 'פרופיל גלובלי';

  @override
  String get profileTypeGuildDescription =>
      'אתה עורך את הפרופיל שלך עבור הקהילה הזו. פרופיל זה יהיה גלוי רק בקהילה זו וידרוס את הפרופיל הגלובלי שלך.';

  @override
  String get communityNicknameLabel => 'כינוי בקהילה';

  @override
  String get perGuildPremiumUpsellText =>
      'התאמה אישית של הבאנר, צבע ההדגשה והביוגרפיה לכל קהילה בנפרד דורשת Plutonium. כינוי, תמונת פרופיל וכינויי גוף בקהילה זמינים בחינם לכולם. תמונות פרופיל מונפשות דורשות Plutonium.';

  @override
  String get avatarModeInherit => 'שימוש בפרופיל גלובלי';

  @override
  String get avatarModeCustom => 'שימוש בתמונה מותאמת אישית';

  @override
  String get avatarModeUnset => 'אל תציג';

  @override
  String get profileSavedToast => 'הפרופיל עודכן';

  @override
  String get sudoTitle => 'אמת את זהותך';

  @override
  String get sudoDescription => 'פעולה זו דורשת אימות כדי להמשיך.';

  @override
  String get sudoAuthenticatorCode => 'קוד אימות';

  @override
  String get sudoMethodPassword => 'סיסמה';

  @override
  String get sudoMethodTotp => 'אימות דו-שלבי';

  @override
  String get sudoVerificationFailed => 'האימות נכשל. אנא נסה שוב.';

  @override
  String get sudoWrongPassword => 'הסיסמה שגויה. נסה שוב.';

  @override
  String get sudoEmailCodeSend => 'שלח לי קוד באימייל';

  @override
  String get sudoEmailCodeSent => 'שלחנו קוד בן 6 ספרות לכתובת האימייל שלך.';

  @override
  String get sudoEmailCodeLabel => 'הקוד מהאימייל';

  @override
  String get sudoEmailCodeResend => 'שלח קוד חדש';

  @override
  String get sudoSsoReauthHint => 'התחבר שוב כדי לאשר שזה אתה.';

  @override
  String get sudoSsoReauthButtonGeneric => 'התחבר שוב';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'התחברות עם $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'התחברת לחשבון אחר. יש להתחבר עם החשבון שבו נעשה שימוש כאן.';

  @override
  String get sudoPasskeyUnavailable =>
      'מפתחות גישה מהמופע הזה לא עובדים באפליקציה הזו. השתמש באפליקציית האימות שלך או בקוד גיבוי, או אשר דרך האתר.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'חשבון';

  @override
  String get securityAccountDescription =>
      'נהל את האימייל, הסיסמה והגדרות החשבון שלך';

  @override
  String get securitySectionTitle => 'אבטחה';

  @override
  String get securitySectionDescription =>
      'אבטח את החשבון שלך באמצעות אימות דו-שלבי ומפתחות גישה';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'אבטח את החשבון שלך באמצעות אימות דו-שלבי';

  @override
  String get securityLoginEmailSectionTitle => 'הגדרות אימייל';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'נהל את כתובת האימייל שבה אתה משתמש כדי להיכנס ל-$productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'כתובת אימייל';

  @override
  String get securityLoginNoEmailSet => 'לא הוגדרה כתובת אימייל';

  @override
  String get securityLoginChangeEmail => 'שינוי אימייל';

  @override
  String get securityLoginAddEmail => 'הוספת אימייל';

  @override
  String get securityLoginReveal => 'הצג';

  @override
  String get securityLoginHide => 'הסתר';

  @override
  String get securityLoginPasswordSectionTitle => 'סיסמה';

  @override
  String get securityLoginPasswordSectionDescription =>
      'שנה את הסיסמה שלך כדי לשמור על אבטחת החשבון שלך';

  @override
  String get securityLoginCurrentPasswordLabel => 'הסיסמה הנוכחית';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'שונה לאחרונה: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'שונה לאחרונה: מעולם לא';

  @override
  String get securityLoginNoPasswordSet => 'לא הוגדרה סיסמה';

  @override
  String get securityLoginChangePassword => 'שינוי סיסמה';

  @override
  String get securityLoginSetPassword => 'הגדר סיסמה';

  @override
  String get passwordChangeTitle => 'שינוי סיסמה';

  @override
  String get passwordChangeIntroDescription =>
      'נשלח קוד אימות לכתובת הדוא\"ל שלך כדי לאשר את זהותך לפני שינוי הסיסמה.';

  @override
  String get passwordChangeStart => 'התחלה';

  @override
  String get passwordChangeVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get passwordChangeVerifyDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל שלך.';

  @override
  String get passwordChangeVerificationCode => 'קוד אימות';

  @override
  String get passwordChangeVerify => 'אימות';

  @override
  String get passwordChangeNewPasswordTitle => 'הגדרת סיסמה חדשה';

  @override
  String get passwordChangeNewPasswordDescription =>
      'הזן את הסיסמה החדשה שלך למטה.';

  @override
  String get passwordChangeNewPassword => 'סיסמה חדשה';

  @override
  String get passwordChangeConfirmPassword => 'אישור סיסמה חדשה';

  @override
  String get passwordChangeSubmit => 'שינוי סיסמה';

  @override
  String get passwordChangeSuccess => 'הסיסמה שונתה';

  @override
  String get passwordChangePasswordsDoNotMatch => 'הסיסמאות אינן תואמות';

  @override
  String get passwordChangeInvalidCode => 'קוד שגוי או שפג תוקפו';

  @override
  String get emailChangeTitle => 'שינוי אימייל';

  @override
  String get emailChangeIntroDescription =>
      'נשלח קודי אימות כדי לוודא את זהותך לפני שינוי כתובת הדוא\"ל שלך.';

  @override
  String get emailChangeStart => 'התחלה';

  @override
  String get emailChangeVerifyOriginalTitle => 'אמת את כתובת הדוא\"ל הנוכחית';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל הנוכחית שלך.';

  @override
  String get emailChangeNewEmailTitle => 'הזן אימייל חדש';

  @override
  String get emailChangeNewEmailDescription =>
      'הזן את כתובת הדוא\"ל החדשה שבה תרצה להשתמש.';

  @override
  String get emailChangeNewEmailLabel => 'אימייל חדש';

  @override
  String get emailChangeNewEmailSubmit => 'שלח קוד אימות';

  @override
  String get emailChangeVerifyNewTitle => 'אמת אימייל חדש';

  @override
  String get emailChangeVerifyNewDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל החדשה שלך.';

  @override
  String get emailChangeSuccess => 'האימייל שונה';

  @override
  String get emailChangeInvalidCode => 'קוד שגוי או שפג תוקפו';

  @override
  String get resend => 'שלח שוב';

  @override
  String resendCountdown(int seconds) {
    return 'שלח שוב ($seconds שניות)';
  }

  @override
  String get verificationCode => 'קוד אימות';

  @override
  String get verify => 'אימות';

  @override
  String get enable => 'הפעלה';

  @override
  String get disable => 'השבתה';

  @override
  String get delete => 'מחק';

  @override
  String get save => 'שמירה';

  @override
  String get securityTfaSectionTitle => 'אימות דו-שלבי';

  @override
  String get securityTfaSectionDescription => 'הוסף שכבת אבטחה נוספת לחשבונך';

  @override
  String get securityTfaAuthenticatorApp => 'אפליקציית אימות';

  @override
  String get securityTfaAuthenticatorEnabled => 'אימות דו-שלבי מופעל';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'השתמש באפליקציית אימות כדי ליצור קודים לאימות דו-שלבי';

  @override
  String get securityTfaBackupCodes => 'קודי גיבוי';

  @override
  String get securityTfaBackupCodesDescription =>
      'הצגה וניהול של קודי הגיבוי שלך לשחזור החשבון';

  @override
  String get securityTfaViewCodes => 'הצגת קודים';

  @override
  String get securityPasskeysSectionTitle => 'מפתחות גישה';

  @override
  String get securityPasskeysSectionDescription =>
      'השתמשו במפתחות גישה לכניסה ללא סיסמה ולאימות דו-שלבי';

  @override
  String get securityPasskeysRegistered => 'מפתחות גישה רשומים';

  @override
  String get securityPasskeysNone => 'לא נרשמו מפתחות גישה';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מפתחות כניסה',
      one: 'מפתח כניסה',
    );
    return '$count $_temp0 רשומים (מקסימום 10)';
  }

  @override
  String get securityPasskeysAdd => 'הוספת מפתח גישה';

  @override
  String securityPasskeysAdded(String date) {
    return 'נוסף: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'בשימוש אחרון: $date';
  }

  @override
  String get securityPasskeysRename => 'שנה שם';

  @override
  String get securityPasskeysDeleteTitle => 'מחיקת מפתח גישה';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'האם אתה בטוח שברצונך למחוק את מפתח הגישה \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'מתן שם למפתח גישה';

  @override
  String get securityPasskeyNameLabel => 'שם מפתח גישה';

  @override
  String get securityPasskeyNameHint => 'לדוגמה: YubiKey, iPhone, מחשב עבודה';

  @override
  String get securityClaimTitle => 'תכונות אבטחה';

  @override
  String get securityClaimDescription =>
      'תבע את החשבון שלך כדי לגשת לתכונות אבטחה כמו אימות דו-שלבי ומפתחות גישה.';

  @override
  String get securityVerifyEmailRequired =>
      'עליך לאמת את כתובת הדוא\"ל שלך לפני שתוכל להגדיר אימות דו-שלבי או מפתחות גישה.';

  @override
  String get totpEnableTitle => 'הגדרת אפליקציית אימות';

  @override
  String get totpEnableDescription =>
      'סרוק את קוד ה-QR באמצעות אפליקציית האימות שלך כדי ליצור קודים לאימות דו-שלבי.';

  @override
  String get totpEnableCodeLabel => 'קוד';

  @override
  String get totpEnableCodeHint =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך';

  @override
  String get totpEnableSuccess => 'אימות דו-שלבי הופעל';

  @override
  String get totpDisableTitle => 'הסרת אפליקציית אימות';

  @override
  String get totpDisableDescription =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך כדי לבטל את האימות הדו-שלבי.';

  @override
  String get totpDisableSuccess => 'אימות דו-שלבי הושבת';

  @override
  String get backupCodesTitle => 'קודי גיבוי';

  @override
  String get backupCodesWarning =>
      'אם תאבד גישה לאפליקציית האימות שלך ולא יהיו לך הקודים האלה, תינעל לצמיתות מחוץ לחשבונך. הורד או העתק אותם כעת ואחסן אותם במקום בטוח.';

  @override
  String get backupCodesCopy => 'העתקה';

  @override
  String get backupCodesCopied => 'קודי הגיבוי הועתקו ללוח';

  @override
  String get backupCodesAcknowledge =>
      'הורדתי או העתקתי את קודי הגיבוי שלי ושמרתי אותם במקום בטוח.';

  @override
  String get backupCodesDone => 'בוצע';

  @override
  String get dangerZoneSectionTitle => 'אזור מסוכן';

  @override
  String get dangerZoneSectionDescription => 'פעולות בלתי הפיכות והרסניות';

  @override
  String get dangerZoneDisableTitle => 'השבתת חשבון';

  @override
  String get dangerZoneDisableDescription =>
      'השבתה זמנית של החשבון. תוכל/י להפעיל אותו מחדש מאוחר יותר על ידי התחברות.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'מחיקת החשבון והנתונים האישיים שלך. אפשר למחוק גם את ההודעות שלך.';

  @override
  String get dangerZoneDeleteIntro =>
      'החשבון, הפרופיל והנתונים האישיים שלך נמחקים. הודעות שלא תמחק נשארות במקום שבו שלחת אותן, בלי השם או הפרופיל שלך.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'למחוק גם את ההודעות שלי';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'מוחק כל הודעה ששלחת בהודעות פרטיות, בצ\'אטים קבוצתיים ובקהילות, יחד עם החשבון שלך.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'כדי לשמור עותק של הנתונים שלך, בקש קודם ייצוא ב$privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'מחיקה בעוד 14 ימים';

  @override
  String get dangerZoneDeleteLaterHint =>
      'אפשר לבטל על ידי התחברות במהלך 14 הימים.';

  @override
  String get dangerZoneDeleteSchedule => 'תזמון מחיקה';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'החשבון שלך יימחק בתום תקופת ההמתנה של המופע הזה. התחברות לפני כן מבטלת את המחיקה.';

  @override
  String get dangerZoneDeleteNow => 'מחיקה עכשיו';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'למחוק את החשבון שלך עכשיו?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'החשבון שלך יימחק מיד ולא ניתן יהיה לשחזר אותו.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'המנוי שלך ל-Plutonium מחויב על ידי Apple. מחיקת החשבון לא מבטלת אותו, לכן בטל אותו קודם ב-App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'המנוי שלך ל-Plutonium מחויב על ידי Google Play. מחיקת החשבון לא מבטלת אותו, לכן בטל אותו קודם ב-Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'השבתת החשבון שלך תנתק אותך מכל הפעלות. תוכל להפעיל מחדש את החשבון שלך בכל עת על ידי כניסה מחדש.';

  @override
  String get dangerZoneDeleteTitle => 'מחיקת חשבון';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'לא ניתן למחוק את החשבון';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'אתה הבעלים של הקהילות האלה. מחק כל אחת מהן, או העבר אותה לחבר אחר, לפני שתמחק את החשבון שלך.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'הקש על קהילה כדי לפתוח את ההגדרות שלה. \"מחיקת קהילה\" נמצא בתחתית. כדי להעביר אותה, פתח את \"חברים\", הקש על חבר, הקש על שלוש הנקודות בפרופיל שלו ובחר \"העברת בעלות\".';

  @override
  String get claimAccountTitle => 'תבע את החשבון שלך';

  @override
  String get claimAccountDescription =>
      'תבע את החשבון שלך על ידי הוספת אימייל וסיסמה. נשלח קוד אימות כדי לאשר את האימייל שלך לפני השלמת התהליך.';

  @override
  String get claimAccountEmailLabel => 'אימייל';

  @override
  String get claimAccountPasswordLabel => 'סיסמה';

  @override
  String get claimAccountSendCode => 'שלח קוד';

  @override
  String get claimAccountVerifyDescription =>
      'הזן את הקוד ששלחנו לאימייל שלך כדי לאמת אותו. הסיסמה שלך תוגדר לאחר אישור הקוד.';

  @override
  String get claimAccountSuccess => 'החשבון נתבע בהצלחה';

  @override
  String get genericError => 'אירעה שגיאה';

  @override
  String get networkErrorMessage => 'אירעה שגיאה. אנא נסה שוב.';

  @override
  String get invalidCode => 'קוד שגוי';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שנים',
      one: 'לפני שנה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count חודשים',
      one: 'לפני חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count ימים',
      one: 'לפני יום אחד',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שבועות',
      one: 'לפני שבוע',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count דקות',
      one: 'בעוד דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שעות',
      one: 'בעוד שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      one: 'יום אחד',
    );
    return 'בעוד $_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שבועות',
      one: 'בעוד שבוע',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count חודשים',
      one: 'בעוד חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שנים',
      one: 'בעוד שנה',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'ממש עכשיו';

  @override
  String get authorizedAppsTitle => 'אפליקציות מורשות';

  @override
  String authorizedAppsDescription(String productName) {
    return 'האפליקציות הבאות קיבלו גישה לחשבון ה-$productName שלך.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'אין אפליקציות מורשות';

  @override
  String get authorizedAppsEmptyDescription =>
      'לא אישרת לאף אפליקציה לגשת לחשבון שלך.';

  @override
  String get authorizedAppsLoadError => 'טעינת האפליקציות המורשות נכשלה';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'אושר בתאריך $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'ההרשאות שהוענקו';

  @override
  String get authorizedAppsRevoke => 'ביטול';

  @override
  String get authorizedAppsRevokeTitle => 'בטל גישת אפליקציה';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'האם אתה בטוח שברצונך לבטל את הגישה עבור $appName? יישום זה לא יוכל יותר לגשת לחשבונך.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'גישה לפרטי הפרופיל הבסיסיים שלך (שם משתמש, תמונת פרופיל וכו׳)';

  @override
  String get authorizedAppsScopeEmail => 'הצגת כתובת האימייל שלך';

  @override
  String get authorizedAppsScopeGuilds => 'הצגת הקהילות שבהן אתה חבר';

  @override
  String get authorizedAppsScopeConnections => 'הצגת החשבונות המחוברים שלך';

  @override
  String get authorizedAppsScopeBot => 'הוספת בוט לקהילה עם ההרשאות המבוקשות';

  @override
  String get authorizedAppsScopeAdmin => 'גישה לנקודות קצה ניהוליות';

  @override
  String get applicationsTitle => 'אפליקציות';

  @override
  String get applicationsCreate => 'יצירת אפליקציה';

  @override
  String get applicationsCreateSubmit => 'יצירה';

  @override
  String get applicationsCreateClaimTooltip =>
      'תבע את החשבון שלך כדי ליצור אפליקציות.';

  @override
  String applicationsDocsLink(String domain) {
    return 'קרא את התיעוד ($domain)';
  }

  @override
  String get applicationsLoadError => 'לא ניתן לטעון אפליקציות';

  @override
  String get applicationsLoadErrorDescription => 'בדוק את החיבור ונסה שוב.';

  @override
  String get applicationsEmptyTitle => 'אין עדיין אפליקציות';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'כדי להתחיל, צור את האפליקציה הראשונה שלך ב-$apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'נוצר ב-$date';
  }

  @override
  String get applicationsName => 'שם האפליקציה';

  @override
  String get applicationsNameHint => 'האפליקציה שלי';

  @override
  String get applicationsNameRequired => 'שם האפליקציה נדרש';

  @override
  String get applicationsBackToList => 'חזרה לרשימה';

  @override
  String get applicationsDetailLoadError => 'לא ניתן לטעון את האפליקציה הזו';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'נסה שוב או חזור לרשימת האפליקציות.';

  @override
  String get applicationsId => 'מזהה אפליקציה';

  @override
  String get applicationsCopyId => 'העתקת מזהה';

  @override
  String get applicationsSecretsTitle => 'סודות ואסימונים';

  @override
  String get applicationsSecretsDescription =>
      'שמור עליהם במקום בטוח. יצירה מחדש תשבור אינטגרציות קיימות.';

  @override
  String get applicationsClientSecret => 'סוד לקוח';

  @override
  String get applicationsBotToken => 'אסימון בוט';

  @override
  String get applicationsRegenerate => 'יצירה מחדש';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'ליצור מחדש את סוד הלקוח?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'ליצור מחדש את אסימון הבוט?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'יצירה מחדש תבטל את התוקף של הסוד הנוכחי. יש לעדכן כל קוד שמשתמש בערך הישן.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'יצירה מחדש תבטל את התוקף של האסימון הנוכחי. יש לעדכן כל קוד שמשתמש בערך הישן.';

  @override
  String get applicationsClientSecretRegenerated =>
      'סוד הלקוח נוצר מחדש. עדכן כל קוד שמשתמש בסוד הישן.';

  @override
  String get applicationsBotTokenRegenerated =>
      'אסימון הבוט נוצר מחדש. יש לעדכן כל קוד שמשתמש באסימון הישן.';

  @override
  String get applicationsRegenerateFailed => 'לא ניתן היה ליצור מחדש את הסוד';

  @override
  String get applicationsInfoTitle => 'פרטי אפליקציה';

  @override
  String get applicationsInfoDescription =>
      'הגדרות בסיסיות וכתובות URL מותרות להפניה מחדש.';

  @override
  String get applicationsPublicBot => 'בוט ציבורי';

  @override
  String get applicationsPublicBotDescription =>
      'אפשר לכל אחד להזמין את הבוט הזה לקהילות שלו.';

  @override
  String get applicationsRequireCodeGrant => 'דרושה הענקת קוד OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'דורש URI להפניה מחדש וקוד הרשאה בעת הזמנת בוט זה.';

  @override
  String get applicationsRedirectUris => 'כתובות URI להפניה מחדש';

  @override
  String get applicationsAddRedirect => 'הוספת הפניה מחדש';

  @override
  String get applicationsDeleteRedirect => 'מחיקת כתובת URI להפניה מחדש';

  @override
  String get applicationsBotProfileTitle => 'פרופיל בוט';

  @override
  String get applicationsBotProfileDescription =>
      'תמונת פרופיל, תגית ופרטי פרופיל מורחבים עבור הבוט שלך.';

  @override
  String get applicationsBotAvatar => 'תמונת פרופיל של בוט';

  @override
  String get applicationsUsernameRequired => 'שם משתמש נדרש';

  @override
  String get applicationsUsernameTooLong =>
      'שם המשתמש יכול להכיל 32 תווים לכל היותר';

  @override
  String get applicationsUsernameInvalid =>
      'שם המשתמש יכול להכיל אותיות, מספרים וקו תחתון בלבד';

  @override
  String get applicationsBotUsername => 'שם משתמש של בוט';

  @override
  String get applicationsDiscriminator => 'מזהה';

  @override
  String get applicationsBotBio => 'אודות הבוט';

  @override
  String get applicationsBotBioHint => 'בוט מועיל שעושה דברים מדהימים!';

  @override
  String get applicationsNoBotBanner => 'אין באנר לבוט';

  @override
  String get applicationsFriendlyBot => 'בוט ידידותי';

  @override
  String get applicationsFriendlyBotDescription =>
      'אפשר למשתמשים לשלוח לבוט הזה בקשות חברות לאישור ידני.';

  @override
  String get applicationsManualFriendApproval => 'דרוש אישור ידני לבקשות חברות';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'בקשות חברות לבוט זה דורשות אישור ידני.';

  @override
  String get applicationsOauthBuilderTitle => 'כלי ליצירת כתובות OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'בנה כתובת URL לאישור עם הרשאות והיקפים.';

  @override
  String get applicationsScopes => 'הרשאות';

  @override
  String get applicationsRedirectUri => 'כתובת URI להפניה מחדש';

  @override
  String get applicationsSelectRedirectUri => 'בחר כתובת URI להפניה מחדש';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'כתובת ה-URI להפניה מחדש נחוצה כי בוט זה דורש הרשאת קוד OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'כתובת ה-URI להפניה מחדש נדרשת כשלא משתמשים רק בהיקף הבוט.';

  @override
  String get applicationsBotPermissions => 'הרשאות בוט';

  @override
  String get applicationsAuthorizeUrl => 'כתובת URL לאישור';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'בחירת הרשאות (וכתובת URI להפניה מחדש אם נדרש)';

  @override
  String get applicationsCopyAuthorizeUrl => 'העתק כתובת אתר לאישור';

  @override
  String get applicationsCopiedUrl => 'כתובת ה-URL הועתקה ללוח הגזירים';

  @override
  String get applicationsDangerTitle => 'אזור מסוכן';

  @override
  String get applicationsDangerSubtitle =>
      'לא ניתן לבטל פעולה זו. הסרת האפליקציה תמחק גם את הבוט שלה.';

  @override
  String get applicationsDangerHelper =>
      'לאחר המחיקה, האפליקציה ופרטי הגישה שלה יוסרו לצמיתות.';

  @override
  String get applicationsDelete => 'מחיקת אפליקציה';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'האם אתה בטוח שברצונך למחוק את $name? לא ניתן לבטל פעולה זו. כל הנתונים המשויכים, כולל משתמש הבוט, יימחקו לצמיתות.';
  }

  @override
  String get applicationsDeleteFailed => 'לא ניתן היה למחוק את האפליקציה';

  @override
  String get applicationsUpdated => 'האפליקציה עודכנה בהצלחה';

  @override
  String get applicationsNoChanges => 'אין שינויים לשמירה';

  @override
  String get applicationsSearchBots => 'אפליקציות ובוטים';

  @override
  String get applicationsSearchBotsDescription =>
      'יצירה וניהול של אפליקציות ובוטים עבור החשבון שלך';

  @override
  String get applicationsSearchInfoDescription =>
      'עריכת פרטי האפליקציה הבסיסיים וכתובות ה-URI להפניה מחדש';

  @override
  String get applicationsSearchBotProfileDescription =>
      'עריכת אווטאר הבוט, התגית, הביוגרפיה, הבאנר והתנהגות בקשות החברות';

  @override
  String get applicationsSearchOauthDescription =>
      'בניית כתובת URL לאישור עם היקפים, הפניות מחדש והרשאות בוט';

  @override
  String get applicationsSearchSecretsDescription =>
      'הצגה ויצירה מחדש של סודות לקוח ואסימוני בוט';

  @override
  String get applicationsSearchBotsKeyword => 'בוטים';

  @override
  String get applicationsSearchDocumentation => 'תיעוד';

  @override
  String get blockedUsersTitle => 'משתמשים חסומים';

  @override
  String get blockedUsersDescription =>
      'משתמשים חסומים לא יכולים לשלוח לך בקשות חברות או הודעות ישירות.';

  @override
  String get blockedUsersEmptyTitle => 'אין משתמשים חסומים';

  @override
  String get blockedUsersEmptyDescription => 'עוד לא חסמת אף אחד.';

  @override
  String get blockedUsersLoadError => 'נכשל טעינת משתמשים חסומים';

  @override
  String get blockedUsersUnblock => 'בטל חסימה';

  @override
  String get blockedUsersUnblockTitle => 'בטל חסימת משתמש';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'האם אתה בטוח שברצונך לבטל חסימה של $username?';
  }

  @override
  String get blockedUsersCopyTag => 'העתקת שם משתמש';

  @override
  String get blockedUsersCopyId => 'העתקת מזהה משתמש';

  @override
  String get userProfileLoadError => 'לא ניתן לטעון את הפרופיל';

  @override
  String get userProfileLoading => 'טוען פרופיל';

  @override
  String get userProfileRetry => 'נסה שוב';

  @override
  String get userProfileMessage => 'הודעה';

  @override
  String get userProfileVoiceCall => 'שיחה קולית';

  @override
  String get userProfileVideoCall => 'שיחת וידאו';

  @override
  String get userProfileEditProfile => 'עריכת פרופיל';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'צוות $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'צוות הקהילה של $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'שותף של $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'צייד באגים של $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'מנוי ל-$premiumProductFullName מאז $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary של $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionary מאז $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'מזהה Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'חברים משותפים ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'קהילות משותפות ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'חברים משותפים';

  @override
  String get userProfileMutualCommunitiesTitle => 'קהילות משותפות';

  @override
  String get userProfileNoMutualFriends => 'לא נמצאו חברים משותפים.';

  @override
  String get userProfileNoMutualCommunities => 'לא נמצאו קהילות משותפות.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'כינוי: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'פתח צ\'אט';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'חסמת את $username. לא תוכל לשלוח הודעות אלא אם תבטל את החסימה.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'בטל חסימה';

  @override
  String get userProfileOpenDm => 'פתח צ\'אט';

  @override
  String get userProfileNoteTitle => 'הערה';

  @override
  String get userProfileNoteVisibility => '(גלוי לך בלבד)';

  @override
  String get userProfileNoteSave => 'שמירה';

  @override
  String get userProfileNoteDelete => 'מחק';

  @override
  String get userProfileMemberSince => 'חבר מאז';

  @override
  String get userProfileAboutMe => 'אודותיי';

  @override
  String get userProfileRoles => 'תפקידים';

  @override
  String get memberRoleAdd => 'הוספת תפקיד';

  @override
  String memberRoleRemove(String roleName) {
    return 'הסר את התפקיד $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'למשתמש זה אין תפקידים בקהילה זו.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'אין עדיין תפקידים. הוסף תפקידים ב$rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'אין תפקידים זמינים';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'בקהילה זו אין כרגע תפקידים להקצאה, אך ניתן ליצור תפקיד חדש ב- $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'הגדרות קהילה';

  @override
  String get guildSettingsRolesTab => 'תפקידים';

  @override
  String get memberRolesConfirmOk => 'אישור';

  @override
  String get userProfileLocalTime => 'שעה מקומית';

  @override
  String get profileLocalTimeSettingsTitle => 'שעה מקומית בפרופיל';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'הגדר את אזור הזמן שלך פעם אחת כדי ש-$productName יוכל לעדכן את ההפרש שלך מ-UTC כששעון הקיץ משתנה. אנשים אחרים יכולים לראות רק את ההפרש שלך מ-UTC, ולא את מזהה אזור הזמן המדויק שלך.';
  }

  @override
  String get profileLocalTimeEditButton => 'עריכת השעה המקומית בפרופיל';

  @override
  String get profileLocalTimeTimezoneLabel => 'אזור זמן';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'בחר את אזור הזמן שבו משתמש $productName כדי לחשב את ההפרש שלך מ-UTC עבור השעה המקומית בפרופיל שלך.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'חיפוש אזורי זמן';

  @override
  String get profileLocalTimeNotSet => 'לא מוגדר';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'אנשים אחרים יכולים לראות רק את ההפרש הנוכחי שלך מ-UTC כאשר תבחר לשתף את השעה המקומית בפרופיל שלך. הם לא יראו את מזהה אזור הזמן המדויק שלך, כגון $timezoneIdentifierExample. $productName שומר את המזהה הזה רק כדי שההפרש יוכל להתעדכן באופן אוטומטי כאשר שעון הקיץ משתנה.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'כולם';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'אפשר לכל מי שיכול לצפות בפרופיל המלא שלך לראות את השעה המקומית שלך';

  @override
  String get profileLocalTimePrivacyFriends => 'חברים';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'אפשר לחברים שלך לראות את השעה המקומית בפרופיל שלך';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'חברי קהילה';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'אפשר לחברים מקהילות שבהן אתה חבר לראות את השעה המקומית בפרופיל שלך';

  @override
  String get userProfileSameTimeAsYou => 'אותה שעה כמוך';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration לפניך';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration אחריך';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: 'שעה אחת',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: 'דקה אחת',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'העתקת שם משתמש';

  @override
  String get userProfileCopyUserId => 'העתקת מזהה משתמש';

  @override
  String get userProfileViewMainProfile => 'הצג פרופיל ראשי';

  @override
  String get userProfileViewCommunityProfile => 'הצגת פרופיל קהילה';

  @override
  String get userProfileBlockUser => 'חסימת משתמש';

  @override
  String get userProfileUnblockUser => 'בטל חסימת משתמש';

  @override
  String get userProfileRemoveFriend => 'הסר חבר';

  @override
  String get userProfileBlockConfirmTitle => 'חסימת משתמש';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לחסום את $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'בטל חסימת משתמש';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לבטל את החסימה של $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'הסר חבר';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username מחבריך?';
  }

  @override
  String get userProfileFailedSaveNote => 'נכשל בשמירת ההערה';

  @override
  String get userProfileChangeNickname => 'שינוי כינוי';

  @override
  String get userProfileKick => 'הוצאה';

  @override
  String get userProfileBan => 'חסימה';

  @override
  String get userProfileTimeout => 'הטלת פסק זמן';

  @override
  String get userProfileRemoveTimeout => 'הסר פסק זמן';

  @override
  String get userProfileTransferOwnership => 'העברת בעלות';

  @override
  String get userProfileReportMessage => 'דיווח על הודעה';

  @override
  String get userProfileReportUserProfile => 'דיווח על פרופיל';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'להעיף את $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username? הוא יוכל להצטרף מחדש עם הזמנה חדשה.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'הסרת השהייה?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'הסרת ההשעיה תאפשר ל-$username לשלוח הודעות, להגיב ולהצטרף לערוצי קול שוב.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'העברת בעלות?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'העברת הבעלות על קהילה זו אל $username? פעולה זו אינה הפיכה ותאבד את כל הרשאות הבעלים.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'חסום את $username';
  }

  @override
  String get userProfileBanDurationLabel => 'משך חסימה';

  @override
  String get userProfileBanCustomSecondsLabel => 'משך מותאם אישית (שניות)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'כל ערך בין $min ל-$max שניות';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'מחיקת היסטוריית הודעות';

  @override
  String get userProfileBanDeleteNone => 'אל תמחק כלום';

  @override
  String get userProfileBanDelete24h => '24 השעות האחרונות';

  @override
  String get userProfileBanDelete7d => '7 הימים האחרונים';

  @override
  String get userProfileBanReasonLabel => 'סיבה (אופציונלי)';

  @override
  String get userProfileBanReasonHint => 'הזן סיבה לחסימה';

  @override
  String get userProfileBanSubmit => 'חסימת חבר';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'השבתה זמנית של $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'משך פסק הזמן';

  @override
  String get userProfileTimeoutSubmit => 'הוצאת חבר מהשיחה';

  @override
  String get userProfileNicknameLabel => 'כינוי';

  @override
  String get userProfileNicknameHint => 'הזן כינוי';

  @override
  String get userProfileNicknameSave => 'שמירה';

  @override
  String userProfileKickSuccess(String username) {
    return 'הוצאת את $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'חסמת את $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'הוצאת את $username מחוץ לשיחה';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'הוסר ההשעיה מ-$username';
  }

  @override
  String get userProfileNicknameSuccess => 'הכינוי עודכן';

  @override
  String get userProfileTransferSuccess => 'הבעלות הועברה';

  @override
  String get durationPermanent => 'לצמיתות';

  @override
  String get duration60Seconds => '60 שניות';

  @override
  String get duration5Minutes => '5 דקות';

  @override
  String get duration10Minutes => '10 דקות';

  @override
  String get duration1Hour => 'שעה אחת';

  @override
  String get duration12Hours => '12 שעות';

  @override
  String get duration1Day => 'יום אחד';

  @override
  String get duration3Days => '3 ימים';

  @override
  String get duration5Days => '5 ימים';

  @override
  String get duration1Week => 'שבוע אחד';

  @override
  String get duration2Weeks => 'שבועיים';

  @override
  String get duration1Month => 'חודש אחד';

  @override
  String get durationCustom => 'מותאם אישית…';

  @override
  String typingIndicatorOne(String name) {
    return '$name מקליד/ה...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 וגם $name2 מקלידים...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 ו-$name3 מקלידים...';
  }

  @override
  String get typingIndicatorMultiple => 'כמה אנשים מקלידים...';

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
  String get typingIndicatorHandful => 'קומץ לוחמי מקלדת מתאספים...';

  @override
  String get typingIndicatorSymphony => 'מקלדת רועשת בפעולה...';

  @override
  String get typingIndicatorFiesta => 'מסיבת הקלדה מטורפת פה';

  @override
  String get typingIndicatorApocalypse => 'וואו, כולם מקלידים בבת אחת';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'כיף שאתה כאן, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'ברוך הבא, $username! תרגיש בבית.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'שלום, $username! כיף שבאת.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'היי, $username! קפוץ פנימה מתי שתרצה.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'היי $username, כיף לראות אותך כאן!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'היי, $username! מקווים שתיהנה מהשהות שלך.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'היי, $username, ברוך הבא!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'כיף שהצטרפת, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'ברוך הבא פנימה, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'ברוך הבא, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'ברוך הבא, $username! שמחים שאתה כאן.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'ברוך הבא, $username! מקווים שתיהנה כאן.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'ברוך הבא, $username! השיחה הבאה שלך מתחילה כאן.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'ברוך הבא, $username. אנחנו שמחים שהצטרפת אלינו.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'כיף לראות אותך, $username! ברוך הבא.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'היי, $username! כיף שבאת.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'הגעת, $username! בוא נתחיל.';
  }

  @override
  String get relativeTimeShortNow => 'עכשיו';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      one: 'דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שעות',
      one: 'שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      one: 'יום 1',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חודשים',
      one: 'חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שנים',
      one: 'שנה',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'המכשירים שלי';

  @override
  String get linkedDevicesDescription =>
      'הצג את כל המכשירים המחוברים כעת לחשבונך. בטל כל הפעלה שאינך מזהה.';

  @override
  String get linkedDevicesCurrentDevice => 'המכשיר הנוכחי';

  @override
  String get linkedDevicesOtherDevices => 'מכשירים אחרים';

  @override
  String get linkedDevicesEnterSelection => 'כניסה למצב בחירה';

  @override
  String get linkedDevicesExitSelection => 'יציאה ממצב בחירה';

  @override
  String get linkedDevicesSelectAll => 'בחר הכל';

  @override
  String get linkedDevicesClearSelection => 'נקה בחירה';

  @override
  String get linkedDevicesRevokeTooltip => 'ביטול הרשאת מכשיר';

  @override
  String get linkedDevicesSignOutAll => 'התנתקות מכל המכשירים האחרים';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התנתק מ- $count מכשירים',
      one: 'התנתק ממכשיר 1',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התנתק מ- $count מכשירים',
      one: 'התנתק ממכשיר 1',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => 'התנתקות מכל המכשירים האחרים';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'פעולה זו תנתק את המכשירים הנבחרים מהחשבון שלך. תצטרך להתחבר שוב במכשירים אלו.',
      one:
          'פעולה זו תנתק את המכשיר הנבחר מהחשבון שלך. תצטרך להתחבר שוב במכשיר זה.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'פעולה זו תנתק את המכשירים שנבחרו מהחשבון שלך. תצטרך להתחבר מחדש במכשירים אלה.';

  @override
  String get linkedDevicesSignOutConfirm => 'המשך';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'תצטרך להתחבר מחדש בכל המכשירים שבהם יצאת מהחשבון';

  @override
  String get linkedDevicesLoadErrorTitle => 'שגיאת רשת';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'אנחנו מתקשים להתחבר למרחב-זמן. אנא בדוק את החיבור שלך ונסה שוב.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התקנים בוטלו',
      one: 'התקן בוטל',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'לא הצלחנו להתנתק. נסה שוב.';

  @override
  String get linkedDevicesUnknownOs => 'מערכת הפעלה לא ידועה';

  @override
  String get linkedDevicesUnknownPlatform => 'פלטפורמה לא ידועה';

  @override
  String get linkedDevicesViewDetails => 'הצגת פרטים';

  @override
  String get linkedDevicesDetailsTitle => 'פרטי מכשיר';

  @override
  String get linkedDevicesDetailsDevice => 'מכשיר';

  @override
  String get linkedDevicesDetailsClient => 'לקוח';

  @override
  String get linkedDevicesDetailsLocation => 'מיקום';

  @override
  String get linkedDevicesDetailsIp => 'כתובת IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'שימוש אחרון';

  @override
  String get linkedDevicesCurrentSession => 'הסשן הנוכחי';

  @override
  String get linkedDevicesUnknown => 'לא ידוע';

  @override
  String get slowmodeStatusEnabled => 'מצב איטי מופעל';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'מצב איטי פעיל ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel, אך אתה פטור ממנו.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel. המתן לפני שליחת הודעה נוספת.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel עבור ערוץ זה.';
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
  String get channelNoSendPermissionHint => 'אינך יכול לשלוח הודעות בערוץ זה.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'הודעות מערכת מצוות $productName. לא ניתן להשיב כאן.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'שליחת הודעות מושהית זמנית בקהילה זו.';

  @override
  String get channelComposerBarrierTimedOut =>
      'קיבלת פסק זמן. שליחת הודעות, ריאקציות וקול מושהים עד שפסק הזמן יסתיים.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'עליך לתבוע את החשבון שלך כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'עליך לאמת את כתובת האימייל שלך כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'החשבון שלך חדש מדי כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'אינך חבר בקהילה זו מספיק זמן כדי לשלוח הודעות.';

  @override
  String get channelComposerBarrierVerifyEmail => 'אימות אימייל';

  @override
  String get accountLimitedNotice =>
      'שליחת ההודעות בחשבון שלך מושהית כרגע. באימייל שלך מחכה לך שלב קצר אחד כדי להמשיך.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'ה-SMS שלי לא הגיע';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'כתוב ל-$supportEmail ואדם מהצוות יבדוק את החשבון שלך. אפשר גם להשיב לאימייל ששלחנו לך.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'המדינה שבה אתה נמצא';

  @override
  String get messagingPausedHelpCopyDetails => 'העתקת פרטים';

  @override
  String get messagingPausedHelpEmailSupport => 'פנייה לתמיכה באימייל';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'מזהה חשבון: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'שם משתמש: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'החשבון נוצר: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'מדינה: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'הקבצים האלה גדולים מדי לשליחה יחד';

  @override
  String get chatAttachmentDropToUpload => 'גרור קבצים להעלאה';

  @override
  String get chatAttachmentDropToSend => 'גרור קבצים לשליחה עכשיו';

  @override
  String get voiceMessageTitle => 'הודעה קולית';

  @override
  String get voiceMessageHoldHint =>
      'החזק להקלטה. גרור לפח למחיקה, החלק למעלה לנעילה, או שחרר לשליחה.';

  @override
  String get voiceMessageDiscard => 'מחיקת ההודעה הקולית';

  @override
  String get voiceMessageSend => 'שלח הודעה קולית';

  @override
  String get voiceMessageMicPermissionDenied =>
      'לא ניתן להתחיל הקלטה. אשר גישה למיקרופון.';

  @override
  String get voiceMessageMicInUse =>
      'עזוב את שיחת הווידאו כדי להקליט הודעת קול.';

  @override
  String get voiceMessageRecordingFailed => 'ההקלטה נכשלה. יש לנסות שוב.';

  @override
  String get voiceMessageSendFailed =>
      'לא ניתן לשלוח הודעה קולית. יש לנסות שוב.';

  @override
  String get voiceMessagePlay => 'הפעל';

  @override
  String get voiceMessagePause => 'השהה';

  @override
  String get voiceMessageSeekForward => 'קדם';

  @override
  String get voiceMessageSeekBackward => 'חזור אחורה';

  @override
  String get chatAttachmentEditTitle => 'עריכת קובץ מצורף';

  @override
  String get chatAttachmentFilenameLabel => 'שם קובץ';

  @override
  String get chatAttachmentDescriptionLabel => 'תיאור';

  @override
  String get chatAttachmentDescriptionHint => 'טקסט חלופי (אופציונלי)';

  @override
  String get chatAttachmentSpoilerLabel => 'סמן כספוילר';

  @override
  String get chatAttachmentRemove => 'הסר קובץ מצורף';

  @override
  String get chatAttachmentDownload => 'הורדה';

  @override
  String get chatAttachmentDownloadedToast => 'נשמר בתמונות';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'לא ניתן היה להוריד את הקובץ המצורף';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'ל-$productName נדרשת גישה לספריית התמונות שלך כדי לשמור את הקובץ המצורף הזה.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'הקובץ המצורף פג תוקף';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הרחב ($count שורות)',
      one: 'הרחב ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כווץ ($count שורות)',
      one: 'כווץ ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצג ($count שורות)',
      one: 'הצג ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כווץ ($count שורות)',
      one: 'כווץ ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count שורות נותרו)',
      one: '... ($count שורה נותרה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count שורות נותרו)',
      one: '... ($count שורה נותרה)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'הצג קובץ מלא';

  @override
  String get chatTextualPreviewChangeLanguage => 'שינוי שפה';

  @override
  String get chatTextualPreviewSearchLanguage => 'חפש שפה…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'הדגשת תחביר';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'לא נמצאו תוצאות';

  @override
  String get chatTextualPreviewMoreOptions => 'אפשרויות נוספות';

  @override
  String get chatTextualPreviewWrapText => 'גלישת טקסט';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'הקובץ גדול מדי לצפייה מקדימה מוטבעת (מגבלה של $previewLimitKb ק\"ב).';
  }

  @override
  String get chatTextualPreviewLoadError => 'לא ניתן לטעון תצוגה מקדימה.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'טקסט רגיל';

  @override
  String get chatTextualPreviewCopy => 'העתקה';

  @override
  String get chatAttachmentSourceGallery => 'גלריה';

  @override
  String get chatAttachmentSourceCamera => 'מצלמה';

  @override
  String get chatAttachmentSourceBrowse => 'דפדוף בקבצים';

  @override
  String get chatAttachmentSpoiler => 'ספוילר';

  @override
  String get chatMediaSpoilerOverlayLabel => 'ספוילר';

  @override
  String get chatMediaSpoilerRevealLabel => 'הצג ספוילר';

  @override
  String get matureMediaRevealButton => 'הצג';

  @override
  String get matureMediaRevealLabel => 'חשיפת מדיה רגישה';

  @override
  String get matureMediaAppLockedLabel => 'מדיה רגישה מוסתרת ב-iPhone וב-iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'מדיה רגישה מוסתרת עבור החשבון שלך.';

  @override
  String get matureContentTitle => 'תוכן למבוגרים';

  @override
  String get matureCommunityTitle => 'קהילה למבוגרים בלבד';

  @override
  String get matureCategoryTitle => 'קטגוריית תוכן למבוגרים';

  @override
  String get matureChannelTitle => 'ערוץ למבוגרים בלבד';

  @override
  String get communityContentWarningTitle => 'אזהרת תוכן בקהילה';

  @override
  String get categoryContentWarningTitle => 'אזהרת תוכן בקטגוריה';

  @override
  String get channelContentWarningTitle => 'אזהרת תוכן בערוץ';

  @override
  String get defaultContentWarningBody => 'יש כאן תוכן רגיש.';

  @override
  String get matureCommunityBody =>
      'הקהילה הזו מסומנת כבעלת תוכן למבוגרים ועשויה להכיל חומר שאינו הולם עבור משתמשים מסוימים.';

  @override
  String get matureCategoryBody =>
      'קטגוריה זו מסומנת כבעלת תוכן למבוגרים ועשויה להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureChannelBody =>
      'הערוץ הזה מסומן כבעל תוכן למבוגרים ועשוי להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureVoiceChannelBody =>
      'ערוץ קולי זה מסומן כבעל תוכן למבוגרים ועשוי להכיל חומר שעלול להיות בלתי הולם עבור משתמשים מסוימים.';

  @override
  String get matureLinkChannelBody =>
      'ערוץ קישור זה מסומן ככולל תוכן למבוגרים ועשוי להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureCommunityUnavailableBody =>
      'קהילה זו למבוגרים אינה זמינה לחשבונך.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'קטגוריה זו למבוגרים אינה זמינה לחשבונך.';

  @override
  String get matureChannelUnavailableBody =>
      'ערוץ זה למבוגרים אינו זמין לחשבונך.';

  @override
  String get matureContentAppLockedBody =>
      'תוכן 18+ כבוי ב-iPhone וב-iPad. כדי לצפות כאן בקהילות ובערוצים שמסומנים 18+, פתח את Fluxer בדפדפן או במחשב, עבור אל \"פרטיות\" בהגדרות והפעל את \"אפשר תוכן 18+ ב-iPhone וב-iPad\".';

  @override
  String get matureMessageHiddenPreview => 'הודעה בערוץ 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer אינו זמין בחשבון הזה';

  @override
  String get ageRangeUnderMinimumBody =>
      'טווח הגילאים שמשותף על ידי ה-Apple Account שלך הוא מתחת ל-13. Fluxer מיועד רק לבני 13 ומעלה.';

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
  String get matureContentProceedButton => 'המשך';

  @override
  String get matureContentUnderstandButton => 'אני מבין/ה';

  @override
  String get matureContentOpenLinkButton => 'פתח קישור';

  @override
  String get sensitiveContentFriendDmLabel => 'הודעות פרטיות מחברים';

  @override
  String get sensitiveContentNonFriendDmLabel => 'הודעות פרטיות מאחרים';

  @override
  String get sensitiveContentGuildLabel => 'הודעות בערוצי קהילה';

  @override
  String get sensitiveContentFilterShow => 'הצגה';

  @override
  String get sensitiveContentFilterBlur => 'טשטוש';

  @override
  String get sensitiveContentFilterBlock => 'חסימה';

  @override
  String get sensitiveContentResetButton => 'איפוס';

  @override
  String get sensitiveContentSaveButton => 'שמירה';

  @override
  String get sensitiveContentAppLockedHint =>
      'כדי לבחור כאן \"הצגה\", פתח את Fluxer בדפדפן או במחשב, עבור אל \"פרטיות\" בהגדרות והפעל את \"אפשר תוכן 18+ ב-iPhone וב-iPad\".';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      one: 'קובץ אחד',
    );
    return 'מעלה $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'יפוג ב-$date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'פג תוקף בין $start ל- $end';
  }

  @override
  String get connectionsTitle => 'חיבורים';

  @override
  String connectionsDescription(String productName) {
    return 'קשרו חשבונות ודומיינים חיצוניים לפרופיל ה-$productName שלכם. חיבורים מאומתים יוצגו בפרופיל שלכם כדי שאחרים יוכלו לראות.';
  }

  @override
  String get connectionsEmptyTitle => 'אין חיבורים עדיין';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'קשרו את חשבון ה-Bluesky שלכם או אמת את בעלות הדומיין כדי להציג אותם בפרופיל שלכם.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'אמת בעלות על הדומיין כדי להציג אותו בפרופיל שלך.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'דומיין';

  @override
  String get connectionsAddBlueskyAriaLabel => 'הוסף חיבור ל-Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'הוספת חיבור דומיין';

  @override
  String get connectionEdit => 'עריכה';

  @override
  String get connectionRemove => 'הסר';

  @override
  String get connectionVerifiedLabel => 'החיבור אומת.';

  @override
  String get connectionUnverifiedLabel => 'החיבור הזה לא אומת.';

  @override
  String get connectionAddTitle => 'הוספת חיבור';

  @override
  String get connectionTypeLabel => 'סוג חיבור';

  @override
  String get connectionHandleLabel => 'כינוי';

  @override
  String get connectionDomainLabel => 'דומיין';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'חיבור זה כבר קיים אצלך.';

  @override
  String get connectionConnectBluesky => 'התחבר עם Bluesky';

  @override
  String get connectionContinue => 'המשך';

  @override
  String get connectionVerifyTitle => 'אימות חיבור';

  @override
  String get connectionVerifyInstructions =>
      'השתמשו ברשומה שלמטה כדי להוכיח בעלות על הדומיין.';

  @override
  String get connectionDnsRecordTitle => 'רשומת DNS TXT';

  @override
  String get connectionDnsHostLabel => 'מארח';

  @override
  String get connectionDnsValueLabel => 'ערך';

  @override
  String get connectionCopyHost => 'העתקת המארח';

  @override
  String get connectionCopyValue => 'העתקת הערך';

  @override
  String get connectionCopied => 'הועתק!';

  @override
  String get connectionTokenFileTitle => 'הגשת קובץ האסימון';

  @override
  String get connectionTokenFileDescription =>
      'הורד את **fluxer-verification** והצב אותו בתיקיית **.well-known** שלך כדי שנוכל לאמת את הדומיין.';

  @override
  String get connectionTokenFileDownload => 'הורד את fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'הקובץ מכיל את אסימון האימות שניגש אליו מ-**$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'שמור אימות Fluxer';

  @override
  String get connectionVerifyButton => 'אימות';

  @override
  String get connectionBack => 'חזרה';

  @override
  String get connectionEditTitle => 'עריכת חיבור';

  @override
  String get connectionEditDescription =>
      'בחר מי יכול לראות את החיבור הזה בפרופיל שלך.';

  @override
  String get connectionVisibilityEveryone => 'כולם';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'אפשר לכל אחד לראות את החיבור הזה בפרופיל שלך';

  @override
  String get connectionVisibilityFriends => 'חברים';

  @override
  String get connectionVisibilityFriendsDesc =>
      'אפשר לחברים שלך לראות את החיבור הזה';

  @override
  String get connectionVisibilityCommunityMembers => 'חברי קהילה';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'אפשר לחברים מקהילות שבהן אתה חבר לראות את החיבור הזה';

  @override
  String get connectionRemoveTitle => 'הסר חיבור';

  @override
  String get connectionRemoveDescription =>
      'האם אתה בטוח שברצונך להסיר חיבור זה? לא ניתן לבטל פעולה זו.';

  @override
  String get connectionRemoveConfirm => 'הסר';

  @override
  String get connectionsLoadError => 'נכשל טעינת החיבורים';

  @override
  String get connectionsReorderError => 'שגיאה בעדכון הסדר';

  @override
  String get connectionInitiateFailed =>
      'לא ניתן היה להתחיל את האימות. נסה שוב.';

  @override
  String get connectionVerifyFailed =>
      'לא ניתן היה לאמת. בדוק את רשומת ה-DNS שלך ונסה שוב.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'לא ניתן היה להתחיל את אימות ה-Bluesky.';

  @override
  String get connectionUpdateFailed => 'לא ניתן לעדכן את החיבור';

  @override
  String get connectionRemoveFailed => 'לא ניתן היה להסיר את החיבור';

  @override
  String get connectionTokenSavedToast => 'אימות Fluxer נשמר';

  @override
  String get connectionTokenSaveFailedToast => 'לא ניתן היה לשמור את הקובץ';

  @override
  String get connectionEnterHandle => 'הזן/י שם משתמש ב-Bluesky.';

  @override
  String get connectionEnterDomain => 'הזן דומיין.';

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
  String get lookAndFeelThemeSectionTitle => 'ערכת נושא';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'בחר בין מראה המערכת, כהה, פחם או בהיר.';

  @override
  String get lookAndFeelHdrSectionTitle => 'טווח דינמי רחב';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'שליטה על אופן הצגת תמונות HDR במסכים תומכי HDR.';

  @override
  String get lookAndFeelHdrFullName => 'טווח דינמי מלא';

  @override
  String get lookAndFeelHdrFullDescription =>
      'הצגת תמונות HDR בבהירות ובטווח צבעים מלאים.';

  @override
  String get lookAndFeelHdrStandardName => 'טווח רגיל';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'ממפה תמונות HDR לטווח רגיל ומפחית את בהירות השיא.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'מצב תצוגה בטווח דינמי רחב (HDR)';

  @override
  String get lookAndFeelThemeDark => 'ערכת נושא כהה';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ערכת נושא כהה (מדור קודם)';

  @override
  String get lookAndFeelThemeCoal => 'ערכת נושא פחם';

  @override
  String get lookAndFeelThemeLight => 'ערכת נושא בהירה';

  @override
  String get lookAndFeelThemeSystem => 'ערכת נושא של המערכת';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'סנכרן ערכת נושא בין מכשירים';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'כאשר מופעל, שינויי ערכות נושא יסונכרנו לכל המכשירים שלך. כאשר מושבת, מכשיר זה ישתמש בהגדרת ערכת הנושא שלו.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'ערכת נושא של המערכת משביתה באופן אוטומטי את הסנכרון כדי לעקוב אחר העדפות המערכת שלך במכשיר זה.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'לא הצלחנו לסנכרן את הערכה לחשבונך. נסה שוב.';

  @override
  String get lookAndFeelThemeColorsTitle => 'צבעי ערכת הנושא';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'התאמה אישית של צבעי ערכת הנושא במכשיר זה.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'עריכת $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'סנכרון עם סטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'שימוש בצבעים מסטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'כשהאפשרות מופעלת, שינויי צבעים מסטודיו העיצוב במחשב חלים גם במכשיר זה. כשהיא כבויה, המכשיר הזה שומר על הצבעים שלו.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'שליחת שינויי צבעים לסטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'כשהאפשרות מופעלת, צבעים שתשנה כאן יסונכרנו לסטודיו העיצוב במכשירים האחרים שלך. כשהיא כבויה, סטודיו העיצוב במחשב שומר על הצבעים שלו.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'שינויי צבעים מסטודיו העיצוב במחשב לא יחולו במכשיר זה.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'צבעים עיקריים';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'אם הגדרת טפט לצ\'אט, הצבע הזה לא יוצג.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'איפוס כל הצבעים עבור $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'לאפס את צבעי ערכת הנושא?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'פעולה זו מסירה את הצבעים המותאמים אישית שלך עבור $mode במכשיר זה.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'מותג וכפתורים';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'צ\'אט והודעות';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'סרגלי צד וניווט';

  @override
  String get lookAndFeelThemeColorsGroupText => 'טקסט';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'כותרות';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'סטטוס';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'הטמעות ואזכורים';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'הדגשות והתראות';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'משטחים ופקדים';

  @override
  String get lookAndFeelChatFontScalingTitle => 'קנה מידה של גופן הצ\'אט';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'התאם את גודל הגופן באזור הצ\'אט.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'גודל גופן בצ\'אט';

  @override
  String get lookAndFeelAppZoomTitle => 'רמת זום של האפליקציה';

  @override
  String get lookAndFeelAppZoomDescription => 'התאם את רמת הזום של האפליקציה.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'טפט צ\'אט';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'בחר רקע לצ\'אט. הוא יישאר במכשיר זה.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'הגדרה זו נשארת במכשיר זה';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'טפט הצ\'אט נשמר במכשיר זה בלבד ואינו מסונכרן למכשירים אחרים.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'ברירת מחדל';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'תמונה מותאמת אישית';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'שדה כוכבים';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'צבע $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'מעבר צבעים $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'עמעם טפט';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'לא ניתן להגדיר את התמונה הזו כטפט שלך.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'הודעות';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'בחר כיצד יוצגו ההודעות בערוצי הצ\'אט.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'רווח בין קבוצות הודעות';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'מצב תצוגת הודעות';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'נוח';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'פריסה מרווחת עם הפרדה ויזואלית ברורה בין ההודעות.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'צפוף';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'מציג את מרב ההודעות עם מרווח מינימלי.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'הסתר אווטרים של משתמשים';

  @override
  String get lookAndFeelInterfaceTitle => 'ממשק';

  @override
  String get lookAndFeelInterfaceDescription =>
      'התאמה אישית של רכיבי הממשק וההתנהגויות.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'מחווני הקלדה ברשימת הערוצים';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'בחר כיצד יופיעו מחווני הקלדה ברשימת הערוצים כאשר מישהו מקליד בערוץ.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'חיווי הקלדה + אווטרים';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'הצג חיווי הקלדה עם תמונות פרופיל של משתמשים ברשימת הערוצים';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'רק חיווי הקלדה';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'הצג רק את חיווי ההקלדה ללא אווטארים';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'מוסתר';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'אל תציג חיווי הקלדה ברשימת הערוצים';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'הצג הקלדה בערוץ שנבחר';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'כשהוא מושבת (ברירת מחדל), מחווני הקלדה לא יופיעו בערוץ שאתה צופה בו כרגע.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'כללי';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'רמזי מקלדת';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'קבע אם רמזי קיצורי מקלדת יופיעו בתוך הצעות.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => 'הסתר רמזי מקלדת בטיפים';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'כאשר מופעל, תגי קיצורי דרך מוסתרים בחלונות קופצים של טיפים.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'סרגל צד של קהילה';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'הגדר כיצד סרגל הצד של הקהילה מציג הודעות ישירות.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות אינן זמינות באופן זמני עקב תקלה בקבל הפלוקס.',
      one: 'קהילה אחת אינה זמינה באופן זמני עקב תקלה בקבל הפלוקס.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'הקהילה אינה זמינה באופן זמני';

  @override
  String get guildUnavailableDescription => 'משהו השתבש. אנחנו עובדים על זה.';

  @override
  String get guildNotFoundTitle => 'זו לא הקהילה שחיפשת.';

  @override
  String get guildNotFoundDescription =>
      'ייתכן שהקהילה שחיפשת נמחקה או שאין לך גישה אליה.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName נגישה כרגע רק לחברי צוות של $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'לא זמין באופן זמני';

  @override
  String get lookAndFeelCollapseDMsLabel => 'כווץ הודעות ישירות לתיקיה';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'כאשר מופעל, הודעות ישירות שלא נקראו בסרגל הצד של השרת מתקפלות לתיקייה בכפתור ה-$productName. לחץ על כפתור ה-$productName כשאתה בדף ההודעות הישירות כדי לפתוח או לקפל את התיקייה.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'פתיחת קהילות בערוץ האחרון שלך';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'הקשה על קהילה מעבירה אותך ישירות לערוץ האחרון שצפית בו שם. החלק ימינה כדי לראות את רשימת הערוצים שלה.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'רשימת ערוצים';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'שליטה על התנהגות מחוון ההודעות שלא נקראו בערוצים מושתקים ברשימות ערוצים.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'הצגת חיווי הודעות שלא נקראו בערוצים מושתקים';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'כאשר מופעל, ערוצים מושתקים יציגו מחוון קריאה שלא נקראה בצד שמאל. אזכורים עדיין יופיעו ללא קשר להגדרה זו.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'פעילים כעת';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'נהל כיצד \"פעיל כעת\" מוצג באפליקציה.';

  @override
  String get lookAndFeelShowActiveNowLabel => 'הצג \"פעיל עכשיו\" במסך הבית';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'הצג \"פעיל עכשיו\" במסך הבית כדי לראות חברים פעילים בשיחות קוליות. תראה תצוגה מקדימה, את ההקשר של הערוץ, מי כבר שם, ודרך מהירה להצטרף.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'נהלו את הנראות של המועדפים בכל האפליקציה.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'כאשר מופעל, תוכל לסמן ערוצים כמועדפים והם יופיעו בקטע המועדפים. כאשר מושבת, כל רכיבי הממשק הקשורים למועדפים (לחצנים, פריטי תפריט) יוסתרו. המועדפים הקיימים שלך יישמרו.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'כוכב ערוצים מכותרת הצ\'אט כדי לשמור אותם כאן.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'המרחב האישי שלך לגישה מהירה לערוצים, לצ\'אטים פרטיים ולקבוצות שאתה אוהב. לחץ על הכוכב בכל ערוץ כדי להוסיף אותו לכאן.';

  @override
  String get favoritesWelcomeTip => 'לא בשבילך? כבה את זה מתי שתרצה.';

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
  String get favoritesCreateCategory => 'יצירת קטגוריה';

  @override
  String get favoritesCategoryNameLabel => 'שם הקטגוריה';

  @override
  String get favoritesHideMutedChannels => 'הסתר ערוצים מושתקים';

  @override
  String get favoritesShowMutedChannels => 'הצגת ערוצים מושתקים';

  @override
  String get favoritesSetNickname => 'הגדר כינוי';

  @override
  String get favoritesNicknameLabel => 'כינוי';

  @override
  String get favoritesSaveNickname => 'שמור כינוי';

  @override
  String get favoritesMoveToCategory => 'העברה לקטגוריה';

  @override
  String get favoritesUncategorized => 'ללא קטגוריה';

  @override
  String get favoritesOtherCategory => 'אחר';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'זה יסתיר את כל רכיבי הממשק הקשורים למועדפים, כולל כפתורים ופריטי תפריט. המועדפים הקיימים שלך יישמרו וניתן יהיה להפעיל אותם מחדש בכל עת מתוך הגדרות > מתקדם > מראה.';

  @override
  String get favoritesDirectMessageSubtitle => 'הודעה פרטית';

  @override
  String get messagesMediaDisplayGroupTitle => 'תצוגה';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'שליטה על אופן הצגת הודעות, מדיה ותוכן אחר.';

  @override
  String get messagesMediaMediaGroupTitle => 'מדיה';

  @override
  String get messagesMediaMediaGroupDescription =>
      'התאם אישית העדפות גודל מדיה וכפתורים.';

  @override
  String get messagesMediaInputGroupTitle => 'קלט';

  @override
  String get messagesMediaInputGroupDescription =>
      'התאם אישית את הגדרות קלט ההודעות.';

  @override
  String get messagesMediaSidebarGroupTitle => 'סרגל צד';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'הגדר כיצד יוצג סרגל הצד של הקהילה.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'להסתיר ערוצים מושתקים כברירת מחדל';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'הסתר ערוצים מושתקים בסרגל הצד באופן אוטומטי כשאתה מצטרף לקהילות חדשות';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'להסתיר ערוצים מושתקים כברירת מחדל?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'קהילות חדשות שתצטרף אליהן יסתירו אוטומטית ערוצים מושתקים. האם תרצה להחיל הגדרה זו גם על כל הקהילות הקיימות שלך?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'להפסיק להסתיר ערוצים מושתקים כברירת מחדל?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'ערוצים מושתקים בקהילות חדשות שאליהן תצטרף לא יוסתרו יותר באופן אוטומטי. האם ברצונך להציג ערוצים מושתקים גם בכל הקהילות הקיימות שלך?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'החל על כל הקהילות';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'הצג בכל הקהילות';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'קהילות חדשות בלבד';

  @override
  String get messagesMediaDisplaySectionTitle => 'הצגת מדיה';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'נהל כיצד תמונות, סרטונים ומדיה אחרת מוצגים. כל המדיה עוברת שינוי גודל והמרה. קבצים גדולים במיוחד שלא ניתן לדחוס לתצוגה מקדימה לא יוטמעו ללא קשר להגדרות אלו.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => 'כשמפורסם כקישורים בצ\'אט';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'כאשר מועלה ישירות ל-$productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'תצוגה מקדימה של קישורים';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'קבע כיצד תצוגמות מקדימות של קישורי אתרים יוצגו בצ\'אט';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'הצג הטמעות ותצוגה מקדימה של קישורי אתרים';

  @override
  String get messagesMediaReactionsSectionTitle => 'ריאקציות';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'הגדר תגובות אימוג\'י להודעות';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'הצגת ריאקציות אימוג\'י בהודעות';

  @override
  String get messagesMediaSpoilersSectionTitle => 'תוכן ספוילר';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'שליטה כיצד תוכן מוסתר מוצג';

  @override
  String get messagesMediaSpoilersRadioLabel => 'הצג תוכן מוסתר';

  @override
  String get messagesMediaSpoilersOnClickName => 'בלחיצה';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'הצג תוכן ספוילר בלחיצה';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'בערוצים שאני מנהל';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'הצג תמיד תוכן מוסתר בערוצים שבהם יש לך הרשאת \"נהל הודעות\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'תמיד';

  @override
  String get messagesMediaSpoilersAlwaysDescription => 'הצג תמיד תוכן ספוילר';

  @override
  String get messagesMediaSizeSectionTitle => 'העדפות גודל מדיה';

  @override
  String get messagesMediaSizeSectionDescription =>
      'התאם אישית את גודל התצוגה המרבי עבור מדיה מוטמעת ומצורפת. גדלים קטנים יותר משתמשים בפחות שטח מסך, בעוד שגדלים גדולים יותר מציגים יותר פרטים.';

  @override
  String get messagesMediaSizeEmbedLabel => 'מדיה מקישורים (הטמעות)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'קבצים מצורפים שהועלו';

  @override
  String get messagesMediaSizeCompactName => 'קטן (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'גודל מדיה קטן יותר';

  @override
  String get messagesMediaSizeComfortableName => 'נוח (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'גודל מדיה גדול יותר עם יותר פרטים';

  @override
  String get messagesMediaGifsSectionTitle => 'התנהגות GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'קבע כיצד קובצי GIF יוכנסו לצ\'אט';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'שליחה אוטומטית של קובצי GIF עם הבחירה';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'העלאות מצלמה';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'בחר אם לשמור תמונות וסרטונים שצולמו במצלמת האפליקציה במכשיר שלך';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'שמור במכשיר';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'השלמה אוטומטית של ביטויים (השלמה אוטומטית באמצעות נקודתיים)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'קבע אילו פריטים יופיעו בהשלמה האוטומטית של ביטויים כשאתה מקליד נקודתיים. התאם אישית אילו הצעות יופיעו כדי להתאים להעדפותיך.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'הצגת אימוג\'י ברירת מחדל בהשלמה אוטומטית של ביטויים';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'הצגת אימוג\'י מותאמים אישית בהשלמה אוטומטית של ביטויים';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'הצגת מדבקות בהשלמה אוטומטית של ביטויים';

  @override
  String get accessibilitySaturationTitle => 'רוויה';

  @override
  String get accessibilityVisualGroupTitle => 'תצוגה';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'הצג תמיד קו תחתון בקישורים';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'הצג טקסט אלטרנטיבי בתמונות';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'הצג טקסט חלופי מתחת לתמונות כאשר הוא זמין.';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'עמעום טקסט עם קו חוצה';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'תצוגה מקדימה של הודעות פרטיות';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'מצב תצוגה מקדימה של הודעות פרטיות';

  @override
  String get accessibilityDmMessagePreviewAllName => 'כל ההודעות';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'הצג תצוגה מקדימה של הודעות בכל הצ\'אטים הפרטיים';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'הודעות פרטיות שלא נקראו בלבד';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'הצג תצוגה מקדימה של הודעות רק בצ\'אטים פרטיים עם הודעות שלא נקראו';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'ללא';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'אל תציג תצוגות מקדימות של הודעות ברשימת ההודעות הפרטיות';

  @override
  String get accessibilityScreenReaderGroupTitle => 'קורא מסך';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'שליטה באופן שבו $productName פועל עם קוראי מסך.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'הכרזה על הודעות חדשות';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'אפשר לקוראי מסך להכריז על הודעות חדשות כשהן מגיעות לערוץ הפתוח. צלילי ההתראות לא יושפעו.';

  @override
  String get accessibilityTtsGroupTitle => 'טקסט לדיבור';

  @override
  String get accessibilityTtsGroupDescription => 'בחר את מהירות הקראת הטקסט.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'מהירות השמעת דיבור';

  @override
  String get accessibilityTtsPlaySampleLabel => 'הפעל דוגמה';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'השתק דוגמה';

  @override
  String get accessibilityPreviewButtonLabel => 'לחצן תצוגה מקדימה';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'כך נראים קישורים: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'משתמש בתצוגה מקדימה';

  @override
  String get accessibilityKeyboardGroupTitle => 'מקלדת';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'הצגת טבעת מיקוד בשדה הטקסט של הצ׳אט';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'מקש Escape יוצא ממצב מקלדת';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'הצגת קיצורי דרך של תפריט ההקשר';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'אישור לפני התחלת שיחות';

  @override
  String get accessibilityAnimationGroupTitle => 'אנימציה';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'תנועה מופחתת מופעלת, ולכן אנימציות תוכן מושהות כברירת מחדל. עדיין ניתן להפעיל כל אחת מהן בחזרה כדי להמשיך את ההפעלה.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'הפעלת אימוג\'י מונפשים';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'הפעלה אוטומטית של קובצי GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'הפעלה אוטומטית של קובצי GIF כש-$productName ממוקד';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'מופעל למרות תנועה מופחתת.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'מושהה עקב תנועה מופחתת. הפעל כדי להמשיך להציג אימוג\'י מונפשים.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'מושהה עקב תנועה מופחתת. הפעל כדי להמשיך להציג קובצי GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'אנימציות של מדבקות';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'העדפת אנימציית מדבקה';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'הנפש תמיד';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'מדבקות יונפשו תמיד';

  @override
  String get accessibilityStickerAnimateOnInteractionName => 'הנפש באינטראקציה';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'מדבקות יונפשו כשלוחצים עליהן';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'מדבקות יונפשו כשתרחף מעליהן או תקיים איתן אינטראקציה';

  @override
  String get accessibilityStickerNeverAnimateName => 'לעולם אל תנפש';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'מדבקות לעולם לא יונפשו';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'מונפש תמיד למרות תנועה מופחתת.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'הפחתת תנועה מגבילה מדבקות להנפשה בעת אינטראקציה. בחר באפשרות \"הנפש תמיד\" כדי לעקוף.';

  @override
  String get accessibilityMotionGroupTitle => 'תנועה';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'סנכרן את הגדרת הפחתת התנועה עם המערכת';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'השתמש בהעדפת התנועה המופחתת של המערכת במכשיר זה, או התאם אותה אישית למטה.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'הפחתת תנועה';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'השבתת אנימציות ומעברים. נשלט כרגע על ידי הגדרות המערכת שלך.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'השבתת אנימציות ומעברים בכל האפליקציה.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'אימוג\'י, קובצי GIF ומדבקות מונפשים נשארים בשליטתך בלשונית \'אנימציה\'.';

  @override
  String get accessibilityConfirmStartCallTitle => 'להתחיל שיחה?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'האם אתה בטוח שברצונך להתחיל את השיחה הזו?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'התחלת שיחה';

  @override
  String get accessibilityTtsSampleDescription =>
      'האזן לשורת הדוגמה המוקראת במהירות שבחרת.';

  @override
  String get accessibilityTtsSampleText =>
      'דוק, אני מהעתיד. הגעתי לכאן במכונת זמן שאתה המצאת. עכשיו, אני צריך את עזרתך כדי לחזור לשנת 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'סינתזת דיבור אינה זמינה במכשיר זה.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'הפעלת הדיבור נכשלה. יש לנסות שוב, או לבדוק שפלט השמע פועל.';

  @override
  String get ttsSubstitutionUnknownUser => 'משתמש לא ידוע';

  @override
  String get ttsSubstitutionUnknownRole => 'תפקיד לא ידוע';

  @override
  String get ttsSubstitutionUnknownChannel => 'ערוץ לא ידוע';

  @override
  String get ttsSubstitutionCodeBlock => 'בלוק קוד';

  @override
  String get ttsSubstitutionSpoiler => 'ספוילר';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'אימוג\'י $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'קו נטוי $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName אמר/ה: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'בתגובה ל-$replyAuthorName, $authorName אמר/ה: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'שלח/ה מדבקה';

  @override
  String get ttsSentAttachment => 'שלח/ה קובץ מצורף';

  @override
  String ttsSentAttachments(int count) {
    return 'נשלחו $count קבצים מצורפים';
  }

  @override
  String get ttsSentEmbed => 'שלח/ה הטמעה';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author שלח/ה את $summary';
  }

  @override
  String get dmListSentAnAttachment => 'שלח/ה קובץ מצורף';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username הצמיד/ה הודעה לערוץ זה.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username הוסיף/ה את $userName לקבוצה.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username הוסיף/ה מישהו/מישהי לקבוצה.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username עזב/ה את הקבוצה.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username הסיר/ה את $userName מהקבוצה.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username הסיר/ה מישהו/מישהי מהקבוצה.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username שינה/שינתה את שם הערוץ ל-$newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username שינה/שינתה את שם הערוץ.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username שינה/שינתה את אייקון הערוץ.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username התחיל/ה שיחה.';
  }

  @override
  String get systemCallJoinTheCall => 'הצטרף לשיחה';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username התחיל שיחה שנמשכה $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'פספסת שיחה מ-$username שנמשכה $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'פספסת שיחה מ-$username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'כמה שניות';

  @override
  String get systemCallDurationMinute => 'דקה';

  @override
  String get systemCallDurationOneYear => 'שנה אחת';

  @override
  String get systemCallDurationOneMonth => 'חודש אחד';

  @override
  String get systemCallDurationOneWeek => 'שבוע אחד';

  @override
  String get systemCallDurationOneDay => 'יום אחד';

  @override
  String get systemCallDurationOneHour => 'שעה אחת';

  @override
  String systemCallDurationYears(int count) {
    return '$count שנים';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count חודשים';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count שבועות';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count ימים';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count שעות';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count דקות';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'עדכן את $productName כדי להציג את ההודעה הזו.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'אישור חיבור קולי';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'אתה כבר מחובר לערוץ הקולי הזה מ-$count מכשירים אחרים. מה תרצה לעשות?',
      one: 'אתה כבר מחובר לערוץ הקולי הזה ממכשיר אחר. מה תרצה לעשות?',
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
  String get voiceConnectionConfirmSwitch => 'עבור למכשיר הזה';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'הצטרף בלבד (השאר חיבורים אחרים)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'אל תעשה כלום, אני לא רוצה להצטרף';

  @override
  String get voiceJoinFailedTitle => 'לא ניתן היה להצטרף לשיחה';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'לא הצלחנו לנתק את המכשירים האחרים שלך. נסה שוב בעוד רגע.';

  @override
  String get voiceChannelJoin => 'הצטרף לערוץ הקולי';

  @override
  String get voiceCallJoin => 'הצטרף לשיחה';

  @override
  String get voiceChannelJoinConnect => 'התחברות לערוץ קולי';

  @override
  String get voiceChannelNoConnectPermission =>
      'אין לך הרשאה להצטרף לערוץ הקולי הזה';

  @override
  String get voiceChannelE2eeEncrypted =>
      'המיקרופון, המצלמה ותוכן שיתוף המסך מוצפנים מקצה לקצה.';

  @override
  String get voiceCallE2eeEncrypted =>
      'המיקרופון, המצלמה ותוכן שיתוף המסך מוצפנים מקצה לקצה.';

  @override
  String get voiceChannelE2eeBroken =>
      'הצפנה מקצה לקצה אינה זמינה מכיוון שמשתתף לא נתמך נמצא בערוץ הקולי הזה.';

  @override
  String get voiceCallE2eeBroken =>
      'הצפנה מקצה לקצה אינה זמינה מכיוון שמשתתף לא נתמך נמצא בשיחה זו.';

  @override
  String get voiceE2eeUpdateRequired =>
      'יש לעדכן את הלקוח הזה לפני הצטרפות לשיחה מוצפנת זו.';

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
      'לא הצלחנו להפעיל את המיקרופון שלך. אתה עדיין בשיחה.';

  @override
  String get voiceChannelStatusConnecting => 'מתחבר…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'מכשיר נייד';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'מחשב שולחני';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'הקהילה השתיקה';

  @override
  String get voiceParticipantTooltipMuted => 'מושתק';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'הקהילה השתיקה';

  @override
  String get voiceParticipantTooltipDeafened => 'השמע מושתק';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'חיבור: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים',
      one: 'משתתף אחד',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'יציאה';

  @override
  String get voiceControlMute => 'השתק';

  @override
  String get voiceControlUnmute => 'בטל השתקה';

  @override
  String get voiceControlDeafen => 'השתק שמע';

  @override
  String get voiceControlUndeafen => 'בטל השתקת שמע';

  @override
  String get voiceControlVideo => 'וידאו';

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
  String get voiceControlFlipCamera => 'החלף מצלמה';

  @override
  String get voiceControlScreenShare => 'שיתוף מסך';

  @override
  String get voiceScreenShareNotificationText => 'משתף את המסך שלך.';

  @override
  String get voiceControlDisconnect => 'התנתק';

  @override
  String get voiceInChat => 'בצ\'אט קולי';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'החיבור נכשל';

  @override
  String get voiceConnectionRetry => 'נסה שוב';

  @override
  String get voiceConnectionDismiss => 'סגירה';

  @override
  String get voiceCallControlsSheetLabel => 'פקדי שיחה קולית';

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
  String get voiceConnectionDisconnected => 'מנותק';

  @override
  String voicePingMs(int currentLatency) {
    return 'פינג: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => 'מודד השהיה...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'קפוץ אל $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'שנה את גודל סרגל הצד';

  @override
  String get voiceConnectionTitle => 'חיבור קולי';

  @override
  String get voiceConnectionAdvancedStats => 'מתקדם';

  @override
  String get voiceShowCallAvatars => 'הצג אווטרים של שיחה';

  @override
  String get voiceShowConnectionId => 'הצגת מזהה חיבור';

  @override
  String get voiceAudioProcessing => 'עיבוד שמע';

  @override
  String get voiceConnectionSessionSection => 'סשן';

  @override
  String get voiceConnectionDurationLabel => 'משך';

  @override
  String get voiceConnectionParticipantsLabel => 'משתתפים';

  @override
  String get voiceConnectionNetworkSection => 'רשת';

  @override
  String get voiceConnectionPingLabel => 'פינג';

  @override
  String get voiceConnectionJitterLabel => 'ריצוד';

  @override
  String get voiceConnectionSendLabel => 'שליחה';

  @override
  String get voiceConnectionReceiveLabel => 'קבל';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes דקות $seconds שניות';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency אלפיות השנייה';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter אלפיות השנייה';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth קילו-ביט לשנייה';
  }

  @override
  String get userAreaMuteMicrophone => 'השתקת מיקרופון';

  @override
  String get userAreaUnmuteMicrophone => 'בטל השתקת מיקרופון';

  @override
  String get userAreaUserSettings => 'הגדרות משתמש';

  @override
  String get voiceParticipantMenuViewProfile => 'הצגת פרופיל';

  @override
  String get voiceParticipantMenuReport => 'דיווח';

  @override
  String get voiceParticipantMenuFocus => 'התמקד באדם זה';

  @override
  String get voiceParticipantMenuUnfocus => 'הסר מיקוד';

  @override
  String get voiceParticipantMenuCommunityMute => 'השתקת מיקרופון בקהילה';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'השתקת שמע בקהילה';

  @override
  String get voiceParticipantMenuUserVolume => 'עוצמת שמע של משתמש';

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
  String get voiceParticipantMenuStreamVolume => 'עוצמת שידור';

  @override
  String get voiceParticipantMenuStopStreaming => 'הפסק שידור';

  @override
  String get voiceControlChat => 'צ\'אט';

  @override
  String get voiceCallViewModeLabel => 'תצוגה';

  @override
  String get voiceCallViewModeGrid => 'תצוגת רשת';

  @override
  String get voiceCallViewModeFocus => 'פוקוס';

  @override
  String get voicePanelSettingsSectionTitle => 'הגדרות קול';

  @override
  String get voicePanelUseEarpieceLabel => 'השתמש בשפופרת';

  @override
  String get voiceOutputRouteSpeaker => 'רמקול';

  @override
  String get voiceOutputRouteEarpiece => 'שפופרת';

  @override
  String get voiceOutputRouteHeadset => 'אוזניות';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'שינוי פלט שמע';

  @override
  String get voicePanelOnlyShowVideosLabel => 'הצג רק סרטונים';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'הצג רק משתתפים שמצלמתם פועלת.';

  @override
  String get voicePanelShowOwnCameraLabel => 'הצגת המצלמה שלי';

  @override
  String get voicePrioritizeSpeakersLabel => 'תעדוף דוברים';

  @override
  String get voiceTextChatShow => 'הצגת צ\'אט';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות שלא נקראו',
      one: '$count הודעה שלא נקראה',
    );
    return 'הצג צ\'אט עם $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired => 'נדרשת הרשאת מצלמה עבור וידאו.';

  @override
  String get voiceMicPermissionRequired =>
      'אפשר גישה למיקרופון כדי לבטל את ההשתקה בשיחה הזו.';

  @override
  String get voiceErrorScreenShareToggle =>
      'לא ניתן היה להתחיל שיתוף מסך. נסה שוב.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'ההרשאה לשיתוף מסך נדחתה.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'שיתוף מסך אינו זמין במכשיר זה.';

  @override
  String get voiceWatchStream => 'צפה בשידור';

  @override
  String get voiceStopWatching => 'הפסק צפייה';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => 'הפסק לצפות בזרם הנוכחי';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'מסך מלא';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'יציאה ממסך מלא';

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
    return 'זום $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'אתה משדר';

  @override
  String get voiceOwnScreenShareSubtitle => 'השידור שלך בשידור חי למשתתפים.';

  @override
  String get voiceBlockedParticipantVideoHidden => 'וידאו ממישהו שחסמת';

  @override
  String get voiceLiveBadge => 'בשידור חי';

  @override
  String get dmVoiceViewCall => 'הצגת שיחה';

  @override
  String get dmVoiceCallFullScreen => 'מסך מלא';

  @override
  String get dmVoiceCallFullScreenTooltip => 'פתח שיחה במסך מלא';

  @override
  String get dmVoiceStripStatusConnecting => 'מתחבר…';

  @override
  String get dmVoiceStripStatusInCall => 'בשיחה';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'שיחה קולית';

  @override
  String get dmVoiceCallBarConnecting => 'מתחבר…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'שיחת ישירה';

  @override
  String get dmVoiceCallBarGroupPrimary => 'שיחת קבוצה';

  @override
  String get dmVoiceCallBarIssueFallback => 'בעיית קול';

  @override
  String get dmVoiceFullscreenTitle => 'קולי';

  @override
  String get voiceCallBarGuildConnectedFallback => 'מחובר לשיחה קולית';

  @override
  String get notificationsPageTitle => 'התראות';

  @override
  String get notificationsFilterUnreads => 'הודעות שלא נקראו';

  @override
  String get notificationsFilterMentions => 'אזכורים';

  @override
  String get notificationsBookmarksTooltip => 'סימניות';

  @override
  String get notificationsMentionFilterTooltip => 'סינון אזכורים';

  @override
  String get notificationsMentionFiltersTitle => 'סינוני התראות';

  @override
  String get notificationsMentionIncludeEveryone =>
      'כלול אזכורי @everyone ו-@here';

  @override
  String get notificationsMentionIncludeRoles => 'כלול אזכורי תפקידים';

  @override
  String get notificationsMentionIncludeGuilds => 'כלול אזכורים מכל הקהילות';

  @override
  String get notificationsNoUnreadTitle => 'אין הודעות שלא נקראו';

  @override
  String get notificationsNoUnreadBody => 'הכול מעודכן.';

  @override
  String get notificationsNoMentionsTitle => 'אין אזכורים אחרונים';

  @override
  String get notificationsNoMentionsBody =>
      'כל ה-@אזכורים שלך יופיעו כאן למשך 7 ימים.';

  @override
  String get notificationsMentionsEndTitle => 'הגעת לסוף';

  @override
  String get notificationsMentionsEndBody =>
      'ראית את כל ההזכרות האחרונות שלך. אל דאגה, עוד יופיעו כאן בקרוב.';

  @override
  String get notificationsJump => 'קפיצה';

  @override
  String get notificationsRemoveMentionTooltip => 'הסר אזכור';

  @override
  String get notificationsViewAllUnread => 'הצג את כל ההודעות שלא נקראו';

  @override
  String get notificationsMarkAsRead => 'סמן כנקרא';

  @override
  String get notificationsExpand => 'הרחבה';

  @override
  String get notificationsCollapse => 'כיווץ';

  @override
  String get notificationsMessageUnavailable => 'הודעה זו לא נטענה.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author הזכיר/ה אותך ב-$place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author השיב/ה לך ב-$place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author הזכיר/ה אותך:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author השיב/ה לך:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'שליחת תשובה';

  @override
  String get notificationsRecentActivity => 'פעילות אחרונה';

  @override
  String get notificationsRemoveNotification => 'הסרת ההתראה';

  @override
  String characterCounterRemaining(int remaining) {
    return 'נותרו $remaining תווים';
  }

  @override
  String get characterCounterTooLong => 'ההודעה ארוכה מדי';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'הודעות יכולות להכיל עד $maxLengthString תווים. קצר את ההודעה הזו כדי לשלוח אותה.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining תווים נותרו. קבלו את $productName כדי לכתוב עד $premiumMaxLength תווים.';
  }

  @override
  String get chatMessageFailedToSend => 'הודעה נכשלה בשליחה';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'הודעה נכשלה בשליחה. הקש לאפשרויות.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'ההודעה שלך לא נמסרה. בדרך כלל זה קורה מכיוון שאתה לא חולק קהילה עם הנמען או שהנמען מקבל הודעות ישירות רק מחברים. ייתכן שתצטרך גם להתאים את הגדרות הפרטיות שלך להודעות ישירות ב- $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'ההודעה שלך לא נשלחה. עליך לתבוע את החשבון שלך כדי לשלוח הודעות פרטיות.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'ההודעה שלך לא נשלחה. עליך לתבוע את החשבון שלך כדי לשלוח הודעות.';

  @override
  String get chatSendFailureContentBlocked =>
      'ההודעה שלך לא נמסרה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך זו טעות, אנא פנה לתמיכה.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'ההודעה שלך לא נמסרה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך זו טעות, אנא פנה למנהלי המערכת של המופע הזה.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'ההודעה שלך לא נמסרה מכיוון שהיא מכילה אימוג\'י או מדבקות בוגרים שאסורים בהקשר זה.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'רק אתה יכול לראות את ההודעה הזו.';

  @override
  String get chatClientSystemDismiss => 'סגירה';

  @override
  String get privacyDashboardCommunicationSection => 'תקשורת';

  @override
  String get privacyDashboardProfilePrivacySection => 'פרטיות הפרופיל';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'חברים והודעות פרטיות';

  @override
  String get privacyDashboardActivitySharingSection => 'שיתוף פעילות';

  @override
  String get privacyDashboardSensitiveContentSection => 'תוכן רגיש';

  @override
  String get privacyDashboardDataExportSection => 'ייצוא נתונים';

  @override
  String get privacyDashboardDataDeletionSection => 'מחיקת נתונים';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'מי יכול לראות את הפרופיל המלא שלך';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'חברים וכל הקהילות';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'הפרופיל המלא שלך גלוי לחברים ולכל מי שבקהילות שלך';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'חברים וקהילות קטנות בלבד';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'הפרופיל המלא שלך גלוי לחברים ולחברי קהילות עם 200 חברים או פחות';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'חברים בלבד';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'הפרופיל המלא שלך גלוי רק לחברים שלך';

  @override
  String get privacyDashboardFriendRequestsTitle => 'בקשות חברות';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'כולם';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'חברים של חברים';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'חברי קהילה';

  @override
  String get privacyDashboardDirectMessagesTitle => 'הודעות פרטיות';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'אפשר הודעות פרטיות מחברי קהילה';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'אפשר הודעות פרטיות מבוטים קהילתיים';

  @override
  String get privacyDashboardIncomingCallsTitle => 'שיחות נכנסות';

  @override
  String get privacyDashboardAllowedCallers => 'מתקשרים מורשים';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'חסימת כל השיחות הנכנסות';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'אפשר לחברים בלבד להתקשר אליך (מומלץ)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'אפשר לחברים ולקבוצות נוספות שתבחרו';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'אפשר לכל אחד להתקשר אליך, גם זרים';

  @override
  String get privacyDashboardAdditionalGroups => 'קבוצות נוספות';

  @override
  String get privacyDashboardRingBehavior => 'התנהגות צלצול';

  @override
  String get privacyDashboardSilentCalls => 'שיחות שקטות מכולם';

  @override
  String get privacyDashboardGroupDmTitle =>
      'מי יכול להוסיף אותך לצ\'אטים קבוצתיים';

  @override
  String get privacyDashboardAllowedInvites => 'הזמנות מותרות';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'אל תאפשר לאף אחד להוסיף אותך לקבוצות צ\'אט בלי לשאול';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'אפשר לחברים בלבד להוסיף אותך ללא אישור (מומלץ)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'אפשר לחברים ולקבוצות נוספות להוסיף אותך';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'אפשר לכל אחד להוסיף אותך לקבוצות צ\'אט בלי לבקש';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'פעילות קולית ב\'פעיל עכשיו\'';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'שתף את פעילותך הקולית עם חברים';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'לשתף פעילות קולית עם כל החברים?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'להפסיק לשתף פעילות קולית עם כל החברים?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'אתה עומד להתחיל לשתף את פעילותך הקולית עם כל החברים שלך, כולל חברים עתידיים. פעולה זו שולחת עדכון לכולם וניתן לשנות אותה שוב רק בעוד 24 שעות.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'אתה עומד להפסיק לשתף את פעילותך הקולית עם כל החברים שלך, כולל חברים עתידיים. פעולה זו שולחת עדכון לכולם וניתן לשנות אותה שוב רק בעוד 24 שעות.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'כן, שתף עם כל החברים';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'כן, הפסק לשתף';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'זמין שוב בעוד $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'שיתוף הפעילות הקולית עודכן';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'לא ניתן היה לעדכן את שיתוף הפעילות הקולית כעת';

  @override
  String get privacyDashboardDataExportDesc =>
      'אפשר ליצור ארכיון להורדה של נתוני החשבון שלך, כולל הודעות וכתובות URL של קבצים מצורפים. רוב האנשים רוצים הכל, אבל אפשר לצמצם את ההיקף למטה.';

  @override
  String get privacyDashboardExportMyData => 'ייצוא הנתונים שלי';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'הסר לצמיתות הודעות ששלחת בצ\'אטים פרטיים, צ\'אטים קבוצתיים וקהילות. הפעולה תתבצע ברקע, ותקבל הודעה פרטית כשתסתיים.';

  @override
  String get privacyDashboardDeleteMyMessages => 'מחיקת ההודעות שלי';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'לאפשר הודעות פרטיות מחברי קהילה?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'לחסום הודעות פרטיות מחברי קהילה?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'לאפשר לבוטים לשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'לחסום בוטים מלשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'האם ברצונך לאפשר גם הודעות פרטיות מחברים בקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'האם ברצונך לחסום גם הודעות פרטיות מחברים בקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'האם ברצונך לאפשר גם לבוטים מהקהילות הקיימות שלך לשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'האם ברצונך לחסום בוטים גם מהקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'אפשר גם לשנות את ההגדרה הזו לפי קהילה על ידי לחיצה ארוכה על שם הקהילה ובחירה ב\"הגדרות פרטיות\".';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'אפשר לכל הקהילות';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'חסימה בכל הקהילות';

  @override
  String get privacyDashboardDmConfirmSkip => 'דלג על שלב זה';

  @override
  String get privacyDashboardDataRequestGoBack => 'חזרה';

  @override
  String get privacyDashboardDataRequestExportTitle => 'ייצוא הנתונים שלי';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'מחיקת ההודעות שלי';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'נעבד זאת בהקדם האפשרי. תקבל אימייל כשהארכיון שלך יהיה מוכן.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'נעבד זאת בהקדם האפשרי. תקבל מאיתנו הודעה פרטית כשזה יסתיים.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'מה לכלול';

  @override
  String get privacyDashboardDataRequestExportEverything => 'הכל';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'ייצא את כל ההודעות ששלחת אי פעם, בתוספת כל הגדרות החשבון, החברויות והמטא-נתונים שלך.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'בחירה מותאמת אישית';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'בחר אילו סוגי שיחות, קהילות וחלון זמן לכלול בארכיון.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => 'בחר מה לכלול';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'בחר אילו סוגי שיחות לנקות.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'רק מקומות שכבר אין לי גישה אליהם';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'מחיקת הודעות רק מקהילות וצ\'אטים קבוצתיים שעזבת או שהוסרת מהם.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'אילו שיחות';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'הפעל או כבה את סוגי השיחות שברצונך לכלול.';

  @override
  String get privacyDashboardDataRequestKindDms => 'הודעות פרטיות פתוחות';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'הודעות פרטיות סגורות';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'צ\'אטים קבוצתיים';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'קהילות';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'אילו קהילות';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'סינון קהילות';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'כלול הכל מלבד הנבחרים';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'רק הנבחרות';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'אינך חבר באף קהילה כרגע.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestDateMode => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestAllTime => 'כל הזמנים';

  @override
  String get privacyDashboardDataRequestCustomRange => 'טווח מותאם אישית';

  @override
  String get privacyDashboardDataRequestStartDate => 'תאריך התחלה';

  @override
  String get privacyDashboardDataRequestEndDate => 'תאריך סיום';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'אפשר להשאיר כל אחד מהשדות ריק כדי שאותו קצה של הטווח יישאר ללא הגבלה.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'יש לבחור לפחות סוג אחד של שיחות שייכלל.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'תאריך ההתחלה חייב להיות מוקדם יותר מתאריך הסיום.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'בדיקה ואישור';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'ניצור ארכיון להורדה של כל ההודעות ששלחת אי פעם ונשלח לך אימייל כשהוא יהיה מוכן. קישור ההורדה באימייל יפוג לאחר 7 ימים.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'ניצור ארכיון להורדה שתואם את המסננים שבהמשך ונשלח לך אימייל כשהוא יהיה מוכן. קישור ההורדה באימייל יפוג לאחר 7 ימים.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'מחיקה לצמיתות של ההודעות התואמות למסננים הבאים. לא ניתן לבטל פעולה זו.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'לא ניתן לשחזר את הנתונים לאחר שהתהליך יתחיל. נשלח לך הודעה פרטית כשהוא יסתיים.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'בקשת ייצוא';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'מחיקת הודעות';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'היקף';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'שיחות';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'קהילות';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'ללא';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'מ-$start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'עד $end';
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
      other: '$count קהילות',
      one: '$count קהילה',
    );
    return 'הכול למעט $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות',
      one: '$count קהילה',
    );
    return 'רק $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'הודעות פרטיות פתוחות';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'הודעות פרטיות סגורות';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'הודעות פרטיות (פתוחות וסגורות)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'צ\'אטים קבוצתיים';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => 'קהילות';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: '$hours שעה',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: '$minutes דקה',
    );
    return '$_temp0 ו-$_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: '$hours שעה',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: '$minutes דקה',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds שניות',
      one: '$seconds שנייה',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'שגיאה בטעינת הגדרות הפרטיות';

  @override
  String get privacyDashboardRetry => 'נסה שוב';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'נכשל שמירת הגדרות תוכן רגיש.';

  @override
  String get privacyDashboardDataRequestFailed => 'הבקשה נכשלה.';

  @override
  String get chatMessageDeleteFailed => 'מחיקת הודעה נכשלה';

  @override
  String get chatMessageAddReaction => 'הוספת ריאקציה';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'הקש פעמיים על הודעה כדי';

  @override
  String get doubleTapEditHint => 'הקש פעמיים על הודעה שלך כדי לערוך אותה';

  @override
  String get doubleTapReactionEdit => 'עריכה';

  @override
  String get doubleTapReactionEditTitle => 'עריכת ברירת מחדל';

  @override
  String get doubleTapReactionEditSubtitle => 'בחר אימוג\'י להקשה כפולה';

  @override
  String get messagesMediaGesturesSectionTitle => 'מחוות';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'הגדרת הקשה כפולה והחלקה על הודעות.';

  @override
  String get messagesMediaGesturesReactionLabel => 'אימוג\'י לריאקציה';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'משמש כשהקשה כפולה מוגדרת להוספת ריאקציה.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'פעולת הקשה כפולה';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'הוספת ריאקציה';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'מוסיף את אימוג\'י ברירת המחדל של ההקשה הכפולה כריאקציה.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'עריכת הודעה';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'פותח את העורך בהודעות ששלחת. הודעות אחרות לא מושפעות.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'כלום';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'הקשה כפולה מושבתת.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => 'החלקה מימין לשמאל';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => 'החלקה לתשובה';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'החלק הודעה כדי להשיב לה, והחזק כדי לערוך הודעות שלך.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'הצגת פרטי הערוץ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'החלק הודעה או הקש על כותרת הערוץ כדי לפתוח את פרטי הערוץ בחלונית צד.';

  @override
  String get chatMessageEdit => 'עריכת הודעה';

  @override
  String get chatMessageReply => 'השב';

  @override
  String get notificationReplyPlaceholder => 'הודעה';

  @override
  String get notificationReplyFailed => 'לא ניתן היה לשלוח את התשובה';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'הודעות';

  @override
  String get notificationChannelDirectMessages => 'הודעות ישירות';

  @override
  String get notificationChannelForumPosts => 'פוסטים חדשים בפורום';

  @override
  String get notificationChannelMessagesSilent => 'הודעות ללא צליל';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'הודעות ישירות ללא צליל';

  @override
  String get notificationChannelDescription => 'הודעות והתראות';

  @override
  String get notificationNewMessageFallback => 'הודעה חדשה';

  @override
  String get notificationLocalUserName => 'אני';

  @override
  String get notificationGroupDmTitle => 'הודעה קבוצתית';

  @override
  String get notificationUnknownSender => 'לא ידוע';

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
  String get chatMessageForward => 'העברה';

  @override
  String get forwardMessageTitle => 'העברת הודעה';

  @override
  String get forwardSearchHint => 'חיפוש ערוצים או צ\'אטים פרטיים';

  @override
  String get forwardDirectMessagesSection => 'הודעות פרטיות';

  @override
  String get forwardCommentHint => 'הוסף הערה (אופציונלי)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'שלח ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'לא נמצאו ערוצים';

  @override
  String get forwardSuccessToast => 'ההודעה הועברה';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'הערות אינן זמינות מכיוון שערוץ נבחר מפעיל מצב איטי.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'ממתין שתוקף מצב איטי באחד או יותר מהערוצים שנבחרו יפוג.';

  @override
  String get slowmodeRateLimitedTitle => 'מצב איטי פעיל';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'מצב איטי מופעל – המתן $duration לפני שליחת הודעה נוספת.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'העלאה ישירה מושבתת במצב איטי.';

  @override
  String get shareMediaTitle => 'שתף אל';

  @override
  String get shareMediaMessageHint => 'הוסף הודעה אופציונלית…';

  @override
  String get shareMediaSendButton => 'שליחה';

  @override
  String get shareMediaSuccessToast => 'מדיה שותפה';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'שותף ל-$count יעדים';
  }

  @override
  String get shareMediaFailedToast => 'נכשל שיתוף המדיה';

  @override
  String get forwardDestinationNoSendPermission =>
      'אינך יכול לשלוח הודעות לכאן';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'אי אפשר להטמיע קישורים כאן';

  @override
  String get forwardDestinationNoAttachPermission => 'לא ניתן לצרף קבצים לכאן';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'שליחת הודעות מושבתת בקהילה זו';

  @override
  String get forwardDestinationTimedOut => 'אתה בהשעיה בקהילה זו';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'השהיה - המתן $remaining';
  }

  @override
  String get chatMessageCopyText => 'העתקת הודעה';

  @override
  String get chatMessageCopyEmbedText => 'העתק טקסט הטמעה';

  @override
  String get chatMessageTranslate => 'תרגום';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'מתורגם מ- $language';
  }

  @override
  String get chatMessageSeeOriginal => 'הצג מקורי';

  @override
  String get chatMessageSeeTranslation => 'הצג תרגום';

  @override
  String get chatMessageTranslating => 'מתרגם…';

  @override
  String get chatMessageTranslateFailed => 'לא ניתן היה לתרגם הודעה זו.';

  @override
  String get chatMessageTranslateUnavailable => 'התרגום אינו זמין במכשיר זה.';

  @override
  String get chatMessageSpeak => 'הקראת ההודעה';

  @override
  String get chatMessageStopSpeaking => 'הפסקת ההשמעה';

  @override
  String get chatMessagePin => 'הצמד הודעה';

  @override
  String get chatMessageUnpin => 'בטל הצמדת הודעה';

  @override
  String get chatMessageUnpinIt => 'הסר את ההצמדה';

  @override
  String get chatMessageBookmark => 'סימון הודעה';

  @override
  String get chatMessageRemoveBookmark => 'הסר סימנייה';

  @override
  String get chatMessageMarkAsUnread => 'סמן כלא נקרא';

  @override
  String get chatMessageCopyMessageLink => 'העתקת קישור להודעה';

  @override
  String get chatMessageOpenLink => 'פתח קישור';

  @override
  String get chatMessageCopyLink => 'העתקת קישור';

  @override
  String get chatMessageCopyMessageId => 'העתקת מזהה הודעה';

  @override
  String get chatMessageViewReactions => 'הצגת ריאקציות';

  @override
  String get chatMessageRemoveAllReactions => 'הסר את כל הריאקציות';

  @override
  String get chatMessageDebug => 'ניפוי באגים בהודעה';

  @override
  String get messageAlertNote => 'הערה';

  @override
  String get messageAlertTip => 'טיפ';

  @override
  String get messageAlertImportant => 'חשוב';

  @override
  String get messageAlertWarning => 'אזהרה';

  @override
  String get messageAlertCaution => 'זהירות';

  @override
  String get chatMessageDebugSheetTitle => 'ניפוי באגים בהודעה';

  @override
  String get chatMessageDebugCopyJson => 'העתק JSON';

  @override
  String get chatMessageDebugJsonCopiedToast => 'ה-JSON של ההודעה הועתק ללוח';

  @override
  String get chatReactionsSheetTitle => 'ריאקציות';

  @override
  String get chatReactionsSheetEmpty => 'אף אחד עדיין לא הגיב עם זה.';

  @override
  String get chatReactionAddFailed => 'נכשל הוספת תגובה';

  @override
  String get chatReactionRemoveFailed => 'הסרת התגובה נכשלה';

  @override
  String get chatMessageReport => 'דיווח על הודעה';

  @override
  String get reportFlowTitleMessage => 'דיווח על הודעה';

  @override
  String get reportFlowTitleUserProfile => 'דיווח על פרופיל';

  @override
  String get reportFlowTitleCommunity => 'דיווח על קהילה';

  @override
  String get reportFlowSummaryTitle => 'בדוק את הדיווח שלך';

  @override
  String get reportFlowSummarySubtitle => 'ודא שהכול נראה תקין לפני השליחה.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'דווח רק על מה שאתה מאמין בכנות שמפר את הכללים. שימוש לרעה בדיווחים נוגד את $guidelines שלנו.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'הנחיות הקהילה';

  @override
  String get reportFlowDisclaimerNoLink =>
      'דווח רק על מה שאתה מאמין בכנות שמפר את הכללים, ובבקשה אל תשלח את אותו הדיווח פעמיים.';

  @override
  String get reportFlowSelectedMessage => 'ההודעה שאתה מדווח עליה';

  @override
  String get reportFlowSelectedPerson => 'האדם שאתה מדווח עליו';

  @override
  String get reportFlowSelectedCommunity => 'הקהילה שאתה מדווח עליה';

  @override
  String get reportFlowReportCategory => 'התשובות שלך';

  @override
  String get reportFlowSubmit => 'שליחת דיווח';

  @override
  String get reportFlowBack => 'חזרה';

  @override
  String get reportFlowNext => 'הבא';

  @override
  String get reportFlowDone => 'בוצע';

  @override
  String get reportFlowThankYouTitle => 'הדיווח נשלח';

  @override
  String get reportFlowThankYouNoReportTitle => 'תודה שהעלית את זה';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'צוות הבטיחות של $productName יבדוק את הדיווח שלך. לא נחשוף שהדיווח הגיע ממך.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'המנהלים של המופע הזה יבדקו את הדיווח שלך. לא נחשוף שהדיווח הגיע ממך.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'תודה שסיפרת לנו. זה לא מפר את הכללים שלנו כשלעצמו, ולכן לא שלחנו דיווח. אם זה מכוון כלפי מישהו או כולל כינויי גנאי, דווח על כך שוב ובחר \"תוכן פוגעני או מזיק\".';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'תודה שסיפרת לנו. זה לא מפר את הכללים שלנו כשלעצמו, ולכן לא שלחנו דיווח.';

  @override
  String get reportFlowMoreYouCanDo => 'האפשרויות שלך';

  @override
  String reportFlowBlockName(String name) {
    return 'חסימת $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'מסתיר את ההודעות שלהם ומונע מהם לשלוח לך הודעות';

  @override
  String get reportFlowBlockButton => 'חסימה';

  @override
  String get reportFlowBlockedButton => 'חסום';

  @override
  String get reportFlowUrgentBanner =>
      'אם מישהו נמצא בסכנה מיידית, פנה תחילה לשירותי החירום המקומיים.';

  @override
  String get reportFlowLoadFailed => 'לא ניתן היה לטעון את טופס הדיווח.';

  @override
  String get reportFlowTryAgain => 'נסה שוב';

  @override
  String get reportFlowOutdated => 'טופס הדיווח השתנה. אנא התחל מחדש.';

  @override
  String get reportFlowAlreadyReported => 'כבר דיווחת על ההודעה הזו.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'כבר דיווחת על הפרופיל הזה היום.';

  @override
  String get reportFlowAlreadyReportedCommunity => 'כבר דיווחת על הקהילה הזו.';

  @override
  String get reportFlowRateLimited =>
      'אתה שולח דיווחים מהר מדי. נסה שוב מאוחר יותר.';

  @override
  String get reportFlowSubmitFailed => 'הדיווח שלך לא נשלח. נסה שוב.';

  @override
  String get reportFlowAccountSetupRequired =>
      'כדי לשלוח דיווחים, תבע את החשבון שלך ואמת את כתובת האימייל שלך.';

  @override
  String get chatMessageSuppressEmbeds => 'הסתר תצוגות מקדימות';

  @override
  String get chatMessageUnsuppressEmbeds => 'הצג תצוגות מקדימות';

  @override
  String get chatMessageDelete => 'מחיקת הודעה';

  @override
  String get chatMessageDeleteConfirmTitle => 'מחיקת הודעה';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'האם אתה בטוח שברצונך למחוק הודעה זו?';

  @override
  String get chatMessageDeleteAttachment => 'מחיקת קובץ מצורף';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'האם אתה בטוח שברצונך למחוק את הקובץ המצורף הזה?';

  @override
  String get chatMessageEditAttachmentAltText => 'עריכת טקסט אלטרנטיבי';

  @override
  String get chatMessageMore => 'עוד';

  @override
  String get chatEditingMessage => 'עריכת הודעה';

  @override
  String get chatReplyOriginalDeleted => 'ההודעה המקורית נמחקה';

  @override
  String get chatReplyOriginalFailedToLoad => 'ההודעה המקורית לא נטענה';

  @override
  String get chatReplyAttachedMedia => 'ההודעה כוללת מדיה מצורפת';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות חסומות',
      one: 'הודעה חסומה אחת',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות ספאם פוטנציאליות',
      one: 'הודעה אחת של ספאם פוטנציאלי',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'התגובה מוסתרת כי הכותב המקורי חסום.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'התגובה מוסתרת כי הכותב המקורי סומן כשולח ספאם.';

  @override
  String get devMarkAsSpamLocally => 'סמן כספאם באופן מקומי';

  @override
  String get devIgnoreSpamFlag => 'התעלם מסימון ספאם';

  @override
  String get chatMessagesLoadError => 'לא ניתן היה לטעון הודעות.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'טעינת ההודעות נכשלה';

  @override
  String get chatReplyMentionOverrideTitle => 'לעקוף את העדפת האזכור?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname מעדיף/ה לקבל אזכור בתגובות. לשלוח בלי האזכור בכל זאת?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname מעדיף/ה תגובות בלי אזכור. לשלוח עם האזכור בכל זאת?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'התעלם מההעדפה';

  @override
  String get chatReplyMentionDisableTooltip =>
      'יש ללחוץ כדי לבטל תיוג של המשתמש שאליו משיבים.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'יש ללחוץ כדי לאפשר תיוג של המשתמש שאליו משיבים.';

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
  String get chatReplyMentionAccessibilityLabel => 'הזכר את המשתמש שהגיב';

  @override
  String get chatReplyMentionOn => 'מופעל';

  @override
  String get chatReplyMentionOff => 'כבוי';

  @override
  String chatReplyingTo(String authorName) {
    return 'בתגובה ל-$authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'הועבר מ-$source';
  }

  @override
  String get chatForwardedLabel => 'הועבר';

  @override
  String get chatForwardedFromLabel => 'הועבר מ־';

  @override
  String get chatReplyCancel => 'ביטול תגובה';

  @override
  String get chatEditMessageHint => 'עריכת הודעה';

  @override
  String get chatEditNoChanges => 'אין שינויים לשמירה';

  @override
  String get chatEditFailed => 'ההודעה שלך לא עודכנה';

  @override
  String get chatEditFailedEditAgain => 'עריכה מחדש';

  @override
  String get chatChannelNotReady =>
      'הערוץ הזה עדיין לא מוכן. נסה שוב בעוד רגע.';

  @override
  String get chatMessageEdited => '(נערך)';

  @override
  String get chatMessageSilent => 'זו הייתה הודעת @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'היום ב־$time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'אתמול ב־$time';
  }

  @override
  String get mediaViewerImagePreview => 'תצוגה מקדימה של תמונה';

  @override
  String get mediaViewerClose => 'סגור את מציג המדיה';

  @override
  String get mediaViewerOpenInBrowser => 'פתיחה בדפדפן';

  @override
  String get mediaViewerOptions => 'אפשרויות מדיה';

  @override
  String get mediaViewerCopyLink => 'העתקת קישור';

  @override
  String get mediaViewerForward => 'העברה';

  @override
  String get mediaViewerZoomIn => 'התקרבות';

  @override
  String get mediaViewerZoomOut => 'התרחקות';

  @override
  String get mediaViewerPreviousAttachment => 'קובץ מצורף קודם';

  @override
  String get mediaViewerNextAttachment => 'הקובץ המצורף הבא';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'קובץ מצורף $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'סגירה';

  @override
  String get videoPlayerPlay => 'הפעל';

  @override
  String get videoPlayerPause => 'השהה';

  @override
  String get videoPlayerVolume => 'עוצמת קול';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'מהירות הפעלה ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'מסך מלא';

  @override
  String get chatAttachmentVideoToggleControls => 'הצג/הסתר פקדי וידאו';

  @override
  String get chatAttachmentVideoMute => 'השתק וידאו';

  @override
  String get chatAttachmentVideoUnmute => 'השתק וידאו';

  @override
  String get chatAttachmentVideoPlay => 'הפעל סרטון';

  @override
  String get chatAttachmentVideoPause => 'השהה סרטון';

  @override
  String get chatAttachmentVideoProgress => 'התקדמות הסרטון';

  @override
  String get chatVideoPlaybackFailed => 'לא ניתן להפעיל את הסרטון הזה.';

  @override
  String get chatImageCouldNotLoad => 'לא ניתן לטעון תמונה זו.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'שליחת התראה למשתמשים עם תפקיד זה שיש להם הרשאה לצפות בערוץ זה.';

  @override
  String get composerAutocompleteSuggestions => 'הצעות';

  @override
  String get composerAutocompleteCommandsHeading => 'פקודות';

  @override
  String get composerAutocompleteChoicesHeading => 'אפשרויות';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'ארגומנטים אופציונליים';

  @override
  String get composerAutocompleteStickersHeading => 'מדבקות';

  @override
  String get composerAutocompleteEmojisHeading => 'אימוג\'ים';

  @override
  String get composerAutocompleteGifsHeading => 'קובצי GIF';

  @override
  String get composerAutocompleteNoGifs => 'לא נמצאו גיפים';

  @override
  String get composerCommandShrugDescription => 'מצרף ¯\\_(ツ)_/¯ להודעה שלך.';

  @override
  String get composerCommandTableflipDescription =>
      'מצרף (╯°□°)╯︵ ┻━┻ להודעה שלך.';

  @override
  String get composerCommandUnflipDescription =>
      'מצרף ┬─┬ ノ( ゜-゜ノ) להודעה שלך.';

  @override
  String get composerCommandMeDescription =>
      'שליחת הודעת פעולה (מוצגת בכתב נטוי).';

  @override
  String get composerCommandSpoilerDescription =>
      'שליחת הודעת ספוילר (עוטפת בתגי ספוילר).';

  @override
  String get composerCommandTtsDescription => 'שליחת הודעת טקסט לדיבור.';

  @override
  String get composerCommandNickDescription => 'שנה את הכינוי שלך בקהילה זו.';

  @override
  String get composerCommandKickDescription => 'להוציא משתמש מהקהילה הזו.';

  @override
  String get composerCommandBanDescription => 'לחסום משתמש מהקהילה הזו.';

  @override
  String get composerCommandMsgDescription => 'שליחת הודעה פרטית למשתמש.';

  @override
  String get composerCommandSavedDescription => 'שליחת פריט מדיה שמור.';

  @override
  String get composerCommandStickerDescription => 'שליחת מדבקה.';

  @override
  String get composerCommandGifDescription => 'חיפוש ושליחת GIF.';

  @override
  String get composerCommandMemberOption => 'החבר שעליו תחול הפעולה.';

  @override
  String get composerCommandReasonOption => 'סיבה (אופציונלי).';

  @override
  String get composerCommandMessageOption => 'ההודעה לשליחה.';

  @override
  String get composerCommandQueryOption => 'מה לחפש.';

  @override
  String get composerCommandNicknameOption =>
      'הכינוי החדש שלך, או השאר ריק כדי לאפס אותו.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'כמה מההודעות האחרונות של החבר יימחקו.';

  @override
  String get composerCommandDeleteMessagesNone => 'אל תמחק כלום';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'הימים הקודמים $count';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 השעות האחרונות';

  @override
  String get composerCommandOptionRequired => 'אפשרות זו נדרשת. יש לספק ערך.';

  @override
  String get composerCommandClear => 'נקה פקודה';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'שינית את הכינוי שלך בקהילה זו מ-**$previousNickname** ל-**$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'משתמש לא ידוע';

  @override
  String composerCommandMsgFailed(String username) {
    return 'נכשל שליחת הודעה אל **$username**. ייתכן שהם השביתו הודעות פרטיות או שחסמו אותך.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count נוספים';
  }

  @override
  String get addGuildModalTitle => 'הוספת קהילה';

  @override
  String get addGuildModalLandingDescription =>
      'צור קהילה חדשה או הצטרף לקהילה קיימת.';

  @override
  String get addGuildCreateCommunity => 'יצירת קהילה';

  @override
  String get addGuildJoinCommunity => 'הצטרפות לקהילה';

  @override
  String get addGuildImportDiscordTemplate => 'ייבוא תבנית Discord';

  @override
  String get addGuildJoinTitle => 'הצטרפות לקהילה';

  @override
  String get addGuildJoinDescription =>
      'הזן את קישור ההזמנה כדי להצטרף לקהילה.';

  @override
  String get addGuildInviteLinkLabel => 'קישור הזמנה';

  @override
  String get addGuildJoinSubmit => 'הצטרפות לקהילה';

  @override
  String get addGuildInviteInvalid => 'ההזמנה הזו אינה חוקית או פגה תוקף.';

  @override
  String get addGuildCreateTitle => 'יצירת קהילה';

  @override
  String get addGuildCreateDescription =>
      'צור קהילה בשבילך ובשביל החברים שלך כדי לשוחח.';

  @override
  String get addGuildCreateNameLabel => 'שם קהילה';

  @override
  String get addGuildCreateSubmit => 'יצירת קהילה';

  @override
  String get addGuildCreateFailed => 'לא ניתן ליצור קהילה. נסה שוב.';

  @override
  String get addGuildCreateClaimTitle => 'תבע את החשבון שלך';

  @override
  String get addGuildCreateClaimDescription =>
      'עליך לתבוע את החשבון שלך לפני שתוכל ליצור קהילה.';

  @override
  String get addGuildCreateVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get addGuildCreateVerifyDescription =>
      'יש לאמת את כתובת האימייל שלך לפני שתוכל ליצור קהילה.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'לא ניתן להשתמש באייקונים מונפשים בעת יצירת קהילה חדשה. השתמש בתמונה סטטית.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'ביצירת קהילה, אתה מסכים לעקוב אחר ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'הנחיות קהילה של $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'השרת הזה הוא קהילה אחת בלבד, ולכן לא ניתן ליצור קהילות נוספות.';

  @override
  String get addGuildCreateChangeIcon => 'שינוי אייקון';

  @override
  String get addGuildCreateIconLabel => 'אייקון קהילה';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. מקסימום 10MB. מומלץ: 512×512px';

  @override
  String get addGuildImportDescription =>
      'הדביקו כתובת URL של תבנית Discord כדי לייבא את המבנה שלה לקהילה חדשה.';

  @override
  String get addGuildImportUrlLabel => 'כתובת URL של תבנית';

  @override
  String get addGuildImportUrlInvalid =>
      'הזן כתובת URL או קוד תבנית Discord חוקיים.';

  @override
  String get addGuildImportFetchFailed =>
      'שגיאה באחזור תבנית הקהילה. ייתכן שהתבנית אינה קיימת או שהשירות החיצוני אינו זמין.';

  @override
  String get addGuildImportInvalidResponse =>
      'זה לא נראה כמו תגובת תבנית תקינה.';

  @override
  String get addGuildImportTemplateLabel => 'תבנית';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount טקסט, $voiceChannelCount קולי, $categoryCount קטגוריות, $roleCount תפקידים';
  }

  @override
  String get addGuildImportRemoveIcon => 'הסר אייקון';

  @override
  String get addGuildImportTemplateInvalid =>
      'נתוני תבנית הקהילה אינם חוקיים או פגומים.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'הסר את כל הריאקציות';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'האם אתה בטוח שברצונך להסיר את כל התגובות מההודעה הזו?';

  @override
  String get chatMessagePinConfirm => 'הצמדה';

  @override
  String get chatMessagePinConfirmDescription =>
      'הצמד את ההודעה הזו לערוץ כדי שכולם יוכלו לראות אותה.';

  @override
  String get chatMessageUnpinConfirmTitle => 'בטל הצמדת הודעה';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'לשלוח את ההצמדה הזו אחורה בזמן?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username סיפח/ה את $messageLink לערוץ זה. ראה את $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'הודעה';

  @override
  String get systemPinMessageAllPinsLink => 'כל ההודעות המוצמדות';

  @override
  String get channelPinsEmptyTitle => 'אין הודעות מוצמדות';

  @override
  String get channelPinsEmptyDescription => 'הודעות מוצמדות יופיעו כאן.';

  @override
  String get channelDetailsFallbackTitle => 'פרטים';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'הודעה קבוצתית · $count חברים';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'לסגור את השיחה עם $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'לעזוב את $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'הגדרות ערוץ';

  @override
  String get channelDetailsGroupSettingsTitle => 'הגדרות קבוצה';

  @override
  String get channelDetailsDmSettingsTitle => 'הגדרות הודעות פרטיות';

  @override
  String get channelDetailsInvitePeople => 'הזמנת אנשים';

  @override
  String get channelDetailsCopyLink => 'העתקת קישור';

  @override
  String get channelMenuCopyChannelLink => 'העתקת קישור לערוץ';

  @override
  String get channelMenuCopyRedirectLink => 'העתק קישור הפניה';

  @override
  String get channelDetailsAddFriendsToGroup => 'הוספת חברים לקבוצה';

  @override
  String get channelDetailsGroupInvites => 'הזמנות לקבוצה';

  @override
  String get channelDetailsEditChannel => 'עריכת ערוץ';

  @override
  String get channelDetailsDeleteChannel => 'מחיקת ערוץ';

  @override
  String get channelSettingsEditCategory => 'עריכת קטגוריה';

  @override
  String get channelSettingsTabOverview => 'סקירה כללית';

  @override
  String get channelSettingsTabPermissions => 'הרשאות';

  @override
  String get channelSettingsTabInvites => 'הזמנות';

  @override
  String get channelSettingsTabWebhooks => 'וובהוקים';

  @override
  String get channelSettingsDeleteChannel => 'מחיקת ערוץ';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'האם אתה בטוח שברצונך למחוק את $channelName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'האם אתה בטוח שברצונך למחוק את $categoryName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get channelSettingsDeleteCategory => 'מחיקת קטגוריה';

  @override
  String get channelSettingsChannelUpdated => 'הערוץ עודכן';

  @override
  String get channelSettingsChannelName => 'שם הערוץ';

  @override
  String get channelSettingsCategoryName => 'שם הקטגוריה';

  @override
  String get channelSettingsMyCategory => 'הקטגוריה שלי';

  @override
  String get categoryExpandCategory => 'הרחבת קטגוריה';

  @override
  String get categoryCollapseCategory => 'כיווץ קטגוריה';

  @override
  String get categoryExpandAllCategories => 'הרחבת כל הקטגוריות';

  @override
  String get categoryCollapseAllCategories => 'כיווץ כל הקטגוריות';

  @override
  String get categoryMuteCategory => 'השתקת קטגוריה';

  @override
  String get categoryUnmuteCategory => 'בטל השתקת קטגוריה';

  @override
  String get categoryCopyCategoryId => 'העתקת מזהה קטגוריה';

  @override
  String get categoryIdCopied => 'מזהה הקטגוריה הועתק';

  @override
  String get channelSettingsChannelNamePlaceholder => 'כללי';

  @override
  String get channelSettingsUrl => 'כתובת URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'נושא';

  @override
  String get channelSettingsTopicPlaceholder => 'הוסף נושא לערוץ זה';

  @override
  String get channelSettingsInsertEmoji => 'הוספת אימוג\'י';

  @override
  String get channelSettingsTopicTooLongTitle => 'נושא הערוץ ארוך מדי.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'יש לקצר את הנושא ולנסות שוב.';

  @override
  String get channelSettingsSlowmode => 'מצב איטי';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'המתנה בין הודעות. \"$bypassSlowmodePermissionLabel\" יכול לעקוף זאת.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'כבוי';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds שניות';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes דקות';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours שעות';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute דקה';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour שעה';
  }

  @override
  String get channelSettingsVoiceQuality => 'איכות קול';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'סיביות גבוהה יותר = איכות טובה יותר ושימוש גבוה יותר ברוחב פס.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits קילו-ביט/שנייה';
  }

  @override
  String get channelSettingsParticipantLimit => 'מגבלת משתתפים';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'מקסימום חברים שיכולים להצטרף בבת אחת. 0 פירושו ללא הגבלה.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים',
      one: 'משתתף אחד',
      zero: '∞ ללא הגבלה',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'מגבלת חיבורים';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'מספר החיבורים הפעילים המקסימלי שחבר אחד יכול להשאיר בערוץ זה.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חיבורים',
      one: 'חיבור אחד',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'אזור קולי';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'בחר אזור קול עבור ערוץ זה. אוטומטי משתמש באזור הקרוב ביותר.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'אוטומטי';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'לא ניתן לטעון אזורים קוליים';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'נסה שוב בעוד רגע.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'שנה את ההגדרה ברמת $scopeLevel עבור ערוץ זה. תוכן למבוגרים מוצג מאחורי שער לפני הכניסה.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'ירושה';

  @override
  String get channelSettingsMatureContentOn => 'פעיל';

  @override
  String get channelSettingsMatureContentOff => 'כבוי';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'מסמן ערוץ זה לתוכן למבוגרים.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'השאר ערוץ זה פתוח לתוכן למבוגרים.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'ירושה מ-$inheritedSourceLabel: מופעל';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'בירושה מ-$inheritedSourceLabel: כבוי';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'קטגוריה';

  @override
  String get channelSettingsMatureContentCommunityScope => 'קהילה';

  @override
  String get channelSettingsContentWarningToggle => 'הצג אזהרת תוכן בערוץ זה';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'מפעיל הנחיה להסכמה לפני הכניסה לערוץ זה.';

  @override
  String get channelSettingsContentWarningText => 'טקסט אזהרה מותאם אישית';

  @override
  String get channelSettingsContentWarningDefault => 'יש כאן תוכן רגיש.';

  @override
  String get channelSettingsUnknownRole => 'תפקיד לא ידוע';

  @override
  String get channelSettingsUnknownUser => 'משתמש לא ידוע';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'עקיפות גישה';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'עריכת גישה עבור $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => 'חזרה לעקיפות';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'הגדרת גישת הבסיס לערוץ זה';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'הגדרת עקיפות הרשאות עבור תפקיד זה';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'הגדרת עקיפות הרשאות עבור חבר זה';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'חיפוש הרשאות…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'גישת הערוץ עודכנה';

  @override
  String get channelSettingsPermissionsTitle => 'בקרת גישה';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'הערוץ הזה מסונכרן עם הקטגוריה הראשית ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'הערוץ הזה לא מסונכרן עם הקטגוריה הראשית ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'סנכרן עם קטגוריה';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'הערוץ סונכרן עם קטגוריית האב';

  @override
  String get channelSettingsPermissionsAddOverride => 'הוספת עקיפה';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'חיפוש תפקידים או חברים…';

  @override
  String get channelSettingsDeleteInvite => 'מחיקת הזמנה';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'למחוק את ההזמנה הזו? לא ניתן לבטל פעולה זו.';

  @override
  String get channelSettingsCopyInviteCode => 'העתקת קוד הזמנה';

  @override
  String get channelSettingsCopyInviteUrl => 'העתקת כתובת ה-URL של ההזמנה';

  @override
  String get channelSettingsWebhookCreated => 'Webhook נוצר';

  @override
  String get channelSettingsWebhookCreateFailed => 'יצירת ה-webhook נכשלה';

  @override
  String get channelSettingsCreateWebhook => 'יצירת webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'נהל קישורי הזמנה עבור ערוץ זה.';

  @override
  String get channelSettingsInvitesCreate => 'יצירת הזמנה';

  @override
  String get channelSettingsInvitesEmpty => 'אין קישורי הזמנה';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'לערוץ הזה אין עדיין קישורי הזמנה. צור קישור כדי להזמין אנשים לערוץ.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'אירעה שגיאה בטעינת קישורי ההזמנה לערוץ זה. יש לנסות שוב.';

  @override
  String get channelSettingsWebhooksDescription =>
      'ניהול webhooks נכנסים שיכולים לפרסם הודעות בערוץ זה.';

  @override
  String get channelSettingsWebhooksEmpty => 'אין webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'אין webhooks מוגדרים לערוץ זה. צור webhook כדי לאפשר לאפליקציות חיצוניות לפרסם הודעות.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'ערוץ זה אינו תומך ב-webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'את/ה זקוק/ה להרשאת \"$permission\" כדי להציג ולערוך Webhooks עבור ערוץ זה.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'טעינת ה-webhooks נכשלה';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'אירעה שגיאה בטעינת ה-webhooks עבור ערוץ זה. יש לנסות שוב.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'נוצר על ידי $creator בתאריך $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'תמונת פרופיל';

  @override
  String get channelSettingsWebhooksUploadImage => 'העלאת תמונה';

  @override
  String get channelSettingsWebhooksRemove => 'הסר';

  @override
  String get channelSettingsWebhooksName => 'שם';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'שם ה-Webhook';

  @override
  String get channelSettingsWebhooksChannel => 'ערוץ';

  @override
  String get channelSettingsWebhooksUrl => 'כתובת URL של Webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'העתקת כתובת ה-URL של ה-webhook';

  @override
  String get channelSettingsWebhooksDelete => 'מחיקת webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'לא ניתן היה למחוק את ה-webhook הזה';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'למחוק את הווב-הוק הזה? לא ניתן לבטל.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'נסה שוב בעוד רגע.';

  @override
  String get channelMenuOpenChat => 'פתח צ\'אט';

  @override
  String get channelMenuDuplicateChannel => 'שכפול ערוץ';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'הערוץ החדש ישתמש בהרשאות של $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'ערוץ הקול החדש ישתמש בהרשאות, במגבלת המשתמשים ובקצב הסיביות של $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'העברה לקטגוריה';

  @override
  String get channelMenuNoCategory => 'ללא קטגוריה';

  @override
  String get channelMoveCategoryFullTitle => 'הקטגוריה מלאה';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'קטגוריה זו כבר מכילה את המספר המרבי של $maxChannelsPerCategory ערוצים.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'איפוס מצב הסכמה לתוכן למבוגרים';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'למחוק את ההודעות שלך בערוץ זה?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה ששלחת אי פעם בערוץ זה. לא ניתן לבטל פעולה זו.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'מחיקת ההודעות שלי';

  @override
  String get channelMenuDeletedYourMessages => 'ההודעות שלך נמחקו';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'לא ניתן היה למחוק את ההודעות שלך';

  @override
  String get channelDetailsSystemMessage => 'הודעת מערכת';

  @override
  String get channelDetailsTextChannel => 'ערוץ טקסט';

  @override
  String get channelDetailsVoiceChannel => 'ערוץ קולי';

  @override
  String get channelDetailsCategory => 'קטגוריה';

  @override
  String get channelDetailsLinkChannel => 'קישור לערוץ';

  @override
  String get channelDetailsGenericChannel => 'ערוץ';

  @override
  String get channelDetailsMutedConversation => 'שיחה מושתקת';

  @override
  String get channelDetailsUnmutedConversation => 'השיחה לא מושתקת';

  @override
  String get channelDetailsMutedChannel => 'ערוץ מושתק';

  @override
  String get channelDetailsUnmutedChannel => 'הערוץ הושקט';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'הגדרות ההתראות עודכנו';

  @override
  String get channelDetailsTabMembers => 'חברים';

  @override
  String get channelDetailsTabPins => 'הודעות מוצמדות';

  @override
  String get channelDetailsActionMute => 'השתק';

  @override
  String get channelDetailsActionUnmute => 'בטל השתקה';

  @override
  String get channelDetailsActionSearch => 'חיפוש';

  @override
  String get channelDetailsActionMore => 'עוד';

  @override
  String get channelDetailsMembersEmptyTitle => 'אין חברים להצגה';

  @override
  String get channelDetailsMembersEmptyBody =>
      'חברים יופיעו כאן ברגע שנתוני הקהילה ייטענו.';

  @override
  String get memberListPermissionDeniedTitle => 'אינך יכול לצפות בחברים';

  @override
  String get memberListPermissionDeniedBody =>
      'אינך יכול להציג את חברי הערוץ הזה בקהילה זו';

  @override
  String get memberListUnavailableTitle => 'רשימת החברים אינה זמינה';

  @override
  String get memberListUnavailableBody =>
      'רשימות החברים אינן זמינות זמנית בקהילה זו';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'לא ניתן היה לטעון את הפינים';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'חברים עם ההרשאה \"נעץ הודעות\" יכולים לנעוץ הודעות שכולם יוכלו לראות.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'אפשר להצמיד הודעות בשיחה זו כדי שכולם יוכלו לראות.';

  @override
  String get channelDetailsPinsEndReached => 'הגעת לסוף';

  @override
  String get channelHeaderPinnedMessages => 'הודעות מוצמדות';

  @override
  String get channelHeaderPinnedMessagesUnread => 'הודעות מוצמדות, שלא נקראו';

  @override
  String get channelHeaderMemberList => 'רשימת חברים';

  @override
  String get channelHeaderInbox => 'תיבת דואר נכנס';

  @override
  String get channelHeaderNotificationSettingsMuted => 'הגדרות התראות, מושתק';

  @override
  String get channelHeaderOpenDetails => 'פתיחת פרטי הערוץ';

  @override
  String get channelDetailsSearchTitle => 'חיפוש';

  @override
  String get channelDetailsSearchHint => 'חיפוש הודעות';

  @override
  String get channelDetailsSearchFilterFrom => 'מאת';

  @override
  String get channelDetailsSearchFilterHas => 'מכיל';

  @override
  String get channelDetailsSearchFilterIn => 'בערוץ';

  @override
  String get channelDetailsSearchFilterMentions => 'אזכורים';

  @override
  String get channelDetailsSearchFilterMore => 'עוד';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'פעיל';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count ערוצים';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count משתמשים';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'משתמש';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'בוט';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'וובהוק';

  @override
  String get channelDetailsSearchFilterByChannel => 'סינון לפי ערוץ';

  @override
  String get channelDetailsSearchChannelsHint => 'חיפוש ערוצים';

  @override
  String get channelDetailsSearchChannelsEmpty => 'לא נמצאו ערוצים';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'נעוץ';

  @override
  String get channelDetailsSearchPinnedTrue => 'רק מוצמדים';

  @override
  String get channelDetailsSearchPinnedFalse => 'החרג סיכות';

  @override
  String get channelDetailsSearchClearFilter => 'נקה';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'סוג מחבר';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'תאריך';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'מצב תאריך';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'בחר תאריך';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'קישור לשם המתחם';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'שם הקובץ מכיל';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'סוג קובץ';

  @override
  String get channelDetailsSearchContentPoll => 'סקר';

  @override
  String get channelDetailsSearchContentPollDescription => 'הודעות עם סקר';

  @override
  String get channelDetailsSearchContentForward => 'העברה';

  @override
  String get channelDetailsSearchContentForwardDescription => 'הודעות שהועברו';

  @override
  String get channelDetailsSearchFilterSort => 'מיון';

  @override
  String get channelHeaderSearchFiltersTitle => 'מסנני חיפוש';

  @override
  String get channelHeaderSearchRecentTitle => 'חיפושים אחרונים';

  @override
  String get channelHeaderSearchUsersTitle => 'משתמשים';

  @override
  String get channelHeaderSearchChannelsTitle => 'ערוצים';

  @override
  String get channelHeaderSearchValuesTitle => 'ערכים';

  @override
  String get channelHeaderSearchDatesTitle => 'תאריכים';

  @override
  String get channelHeaderSearchDefaultBadge => 'ברירת מחדל';

  @override
  String get channelHeaderSearchClearHistory => 'נקה';

  @override
  String get channelSearchRemoveRecent => 'הסרה מהחיפושים האחרונים';

  @override
  String get channelSearchFiltersButton => 'מסננים';

  @override
  String get channelSearchFilterMenuTitle => 'סינון תוצאות';

  @override
  String get channelSearchFilterFromLabel => 'מאדם מסוים';

  @override
  String get channelSearchFilterMentionsLabel => 'מזכיר אדם מסוים';

  @override
  String get channelSearchFilterHasLabel => 'מכיל קישור, קובץ או הטמעה';

  @override
  String get channelSearchFilterInLabel => 'בערוץ מסוים';

  @override
  String get channelSearchFilterDuringLabel => 'נשלח בתאריך מסוים';

  @override
  String get channelSearchFilterBeforeLabel => 'נשלח לפני תאריך';

  @override
  String get channelSearchFilterAfterLabel => 'נשלח אחרי תאריך';

  @override
  String get channelSearchFilterPinnedLabel => 'מוצמד או לא מוצמד';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'לפי סוג השולח';

  @override
  String get channelSearchDateToday => 'היום';

  @override
  String get channelSearchDateYesterday => 'אתמול';

  @override
  String get channelSearchTabMessages => 'הודעות';

  @override
  String get channelSearchTabImages => 'תמונות';

  @override
  String get channelSearchTabPins => 'הודעות מוצמדות';

  @override
  String get channelSearchTabLinks => 'קישורים';

  @override
  String get channelSearchTabFiles => 'קבצים';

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
  String get channelHeaderSearchFilterDescFrom => 'משתמש';

  @override
  String get channelHeaderSearchFilterDescMentions => 'משתמש';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'קישור, הטמעה, תמונה, וידאו, צליל, קובץ, מדבקה, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescOn => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescDuring => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescAfter => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescIn => 'ערוץ';

  @override
  String get channelHeaderSearchFilterDescPinned => 'אמת או שקר';

  @override
  String get channelHeaderSearchFilterDescAuthorType => 'משתמש, בוט או ווב-הוק';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'שם מארח, לדוגמה example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'חלק משם קובץ מצורף';

  @override
  String get channelHeaderSearchFilterDescFileType => 'סיומת קובץ, לדוגמה png';

  @override
  String get channelHeaderSearchFilterDescSort => 'חותמת זמן או רלוונטיות';

  @override
  String get channelHeaderSearchFilterDescOrder => 'עולה או יורד';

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
      other: '$countString תוצאות',
      one: 'תוצאה אחת',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'סינון לפי משתמש';

  @override
  String get channelDetailsSearchFilterByContent => 'סינון לפי תוכן';

  @override
  String get channelDetailsSearchSortBy => 'מיון תוצאות לפי';

  @override
  String get channelDetailsSearchIn => 'חיפוש בתוך';

  @override
  String get channelDetailsSearchEmptyTitle => 'חפש בשיחה זו';

  @override
  String get channelDetailsSearchEmptyBody =>
      'הקלד טקסט, שם מחבר או מסנן תוכן כדי למצוא הודעות.';

  @override
  String get channelDetailsSearchIndexingTitle => 'ההודעות באינדקס';

  @override
  String get channelDetailsSearchIndexingBody =>
      'נסה שוב בעוד זמן קצר לאחר שהחיפוש יסיים לאנדקס את ההיקף הזה.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'אין תוצאות';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'נסה מונחי חיפוש או מסננים אחרים.';

  @override
  String get channelDetailsMembersOnline => 'מחובר';

  @override
  String get channelDetailsMembersOffline => 'לא מחובר';

  @override
  String get channelDetailsMemberYou => 'אתה';

  @override
  String get channelDetailsSearchUsersHint => 'חיפוש משתמשים';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'הקלד כדי לחפש חברים';

  @override
  String get channelDetailsSearchUsersEmpty => 'לא נמצאו משתמשים';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'אין משתמשים זמינים';

  @override
  String get channelDetailsDone => 'בוצע';

  @override
  String get channelDetailsHasFilterPrompt => 'הצג הודעות שמכילות:';

  @override
  String get channelDetailsRetry => 'נסה שוב';

  @override
  String get channelDetailsPinnedMessageTitle => 'הודעה נעוצה';

  @override
  String get channelDetailsSearchResultTitle => 'תוצאת חיפוש';

  @override
  String get channelDetailsJumpToMessage => 'קפיצה להודעה';

  @override
  String get channelDetailsUnpinMessage => 'בטל הצמדת הודעה';

  @override
  String get channelDetailsCopyMessageLink => 'העתקת קישור להודעה';

  @override
  String get channelDetailsCopyMessageId => 'העתקת מזהה הודעה';

  @override
  String get channelDetailsMessageUnpinned => 'הצמדת ההודעה בוטלה';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'הקהילה הנוכחית';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'הצ\'אט הנוכחי';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'כל הקהילות';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'כל ההודעות הפרטיות בלבד';

  @override
  String get channelDetailsSearchScopeAllDms => 'כל ההודעות הפרטיות';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'הודעות פרטיות פתוחות בלבד';

  @override
  String get channelDetailsSearchScopeOpenDms => 'הודעות פרטיות פתוחות';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'כל ההודעות הפרטיות + הקהילות';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'הודעות פרטיות פתוחות + קהילות';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'חפש רק בקהילה הנוכחית';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'חפש רק בצ\'אט הנוכחי';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'בכל הקהילות שבהן אתה חבר';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'רק בכל ההודעות הפרטיות שהיו לך אי פעם';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'בכל ההודעות הפרטיות שהיו לך אי פעם';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'בכל ההודעות הישירות הפתוחות שלך בלבד';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'בכל ההודעות הישירות הפתוחות שלך';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'בכל ההודעות הישירות שהיית בהן + בכל הקהילות שאתה חבר בהן כעת';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'בכל ההודעות הישירות הפתוחות שלך + בכל הקהילות שבהן אתה חבר';

  @override
  String get channelDetailsSearchSortNewest => 'החדשים ביותר תחילה';

  @override
  String get channelDetailsSearchSortOldest => 'הישנים ביותר תחילה';

  @override
  String get channelDetailsSearchSortRelevance => 'הכי רלוונטי';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'הצג את ההודעות החדשות ביותר קודם';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'הצג את ההודעות הישנות ביותר קודם';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'הצג את ההודעות הרלוונטיות ביותר תחילה';

  @override
  String get channelDetailsSearchContentImage => 'העלאת תמונה';

  @override
  String get channelDetailsSearchContentVideo => 'העלאת סרטון';

  @override
  String get channelDetailsSearchContentAudio => 'העלאת שמע';

  @override
  String get channelDetailsSearchContentFile => 'העלאת קובץ';

  @override
  String get channelDetailsSearchContentLink => 'קישור';

  @override
  String get channelDetailsSearchContentEmbed =>
      'תצוגה מקדימה של קישור או הטמעה';

  @override
  String get channelDetailsSearchContentSticker => 'מדבקה';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'קבצי תמונה שהועלו בלבד';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'קבצי וידאו שהועלו בלבד';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'קבצי שמע שהועלו בלבד';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'כל קובץ מצורף שהועלה';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'כתובת URL שהוקלדה בטקסט ההודעה';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'תצוגות מקדימות של קישורים והטמעות עשירות, לא קבצים שהועלו';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'מדבקה מצורפת להודעה';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count סוגים';
  }

  @override
  String get personalNotesTitle => 'הערות אישיות';

  @override
  String get personalNotesSubtitle => 'המרחב הפרטי שלך למחשבות ותזכורות';

  @override
  String groupDmWelcome(String displayName) {
    return 'ברוכים הבאים ל-$displayName. הוסיפו חברים כדי להפעיל את הקבוצה.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'עריכת קבוצה';

  @override
  String get groupDmWelcomeAddFriends => 'הוספת חברים לקבוצה';

  @override
  String get dmGroupInvites => 'הזמנות';

  @override
  String get groupDmEditTitle => 'עריכת קבוצה';

  @override
  String get groupDmGroupName => 'שם הקבוצה';

  @override
  String get groupDmMyGroup => 'הקבוצה שלי';

  @override
  String get groupDmGroupNameMaxLength =>
      'שם הקבוצה לא יכול לעלות על 100 תווים';

  @override
  String get groupDmGroupIcon => 'אייקון הקבוצה';

  @override
  String get groupDmUploadIcon => 'העלאת אייקון';

  @override
  String get groupDmChangeIcon => 'שינוי אייקון';

  @override
  String get groupDmRemoveIcon => 'הסר אייקון';

  @override
  String get groupDmUpdated => 'הקבוצה עודכנה';

  @override
  String get groupDmUpdateFailed => 'לא ניתן לעדכן את הקבוצה. נסה שוב.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'אייקונים מונפשים אינם נתמכים. השתמש בתמונה סטטית.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'אייקונים מונפשים אינם נתמכים';

  @override
  String get groupDmIconFileTooLargeTitle => 'קובץ הסמל גדול מדי';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'קובץ הסמל גדול מדי. בחר קובץ שגודלו קטן מ- $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'פורמט אייקון לא נתמך';

  @override
  String get groupDmUnsupportedIconFormatBody => 'סוג קובץ לא נתמך.';

  @override
  String get groupDmInvalidImage => 'תמונה לא תקינה';

  @override
  String get groupDmInvalidImageBody =>
      'התמונה הזו אינה תקינה. יש לנסות תמונה אחרת.';

  @override
  String get groupDmAddFriends => 'הוספה';

  @override
  String get groupDmOrSendInvite => 'או שלח הזמנה לחבר:';

  @override
  String get groupDmGenerateInviteLink => 'יצירת קישור הזמנה';

  @override
  String get groupDmCreateInvite => 'יצירה';

  @override
  String get groupDmInviteExpires24Hours => 'ההזמנה שלך תפוג בעוד 24 שעות';

  @override
  String get groupDmAddFriendFailed =>
      'לא ניתן היה להוסיף את החבר הזה לקבוצה. יש לנסות שוב.';

  @override
  String get groupDmGroupFull =>
      'הקבוצה הזו מלאה. הסר מישהו לפני הוספת אנשים נוספים.';

  @override
  String get groupDmRateLimited => 'אתה פועל מהר מדי. המתן רגע ונסה שוב.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'לא ניתן ליצור קישור הזמנה. יש לנסות שוב.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'לא ניתן היה ליצור קישור הזמנה. נסה שוב.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'אין לך הרשאה ליצור הזמנה בערוץ זה.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'הקהילה הגיעה למגבלת ההזמנות שלה.';

  @override
  String get groupDmCopyInviteFailed => 'העתקת קישור ההזמנה נכשלה';

  @override
  String get groupDmInvitesOwnerOnly => 'רק בעל הקבוצה יכול לנהל הזמנות.';

  @override
  String get groupDmNoInvitesCreated => 'לא נוצרו הזמנות';

  @override
  String get groupDmLoadingInvites => 'טוען הזמנות...';

  @override
  String get groupDmInvitesLoadFailed => 'טעינת ההזמנות נכשלה. יש לנסות שוב.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'לבטל את ההזמנה הזו? הפעולה אינה הפיכה.';

  @override
  String get groupDmInviteRevoked => 'ההזמנה בוטלה';

  @override
  String get groupDmRemoveFromGroup => 'הסר מהקבוצה';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'להסיר את $userName מהקבוצה?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'הסר';

  @override
  String get groupDmRemovedFromGroup => 'הוסר/ה מהקבוצה';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName עדיין בקבוצה. נסה שוב בעוד רגע.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'נוצר על ידי $name. פג תוקף בעוד $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'זה ההתחלה של $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'שלח לעצמך הודעה';

  @override
  String channelComposerHint(String channelName) {
    return 'הודעה אל #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'הודעה ל-@$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'הודעה אל $groupName';
  }

  @override
  String get groupDmComposerHint => 'קבוצת הודעות';

  @override
  String get composerHint => 'הודעה';

  @override
  String get composerOpenExpressionPicker => 'פתח את בורר ההבעות';

  @override
  String get composerShowKeyboard => 'הצג מקלדת';

  @override
  String get composerCloseAttachmentPanel => 'סגור את בורר הקבצים המצורפים';

  @override
  String get composerSendMessage => 'שליחת הודעה';

  @override
  String get chatAttachmentPanelPhotos => 'תמונות';

  @override
  String get chatAttachmentPanelFiles => 'קבצים';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'נדרשת גישה לספריית התמונות';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'אפשר גישה לספריית התמונות כדי לעיין ולצרף תמונות וסרטונים אחרונים.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'פתח הגדרות';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'מוצגות כאן רק תמונות וסרטונים שבחרת לשתף.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'נהל';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', בשליחה';

  @override
  String get messageAccessibilityFailedSuffix => ', נשלח נכשל';

  @override
  String get messageAccessibilityAttachmentSummary => 'קובץ מצורף';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count קבצים מצורפים';
  }

  @override
  String get messageAccessibilityImageSummary => 'תמונה';

  @override
  String get messageAccessibilityVideoSummary => 'סרטון';

  @override
  String get messageAccessibilityAudioSummary => 'קובץ שמע';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'מדבקה $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'קובץ $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'קובץ מצורף מוסתר';

  @override
  String get messageAccessibilityEmbedSummary => 'הטמעה';

  @override
  String get messageAccessibilityEmptySummary => 'הודעה';

  @override
  String get personalNotesPrivateSpace => 'המרחב הפרטי שלך';

  @override
  String get purgePersonalNotes => 'מחיקת ההערות האישיות';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה וקובץ מצורף בהערות האישיות שלך. לא ניתן יהיה לבטל פעולה זו.';

  @override
  String get purgePersonalNotesConfirmButton => 'מחיקה';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'הודעות נמחקו מהערות אישיות: $count';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'ההערות האישיות כבר היו ריקות';

  @override
  String get purgePersonalNotesFailed => 'לא ניתן היה לנקות את ההערות האישיות';

  @override
  String get userSettingsGroupYourAccount => 'החשבון שלך';

  @override
  String get userSettingsGroupBilling => 'חיוב';

  @override
  String get userSettingsGroupApplication => 'אפליקציה';

  @override
  String get userSettingsGroupDeveloper => 'מפתח';

  @override
  String get userSettingsGroupStaffOnly => 'לצוות בלבד';

  @override
  String get userSettingsSearchPlaceholder => 'חפש הגדרות...';

  @override
  String get userSettingsSearchClear => 'נקה חיפוש';

  @override
  String get userSettingsSearchNoResults => 'לא נמצאו הגדרות';

  @override
  String get userSettingsCopyLinkToSection => 'העתקת קישור למקטע';

  @override
  String get userSettingsCopyLinkToPage => 'העתקת קישור לדף';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'דף $productName';
  }

  @override
  String get userSettingsNavProfile => 'פרופיל';

  @override
  String get userSettingsNavSecurityLogin => 'אבטחה וכניסה';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'מתנות';

  @override
  String get giftSettingsClaimAccountTitle => 'תבע את החשבון שלך';

  @override
  String get giftSettingsClaimAccountDescription =>
      'אמת את חשבונך כדי לממש או לנהל קודי מתנה של Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'מימוש מתנה';

  @override
  String get giftSettingsRedeemDescription =>
      'הזן קוד מתנה כדי לממש Plutonium לחשבונך.';

  @override
  String get giftSettingsRedeemPlaceholder => 'הזן קוד מתנה…';

  @override
  String get giftSettingsRedeemButton => 'מימוש';

  @override
  String get giftSettingsRedeemSuccess =>
      'המתנה מומשה בהצלחה. תהנה מה-Plutonium שלך.';

  @override
  String get giftSettingsPurchasedTitle => 'מתנות שנרכשו';

  @override
  String get giftSettingsPurchasedDescription =>
      'נהל את קודי המתנה של Plutonium שרכשת. שתף את כתובת ה-URL של המתנה עם מישהו מיוחד או פדה אותה לעצמך!';

  @override
  String get giftSettingsEmptyTitle => 'אין עדיין מתנות';

  @override
  String get giftSettingsEmptyDescription =>
      'קנו מתנת Plutonium מטאב Plutonium כדי לשתף עם חברים.';

  @override
  String get giftSettingsGoToPlutonium => 'עבור אל Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'טעינת מלאי המתנות נכשלה';

  @override
  String get giftSettingsLoadFailedDescription => 'נסה שוב מאוחר יותר.';

  @override
  String get giftSettingsTryAgain => 'נסה שוב';

  @override
  String get giftSettingsGiftUrl => 'כתובת URL של המתנה';

  @override
  String get giftSettingsCopy => 'העתקה';

  @override
  String get giftSettingsCopied => 'הועתק';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'נרכש ב-$date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'התקבל בתאריך $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'התקבל על ידי $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'המתנה הזו כבר מומשה';

  @override
  String get giftSettingsRedeemForYourself => 'ממש לעצמך';

  @override
  String get giftSettingsShareWithFriend => 'שתף עם חבר';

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
  String get premiumMonthly => 'חודשי';

  @override
  String get premiumYearly => 'שנתי';

  @override
  String get premiumBuyGift => 'קניית מתנה';

  @override
  String get premiumScrollPrompt =>
      'גלול למטה כדי לראות את כל ההטבות הכלולות ב-Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'חינם לעומת Plutonium';

  @override
  String get premiumFreeColumn => 'חינם';

  @override
  String get premiumGiftBannerOne => 'יש לך קוד מתנה חדש שמחכה לך!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'יש לך $count קודי מתנה חדשים שמחכים לך!';
  }

  @override
  String get premiumViewGifts => 'הצגת מתנות';

  @override
  String get premiumReadyToUpgrade => 'מוכן לשדרג?';

  @override
  String get premiumReadyToBuyGift => 'מוכן לקנות מתנה?';

  @override
  String get premiumManageSubscription => 'ניהול המנוי';

  @override
  String get premiumRedeemGiftCode => 'מימוש קוד מתנה';

  @override
  String get premiumGiftBadge => 'מתנה';

  @override
  String get premiumCancelSubscriptionTitle => 'לבטל את המינוי?';

  @override
  String get premiumCancelSubscriptionBody =>
      'ההטבות שלך יישמרו עד לתאריך החידוש הבא שלך, ולאחר מכן תהיה לך תקופת חסד של 3 ימים כדי להירשם מחדש ולשמור את היסטוריית המנוי שלך.';

  @override
  String get premiumCancelSubscriptionConfirm => 'ביטול מינוי';

  @override
  String get premiumPurchaseHistoryTitle => 'היסטוריית רכישות';

  @override
  String get premiumPurchaseHistoryDescription =>
      'החשבוניות האחרונות שלך. כדי לשנות את אמצעי התשלום עבור המנוי שלך, הוסף או בחר אחד בפורטל החיוב והפוך אותו לברירת מחדל.';

  @override
  String get premiumManagePaymentMethods => 'ניהול אמצעי תשלום';

  @override
  String get premiumSelfServeRefundButton => 'החזר רכישה אחרונה';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ברכישה, אתה מסכים ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'ברכישה, אתה מסכים ל<terms>תנאי השירות</terms>.',
      'other': 'ברכישה, אתה מסכים ל<privacy>מדיניות הפרטיות</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ברכישה, הסכמת ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'ברכישה, הסכמת ל<terms>תנאי השירות</terms>.',
      'other': 'ברכישה, הסכמת ל<privacy>מדיניות הפרטיות</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>תנאי שירות</terms> ו<privacy>מדיניות פרטיות</privacy>',
      'terms': '<terms>תנאי שירות</terms>',
      'other': '<privacy>מדיניות פרטיות</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'פעיל עד $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'בתהליך ביטול';

  @override
  String premiumCancelsOn(String date) {
    return 'הביטול יתבצע בתאריך $date. ההטבות יישארו פעילות עד אז.';
  }

  @override
  String get premiumReactivateSubscription => 'הפעל מחדש';

  @override
  String premiumGiftedUntil(String date) {
    return 'מתנה עד $date. לא מתחדש אוטומטית.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'זמן המתנה שלך הסתיים. הירשם כדי להמשיך לקבל את Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'החיוב יתבצע כעת. יתרת זמן המתנה שלך תתווסף לאחר תקופת התשלום, כך שלא תאבד דבר.';

  @override
  String get premiumComparisonFeatureColumn => 'תכונה';

  @override
  String get premiumDisclaimerRefund =>
      'החזרים בשירות עצמי זמינים תוך 3 ימים מהתשלום, פעם ב-30 יום. החזר כספי על מנוי מבטל אותו. רוכשים באיחוד האירופי/באזור הכלכלי האירופי מוותרים בקופה על זכות הביטול בתוך 14 יום כדי לקבל גישה מיידית לתוכן. השתמש בלחצן ההחזר הכספי בתוך האפליקציה במקום בביטול עסקה. ביטולי עסקה עלולים להגביל לצמיתות את החשבון שלך. Stripe מטפלת בתשלום באופן מאובטח. אנחנו לעולם לא רואים את מספר הכרטיס המלא שלך.';

  @override
  String get premiumTermsOfService => 'תנאי שירות';

  @override
  String get premiumPrivacyPolicy => 'מדיניות פרטיות';

  @override
  String get premiumCheckoutStartFailedTitle => 'לא ניתן להתחיל את התשלום';

  @override
  String get premiumCheckoutStartFailedBody =>
      'משהו השתבש במהלך התחלת התשלום. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumPlanUnavailable =>
      'התוכנית הזו אינה זמינה. יש ליצור קשר עם התמיכה.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'התוכנית הזו אינה זמינה. יש ליצור קשר עם מנהלי המערכת של המופע הזה.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'המחירים בגרסה זו של האפליקציה מעט גבוהים יותר, כי $percent מכל תשלום מיועדים לעלות ההפצה שלה.';
  }

  @override
  String get premiumCompletePaymentTitle => 'השלם תשלום';

  @override
  String get premiumCompletePaymentBody =>
      'אתה מועבר כעת ל-Stripe להשלמת התשלום. חזור ל-Fluxer לאחר שתסיים.';

  @override
  String get premiumChoosePaymentMethodTitle => 'בחירת אמצעי תשלום';

  @override
  String get premiumPixPaymentPromptDescription =>
      'שלם באמצעות Pix אוטומטי כדי לאשר חיובים חוזרים ישירות מהבנק הברזילאי שלך. לחלופין, בחר להשתמש בכרטיס כדי להזין פרטי כרטיס אשראי במסך הבא של Stripe.';

  @override
  String get premiumUsePix => 'השתמש בפיקס';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'שלם באמצעות UPI כדי להגדיר הוראת קבע תואמת RBI מבנק הודי. לחלופין, בחר השתמש בכרטיס כדי להזין פרטי כרטיס אשראי במסך הבא של Stripe.';

  @override
  String get premiumUseUpi => 'השתמש ב-UPI';

  @override
  String get premiumUseCard => 'שימוש בכרטיס';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'לא ניתן לפתוח את פורטל החיוב';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'משהו השתבש בעת פתיחת פורטל החיוב. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumAlreadyVisionaryTitle => 'אתה כבר Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary כבר כולל גישה קבועה, ולכן אין צורך במנוי מתחדש. עדיין אפשר לקנות מתנות לאחרים.';

  @override
  String get premiumExistingSubscriptionTitle => 'המנוי כבר קיים';

  @override
  String get premiumExistingSubscriptionBody =>
      'מצאנו מנוי קיים של Fluxer Plutonium עבור חשבון זה. נהלו אותו בפורטל החיוב המאובטח כדי לעדכן פרטי תשלום או לבדוק את סטטוס החידוש. אם שילמתם זה עתה, המתינו דקה ופתחו מחדש את הדף הזה.';

  @override
  String get premiumPurchasesDisabledTitle => 'רכישות אינן זמינות';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'הרכישות מושבתות עבור חשבון זה. צור קשר עם $supportEmail אם זה נראה שגוי.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'הרכישות מושבתות עבור חשבון זה. צור קשר עם מנהלי המערכת של המופע הזה אם זה נראה שגוי.';

  @override
  String get premiumClaimAccountToPurchase =>
      'אמת את חשבונך כדי לרכוש Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'עליך לאמת את כתובת הדוא\"ל שלך לפני שתוכל לרכוש Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'קהילות';

  @override
  String get premiumPerkMessageCharacterLimit => 'מגבלת תווים בהודעה';

  @override
  String get premiumPerkFileUploadSize => 'גודל קובץ להעלאה';

  @override
  String get premiumPerkUseAnimatedEmojis => 'שימוש באימוג\'י מונפשים';

  @override
  String get premiumPerkVideoQuality => 'איכות וידאו';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'תמונות פרופיל ובאנרים מונפשים';

  @override
  String get premiumPerkEarlyAccess => 'גישה מוקדמת לתכונות חדשות';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'עד 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly או $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'או';

  @override
  String get storePlutoniumManageHeading => 'המנוי שלך';

  @override
  String get storePlutoniumCompareProfile => 'פרופיל נפרד לכל קהילה';

  @override
  String get storePlutoniumCompareBadge => 'תג מנוי בפרופיל שלך';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'רקעים לשיחות וידאו שתוכל לשמור';

  @override
  String get storePlutoniumCompareCommunities => 'קהילות שתוכל להצטרף אליהן';

  @override
  String get storePlutoniumCompareCharacters => 'תווים בהודעה בודדת';

  @override
  String get storePlutoniumCompareUpload => 'הקובץ הגדול ביותר שניתן להעלות';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'השתמש באימוג\'י מונפשים בהודעות';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'השתמש באימוג\'י ומדבקות מותאמים אישית בכל קהילה';

  @override
  String get storePlutoniumCompareAvatar => 'תמונת פרופיל וכרזת פרופיל מונפשות';

  @override
  String get storePlutoniumCompareThemes =>
      'ערכות נושא מותאמות אישית לאפליקציה';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'למידע נוסף על Visionary.';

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
      'אימוג\'י ומדבקות מותאמים אישית בכל צ\'אט';

  @override
  String get storePlutoniumHighlightProfile =>
      'פרופיל מונפש, תג ומספר 4-ספרתי מותאם אישית';

  @override
  String get storePlutoniumHighlightCommunityProfile => 'פרופיל נפרד לכל קהילה';

  @override
  String get storePlutoniumHighlightsMore => 'ועוד';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'מתחדש אוטומטית דרך Google Play עד שתבטל.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'מתחדש אוטומטית דרך App Store עד לביטול.';

  @override
  String get storePlutoniumAppleEula =>
      'תנאי השימוש הסטנדרטיים של Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'שחזור רכישות';

  @override
  String get storePlutoniumRestoreDone => 'המנוי שלך ל-Plutonium שוחזר.';

  @override
  String get storePlutoniumRestoreNothing =>
      'אין מנוי Plutonium לשחזור עבור ה-Apple Account הזה.';

  @override
  String get storePlutoniumRestoreFailed =>
      'לא ניתן היה לשחזר רכישות. נסה שוב בעוד רגע.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'כבר יש לך מנוי ל-Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'ה-Apple Account במכשיר הזה כבר משלם על Plutonium בחשבון Fluxer אחר.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium לא נוסף';

  @override
  String get storePlutoniumClaimFailedBody =>
      'ה-App Store אישר את הרכישה שלך, אבל לא ניתן היה להוסיף את Plutonium לחשבון הזה. הקש על \"שחזור רכישות\" כדי לנסות שוב, או פנה לתמיכה אם זה עדיין לא עובד.';

  @override
  String get storePlutoniumWaiting =>
      'הרכישה התקבלה. Plutonium יופיע כאן לאחר הפעלתו.';

  @override
  String get storePlutoniumApprovalPending =>
      'הרכישה שלך ממתינה לאישור. Plutonium יתווסף לחשבון שלך ברגע שהיא תאושר.';

  @override
  String get storePlutoniumLoadFailed =>
      'לא ניתן היה לטעון את התוכניות של Plutonium. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get storePlutoniumRetry => 'נסה שוב';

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
      'Visionary כבר כולל גישה קבועה, כך שאין צורך במנוי חוזר.';

  @override
  String get userSettingsNavPrivacyDashboard => 'לוח הבקרה של פרטיות';

  @override
  String get userSettingsNavAuthorizedApps => 'אפליקציות מורשות';

  @override
  String get userSettingsNavBlockedUsers => 'משתמשים חסומים';

  @override
  String get userSettingsNavLinkedDevices => 'מכשירים מקושרים';

  @override
  String get userSettingsNavConnections => 'חיבורים';

  @override
  String get userSettingsNavLookAndFeel => 'מראה ותחושה';

  @override
  String get userSettingsNavAccessibility => 'נגישות';

  @override
  String get userSettingsNavChat => 'צ\'אט';

  @override
  String get userSettingsNavAudioAndVideo => 'שמע ווידאו';

  @override
  String get userSettingsNavShortcuts => 'קיצורי דרך';

  @override
  String get audioAndVideoAudioSectionTitle => 'שמע';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'הגדר את המיקרופון, הרמקולים ועיבוד הקול שלך.';

  @override
  String get audioAndVideoVideoSectionTitle => 'וידאו';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'הגדר את איכות המצלמה ושיתוף המסך שלך.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'התנהגות בשיחה';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'שליטה בהנחיות אישור במהלך שיחות קול ווידאו.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'התקן קלט';

  @override
  String get audioAndVideoOutputDeviceLabel => 'התקן פלט';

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
  String get audioAndVideoDefaultDeviceLabel => 'ברירת מחדל';

  @override
  String get audioAndVideoUseSpeakerLabel => 'השתמש ברמקול';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'כשהאפשרות כבויה, השמע יופעל דרך השפופרת או אוזניות מחוברות.';

  @override
  String get audioAndVideoInputVolumeLabel => 'עוצמת קלט';

  @override
  String get audioAndVideoOutputVolumeLabel => 'עוצמת פלט';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'עיבוד קולי';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'קול ממוקד';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'מומלץ. מנקה את המיקרופון שלך לדיבור ברור.';

  @override
  String get audioAndVideoDirectInputLabel => 'קלט ישיר';

  @override
  String get audioAndVideoDirectInputDescription =>
      'שולח את האודיו שלך ללא שינוי. מומלץ אם אתה משתמש בתוכנת אודיו חיצונית.';

  @override
  String get audioAndVideoCustomProfileLabel => 'מותאם אישית';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'התאם כל הגדרה בעצמך: דיכוי רעשים, ביטול הד והגברה.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'דיכוי רעשים';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'ללא';

  @override
  String get audioAndVideoEchoCancellationLabel => 'ביטול הד';

  @override
  String get audioAndVideoAutomaticGainControlLabel => 'בקרת הגברה אוטומטית';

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
  String get audioAndVideoMicTestSectionTitle => 'בדיקת מיקרופון';

  @override
  String get audioAndVideoMicTestStartLabel => 'התחל בדיקת מיקרופון';

  @override
  String get audioAndVideoMicTestStopLabel => 'עצור בדיקת מיקרופון';

  @override
  String get audioAndVideoCameraLabel => 'מצלמה';

  @override
  String get audioAndVideoMirrorCameraLabel => 'שיקוף מצלמה';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'איכות מצלמה';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => 'איכות שיתוף מסך';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'קצב פריימים';

  @override
  String get audioAndVideoFrameRate15Label => '15 פריימים לשנייה';

  @override
  String get audioAndVideoFrameRate30Label => '30 פריימים לשנייה';

  @override
  String get audioAndVideoFrameRate60Label => '60 פריימים לשנייה';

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
      'אל תשאל כשמסתיר/ה את המצלמה שלי';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'אל תשאל כשאני מסתיר את שיתוף המסך שלי';

  @override
  String get userSettingsNavNotifications => 'התראות';

  @override
  String get notificationsGeneralSectionTitle => 'כללי';

  @override
  String get notificationsEnableNotificationsLabel => 'הפעלת התראות';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'קבל התראות כשאתה מקבל הודעות. ייתכן שתצטרך לאפשר התראות עבור $productName בהגדרות המכשיר שלך. לבקרת התראות לפי ערוץ/קהילה, פתח את הגדרות ההתראות מתפריט הקהילה.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'הפעלת התראות בשולחן העבודה';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'משתמש במרכז ההתראות של מערכת ההפעלה. לבקרת התראות לפי ערוץ/קהילה, לחץ לחיצה ימנית על סמל קהילה ופתח את הגדרות ההתראות.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'זמן קצוב לאי-פעילות של התראות דחיפה';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName נמנע משליחת התראות דחיפה למכשירים הניידים שלך כשאתה ליד המחשב. בחר כמה זמן עליך להיות לא פעיל במחשב לפני שתתחיל לקבל התראות דחיפה.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute דקה';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes דקות';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'העדפת אזכור';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'העדפת אזכור בתגובה';

  @override
  String get notificationsMentionNoPreferenceName => 'ללא העדפה';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'העדפת אזכור ב-@';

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
  String get notificationsMentionPreferNoMentionName => 'העדפה ללא אזכור ב-@';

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
  String get notificationsTtsSectionTitle => 'התראות טקסט לדיבור';

  @override
  String get notificationsTtsEnableCommandLabel => 'הפעלת השמעת דיבור /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'אפשר ל-/tts להקריא את ההודעה שלך בקול. השבתת ההגדרה משאירה את הפקודות האלה כטקסט רגיל.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'התאם את מהירות ההשמעה ב ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'נגישות';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'הקראת הודעות אוטומטית';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'ממיר תוכן נכנס לדיבור, בין אם הגיע מ-/tts ובין אם לא.';

  @override
  String get notificationsTtsModeAllChannelsName => 'כל הערוצים';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'הקראת כל הודעה נכנסת, ללא קשר לערוץ הפתוח.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'ערוץ פעיל בלבד';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'מקריא רק את הערוץ שאתה צופה בו. הקריינות עוקבת אחריך בין הערוצים.';

  @override
  String get notificationsTtsModeNeverName => 'ללא הקראה אוטומטית';

  @override
  String get notificationsTtsModeNeverDescription =>
      'לא מקריא דבר אלא אם מישהו מפעיל /tts באופן ידני.';

  @override
  String get notificationsTtsModeAriaLabel => 'הקראת כל ההודעות בקול רם';

  @override
  String get notificationsSoundsSectionTitle => 'צלילים';

  @override
  String get notificationsMasterVolumeLabel => 'עוצמת קול ראשית';

  @override
  String get notificationsMasterVolumeDescription =>
      'קובע את העוצמה לכל אפקט קולי. הגדרות ספציפיות לצלילים בודדים יתעלמו מהגדרה זו.';

  @override
  String get notificationsResetToDefaultVolume => 'איפוס לעוצמת ברירת המחדל';

  @override
  String get notificationsDisableAllSoundsLabel => 'השבתת כל צלילי ההתראות';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'הגדרות צלילי ההתראות הקיימות שלך יישמרו.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'הצג יותר אפקטים קוליים';

  @override
  String get notificationsShowFewerSoundEffects => 'הצג פחות אפקטים קוליים';

  @override
  String get notificationsPreviewSound => 'השמעת צליל';

  @override
  String get notificationsPerSoundVolumeTitle => 'עוצמת קול לכל צליל';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'הגדר עוצמת קול מותאמת אישית לצלילים ספציפיים. צלילים ללא הגדרה מותאמת פועלים לפי עוצמת הקול הראשית.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'הגדרות עוצמת קול מותאמות אישית פעילות: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'בהתאם להגדרות הראשיות • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'איפוס $label לעוצמת קול ראשית';
  }

  @override
  String get notificationsResetAllOverrides =>
      'איפוס כל ההגדרות המותאמות אישית';

  @override
  String notificationsMuteSound(String label) {
    return 'השתק $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'בטל השתקה של $label';
  }

  @override
  String get notificationsSoundMessage => 'התראות על הודעות קהילה';

  @override
  String get notificationsSoundDirectMessage => 'התראות על הודעות פרטיות';

  @override
  String get notificationsSoundSameChannelMessage =>
      'התראות על הודעות מהערוץ הנוכחי';

  @override
  String get notificationsSoundMute => 'השתקת מיקרופון';

  @override
  String get notificationsSoundUnmute => 'ביטול השתקת מיקרופון';

  @override
  String get notificationsSoundDeaf => 'השתקת שמע';

  @override
  String get notificationsSoundUndeaf => 'ביטול השתקת שמע';

  @override
  String get notificationsSoundUserJoin => 'משתמש מצטרף לערוץ';

  @override
  String get notificationsSoundUserLeave => 'משתמש עוזב ערוץ';

  @override
  String get notificationsSoundUserMove => 'המשתמש העביר את הערוץ';

  @override
  String get notificationsSoundViewerJoin => 'צופה מצטרף לשידור';

  @override
  String get notificationsSoundViewerLeave => 'הצופה עזב את השידור';

  @override
  String get notificationsSoundVoiceDisconnect => 'השיחה הקולית נותקה';

  @override
  String get notificationsSoundIncomingRing => 'שיחה נכנסת';

  @override
  String get notificationsSoundCameraOn => 'מצלמה פועלת';

  @override
  String get notificationsSoundCameraOff => 'מצלמה כבויה';

  @override
  String get notificationsSoundScreenShareStart => 'שיתוף מסך התחיל';

  @override
  String get notificationsSoundScreenShareStop => 'שיתוף מסך הופסק';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'לא ניתן לעדכן את פסק הזמן של התראות דחיפה. נסה שוב.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'לא ניתן לעדכן את העדפת האזכור. נסה שוב.';

  @override
  String get notificationsPermissionDeniedTitle => 'ההתראות חסומות';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'לא ניתן היה להפעיל התראות. אפשר הרשאת התראות כדי להמשיך.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'ספק Push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'מפיץ';

  @override
  String get notificationsPushDeliveryDistributorNone => 'לא נבחר';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'בחירת מפיץ';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'שינוי מפיץ ה-Push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'שער';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'ממסר Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'בשימוש';

  @override
  String get notificationsPushDeliveryRelayOff => 'כבוי';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'לא בשימוש';

  @override
  String get notificationsPushRelaySectionTitle => 'ממסר התראות דחיפה';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider מספקת התראות דחיפה רק דרך השירות שלה, ולכן ההתראות למכשיר הזה עוברות דרך הממסר של Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'שימוש בממסר הדחיפה של Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'כיבוי האפשרות הזו מסיר את רישום הדחיפה של המכשיר, והוא יפסיק לקבל התראות דחיפה.';

  @override
  String get pushRelayConsentTitle => 'ממסר התראות דחיפה';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider מספקת התראות דחיפה רק דרך השירות שלה, ולכן ההתראות למכשיר הזה עוברות דרך הממסר של Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'יש לאשר את ';

  @override
  String get pushRelayConsentNoticeLink => 'הודעת הפרטיות של ממסר הדחיפה';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' כדי להפעיל התראות דחיפה במכשיר הזה. צריך לאשר פעם אחת בלבד לכל מכשיר.';

  @override
  String get pushRelayConsentAgree => 'אישור והמשך';

  @override
  String get pushRelayConsentDecline => 'לא עכשיו';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'שפה ושעה';

  @override
  String get languageAndTimeLanguageSectionTitle => 'שפת ממשק';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'בחר את השפה שתשמש בכל האפליקציה';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'פורמט שעה';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'בחר כיצד יוצג הזמן ברחבי האפליקציה';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'בחירת פורמט שעה';

  @override
  String get languageAndTimeTimeFormatAuto => 'אוטומטי';

  @override
  String get languageAndTimeTimeFormat12Hour => 'שעון 12 שעות';

  @override
  String get languageAndTimeTimeFormat24Hour => 'שעון 24 שעות';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'תבנית השעה לפי שפת האפליקציה: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'תבנית השעה של המערכת: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'השתמש בהגדרות המערכת עבור פורמט השעה';

  @override
  String get languageAndTimeTimeFormatSyncFailed => 'שגיאה בעדכון פורמט השעה';

  @override
  String get userSettingsNavDefaultApps => 'אפליקציות ברירת מחדל';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'דפדפן אינטרנט';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'בחר באיזה דפדפן להשתמש כשאתה מקיש על קישור.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'אם אפליקציה מותקנת עבור אתר, קישורים ייפתחו באפליקציה זו תחילה.';

  @override
  String get defaultAppsWebBrowserInApp => 'דפדפן מובנה';

  @override
  String get defaultAppsWebBrowserExternal => 'דפדפן חיצוני';

  @override
  String get userSettingsNavAppIcon => 'סמל האפליקציה';

  @override
  String get appIconSectionTitle => 'סמל האפליקציה';

  @override
  String get appIconSectionDescription =>
      'בחר איזה אייקון יופיע במסך הבית שלך.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'בחר איזה אייקון יופיע במסך הבית שלך. שינוי האייקון מפעיל מחדש את האפליקציה.';

  @override
  String get appIconAndroidChangeTitle => 'לשנות את אייקון האפליקציה?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer תופעל מחדש כדי להחיל את האייקון החדש במסך הבית.';

  @override
  String get appIconAndroidChangeConfirm => 'שינוי אייקון';

  @override
  String get appIconOptionDefault => 'ברירת מחדל';

  @override
  String get appIconOptionStarfield => 'שדה כוכבים';

  @override
  String get appIconOptionSweden => 'שוודיה';

  @override
  String get appIconOptionGreyscale => 'גווני אפור';

  @override
  String get appIconOptionRainbow => 'קשת';

  @override
  String get appIconOptionWaves => 'גלים';

  @override
  String get appIconOptionChromaticAberration => 'סטייה כרומטית';

  @override
  String get appIconOptionDefaultBrutalist => 'ברוטליסטי';

  @override
  String get appIconOptionGreyscaleBrutalist => 'ברוטליסטי בגווני אפור';

  @override
  String get appIconUnsupported => 'שינוי סמל האפליקציה אינו זמין במכשיר זה.';

  @override
  String get userSettingsNavAdvanced => 'מתקדם';

  @override
  String get advancedPerformanceReportingTitle => 'דיווח ביצועים';

  @override
  String get advancedCrashReportingSectionDescription =>
      'עזור ל-Fluxer לתקן באגים באפליקציה הזו על ידי שיתוף נתוני קריסות וביצועים. אפשרות זו כבויה כברירת מחדל.';

  @override
  String get advancedPerformanceReportingLabel => 'שלח דוחות קריסה וביצועים';

  @override
  String get advancedCrashReportingDescription =>
      'הדוחות נשלחים למערכת מעקב השגיאות של Fluxer, גם כשאתה מחובר למופע אחר. הם מקושרים למזהה אקראי של ההתקנה הזו ולא כוללים את מזהה החשבון שלך, שמות מופעים או תוכן הודעות.';

  @override
  String get observabilityReportingConsentTitle => 'עזור לתקן קריסות';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer נסגר באופן בלתי צפוי. שליחת דוח קריסה עוזרת לנו למצוא ולתקן את הבעיה מהר יותר.';

  @override
  String get observabilityReportingConsentBody =>
      'הדוחות כוללים יומני קריסה, שגיאות, נתוני ביצועים, זמני בקשות רשת ואת המסכים וההקשות שהובילו לבעיה, ומקושרים למזהה אקראי של ההתקנה הזו. הם אף פעם לא כוללים תוכן הודעות, והם נשלחים רק למערכת מעקב השגיאות של Fluxer עצמה. אפשר לכבות את זה בכל עת.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'כדי להפעיל מאוחר יותר, פתח הגדרות ← מתקדם ← $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'שליחת דוחות קריסה';

  @override
  String get observabilityReportingConsentDecline => 'אל תשאל שוב';

  @override
  String get observabilityReportingConsentNotNow => 'לא עכשיו';

  @override
  String get advancedSettingsConfigure => 'הגדרות מתקדמות';

  @override
  String get advancedSettingsCategoryPrivacy => 'פרטיות';

  @override
  String get advancedSettingsCategoryAppearance => 'מראה';

  @override
  String get advancedSettingsCategoryAccessibility => 'נגישות';

  @override
  String get advancedSettingsCategoryChat => 'צ\'אט';

  @override
  String get advancedSettingsCategoryMedia => 'מדיה';

  @override
  String get advancedSettingsCategoryVoice => 'קולי';

  @override
  String get advancedSettingsCategoryDeveloper => 'מפתח';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'הפעלת בחירת טקסט';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'אפשר לבחור טקסט באפליקציה';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'הפעל תמונות ממוזערות לניווט בסרטון';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'תמונה ממוזערת או פריים חי בזמן גלילה בסרטון';

  @override
  String get advancedSettingHapticFeedbackLabel => 'משוב הפטי';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'משוב רטט להקשות ופעולות. לא יסונכרן בין מכשירים.';

  @override
  String get advancedSettingShowNekoLabel => 'הצג נקו';

  @override
  String get advancedSettingShowNekoDescription =>
      'חתול נקו שרודף אחרי הסמן שלך';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'הצג את ניקו בשדה הקלט של הצ\'אט שלך';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'אנימציית זום בהפעלה';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'כווץ את הלוגו החוצה בעת יציאה ממסך הפתיחה';

  @override
  String get advancedSettingSplashQuotesLabel => 'ציטוטים במסך הפתיחה';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'הצגת ציטוט אקראי במסך הפתיחה. לא מסתנכרן בין מכשירים.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'רמזי מקלדת';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'רמזים לקיצורי מקלדת בתיאורי כלים';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'התנהגות הצטרפות לערוץ קולי';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'אישור או לחיצה כפולה להצטרפות לערוץ קולי בקהילה';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'דרושה לחיצה כפולה כדי להצטרף לערוצי קול';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'אישור לפני הצטרפות לערוצי קול';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'שליחה אוטומטית של קובצי GIF עם הבחירה';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'שליחה אוטומטית של קובצי GIF מהבורר ללא אישור';

  @override
  String get advancedSettingMediaButtonsLabel => 'כפתורי מדיה';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'התאמה אישית של הכפתורים והמחוונים שמופיעים על קבצי מדיה מצורפים והטמעות';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'העלה קבצים מצורפים לפני השליחה';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'התחלת העלאת קבצים מצורפים ברגע שהם נוספים לשדה ההודעה';

  @override
  String get advancedSettingStripTrackingLabel =>
      'הסרת פרמטרי מעקב מכתובות URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'הסרה אוטומטית של פרמטרי מעקב מכתובות URL בהודעות שאתה שולח';

  @override
  String get advancedSettingTrustAllLinksLabel => 'בטח בכל הקישורים החיצוניים';

  @override
  String get advancedSettingSearchEnginesLabel => 'מנועי חיפוש';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'הגדר מנועי חיפוש שישמשו בעת בחירת טקסט';

  @override
  String get advancedSettingTranslatorsLabel => 'מתרגמים';

  @override
  String get advancedSettingTranslatorsDescription =>
      'הגדר ספקי תרגום המשמשים לתרגום טקסט שנבחר';

  @override
  String get advancedSettingReverseImageSearchLabel => 'חיפוש תמונה הפוך';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'ספקי חיפוש תמונה הפוך';

  @override
  String get advancedSettingMessageActionBarLabel => 'שורת פעולות להודעה';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'התאמה אישית של סרגל הפעולות שמופיע כשמרחפים מעל הודעות';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'השלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'בחר מה יופיע כשאתה מקליד נקודתיים בתיבת ההודעה';

  @override
  String get advancedSettingInputButtonsLabel => 'כפתורי שדה ההודעה';

  @override
  String get advancedSettingInputButtonsDescription =>
      'בחר אילו כפתורים יוצגו בתיבת ההודעה';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'גלול לתחתית בעת שליחת הודעה';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'בחר כיצד הצ\'אט יתקדם לאחר שליחת הודעה';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'דלג על אישור \"סמן הכל כנקרא\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'סמן את כל ערוצי תיבת הדואר הנכנס שלא נקראו כנקראים באופן מיידי, ללא בקשת אישור';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'להסתיר ערוצים מושתקים כברירת מחדל';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'הסתר ערוצים שהשתקת מסרגלי הצד של הקהילה';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'הצג חיווי GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'הצגת חיווי תפוגת קובץ מצורף';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'הצגת כפתור המחיקה';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'הצג כפתור הורדה';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'הצגת כפתור הסתרת תצוגות מקדימות';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'הצגת סרגל פעולות ההודעה';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'הצג רק את כפתור \'עוד\'';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'הצגת ריאקציות מהירות';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'הפעל Shift כדי להרחיב';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'הצגת אימוג\'י ברירת מחדל בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'הצגת אימוג\'י מותאמים אישית בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'הצגת מדבקות בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowGifsButtonLabel => 'הצגת כפתור ה-GIF';

  @override
  String get advancedSettingShowStickersButtonLabel => 'הצגת כפתור המדבקות';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'הצגת לחצן אימוג\'י';

  @override
  String get advancedSettingShowSendButtonLabel => 'הצגת כפתור השליחה';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'הצגת התראות על מכשירים חדשים';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'הצגת בקשה כשמתחבר התקן שמע חדש';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'בקרות עוצמת הקול של החיבור';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'הצג פקדי עוצמת קול למשתתפים לפי מכשיר בתפריטי קול';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'התנהגות תצוגה מקדימה של שיתוף מסך';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'תצוגה מקדימה, פתיחה בחלון נפרד והתנהגות התמונה הממוזערת של השידור';

  @override
  String get advancedSettingScreenShareCodecLabel => 'קודק שיתוף מסך';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'קודק וידאו לשיתוף מסך';

  @override
  String get advancedSettingScreenShareCodecAuto => 'אוטומטי (מומלץ)';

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
      'השהה את התצוגה המקדימה של שיתוף המסך שלי ברקע';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'הסתר את התמונה הממוזערת של התצוגה המקדימה של השידור שלי';

  @override
  String get advancedSettingDeveloperModeLabel => 'הפעל מצב מפתחים';

  @override
  String get advancedSettingDeveloperModeDescription => 'הפעל מצב מפתחים';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'מנוע חיפוש ברירת מחדל';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'בחר באיזה מנוע חיפוש להשתמש כברירת מחדל בעת חיפוש טקסט נבחר.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'מנועי חיפוש מובנים';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'הפעלה או השבתה של מנועי חיפוש מובנים. מנועי חיפוש מופעלים יופיעו בתפריט ההקשר של ההודעה בעת בחירת טקסט.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'מנועי חיפוש מותאמים אישית';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'הוסף מנועי חיפוש משלך עם תבנית כתובת URL מותאמת אישית. השתמש ב-$query כמציין מיקום לטקסט החיפוש.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'הוספת מנוע חיפוש';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'יש להפעיל מנוע חיפוש אחד לפחות מהרשימה מטה.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'הסר מנוע חיפוש';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'מתרגם ברירת מחדל';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'בחר באיזה מתרגם להשתמש כברירת מחדל בעת תרגום טקסט נבחר.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'מתרגמים מובנים';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'הפעלה או השבתה של מתרגמים מובנים. מתרגמים מופעלים יופיעו בתפריט ההקשר של ההודעה בעת בחירת טקסט.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'מתרגמים מותאמים אישית';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'הוסף מתרגמים משלך עם תבנית כתובת URL מותאמת אישית. השתמש ב-\'$query\' כמציין מיקום לטקסט לתרגום.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'הוספת מתרגם';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'יש להפעיל לפחות מתרגם אחד למטה.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'הסר מתרגם';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'חיפוש תמונה הפוך כברירת מחדל';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'בחר באיזה שירות חיפוש תמונות הפוך להשתמש כברירת מחדל בעת חיפוש תמונה.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'חיפוש תמונות הפוך מובנה';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'הפעלה או השבתה של ספקי חיפוש תמונה הפוך מובנים. ספקים מופעלים מופיעים באפשרויות של תמונות.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'חיפוש תמונה הפוך מותאם אישית';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'הוסף ספקי חיפוש תמונה הפוך משלך עם תבנית URL מותאמת אישית. השתמש ב-\'$url\' כמחליף לכתובת ה-URL של התמונה.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'הוספת חיפוש תמונה הפוך';

  @override
  String searchProviderSearchWith(String engine) {
    return 'חיפוש באמצעות $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'תרגום באמצעות $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'יש להפעיל לפחות ספק אחד לחיפוש תמונות הפוך למטה.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'הסר חיפוש תמונה הפוך';

  @override
  String get advancedSettingAddSearchEngineTitle => 'הוספת מנוע חיפוש';

  @override
  String get advancedSettingEditSearchEngineTitle => 'עריכת מנוע חיפוש';

  @override
  String get advancedSettingAddTranslatorTitle => 'הוספת ספק תרגום';

  @override
  String get advancedSettingEditTranslatorTitle => 'עריכת ספק תרגום';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'הוספת מנוע חיפוש תמונה הפוך';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'עריכת מנוע חיפוש תמונה הפוך';

  @override
  String get advancedSettingSearchProviderNameLabel => 'שם';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'תבנית URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'מנוע החיפוש שלי';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'המתרגם שלי';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'חיפוש התמונות ההפוך שלי';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'השתמש ב-\'$query\' היכן שהטקסט לחיפוש אמור להיות מוכנס.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'השתמש ב-\'$query\' היכן שהטקסט לתרגום אמור להיות מוכנס.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'השתמש ב-\'$url\' היכן שכתובת ה-URL של התמונה אמורה להיות מוכנסת.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'נדרש שם.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'נדרשת תבנית URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'תבנית ה-URL חייבת להכיל את המקום להחזקת הפריט \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'תבנית הכתובת חייבת להכיל את המקום להחזקת הפריט \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'תבנית ה-URL חייבת להיות כתובת URL תקינה.';

  @override
  String get advancedSettingAddSearchProviderAction => 'הוספה';

  @override
  String get advancedSettingEditSearchProviderAction => 'עריכה';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'הסר';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'האם אתה בטוח שברצונך להסיר את $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'אפליקציות';

  @override
  String get userSettingsNavAppLogs => 'יומני אפליקציה';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'מדיניות הפרטיות של אפליקציית Fluxer';

  @override
  String get userSettingsTitle => 'הגדרות';

  @override
  String get userSettingsCopyAppInfo => 'העתקת פרטי האפליקציה';

  @override
  String get userSettingsNavDeveloperTools => 'כלי מפתחים';

  @override
  String get userSettingsNavLimitsConfig => 'הגדרות מגבלות';

  @override
  String get userSettingsNavFeatureFlags => 'דגלי תכונות';

  @override
  String get userSettingsNavHelp => 'עזרה ותמיכה';

  @override
  String get userSettingsNavWhatsNew => 'מה חדש';

  @override
  String get userSettingsJoinFluxerLabs => 'הצטרפו ל-Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'שליחת משוב';

  @override
  String get userSettingsNavAppLicenses => 'רישיונות אפליקציה';

  @override
  String get userSettingsAppLicensesDescription =>
      'תוכנות קוד פתוח בהן נעשה שימוש באפליקציה זו. האפליקציה בנויה באמצעות Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'לא ניתן היה לטעון את רישיונות האפליקציה.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רישיונות',
      one: 'רישיון אחד',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'התנתקות';

  @override
  String get userSettingsLogOutConfirmTitle => 'להתנתק?';

  @override
  String get userSettingsLogOutConfirmDescription => 'תוכל להיכנס שוב בכל עת.';

  @override
  String get quickSwitcherTabSearch => 'חיפוש';

  @override
  String get quickSwitcherTabFriends => 'חברים';

  @override
  String get quickSwitcherSearchPlaceholder => 'חיפוש ערוצים, אנשים או קהילות';

  @override
  String get quickSwitcherSearchFriends => 'חיפוש חברים';

  @override
  String get quickSwitcherNoMatchesFound => 'לא נמצאו התאמות';

  @override
  String get quickSwitcherEmptyHint =>
      'נסה שם אחר או השתמש בקידומות @ / # / ! / * כדי לסנן תוצאות.';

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
  String get quickSwitcherSectionPeople => 'אנשים';

  @override
  String get quickSwitcherSectionTextChannels => 'ערוצי טקסט';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ערוצי קול';

  @override
  String get quickSwitcherSectionCommunities => 'קהילות';

  @override
  String get quickSwitcherHomeLabel => 'בית';

  @override
  String get quickSwitcherDirectMessagesLabel => 'הודעות פרטיות';

  @override
  String get quickSwitcherUserSettingsLabel => 'הגדרות משתמש';

  @override
  String get quickSwitcherNotificationsLabel => 'התראות';

  @override
  String get quickSwitcherBookmarksLabel => 'סימניות';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'הסר סימנייה';

  @override
  String get savedMessagesAddedToast => 'נוסף לסימניות';

  @override
  String get savedMessagesRemovedToast => 'הוסר מהסימניות';

  @override
  String get quickSwitcherMentionsLabel => 'אזכורים';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'אין חברים עדיין';

  @override
  String get quickSwitcherFriendsEmptyHint => 'הוסף חבר כדי להתחיל.';

  @override
  String get quickSwitcherFriendsNoMatchTitle => 'אין חברים שתואמים לחיפוש זה';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'נסה שם אחר.';

  @override
  String get uiClose => 'סגירה';

  @override
  String get chatJumpToBottom => 'קפוץ לתחתית';

  @override
  String get chatUnreadDividerNew => 'חדש';

  @override
  String get uiConfirm => 'אישור';

  @override
  String get uiUnderstood => 'הבנתי';

  @override
  String get uiLoading => 'טוען';

  @override
  String get uiSearch => 'חיפוש';

  @override
  String get uiStartCall => 'התחלת שיחה';

  @override
  String get uiStartVideoCall => 'התחלת שיחת וידאו';

  @override
  String get uiPlay => 'הפעל';

  @override
  String get uiPause => 'השהה';

  @override
  String get uiDownload => 'הורדה';

  @override
  String get uiMoreActions => 'פעולות נוספות';

  @override
  String get uiUnsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get uiReset => 'איפוס';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'פתח בורר צבעים';

  @override
  String get uiSelectPlaceholder => 'בחר';

  @override
  String get uiSearchPlaceholder => 'חיפוש';

  @override
  String get uiNoOptionsFound => 'לא נמצאו אפשרויות';

  @override
  String get uiDismissNotification => 'סגור התראה';

  @override
  String get uiColorPickerTitle => 'בורר צבעים';

  @override
  String get mentionConfirmTitle => 'להזכיר את כולם?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'זה יתריע ל-$count חברים. להמשיך?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'הודעה זו תשלח ל-$count מחברי הקבוצה שנמצאים כעת ברשת. להמשיך?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'זה יתריע ל-$count חברים עם התפקיד $roleName. להמשיך?';
  }

  @override
  String get mentionConfirmButton => 'אזכור';

  @override
  String get composerEmojiUnavailable => 'אי אפשר להשתמש באימוג\'י הזה כאן.';

  @override
  String get instanceUrlLabel => 'כתובת ה-URL של המופע';

  @override
  String get instanceUrlPlaceholder =>
      'הזן כתובת URL של מופע (לדוגמה, fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'השתמש ב-fluxer.com עבור המופע הרשמי, או בכתובת ה-URL המדויקת של מופע באירוח עצמי.';

  @override
  String get resetToDefaultInstance => 'אפס ל-Fluxer';

  @override
  String get instanceConnect => 'התחבר';

  @override
  String get instanceConnecting => 'מתחבר…';

  @override
  String get instanceConnectFailed => 'נכשל החיבור למופע';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'לא הצלחנו להתחבר אל $domain. נסה שוב.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'לא ניתן לקרוא את התצורה של המופע הזה. בדוק את הכתובת ונסה שוב.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'המופע הזה לא מעודכן עבור האפליקציה. בקש ממי שמפעיל את $domain לעדכן את Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain מריץ גרסה חדשה יותר של Fluxer מהאפליקציה הזו. עדכן את האפליקציה ונסה שוב.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain לא משתמש בחיבור מאובטח (https). Fluxer מתחבר דרך http רק למופעים ברשת המקומית שלך.';
  }

  @override
  String get instanceCompatibilityTitle => 'לא ניתן להשתמש במופע הזה';

  @override
  String get instanceCompatibilityRetry => 'נסה שוב';

  @override
  String get instanceCompatibilityUpdateApp => 'עדכן את האפליקציה';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'בדוק את דף הסטטוס לקבלת עדכונים.';

  @override
  String get instanceCompatibilityStatusPageLink => 'דף הסטטוס';

  @override
  String get recentInstances => 'מופעים אחרונים';

  @override
  String removeRecentInstance(String domain) {
    return 'הסר את $domain מהמופעים האחרונים';
  }

  @override
  String get instanceSheetTitle => 'התחבר למופע';

  @override
  String get changeInstance => 'שנה';

  @override
  String get instanceConnectionRequired => 'התחבר/י לשרת כדי להיכנס';

  @override
  String get guildNavbarDirectMessages => 'הודעות פרטיות';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'גילוי קהילות';

  @override
  String get discoveryExplore => 'גילוי';

  @override
  String get discoveryExplorePublicCommunities => 'חקור קהילות ציבוריות';

  @override
  String get discoveryListingSubheading =>
      'רוצים לרשום את הקהילה שלכם כאן? הגישו בקשה אם אתם עומדים בדרישות בהגדרות הקהילה שלכם > גילוי.';

  @override
  String get discoverySearchCommunities => 'חיפוש קהילות';

  @override
  String get discoveryFilterByLanguage => 'סינון לפי שפה';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'כל השפות';

  @override
  String get discoveryAllCategories => 'הכל';

  @override
  String get discoveryCategoryGaming => 'גיימינג';

  @override
  String get discoveryCategoryMusic => 'מוזיקה';

  @override
  String get discoveryCategoryEntertainment => 'בידור';

  @override
  String get discoveryCategoryEducation => 'חינוך';

  @override
  String get discoveryCategoryScienceAndTechnology => 'מדע וטכנולוגיה';

  @override
  String get discoveryCategoryContentCreator => 'יוצר תוכן';

  @override
  String get discoveryCategoryAnimeAndManga => 'אנימה ומנגה';

  @override
  String get discoveryCategoryMoviesAndTv => 'סרטים וטלוויזיה';

  @override
  String get discoveryCategoryOther => 'אחר';

  @override
  String get discoveryNoCommunitiesMatch => 'אין קהילות תואמות.';

  @override
  String get discoveryJoinCommunity => 'הצטרפות לקהילה';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'הצטרפת';

  @override
  String discoveryOnlineCount(String count) {
    return '$count מחוברים';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString חברים',
      one: 'חבר אחד',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'אין תיאור.';

  @override
  String get discoveryCommunities => 'קהילות';

  @override
  String get discoveryJoinErrorGenericTitle => 'לא ניתן להצטרף לקהילה זו';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'משהו השתבש. יש לנסות שוב בעוד רגע.';

  @override
  String get discoveryJoinErrorFullTitle => 'הקהילה הזו מלאה';

  @override
  String get discoveryJoinErrorFullMessage =>
      'הקהילה הזו הגיעה למגבלת החברים שלה, כך שאינך יכול להצטרף כרגע.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'הגעת למגבלת הקהילות';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'הגעת למספר הקהילות המקסימלי. עזוב קהילה אחת ונסה שוב.';

  @override
  String get discoveryJoinErrorBannedTitle => 'אינך יכול להצטרף לקהילה זו';

  @override
  String get discoveryJoinErrorBannedMessage => 'נחסמת מהקהילה הזו.';

  @override
  String get discoveryJoinErrorNotAvailableTitle => 'הקהילה הזו אינה זמינה עוד';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'ייתכן שהקהילה יצאה מגילוי או ביטלה הצטרפות של משתמשים חדשים. רענן את הדף ולא תראה אותה שוב.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'אתה פועל מהר מדי';

  @override
  String get discoveryJoinErrorRateLimitMessage => 'יש להמתין רגע ולנסות שוב.';

  @override
  String get guildNavbarAddCommunity => 'הוספת קהילה';

  @override
  String get guildNavbarHelp => 'עזרה';

  @override
  String get scrollIndicatorNew => 'חדש';

  @override
  String get scrollIndicatorNewMessages => 'הודעות חדשות';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'כיווץ $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'נבחר';

  @override
  String get guildNavbarGuildUnread => 'שלא נקראו';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count התראות',
      one: 'התראה אחת',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'מושתק';

  @override
  String get authShowPassword => 'הצג סיסמה';

  @override
  String get authHidePassword => 'הסתר סיסמה';

  @override
  String get authCheckStillWorking => 'עדיין עובדים על זה…';

  @override
  String get authVerificationFailed => 'לא ניתן להשלים את האימות. נסה שוב.';

  @override
  String get chatLoadingMessages => 'טוען הודעות';

  @override
  String get friendsMessageFriend => 'הודעה';

  @override
  String get friendsFriendActions => 'פעולות חבר';

  @override
  String get friendsAcceptRequest => 'אישור בקשת חברות';

  @override
  String get friendsDeclineRequest => 'דחה בקשת חברות';

  @override
  String get friendsCancelRequest => 'ביטול בקשת חברות';

  @override
  String get friendsOpenInbox => 'תיבת דואר נכנס';

  @override
  String get friendsPageTitle => 'החברים שלי';

  @override
  String get friendsActiveNowTitle => 'פעילים כעת';

  @override
  String get friendsActiveNowEmptyTitle => 'בינתיים שקט כאן...';

  @override
  String get friendsActiveNowEmptyBody =>
      'כשחברים פעילים בערוצים קוליים, הפעילות שלהם תופיע כאן.';

  @override
  String get friendsTabOnline => 'מחובר';

  @override
  String get friendsTabAll => 'הכל';

  @override
  String get friendsTabPending => 'בהמתנה';

  @override
  String get friendsTabBlocked => 'חסומים';

  @override
  String get friendsSearchOnline => 'חיפוש חברים מחוברים';

  @override
  String get friendsSearchAll => 'חיפוש חברים';

  @override
  String get friendsSearchPending => 'חיפוש בקשות ממתינות';

  @override
  String get friendsSearchBlocked => 'חיפוש משתמשים חסומים';

  @override
  String get friendsEmptySearchTitle => 'אין חברים שתואמים לחיפוש זה';

  @override
  String get friendsEmptySearchBody => 'נסה שם אחר או בדוק את האיות.';

  @override
  String get friendsEmptyOnlineTitle => 'אין חברים מחוברים';

  @override
  String get friendsEmptyOnlineBody => 'כשהם יתחברו, הם יופיעו ממש כאן.';

  @override
  String get friendsEmptyAllTitle => 'אין חברים עדיין';

  @override
  String get friendsEmptyAllBody => 'במקום שאליו אנחנו הולכים, צריך עוד חברים.';

  @override
  String get friendsEmptyPendingTitle => 'אין בקשות ממתינות';

  @override
  String get friendsEmptyPendingBody => 'בקשות חברות ממתינות יופיעו כאן.';

  @override
  String get friendsEmptyBlockedBody => 'לא חסמת אף אחד.';

  @override
  String get friendsOutgoingStatus => 'בקשת חברות יוצאת';

  @override
  String get friendsBlockedStatus => 'חסום';

  @override
  String get profileRemoveFriend => 'הסר חבר';

  @override
  String get profileUnblockUser => 'בטל חסימת משתמש';

  @override
  String get profileAcceptFriendRequest => 'אישור בקשת חברות';

  @override
  String get profileCancelFriendRequest => 'ביטול בקשת חברות';

  @override
  String get profileSendFriendRequest => 'הוסף חבר';

  @override
  String get accountOverflowMenu => 'אפשרויות חשבון';

  @override
  String get navHome => 'בית';

  @override
  String get navNotifications => 'התראות';

  @override
  String get navYou => 'אתה';

  @override
  String get guildFolderSettingsTitle => 'הגדרות תיקייה';

  @override
  String get guildFolderNameLabel => 'שם תיקייה';

  @override
  String get guildFolderColorLabel => 'צבע תיקייה';

  @override
  String get guildFolderShowIconWhenCollapsed => 'הצג סמל כשהתיקייה מכווצת';

  @override
  String get guildFolderIconLabel => 'סמל תיקייה';

  @override
  String get guildFolderDelete => 'מחיקת תיקייה';

  @override
  String get guildFolderIconFolder => 'תיקייה';

  @override
  String get guildFolderIconStar => 'כוכב';

  @override
  String get guildFolderIconHeart => 'לב';

  @override
  String get guildFolderIconBookmark => 'סימנייה';

  @override
  String get guildFolderIconGameController => 'בקר משחק';

  @override
  String get guildFolderIconShield => 'מגן';

  @override
  String get guildFolderIconMusicNote => 'תו מוזיקה';

  @override
  String get guildFolderMarkAsRead => 'סמן תיקייה כנקראת';

  @override
  String get guildBulkMuteCommunities => 'השתקת קהילות';

  @override
  String get guildBulkUnmuteCommunities => 'בטל השתקת קהילות';

  @override
  String get guildBulkCommunityNotificationSettings => 'הגדרות התראות קהילה';

  @override
  String get guildBulkCommunityPrivacySettings => 'הגדרות פרטיות של קהילה';

  @override
  String get guildBulkAllowEveryoneAndHere => 'אפשר @everyone ו-@here';

  @override
  String get guildBulkAllowRoleMentions => 'אפשר אזכורי תפקידים';

  @override
  String get guildBulkEnableMobilePush => 'הפעלת התראות דחיפה בנייד';

  @override
  String get guildBulkDisableMobilePush => 'השבתת התראות דחיפה בנייד';

  @override
  String get guildBulkAllowDirectMessages => 'אפשר הודעות פרטיות';

  @override
  String get guildBulkBlockDirectMessages => 'חסימת הודעות פרטיות';

  @override
  String get guildBulkAllowBotDirectMessages => 'אפשר הודעות פרטיות מבוטים';

  @override
  String get guildBulkBlockBotDirectMessages => 'חסימת הודעות פרטיות מבוטים';

  @override
  String get guildNavbarGroupDm => 'צ\'אט קבוצתי';

  @override
  String get guildNavbarCreateChannel => 'יצירת ערוץ';

  @override
  String get guildNavbarChannelType => 'סוג ערוץ';

  @override
  String get guildNavbarTextChannel => 'ערוץ טקסט';

  @override
  String get guildNavbarTextChannelDescription =>
      'שלח הודעות, תמונות, GIFים ואימוג\'י';

  @override
  String get guildNavbarVoiceChannel => 'ערוץ קולי';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'שוחחו יחד באמצעות שיחות קול, וידאו ושיתוף מסך';

  @override
  String get guildNavbarLinkChannel => 'קישור לערוץ';

  @override
  String get guildNavbarLinkChannelDescription =>
      'גישה מהירה לאתר או למשאב חיצוני';

  @override
  String get guildNavbarNameLabel => 'שם';

  @override
  String get guildNavbarNewChannelHint => 'ערוץ-חדש';

  @override
  String get guildNavbarUrlLabel => 'כתובת URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'בחירת סוג ערוץ';

  @override
  String get guildNavbarPrivateChannel => 'ערוץ פרטי';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'רק חברים ותפקידים נבחרים יוכלו לראות את הערוץ הזה.';

  @override
  String get guildNavbarAddMembersOrRoles => 'הוסף חברים או תפקידים';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'חפש חברים או תפקידים';

  @override
  String get guildNavbarCreateCategory => 'יצירת קטגוריה';

  @override
  String get guildNavbarNewCategoryHint => 'קטגוריה חדשה';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'הזמן חברים אל $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'הנמענים יועברו אל #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'חיפוש חברים';

  @override
  String get guildNavbarNoFriendsYet => 'אין חברים עדיין';

  @override
  String get guildNavbarNoResults => 'אין תוצאות';

  @override
  String get guildNavbarInviteLinkPrompt => 'לחלופין, שלח קישור הזמנה לחבר:';

  @override
  String get guildNavbarInviteLink => 'קישור הזמנה';

  @override
  String get guildNavbarCopy => 'העתקה';

  @override
  String get guildNavbarCopied => 'הועתק!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'קישור ההזמנה שלך יפוג בעוד 7 ימים.';

  @override
  String get guildNavbarInviteNeverExpires => 'קישור ההזמנה הזה לעולם לא יפוג.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'קישור ההזמנה שלך יפוג בעוד $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'עריכת קישור הזמנה';

  @override
  String get guildNavbarInviteLinkSettings => 'הגדרות קישור הזמנה';

  @override
  String get guildNavbarExpireAfter => 'יפוג לאחר';

  @override
  String get guildNavbarMaxUses => 'מספר השימושים המקסימלי';

  @override
  String get guildNavbarGrantTemporaryMembership => 'הענק חברות זמנית';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'החברים יוסרו כשיעברו לאופליין, אלא אם יוקצה להם תפקיד';

  @override
  String get guildNavbarCreateNewLink => 'יצירת קישור חדש';

  @override
  String get guildNavbarSent => 'נשלח';

  @override
  String get guildNavbarInvite => 'הזמן';

  @override
  String get guildNavbarLeaveCommunityTitle => 'יציאה מהקהילה';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'האם אתה בטוח שברצונך לעזוב קהילה זו? לא תוכל לראות עוד הודעות.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'יציאה מהקהילה';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'למחוק את ההודעות שלך בקהילה זו?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'מחק לצמיתות את כל ההודעות ששלחת כאן, בכל הערוצים. לא ניתן לבטל פעולה זו.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'מחיקת ההודעות שלי';

  @override
  String get guildNavbarDeletedYourMessages => 'ההודעות שלך נמחקו';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'לא ניתן היה למחוק את ההודעות שלך';

  @override
  String get guildNavbarRemoveOverride => 'הסר עקיפה';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'הושבת עד $formattedDate';
  }

  @override
  String get channelMutedHint => 'מושתק';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'נגיש רק לצוות של $productName';
  }

  @override
  String get guildNavbarInvitesPaused => 'ההזמנות מושהות כרגע בקהילה זו';

  @override
  String get guildNavbarInvitesPausedRaid => 'ההזמנות מושהות לאחר חשד לפשיטה';

  @override
  String get guildNavbarDurationNever => 'לעולם לא';

  @override
  String get guildNavbarDuration30Minutes => '30 דקות';

  @override
  String get guildNavbarDuration1Hour => 'שעה אחת';

  @override
  String get guildNavbarDuration6Hours => '6 שעות';

  @override
  String get guildNavbarDuration12Hours => '12 שעות';

  @override
  String get guildNavbarDuration1Day => 'יום אחד';

  @override
  String get guildNavbarDuration7Days => '7 ימים';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count שניות';
  }

  @override
  String get guildNavbarNever => 'אף פעם';

  @override
  String get guildNavbarNoLimit => 'ללא הגבלה';

  @override
  String get guildNavbarOneUse => 'שימוש אחד';

  @override
  String guildNavbarUses(int count) {
    return '$count שימושים';
  }

  @override
  String get guildMenuMarkAsRead => 'סמן כנקרא';

  @override
  String get guildMenuInviteMembers => 'הזמנת חברים';

  @override
  String get guildMenuCommunitySettings => 'הגדרות קהילה';

  @override
  String get guildMenuEditCommunityProfile => 'עריכת פרופיל קהילה';

  @override
  String get guildMenuUnmuteCommunity => 'בטל השתקת קהילה';

  @override
  String get guildMenuMuteCommunity => 'השתקת קהילה';

  @override
  String get guildMenuHideMutedChannels => 'הסתר ערוצים מושתקים';

  @override
  String get guildMenuDebugCommunity => 'ניפוי באגים בקהילה';

  @override
  String get guildMenuCopyCommunityId => 'העתקת מזהה קהילה';

  @override
  String get guildMenuReportCommunity => 'דיווח על קהילה';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'עד $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'כללי';

  @override
  String get guildMenuSettingsRoles => 'תפקידים והרשאות';

  @override
  String get guildMenuSettingsEmoji => 'אימוג\'י';

  @override
  String get guildMenuSettingsStickers => 'מדבקות';

  @override
  String get guildMenuSettingsSafetyModeration => 'בטיחות וניהול';

  @override
  String get guildMenuSettingsActivityLog => 'יומן פעילות';

  @override
  String get guildMenuSettingsWebhooks => 'וובהוקים';

  @override
  String get guildMenuSettingsDiscovery => 'גילוי';

  @override
  String get guildMenuSettingsMembers => 'חברים';

  @override
  String get guildMenuSettingsInviteLinks => 'הזמנות';

  @override
  String get guildMenuSettingsBans => 'חסימות';

  @override
  String get guildMenuSettingsChannels => 'ערוצים';

  @override
  String get guildSettingsNoPermission =>
      'אין לך הרשאה להציג את לשונית ההגדרות הזו.';

  @override
  String get guildSettingsOverviewIconTitle => 'אייקון';

  @override
  String get guildSettingsOverviewBannerTitle => 'באנר';

  @override
  String get guildSettingsOverviewNameTitle => 'שם';

  @override
  String get guildSettingsOverviewNameHint => 'הקהילה המדהימה שלי';

  @override
  String get guildSettingsCreateRole => 'יצירת תפקיד';

  @override
  String get guildSettingsRolesListTitle => 'תפקידים';

  @override
  String get guildSettingsRolesNewRole => 'תפקיד חדש';

  @override
  String get guildSettingsRolesDeleteRole => 'מחיקת תפקיד';

  @override
  String get guildSettingsRolesBackToRoles => 'חזרה לתפקידים';

  @override
  String get guildSettingsBackToSettings => 'חזרה להגדרות';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'ערוך את \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'הגדרת מאפייני התפקיד וההרשאות';

  @override
  String get guildSettingsRolesDisplaySection => 'תצוגה';

  @override
  String get guildSettingsRolesRoleName => 'שם התפקיד';

  @override
  String get guildSettingsRolesRoleColor => 'צבע התפקיד';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'הקלד צבע (hex, rgb(), hsl() או שם) או השתמש בבורר.';

  @override
  String get guildSettingsRolesShowSeparately => 'הצג תפקיד זה בנפרד';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'מציג חברים עם תפקיד זה במקטע משלהם ברשימת החברים.';

  @override
  String get guildSettingsRolesAllowMentions => 'אפשר אזכורים לתפקיד זה';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'חברים עם ההרשאה \"$permission\" תמיד יוכלו להזכיר תפקידים, ללא קשר להגדרה זו.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'סמל התפקיד';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'העלה תמונה או בחר אימוג\'י. ליד השם של כל חבר יופיע הסמל של התפקיד הגבוה ביותר שלו שיש לו סמל.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. לפחות $minimumSize, עד $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'העלאת סמל התפקיד';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'סמל התפקיד הנוכחי, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'סמל התפקיד הנוכחי, תמונה שהועלתה';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'בחירת אימוג\'י';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'העלאת תמונה';

  @override
  String get guildSettingsRolesRoleIconRemove => 'הסר אייקון';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'אייקונים מונפשים אינם נתמכים. השתמש בתמונה סטטית.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'סוג הקובץ הזה אינו נתמך. הסוגים הנתמכים הם $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'לא ניתן לטעון את התמונה הזו. נסה תמונה אחרת.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'כך נראות ההודעות';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'סמל התפקיד, $roleName';
  }

  @override
  String get roleIconCropTitle => 'חיתוך סמל התפקיד';

  @override
  String get roleIconCropSave => 'שמירת אייקון';

  @override
  String get roleIconCropSkip => 'דלג על חיתוך';

  @override
  String get roleIconCropFailed => 'חיתוך הסמל נכשל. יש לנסות שוב.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'גרור כדי למקם מחדש את סמל התפקיד והשתמש בגלגלת הגלילה או בצביטה כדי להתקרב או להתרחק. הגודל המינימלי המומלץ הוא $minimumWidth×$minimumHeight פיקסלים.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'השתמש בלחצן זה כדי לנקות במהירות את כל ההרשאות.';

  @override
  String get guildSettingsRolesClearPermissions => 'נקה הרשאות';

  @override
  String get guildSettingsRolesPermissionsSection => 'הרשאות';

  @override
  String get guildSettingsRolesSearchPermissions => 'חיפוש הרשאות';

  @override
  String get guildSettingsRolesDenseLayout => 'פריסה דחוסה';

  @override
  String get guildSettingsRolesComfyLayout => 'פריסה נוחה';

  @override
  String get guildSettingsRolesSingleColumn => 'עמודה בודדת';

  @override
  String get guildSettingsRolesTwoColumns => 'שתי עמודות';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'לא נמצאו הרשאות';

  @override
  String get guildSettingsRolesHoistOrder => 'סדר הצגה';

  @override
  String get guildSettingsRolesResetHoistOrder => 'איפוס לברירת מחדל';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'גרור תפקידים כדי להתאים אישית את סדר הופעתם ברשימת החברים.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'אין תפקידים המוצגים בנפרד. הפעל את האפשרות \"הצג תפקיד זה בנפרד\" בתפקיד כדי לראות אותו כאן.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'אתה צריך את ההרשאה \"$permission\" כדי לערוך את ההרשאות האלה';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'אינך יכול לערוך תפקיד שנמצא באותה רמה או מעל התפקיד הגבוה ביותר שלך';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'אינך יכול להעניק הרשאה שאין לך';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'לא ניתן להסיר הרשאה זו מכיוון שהיא תסיר אותה גם ממך';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'התפקידים עודכנו בהצלחה';

  @override
  String get guildSettingsRolesCreatedSuccess => 'התפקיד נוצר בהצלחה';

  @override
  String get guildSettingsRolesDeletedSuccess => 'התפקיד נמחק בהצלחה';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'סדר ההצגה אופס לברירת מחדל';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'שם התפקיד נדרש';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'יש לתת שם לתפקיד לפני השמירה.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'לא ניתן ליצור תפקיד';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'לא ניתן היה לעדכן תפקידים';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'לא ניתן היה למחוק את התפקיד';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" לא נמחק. נסה שוב.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'לא ניתן לאפס את סדר ההצגה';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'נסה שוב בעוד רגע.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'האם אתה בטוח שברצונך למחוק את התפקיד $name? כל החברים עם תפקיד זה יאבדו אותו.';
  }

  @override
  String get permissionCategoryCommunityWide => 'כלל הקהילה';

  @override
  String get permissionCategoryMessagesMedia => 'הודעות ומדיה';

  @override
  String get permissionCategoryModeration => 'ניהול';

  @override
  String get permissionCategoryChannelAccess => 'גישה לערוץ';

  @override
  String get permissionCategoryChannelManagement => 'ניהול ערוצים';

  @override
  String get permissionCategoryAudioVideo => 'שמע ווידאו';

  @override
  String get permissionAdministrator => 'מנהל מערכת';

  @override
  String get permissionAdministratorDescription =>
      'מעניק את כל ההרשאות ועוקף הגבלות ערוץ. רגיש במיוחד.';

  @override
  String get permissionViewActivityLog => 'הצגת יומן פעילות';

  @override
  String get permissionViewActivityLogDescription =>
      'קריאת יומן הפעילות של הקהילה, כולל שינויים ופעולות ניהול.';

  @override
  String get permissionManageCommunity => 'ניהול קהילה';

  @override
  String get permissionManageCommunityDescription =>
      'עריכת הגדרות כלליות כמו שם, תיאור וסמל.';

  @override
  String get permissionManageRoles => 'ניהול תפקידים';

  @override
  String get permissionManageRolesDescription =>
      'יצירה, עריכה או מחיקה של תפקידים מתחת לתפקיד הגבוה ביותר שלך. מאפשר גם עריכת עקיפות הרשאות ערוץ.';

  @override
  String get permissionManageChannels => 'ניהול ערוצים';

  @override
  String get permissionManageChannel => 'ניהול ערוץ';

  @override
  String get permissionManageChannelDescription =>
      'שנה את שם הערוץ הזה וערוך את ההגדרות שלו.';

  @override
  String get permissionManagePermissions => 'ניהול הרשאות';

  @override
  String get permissionManagePermissionsDescription =>
      'ערוך עקיפות הרשאות עבור תפקידים וחברים בערוץ זה.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'יצירה, עריכה או מחיקה של webhooks עבור הערוץ הזה.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'הצגת רשימת החברים בערוץ זה.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'נהל קישורי הזמנה עבור ערוץ זה.';

  @override
  String get permissionOverwriteDeny => 'דחייה';

  @override
  String get permissionOverwriteInherit => 'ניטרלי (בירושה)';

  @override
  String get permissionOverwriteAllow => 'אפשר';

  @override
  String get permissionOverwriteSetAllHelp =>
      'השתמש בלחצנים אלה כדי להגדיר במהירות את כל ההרשאות.';

  @override
  String get permissionManageChannelsDescription =>
      'יצירה, עריכה או מחיקה של ערוצים וקטגוריות.';

  @override
  String get permissionKickMembers => 'הוצאת חברים';

  @override
  String get permissionBanMembers => 'חסימת חברים';

  @override
  String get permissionCreateInviteLinks => 'יצירת קישורי הזמנה';

  @override
  String get permissionChangeOwnNickname => 'שינוי הכינוי שלך';

  @override
  String get permissionChangeOwnNicknameDescription => 'עדכן את הכינוי שלך.';

  @override
  String get permissionManageNicknames => 'ניהול כינויים';

  @override
  String get permissionManageNicknamesDescription =>
      'שינוי כינויים של חברים אחרים.';

  @override
  String get permissionCreateEmojiStickers => 'יצירת אימוג\'י ומדבקות';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'העלה אימוג\'י ומדבקות חדשים, ונהל את היצירות שלך.';

  @override
  String get permissionManageEmojiStickers => 'ניהול אימוג\'י ומדבקות';

  @override
  String get permissionManageEmojiStickersDescription =>
      'עריכה או מחיקה של אימוג\'י ומדבקות שנוצרו על ידי חברים אחרים.';

  @override
  String get permissionManageWebhooks => 'ניהול webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'יצירה, עריכה או מחיקה של webhooks.';

  @override
  String get permissionSendMessages => 'שליחת הודעות';

  @override
  String get permissionSendTtsMessages => 'שליחת הודעות טקסט לדיבור';

  @override
  String get permissionSendTtsMessagesDescription => 'שלח הודעות טקסט לדיבור.';

  @override
  String get permissionManageMessages => 'ניהול הודעות';

  @override
  String get permissionManageMessagesDescription =>
      'מחיקת הודעות של חברים אחרים. הצמדה נשלטת בנפרד.';

  @override
  String get permissionPinMessages => 'הצמדת הודעות';

  @override
  String get permissionEmbedLinks => 'הטמעת קישורים';

  @override
  String get permissionAttachFiles => 'צירוף קבצים';

  @override
  String get permissionMentionEveryone => 'השתמש ב-@everyone/@here ו-@role';

  @override
  String get permissionMentionEveryoneDescription =>
      'אזכור כולם או כל תפקיד (גם אם התפקיד לא מוגדר כניתן לאזכור).';

  @override
  String get permissionUseExternalEmoji => 'שימוש באימוג\'י חיצוניים';

  @override
  String get permissionUseExternalEmojiDescription =>
      'השתמש באימוג\'י מקהילות אחרות.';

  @override
  String get permissionUseExternalStickers => 'שימוש במדבקות חיצוניות';

  @override
  String get permissionAddReactions => 'הוספת ריאקציות';

  @override
  String get permissionAddReactionsDescription =>
      'הוספת ריאקציות חדשות להודעות.';

  @override
  String get permissionBypassSlowmode => 'עקיפת מצב איטי';

  @override
  String get permissionBypassSlowmodeDescription =>
      'התעלם ממגבלות קצב הודעות לכל ערוץ.';

  @override
  String get permissionTimeOutMembers => 'הטלת פסק זמן על חברים';

  @override
  String get permissionTimeOutMembersDescription =>
      'מניעת חברים מלשלוח הודעות, להגיב ולהצטרף לשיחות קוליות למשך זמן מוגדר.';

  @override
  String get permissionViewChannel => 'הצגת ערוץ';

  @override
  String get permissionViewChannelMembers => 'הצגת חברי ערוץ';

  @override
  String get permissionViewChannelMembersDescription =>
      'הצגת רשימת החברים בערוצים בקהילה זו.';

  @override
  String get permissionConnect => 'חבר';

  @override
  String get permissionSpeak => 'דיבור';

  @override
  String get permissionStreamVideo => 'הזרמת וידאו';

  @override
  String get permissionUseVoiceActivity => 'שימוש בפעילות קולית';

  @override
  String get permissionUseVoiceActivityDescription =>
      'ללא הרשאה זו, נדרש דיבור בלחיצה.';

  @override
  String get permissionPrioritySpeaker => 'דובר בעדיפות';

  @override
  String get permissionMuteMembers => 'השתקת חברים';

  @override
  String get permissionDeafenMembers => 'השתקת שמע של חברים';

  @override
  String get permissionMoveMembers => 'העברת חברים';

  @override
  String get permissionMoveMembersDescription =>
      'גרור חברים בין ערוצים שהם יכולים לגשת אליהם.';

  @override
  String get permissionSetVoiceRegion => 'הגדרת אזור קולי';

  @override
  String get permissionManageThreads => 'נהל שרשורים';

  @override
  String get permissionManageThreadsDescription =>
      'שינוי שם, העברה לארכיון, נעילה ומחיקה של שרשורים, הגדרת מצב איטי שלהם וצפייה בשרשורים פרטיים.';

  @override
  String get permissionCreatePublicThreads => 'צור שרשורים ציבוריים';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'פתיחת שרשורים שכל מי שיכול לצפות בערוץ יכול לראות.';

  @override
  String get permissionCreatePrivateThreads => 'צור שרשורים פרטיים';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'פתיחת שרשורים בהזמנה בלבד.';

  @override
  String get permissionSendMessagesInThreads => 'שלח הודעות בשרשורים';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'שליחת הודעות בשרשורים ובפוסטים בפורום.';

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
  String get threadErrorArchived => 'השרשור הזה נמצא בארכיון.';

  @override
  String get threadErrorLocked =>
      'השרשור הזה נעול. רק מנהלים יכולים לפרסם בו או לפתוח אותו מחדש.';

  @override
  String get threadErrorAlreadyCreated => 'כבר קיים שרשור עבור ההודעה הזו.';

  @override
  String get threadErrorMaxActiveThreads =>
      'הקהילה הזו הגיעה למגבלת השרשורים הפעילים שלה.';

  @override
  String get threadErrorMaxMembers => 'השרשור הזה הגיע למגבלת החברים שלו.';

  @override
  String get threadErrorMaxPinnedPosts => 'ניתן להצמיד רק פוסט אחד בפורום הזה.';

  @override
  String get threadErrorMaxForumTags => 'לפורום יכולות להיות עד 20 תגיות.';

  @override
  String get threadErrorTagNamesUnique => 'שמות התגיות חייבים להיות ייחודיים.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'הוסף תגית שכולם יכולים להשתמש בה לפני שתחייב תגיות.';

  @override
  String get threadErrorTagRequired => 'בחר לפחות תגית אחת לפוסט הזה.';

  @override
  String get threadErrorUnknownTag => 'אחת מהתגיות שנבחרו כבר לא קיימת.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'הגדרות ההתראות האלה אינן תקפות עבור שרשור.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'הפוסטים עדיין עוברים אינדוקס. נסה שוב בעוד רגע.';

  @override
  String get threadErrorInvalidChannelType => 'הפעולה הזו לא זמינה בערוץ הזה.';

  @override
  String get threadCreate => 'צור שרשור';

  @override
  String get threadName => 'שם השרשור';

  @override
  String get threadNameRequired => 'תן שם לשרשור.';

  @override
  String get threadNewThreadPlaceholder => 'שרשור חדש';

  @override
  String get threadPrivate => 'שרשור פרטי';

  @override
  String get threadPrivateDescription =>
      'רק אנשים שהזמנת ומנהלים יכולים לראות את השרשור הזה.';

  @override
  String get threadStarterMessage => 'הודעה';

  @override
  String get threadStarterMessagePlaceholder =>
      'הזן הודעה כדי להתחיל את השיחה!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'תוכל לפתוח שרשור נוסף בעוד $seconds שניות.',
      one: 'תוכל לפתוח שרשור נוסף בעוד שנייה אחת.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'לא ניתן היה ליצור את השרשור: $detail';
  }

  @override
  String get threadBrowserTitle => 'שרשורים';

  @override
  String get threadBrowserActive => 'פעילים';

  @override
  String get threadBrowserArchived => 'סגורים';

  @override
  String get threadBrowserJoined => 'הצטרפת';

  @override
  String get threadBrowserOtherActive => 'שרשורים פעילים אחרים';

  @override
  String get threadBrowserPublic => 'שרשורים ציבוריים';

  @override
  String get threadBrowserPrivate => 'שרשורים פרטיים';

  @override
  String get threadBrowserEmpty =>
      'אין שרשורים. שרשור הוא ערוץ טקסט זמני שעוזר לשמור על שיחה ממוקדת.';

  @override
  String get threadBrowserArchivedEmpty => 'אין שרשורים סגורים.';

  @override
  String get threadBrowserLoadMore => 'טען עוד';

  @override
  String get threadBrowserSearch => 'חיפוש שרשורים';

  @override
  String get threadBrowserSearchEmpty => 'אין שרשורים תואמים';

  @override
  String get threadBrowserSearchEmptyHint =>
      'נסה שם אחר או בדוק בלשונית האחרת.';

  @override
  String get threadBrowserSearchFailed =>
      'לא ניתן היה לחפש בשרשורים. נסה שוב מאוחר יותר.';

  @override
  String get threadBrowserSearchIndexing =>
      'החיפוש מתכונן עבור הקהילה הזו. ננסה שוב בעוד רגע...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות',
      one: 'הודעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'חלק מהתפקידים שהוזכרו לא נוספו לשרשור הזה.';

  @override
  String get threadMembers => 'חברי השרשור';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      one: 'חבר אחד',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'אף אחד עדיין לא הצטרף לשרשור הזה.';

  @override
  String threadRemoveMember(String name) {
    return 'הסרת $name מהשרשור';
  }

  @override
  String get threadJoin => 'הצטרפות לשרשור';

  @override
  String get threadLeave => 'עזיבת השרשור';

  @override
  String get threadJoinNotice =>
      'הצטרף לשרשור הזה כדי לעקוב אחריו ברשימת הערוצים שלך ולקבל התראות.';

  @override
  String get threadArchivedNotice =>
      'השרשור הזה סגור. שליחת הודעה תפתח אותו מחדש.';

  @override
  String get threadLockedNotice =>
      'השרשור הזה נעול. רק מנהלים יכולים לשלוח הודעות.';

  @override
  String get threadArchive => 'סגירת השרשור';

  @override
  String get threadUnarchive => 'פתיחת השרשור מחדש';

  @override
  String get threadLock => 'נעילת השרשור';

  @override
  String get threadUnlock => 'ביטול נעילת השרשור';

  @override
  String get threadDelete => 'מחק שרשור';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'האם אתה בטוח שברצונך למחוק את $threadName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get threadDeleted => 'השרשור נמחק';

  @override
  String get threadMarkAsRead => 'סמן כנקרא';

  @override
  String get threadMute => 'השתקת השרשור';

  @override
  String get threadUnmute => 'בטל השתקה של שרשור';

  @override
  String get threadMuted => 'השרשור הושתק';

  @override
  String get threadUnmuted => 'השתקת השרשור בוטלה';

  @override
  String get threadNotificationSettings => 'הגדרות התראות';

  @override
  String get threadNotificationParentDefault => 'השתמש בברירת המחדל של הערוץ';

  @override
  String get threadCopyLink => 'העתקת קישור';

  @override
  String get threadCopyId => 'העתק את מזהה השרשור';

  @override
  String get threadMoreOptions => 'אפשרויות נוספות';

  @override
  String get threadSettings => 'הגדרות שרשור';

  @override
  String get threadSettingsSaved => 'הגדרות השרשור נשמרו';

  @override
  String get threadAutoArchive => 'הסתר לאחר חוסר פעילות';

  @override
  String get threadAutoArchiveDescription =>
      'השרשור יפסיק להופיע ברשימת הערוצים לאחר פרק הזמן הזה ללא פעילות.';

  @override
  String get threadDefaultAutoArchive => 'הסתר לאחר אי-פעילות כברירת מחדל';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'שרשורים חדשים יפסיקו להופיע ברשימת הערוצים לאחר פרק הזמן הזה ללא פעילות.';

  @override
  String get threadDefaultSlowmode => 'מצב איטי כברירת מחדל לשרשורים';

  @override
  String get threadAutoArchiveOneHour => 'שעה אחת';

  @override
  String get threadAutoArchiveOneDay => '24 שעות';

  @override
  String get threadAutoArchiveThreeDays => '3 ימים';

  @override
  String get threadAutoArchiveOneWeek => 'שבוע אחד';

  @override
  String get threadInvitable => 'אפשר לכל אחד להזמין';

  @override
  String get threadInvitableDescription =>
      'חברים בשרשור הפרטי הזה יכולים להוסיף אנשים אחרים.';

  @override
  String threadStartedBy(String name) {
    return 'נפתח על ידי $name';
  }

  @override
  String get threadStarterDeleted => 'ההודעה המקורית נמחקה.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username פתח/ה שרשור: $threadLink. ראה $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'את כל השרשורים';

  @override
  String get systemThreadCreatedThreadFallback => 'שרשור';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username פתח/ה שרשור.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'עדיין אין אימוג\'י מותאם אישית.';

  @override
  String get guildSettingsStickersEmpty => 'עדיין אין מדבקות מותאמות אישית.';

  @override
  String get guildSettingsModerationVerificationTitle => 'אימות חברים';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'בחר מה נדרש מחברים לפני שיוכלו לשלוח הודעות בערוצים או הודעות פרטיות לחברי הקהילה.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'חברים עם תפקידים יכולים לעקוף את הבדיקות האלה. עבור מרחבים ציבוריים, אנו ממליצים להפעיל אימות.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'קהילות המופיעות בגילוי צריכות לפחות אימות אימייל. לא ניתן לבחור \"ללא\" כל עוד הקהילה שלך מופיעה בגילוי.';

  @override
  String get guildSettingsModerationMatureTitle => 'תוכן למבוגרים ואזהרות תוכן';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'הגדר תיוג תו בוגר ואזהרות תו אופציונליות לחברים.';

  @override
  String get guildSettingsModerationMatureToggle => 'תוכן למבוגרים';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'סמן קהילה זו כככילת תוכן למבוגרים.';

  @override
  String get guildSettingsVerificationNone => 'ללא';

  @override
  String get guildSettingsVerificationNoneDescription => 'אין צורך באימות.';

  @override
  String get guildSettingsVerificationLow => 'נמוכה';

  @override
  String get guildSettingsVerificationLowDescription =>
      'דורש כתובת אימייל מאומתת.';

  @override
  String get guildSettingsVerificationMedium => 'בינוני';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'דורש כתובת אימייל מאומתת וחשבון שגילו 5 דקות לפחות.';

  @override
  String get guildSettingsVerificationHigh => 'גבוהה';

  @override
  String get guildSettingsVerificationHighDescription =>
      'דורש את כל מה שקיים בבינוני, בתוספת חברות בקהילה למשך 10 דקות לפחות.';

  @override
  String get guildSettingsAuditLogDescription =>
      'מעקב אחר פעולות מנהלים ברחבי הקהילה.';

  @override
  String get guildSettingsAuditLogEmpty => 'אין יומנים עדיין';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'פעולות ניהול ושינויים בקהילה יופיעו כאן.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'כל המשתמשים';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'כל הפעולות';

  @override
  String get guildSettingsAuditLogNoReason => 'לא ניתנה סיבה.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'משתמש לא ידוע';

  @override
  String get guildSettingsAuditLogReason => 'סיבה';

  @override
  String get guildSettingsAuditLogSomeone => 'מישהו';

  @override
  String get guildSettingsAuditLogSomething => 'משהו';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'ישות לא ידועה';

  @override
  String get guildSettingsAuditLogNothing => 'אין';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'יעד לא ידוע';

  @override
  String get auditLogActionGuildUpdate => 'הקהילה עודכנה';

  @override
  String get auditLogActionChannelCreate => 'ערוץ נוצר';

  @override
  String get auditLogActionChannelUpdate => 'הערוץ עודכן';

  @override
  String get auditLogActionChannelDelete => 'הערוץ נמחק';

  @override
  String get auditLogActionThreadCreate => 'נוצר שרשור';

  @override
  String get auditLogActionThreadUpdate => 'השרשור עודכן';

  @override
  String get auditLogActionThreadDelete => 'השרשור נמחק';

  @override
  String get auditLogActionChannelOverwriteCreate => 'הרשאת ערוץ נוספה';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'הרשאת ערוץ עודכנה';

  @override
  String get auditLogActionChannelOverwriteDelete => 'הרשאת ערוץ בוטלה';

  @override
  String get auditLogActionMemberKick => 'חבר הוצא';

  @override
  String get auditLogActionMemberPrune => 'חברים הוסרו';

  @override
  String get auditLogActionMemberBanAdd => 'חבר נחסם';

  @override
  String get auditLogActionMemberBanRemove => 'חסימת חבר הוסרה';

  @override
  String get auditLogActionMemberUpdate => 'חבר עודכן';

  @override
  String get auditLogActionMemberRoleUpdate => 'תפקידי חברים עודכנו';

  @override
  String get auditLogActionMemberMove => 'חבר הועבר';

  @override
  String get auditLogActionMemberDisconnect => 'חבר התנתק';

  @override
  String get auditLogActionBotAdd => 'הבוט נוסף';

  @override
  String get auditLogActionRoleCreate => 'תפקיד נוצר';

  @override
  String get auditLogActionRoleUpdate => 'תפקיד עודכן';

  @override
  String get auditLogActionRoleDelete => 'תפקיד נמחק';

  @override
  String get auditLogActionInviteCreate => 'הזמנה נוצרה';

  @override
  String get auditLogActionInviteUpdate => 'ההזמנה עודכנה';

  @override
  String get auditLogActionInviteDelete => 'ההזמנה נמחקה';

  @override
  String get auditLogActionWebhookCreate => 'Webhook נוצר';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook עודכן';

  @override
  String get auditLogActionWebhookDelete => 'Webhook נמחק';

  @override
  String get auditLogActionEmojiCreate => 'אימוג\'י נוצר';

  @override
  String get auditLogActionEmojiUpdate => 'האימוג\'י עודכן';

  @override
  String get auditLogActionEmojiDelete => 'אימוג\'י נמחק';

  @override
  String get auditLogActionStickerCreate => 'מדבקה נוצרה';

  @override
  String get auditLogActionStickerUpdate => 'מדבקה עודכנה';

  @override
  String get auditLogActionStickerDelete => 'מדבקה נמחקה';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'ההודעה נמחקה';

  @override
  String get auditLogActionMessageBulkDelete => 'הודעות נמחקו';

  @override
  String get auditLogActionMessagePin => 'הודעה הוצמדה';

  @override
  String get auditLogActionMessageUnpin => 'הצמדת ההודעה בוטלה';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor עדכן את הגדרות הקהילה.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor יצר את הערוץ $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor עדכן את הערוץ $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor מחק את הערוץ $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor פתח/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor עדכן/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor מחק/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor הוסיף הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor הוסיף הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor עדכן הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor עדכן הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor הסיר הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor הסיר הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor הקיש את $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor חסם את $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor ביטל את חסימתו של $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor עדכן את $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor עדכן תפקידים עבור $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor הסיר/ה חברים לא פעילים.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor הסיר חברים לא פעילים למשך $days ימים.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor העביר את $target לערוץ קולי אחר.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor העביר את $target אל $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ניתק את $target מהשיחה.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor הוסיף את הבוט $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor יצר את התפקיד $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor עדכן את התפקיד $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor מחק את התפקיד $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor יצר את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor יצר את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor עדכן את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor עדכן את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor מחק את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor מחק את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor יצר את ה-webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor עדכן את הווּקְהוּק $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor מחק את ה-webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor הוסיף את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor עדכן את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor מחק את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor הוסיף את המדבקה $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor עדכן את המדבקה $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor מחק את המדבקה $target.';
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
    return '$actor מחק הודעה.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor מחק הודעה ב-$channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor מחק מספר הודעות.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor מחק $count הודעות.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor מחק מספר הודעות ב-$channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor מחק/ה $count הודעות ב-$channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor סימן הודעה.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor סימן הודעה ב-$channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor הסיר סיכה מהודעה.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor הסיר סיכה להודעה ב-$channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ביצע פעולת ביקורת על $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'עודכן השדה $field מ-$oldValue ל-$newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'שינוי $field ל- $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'ניקיתי את השדה $field (היה $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'עודכן $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'שינוי שם הקהילה ל-$name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'עדכן/עדכנה את אייקון הקהילה.';

  @override
  String get auditLogChangePausedInvites => 'השהה/תה את ההזמנות.';

  @override
  String get auditLogChangeResumedInvites => 'חידש/ה את ההזמנות.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'הפעיל/ה את הבאנר המנותק.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'כיבה/תה את הבאנר המנותק.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'אפשר/ה שמות גמישים לערוצי טקסט.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'הפסיק/ה לאפשר שמות גמישים לערוצי טקסט.';

  @override
  String get auditLogChangeHidOwnerCrown => 'הסתיר/ה את כתר בעל הקהילה.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'הפסיק/ה להסתיר את כתר בעל הקהילה.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'אפשר/ה לאחרים לשכפל את האימוג\'ים של הקהילה הזו.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'הפסיק/ה לאפשר לאחרים לשכפל את האימוג\'ים של הקהילה הזו.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'אפשר/ה לאחרים לשכפל את המדבקות של הקהילה הזו.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'הפסיק/ה לאפשר לאחרים לשכפל את המדבקות של הקהילה הזו.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'שינה את שם הערוץ ל-$name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'הנושא נוקה.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'עדכנתי את הנושא ל-$topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'הפעלת תוכן למבוגרים.';

  @override
  String get auditLogChangeDisabledMatureContent => 'תוכן למבוגרים הושבת.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'שינוי הכינוי ל-$nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'הוסר הכינוי $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'השתיקנו את החבר.';

  @override
  String get auditLogChangeUnmutedMember => 'הסרנו את ההשתקה מהחבר.';

  @override
  String get auditLogChangeDeafenedMember => 'הוא השתק את המשתמש.';

  @override
  String get auditLogChangeUndeafenedMember => 'הסרת השתקת המשתמש.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'הוספתי את $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'הוסרו $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'הגדרת סמל התפקיד ל-$emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'שינוי סמל התפקיד מ-$oldEmoji ל-$newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'הסרת סמל התפקיד';

  @override
  String get auditLogChangeRoleIconSet => 'הגדרת סמל מותאם אישית לתפקיד';

  @override
  String get auditLogChangeRoleIconChanged => 'החלפת סמל התפקיד המותאם אישית';

  @override
  String get auditLogChangeRoleIconRemoved => 'הסרת סמל התפקיד המותאם אישית';

  @override
  String auditLogOptionChannel(String value) {
    return 'ערוץ: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'ההודעה: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'הוזמן/ה על ידי $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות נמחקו.',
      one: 'הודעה אחת נמחקה.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוסרו $count חברים.',
      one: 'הוסר חבר אחד.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'ההזמנה הזו לעולם לא תפוג.';

  @override
  String get auditLogOptionTemporaryMembership => 'מעניק חברות זמנית.';

  @override
  String get auditLogOptionPermanentMembership => 'מעניק חברות קבועה.';

  @override
  String get guildSettingsWebhooksDescription =>
      'הצגה וניהול של כל ה-webhooks שהוגדרו בקהילה שלך.';

  @override
  String get guildSettingsWebhooksEmpty => 'אין webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'בקהילה הזו עדיין אין Webhooks. עבור אל $channelSettingsPath כדי ליצור אחד.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'כדי להציג ולערוך ווּבְּהוּקים (webhooks) עבור קהילה זו, נדרשת לך ההרשאה \"$permission\".';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'טעינת ה-webhooks נכשלה';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'אירעה שגיאה בטעינת ה-webhooks. יש לנסות שוב.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks עודכנו';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'עדכון ה-webhooks נכשל';

  @override
  String get guildSettingsUnknownChannel => 'ערוץ לא ידוע';

  @override
  String get guildSettingsCopiedUrl => 'כתובת ה-URL הועתקה ללוח הגזירים';

  @override
  String get guildSettingsDiscoveryDescription =>
      'הצג את הקהילה שלך בגילוי כדי שאחרים יוכלו למצוא אותה ולהצטרף אליה.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'אין מספיק חברים';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      two: '$count חברים',
      one: 'חבר אחד',
    );
    return 'הקהילה שלך צריכה לפחות $_temp0 כדי שתוכל להופיע בגילוי.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'סטטוס:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'בהמתנה';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'אושר';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'נדחה';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'הוסר';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'סיבה: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'הקהילה שלך מופיעה בגילוי. ניתן לעדכן את פרטי הרישום למטה או לבטל את הרישום כדי להסיר אותה.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'הבקשה שלך ממתינה לבדיקה. עדיין באפשרותך לעדכן את פרטי הרישום או לבטל את הבקשה.';

  @override
  String get guildSettingsDiscoveryCategory => 'קטגוריה';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'בחר את הקטגוריה המתאימה ביותר לקהילה שלך. תוכל לשנות זאת בכל עת.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'שפה ראשית';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'השפה שרוב הקהילה שלך דוברת. משמשת לסינון התוצאות בגילוי.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'תיאור';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'תאר במה עוסקת הקהילה שלך';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'נדרש תיאור.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'התיאור חייב להיות באורך של לפחות $minLength תווים.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'התיאור חייב להיות באורך של עד $maxLength תווים.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'תגיות מותאמות אישית';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'עד $maxTags תגיות עוזרות לאנשים למצוא את הקהילה שלך. הן מופיעות כשאנשים מחפשים בגילוי.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'הוסף תגית ולחץ על Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'הוספה';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'הסר תגית $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'לא ניתן היה להוסיף תגית';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'תגיות חייבות להיות באורך 2 עד $maxLength תווים, ולהכיל אותיות ומספרים בלבד.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'ניתן להוסיף עד $maxTags תגיות בלבד.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'החל';

  @override
  String get guildSettingsDiscoverySave => 'שמירה';

  @override
  String get guildSettingsDiscoveryWithdraw => 'ביטול הבקשה';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'בקשת ההצטרפות לגילוי נשלחה';

  @override
  String get guildSettingsDiscoveryListingUpdated => 'הרישום בגילוי עודכן';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'בקשת ההצטרפות לגילוי בוטלה';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'לא ניתן לבטל את הבקשה';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'נסה שוב בעוד רגע.';

  @override
  String get guildSettingsMembersSearchHint => 'חיפוש לפי שם משתמש או מזהה';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count חברים';
  }

  @override
  String get guildMembersRecentTitle => 'חברים שנוספו לאחרונה';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'מציג $displayedCount מתוך $totalCount חברים בסך הכל';
  }

  @override
  String get guildMembersSort => 'מיון';

  @override
  String get guildSettingsMembersSortNewest => 'החדשים ביותר תחילה';

  @override
  String get guildMembersSortOldest => 'הישנים ביותר תחילה';

  @override
  String get guildMembersColumnName => 'שם';

  @override
  String get guildMembersColumnMemberSince => 'חבר מאז';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'הצטרפות ל-$productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'שיטת הצטרפות';

  @override
  String get guildMembersColumnRoles => 'תפקידים';

  @override
  String get guildMembersFilterMemberSince => 'סינון לפי תאריך הצטרפות';

  @override
  String get guildMembersFilterJoinedProduct => 'סינון לפי תאריך יצירת החשבון';

  @override
  String get guildMembersFilterJoinMethod => 'סינון לפי שיטת הצטרפות';

  @override
  String get guildMembersFilterRoles => 'סינון לפי תפקידים';

  @override
  String get guildMembersFilterAll => 'הכל';

  @override
  String get guildMembersFilterPast1Hour => 'השעה האחרונה';

  @override
  String get guildMembersFilterPast24Hours => '24 השעות האחרונות';

  @override
  String get guildMembersFilterPast7Days => '7 הימים האחרונים';

  @override
  String get guildMembersFilterPast2Weeks => 'השבועיים האחרונים';

  @override
  String get guildMembersFilterPast3Weeks => '3 השבועות האחרונים';

  @override
  String get guildMembersFilterPast4Weeks => '4 השבועות האחרונים';

  @override
  String get guildMembersFilterPast3Months => '3 החודשים האחרונים';

  @override
  String get guildMembersFilterCustomRange => 'טווח מותאם אישית...';

  @override
  String get guildMembersDateRangeTitle => 'טווח תאריכים מותאם אישית';

  @override
  String get guildMembersDateAfter => 'אחרי תאריך';

  @override
  String get guildMembersDateBefore => 'לפני תאריך';

  @override
  String get guildMembersClearAll => 'נקה הכל';

  @override
  String get guildMembersRowsPerPage => 'שורות לעמוד';

  @override
  String get guildMembersEmptySearch => 'אף אחד לא תואם לחיפוש זה.';

  @override
  String get guildMembersLoadError =>
      'משהו השתבש בטעינת החברים. יש לנסות שוב מאוחר יותר.';

  @override
  String get guildMembersIndexing => 'מאנדקס חברים…';

  @override
  String get guildMembersJoinSourceCreator => 'יוצר הקהילה';

  @override
  String get guildMembersJoinSourceInvite => 'הזמן';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'הזמנה ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'הוזמן/ה על ידי $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'כתובת URL מותאמת אישית';

  @override
  String get guildMembersJoinSourceBotInvite => 'הזמנת בוט';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'מנהל פלטפורמה';

  @override
  String get guildMembersJoinSourceDiscovery => 'גילוי';

  @override
  String get guildMembersJoinMethodUnknown => 'לא ידוע';

  @override
  String get guildMembersCommunityOwner => 'בעל קהילה';

  @override
  String get guildMembersViewAllRoles => 'הצגת כל התפקידים';

  @override
  String get guildMembersJoinedJustNow => 'זה עתה';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דקות',
      one: 'לפני דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      one: 'לפני שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'חברים';

  @override
  String get guildSettingsInvitesTitle => 'הזמנות';

  @override
  String get guildSettingsInvitesDescription =>
      'הצגת כל ההזמנות לקהילה זו. כדי ליצור הזמנה חדשה, עבור לערוץ והשתמש בלחצן ההזמנה.';

  @override
  String get guildSettingsInvitesEmpty => 'אין קישורי הזמנה';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'לקהילה הזו אין עדיין קישורי הזמנה. עבור לערוץ וצור הזמנה כדי להזמין אנשים.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'טעינת ההזמנות נכשלה';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'אירעה שגיאה בטעינת ההזמנות. יש לנסות שוב.';

  @override
  String get guildSettingsInvitesTryAgain => 'נסה שוב';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'הצג תאריך יצירה במקום תאריך תפוגה';

  @override
  String get guildSettingsInvitesPauseInvites => 'השהה הזמנות';

  @override
  String get guildSettingsInvitesEnableInvites => 'הפעל הזמנות';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'השהיית הזמנות לקהילה זו';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'הפעלת הזמנות לקהילה זו';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'להשהות הזמנות? משתמשים חדשים לא יוכלו להצטרף דרך קישורי הזמנה עד שתפעיל אותם מחדש. חברים קיימים לא יושפעו.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'לאפשר הזמנות? משתמשים יוכלו להצטרף שוב לקהילה הזו דרך קישורי הזמנה.';

  @override
  String get guildSettingsInvitesPause => 'השהה';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'ההזמנות מושהות בקהילה זו.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'ההזמנות מושהות כי $productName זיהה פשיטה אפשרית. משתמשים חדשים לא יכולים להצטרף כרגע.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'מזמין:';

  @override
  String get guildSettingsInvitesLabelChannel => 'ערוץ:';

  @override
  String get guildSettingsInvitesLabelCode => 'קוד:';

  @override
  String get guildSettingsInvitesLabelUses => 'שימושים:';

  @override
  String get guildSettingsInvitesLabelCreated => 'נוצר:';

  @override
  String get guildSettingsInvitesLabelExpires => 'תפוגה:';

  @override
  String get guildSettingsInvitesUnknown => 'לא ידוע';

  @override
  String get guildSettingsInvitesNoCategory => 'ללא קטגוריה';

  @override
  String get guildSettingsInvitesExpired => 'פג תוקף';

  @override
  String get guildSettingsInvitesNever => 'אף פעם';

  @override
  String get guildSettingsInvitesCopyLink => 'העתקת קישור להזמנה';

  @override
  String get guildSettingsInvitesRevoke => 'ביטול הזמנה';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'לא ניתן לבטל את ההזמנה';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'הקישור עדיין עשוי לפעול. נסה שוב בעוד רגע.';

  @override
  String get guildSettingsBansDescription => 'הצגה וניהול של משתמשים חסומים.';

  @override
  String get guildSettingsBansSearchHint => 'חיפוש חסימות';

  @override
  String get guildSettingsBansEmpty => 'אין משתמשים חסומים.';

  @override
  String get guildSettingsBanExpiresLabel => 'תפוגה';

  @override
  String get guildSettingsBansNoSearchResults =>
      'לא נמצאו חסימות התואמות את החיפוש שלך.';

  @override
  String get guildSettingsBanDetailsTitle => 'פרטי חסימה';

  @override
  String get guildSettingsBanViewDetails => 'הצגת פרטים';

  @override
  String get guildSettingsBannedOn => 'תאריך החסימה';

  @override
  String get guildSettingsBannedBy => 'נחסם על ידי';

  @override
  String get guildSettingsRevokeBanTitle => 'ביטול חסימה';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'האם אתה בטוח שברצונך לבטל את החסימה של $displayName? הם יוכלו להצטרף מחדש לקהילה.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'ביטלה את החסימה עבור $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'הגדרות קהילה';

  @override
  String get guildSettingsDeleteCommunity => 'מחיקת קהילה';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'האם למחוק את הקהילה הזו? לא ניתן לבטל פעולה זו. כל הערוצים, ההודעות וההגדרות יימחקו לצמיתות.';

  @override
  String get guildSettingsCommunityDeleted => 'הקהילה נמחקה';

  @override
  String get guildSettingsDeleteCommunityFailed => 'לא ניתן היה למחוק קהילה זו';

  @override
  String get guildSettingsCategoryExpressions => 'ביטויים';

  @override
  String get guildSettingsCategoryCommunity => 'קהילה';

  @override
  String get guildSettingsCategoryIntegrations => 'אינטגרציות';

  @override
  String get guildSettingsCategoryPeople => 'אנשים';

  @override
  String get guildSettingsOverviewBrandingTitle => 'מיתוג';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'עדכן את הסמל, השם, הבאנר ורקע ההזמנה שלך';

  @override
  String get guildSettingsOverviewBannerUpload => 'העלאת באנר';

  @override
  String get guildSettingsOverviewIdleTitle => 'הגדרות מצב לא פעיל';

  @override
  String get guildSettingsOverviewIdleDescription => 'הגדר ערוץ AFK וזמן קצוב';

  @override
  String get guildSettingsOverviewSystemTitle => 'מערכת וקבלת פנים';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'בחר יעד להודעות מערכת וברכה';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'התראות ברירת מחדל';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'קהילות עם יותר מ-250 אנשים מוגדרות אוטומטית למצב \"אזכורים בלבד\". ההגדרה המקורית שלך נשמרת ותשוחזר אם הקהילה תרד מתחת ל-250 חברים.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'אפשר שמות גמישים לערוצי טקסט';

  @override
  String get guildSettingsOverviewHideOwnerCrown => 'הסתר את כתר בעל הקהילה';

  @override
  String get guildSettingsOverviewDetachedBanner => 'באנר מנותק';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'מציג את הבאנר במקטע משלו מתחת לכותרת הקהילה.';

  @override
  String get guildSettingsOverviewUploadIcon => 'העלאת אייקון';

  @override
  String get guildSettingsOverviewRemoveImage => 'הסר';

  @override
  String get guildSettingsOverviewSplashTitle => 'רקע להזמנה';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'רקע הטמעת צ\'אט';

  @override
  String get guildSettingsOverviewUploadBackground => 'העלאת תמונת רקע';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'אין באנר לקהילה';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'אין תמונת רקע להזמנה';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'תצוגה מקדימה';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'כך נראית ההזמנה שלך למבקרים.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'שמות ערוצי טקסט';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'כתר בעל הקהילה';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'הגדר אם סמל הכתר יוצג לצד בעלי הקהילה';

  @override
  String get guildSettingsSplashCardAlignment => 'יישור כרטיס';

  @override
  String get guildSettingsSplashAlignmentCenter => 'מרכז';

  @override
  String get guildSettingsSplashAlignmentLeft => 'שמאל';

  @override
  String get guildSettingsSplashAlignmentRight => 'ימין';

  @override
  String get guildSettingsSplashAlignmentHint => 'חל רק על מסכים רחבים.';

  @override
  String get permissionReadMessageHistory => 'קריאת היסטוריית הודעות';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'שנה את מה שמשתמשים ללא \"$permission\" יכולים לראות';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'השתמש בחלון ייעודי כדי להגדיר תאריך סף להיסטוריית הודעות עבור חברים שאין להם את ההרשאה $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'פתח את סף היסטוריית ההודעות';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'סף היסטוריית ההודעות';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'הפעל סף היסטוריית הודעות';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'תאריך סף';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'חברים ללא היסטוריית קריאת הודעות יכולים להציג הודעות שנשלחו לאחר תאריך זה.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'סף היסטוריית ההודעות עודכן';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'אפשר אותיות גדולות ורווחים בשמות ערוצי טקסט. כשהאפשרות כבויה, השמות מוגבלים לאותיות קטנות עם מקפים וקווים תחתונים.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'מסיר את סמל הכתר ליד הבעלים של הקהילה בכל המשטחים.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'אייקונים מונפשים דורשים את תכונת הקהילה \"אייקונים מונפשים\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'באנרים מונפשים דורשים את תכונת הקהילה \"באנר מונפש\".';

  @override
  String get guildSettingsAfkChannel => 'ערוץ AFK / לא פעיל';

  @override
  String get guildSettingsAfkChannelHint =>
      'העבר חברים לערוץ זה כשהם לא פעילים.';

  @override
  String get guildSettingsNoAfkChannel => 'אין ערוץ AFK';

  @override
  String get guildSettingsAfkTimeout => 'זמן חוסר פעילות';

  @override
  String get guildSettingsAfkTimeout1Min => 'דקה אחת';

  @override
  String get guildSettingsAfkTimeout5Min => '5 דקות';

  @override
  String get guildSettingsAfkTimeout15Min => '15 דקות';

  @override
  String get guildSettingsAfkTimeout30Min => '30 דקות';

  @override
  String get guildSettingsAfkTimeout1Hour => 'שעה אחת';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get guildSettingsSystemChannel => 'ערוץ יעד';

  @override
  String get guildSettingsSystemChannelHint =>
      'הודעות קבלת פנים ומערכת יופיעו כאן.';

  @override
  String get guildSettingsNoSystemChannel => 'אין ערוץ מערכת';

  @override
  String get guildSettingsHideJoinMessages => 'הסתרת הודעות הצטרפות';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'מסיר הודעות הצטרפות מהערוץ הנבחר.';

  @override
  String get guildSettingsDefaultNotifications => 'הגדרות ברירת מחדל להתראות';

  @override
  String get guildSettingsNotificationsAll => 'כל ההודעות';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'שלח התראות על כל ההודעות';

  @override
  String get guildSettingsNotificationsMentions => 'אזכורים בלבד';

  @override
  String get guildSettingsNotificationsMentionsDescription => 'הודע רק בהזכרות';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. מקסימום 10MB. מינימום: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. מקסימום 10MB. מינימום: 960×540px (יחס 16:9). מוצג בהזמנות בצ\'אט.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'סינון תוכן';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'סינון אוטומטי של הודעות עם תוכן בוטה בערוצים שלא סומנו כבעלי תוכן למבוגרים.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'קהילות המופיעות בגילוי חייבות לסרוק הודעות מכל החברים. לא ניתן לשנות הגדרה זו כל עוד הקהילה שלך מופיעה בגילוי.';

  @override
  String get guildSettingsContentFilterOff => 'כבוי';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'אפשר לקהילה לנהל את עצמה';

  @override
  String get guildSettingsContentFilterNoRole => 'סינון חברים ללא תפקידים';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'מומלץ לרוב הקהילות';

  @override
  String get guildSettingsContentFilterAll => 'סינון כולם';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'הגנה מרבית למרחבים ידידותיים למשפחה';

  @override
  String get guildSettingsContentWarningToggle => 'הצגת אזהרת תוכן';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'מפעיל הנחיה להסכמה לפני הכניסה לכל ערוץ.';

  @override
  String get guildSettingsContentWarningText => 'טקסט אזהרה מותאם אישית';

  @override
  String get guildSettingsContentWarningTextPlaceholder => 'יש כאן תוכן רגיש.';

  @override
  String get guildSettingsModeration2faTitle => 'דרישת אימות דו-שלבי';

  @override
  String get guildSettingsModeration2faDescription =>
      'דרוש אימות דו-שלבי למנהלים לפני שהם יכולים להשעות, לגרש, להגביל זמנית או למחוק הודעות.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'דרוש אימות דו-שלבי לפעולות ניהול';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'יש להפעיל אימות דו-שלבי בחשבונך כדי לשנות הגדרה זו';

  @override
  String get guildSettingsEmojiSearchHint => 'חיפוש אימוג\'י';

  @override
  String get guildSettingsEmojiUploadTitle => 'העלאת אימוג\'י';

  @override
  String get guildSettingsEmojiSlotsTitle => 'מקומות לאימוג\'י';

  @override
  String get guildSettingsEmojiDropZone => 'גרור ושחרר קובצי אימוג\'י לכאן';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'טעינת האימוג\'י נכשלה. יש לנסות שוב מאוחר יותר.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'לא נמצאו אימוג\'ים התואמים לחיפוש שלך.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'הגעת למספר המרבי של אימוג\'י. מחק אימוג\'י קיימים כדי לפנות מקום.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'שמות אימוג\'י צריכים לכלול לפחות 2 תווים ויכולים להשתמש באותיות, מספרים וקו תחתון. גודל האימוג\'י לא יעלה על $maxSize. תמונות סטטיות יוקטנו לגודל של 128x128 פיקסלים ויידחסו באופן אוטומטי. אימוג\'ים מונפשים וקבצי SVG צריכים כבר לעמוד במגבלה.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'לא ניתן היה להוסיף חלק מהאימוג\'י';

  @override
  String get guildSettingsEmojiRenameTitle => 'שנה שם אימוג\'י';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 תווים, אותיות, מספרים, קווים תחתונים.';

  @override
  String get guildSettingsEmojiColumnName => 'שם';

  @override
  String get guildSettingsEmojiColumnUploader => 'הועלה על ידי';

  @override
  String get guildSettingsEmojiDeleteTitle => 'מחיקת אימוג\'י';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'למחוק את :$name:? לא ניתן לבטל.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => 'מחק אימוג\'י זה מהאחסון ומה-CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'שם האימוג\'י חייב להיות באורך 2 תווים לפחות';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'שם האימוג\'י יכול להכיל עד 32 תווים';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'שם אימוג\'י שגוי';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'לא ניתן היה לשנות את שם האימוג\'י הזה';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'לא ניתן למחוק את האימוג\'י הזה';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'אפשר לאחרים לשכפל את האימוג\'י שלך';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'כאשר מופעל, חברים מקהילות אחרות יכולים להשתמש בקיצור הדרך \"שכפול\" בלחיצה אחת בתוך האפליקציה על האימוג\'י המותאמים אישית שלך. זה לא מונע מהם לשמור את התמונה ולהעלות אותה בעצמם.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'אפשר לאחרים לשכפל את המדבקות שלך';

  @override
  String get guildSettingsCloneStickerDescription =>
      'כאשר מופעל, חברים מקהילות אחרות יכולים להשתמש בקיצור הדרך \"שכפול\" בלחיצה אחת בתוך האפליקציה על המדבקות המותאמות אישית שלך. זה לא מונע מהם לשמור את התמונה ולהעלות אותה בעצמם.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'רק חברים עם ההרשאה \"$permission\" יכולים לשנות זאת.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'לא ניתן לעדכן את שכפול האימוג\'י';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'לא ניתן לעדכן את שכפול המדבקות';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'אימוג\'י שאינם מונפשים ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'אימוג\'י מונפש ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'חיפוש מדבקות';

  @override
  String get guildSettingsStickerSlotsTitle => 'מקומות למדבקות';

  @override
  String get guildSettingsStickerUploadTitle => 'העלאת מדבקה';

  @override
  String get guildSettingsStickerDropZone =>
      'גרור ושחרר קובץ מדבקה לכאן (אחד בכל פעם)';

  @override
  String get guildSettingsStickerDensity => 'צפיפות מדבקות';

  @override
  String get guildSettingsStickerDensityCozy => 'מרווח';

  @override
  String get guildSettingsStickerDensityCompact => 'קומפקטי';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'טעינת המדבקות נכשלה';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'אירעה שגיאה בטעינת המדבקות. יש לנסות שוב.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'לא נמצאו מדבקות התואמות לחיפוש שלך.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'הגעת למספר המרבי של מדבקות. מחק מדבקות קיימות כדי לפנות מקום.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'מדבקות נשמרות ברזולוציה של 320x320 פיקסלים וצריכות להיות קטנות מ-$maxSize. תמונות סטטיות יוקטנו ויידחסו באופן אוטומטי. מדבקות מונפשות וקבצי SVG צריכים לעמוד במגבלה כבר מראש.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'הוספת מדבקה';

  @override
  String get guildSettingsStickerEditTitle => 'עריכת מדבקה';

  @override
  String get guildSettingsStickerNameLabel => 'שם';

  @override
  String get guildSettingsStickerNameHint => 'המדבקה המדהימה שלי';

  @override
  String get guildSettingsStickerDescriptionLabel => 'תיאור';

  @override
  String get guildSettingsStickerDescriptionHint => 'תאר את המדבקה';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'תגיות ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'הוספת תגית';

  @override
  String get guildSettingsStickerTagAdd => 'הוספה';

  @override
  String get guildSettingsStickerNameRequired => 'שם הוא שדה חובה';

  @override
  String get guildSettingsStickerNameTooShort => 'השם חייב להכיל לפחות 2 תווים';

  @override
  String get guildSettingsStickerNameTooLong =>
      'השם חייב להיות בן 30 תווים או פחות';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'התיאור חייב להיות בן 500 תווים או פחות';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'לא ניתן ליצור את המדבקה הזו';

  @override
  String get guildSettingsStickerDeleteTitle => 'מחיקת מדבקה';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'למחוק את \"$name\"? לא ניתן לבטל.';
  }

  @override
  String get guildSettingsStickerPurgeLabel => 'מחק מדבקה זו מהאחסון ומה-CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'לא ניתן היה למחוק את המדבקה הזו';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'כדי ליצור webhook, פתח את $channelSettingsPath. עדיין ניתן לערוך ולארגן את כל ה-webhooks הקיימים כאן.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'משתמשים חסומים';

  @override
  String get guildSettingsInvitesTableInviter => 'מזמין';

  @override
  String get guildSettingsInvitesTableChannel => 'ערוץ';

  @override
  String get guildSettingsInvitesTableCode => 'קוד';

  @override
  String get guildSettingsInvitesTableUses => 'מספר שימושים';

  @override
  String get guildSettingsInvitesTableCreated => 'נוצר';

  @override
  String get guildSettingsInvitesTableExpires => 'תפוגה';

  @override
  String get guildSettingsAuditLogFilterUser => 'סינון לפי משתמש';

  @override
  String get guildSettingsAuditLogFilterAction => 'סינון לפי פעולה';

  @override
  String get createDm => 'יצירת צ\'אט';

  @override
  String get createGroupDm => 'יצירת צ\'אט קבוצתי';

  @override
  String get createDmNewMessage => 'הודעה חדשה';

  @override
  String get createDmSelectFriends => 'בחירת חברים';

  @override
  String get createDmChooseFriendsSubtitle => 'בחר חברים לשלוח להם הודעה.';

  @override
  String get createDmSearchFriends => 'חיפוש חברים';

  @override
  String get createDmNoFriendsFound => 'לא נמצאו חברים';

  @override
  String get createDmNoFriendsYet => 'אין לך חברים עדיין';

  @override
  String get createDmClaimToStartDms =>
      'תבע את החשבון שלך כדי להתחיל צ\'אטים פרטיים.';

  @override
  String get createDmVerifyToStartDms =>
      'יש לאמת את כתובת האימייל שלך כדי להתחיל בצ\'אטים פרטיים.';

  @override
  String get createDmVerifyYourEmail => 'אמת את כתובת האימייל שלך';

  @override
  String get createDmNewGroup => 'קבוצה חדשה';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'צור קבוצה חדשה עם $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'אישור קבוצה חדשה';

  @override
  String get createDmCreateNewGroup => 'יצירת קבוצה חדשה';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'הסר את $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'כבר יש לך קבוצה עם המשתמשים האלה. האם ברצונך ליצור קבוצה חדשה? גם זה בסדר!';

  @override
  String get createDmNoActivityYet => 'אין עדיין פעילות';

  @override
  String get createDmSomeUsersCantBeAdded => 'לא ניתן להוסיף חלק מהמשתמשים';

  @override
  String get createDmCreateWithoutThem => 'ליצור בלעדיהם';

  @override
  String get createDmUnaddableIntro =>
      'לא ניתן להוסיף את האנשים הבאים לצ\'אט הקבוצתי הזה:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'צור את ההודעה הקבוצתית עם יתרת $count הנמענים ודלג על האחרים?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'אין נמענים נוספים שאפשר ליצור איתם צ\'אט קבוצתי.';

  @override
  String get createDmUnaddableUserNotFound => 'משתמש לא נמצא';

  @override
  String get createDmUnaddableBlocked => 'אינך יכול לשלוח הודעה למשתמש זה';

  @override
  String get createDmUnaddableNotFriends => 'לא ברשימת החברים שלך';

  @override
  String get createDmUnaddableGroupDisabled =>
      'לא מאפשר/ת הוספה לצ\'אטים קבוצתיים';

  @override
  String get dmListMessagesTitle => 'הודעות';

  @override
  String get dmListDirectMessagesTitle => 'הודעות פרטיות';

  @override
  String get dmListFriendsButton => 'חברים';

  @override
  String get keybindsSearchShortcuts => 'חיפוש קיצורי דרך';

  @override
  String get keybindSectionDefaults => 'ברירות מחדל';

  @override
  String get keybindSectionMessages => 'הודעות';

  @override
  String get keybindSectionNavigation => 'ניווט';

  @override
  String get keybindSectionDragAndDrop => 'גרור ושחרר';

  @override
  String get keybindSectionChat => 'צ\'אט';

  @override
  String get keybindSectionVoiceAndVideo => 'קול ווידאו';

  @override
  String get keybindSectionMisc => 'שונות';

  @override
  String get keybindActionShowShortcutsList => 'הצגת רשימת קיצורי המקלדת';

  @override
  String get keybindActionCopyText => 'העתקת טקסט';

  @override
  String get keybindActionMarkUnread => 'סמן כלא נקרא';

  @override
  String get keybindActionFocusTextarea => 'מיקוד שדה טקסט';

  @override
  String get keybindActionSwitchCommunities => 'החלפה בין קהילות';

  @override
  String get keybindActionSwitchChannels => 'החלפה בין ערוצים';

  @override
  String get keybindActionHistoryBack => 'מעבר אחורה בהיסטוריית הערוצים שנצפו';

  @override
  String get keybindActionHistoryForward =>
      'מעבר קדימה בהיסטוריית הערוצים שנצפו';

  @override
  String get keybindActionJumpUnreadChannels => 'קפיצה בין ערוצים שלא נקראו';

  @override
  String get keybindActionJumpMentionChannels =>
      'קפיצה בין ערוצים שלא נקראו עם אזכורים';

  @override
  String get keybindActionJumpCurrentCall => 'קפיצה לשיחה הנוכחית';

  @override
  String get keybindActionToggleLastGuildDms =>
      'החלפה בין הקהילה האחרונה לצ\'אטים פרטיים';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'עבור לקהילה הקודמת או לצ\'אטים פרטיים';

  @override
  String get keybindActionNextCommunityOrDms =>
      'עבור לקהילה הבאה או לצ\'אטים פרטיים';

  @override
  String get keybindActionGoToDms => 'עבור להודעות הפרטיות';

  @override
  String get keybindActionGoToFirstCommunity => 'עבור לקהילה הראשונה';

  @override
  String get keybindActionGoToSecondCommunity => 'עבור לקהילה השנייה';

  @override
  String get keybindActionGoToThirdCommunity => 'עבור לקהילה השלישית';

  @override
  String get keybindActionGoToFourthCommunity => 'עבור לקהילה הרביעית';

  @override
  String get keybindActionGoToFifthCommunity => 'עבור לקהילה החמישית';

  @override
  String get keybindActionGoToSixthCommunity => 'עבור לקהילה השישית';

  @override
  String get keybindActionGoToSeventhCommunity => 'עבור לקהילה השביעית';

  @override
  String get keybindActionGoToEighthCommunity => 'עבור לקהילה השמינית';

  @override
  String get keybindActionToggleQuickSwitcher => 'הצגת/הסתרת המחליף המהיר';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'יצירת קהילה או הצטרפות אליה';

  @override
  String get keybindActionStartDragAndDrop => 'התחלת גרירה ושחרור';

  @override
  String get keybindActionMove => 'העברה';

  @override
  String get keybindActionDropItem => 'שחרור פריט';

  @override
  String get keybindActionCancel => 'ביטול';

  @override
  String get keybindActionMarkCommunityRead => 'סמן קהילה כנקראת';

  @override
  String get keybindActionMarkChannelRead => 'סמן ערוץ כנקרא';

  @override
  String get keybindActionStartGroupDm => 'התחלת צ\'אט קבוצתי';

  @override
  String get keybindActionTogglePinnedMessages => 'הצגת/הסתרת ההודעות המוצמדות';

  @override
  String get keybindActionToggleInbox => 'הצגת/הסתרת תיבת הדואר הנכנס';

  @override
  String get keybindActionMarkTopInboxRead =>
      'סמן את הערוץ העליון בתיבת הדואר הנכנס כנקרא';

  @override
  String get keybindActionMarkAllInboxRead =>
      'סמן את כל ערוצי תיבת הדואר הנכנס כנקראים';

  @override
  String get keybindActionToggleMemberList =>
      'הצגת/הסתרת רשימת החברים או הצ\'אט הקולי';

  @override
  String get keybindActionToggleEmojiPicker => 'הצגת/הסתרת בורר האימוג\'י';

  @override
  String get keybindActionToggleGifPicker => 'הצגת/הסתרת בורר ה-GIF';

  @override
  String get keybindActionToggleStickerPicker => 'הצגת/הסתרת בורר המדבקות';

  @override
  String get keybindActionScrollChatUp => 'גלול את הצ\'אט למעלה';

  @override
  String get keybindActionScrollChatDown => 'גלול את הצ\'אט למטה';

  @override
  String get keybindActionJumpOldestUnread =>
      'קפיצה להודעה הישנה ביותר שלא נקראה';

  @override
  String get keybindActionFocusComposer => 'מיקוד שדה הטקסט';

  @override
  String get keybindActionUploadFile => 'העלאת קובץ';

  @override
  String get keybindActionCopyChannelLink => 'העתקת קישור לערוץ';

  @override
  String get keybindActionSendVoiceMessage => 'שלח הודעה קולית';

  @override
  String get keybindActionAnswerCall => 'מענה לשיחה הנכנסת';

  @override
  String get keybindActionDeclineCall => 'דחה את השיחה הנכנסת';

  @override
  String get keybindActionStartDmCall => 'התחלת שיחה בצ\'אט פרטי או קבוצתי';

  @override
  String get keybindActionToggleSoundboard => 'הצגת/הסתרת הסאונדבורד';

  @override
  String get keybindActionToggleCompactCallView =>
      'הרחבה או כיווץ של תצוגת שיחה מקוצרת';

  @override
  String get keybindActionPushToTalkPriority => 'דיבור בלחיצה (עדיפות)';

  @override
  String get keybindActionVoiceActivityPriority => 'עדיפות לפעילות קולית';

  @override
  String get keybindActionOpenHelp => 'פתח עזרה';

  @override
  String get keybindActionSearchMessages => 'חיפוש הודעות';

  @override
  String get keybindActionOpenContextMenu => 'פתח את תפריט ההקשר';

  @override
  String get keybindActionOpenSettings => 'פתח את ההגדרות שלך';

  @override
  String get keybindActionOpenThemeStudio => 'פתיחת סטודיו העיצוב בחלון קופץ';

  @override
  String get keybindActionZoomIn => 'התקרבות';

  @override
  String get keybindActionZoomOut => 'התרחקות';

  @override
  String get keybindActionZoomReset => 'איפוס זום';

  @override
  String get clipboardPasteFailed =>
      'לא ניתן היה להדביק. הלוח היה ריק או חסום עבור אפליקציה זו.';

  @override
  String get homeQuickActionDms => 'הודעות ישירות';

  @override
  String get assistantNeedsLogin => 'פתח את Fluxer והיכנס קודם.';

  @override
  String get assistantNotInVoice => 'אינך בשיחה.';

  @override
  String get assistantNotFound => 'Fluxer לא מצא את זה.';

  @override
  String get assistantDmsDisabled => 'הודעות פרטיות מושבתות במופע זה.';

  @override
  String get assistantFailed => 'Fluxer לא הצליח להשלים זאת.';

  @override
  String get assistantOkMuted => 'המיקרופון מושתק.';

  @override
  String get assistantOkUnmuted => 'השתקת המיקרופון בוטלה.';

  @override
  String get assistantOkLeftVoice => 'יצאת מהערוץ הקולי.';

  @override
  String get assistantOkJoinedVoice => 'מצטרף לערוץ הקולי.';

  @override
  String get assistantOkStartedCall => 'מתחיל את השיחה.';

  @override
  String assistantOkStatusSet(String status) {
    return 'הסטטוס הוגדר ל-$status.';
  }

  @override
  String get assistantOkOpened => 'פותח את Fluxer.';

  @override
  String get assistantOkMessageSent => 'ההודעה נשלחה.';

  @override
  String get assistantOkCustomStatusSet => 'הסטטוס המותאם אישית עודכן.';

  @override
  String get assistantOkCustomStatusCleared => 'הסטטוס המותאם אישית נוקה.';

  @override
  String get guildNavbarAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'פרסם עדכונים שקהילות אחרות יכולות לעקוב אחריהם לערוצים שלהן';

  @override
  String get channelDetailsAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get channelSettingsAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'מאפשר לקהילות אחרות לעקוב אחר הערוץ הזה ולקבל עותקים של מה שאתה מפרסם.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'להפסיק להיות ערוץ הכרזות?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ערוצים עוקבים אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקבים האלה.',
      two:
          'שני ערוצים עוקבים אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקבים האלה.',
      one: 'ערוץ אחד עוקב אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקב הזה.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'המרת ערוץ זה לערוץ טקסט תבטל את המעקב של כל הערוצים שעוקבים אחריו.';

  @override
  String get channelSettingsConvertChannel => 'המר';

  @override
  String get channelSettingsConvertFailed => 'לא ניתן היה להמיר את הערוץ הזה';

  @override
  String get channelSettingsChannelHasFollowers =>
      'ערוצים אחרים עדיין עוקבים אחר ערוץ זה. הסר את המעקבים האלה לפני ההמרה.';

  @override
  String get channelMenuFollow => 'עקוב אחר ערוץ';

  @override
  String get channelFollowTitle => 'עקוב אחר הערוץ הזה';

  @override
  String get channelFollowBody =>
      'בחר לאן יישלחו ההודעות שפורסמו בו. ניתן לבטל את המעקב בכל עת בהגדרות קהילה ← Webhooks.';

  @override
  String get channelFollowCommunity => 'קהילה';

  @override
  String get channelFollowChannel => 'ערוץ';

  @override
  String get channelFollowAgeWarning =>
      'זה ערוץ עם הגבלת גיל. עדכונים יכולים להישלח רק לערוצים עם הגבלת גיל.';

  @override
  String get channelFollowContentWarning =>
      'הערוץ הזה מכיל אזהרת תוכן. עדכונים יכולים להישלח רק לערוצים עם אזהרת תוכן או הגבלת גיל.';

  @override
  String get channelFollowHiddenHint =>
      'קהילות וערוצים שבהם אינך יכול לנהל Webhooks מוסתרים.';

  @override
  String get channelFollowEmpty =>
      'אינך יכול לנהל Webhooks באף קהילה. בקש ממנהל לעקוב אחר הערוץ הזה.';

  @override
  String get channelFollowSubmit => 'עקוב';

  @override
  String get channelFollowFailed => 'לא ניתן היה לעקוב אחר הערוץ הזה.';

  @override
  String get channelFollowSuccessTitle => 'עדכונים בדרך!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'הודעות שפורסמו ב-$sourceName יופיעו ב-#$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'הבנתי!';

  @override
  String get channelFollowBarrier =>
      'עקוב אחר הערוץ הזה כדי לקבל את ההכרזות האלה בערוץ שתבחר.';

  @override
  String get channelHeaderFollow => 'עקוב אחר ערוץ';

  @override
  String get chatMessagePublish => 'פרסם';

  @override
  String get chatMessagePublished => 'פורסם';

  @override
  String get chatMessagePublishConfirmTitle => 'לפרסם הודעה?';

  @override
  String get chatMessagePublishConfirmBody =>
      'פעולה זו שולחת עותק לכל ערוץ שעוקב אחרי ערוץ זה.';

  @override
  String get chatMessagePublishedToast => 'ההודעה פורסמה';

  @override
  String get chatMessageAlreadyPublished => 'ההודעה הזו כבר פורסמה.';

  @override
  String get chatMessagePublishFailedTitle => 'לא ניתן לפרסם הודעה זו';

  @override
  String get chatMessagePublishFailedBody => 'משהו השתבש. נסה שוב בעוד רגע.';

  @override
  String get chatMessagePublishLimitTitle => 'לאט לאט';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'תוכל לפרסם שוב בעוד $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'אתה מפרסם מהר מדי. נסה שוב בעוד רגע.';

  @override
  String get chatMessageDeletePublished =>
      'פעולה זו תסיר גם את העותקים שנשלחו לערוצים העוקבים אחרי ערוץ זה.';

  @override
  String get chatMessageEditPublishedTitle => 'עריכת הודעה שפורסמה?';

  @override
  String get chatMessageEditPublishedBody =>
      'זה מעדכן את העותקים שנשלחו לערוצים שעוקבים אחרי ערוץ זה.';

  @override
  String get chatMessageEditPublishedSave => 'שמירה';

  @override
  String get chatMessageEditLimitTitle => 'לאט לאט';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'תוכל לערוך את ההודעה שפורסמה שוב בעוד $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'אתה עורך את ההודעה שפורסמה מהר מדי. נסה שוב בעוד רגע.';

  @override
  String get chatMessageOriginalDeleted => '[ההודעה המקורית נמחקה]';

  @override
  String get userTagCommunity => 'קהילה';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username הגדיר/ה את הערוץ הזה לעקוב אחר $source. הודעות שפורסמו שם יופיעו כאן.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username הגדיר/ה את הערוץ הזה לעקוב אחר $source.';
  }

  @override
  String get publishNudgeNotSent => 'עדיין לא נשלח לעוקבים.';

  @override
  String get publishNudgeHideForever => 'אל תציג שוב';

  @override
  String get publishNudgeDismiss => 'סגירה';

  @override
  String get channelSettingsFollowedChannels => 'ערוצים במעקב';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'ערוצי הכרזות שערוץ זה עוקב אחריהם. בטל מעקב כדי להפסיק לקבל עותקים.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'ערוצי הכרזות שאחריהם עוקבים ערוצים בקהילה זו.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'מאת $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'העדכונים מושהים מכיוון שערוץ המקור אינו זמין עוד.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'להפסיק לעקוב אחר $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'ערוץ זה יפסיק לקבל עותקים מערוץ ההכרזות ההוא.';

  @override
  String get channelSettingsUnfollow => 'בטל מעקב';

  @override
  String get crosspostCommunityTitle => 'קהילה';

  @override
  String get crosspostGoToCommunity => 'מעבר לקהילה';

  @override
  String get crosspostJoinCommunity => 'הצטרף לקהילה';

  @override
  String get crosspostSourceFailed =>
      'לא ניתן היה לטעון את הקהילה הזו. נסה שוב בעוד רגע.';

  @override
  String crosspostMembers(int count) {
    return '$count חברים';
  }

  @override
  String crosspostOnline(int count) {
    return '$count מחוברים';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: 'שתי דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שניות',
      two: 'שתי שניות',
      one: 'שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'סוג ערוץ לא נתמך';

  @override
  String get channelUnsupportedBody =>
      'גרסה זו של האפליקציה אינה תומכת בסוג ערוץ זה.';

  @override
  String get channelDetailsUnsupportedChannel => 'ערוץ לא נתמך';

  @override
  String get forumChannelTypeForum => 'פורום';

  @override
  String get forumChannelTypeForumDescription =>
      'פוסטים מאורגנים לפי נושא ותגיות';

  @override
  String get forumChannelTypeMedia => 'מדיה';

  @override
  String get forumChannelTypeMediaDescription =>
      'פוסטים המבוססים על תמונות וסרטונים';

  @override
  String get forumNewPost => 'פוסט חדש';

  @override
  String get forumNewMediaPost => 'פוסט מדיה חדש';

  @override
  String get forumSearchPosts => 'חפש פוסטים';

  @override
  String get forumViewOptions => 'מיון ותצוגה';

  @override
  String get forumSearchIndexing =>
      'החיפוש עדיין בהכנה עבור הקהילה הזו. הפוסטים יופיעו כאן ברגע שהוא יהיה מוכן.';

  @override
  String get forumNoPosts => 'עדיין אין פוסטים';

  @override
  String get forumNoPostsHint => 'היה הראשון לפתוח שיחה כאן.';

  @override
  String get forumNoSearchResults => 'לא נמצאו פוסטים התואמים לחיפוש שלך';

  @override
  String get forumNoSearchResultsHint =>
      'נסה מילים אחרות או נקה את מסנן התגיות.';

  @override
  String get forumCreateFirstPost => 'יצירת הפוסט הראשון';

  @override
  String get forumOlderPosts => 'פוסטים ישנים יותר';

  @override
  String get forumPostsLoadFailed => 'לא ניתן היה לטעון את הפוסטים.';

  @override
  String get forumRetry => 'נסה שוב';

  @override
  String get forumPostPinned => 'מוצמד';

  @override
  String get forumPostLocked => 'נעול';

  @override
  String get forumPostArchived => 'בארכיון';

  @override
  String get forumPostNewBadge => 'חדש';

  @override
  String get forumPostStarterDeleted => 'ההודעה המקורית נמחקה.';

  @override
  String get forumPostBlockedAuthor => 'פוסט ממישהו שחסמת';

  @override
  String get threadBlockedAuthor => 'שרשור ממישהו שחסמת';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות חדשות',
      one: '$count הודעה חדשה',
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
  String get forumPostReact => 'הוספת ריאקציית ברירת המחדל';

  @override
  String get forumOpenPost => 'פתח פוסט';

  @override
  String get forumEditTags => 'ערוך תגיות';

  @override
  String get forumSaveTags => 'שמור תגיות';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בחר עד $count תגיות.',
      one: 'בחר תגית אחת לכל היותר.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'הצמדת פוסט';

  @override
  String get forumUnpinPost => 'בטל הצמדת פוסט';

  @override
  String get forumMarkPostRead => 'סמן כנקרא';

  @override
  String get forumReportPost => 'דיווח על פוסט';

  @override
  String get forumCopyPostLink => 'העתקת קישור';

  @override
  String get forumPostGuidelines => 'הנחיות לפרסום';

  @override
  String get forumGuidelinesPlaceholder =>
      'ספר לאנשים מה לפרסם כאן ואיך לפרסם את זה.';

  @override
  String get forumPostTitle => 'כותרת';

  @override
  String get forumPostMessage => 'הודעה';

  @override
  String get forumPostMessagePlaceholder =>
      'כתוב את ההודעה הראשונה של הפוסט שלך';

  @override
  String get forumPostMediaPlaceholder => 'הוסף כיתוב';

  @override
  String get forumPostTags => 'תגיות';

  @override
  String get forumPostTagsRequired => 'תגיות (חובה)';

  @override
  String get forumPostAddMedia => 'הוסף מדיה';

  @override
  String get forumPostAddFile => 'הוסף קובץ';

  @override
  String get forumPostRemoveAttachment => 'הסר קובץ מצורף';

  @override
  String get forumPostSubmit => 'פרסם';

  @override
  String get forumPostTitleRequired => 'תן כותרת לפוסט שלך.';

  @override
  String get forumPostMediaRequired =>
      'הוסף לפחות תמונה או סרטון אחד כדי לפרסם כאן.';

  @override
  String get forumPostContentRequired => 'כתוב הודעה או הוסף קובץ.';

  @override
  String get forumSortLatestActivity => 'פעילות אחרונה';

  @override
  String get forumSortCreationTime => 'תאריך פרסום';

  @override
  String get forumLayoutList => 'תצוגת רשימה';

  @override
  String get forumLayoutGallery => 'תצוגת גלריה';

  @override
  String get forumNewPostsUnread => 'הצג כלא נקרא עבור פוסטים חדשים';

  @override
  String get forumNewPostsUnreadDescription =>
      'סמן את הערוץ הזה כלא נקרא כשמישהו יוצר פוסט.';

  @override
  String get forumPostSlowmode => 'מצב איטי לפוסטים';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'המתנה בין יצירת פוסטים. \"$bypassSlowmodePermissionLabel\" יכול לעקוף זאת.';
  }

  @override
  String get forumMessageSlowmode => 'מצב איטי להודעות בפוסטים';

  @override
  String get forumMessageSlowmodeDescription =>
      'מצב איטי שחל על הודעות בפוסטים חדשים.';

  @override
  String get forumDefaultAutoArchive => 'הסתר לאחר חוסר פעילות';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'פוסטים חדשים מועברים לארכיון אחרי פרק זמן כזה ללא פעילות.';

  @override
  String get forumDefaultReaction => 'ריאקציה כברירת מחדל';

  @override
  String get forumSetDefaultReaction => 'בחר אימוג\'י';

  @override
  String get forumChangeDefaultReaction => 'שינוי';

  @override
  String get forumRemoveDefaultReaction => 'הסר';

  @override
  String get forumDefaultSortOrder => 'סדר מיון ברירת מחדל';

  @override
  String get forumDefaultLayout => 'פריסה כברירת מחדל';

  @override
  String get forumTagMatchSetting => 'סינון תגיות';

  @override
  String get forumTagMatchSome => 'התאמה לכל אחת מהתגיות שנבחרו';

  @override
  String get forumTagMatchAll => 'התאמה לכל התגיות שנבחרו';

  @override
  String get forumRequireTag => 'חיוב תגיות';

  @override
  String get forumRequireTagDescription =>
      'אנשים חייבים לבחור לפחות תגית אחת כשהם יוצרים פוסט.';

  @override
  String get forumHideMediaDownloads => 'הסתר אפשרויות הורדת מדיה';

  @override
  String get forumHideMediaDownloadsDescription =>
      'הסתר את האפשרויות להורדה, לפתיחה בדפדפן ולהעתקת קישור עבור תמונות וסרטונים בפוסטים.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'תגיות ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'תגיות עוזרות לאנשים למצוא ולסנן פוסטים. רק מנהלים יכולים להחיל תגיות מנוהלות.';

  @override
  String get forumCreateTag => 'יצירת תגית';

  @override
  String get forumEditTag => 'עריכת תגית';

  @override
  String get forumSaveTag => 'שמור תגית';

  @override
  String get forumDeleteTag => 'מחיקת תגית';

  @override
  String get forumTagName => 'שם התגית';

  @override
  String get forumTagEmoji => 'אימוג\'י';

  @override
  String get forumTagRemoveEmoji => 'הסר אימוג\'י';

  @override
  String get forumTagModerated => 'רק מנהלים יכולים להחיל';

  @override
  String get forumTagModeratedDescription =>
      'רק חברים שיכולים לנהל שרשורים יכולים להחיל או להסיר את התגית הזו.';

  @override
  String get forumTagModeratedBadge => 'מנוהלת';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'תוכל לפרסם שוב בעוד $seconds שניות.',
      one: 'תוכל לפרסם שוב בעוד שנייה אחת.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'להתחיל במצב P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'השמע והווידאו עוברים ישירות בין המשתתפים, עם השהיה נמוכה יותר. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. מי שלא יכול להתחבר ישירות לא יוכל להשתתף עד שמישהו יעבור לשיחה רגילה.';
  }

  @override
  String get voiceP2pStartConfirm => 'התחל במצב P2P';

  @override
  String get voiceP2pStartStandard => 'התחל שיחה רגילה';

  @override
  String get voiceP2pJoinTitle => 'להצטרף לשיחת P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'השיחה הזו מחברת את המשתתפים ישירות. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. אם לא תוכל להתחבר ישירות, לא תוכל להשתתף עד שמישהו יעבור לשיחה רגילה.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'הערוץ הזה מאפשר רק שיחות P2P. המשתתפים מתחברים ישירות ויכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. אם לא תוכל להתחבר ישירות, לא תוכל להשתתף.';
  }

  @override
  String get voiceP2pJoinConfirm => 'הצטרף';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'אל תשאל שוב, הסכם תמיד';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'הסכם תמיד להצטרף לשיחות P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'הצטרף לשיחות P2P בלי לשאול. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'חיבור ישיר. המדיה מוצפנת בין המשתתפים.';

  @override
  String get voiceP2pSwitchToStandard => 'החלף לשיחה רגילה';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'כל המשתתפים בשיחה יעברו לשיחה רגילה דרך השרת.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'לא ניתן היה ליצור חיבור ישיר. צא מהשיחה או העבר את כולם לשיחה רגילה.';

  @override
  String get voiceP2pUnavailableError => 'שיחות P2P אינן זמינות כרגע.';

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
      'השיחה הזו היא P2P ונדרשת הסכמתך כדי להצטרף.';

  @override
  String get voiceChannelFullError => 'השיחה הזו מלאה.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'שיתוף מסך מהמכשיר הזה אינו זמין בשיחות P2P.';

  @override
  String get channelMenuJoinP2p => 'התחל שיחת P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'שיחות P2P בלבד';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'המשתתפים מתחברים ישירות ויכולים לראות את כתובות ה-IP זה של זה. כולם חייבים להסכים לפני ההצטרפות. עד $maxParticipants אנשים יכולים להשתתף.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'לא ניתן להתחבר ישירות אל $name';
  }

  @override
  String get favoritesRenameCategory => 'שנה שם קטגוריה';

  @override
  String get friendAcceptFailedTitle => 'לא ניתן לאשר את בקשת החברות';

  @override
  String get friendAcceptUnavailable =>
      'בקשת החברות הזו כבר לא זמינה. רענן ונסה שוב.';

  @override
  String get friendAcceptClaimToAccept =>
      'יש לסיים את ההרשמה כדי לקבל בקשות חברות.';

  @override
  String get friendAcceptFailedMessage =>
      'לא ניתן היה לאשר את בקשת החברות. יש לנסות שוב.';

  @override
  String get friendCancelFailedTitle => 'לא ניתן לבטל את בקשת החברות';

  @override
  String get friendIgnoreFailedTitle => 'לא ניתן להתעלם מבקשת החברות';

  @override
  String get friendIgnoreFailedMessage =>
      'לא ניתן היה להתעלם מבקשת החברות. יש לנסות שוב.';

  @override
  String get friendRemoveFailedTitle => 'לא ניתן להסיר חבר';

  @override
  String get friendRemoveFailedMessage =>
      'לא ניתן להסיר את החבר הזה. יש לנסות שוב.';

  @override
  String get userBlockFailedTitle => 'לא ניתן לחסום את המשתמש';

  @override
  String get userBlockSystemAccount => 'לא ניתן לחסום חשבון זה.';

  @override
  String get userBlockFailedMessage => 'לא ניתן לחסום משתמש זה. יש לנסות שוב.';

  @override
  String get userUnblockFailedTitle => 'לא ניתן לבטל את חסימת המשתמש';

  @override
  String get userUnblockFailedMessage =>
      'לא ניתן לבטל את חסימת המשתמש. יש לנסות שוב.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'לבטל את בקשת החברות שלך אל $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'משהו השתבש';

  @override
  String get errorUnexpectedTryAgain => 'אירעה שגיאה בלתי צפויה. יש לנסות שוב.';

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
  String get errorMessagingPausedTitle => 'שליחת ההודעות מושהית';

  @override
  String get errorMessagingPausedMessage =>
      'שליחת ההודעות בחשבון שלך מושהית כרגע. באימייל שלך מחכה לך שלב קצר אחד כדי להמשיך.';

  @override
  String get errorFeatureDisabledTitle => 'התכונה מושבתת זמנית';

  @override
  String get errorFeatureDisabledMessage =>
      'התכונה הזו מושהית. יש לנסות שוב מאוחר יותר.';

  @override
  String get dmErrorStartConversationTitle => 'לא ניתן להתחיל את השיחה הזו';

  @override
  String get dmErrorCannotMessageMessage =>
      'ייתכן שהמשתמש לא מקבל ממך הודעות, או שכבר אין לכם קהילה משותפת.';

  @override
  String get dmErrorUnknownUserMessage =>
      'המשתמש הזה כבר לא קיים. רענן ונסה שוב.';

  @override
  String get dmErrorClaimMessage =>
      'עליך לתבוע את החשבון שלך לפני שתוכל להתחיל צ\'אט.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'עליך לאמת את כתובת האימייל שלך לפני שתוכל להתחיל צ\'אט.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'בקבוצה הזו יש יותר מדי אנשים';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'הוספת יותר אנשים ממה שמותר בצ\'אט קבוצתי. הסר כמה ונסה שוב.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'הגעת למגבלת הצ\'אטים הקבוצתיים';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'לך או למישהו שאתה מוסיף כבר יש את המספר המרבי של צ\'אטים קבוצתיים פתוחים. צא מאחד מהם ונסה שוב.';

  @override
  String get groupDmAddFailedTitle => 'לא ניתן להוסיף לקבוצה';

  @override
  String get groupDmInviteFailedTitle => 'לא ניתן ליצור קישור הזמנה';

  @override
  String get dmCloseFailedTitle => 'לא ניתן היה לסגור את הצ\'אט';

  @override
  String get groupDmLeaveFailedTitle => 'לא ניתן לעזוב את הקבוצה';

  @override
  String get inviteJoinFailedTitle => 'לא ניתן להצטרף לקהילה';

  @override
  String get inviteErrorPausedMessage =>
      'המנהלים השהו את ההזמנות, ולא ניתן להצטרף כרגע.';

  @override
  String get inviteErrorAtCapacityTitle => 'הקהילה הגיעה למגבלת החברים';

  @override
  String get inviteErrorAtCapacityMessage =>
      'הקהילה הזו הגיעה למגבלת החברים המקסימלית שלה ואינה מקבלת חברים חדשים כרגע.';

  @override
  String get inviteErrorPresenceTitle => 'נדרש חיבור ל-Gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'הזמנות זמניות דורשות חיבור פעיל. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get inviteErrorBannedTitle => 'נחסמת';

  @override
  String get inviteErrorBannedMessage =>
      'נחסמת מהקהילה הזו ואינך יכול להצטרף אליה.';

  @override
  String get inviteErrorIpBannedTitle => 'כתובת ה-IP שלך נחסמה';

  @override
  String get inviteErrorIpBannedMessage =>
      'כתובת ה-IP שלך נחסמה מהקהילה הזו ואינך יכול להצטרף.';

  @override
  String get inviteErrorClaimTitle => 'נדרש אימות חשבון';

  @override
  String get inviteErrorClaimMessage => 'הוסף קודם אימייל וסיסמה לחשבון שלך.';

  @override
  String get leaveCommunityFailedTitle => 'היציאה מהקהילה נכשלה';

  @override
  String get leaveCommunityFailedMessage =>
      'לא ניתן לעזוב כרגע. יש לנסות שוב בעוד רגע.';

  @override
  String get chatSendFailedTitle => 'ההודעה שלך לא נשלחה';

  @override
  String get chatSendFailedMessage => 'נסה לשלוח את ההודעה שוב.';

  @override
  String get chatSendTooQuickTitle => 'אתה שולח הודעות מהר מדי';

  @override
  String get chatRateLimitedMessage => 'האט קצת — המתן רגע לפני שתנסה שוב.';

  @override
  String get chatMatureContentTitle => 'תוכן למבוגרים אינו מותר';

  @override
  String get chatMatureContentGuildMessage =>
      'הערוץ הזה אינו מסומן ככולל תוכן למבוגרים. תוכן למבוגרים ניתן לשלוח רק בערוצים המסומנים ככאלה. בקש ממנהל לעדכן את הערוץ הזה אם זה מתאים.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'אתה או האדם שאתה שולח לו הודעה בחרתם לחסום מדיה רגישה בהודעות ישירות. כל אחד מכם יכול לשנות זאת ב-$settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'הקבוצה הזו אינה מסומנת כבעלת תוכן למבוגרים. בעל הקבוצה יכול להפעיל תוכן למבוגרים בהגדרות הקבוצה אם כל חבריה מעל גיל 18.';

  @override
  String get chatFileTooLargeTitle => 'גודל הקובץ גדול מדי';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'קובץ אחד או יותר שאתה מנסה להעלות חורג ממגבלת הגודל המקסימלית של $maxSize לקובץ.';
  }

  @override
  String get chatHeavyTitle => 'וואו, זה כבד';

  @override
  String get chatReactionsHeavyMessage =>
      'זו הודעה עמוסה במיוחד. יש להסיר חלק מהריאקציות לפני הוספת ריאקציות נוספות.';

  @override
  String get chatReactionTimedOut =>
      'אינך יכול להוסיף ריאקציות חדשות כשאתה בפסק זמן.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      one: 'קובץ אחד',
    );
    return 'אפשר להעלות רק $_temp0 בכל פעם. נסה שוב עם פחות קבצים.';
  }

  @override
  String get chatEditTooQuickTitle => 'אתה עורך הודעות מהר מדי';

  @override
  String get chatEditFailedMessage => 'נסה לערוך את ההודעה שוב.';

  @override
  String get chatDeleteTooQuickTitle => 'אתה מוחק הודעות מהר מדי';

  @override
  String get chatDeleteTooQuickMessage => 'המתן רגע לפני מחיקת הודעות נוספות.';

  @override
  String get chatDeleteFailedTitle => 'לא ניתן היה למחוק את ההודעה הזו';

  @override
  String get chatDeleteFailedMessage => 'נסה למחוק את ההודעה שוב.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'לא ניתן היה למחוק את הקובץ המצורף';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'נסה למחוק את הקובץ המצורף שוב.';

  @override
  String get chatAltTextFailedTitle => 'לא ניתן היה לעדכן את הטקסט החלופי';

  @override
  String get chatAltTextUnknownMessage => 'ההודעה הזו כבר לא קיימת.';

  @override
  String get chatAltTextNoPermission => 'אינך יכול לערוך הודעה זו.';

  @override
  String get chatAltTextUnavailable =>
      'העריכה אינה זמינה באופן זמני. יש לנסות שוב מאוחר יותר.';

  @override
  String get chatAltTextFailedMessage =>
      'לא ניתן היה לעדכן את הטקסט החלופי. יש לנסות שוב.';

  @override
  String get chatPinFailedTitle => 'הצמדת ההודעה נכשלה';

  @override
  String get chatUnpinFailedTitle => 'ביטול הצמדת ההודעה נכשל';

  @override
  String get chatPinFailedMessage => 'משהו השתבש. יש לנסות שוב מאוחר יותר.';

  @override
  String get chatPinBlockedMessage =>
      'אינך יכול ליצור אינטראקציה עם משתמש זה כרגע.';

  @override
  String get bookmarkLimitTitle => 'הגעת למגבלת הסימניות';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סימניות',
      one: 'סימנייה אחת',
    );
    return 'יש לך $_temp0. הסר אחת כדי להוסיף אחרת.';
  }

  @override
  String get errorContentBlockedTitle => 'התוכן נחסם';

  @override
  String get errorContentBlockedMessage =>
      'הפעולה שלך לא הושלמה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך מדובר בטעות, אנא פנה לתמיכה.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'הפעולה שלך לא הושלמה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך מדובר בטעות, אנא פנה למנהלי המערכת של המופע הזה.';

  @override
  String get channelDeletedToast => 'הערוץ נמחק';

  @override
  String get categoryDeletedToast => 'הקטגוריה נמחקה';

  @override
  String get channelDeleteNoPermissionTitle => 'אינך יכול למחוק זאת';

  @override
  String get channelDeleteNoPermissionChannel =>
      'אין לך הרשאה למחוק את הערוץ הזה.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'אין לך הרשאה למחוק קטגוריה זו.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'כבר נמחק';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'הערוץ הזה כבר לא קיים. ייתכן שהוא נמחק.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'קטגוריה זו כבר לא קיימת. ייתכן שהיא נמחקה.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'לא ניתן היה למחוק את הערוץ הזה';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'לא ניתן היה למחוק את הקטגוריה הזו';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'לא ניתן היה לעדכן את הרשאות הערוץ';

  @override
  String get channelSettingsSaveFailedTitle =>
      'לא ניתן היה לשמור את הגדרות הערוץ';

  @override
  String get emojiSlotsFullTitle => 'אין מקומות פנויים לאימוג\'י';

  @override
  String get stickerSlotsFullTitle => 'אין מקומות פנויים למדבקות';

  @override
  String get emojiSomeFailedMessage =>
      'יש לבדוק את הקבצים האלה ולנסות שוב עם תמונות קטנות או פשוטות יותר.';

  @override
  String get emojiNameInvalidCharacters =>
      'שמות אימוג\'י יכולים להכיל רק אותיות, מספרים וקווים תחתונים.';

  @override
  String get emojiErrorGoneTitle => 'האימוג\'י הזה כבר לא קיים';

  @override
  String get emojiRenameGoneMessage =>
      'ייתכן שהוא נמחק. השם שוחזר למצבו הקודם.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'אינך יכול לשנות את שם האימוג\'י הזה';

  @override
  String get emojiRenameNoPermissionMessage =>
      'אין לך הרשאה לשנות את שם האימוג\'י הזה. השם שוחזר לשם הקודם.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'יש להמתין רגע ולנסות לשנות את השם שוב.';

  @override
  String get emojiRenameFailedMessage =>
      'השם שוחזר למה שהיה קודם. יש לנסות שוב בעוד רגע.';

  @override
  String get emojiDeleteGoneMessage => 'נראה שהוא כבר נמחק.';

  @override
  String get emojiDeleteNoPermissionTitle => 'אינך יכול למחוק את האימוג\'י הזה';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'אין לך הרשאה למחוק את האימוג\'י הזה.';

  @override
  String get emojiDeleteRateLimitedMessage => 'יש להמתין רגע ולנסות למחוק שוב.';

  @override
  String get stickerTooLargeTitle => 'המדבקה גדולה מדי';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'שירות ההעלאה דחה את המדבקה הזו מכיוון שהיא גדולה מ-$maxSize. נסה קובץ קטן יותר, תמונה פשוטה יותר או אנימציה קצרה יותר.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'משהו השתבש במהלך הכנת המדבקה. נסה קובץ אחר או נסה שוב בעוד רגע.';

  @override
  String get stickerUpdateFailedTitle => 'לא ניתן היה לעדכן את המדבקה הזו';

  @override
  String get moderationTimeoutFailed =>
      'הטלת פסק זמן על החבר נכשלה. יש לנסות שוב.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'הסרת פסק הזמן נכשלה. יש לנסות שוב.';

  @override
  String get moderationKickFailed => 'הוצאת החבר נכשלה. יש לנסות שוב.';

  @override
  String get moderationBanFailed => 'חסימת החבר נכשלה. יש לנסות שוב.';

  @override
  String get transferOwnershipFailedTitle => 'העברת הבעלות נכשלה';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'לא ניתן להעביר את הבעלות אל $username כרגע.';
  }

  @override
  String get revokeBanFailedTitle => 'לא ניתן לבטל את החסימה';

  @override
  String get voiceModerationNoPermissionTitle => 'אינך יכול לעשות זאת';

  @override
  String get voiceModerationNoPermissionMessage =>
      'אין לך הרשאה לבצע פעולה זו על חבר זה.';

  @override
  String get voiceModerationLeftTitle => 'החבר עזב את השיחה';

  @override
  String get voiceModerationLeftMessage => 'החבר הזה כבר לא מחובר לערוץ הקולי.';

  @override
  String get voiceModerationUnknownMemberTitle => 'חבר לא נמצא';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'החבר הזה כבר לא נמצא בקהילה. רענן ונסה שוב.';

  @override
  String get voiceJoinTimedOut => 'אינך יכול להצטרף כשאתה בפסק זמן.';

  @override
  String get voiceJoinClaimAccount =>
      'תבע את החשבון שלך כדי להצטרף לערוץ הקולי הזה.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'תבע את החשבון שלך כדי להתחיל שיחות אחד על אחד או להצטרף אליהן.';

  @override
  String get voiceJoinUserLimit =>
      'הערוץ הקולי הזה הגיע למגבלת המשתמשים. נסה שוב מאוחר יותר או הצטרף לערוץ אחר.';

  @override
  String get voiceJoinConnectionLimit =>
      'הגעת למגבלת החיבורים של הערוץ הקולי הזה.';

  @override
  String get voiceJoinChannelUnavailable => 'הערוץ הקולי הזה אינו זמין עוד.';

  @override
  String get avatarUploadFailedTitle => 'לא ניתן היה להעלות את האווטאר';

  @override
  String get bannerUploadFailedTitle => 'לא ניתן היה להעלות את הבאנר';

  @override
  String get animatedImageUseStatic => 'העלה במקום זאת תמונה סטטית.';

  @override
  String get passkeyDeleteFailedTitle => 'לא ניתן היה למחוק את מפתח הגישה';

  @override
  String get premiumPaymentsUnavailableTitle => 'התשלומים אינם זמינים';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'התשלומים אינם זמינים באופן זמני. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumNoSubscriptionTitle => 'אין מנוי פעיל';

  @override
  String get premiumNoSubscriptionMessage =>
      'לא מצאנו מנוי פעיל בחשבון זה. רענן ונסה שוב.';

  @override
  String get premiumAlreadyCancelingTitle => 'כבר מוגדר לביטול';

  @override
  String get premiumAlreadyCancelingMessage =>
      'המנוי שלך כבר מוגדר לביטול בסוף תקופת החיוב.';

  @override
  String get premiumNotCancelingTitle => 'המנוי אינו מתוזמן לביטול';

  @override
  String get premiumNotCancelingMessage =>
      'המנוי שלך לא מוגדר לביטול, כך שאין מה להפעיל מחדש.';

  @override
  String get premiumCancelFailedTitle => 'לא ניתן לבטל את המנוי שלך';

  @override
  String get premiumCancelFailedMessage =>
      'משהו השתבש בעת ביטול המנוי שלך. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumReactivateFailedTitle => 'לא ניתן להפעיל מחדש את המנוי שלך';

  @override
  String get premiumReactivateFailedMessage =>
      'משהו השתבש במהלך הפעלת המנוי מחדש. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumRefundConfirmTitle =>
      'לקבל החזר כספי על הרכישה האחרונה שלך?';

  @override
  String get premiumRefundConfirmBody =>
      'פעולה זו תזכה אותך על החשבונית האחרונה שלך ותבטל כל מנוי משויך. לא תוכל לבצע החזר עצמי נוסף במשך 30 יום.';

  @override
  String get premiumRefundConfirm => 'קבלת החזר כספי';

  @override
  String get premiumRefundIssuedToast =>
      'ההחזר בוצע. ייתכן שיחלפו כמה ימי עסקים עד שיופיע.';

  @override
  String get premiumRefundOutsideWindowTitle => 'מחוץ לחלון ההחזר הכספי';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'הרכישה האחרונה שלך אינה עומדת עוד בחלון הזמן להחזר כספי. צור קשר עם התמיכה בנושאי חיוב.';

  @override
  String get premiumRefundCooldownTitle => 'ביצעת החזר כספי לאחרונה';

  @override
  String get premiumRefundCooldownMessage =>
      'כבר השתמשת לאחרונה באפשרות להחזר בשירות עצמי. תוכל לבצע החזר שוב לאחר שתקופת ההמתנה תסתיים.';

  @override
  String get premiumRefundNothingTitle => 'אין מה להחזיר';

  @override
  String get premiumRefundNothingMessage =>
      'לא מצאנו רכישה אחרונה להחזר כספי בחשבון זה.';

  @override
  String get premiumRefundFailedTitle => 'לא ניתן להחזיר את הרכישה הזו';

  @override
  String get premiumRefundFailedMessage =>
      'משהו השתבש בעת ביצוע ההחזר הכספי. אם זה ממשיך לקרות, יש לפנות לתמיכה.';

  @override
  String get premiumVerifyEmailTitle => 'יש לאמת את כתובת האימייל שלך קודם';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'יש לאמת את כתובת האימייל שלך לפני שתוכל לרכוש את $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'התשלום אינו זמין';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'התשלום חסום עבור חשבון זה. צור קשר עם $supportEmail אם אתה זקוק לעזרה.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'התשלום חסום עבור חשבון זה.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'אין אפשרות להתחבר אל $domain. כדאי לבדוק את החיבור לאינטרנט ולנסות שוב.';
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
