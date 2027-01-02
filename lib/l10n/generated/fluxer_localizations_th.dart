// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class FluxerLocalizationsTh extends FluxerLocalizations {
  FluxerLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get chatJumpToPresent => 'ไปยังข้อความล่าสุด';

  @override
  String get chatViewingOlderMessages => 'คุณกำลังดูข้อความเก่า';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'ข้ามไปยังข้อความแรกที่ยังไม่ได้อ่าน';

  @override
  String get chatNewMessagesBarMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get chatNewMessagesBarMarkRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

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

    return 'ข้อความใหม่ $unreadCountString+ รายการ ตั้งแต่ $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: 'ข้อความใหม่ $unreadCount รายการ',
      one: 'ข้อความใหม่ $unreadCount รายการ',
    );
    return '$_temp0 ตั้งแต่ $compactTime';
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

    return 'ใหม่ $unreadCountString+ ข้อความ ตั้งแต่ $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: 'ใหม่ $unreadCount ข้อความ',
    );
    return '$_temp0 ตั้งแต่ $shortTime';
  }

  @override
  String get reconnectingBody =>
      'มีบางอย่างผิดปกติกับอินสแตนซ์\nน่าจะแก้ไขได้ในเร็วๆ นี้!';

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
  String get gatewayReconnectingToast => 'กำลังเชื่อมต่อใหม่…';

  @override
  String get gatewayReconnectTryAgain => 'ลองอีกครั้ง';

  @override
  String get gatewayConnectedToast => 'เชื่อมต่อแล้ว';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'คุณออฟไลน์อยู่ Fluxer จะเชื่อมต่อใหม่เมื่อคุณกลับมาออนไลน์';

  @override
  String get sessionExpiredToast =>
      'เซสชันของคุณหมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'บัญชีของคุณจะถูกลบในวันที่ $date การลงชื่อเข้าใช้ก่อนวันนั้นจะยกเลิกการลบ';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'บัญชีของคุณถูกกำหนดเวลาให้ลบแล้ว การลงชื่อเข้าใช้ก่อนวันที่ลบจะยกเลิกการลบ';

  @override
  String get accountDeletionImmediateNotice =>
      'เรากำลังลบบัญชีของคุณตอนนี้ หากบัญชีของคุณมีที่อยู่อีเมล เราจะส่งอีเมลแจ้งเมื่อลบเสร็จแล้ว';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'เรากำลังลบบัญชีของคุณตอนนี้';

  @override
  String get accountDisabledNotice =>
      'บัญชีของคุณถูกปิดใช้งานอยู่ ลงชื่อเข้าใช้อีกครั้งได้ทุกเมื่อที่คุณต้องการใช้งาน';

  @override
  String splashStartupFailed(String error) {
    return 'เริ่มทำงานไม่สำเร็จ: $error';
  }

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get splashConnectionLost => 'การเชื่อมต่อขาดหาย';

  @override
  String get splashViewOnStatusPage => 'ดูที่หน้าสถานะ';

  @override
  String get splashConnectionIssuesPrompt => 'มีปัญหาการเชื่อมต่อใช่ไหม';

  @override
  String get splashStatusPageLink => 'หน้าสถานะ';

  @override
  String get splashReadIncident => 'อ่านรายละเอียดเหตุการณ์';

  @override
  String get splashIncidentHistory => 'ประวัติเหตุการณ์';

  @override
  String get nagbarLearnMore => 'ดูเพิ่มเติม';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'มีกำหนดการบำรุงรักษาในเวลา $localizedTime คาดว่าจะใช้เวลา: $duration';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'กำลังอยู่ระหว่างการบำรุงรักษา คาดว่าจะใช้เวลา: $duration';
  }

  @override
  String get nagbarMaintenanceComplete => 'การบำรุงรักษาเสร็จสมบูรณ์แล้ว';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'สวัสดี $displayName โปรดยืนยันบัญชีของคุณเพื่อป้องกันการสูญเสียสิทธิ์เข้าถึง';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'สวัสดี $displayName โปรดยืนยันที่อยู่อีเมลของคุณ';
  }

  @override
  String get verificationResendEmail => 'ส่งอีเมลอีกครั้ง';

  @override
  String get verificationEmailSent =>
      'ส่งอีเมลยืนยันแล้ว โปรดตรวจสอบกล่องจดหมายเข้าของคุณ';

  @override
  String get verificationEmailRateLimited =>
      'คุณส่งคำขออีเมลยืนยันมากเกินไปแล้ว โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get nagbarOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get systemPermissionSettingsTitle => 'เปิดใช้งานสิทธิ์';

  @override
  String get systemPermissionSettingsOpenSettings => 'เปิดการตั้งค่า';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงไมโครโฟนของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงกล้องของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงคลังรูปภาพของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName ไม่มีสิทธิ์ส่งการแจ้งเตือน คุณสามารถเปิดใช้งานได้ในการตั้งค่าอุปกรณ์ของคุณ';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'การสมัครสมาชิกของคุณต่ออายุไม่สำเร็จ แต่คุณยังคงเข้าถึงสิทธิประโยชน์ของ $productName ได้จนถึงวันที่ $graceDate ดำเนินการทันที มิฉะนั้นคุณจะสูญเสียสิทธิประโยชน์ทั้งหมด';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'การสมัครสมาชิก $productName ของคุณต่ออายุไม่สำเร็จ คุณยังคงได้รับสิทธิประโยชน์ของ $productName จนถึงวันที่ $graceDate';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'การสมัครสมาชิก $productName ของคุณหมดอายุแล้ว ต่ออายุตอนนี้เพื่อรับสิทธิประโยชน์ของคุณ';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'การสมัครสมาชิก $productName ของคุณหมดอายุแล้ว';
  }

  @override
  String get nagbarManageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'ยินดีต้อนรับสู่ $productFullName สำรวจสิทธิประโยชน์ของ $productName ของคุณ และจัดการการสมัครสมาชิกของคุณ';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'ดูฟีเจอร์ $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'คุณมีรหัสของขวัญใหม่รออยู่ในคลังของขวัญของคุณ';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'คุณมีโค้ดของขวัญใหม่ที่ยังไม่ได้เปิดอีก $count รายการในคลังของขวัญของคุณ';
  }

  @override
  String get nagbarViewGiftInventory => 'ดูคลังของขวัญ';

  @override
  String get nagbarVisionaryMfa =>
      'เปิดใช้งานการยืนยันตัวตนสองปัจจัยเพื่อปกป้องบัญชี Visionary ของคุณ';

  @override
  String get nagbarEnableMfa => 'เปิดใช้งาน 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'เปิดการแจ้งเตือนเพื่อไม่ให้พลาดข้อความและการกล่าวถึง';

  @override
  String get nagbarEnableNotifications => 'เปิดการแจ้งเตือน';

  @override
  String get email => 'อีเมล';

  @override
  String get emailInvalid => 'โปรดป้อนที่อยู่อีเมลที่ถูกต้อง';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get forgotPassword => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String get logIn => 'เข้าสู่ระบบ';

  @override
  String get logInWithPasskey => 'เข้าสู่ระบบด้วย Passkey';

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
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms':
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other':
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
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
    return 'ดำเนินการต่อด้วย $provider';
  }

  @override
  String get organizationSsoProvider =>
      'ลงชื่อเข้าใช้ด้วยผู้ให้บริการ Single Sign-On ขององค์กรคุณ';

  @override
  String get failedToStartSso => 'เริ่ม SSO ไม่สำเร็จ';

  @override
  String get ssoCancelled => 'ยกเลิกการเข้าสู่ระบบ SSO แล้ว';

  @override
  String preferSso(String provider) {
    return 'ต้องการใช้ SSO ไหม? ดำเนินการต่อด้วย $provider';
  }

  @override
  String get needAccountPrompt => 'ยังไม่มีบัญชีใช่ไหม ';

  @override
  String get register => 'ลงทะเบียน';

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
  String get orDivider => 'หรือ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get ipAuthCheckEmail => 'ตรวจสอบอีเมลของคุณ';

  @override
  String ipAuthDescription(String email) {
    return 'เราได้ส่งลิงก์เพื่ออนุญาตการเข้าสู่ระบบนี้ทางอีเมล โปรดเปิดกล่องจดหมายของคุณสำหรับ $email';
  }

  @override
  String get ipAuthConnectionLost => 'การเชื่อมต่อขาดหาย';

  @override
  String get ipAuthConnectionLostDescription =>
      'เราสูญเสียการเชื่อมต่อขณะรอการอนุมัติ โปรดลองอีกครั้ง';

  @override
  String get ipAuthLinkExpired => 'ลิงก์ลงชื่อเข้าใช้หมดอายุแล้ว';

  @override
  String get ipAuthLinkExpiredDescription =>
      'ลิงก์การอนุญาตนี้หมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get ipAuthResendEmail => 'ส่งอีเมลอีกครั้ง';

  @override
  String get ipAuthResent => 'ส่งอีกครั้งแล้ว';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsวินาที';
  }

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get next => 'ถัดไป';

  @override
  String get create => 'สร้าง';

  @override
  String get mfaTitle => 'การยืนยันตัวตนแบบสองชั้น';

  @override
  String get mfaChooseMethod => 'เลือกวิธีการยืนยัน';

  @override
  String get mfaMethodTotp => 'แอป Authenticator';

  @override
  String get mfaMethodWebauthn => 'คีย์ความปลอดภัย / พาสคีย์';

  @override
  String get mfaTotpDescription =>
      'ป้อนรหัส 6 หลักจากแอป Authenticator ของคุณ หรือรหัสสำรองของคุณ';

  @override
  String get mfaCodeLabel => 'รหัส';

  @override
  String get mfaTryAnotherMethod => 'ลองวิธีอื่น';

  @override
  String get mfaPasskeyUnavailable =>
      'พาสคีย์จากอินสแตนซ์นี้ใช้ไม่ได้ในแอปนี้ และบัญชีของคุณไม่มีวิธียืนยันอื่น โปรดลงชื่อเข้าใช้บนเว็บแทน';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'ลองใช้คีย์ความปลอดภัย/พาสคีย์แทน';

  @override
  String get mfaUseBackupCode => 'ใช้รหัสสำรอง';

  @override
  String get mfaUseAuthenticatorCode => 'ใช้รหัสจากแอป Authenticator';

  @override
  String get accountSelectorTitle => 'เลือกบัญชี';

  @override
  String get accountSelectorDescription =>
      'เลือกบัญชีเพื่อดำเนินการต่อ หรือเพิ่มบัญชีอื่น';

  @override
  String get accountAdd => 'เพิ่มบัญชี';

  @override
  String get accountRemoveDescription =>
      'การดำเนินการนี้จะลบเซสชันที่บันทึกไว้สำหรับบัญชีนี้';

  @override
  String accountSignOutTitle(String identifier) {
    return 'ออกจากระบบ $identifier ใช่หรือไม่';
  }

  @override
  String get accountExpired => 'หมดอายุแล้ว';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'เซสชันของคุณสำหรับ $name หมดอายุแล้ว โปรดเข้าสู่ระบบอีกครั้ง';
  }

  @override
  String get accountManageTitle => 'จัดการบัญชี';

  @override
  String get accountSwitchFailed => 'สลับบัญชีไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get profileTabMenuSwitchAccounts => 'สลับบัญชี';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'ตั้งสถานะ';

  @override
  String get statusOnlineStatusSection => 'สถานะออนไลน์';

  @override
  String get statusOnline => 'ออนไลน์';

  @override
  String get statusIdle => 'ไม่ได้ใช้งาน';

  @override
  String get statusDnd => 'ห้ามรบกวน';

  @override
  String get statusInvisible => 'ซ่อนตัว';

  @override
  String get statusOffline => 'ออฟไลน์';

  @override
  String get statusUntilIChangeIt => 'จนกว่าฉันจะเปลี่ยนเอง';

  @override
  String get statusDontClear => 'ไม่ล้าง';

  @override
  String get statusFor10Seconds => 'เป็นเวลา 10 วินาที';

  @override
  String get statusClearAfter10Seconds => '10 วินาที';

  @override
  String get statusClearAfter15Minutes => '15 นาที';

  @override
  String get statusClearAfter30Minutes => '30 นาที';

  @override
  String get statusClearAfter1Hour => '1 ชั่วโมง';

  @override
  String get statusClearAfter3Hours => '3 ชั่วโมง';

  @override
  String get statusClearAfter4Hours => '4 ชั่วโมง';

  @override
  String get statusClearAfter8Hours => '8 ชั่วโมง';

  @override
  String get statusClearAfter24Hours => '24 ชั่วโมง';

  @override
  String get statusClearAfter3Days => '3 วัน';

  @override
  String get statusDndDescription => 'คุณจะไม่ได้รับการแจ้งเตือนบนเดสก์ท็อป';

  @override
  String get statusInvisibleDescription => 'คุณจะแสดงสถานะเป็นออฟไลน์';

  @override
  String get customStatusSetTitle => 'ตั้งสถานะกำหนดเอง';

  @override
  String get customStatusCurrentHint => 'สถานะกำหนดเอง';

  @override
  String get customStatusClear => 'ล้างสถานะที่กำหนดเอง';

  @override
  String get customStatusPlaceholder => 'เป็นไงบ้าง?';

  @override
  String get customStatusChooseEmoji => 'เลือกอิโมจิ';

  @override
  String get customStatusClearAfter => 'ล้างสถานะหลังจาก';

  @override
  String get customStatusSave => 'บันทึก';

  @override
  String get accountActive => 'บัญชีที่ใช้งานอยู่';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get suspendedTemporaryTitle => 'บัญชีถูกระงับ';

  @override
  String get suspendedBannedTitle => 'บัญชีถูกแบน';

  @override
  String get suspendedClosedTitle => 'บัญชีถูกปิด';

  @override
  String get suspendedWhatHappened => 'เกิดอะไรขึ้น';

  @override
  String get suspendedWhy => 'เหตุผล';

  @override
  String get suspendedHowWeDecided => 'วิธีที่เราตัดสิน';

  @override
  String get suspendedHowToAppeal => 'วิธีอุทธรณ์';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'หมายเหตุจากทีมของเรา: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'รหัสคำตัดสิน: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'กฎ: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email และระบุชื่อผู้ใช้ของคุณ';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email ภายในวันที่ $deadline และระบุรหัสคำตัดสินกับชื่อผู้ใช้ของคุณ การอุทธรณ์ไม่มีค่าใช้จ่าย และจะมีเจ้าหน้าที่ตรวจสอบทุกเรื่อง';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email ภายในวันที่ $deadline หากทำได้ โปรดส่งจากที่อยู่อีเมลที่ใช้กับบัญชีของคุณ และระบุรหัสคำตัดสิน การอุทธรณ์ไม่มีค่าใช้จ่าย และจะมีเจ้าหน้าที่ตรวจสอบทุกเรื่อง';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'หากต้องการขอให้เราลบบัญชีและข้อมูลของคุณ โปรดส่งอีเมลไปที่ $email จากที่อยู่อีเมลที่ใช้กับบัญชีของคุณ';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'หากต้องการขอให้เราลบบัญชีและข้อมูลของคุณ โปรดส่งอีเมลไปที่ $email และระบุชื่อผู้ใช้ของคุณ';
  }

  @override
  String get suspendedBackToLogin => 'กลับสู่หน้าเข้าสู่ระบบ';

  @override
  String get forgotPasswordTitle => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String get forgotPasswordDescription =>
      'ป้อนอีเมลของคุณ แล้วเราจะส่งลิงก์สำหรับรีเซ็ตรหัสผ่านให้';

  @override
  String get forgotPasswordSubmit => 'ส่งลิงก์รีเซ็ต';

  @override
  String get forgotPasswordSentTitle => 'ตรวจสอบอีเมลของคุณ';

  @override
  String get forgotPasswordSentDescription =>
      'เราได้ส่งคำแนะนำในการรีเซ็ตรหัสผ่านไปยังที่อยู่อีเมลของคุณแล้ว โปรดตรวจสอบกล่องจดหมายของคุณและคลิกลิงก์เพื่อรีเซ็ตรหัสผ่าน';

  @override
  String get forgotPasswordBackToLogin => 'กลับสู่หน้าเข้าสู่ระบบ';

  @override
  String get resetPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get resetPasswordDescription =>
      'กรอกรหัสผ่านใหม่ของคุณด้านล่างเพื่อดำเนินการรีเซ็ตรหัสผ่านให้เสร็จสมบูรณ์';

  @override
  String get resetPasswordNewPassword => 'รหัสผ่านใหม่';

  @override
  String get resetPasswordConfirm => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get resetPasswordSubmit => 'รีเซ็ตรหัสผ่าน';

  @override
  String get resetPasswordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get recoverAccountTitle => 'กู้คืนบัญชีของคุณ';

  @override
  String get recoverAccountDescription =>
      'กรอกชื่อผู้ใช้และคีย์กู้คืนจากชุดกู้คืนของคุณ จากนั้นเลือกรหัสผ่านใหม่';

  @override
  String get recoverAccountNoKit =>
      'ไม่มีชุดกู้คืน? ขอลิงก์รีเซ็ตรหัสผ่านจากผู้ดูแลของอินสแตนซ์นี้';

  @override
  String get recoveryKitTitle => 'ชุดกู้คืนของคุณ';

  @override
  String get recoveryKitCreatedDescription =>
      'หากคุณลืมรหัสผ่าน ชุดกู้คืนนี้จะเป็นวิธีเดียวที่จะกลับเข้าสู่บัญชีของคุณได้ โปรดเก็บไว้ในที่ปลอดภัย เช่น ตัวจัดการรหัสผ่าน หรือพิมพ์ออกมา';

  @override
  String get recoveryKitReplacedDescription =>
      'ชุดกู้คืนเก่าของคุณใช้ไม่ได้แล้ว โปรดเก็บชุดใหม่นี้ไว้ในที่ปลอดภัย';

  @override
  String get recoveryKitRecoveredDescription =>
      'รีเซ็ต‌รหัสผ่านของคุณแล้ว ชุดกู้คืนเก่าของคุณใช้ไม่ได้อีกต่อไป เก็บชุดใหม่นี้ไว้ในที่ปลอดภัย';

  @override
  String get recoveryKitWarning =>
      'ใครก็ตามที่มีคีย์นี้สามารถรีเซ็ตรหัสผ่านของคุณได้ ห้ามแชร์เด็ดขาด';

  @override
  String get recoveryKitKeyLabel => 'คีย์การกู้คืน';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'ชุดกู้คืน $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'เก็บหน้านี้ไว้ในที่ปลอดภัย หากคุณลืมรหัสผ่าน คุณสามารถใช้หน้านี้เพื่อกลับเข้าสู่บัญชีของคุณได้ ใครก็ตามที่มีคีย์การกู้คืนนี้สามารถรีเซ็ตรหัสผ่านของคุณได้ ดังนั้นอย่าแชร์ให้ใคร';

  @override
  String get recoveryKitInstanceLabel => 'อินสแตนซ์';

  @override
  String get recoveryKitCreatedAtLabel => 'สร้างเมื่อ';

  @override
  String get recoveryKitQrCaption =>
      'สแกนเพื่อเปิดหน้ากู้คืนพร้อมรายละเอียดของคุณที่กรอกไว้แล้ว';

  @override
  String get recoveryKitStepsTitle => 'วิธีเรียกคืนบัญชีของคุณ';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'ไปที่ $recoverUrl หรือสแกนคิวอาร์โค้ด';
  }

  @override
  String get recoveryKitStepEnter => 'กรอกชื่อผู้ใช้และคีย์การกู้คืนนี้';

  @override
  String get recoveryKitStepPassword =>
      'เลือก รหัสผ่าน ใหม่ คุณจะได้รับชุดกู้คืนใหม่ และชุดนี้จะหยุดทำงาน';

  @override
  String get recoveryKitBackupCodesTitle =>
      'รหัสสำรองสำหรับการยืนยันสองขั้นตอน';

  @override
  String get recoveryKitBackupCodesNote =>
      'แต่ละรหัสใช้ได้ครั้งเดียวแทนแอปยืนยันตัวตนของคุณ';

  @override
  String get recoveryKitBackupCodesFailed => 'ไม่สามารถโหลดรหัสสำรองของคุณได้';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'รวมรหัสสำรองการยืนยันตัวตนแบบสองขั้นตอนของฉันไว้ในรูปภาพที่บันทึก';

  @override
  String get recoveryKitCopy => 'คัดลอก';

  @override
  String get recoveryKitCopied => 'คัดลอกคีย์กู้คืนแล้ว';

  @override
  String get recoveryKitSaveImage => 'บันทึกรูปภาพ';

  @override
  String get recoveryKitSaved => 'บันทึกชุดกู้คืนแล้ว';

  @override
  String get recoveryKitSavedToPhotos => 'บันทึกชุดกู้คืนลงในรูปภาพแล้ว';

  @override
  String get recoveryKitSaveFailed =>
      'ไม่สามารถบันทึกชุดกู้คืนได้ ลองอีกครั้งหรือคัดลอกคีย์แทน';

  @override
  String get recoveryKitAcknowledge => 'ฉันได้เก็บชุดกู้คืนไว้ในที่ปลอดภัยแล้ว';

  @override
  String get recoveryKitCreateFailed =>
      'ไม่สามารถสร้างชุดกู้คืนของคุณได้ คุณสามารถสร้างได้ในภายหลังในการตั้งค่าบัญชีของคุณ';

  @override
  String get recoveryKitSectionTitle => 'ชุดกู้คืน';

  @override
  String get recoveryKitSectionDescription =>
      'ช่วยให้คุณรีเซ็ตรหัสผ่านได้หากคุณลืม';

  @override
  String get recoveryKitNone => 'คุณยังไม่มีชุดกู้คืน';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'สร้างเมื่อ $time';
  }

  @override
  String get recoveryKitCreate => 'สร้างชุดกู้คืน';

  @override
  String get recoveryKitCreateNew => 'สร้างชุดใหม่';

  @override
  String get recoveryKitReplaceTitle => 'สร้างชุดกู้คืนใหม่หรือไม่';

  @override
  String get recoveryKitReplaceDescription =>
      'ชุดข้อมูลปัจจุบันของคุณจะหยุดทำงานทันทีที่มีการสร้างชุดข้อมูลใหม่';

  @override
  String get recoveryKitReminderTitle => 'บันทึกชุดกู้คืน';

  @override
  String get recoveryKitReminderBody =>
      'บัญชีของคุณไม่มีที่อยู่อีเมล หากคุณลืมรหัสผ่าน ชุดกู้คืนจะเป็นวิธีเดียวที่จะกลับเข้าสู่ระบบได้ ใช้เวลาเพียงนาทีเดียว';

  @override
  String get registerUsernameSignInHint =>
      'คุณจะใช้ชื่อผู้ใช้นี้ในการลงชื่อเข้าใช้ เลือกชื่อที่คุณจะจำได้';

  @override
  String get registerUsernameTaken => 'ชื่อผู้ใช้นี้มีคนใช้แล้ว';

  @override
  String get registerUsernameAvailable => 'ชื่อผู้ใช้นี้ว่างอยู่';

  @override
  String get claimAccountUsernameDescription =>
      'ยืนยันบัญชีของคุณด้วยการเลือกชื่อผู้ใช้และรหัสผ่าน คุณจะใช้สิ่งเหล่านี้ในการลงชื่อเข้าใช้ ดังนั้นโปรดเลือกสิ่งที่จำได้ง่าย';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'บัญชีของคุณยังไม่ได้รับการยืนยัน หากไม่มีชื่อผู้ใช้และรหัสผ่าน คุณจะไม่สามารถลงชื่อเข้าใช้จากอุปกรณ์อื่นได้ และอาจสูญเสียการเข้าถึงบัญชีของคุณ ยืนยันบัญชีของคุณตอนนี้เพื่อรักษาความปลอดภัย';

  @override
  String get registerTitle => 'สร้างบัญชี';

  @override
  String get registerDisplayName => 'ชื่อที่แสดง (ไม่บังคับ)';

  @override
  String get registerDisplayNameHint => 'ให้คนอื่นเรียกคุณว่าอะไรดี?';

  @override
  String get registerUsername => 'ชื่อผู้ใช้ (ไม่บังคับ)';

  @override
  String get registerUsernameHint => 'เว้นว่างไว้เพื่อสุ่มชื่อผู้ใช้';

  @override
  String get registerUsernameTagHint =>
      'จะมีการเพิ่มแท็ก 4 หลักโดยอัตโนมัติเพื่อให้แน่ใจว่าไม่ซ้ำกัน';

  @override
  String get registerDateOfBirth => 'วันเกิด';

  @override
  String get registerDateOfBirthDone => 'เสร็จสิ้น';

  @override
  String get registerDateOfBirthNotSet => 'ไม่ได้ตั้งค่า';

  @override
  String get registerMonth => 'เดือน';

  @override
  String get registerDay => 'วัน';

  @override
  String get registerYear => 'ปี';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ฉันยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': 'ฉันยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': 'ฉันยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'ฉันยอมรับว่าอินสแตนซ์นี้ไม่ยอมรับเนื้อหาที่ไม่เหมาะสมหรือผู้ใช้ที่มีพฤติกรรมไม่เหมาะสม และผู้ดูแลระบบของอินสแตนซ์สามารถลบเนื้อหาและบัญชีที่ละเมิดกฎเหล่านี้ได้';

  @override
  String get registerConfirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get registerSubmit => 'สร้างบัญชี';

  @override
  String get registerHaveAccount => 'มีบัญชีอยู่แล้วใช่ไหม ';

  @override
  String get registerPendingApproval =>
      'คำขอบัญชีของคุณกำลังรอการอนุมัติ คุณจะลงชื่อเข้าใช้ได้หลังจากผู้ดูแลระบบอนุมัติแล้ว';

  @override
  String get registerClosed =>
      'ขณะนี้ปิดการลงทะเบียนอยู่ ใช้ลิงก์ลงทะเบียนจากผู้ดูแลระบบเพื่อสร้างบัญชี';

  @override
  String get passkeyNoCredentials =>
      'ไม่พบ passkey สำหรับแอปนี้ โปรดเข้าสู่ระบบด้วยอีเมลและรหัสผ่านแทน';

  @override
  String get passkeyNoCredentialsForAccount =>
      'อุปกรณ์นี้ไม่มีพาสคีย์สำหรับบัญชีนี้ ใช้อุปกรณ์หรือตัวจัดการรหัสผ่านที่คุณบันทึกพาสคีย์ไว้';

  @override
  String get passkeyDeviceNotSupported => 'อุปกรณ์นี้ไม่รองรับ passkey';

  @override
  String get passkeyDomainNotAssociated =>
      'ไม่ได้กำหนดค่า passkey สำหรับแอปนี้ โปรดเข้าสู่ระบบด้วยอีเมลและรหัสผ่านแทน';

  @override
  String get passkeyTimeout =>
      'การยืนยันตัวตนด้วย passkey หมดเวลา โปรดลองอีกครั้ง';

  @override
  String get passkeyFailed => 'การยืนยันด้วยรหัสผ่านล้มเหลว โปรดลองอีกครั้ง';

  @override
  String get errorUnableToCreateAccount =>
      'ไม่สามารถสร้างบัญชีได้ โปรดลองอีกครั้ง';

  @override
  String get errorUnableToSignIn =>
      'ไม่สามารถลงชื่อเข้าใช้ได้ในขณะนี้ โปรดลองอีกครั้ง';

  @override
  String get errorServiceUnavailable =>
      'อินสแตนซ์นี้ไม่พร้อมใช้งานชั่วคราว โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get errorInvalidEmailOrPassword => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get errorInvalidUsernameOrPassword =>
      'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get errorUnableToSendResetLink =>
      'ไม่สามารถส่งลิงก์รีเซ็ตได้ โปรดลองอีกครั้ง';

  @override
  String get errorUnableToResetPassword =>
      'ไม่สามารถรีเซ็ตรหัสผ่านได้ โปรดลองอีกครั้ง';

  @override
  String get embedInviteJoin => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get embedInviteGoTo => 'ไปที่คอมมูนิตี้';

  @override
  String embedInviteOnline(String count) {
    return '$count ออนไลน์';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount สมาชิก';
  }

  @override
  String get embedInviteUnknownTitle => 'คำเชิญที่ไม่รู้จัก';

  @override
  String get embedInviteUnknownSubtitle => 'ลองขอคำเชิญใหม่';

  @override
  String get embedInviteUnavailable => 'คำเชิญไม่พร้อมใช้งาน';

  @override
  String get embedInviteJoinGroup => 'เข้าร่วมกลุ่ม';

  @override
  String get embedInviteAlreadyJoined => 'เข้าร่วมแล้ว';

  @override
  String get embedInviteDisabled => 'ปิดใช้งานคำเชิญแล้ว';

  @override
  String get embedInvitePaused => 'ปิดรับคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName ตรวจพบการโจมตีที่อาจเกิดขึ้น ผู้ใช้ใหม่จึงไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'คอมมูนิตี้นี้หยุดรับคำเชิญชั่วคราว ลองใหม่อีกครั้งในภายหลังได้เลย';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName ตรวจพบการโจมตีที่อาจเกิดขึ้นในคอมมูนิตี้นี้ คำเชิญถูกหยุดชั่วคราว ผู้ใช้ใหม่จึงไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get inviteAcceptTitle => 'คุณได้รับเชิญให้เข้าร่วม';

  @override
  String get inviteAcceptJoinButton => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get inviteAcceptGoToButton => 'ไปที่คอมมูนิตี้';

  @override
  String get inviteAcceptInvitesPaused => 'ปิดรับคำเชิญชั่วคราว';

  @override
  String get inviteAcceptNotFoundTitle => 'คำเชิญไม่ถูกต้อง';

  @override
  String get inviteAcceptNotFoundDescription =>
      'คำเชิญนี้อาจหมดอายุหรือไม่ถูกต้อง';

  @override
  String get invalidDeepLinkTitle => 'ลิงก์เปิดไม่ได้';

  @override
  String get invalidDeepLinkDescription =>
      'ลิงก์นี้อาจเสีย, ใช้งานได้เฉพาะบนเว็บ, หรือคุณอาจไม่มีสิทธิ์เข้าถึง โปรดตรวจสอบลิงก์แล้วลองอีกครั้ง';

  @override
  String get invalidDeepLinkGoHomeButton => 'กลับหน้าหลัก';

  @override
  String get inviteAcceptJoinGroupButton => 'เข้าร่วมกลุ่ม';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'คุณได้รับเชิญให้เข้าร่วมกลุ่ม DM โดย $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'ใครบางคน';

  @override
  String get mentionUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get channelAccessDeniedTitle => 'ไม่สามารถเข้าถึงช่องได้';

  @override
  String get channelAccessDeniedDescription =>
      'คุณไม่มีสิทธิ์เข้าถึงช่องที่มีการส่งข้อความนี้';

  @override
  String get messageJumpLinkNoAccess => 'ไม่สามารถเข้าถึงได้';

  @override
  String get okay => 'ตกลง';

  @override
  String get embedThemeTitle => 'ธีมที่แชร์';

  @override
  String get embedThemeWebOnly =>
      'นำเข้าธีมได้เฉพาะบนเว็บหรือเดสก์ท็อปเท่านั้น';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (ตลอดชีพ $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันของ $productName',
      one: '1 วันของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์ของ $productName',
      one: '1 สัปดาห์ของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือนสำหรับ $productName',
      one: '1 เดือนสำหรับ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปีของ $productName',
      one: '1 ปีของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'จาก $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'คลิกเพื่อรับของขวัญของคุณ!';

  @override
  String get embedGiftAlreadyRedeemed => 'แลกไปแล้ว';

  @override
  String get embedGiftClaimAccountHelp => 'ยืนยันบัญชีเพื่อรับของขวัญนี้';

  @override
  String get embedGiftClaim => 'รับของขวัญ';

  @override
  String get embedGiftClaimAccount => 'ยืนยันบัญชีเพื่อรับของขวัญ';

  @override
  String get embedGiftUnknownTitle => 'ของขวัญที่ไม่รู้จัก';

  @override
  String get embedGiftUnknownSubtitle =>
      'รหัสของขวัญนี้ไม่ถูกต้องหรือถูกรับไปแล้ว';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'รับของขวัญของคุณเพื่อเปิดใช้งานการสมัครสมาชิก $productName ของคุณ!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'ของขวัญชิ้นนี้ถูกรับไปแล้ว';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'ไม่สามารถรับของขวัญนี้ในแอป iOS ได้ คุณสามารถรับได้ในแอปเดสก์ท็อป';

  @override
  String get giftAcceptMaybeLater => 'ไว้ทีหลัง';

  @override
  String get giftRedeemedToast => 'แลกของขวัญแล้ว!';

  @override
  String get giftRedeemInvalidTitle => 'รหัสของขวัญไม่ถูกต้อง';

  @override
  String get giftRedeemInvalidMessage => 'รหัสนี้ไม่ถูกต้องหรือถูกใช้ไปแล้ว';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'ของขวัญถูกแลกไปแล้ว';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'รหัสนี้ถูกแลกไปแล้ว';

  @override
  String get giftRedeemNotFoundTitle => 'ไม่พบของขวัญ';

  @override
  String get giftRedeemNotFoundMessage => 'รหัสนี้ไม่มีอยู่จริง';

  @override
  String get giftRedeemFailedTitle => 'ไม่สามารถแลกของขวัญได้';

  @override
  String get giftRedeemFailedMessage => 'แลกของขวัญนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get giftVisionaryCannotRedeemTitle => 'ไม่สามารถแลกของขวัญชิ้นนี้ได้';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'บัญชี Visionary ไม่สามารถแลกรับ Plutonium ได้ คัดลอกลิงก์เพื่อแชร์กับเพื่อนแทน';

  @override
  String get giftCopyLink => 'คัดลอกลิงก์ของขวัญ';

  @override
  String get privacySettings => 'การตั้งค่าความเป็นส่วนตัว';

  @override
  String get privacyDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get privacyDirectMessagesDescription =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคนอื่นในชุมชนนี้';

  @override
  String get privacyBotDirectMessages => 'ข้อความส่วนตัวจากบอท';

  @override
  String get privacyBotDirectMessagesDescription =>
      'อนุญาตให้บอทจากชุมชนนี้ส่งข้อความส่วนตัวถึงคุณ';

  @override
  String get privacyMutualDmsDisabled =>
      'ผู้ดูแลชุมชนได้ปิดใช้งานการรับข้อความส่วนตัวจากสมาชิกที่ติดต่อกันในชุมชนนี้เท่านั้น';

  @override
  String get communityDebug => 'แก้ไขข้อผิดพลาดของคอมมูนิตี้';

  @override
  String get copiedToClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get notificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String notificationMuteGuild(String guildName) {
    return 'ปิดเสียง $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'การปิดเสียงชุมชนจะป้องกันไม่ให้ตัวบ่งชี้ที่ยังไม่ได้อ่านและการแจ้งเตือนปรากฏขึ้น เว้นแต่คุณจะถูกกล่าวถึง';

  @override
  String get notificationCommunitySettings =>
      'การตั้งค่าการแจ้งเตือนของคอมมูนิตี้';

  @override
  String get notificationAllMessages => 'ข้อความทั้งหมด';

  @override
  String get notificationOnlyMentions => 'เฉพาะการกล่าวถึง';

  @override
  String get notificationNothing => 'ไม่แจ้งเตือน';

  @override
  String get notificationSuppressEveryone => 'ระงับ @everyone และ @here';

  @override
  String get notificationSuppressRoles => 'ปิดเสียงการกล่าวถึงบทบาททั้งหมด';

  @override
  String get notificationMobilePush => 'การแจ้งเตือนบนมือถือ';

  @override
  String get notificationOverrides => 'การตั้งค่าการแจ้งเตือนเฉพาะกลุ่ม';

  @override
  String get notificationSelectChannel => 'เลือกช่องหรือหมวดหมู่';

  @override
  String get notificationOnlyAtMentions => 'เฉพาะการกล่าวถึงเท่านั้น';

  @override
  String get notificationMuteChannel => 'ปิดเสียงช่อง';

  @override
  String get notificationUnmuteChannel => 'เลิกปิดเสียงช่อง';

  @override
  String get notificationUseCategoryDefault => 'ใช้ค่าเริ่มต้นของหมวดหมู่';

  @override
  String get notificationUseCommunityDefault => 'ใช้ค่าเริ่มต้นของชุมชน';

  @override
  String get notificationNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get dmMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get dmMuteConversation => 'ปิดเสียงข้อความส่วนตัวนี้';

  @override
  String get dmUnmuteConversation => 'เลิกปิดเสียงข้อความส่วนตัวนี้';

  @override
  String get dmPinDm => 'ปักหมุดข้อความส่วนตัว';

  @override
  String get dmUnpinDm => 'เลิกปักหมุดข้อความส่วนตัว';

  @override
  String get dmAlwaysShowInSidebar => 'แสดงในแถบด้านข้างเสมอ';

  @override
  String get dmRemoveFromAlwaysShown => 'นำออกจากรายการที่แสดงเสมอ';

  @override
  String get dmCloseDm => 'ปิดข้อความส่วนตัว';

  @override
  String get dmCloseDmConfirmTitle => 'ปิดข้อความส่วนตัว';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการปิด DM กับ $username? คุณสามารถเปิดใหม่ได้ตลอดเวลา';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในการสนทนานี้ใช่หรือไม่';

  @override
  String get dmDeleteMyMessagesDescription =>
      'ข้อความทั้งหมดที่คุณเคยส่งในการสนทนานี้จะถูกลบอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get dmCopyChannelId => 'คัดลอก ID ช่อง';

  @override
  String get dmChannelIdCopied => 'คัดลอก ID ช่องแล้ว';

  @override
  String get dmCopyUserId => 'คัดลอก ID ผู้ใช้';

  @override
  String get dmUserIdCopied => 'คัดลอก ID ผู้ใช้แล้ว';

  @override
  String get dmViewProfile => 'ดูโปรไฟล์';

  @override
  String get dmVoiceCall => 'เริ่มโทรด้วยเสียง';

  @override
  String get incomingVoiceCallTitle => 'สายเรียกเข้า';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'รับสาย';

  @override
  String get incomingVoiceCallDecline => 'ปฏิเสธ';

  @override
  String get incomingVoiceCallLabel => 'สายเรียกเข้า';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'ไม่สนใจ';

  @override
  String get directVoiceCallNotEligible =>
      'ไม่สามารถเริ่มการโทรนี้ได้ในขณะนี้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get voiceJoinCallFailed =>
      'ไม่สามารถเชื่อมต่อกับสายนี้ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get voiceJoinIncomingCallFailed =>
      'ไม่สามารถเข้าร่วมสายนี้ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'ไม่สามารถอัปเดตสายนี้บนเซิร์ฟเวอร์ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get dmAddNote => 'เพิ่มโน้ต';

  @override
  String get dmEditGroup => 'แก้ไขกลุ่ม';

  @override
  String get dmInviteToCommunity => 'เชิญเข้าคอมมูนิตี้';

  @override
  String get dmBlock => 'บล็อก';

  @override
  String get dmLeaveGroup => 'ออกจากกลุ่ม';

  @override
  String dmInviteSentFor(String communityName) {
    return 'ส่งคำเชิญเข้าร่วม $communityName แล้ว';
  }

  @override
  String get dmInviteSendFailed => 'ส่งคำเชิญไม่ได้ ลองอีกครั้ง';

  @override
  String dmGroupMemberCount(int count) {
    return '$count คน';
  }

  @override
  String get dmMuteFor15Min => 'เป็นเวลา 15 นาที';

  @override
  String get dmMuteFor30Min => 'เป็นเวลา 30 นาที';

  @override
  String get dmMuteFor1Hour => 'เป็นเวลา 1 ชั่วโมง';

  @override
  String get dmMuteFor3Hours => 'เป็นเวลา 3 ชั่วโมง';

  @override
  String get dmMuteFor4Hours => 'เป็นเวลา 4 ชั่วโมง';

  @override
  String get dmMuteFor8Hours => 'เป็นเวลา 8 ชั่วโมง';

  @override
  String get dmMuteFor24Hours => 'เป็นเวลา 24 ชั่วโมง';

  @override
  String get dmMuteFor3Days => 'เป็นเวลา 3 วัน';

  @override
  String get dmMuteForever => 'จนกว่าฉันจะเปิดอีกครั้ง';

  @override
  String get dmPinGroupDm => 'ปักหมุดแชทกลุ่ม';

  @override
  String get dmUnpinGroupDm => 'เลิกปักหมุดแชทกลุ่ม';

  @override
  String get dmUnnamedGroup => 'กลุ่มที่ไม่มีชื่อ';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'กลุ่มของ$resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'เปลี่ยนชื่อเล่นเพื่อน';

  @override
  String get dmRemoveFriend => 'ลบเพื่อน';

  @override
  String get dmAddFriend => 'เพิ่มเพื่อน';

  @override
  String get dmAcceptFriendRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get dmIgnoreFriendRequest => 'ไม่สนใจคำขอเป็นเพื่อน';

  @override
  String get dmFriendRequestSent => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get dmUnblock => 'เลิกบล็อก';

  @override
  String get dmDebugUser => 'ดีบักผู้ใช้';

  @override
  String get dmDebugChannel => 'ดีบักช่อง';

  @override
  String get dmDebugCategory => 'ดีบักหมวดหมู่';

  @override
  String get dmPinned => 'ปักหมุดข้อความส่วนตัวแล้ว';

  @override
  String get dmUnpinned => 'เลิกปักหมุดข้อความส่วนตัวแล้ว';

  @override
  String get dmMuted => 'ปิดเสียง DM';

  @override
  String get dmUnmuted => 'เปิดเสียง DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'ลบเพื่อน';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $username ออกจากการเป็นเพื่อน?';
  }

  @override
  String get dmBlockConfirmTitle => 'บล็อกผู้ใช้';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการบล็อก $username? เขา/เธอจะไม่สามารถส่งข้อความหรือส่งคำขอเป็นเพื่อนถึงคุณได้';
  }

  @override
  String get dmFriendRequestSentToast => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get dmAddFriends => 'เพิ่มเพื่อน';

  @override
  String get addFriendSheetTitle => 'เพิ่มเพื่อน';

  @override
  String get addFriendUsernameLabel => 'ชื่อผู้ใช้ของเพื่อน';

  @override
  String get addFriendSendRequest => 'ส่งคำขอ';

  @override
  String get addFriendNoUserFound => 'ไม่พบผู้ใช้ที่มีชื่อผู้ใช้นี้';

  @override
  String get addFriendInvalidUsername =>
      'ป้อนชื่อผู้ใช้ที่ถูกต้อง (ชื่อผู้ใช้#0000)';

  @override
  String get addFriendOutgoingSuccess => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get addFriendClaimTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get addFriendClaimDescription => 'ยืนยันบัญชีเพื่อส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get addFriendVerifyDescription =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะส่งคำขอเป็นเพื่อนได้';

  @override
  String get addFriendVerifyEmail => 'ยืนยันอีเมล';

  @override
  String addFriendIncomingRequests(int count) {
    return 'คำขอเป็นเพื่อนที่เข้ามา ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'คำขอเป็นเพื่อนที่ส่งออก ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'คำขอเป็นเพื่อนที่ได้รับ';

  @override
  String get addFriendOutgoingStatus => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get addFriendViewProfile => 'ดูโปรไฟล์';

  @override
  String get addFriendAccept => 'ยอมรับ';

  @override
  String get addFriendIgnore => 'ไม่สนใจ';

  @override
  String get addFriendAcceptTitle => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get addFriendIgnoreTitle => 'ไม่สนใจคำขอเป็นเพื่อน';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'ยอมรับคำขอเป็นเพื่อนจาก $userName หรือไม่';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'ไม่สนใจคำขอเป็นเพื่อนจาก $displayName ใช่ไหม';
  }

  @override
  String get addFriendCancelRequest => 'ยกเลิกคำขอ';

  @override
  String get addFriendCancelRequestFailed =>
      'ยกเลิกคำขอเป็นเพื่อนไม่ได้ ลองอีกครั้ง';

  @override
  String get addFriendNotAcceptingRequests =>
      'ขณะนี้พวกเขาไม่รับคำขอเป็นเพื่อน';

  @override
  String get addFriendUnblockFirst =>
      'หากต้องการส่งคำขอเป็นเพื่อน ให้เลิกบล็อกผู้ใช้รายนี้ก่อน';

  @override
  String get addFriendCannotSendToSelf =>
      'คุณไม่สามารถส่งคำขอเป็นเพื่อนให้ตัวเองได้';

  @override
  String get addFriendAlreadyFriends => 'คุณเป็นเพื่อนกับผู้ใช้นี้อยู่แล้ว';

  @override
  String get addFriendClaimToSend =>
      'ลงทะเบียนให้เสร็จสิ้นเพื่อส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendVerifyToSend => 'ยืนยันอีเมลของคุณก่อนส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendFriendsListFull =>
      'รายชื่อเพื่อนของคุณหรือของอีกฝ่ายเต็มแล้ว ลบเพื่อนบางคนออกแล้วลองอีกครั้ง';

  @override
  String get addFriendSendFailedTitle => 'ส่งคำขอเป็นเพื่อนไม่ได้';

  @override
  String get addFriendSendFailedMessage =>
      'ส่งคำขอเป็นเพื่อนไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get userTagBot => 'บอท';

  @override
  String get userTagSystem => 'ระบบ';

  @override
  String get userTagOp => 'จขกท';

  @override
  String get emojiSearchPlaceholder => 'ค้นหาอิโมจิที่คุณชอบ';

  @override
  String get emojiSearchEmpty => 'ไม่มีอิโมจิที่ตรงกับการค้นหาของคุณ';

  @override
  String get emojiAutocompleteDefaultLabel => 'อิโมจิเริ่มต้น';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'นี่คืออิโมจิเริ่มต้นบน $productName';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'อิโมจินี้มาจากชุมชนนี้ คุณสามารถใช้ได้ทุกที่';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'นี่คืออิโมจิที่กำหนดเองจากคอมมูนิตี้';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'นี่คืออิโมจิที่กำหนดเองจากชุมชน ลองขอให้ผู้สร้างเชิญคุณเพื่อใช้อิโมจินี้';

  @override
  String get emojiInfoFromHeader => 'อิโมจินี้มาจาก';

  @override
  String get emojiInfoDiscoverableCommunity => 'แสดงในหน้าสำรวจ';

  @override
  String get emojiInfoPrivateCommunity => 'ชุมชนส่วนตัว';

  @override
  String get emojiInfoVerifiedCommunity => 'คอมมูนิตี้ที่ยืนยันแล้ว';

  @override
  String get emojiFrequentlyUsed => 'ใช้บ่อย';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'สติกเกอร์';

  @override
  String get emojiTabEmojis => 'อิโมจิ';

  @override
  String get gifPickerSearch => 'ค้นหา GIF';

  @override
  String get gifPickerSearchKlipy => 'ค้นหา Klipy';

  @override
  String get gifPickerSearchTenor => 'ค้นหา Tenor';

  @override
  String get gifPickerFavorites => 'รายการโปรด';

  @override
  String get gifPickerFavoritesEmptyTitle => 'ยังไม่มี GIF ในรายการโปรด';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF ยอดนิยม';

  @override
  String get gifPickerNoResultsTitle => 'ไม่พบผลการค้นหา';

  @override
  String get gifPickerNoResultsDescription => 'ลองใช้คำค้นหาอื่น';

  @override
  String get gifPickerLoadFailedTitle => 'ไม่สามารถโหลด GIF ได้';

  @override
  String get gifPickerLoadFailedBody =>
      'ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get emojiCategoryPeople => 'ผู้คน';

  @override
  String get emojiCategoryNature => 'ธรรมชาติ';

  @override
  String get emojiCategoryFood => 'อาหารและเครื่องดื่ม';

  @override
  String get emojiCategoryActivity => 'กิจกรรม';

  @override
  String get emojiCategoryTravel => 'การเดินทางและสถานที่';

  @override
  String get emojiCategoryObjects => 'สิ่งของ';

  @override
  String get emojiCategorySymbols => 'สัญลักษณ์';

  @override
  String get emojiCategoryFlags => 'ธง';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'ปลดล็อก $emojiCount จาก $communityCount ด้วย Plutonium';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'ไม่ต้องแสดงอีก';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อิโมจีแบบกำหนดเอง $count รายการ',
      one: 'อิโมจีแบบกำหนดเอง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชุมชน',
      one: '1 ชุมชน',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'ค้นหาสติกเกอร์ที่ถูกใจ';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'ไม่มีสติกเกอร์';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'เข้าร่วมคอมมูนิตี้ที่มีสติกเกอร์เพื่อใช้สติกเกอร์ที่นี่';

  @override
  String get stickerPickerEmptyHereTitle => 'ไม่มีสติกเกอร์';

  @override
  String get stickerPickerEmptyHereBody =>
      'ไม่มีสติกเกอร์ที่ใช้ได้ในการสนทนานี้';

  @override
  String get stickerPickerNoResultsTitle => 'ไม่พบสติกเกอร์';

  @override
  String get stickerPickerNoResultsBody => 'ลองใช้คำค้นหาอื่น';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'ปลดล็อก$stickerCountจาก$communityCountด้วย Plutonium';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สติกเกอร์ $count รายการ',
      one: 'สติกเกอร์ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'คำเตือนลิงก์ภายนอก';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'คุณกำลังจะออกจาก $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'ลิงก์ภายนอกอาจเป็นอันตราย โปรดระมัดระวัง';

  @override
  String get externalLinkWarningDestinationUrl => 'URL ปลายทาง:';

  @override
  String get externalLinksSectionTitle => 'ลิงก์ภายนอก';

  @override
  String get externalLinksSectionDescription =>
      'กำหนดค่าวิธีการจัดการคำเตือนลิงก์ภายนอก';

  @override
  String get externalLinkWarningTrustPrefix => 'เชื่อถือ ';

  @override
  String get externalLinkWarningTrustSuffix => ' — ข้ามคำเตือนนี้ในครั้งต่อไป';

  @override
  String get externalLinkVisitSite => 'เยี่ยมชมเว็บไซต์';

  @override
  String get externalLinkTrustAllLabel => 'เชื่อถือลิงก์ภายนอกทั้งหมด';

  @override
  String get externalLinkStripTrackingLabel => 'ลบพารามิเตอร์ติดตามออกจาก URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'ลบพารามิเตอร์ติดตาม (เช่น utm_source, fbclid, gclid) ออกจาก URL ในข้อความที่คุณส่งโดยอัตโนมัติ ลิงก์จะถูกล้างข้อมูลก่อนถึงผู้รับ';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'เชื่อถือลิงก์ภายนอกทั้งหมดหรือไม่';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'การดำเนินการนี้จะเชื่อถือลิงก์ภายนอกทั้งหมดและข้ามคำเตือนสำหรับทุกโดเมน โดเมนที่เชื่อถืออยู่เดิมของคุณจะถูกแทนที่ ซึ่งมีความปลอดภัยน้อยกว่า';

  @override
  String get externalLinkTrustAllConfirmAction => 'เชื่อถือทั้งหมด';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'เลิกเชื่อถือลิงก์ทั้งหมดหรือไม่';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'ระบบจะแสดงคำเตือนลิงก์ภายนอกอีกครั้ง คุณจะต้องเพิ่มโดเมนที่เชื่อถือได้ทีละรายการ';

  @override
  String get externalLinkStopTrustingAllAction => 'ปิดการเชื่อถือทั้งหมด';

  @override
  String get externalLinkTrustedAllDescription =>
      'ลิงก์ภายนอกทั้งหมดเชื่อถือได้ จะไม่มีการแสดงคำเตือน';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'คุณมีโดเมนที่เชื่อถือ $count รายการ เพิ่มเติมได้โดยการทำเครื่องหมายที่ช่องเมื่อเยี่ยมชมลิงก์ภายนอก';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'เมื่อเปิดใช้งาน จะไม่มีการแสดงคำเตือนลิงก์ภายนอก ซึ่งมีความปลอดภัยน้อยกว่า';

  @override
  String get imageFileTooLarge =>
      'ไฟล์รูปภาพมีขนาดใหญ่เกินไป โปรดเลือกไฟล์ที่มีขนาดเล็กกว่า 10 MB';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'อวาตาร์เคลื่อนไหวต้องใช้ Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'แบนเนอร์เคลื่อนไหวต้องใช้ Plutonium';

  @override
  String get animatedAvifNotSupported => 'ไม่รองรับ AVIF แบบเคลื่อนไหว';

  @override
  String get animatedAvifNotSupportedBody =>
      'การครอบตัดและหมุนไฟล์ AVIF แบบเคลื่อนไหวยังไม่รองรับ หากคุณดำเนินการต่อ ไฟล์จะถูกอัปโหลดในรูปแบบเดิม';

  @override
  String get uploadAsIs => 'อัปโหลดตามเดิม';

  @override
  String get croppingAnimatedNotSupported =>
      'การครอบตัดรูปภาพเคลื่อนไหวยังไม่รองรับ จะใช้ไฟล์ที่อัปโหลดต้นฉบับ';

  @override
  String get cropAvatar => 'ครอบตัดรูปโปรไฟล์';

  @override
  String get cropBanner => 'ครอบตัดแบนเนอร์';

  @override
  String get skip => 'ข้าม';

  @override
  String get crop => 'ครอบตัด';

  @override
  String get cropTouchHint => 'บีบนิ้วเพื่อซูม ลากเพื่อจัดตำแหน่ง';

  @override
  String get cropMouseHint => 'ลากมุมเพื่อปรับขนาด ลากด้านในเพื่อย้าย';

  @override
  String get changeYourFluxerTag => 'เปลี่ยนชื่อผู้ใช้';

  @override
  String get fluxerTagDescriptionBase =>
      'ชื่อผู้ใช้ใช้ได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็กหรือใหญ่';

  @override
  String get fluxerTagDescriptionVisionary =>
      'ชื่อผู้ใช้สามารถมีได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็ก/ใหญ่ คุณสามารถเลือกแท็ก 4 หลักที่มีอยู่ได้ตั้งแต่ #0000 ถึง #9999';

  @override
  String get fluxerTagDescriptionPremium =>
      'ชื่อผู้ใช้สามารถมีได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็ก/ใหญ่ คุณสามารถเลือกแท็ก 4 หลักที่มีอยู่ได้ตั้งแต่ #0001 ถึง #9999';

  @override
  String validationLengthRange(int min, int max) {
    return 'ระหว่าง $min ถึง $max ตัวอักษร';
  }

  @override
  String get validationAllowedChars =>
      'ตัวอักษร (a-z, A-Z), ตัวเลข (0-9) และขีดล่าง (_) เท่านั้น';

  @override
  String get fluxerTagAlreadyTaken => 'ชื่อผู้ใช้ถูกใช้ไปแล้ว';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'ชื่อผู้ใช้ $username#$discriminator มีผู้ใช้แล้ว การดำเนินการต่อจะสุ่มเลือกตัวเลขประจำตัวของคุณใหม่โดยอัตโนมัติ';
  }

  @override
  String get customTagIsTemporary => 'แท็กที่กำหนดเองมีผลชั่วคราว';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'แท็ก 4 หลักที่กำหนดเองของคุณจะใช้งานได้เฉพาะเมื่อการสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ เมื่อการสมัครสมาชิกของคุณหมดอายุในวันที่ $date แท็กของคุณจะกลับไปเป็นหมายเลขที่สุ่มเลือกหลังจากช่วงผ่อนผัน 3 วัน';
  }

  @override
  String get customTagTemporaryBody =>
      'แท็ก 4 หลักที่กำหนดเองของคุณจะใช้งานได้เฉพาะเมื่อการสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ เมื่อการสมัครสมาชิกของคุณหมดอายุ แท็กของคุณจะกลับไปเป็นหมายเลขที่สุ่มเลือกหลังจากช่วงผ่อนผัน 3 วัน';

  @override
  String get iUnderstandContinue => 'ฉันเข้าใจแล้ว ดำเนินการต่อ';

  @override
  String get premiumWarningPendingDiscriminator =>
      'หากคุณบันทึก ชื่อผู้ใช้ นี้ แท็ก 4 หลักที่กำหนดเองของคุณจะกลับไปเป็นหมายเลขสุ่มเมื่อการสมัครสมาชิก Plutonium ของคุณสิ้นสุดลง หากการสมัครสมาชิกของคุณต่ออายุไม่สำเร็จ คุณจะมีช่วงผ่อนผัน 3 วันก่อนที่แท็กจะเปลี่ยนแปลง';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'แท็ก 4 หลักที่กำหนดเองของคุณ (#$discriminator) จะใช้งานได้ในขณะที่การสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ หากการสมัครสมาชิกของคุณสิ้นสุดลงหรือต่ออายุไม่สำเร็จหลังจากช่วงผ่อนผัน 3 วัน แท็กของคุณจะกลับไปเป็นหมายเลขสุ่ม';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'ปรับแต่งแท็ก 4 หลักของคุณ หรือเก็บไว้เมื่อเปลี่ยนชื่อผู้ใช้';

  @override
  String get fluxerTagUpdated => 'อัปเดตชื่อผู้ใช้แล้ว';

  @override
  String get fluxerTagUpdateFailed =>
      'ไม่สามารถอัปเดต ชื่อผู้ใช้ ได้ โปรดลองอีกครั้ง';

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String get profileCustomizationTitle => 'ปรับแต่งโปรไฟล์';

  @override
  String get profileCustomizationDescription =>
      'แก้ไขรูปลักษณ์โปรไฟล์ของคุณและดูตัวอย่างแบบเรียลไทม์';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้';

  @override
  String get claimAccountToChangeFluxerTag =>
      'ยืนยันบัญชีเพื่อเปลี่ยนชื่อผู้ใช้';

  @override
  String get changeFluxerTag => 'เปลี่ยนชื่อผู้ใช้';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'ปรับแต่งแท็ก 4 หลักของคุณ (#$discriminator) ได้ตามต้องการด้วย Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'เปลี่ยนชื่อผู้ใช้และแท็ก 4 หลักของคุณ';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'แท็กแบบกำหนดเองของคุณ (#$discriminator) เชื่อมโยงกับการสมัครสมาชิก Plutonium ของคุณ และจะกลับไปเป็นแท็กแบบสุ่มหากหมดอายุ';
  }

  @override
  String get displayNameLabel => 'ชื่อที่แสดง';

  @override
  String get pronounsLabel => 'คำสรรพนาม';

  @override
  String get avatarLabel => 'รูปโปรไฟล์';

  @override
  String get changeAvatar => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String get removeAvatar => 'ลบรูปโปรไฟล์';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. สูงสุด 10MB. แนะนำ: 512×512px';

  @override
  String get bannerLabel => 'แบนเนอร์';

  @override
  String get changeBanner => 'เปลี่ยนภาพปก';

  @override
  String get removeBanner => 'ลบแบนเนอร์';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'สีเน้น';

  @override
  String get accentColorDescription =>
      'ปรับแต่งสีขอบและแบนเนอร์ในโปรไฟล์ของคุณ';

  @override
  String get aboutMeLabel => 'เกี่ยวกับฉัน';

  @override
  String get aboutMeHelperText => 'คุณสามารถใช้ลิงก์ อิโมจิ และมาร์กดาวน์ได้';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'อิโมจิ';

  @override
  String get profileBadgesSettingsTitle => 'ป้าย';

  @override
  String get profileBadgesSettingsDescription =>
      'เลือกป้ายที่คนอื่นจะเห็นบนโปรไฟล์ของคุณ';

  @override
  String get profileBadgesSettingsEmpty => 'คุณยังไม่มีป้ายใดๆ';

  @override
  String get profileBadgesSettingsLoadFailed => 'โหลดป้ายของคุณไม่ได้';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'แสดง $badgeLabel บนโปรไฟล์ของคุณ';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'แสดงป้ายทั้งหมด';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ป้ายอีก +$count รายการ แสดงทั้งหมด',
      one: 'ป้ายอีก +$count รายการ แสดงทั้งหมด',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'จะแสดงเฉพาะเมื่อป้าย Visionary ของคุณมองเห็นได้และไม่ได้แสดงเป็นการสมัครสมาชิกทั่วไป';

  @override
  String get plutoniumBadgePrivacyTitle => 'ความเป็นส่วนตัวของป้าย Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'ควบคุมวิธีแสดงป้าย Plutonium ของคุณให้ผู้อื่นเห็น';

  @override
  String get hidePlutoniumBadgeLabel => 'ซ่อนป้าย Plutonium ทั้งหมด';

  @override
  String get hidePlutoniumBadgeDescription =>
      'ซ่อนป้าย Plutonium ของคุณจากผู้ใช้อื่นอย่างสมบูรณ์';

  @override
  String get hidePlutoniumPurchaseDate => 'ซ่อนวันที่ซื้อ Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'ซ่อนวันที่ซื้อ Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'ลบวันที่คุณซื้อ Plutonium ครั้งแรกออกจากป้ายของคุณ';

  @override
  String get maskVisionaryAsSubscription =>
      'แสดง Visionary เป็นการสมัครสมาชิกทั่วไป';

  @override
  String get maskVisionaryDescription =>
      'แสดง Visionary เป็นการสมัครสมาชิกปกติแทน';

  @override
  String get hideVisionaryIdBadge => 'ซ่อนป้าย Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'ซ่อนป้าย ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'นำป้าย Visionary ID ออก';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass ตั้งแต่ $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'แสดงป้ายบนโปรไฟล์ของฉัน';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'ซ่อนวันที่คุณได้รับ $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'ซ่อนจำนวน Operator Pass ที่คุณมี';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. สูงสุด 10MB. แนะนำ: 512×512px. อวาตาร์เคลื่อนไหว (GIF) ต้องใช้ Plutonium';

  @override
  String get bannerPlutoniumUpsell =>
      'ปรับแต่งโปรไฟล์ของคุณด้วยรูปภาพแบนเนอร์แบบคงที่หรือเคลื่อนไหวเพื่อให้โดดเด่น';

  @override
  String get getPlutonium => 'รับ Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'ไม่สามารถซื้อ Plutonium ในแอปเวอร์ชันนี้ได้';

  @override
  String get profilePreviewLabel => 'ตัวอย่าง';

  @override
  String get profilePreviewMessage => 'ข้อความ';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'เป็นสมาชิก $productName ตั้งแต่';
  }

  @override
  String get unclaimedAccountTitle => 'บัญชีที่ยังไม่ได้ยืนยัน';

  @override
  String get unclaimedAccountDescription =>
      'บัญชีของคุณยังไม่ถูกอ้างสิทธิ์ หากไม่มีอีเมลและรหัสผ่าน คุณอาจสูญเสียการเข้าถึง อ้างสิทธิ์บัญชีของคุณตอนนี้เพื่อรักษาความปลอดภัย';

  @override
  String get claimAccount => 'ยืนยันบัญชี';

  @override
  String get profileTypeLabel => 'ประเภทโปรไฟล์';

  @override
  String get profileTypeGlobal => 'โปรไฟล์ส่วนกลาง';

  @override
  String get profileTypeGuildDescription =>
      'คุณกำลังแก้ไขโปรไฟล์เฉพาะสำหรับคอมมูนิตี้นี้ โปรไฟล์นี้จะแสดงเฉพาะในคอมมูนิตี้นี้เท่านั้นและจะใช้แทนโปรไฟล์ส่วนกลางของคุณ';

  @override
  String get communityNicknameLabel => 'ชื่อเล่นในคอมมูนิตี้';

  @override
  String get perGuildPremiumUpsellText =>
      'การปรับแต่งแบนเนอร์ สีเน้น และประวัติส่วนตัวสำหรับแต่ละคอมมูนิตี้ต้องใช้ Plutonium ส่วนชื่อเล่น รูปโปรไฟล์ และคำสรรพนามในคอมมูนิตี้นั้นฟรีสำหรับทุกคน รูปโปรไฟล์แบบเคลื่อนไหวต้องใช้ Plutonium';

  @override
  String get avatarModeInherit => 'ใช้โปรไฟล์ส่วนกลาง';

  @override
  String get avatarModeCustom => 'ใช้รูปภาพที่กำหนดเอง';

  @override
  String get avatarModeUnset => 'ไม่แสดง';

  @override
  String get profileSavedToast => 'อัปเดตโปรไฟล์แล้ว';

  @override
  String get sudoTitle => 'ยืนยันตัวตนของคุณ';

  @override
  String get sudoDescription =>
      'การดำเนินการนี้ต้องมีการยืนยันเพื่อดำเนินการต่อ';

  @override
  String get sudoAuthenticatorCode => 'รหัสยืนยันตัวตน';

  @override
  String get sudoMethodPassword => 'รหัสผ่าน';

  @override
  String get sudoMethodTotp => 'แอปยืนยันตัวตน';

  @override
  String get sudoVerificationFailed => 'การยืนยันล้มเหลว โปรดลองอีกครั้ง';

  @override
  String get sudoWrongPassword => 'รหัสผ่านไม่ถูกต้อง โปรดลองอีกครั้ง';

  @override
  String get sudoEmailCodeSend => 'ส่งรหัสมาให้ฉันทางอีเมล';

  @override
  String get sudoEmailCodeSent =>
      'เราส่งรหัส 6 หลักไปยังที่อยู่อีเมลของคุณแล้ว';

  @override
  String get sudoEmailCodeLabel => 'รหัสจากอีเมล';

  @override
  String get sudoEmailCodeResend => 'ส่งรหัสใหม่';

  @override
  String get sudoSsoReauthHint => 'ลงชื่อเข้าใช้อีกครั้งเพื่อยืนยันว่าเป็นคุณ';

  @override
  String get sudoSsoReauthButtonGeneric => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'ลงชื่อเข้าใช้ด้วย $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'คุณลงชื่อเข้าใช้บัญชีอื่น โปรดลงชื่อเข้าใช้ด้วยบัญชีที่คุณใช้อยู่ที่นี่';

  @override
  String get sudoPasskeyUnavailable =>
      'พาสคีย์จากอินสแตนซ์นี้ใช้ไม่ได้ในแอปนี้ ใช้แอปยืนยันตัวตนหรือรหัสสำรอง หรือยืนยันบนเว็บ';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'บัญชี';

  @override
  String get securityAccountDescription =>
      'จัดการอีเมล, รหัสผ่าน และการตั้งค่าบัญชีของคุณ';

  @override
  String get securitySectionTitle => 'ความปลอดภัย';

  @override
  String get securitySectionDescription =>
      'ปกป้องบัญชีของคุณด้วยการยืนยันตัวตนสองชั้นและรหัสผ่าน';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'ปกป้องบัญชีของคุณด้วยการยืนยันตัวตนสองชั้น';

  @override
  String get securityLoginEmailSectionTitle => 'การตั้งค่าอีเมล';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'จัดการที่อยู่อีเมลที่คุณใช้ลงชื่อเข้าใช้ $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'ที่อยู่อีเมล';

  @override
  String get securityLoginNoEmailSet => 'ยังไม่ได้ตั้งค่าอีเมล';

  @override
  String get securityLoginChangeEmail => 'เปลี่ยนอีเมล';

  @override
  String get securityLoginAddEmail => 'เพิ่มอีเมล';

  @override
  String get securityLoginReveal => 'แสดง';

  @override
  String get securityLoginHide => 'ซ่อน';

  @override
  String get securityLoginPasswordSectionTitle => 'รหัสผ่าน';

  @override
  String get securityLoginPasswordSectionDescription =>
      'เปลี่ยนรหัสผ่านของคุณเพื่อรักษาความปลอดภัยบัญชีของคุณ';

  @override
  String get securityLoginCurrentPasswordLabel => 'รหัสผ่านปัจจุบัน';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'เปลี่ยนล่าสุด: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'เปลี่ยนล่าสุด: ไม่เคย';

  @override
  String get securityLoginNoPasswordSet => 'ไม่ได้ตั้งรหัสผ่าน';

  @override
  String get securityLoginChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get securityLoginSetPassword => 'ตั้งรหัสผ่าน';

  @override
  String get passwordChangeTitle => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeIntroDescription =>
      'เราจะส่งรหัสยืนยันไปยังที่อยู่อีเมลของคุณเพื่อยืนยันตัวตนของคุณก่อนที่จะเปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeStart => 'เริ่ม';

  @override
  String get passwordChangeVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get passwordChangeVerifyDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังที่อยู่อีเมลของคุณ';

  @override
  String get passwordChangeVerificationCode => 'รหัสยืนยัน';

  @override
  String get passwordChangeVerify => 'ยืนยัน';

  @override
  String get passwordChangeNewPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get passwordChangeNewPasswordDescription =>
      'ป้อนรหัสผ่านใหม่ของคุณด้านล่าง';

  @override
  String get passwordChangeNewPassword => 'รหัสผ่านใหม่';

  @override
  String get passwordChangeConfirmPassword => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordChangeSubmit => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeSuccess => 'เปลี่ยนรหัสผ่านแล้ว';

  @override
  String get passwordChangePasswordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get passwordChangeInvalidCode => 'รหัสไม่ถูกต้องหรือหมดอายุ';

  @override
  String get emailChangeTitle => 'เปลี่ยนอีเมล';

  @override
  String get emailChangeIntroDescription =>
      'เราจะส่งรหัสยืนยันเพื่อยืนยันตัวตนของคุณก่อนที่จะเปลี่ยนที่อยู่อีเมล';

  @override
  String get emailChangeStart => 'เริ่ม';

  @override
  String get emailChangeVerifyOriginalTitle => 'ยืนยันอีเมลปัจจุบัน';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังอีเมลปัจจุบันของคุณ';

  @override
  String get emailChangeNewEmailTitle => 'ป้อนอีเมลใหม่';

  @override
  String get emailChangeNewEmailDescription =>
      'ป้อนที่อยู่อีเมลใหม่ที่คุณต้องการใช้';

  @override
  String get emailChangeNewEmailLabel => 'อีเมลใหม่';

  @override
  String get emailChangeNewEmailSubmit => 'ส่งรหัสยืนยัน';

  @override
  String get emailChangeVerifyNewTitle => 'ยืนยันอีเมลใหม่';

  @override
  String get emailChangeVerifyNewDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังที่อยู่อีเมลใหม่ของคุณ';

  @override
  String get emailChangeSuccess => 'เปลี่ยนอีเมลแล้ว';

  @override
  String get emailChangeInvalidCode => 'รหัสไม่ถูกต้องหรือหมดอายุ';

  @override
  String get resend => 'ส่งอีกครั้ง';

  @override
  String resendCountdown(int seconds) {
    return 'ส่งอีกครั้ง ($seconds วินาที)';
  }

  @override
  String get verificationCode => 'รหัสยืนยัน';

  @override
  String get verify => 'ยืนยัน';

  @override
  String get enable => 'เปิดใช้งาน';

  @override
  String get disable => 'ปิด';

  @override
  String get delete => 'ลบ';

  @override
  String get save => 'บันทึก';

  @override
  String get securityTfaSectionTitle => 'การยืนยันตัวตนแบบสองชั้น';

  @override
  String get securityTfaSectionDescription =>
      'เพิ่มความปลอดภัยอีกขั้นให้กับบัญชีของคุณ';

  @override
  String get securityTfaAuthenticatorApp => 'แอปยืนยันตัวตน';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'เปิดใช้งานการยืนยันตัวตนแบบสองชั้นแล้ว';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'ใช้แอปยืนยันตัวตนเพื่อสร้างรหัสสำหรับการยืนยันตัวตนแบบสองชั้น';

  @override
  String get securityTfaBackupCodes => 'รหัสสำรอง';

  @override
  String get securityTfaBackupCodesDescription =>
      'ดูและจัดการรหัสสำรองสำหรับกู้คืนบัญชีของคุณ';

  @override
  String get securityTfaViewCodes => 'ดูรหัส';

  @override
  String get securityPasskeysSectionTitle => 'พาสคีย์';

  @override
  String get securityPasskeysSectionDescription =>
      'ใช้ Passkeys เพื่อเข้าสู่ระบบโดยไม่ต้องใช้รหัสผ่านและการยืนยันตัวตนสองชั้น';

  @override
  String get securityPasskeysRegistered => 'พาสคีย์ที่ลงทะเบียนแล้ว';

  @override
  String get securityPasskeysNone => 'ยังไม่ได้ลงทะเบียน Passkeys';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkeys',
      one: 'passkey',
    );
    return 'ลงทะเบียน $count $_temp0 แล้ว (สูงสุด 10 รายการ)';
  }

  @override
  String get securityPasskeysAdd => 'เพิ่มพาสคีย์';

  @override
  String securityPasskeysAdded(String date) {
    return 'เพิ่มเมื่อ: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'ใช้ครั้งล่าสุด: $date';
  }

  @override
  String get securityPasskeysRename => 'เปลี่ยนชื่อ';

  @override
  String get securityPasskeysDeleteTitle => 'ลบพาสคีย์';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ Passkey \"$name\"';
  }

  @override
  String get securityPasskeyNameTitle => 'ตั้งชื่อพาสคีย์';

  @override
  String get securityPasskeyNameLabel => 'ชื่อพาสคีย์';

  @override
  String get securityPasskeyNameHint =>
      'เช่น YubiKey, iPhone, คอมพิวเตอร์ที่ทำงาน';

  @override
  String get securityClaimTitle => 'ฟีเจอร์ความปลอดภัย';

  @override
  String get securityClaimDescription =>
      'ยืนยันบัญชีของคุณเพื่อเข้าถึงฟีเจอร์ความปลอดภัย เช่น การยืนยันตัวตนแบบสองชั้นและพาสคีย์';

  @override
  String get securityVerifyEmailRequired =>
      'คุณต้องยืนยันที่อยู่อีเมลของคุณก่อนจึงจะสามารถตั้งค่าการยืนยันตัวตนสองชั้นหรือรหัสผ่านได้';

  @override
  String get totpEnableTitle => 'ตั้งค่าแอปยืนยันตัวตน';

  @override
  String get totpEnableDescription =>
      'สแกนรหัส QR ด้วยแอปยืนยันตัวตนของคุณเพื่อสร้างรหัสสำหรับการยืนยันตัวตนสองชั้น';

  @override
  String get totpEnableCodeLabel => 'รหัส';

  @override
  String get totpEnableCodeHint => 'ป้อนรหัส 6 หลักจากแอปยืนยันตัวตนของคุณ';

  @override
  String get totpEnableSuccess => 'เปิดใช้งานการยืนยันตัวตนสองชั้นแล้ว';

  @override
  String get totpDisableTitle => 'นำแอปยืนยันตัวตนออก';

  @override
  String get totpDisableDescription =>
      'ป้อนรหัส 6 หลักจากแอปยืนยันตัวตนของคุณเพื่อปิดใช้งานการยืนยันตัวตนสองชั้น';

  @override
  String get totpDisableSuccess => 'ปิดการยืนยันตัวตนแบบสองชั้นแล้ว';

  @override
  String get backupCodesTitle => 'รหัสสำรอง';

  @override
  String get backupCodesWarning =>
      'หากคุณสูญเสียการเข้าถึงแอปยืนยันตัวตนและไม่มีรหัสเหล่านี้ คุณจะถูกล็อกออกจากบัญชีของคุณอย่างถาวร ดาวน์โหลดหรือคัดลอกตอนนี้และเก็บไว้ในที่ปลอดภัย';

  @override
  String get backupCodesCopy => 'คัดลอก';

  @override
  String get backupCodesCopied => 'คัดลอกรหัสสำรองไปยังคลิปบอร์ดแล้ว';

  @override
  String get backupCodesAcknowledge =>
      'ฉันได้ดาวน์โหลดหรือคัดลอกรหัสสำรองของฉันและเก็บไว้ในที่ปลอดภัยแล้ว';

  @override
  String get backupCodesDone => 'เสร็จสิ้น';

  @override
  String get dangerZoneSectionTitle => 'พื้นที่อันตราย';

  @override
  String get dangerZoneSectionDescription =>
      'การดำเนินการที่แก้ไขไม่ได้และทำลายล้าง';

  @override
  String get dangerZoneDisableTitle => 'ปิดใช้งานบัญชี';

  @override
  String get dangerZoneDisableDescription =>
      'ปิดใช้งานบัญชีชั่วคราว คุณเปิดใช้งานอีกครั้งได้ภายหลังโดยลงชื่อเข้าใช้';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'ลบบัญชีและข้อมูลส่วนตัวของคุณ คุณลบข้อความของคุณได้ด้วย';

  @override
  String get dangerZoneDeleteIntro =>
      'บัญชี โปรไฟล์ และข้อมูลส่วนตัวของคุณจะถูกลบ ข้อความที่คุณไม่ได้ลบจะยังคงอยู่ในที่ที่คุณส่งไว้ โดยไม่มีชื่อหรือโปรไฟล์ของคุณ';

  @override
  String get dangerZoneDeleteMessagesLabel => 'ลบข้อความของฉันด้วย';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'ลบทุกข้อความที่คุณส่งในข้อความส่วนตัว แชทกลุ่ม และคอมมูนิตี้ พร้อมกับบัญชีของคุณ';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'หากต้องการเก็บสำเนาข้อมูลของคุณ ให้ขอส่งออกข้อมูลใน$privacyDashboardก่อน';
  }

  @override
  String get dangerZoneDeleteLater => 'ลบใน 14 วัน';

  @override
  String get dangerZoneDeleteLaterHint =>
      'คุณยกเลิกได้โดยลงชื่อเข้าใช้ภายใน 14 วันนี้';

  @override
  String get dangerZoneDeleteSchedule => 'กำหนดเวลาลบ';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'บัญชีของคุณจะถูกลบหลังจากระยะเวลารอของอินสแตนซ์นี้ การลงชื่อเข้าใช้ก่อนถึงเวลานั้นจะยกเลิกการลบ';

  @override
  String get dangerZoneDeleteNow => 'ลบตอนนี้';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'ลบบัญชีของคุณตอนนี้ใช่หรือไม่';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'บัญชีของคุณจะถูกลบทันทีและกู้คืนไม่ได้';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'การสมัครสมาชิก Plutonium ของคุณเรียกเก็บเงินโดย Apple การลบบัญชีไม่ได้ยกเลิกการสมัครสมาชิก ดังนั้นโปรดยกเลิกใน App Store ก่อน';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'การสมัครสมาชิก Plutonium ของคุณเรียกเก็บเงินโดย Google Play การลบบัญชีไม่ได้ยกเลิกการสมัครสมาชิก ดังนั้นโปรดยกเลิกใน Google Play ก่อน';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'การปิดใช้งานบัญชีของคุณจะทำให้คุณออกจากระบบทุกเซสชัน คุณสามารถเปิดใช้งานบัญชีของคุณใหม่ได้ตลอดเวลาโดยการลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get dangerZoneDeleteTitle => 'ลบบัญชี';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'ไม่สามารถลบบัญชีได้';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'คุณเป็นเจ้าของคอมมูนิตี้เหล่านี้ ลบแต่ละคอมมูนิตี้ หรือโอนให้สมาชิกคนอื่น ก่อนที่คุณจะลบบัญชี';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'แตะคอมมูนิตี้เพื่อเปิดการตั้งค่า \"ลบคอมมูนิตี้\" อยู่ด้านล่างสุด หากต้องการโอนให้ผู้อื่น ให้เปิด \"สมาชิก\" แตะสมาชิก แตะจุดสามจุดบนโปรไฟล์ของสมาชิกนั้น แล้วเลือก \"โอนความเป็นเจ้าของ\"';

  @override
  String get claimAccountTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get claimAccountDescription =>
      'ยืนยันบัญชีของคุณด้วยการเพิ่มอีเมลและรหัสผ่าน เราจะส่งรหัสยืนยันเพื่อยืนยันอีเมลของคุณก่อนดำเนินการต่อ';

  @override
  String get claimAccountEmailLabel => 'อีเมล';

  @override
  String get claimAccountPasswordLabel => 'รหัสผ่าน';

  @override
  String get claimAccountSendCode => 'ส่งรหัส';

  @override
  String get claimAccountVerifyDescription =>
      'ป้อนรหัสที่เราส่งไปยังอีเมลของคุณเพื่อยืนยัน เราจะตั้งรหัสผ่านให้เมื่อยืนยันรหัสแล้ว';

  @override
  String get claimAccountSuccess => 'ยืนยันบัญชีสำเร็จแล้ว';

  @override
  String get genericError => 'เกิดข้อผิดพลาดขึ้น';

  @override
  String get networkErrorMessage => 'เกิดข้อผิดพลาดบางอย่าง โปรดลองอีกครั้ง';

  @override
  String get invalidCode => 'รหัสไม่ถูกต้อง';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปีที่แล้ว',
      one: '1 ปีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือนที่แล้ว',
      one: '1 เดือนที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันที่แล้ว',
      one: '1 วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์ที่แล้ว',
      one: '1 สัปดาห์ที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return 'ในอีก $_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
      one: '1 ชั่วโมง',
    );
    return 'ในอีก $_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count วัน',
      one: 'ใน 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใน $count สัปดาห์',
      one: 'ใน 1 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count เดือน',
      one: 'ใน 1 เดือน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count ปี',
      one: 'ใน 1 ปี',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'เมื่อสักครู่';

  @override
  String get authorizedAppsTitle => 'แอปพลิเคชันที่ได้รับอนุญาต';

  @override
  String authorizedAppsDescription(String productName) {
    return 'แอปพลิเคชันเหล่านี้ได้รับอนุญาตให้เข้าถึงบัญชี $productName ของคุณ';
  }

  @override
  String get authorizedAppsEmptyTitle => 'ไม่มีแอปที่ได้รับอนุญาต';

  @override
  String get authorizedAppsEmptyDescription =>
      'คุณยังไม่ได้อนุญาตแอปพลิเคชันใดๆ ให้เข้าถึงบัญชีของคุณ';

  @override
  String get authorizedAppsLoadError => 'โหลดแอปที่ได้รับอนุญาตไม่สำเร็จ';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'ได้รับอนุญาตเมื่อ $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'สิทธิ์ที่ได้รับ';

  @override
  String get authorizedAppsRevoke => 'เพิกถอน';

  @override
  String get authorizedAppsRevokeTitle => 'ยกเลิกการเข้าถึงแอปพลิเคชัน';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการยกเลิกการเข้าถึงของ $appName? แอปพลิเคชันนี้จะไม่มีสิทธิ์เข้าถึงบัญชีของคุณอีกต่อไป';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'เข้าถึงข้อมูลโปรไฟล์พื้นฐานของคุณ (ชื่อผู้ใช้ รูปโปรไฟล์ ฯลฯ)';

  @override
  String get authorizedAppsScopeEmail => 'ดูที่อยู่อีเมลของคุณ';

  @override
  String get authorizedAppsScopeGuilds => 'ดูคอมมูนิตี้ที่คุณเป็นสมาชิกอยู่';

  @override
  String get authorizedAppsScopeConnections => 'ดูบัญชีที่เชื่อมต่อของคุณ';

  @override
  String get authorizedAppsScopeBot =>
      'เพิ่มบอทเข้าสู่คอมมูนิตี้พร้อมสิทธิ์ที่ร้องขอ';

  @override
  String get authorizedAppsScopeAdmin => 'เข้าถึงจุดสิ้นสุดการดูแลระบบ';

  @override
  String get applicationsTitle => 'แอปพลิเคชัน';

  @override
  String get applicationsCreate => 'สร้างแอปพลิเคชัน';

  @override
  String get applicationsCreateSubmit => 'สร้าง';

  @override
  String get applicationsCreateClaimTooltip =>
      'ยืนยันบัญชีของคุณเพื่อสร้างแอปพลิเคชัน';

  @override
  String applicationsDocsLink(String domain) {
    return 'อ่านเอกสารประกอบ ($domain)';
  }

  @override
  String get applicationsLoadError => 'ไม่สามารถโหลดแอปพลิเคชันได้';

  @override
  String get applicationsLoadErrorDescription =>
      'ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get applicationsEmptyTitle => 'ยังไม่มีแอปพลิเคชัน';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'สร้างแอปพลิเคชันแรกของคุณเพื่อเริ่มต้นใช้งาน $apiName';
  }

  @override
  String applicationsCreated(String date) {
    return 'สร้างเมื่อ $date';
  }

  @override
  String get applicationsName => 'ชื่อแอปพลิเคชัน';

  @override
  String get applicationsNameHint => 'แอปของฉัน';

  @override
  String get applicationsNameRequired => 'ต้องระบุชื่อแอปพลิเคชัน';

  @override
  String get applicationsBackToList => 'กลับสู่รายการ';

  @override
  String get applicationsDetailLoadError => 'ไม่สามารถโหลดแอปพลิเคชันนี้ได้';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'ลองอีกครั้งหรือกลับไปที่รายการแอปพลิเคชัน';

  @override
  String get applicationsId => 'ID แอปพลิเคชัน';

  @override
  String get applicationsCopyId => 'คัดลอก ID';

  @override
  String get applicationsSecretsTitle => 'รหัสลับและโทเค็น';

  @override
  String get applicationsSecretsDescription =>
      'เก็บข้อมูลนี้ไว้ให้ปลอดภัย การสร้างใหม่จะทำให้การเชื่อมต่อที่มีอยู่ใช้งานไม่ได้';

  @override
  String get applicationsClientSecret => 'รหัสลับไคลเอนต์';

  @override
  String get applicationsBotToken => 'โทเค็นบอท';

  @override
  String get applicationsRegenerate => 'สร้างใหม่';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'สร้าง Client Secret ใหม่หรือไม่';

  @override
  String get applicationsRegenerateBotTokenTitle => 'สร้างโทเค็นบอทใหม่หรือไม่';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'การสร้างใหม่จะทำให้ Client Secret ปัจจุบันใช้งานไม่ได้ โปรดอัปเดตโค้ดที่ใช้ค่าเดิม';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'การสร้างใหม่จะทำให้โทเค็นปัจจุบันใช้ไม่ได้ โปรดอัปเดตโค้ดที่ใช้ค่าเดิม';

  @override
  String get applicationsClientSecretRegenerated =>
      'สร้าง Client secret ใหม่แล้ว โปรดอัปเดตโค้ดที่ใช้ secret เก่า';

  @override
  String get applicationsBotTokenRegenerated =>
      'สร้างโทเค็นบอทใหม่แล้ว โปรดอัปเดตโค้ดที่ใช้โทเค็นเก่า';

  @override
  String get applicationsRegenerateFailed => 'สร้างข้อมูลลับใหม่ไม่ได้';

  @override
  String get applicationsInfoTitle => 'ข้อมูลแอปพลิเคชัน';

  @override
  String get applicationsInfoDescription =>
      'การตั้งค่าพื้นฐานและ URI เปลี่ยนเส้นทางที่อนุญาต';

  @override
  String get applicationsPublicBot => 'บอทสาธารณะ';

  @override
  String get applicationsPublicBotDescription =>
      'อนุญาตให้ทุกคนเชิญบอทนี้เข้าสู่คอมมูนิตี้ของตนเองได้';

  @override
  String get applicationsRequireCodeGrant => 'ต้องใช้ OAuth2 code grant';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'ต้องใช้ URI การเปลี่ยนเส้นทางและรหัสการอนุญาตเมื่อเชิญบอทนี้';

  @override
  String get applicationsRedirectUris => 'URI สำหรับเปลี่ยนเส้นทาง';

  @override
  String get applicationsAddRedirect => 'เพิ่มการเปลี่ยนเส้นทาง';

  @override
  String get applicationsDeleteRedirect => 'ลบ URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsBotProfileTitle => 'โปรไฟล์บอท';

  @override
  String get applicationsBotProfileDescription =>
      'รูปโปรไฟล์, แท็ก และรายละเอียดโปรไฟล์ที่สมบูรณ์สำหรับบอทของคุณ';

  @override
  String get applicationsBotAvatar => 'รูปโปรไฟล์บอท';

  @override
  String get applicationsUsernameRequired => 'ต้องระบุชื่อผู้ใช้';

  @override
  String get applicationsUsernameTooLong =>
      'ชื่อผู้ใช้ต้องมีความยาวไม่เกิน 32 ตัวอักษร';

  @override
  String get applicationsUsernameInvalid =>
      'ชื่อผู้ใช้ต้องประกอบด้วยตัวอักษร ตัวเลข และขีดล่างเท่านั้น';

  @override
  String get applicationsBotUsername => 'ชื่อผู้ใช้บอท';

  @override
  String get applicationsDiscriminator => 'ตัวจำแนก';

  @override
  String get applicationsBotBio => 'เกี่ยวกับบอท';

  @override
  String get applicationsBotBioHint => 'บอทตัวช่วยที่ทำสิ่งน่าทึ่งได้!';

  @override
  String get applicationsNoBotBanner => 'ไม่มีแบนเนอร์บอท';

  @override
  String get applicationsFriendlyBot => 'บอทเป็นกันเอง';

  @override
  String get applicationsFriendlyBotDescription =>
      'อนุญาตให้ผู้ใช้ส่งคำขอเป็นเพื่อนไปยังบอทนี้เพื่อรอการอนุมัติด้วยตนเอง';

  @override
  String get applicationsManualFriendApproval => 'ต้องอนุมัติเพื่อนด้วยตนเอง';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'คำขอเป็นเพื่อนที่ส่งถึงบอทนี้ต้องได้รับการอนุมัติด้วยตนเอง';

  @override
  String get applicationsOauthBuilderTitle =>
      'เครื่องมือสร้าง URL สำหรับ OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'สร้าง URL การอนุญาตด้วยขอบเขตและสิทธิ์';

  @override
  String get applicationsScopes => 'ขอบเขตการเข้าถึง';

  @override
  String get applicationsRedirectUri => 'URI สำหรับเปลี่ยนเส้นทาง';

  @override
  String get applicationsSelectRedirectUri => 'เลือก URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'ต้องระบุ URI สำหรับเปลี่ยนเส้นทาง เนื่องจากบอทนี้ต้องใช้ OAuth2 code grant';

  @override
  String get applicationsRedirectRequiredScopes =>
      'ต้องระบุ URI สำหรับเปลี่ยนเส้นทาง เมื่อขอบเขต bot ไม่ใช่ขอบเขตเดียวที่ใช้';

  @override
  String get applicationsBotPermissions => 'สิทธิ์ของบอท';

  @override
  String get applicationsAuthorizeUrl => 'URL การอนุญาต';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'เลือกขอบเขต (และ URI การเปลี่ยนเส้นทาง หากจำเป็น)';

  @override
  String get applicationsCopyAuthorizeUrl => 'คัดลอก URL การอนุญาต';

  @override
  String get applicationsCopiedUrl => 'คัดลอก URL ไปยังคลิปบอร์ดแล้ว';

  @override
  String get applicationsDangerTitle => 'พื้นที่อันตราย';

  @override
  String get applicationsDangerSubtitle =>
      'การดำเนินการนี้ไม่สามารถเลิกทำได้ การลบแอปพลิเคชันจะลบบอทของแอปพลิเคชันนั้นด้วย';

  @override
  String get applicationsDangerHelper =>
      'เมื่อลบแล้ว แอปพลิเคชันและข้อมูลรับรองจะถูกนำออกอย่างถาวร';

  @override
  String get applicationsDelete => 'ลบแอปพลิเคชัน';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $name การดำเนินการนี้ไม่สามารถเลิกทำได้ ข้อมูลที่เกี่ยวข้องทั้งหมด รวมถึงผู้ใช้บอทจะถูกลบอย่างถาวร';
  }

  @override
  String get applicationsDeleteFailed => 'ไม่สามารถลบแอปพลิเคชันได้';

  @override
  String get applicationsUpdated => 'อัปเดตแอปพลิเคชันแล้ว';

  @override
  String get applicationsNoChanges => 'ไม่มีการเปลี่ยนแปลงที่ต้องบันทึก';

  @override
  String get applicationsSearchBots => 'แอปพลิเคชันและบอท';

  @override
  String get applicationsSearchBotsDescription =>
      'สร้างและจัดการแอปพลิเคชันและบอทสำหรับบัญชีของคุณ';

  @override
  String get applicationsSearchInfoDescription =>
      'แก้ไขข้อมูลพื้นฐานแอปและ URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsSearchBotProfileDescription =>
      'แก้ไขรูปโปรไฟล์บอท แท็ก ประวัติ แบนเนอร์ และลักษณะการทำงานของคำขอเป็นเพื่อน';

  @override
  String get applicationsSearchOauthDescription =>
      'สร้าง URL การอนุญาตพร้อมขอบเขต การเปลี่ยนเส้นทาง และสิทธิ์ของบอท';

  @override
  String get applicationsSearchSecretsDescription =>
      'ดูและสร้าง client secret และโทเค็นบอทใหม่';

  @override
  String get applicationsSearchBotsKeyword => 'บอท';

  @override
  String get applicationsSearchDocumentation => 'เอกสารประกอบ';

  @override
  String get blockedUsersTitle => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get blockedUsersDescription =>
      'ผู้ใช้ที่ถูกบล็อกจะไม่สามารถส่งคำขอเป็นเพื่อนหรือส่งข้อความถึงคุณโดยตรงได้';

  @override
  String get blockedUsersEmptyTitle => 'ไม่มีผู้ใช้ที่ถูกบล็อก';

  @override
  String get blockedUsersEmptyDescription => 'คุณยังไม่ได้บล็อกใครเลย';

  @override
  String get blockedUsersLoadError => 'ไม่สามารถโหลดผู้ใช้ที่ถูกบล็อกได้';

  @override
  String get blockedUsersUnblock => 'เลิกบล็อก';

  @override
  String get blockedUsersUnblockTitle => 'เลิกบล็อกผู้ใช้';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเลิกบล็อก $username?';
  }

  @override
  String get blockedUsersCopyTag => 'คัดลอกชื่อผู้ใช้';

  @override
  String get blockedUsersCopyId => 'คัดลอก ID ผู้ใช้';

  @override
  String get userProfileLoadError => 'ไม่สามารถโหลดโปรไฟล์ได้';

  @override
  String get userProfileLoading => 'กำลังโหลดโปรไฟล์';

  @override
  String get userProfileRetry => 'ลองอีกครั้ง';

  @override
  String get userProfileMessage => 'ข้อความ';

  @override
  String get userProfileVoiceCall => 'โทรด้วยเสียง';

  @override
  String get userProfileVideoCall => 'โทรวิดีโอ';

  @override
  String get userProfileEditProfile => 'แก้ไขโปรไฟล์';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'ทีมงาน $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'ทีมชุมชน $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'พาร์ทเนอร์ $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'นักล่าบั๊ก $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'สมาชิก $premiumProductFullName ตั้งแต่ $date';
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
    return '$productName Visionary ตั้งแต่ $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'เพื่อนร่วมกัน ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'คอมมูนิตี้ร่วมกัน ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'เพื่อนร่วมกัน';

  @override
  String get userProfileMutualCommunitiesTitle => 'คอมมูนิตี้ร่วมกัน';

  @override
  String get userProfileNoMutualFriends => 'ไม่พบเพื่อนร่วมกัน';

  @override
  String get userProfileNoMutualCommunities => 'ไม่พบคอมมูนิตี้ร่วมกัน';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'ชื่อเล่น: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'เปิดข้อความส่วนตัว';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'คุณบล็อก $username คุณจะไม่สามารถส่งข้อความได้จนกว่าจะเลิกบล็อก';
  }

  @override
  String get blockedUserComposerBarrierAction => 'เลิกบล็อก';

  @override
  String get userProfileOpenDm => 'เปิดข้อความส่วนตัว';

  @override
  String get userProfileNoteTitle => 'โน้ต';

  @override
  String get userProfileNoteVisibility => '(คุณเท่านั้นที่เห็น)';

  @override
  String get userProfileNoteSave => 'บันทึก';

  @override
  String get userProfileNoteDelete => 'ลบ';

  @override
  String get userProfileMemberSince => 'สมาชิกตั้งแต่';

  @override
  String get userProfileAboutMe => 'เกี่ยวกับฉัน';

  @override
  String get userProfileRoles => 'บทบาท';

  @override
  String get memberRoleAdd => 'เพิ่มบทบาท';

  @override
  String memberRoleRemove(String roleName) {
    return 'ลบบทบาท $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'ผู้ใช้รายนี้ไม่มีบทบาทในคอมมูนิตี้นี้';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'ยังไม่มีบทบาท เพิ่มบทบาทได้ที่ $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'ไม่มีบทบาทให้เลือก';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'ขณะนี้ยังไม่มีบทบาทให้กำหนดในชุมชนนี้ แต่คุณสามารถสร้างบทบาทใหม่ได้ที่ $rolesSettingsPath';
  }

  @override
  String get guildSettingsTitle => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildSettingsRolesTab => 'บทบาท';

  @override
  String get memberRolesConfirmOk => 'ตกลง';

  @override
  String get userProfileLocalTime => 'เวลาท้องถิ่น';

  @override
  String get profileLocalTimeSettingsTitle => 'เวลาท้องถิ่นในโปรไฟล์';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'ตั้งค่าเขตเวลาของคุณเพียงครั้งเดียว เพื่อให้ $productName อัปเดตค่าชดเชยเวลา UTC ของคุณได้เมื่อมีการเปลี่ยนแปลงช่วงเวลาฤดูร้อน ผู้ใช้รายอื่นจะเห็นเฉพาะค่าชดเชยเวลา UTC ของคุณเท่านั้น ไม่เห็นตัวระบุเขตเวลาที่แน่นอนของคุณ';
  }

  @override
  String get profileLocalTimeEditButton => 'แก้ไขเวลาท้องถิ่นในโปรไฟล์';

  @override
  String get profileLocalTimeTimezoneLabel => 'เขตเวลา';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'เลือกเขตเวลาที่ $productName ใช้ในการคำนวณค่าชดเชยเวลาสากล (UTC) สำหรับเวลาในโปรไฟล์ของคุณ';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'ค้นหาเขตเวลา';

  @override
  String get profileLocalTimeNotSet => 'ไม่ได้ตั้งค่า';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'ผู้ใช้อื่น ๆ จะเห็นเฉพาะค่าออฟเซ็ต UTC ปัจจุบันของคุณเมื่อคุณเลือกแชร์เวลาท้องถิ่นในโปรไฟล์ พวกเขาจะไม่เห็นตัวระบุเขตเวลาที่แน่นอน เช่น $timezoneIdentifierExample $productName จัดเก็บตัวระบุนั้นไว้เพียงเพื่อให้ค่าออฟเซ็ตอัปเดตโดยอัตโนมัติเมื่อมีการเปลี่ยนเวลาออมแสง';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'ทุกคน';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'อนุญาตให้ทุกคนที่ดูโปรไฟล์แบบเต็มของคุณได้ เห็นเวลาท้องถิ่นของคุณ';

  @override
  String get profileLocalTimePrivacyFriends => 'เพื่อน';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'อนุญาตให้เพื่อนเห็นเวลาท้องถิ่นของคุณ';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'สมาชิกคอมมูนิตี้';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'อนุญาตให้สมาชิกจากคอมมูนิตี้ที่คุณอยู่เห็นเวลาท้องถิ่นของคุณ';

  @override
  String get userProfileSameTimeAsYou => 'เวลาเดียวกับคุณ';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'เร็วกว่าคุณ $duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'ช้ากว่าคุณ $duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '1 ชั่วโมง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '1 นาที',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '1 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'คัดลอกชื่อผู้ใช้';

  @override
  String get userProfileCopyUserId => 'คัดลอก ID ผู้ใช้';

  @override
  String get userProfileViewMainProfile => 'ดูโปรไฟล์หลัก';

  @override
  String get userProfileViewCommunityProfile => 'ดูโปรไฟล์คอมมูนิตี้';

  @override
  String get userProfileBlockUser => 'บล็อกผู้ใช้';

  @override
  String get userProfileUnblockUser => 'เลิกบล็อกผู้ใช้';

  @override
  String get userProfileRemoveFriend => 'ลบเพื่อน';

  @override
  String get userProfileBlockConfirmTitle => 'บล็อกผู้ใช้';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการบล็อก $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'เลิกบล็อกผู้ใช้';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเลิกบล็อก $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'ลบเพื่อน';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $username ออกจากรายชื่อเพื่อน?';
  }

  @override
  String get userProfileFailedSaveNote => 'ไม่สามารถบันทึกหมายเหตุได้';

  @override
  String get userProfileChangeNickname => 'เปลี่ยนชื่อเล่น';

  @override
  String get userProfileKick => 'เตะออก';

  @override
  String get userProfileBan => 'แบน';

  @override
  String get userProfileTimeout => 'พักการใช้งานชั่วคราว';

  @override
  String get userProfileRemoveTimeout => 'ยกเลิกการพักการใช้งานชั่วคราว';

  @override
  String get userProfileTransferOwnership => 'โอนความเป็นเจ้าของ';

  @override
  String get userProfileReportMessage => 'รายงานข้อความ';

  @override
  String get userProfileReportUserProfile => 'รายงานโปรไฟล์';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'เตะ $username ออก?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเตะ $username ออก? พวกเขาสามารถเข้าร่วมใหม่ด้วยคำเชิญใหม่';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'ยกเลิกการระงับ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'การยกเลิกการระงับจะทำให้ $username สามารถส่งข้อความ แสดงปฏิกิริยา และเข้าร่วมช่องเสียงได้อีกครั้ง';
  }

  @override
  String get userProfileTransferConfirmTitle => 'โอนความเป็นเจ้าของ?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'โอนความเป็นเจ้าของชุมชนนี้ให้กับ $username หรือไม่? การดำเนินการนี้ไม่สามารถย้อนกลับได้ และคุณจะสูญเสียสิทธิ์เจ้าของทั้งหมด';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'แบน $username';
  }

  @override
  String get userProfileBanDurationLabel => 'ระยะเวลาแบน';

  @override
  String get userProfileBanCustomSecondsLabel => 'ระยะเวลาที่กำหนดเอง (วินาที)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'ค่าใดก็ได้ตั้งแต่ $min ถึง $max วินาที';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'ลบประวัติข้อความ';

  @override
  String get userProfileBanDeleteNone => 'ไม่ลบข้อความใดๆ';

  @override
  String get userProfileBanDelete24h => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get userProfileBanDelete7d => '7 วันที่ผ่านมา';

  @override
  String get userProfileBanReasonLabel => 'เหตุผล (ไม่บังคับ)';

  @override
  String get userProfileBanReasonHint => 'ระบุเหตุผลในการแบน';

  @override
  String get userProfileBanSubmit => 'แบนสมาชิก';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'ระงับ $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'ระยะเวลาพักการใช้งาน';

  @override
  String get userProfileTimeoutSubmit => 'ระงับสมาชิก';

  @override
  String get userProfileNicknameLabel => 'ชื่อเล่น';

  @override
  String get userProfileNicknameHint => 'ระบุชื่อเล่น';

  @override
  String get userProfileNicknameSave => 'บันทึก';

  @override
  String userProfileKickSuccess(String username) {
    return 'ไล่ $username ออกแล้ว';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'แบน $username แล้ว';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'ระงับ $username แล้ว';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'ยกเลิกการระงับสำหรับ $username แล้ว';
  }

  @override
  String get userProfileNicknameSuccess => 'เปลี่ยนชื่อเล่นแล้ว';

  @override
  String get userProfileTransferSuccess => 'โอนสิทธิ์การเป็นเจ้าของแล้ว';

  @override
  String get durationPermanent => 'ถาวร';

  @override
  String get duration60Seconds => '60 วินาที';

  @override
  String get duration5Minutes => '5 นาที';

  @override
  String get duration10Minutes => '10 นาที';

  @override
  String get duration1Hour => '1 ชั่วโมง';

  @override
  String get duration12Hours => '12 ชั่วโมง';

  @override
  String get duration1Day => '1 วัน';

  @override
  String get duration3Days => '3 วัน';

  @override
  String get duration5Days => '5 วัน';

  @override
  String get duration1Week => '1 สัปดาห์';

  @override
  String get duration2Weeks => '2 สัปดาห์';

  @override
  String get duration1Month => '1 เดือน';

  @override
  String get durationCustom => 'กำหนดเอง…';

  @override
  String typingIndicatorOne(String name) {
    return '$name กำลังพิมพ์...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 และ $name2 กำลังพิมพ์...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 และ $name3 กำลังพิมพ์...';
  }

  @override
  String get typingIndicatorMultiple => 'หลายคนกำลังพิมพ์...';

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
  String get typingIndicatorHandful => 'นักพิมพ์ดีดกำลังรวมตัวกัน...';

  @override
  String get typingIndicatorSymphony => 'เสียงแป้นพิมพ์กำลังบรรเลง...';

  @override
  String get typingIndicatorFiesta =>
      'กำลังมีงานเลี้ยงพิมพ์ดีดเต็มรูปแบบที่นี่';

  @override
  String get typingIndicatorApocalypse => 'โอ้โห นี่มันสงครามการพิมพ์!';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'ดีใจที่คุณมาอยู่ตรงนี้นะ $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'ยินดีต้อนรับ $username! ทำตัวตามสบายได้เลยนะ';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'สวัสดี $username! ยินดีต้อนรับนะ';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'สวัสดี $username! เข้ามาร่วมได้เลยเมื่อพร้อมนะ';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'สวัสดี $username ยินดีที่ได้พบคุณที่นี่!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'สวัสดี $username! ขอให้สนุกกับการอยู่ที่นี่นะ';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'สวัสดี $username ยินดีต้อนรับ!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'ดีใจที่คุณมานะ $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'เชิญเข้ามาเลย $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'ยินดีต้อนรับ $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'ยินดีต้อนรับ $username! เราดีใจที่คุณมาอยู่กับเรา';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'ยินดีต้อนรับ $username! ขอให้สนุกกับการใช้งานนะ';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'ยินดีต้อนรับ $username! การสนทนาครั้งต่อไปของคุณเริ่มต้นที่นี่';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'ยินดีต้อนรับ $username พวกเราดีใจที่มีคุณอยู่ที่นี่';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'ดีใจที่ได้เจอคุณ $username! ยินดีต้อนรับ';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'คุณมาแล้ว $username! ดีใจที่มีคุณอยู่ด้วยนะ';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'คุณมาถึงแล้ว $username! มาเริ่มกันเลย';
  }

  @override
  String get relativeTimeShortNow => 'ตอนนี้';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countนาที',
      one: '1นาที',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countชม.',
      one: '1ชม.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countวัน',
      one: '1วัน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countด.',
      one: '1ด.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countปี',
      one: '1ปี',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'อุปกรณ์ของฉัน';

  @override
  String get linkedDevicesDescription =>
      'ดูอุปกรณ์ทั้งหมดที่เข้าสู่ระบบบัญชีของคุณอยู่ขณะนี้ เพิกถอนเซสชันที่คุณไม่คุ้นเคย';

  @override
  String get linkedDevicesCurrentDevice => 'อุปกรณ์ปัจจุบัน';

  @override
  String get linkedDevicesOtherDevices => 'อุปกรณ์อื่น';

  @override
  String get linkedDevicesEnterSelection => 'เข้าสู่โหมดเลือก';

  @override
  String get linkedDevicesExitSelection => 'ออกจากโหมดเลือก';

  @override
  String get linkedDevicesSelectAll => 'เลือกทั้งหมด';

  @override
  String get linkedDevicesClearSelection => 'ล้างการเลือก';

  @override
  String get linkedDevicesRevokeTooltip => 'ยกเลิกอุปกรณ์';

  @override
  String get linkedDevicesSignOutAll => 'ออกจากระบบอุปกรณ์อื่นทั้งหมด';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ออกจากระบบ $count อุปกรณ์',
      one: 'ออกจากระบบ 1 อุปกรณ์',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ออกจากระบบ $count อุปกรณ์',
      one: 'ออกจากระบบ 1 อุปกรณ์',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'ออกจากระบบอุปกรณ์อื่นทั้งหมด';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์เหล่านั้น',
      one:
          'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์นั้น',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์เหล่านั้น';

  @override
  String get linkedDevicesSignOutConfirm => 'ดำเนินการต่อ';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์ที่ออกจากระบบทั้งหมด';

  @override
  String get linkedDevicesLoadErrorTitle => 'ข้อผิดพลาดเครือข่าย';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'เรากำลังประสบปัญหาในการเชื่อมต่อกับกาลอวกาศ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิกถอนอุปกรณ์แล้ว',
      one: 'เพิกถอนอุปกรณ์แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'ไม่สามารถออกจากระบบได้ ลองอีกครั้ง';

  @override
  String get linkedDevicesUnknownOs => 'ระบบปฏิบัติการไม่รู้จัก';

  @override
  String get linkedDevicesUnknownPlatform => 'แพลตฟอร์มไม่รู้จัก';

  @override
  String get linkedDevicesViewDetails => 'ดูรายละเอียด';

  @override
  String get linkedDevicesDetailsTitle => 'รายละเอียดอุปกรณ์';

  @override
  String get linkedDevicesDetailsDevice => 'อุปกรณ์';

  @override
  String get linkedDevicesDetailsClient => 'ไคลเอ็นต์';

  @override
  String get linkedDevicesDetailsLocation => 'ตำแหน่งที่ตั้ง';

  @override
  String get linkedDevicesDetailsIp => 'ที่อยู่ IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'ใช้งานล่าสุด';

  @override
  String get linkedDevicesCurrentSession => 'เซสชันปัจจุบัน';

  @override
  String get linkedDevicesUnknown => 'ไม่ทราบ';

  @override
  String get slowmodeStatusEnabled => 'โหมดจำกัดเวลาเปิดอยู่';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'โหมดจำกัดเวลาทำงานอยู่ ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel แต่คุณไม่ถูกจำกัด';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel รอก่อนส่งข้อความถัดไป';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel สำหรับช่องนี้';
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
      'คุณไม่สามารถส่งข้อความในช่องนี้ได้';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'ประกาศจากทีมงาน $productName คุณไม่สามารถตอบกลับที่นี่ได้';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'การส่งข้อความในคอมมูนิตี้นี้ถูกหยุดชั่วคราว';

  @override
  String get channelComposerBarrierTimedOut =>
      'คุณถูกพักการใช้งานชั่วคราว การส่งข้อความ รีแอ็กชัน และเสียงจะถูกระงับจนกว่าการพักการใช้งานจะสิ้นสุดลง';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความในคอมมูนิตี้นี้ได้';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'คุณต้องยืนยันอีเมลเพื่อส่งข้อความในคอมมูนิตี้นี้';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'บัญชีของคุณใหม่เกินไปที่จะส่งข้อความในคอมมูนิตี้นี้';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'คุณยังเป็นสมาชิกคอมมูนิตี้นี้ไม่นานพอที่จะส่งข้อความได้';

  @override
  String get channelComposerBarrierVerifyEmail => 'ยืนยันอีเมล';

  @override
  String get accountLimitedNotice =>
      'ขณะนี้การส่งข้อความในบัญชีของคุณหยุดชั่วคราว โปรดดูอีเมลของคุณ แล้วทำขั้นตอนง่าย ๆ เพียงขั้นตอนเดียวเพื่อใช้งานต่อ';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS ของฉันส่งไม่ถึง';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'ส่งอีเมลไปที่ $supportEmail แล้วเจ้าหน้าที่จะตรวจสอบบัญชีของคุณ คุณยังตอบกลับอีเมลที่เราส่งให้คุณได้ด้วย';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'ประเทศที่คุณอยู่';

  @override
  String get messagingPausedHelpCopyDetails => 'คัดลอกรายละเอียด';

  @override
  String get messagingPausedHelpEmailSupport => 'ส่งอีเมลถึงฝ่ายสนับสนุน';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID บัญชี: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'ชื่อผู้ใช้: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'สร้างบัญชีเมื่อ: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'ประเทศ: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'ไฟล์เหล่านั้นมีขนาดใหญ่เกินกว่าจะส่งพร้อมกันได้';

  @override
  String get chatAttachmentDropToUpload => 'วางไฟล์เพื่ออัปโหลด';

  @override
  String get chatAttachmentDropToSend => 'วางไฟล์เพื่อส่งทันที';

  @override
  String get voiceMessageTitle => 'ข้อความเสียง';

  @override
  String get voiceMessageHoldHint =>
      'กดค้างเพื่อบันทึก ลากไปที่ถังขยะเพื่อลบ เลื่อนขึ้นเพื่อล็อค หรือปล่อยเพื่อส่ง';

  @override
  String get voiceMessageDiscard => 'ทิ้งข้อความเสียง';

  @override
  String get voiceMessageSend => 'ส่งข้อความเสียง';

  @override
  String get voiceMessageMicPermissionDenied =>
      'ไม่สามารถเริ่มบันทึกได้ โปรดอนุญาตการเข้าถึงไมโครโฟน';

  @override
  String get voiceMessageMicInUse => 'ออกจากสายสนทนาเพื่อบันทึกข้อความเสียง';

  @override
  String get voiceMessageRecordingFailed => 'บันทึกเสียงไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get voiceMessageSendFailed => 'ส่งข้อความเสียงไม่ได้ ลองอีกครั้ง';

  @override
  String get voiceMessagePlay => 'เล่น';

  @override
  String get voiceMessagePause => 'หยุดชั่วคราว';

  @override
  String get voiceMessageSeekForward => 'กรอไปข้างหน้า';

  @override
  String get voiceMessageSeekBackward => 'กรอเสียงไปข้างหลัง';

  @override
  String get chatAttachmentEditTitle => 'แก้ไขไฟล์แนบ';

  @override
  String get chatAttachmentFilenameLabel => 'ชื่อไฟล์';

  @override
  String get chatAttachmentDescriptionLabel => 'คำอธิบาย';

  @override
  String get chatAttachmentDescriptionHint => 'ข้อความทางเลือก (ไม่บังคับ)';

  @override
  String get chatAttachmentSpoilerLabel => 'ทำเป็นสปอยล์';

  @override
  String get chatAttachmentRemove => 'ลบไฟล์แนบ';

  @override
  String get chatAttachmentDownload => 'ดาวน์โหลด';

  @override
  String get chatAttachmentDownloadedToast => 'บันทึกไปยังรูปภาพแล้ว';

  @override
  String get chatAttachmentDownloadFailedToast => 'ดาวน์โหลดไฟล์แนบไม่สำเร็จ';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName ต้องเข้าถึงคลังรูปภาพของคุณเพื่อบันทึกไฟล์แนบนี้';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'ไฟล์แนบหมดอายุแล้ว';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ขยาย ($count บรรทัด)',
      one: 'ขยาย ($count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยุบ ($count บรรทัด)',
      one: 'ยุบ ($count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ขยาย ($count แถว)',
      one: 'ขยาย ($count แถว)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยุบ ($count แถว)',
      one: 'ยุบ ($count แถว)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (เหลืออีก $count บรรทัด)',
      one: '... (เหลืออีก $count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (เหลืออีก $count แถว)',
      one: '... (เหลืออีก $count แถว)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'ดูทั้งไฟล์';

  @override
  String get chatTextualPreviewChangeLanguage => 'เปลี่ยนภาษา';

  @override
  String get chatTextualPreviewSearchLanguage => 'ค้นหาภาษา…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'การเน้นไวยากรณ์';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'ไม่พบผลลัพธ์';

  @override
  String get chatTextualPreviewMoreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get chatTextualPreviewWrapText => 'ตัดข้อความขึ้นบรรทัดใหม่';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'ไฟล์ใหญ่เกินไปสำหรับการแสดงตัวอย่างแบบอินไลน์ (จำกัด $previewLimitKb KB)';
  }

  @override
  String get chatTextualPreviewLoadError => 'ไม่สามารถโหลดตัวอย่างได้';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'ข้อความธรรมดา';

  @override
  String get chatTextualPreviewCopy => 'คัดลอก';

  @override
  String get chatAttachmentSourceGallery => 'คลังภาพ';

  @override
  String get chatAttachmentSourceCamera => 'กล้อง';

  @override
  String get chatAttachmentSourceBrowse => 'เรียกดูไฟล์';

  @override
  String get chatAttachmentSpoiler => 'สปอยล์';

  @override
  String get chatMediaSpoilerOverlayLabel => 'สปอยล์';

  @override
  String get chatMediaSpoilerRevealLabel => 'เปิดสปอยล์';

  @override
  String get matureMediaRevealButton => 'แสดง';

  @override
  String get matureMediaRevealLabel => 'แสดงสื่อที่ละเอียดอ่อน';

  @override
  String get matureMediaAppLockedLabel =>
      'สื่อที่ละเอียดอ่อนถูกซ่อนบน iPhone และ iPad';

  @override
  String get matureMediaMinorLockedLabel =>
      'สื่อที่ละเอียดอ่อนถูกซ่อนสำหรับบัญชีของคุณ';

  @override
  String get matureContentTitle => 'เนื้อหาสำหรับผู้ใหญ่';

  @override
  String get matureCommunityTitle => 'คอมมูนิตี้สำหรับผู้ใหญ่';

  @override
  String get matureCategoryTitle => 'หมวดหมู่สำหรับผู้ใหญ่';

  @override
  String get matureChannelTitle => 'ช่องสำหรับผู้ใหญ่';

  @override
  String get communityContentWarningTitle => 'คำเตือนเนื้อหาของคอมมูนิตี้';

  @override
  String get categoryContentWarningTitle => 'คำเตือนเนื้อหาหมวดหมู่';

  @override
  String get channelContentWarningTitle => 'คำเตือนเนื้อหาช่อง';

  @override
  String get defaultContentWarningBody => 'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get matureCommunityBody =>
      'คอมมูนิตี้นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureCategoryBody =>
      'หมวดหมู่นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureChannelBody =>
      'ช่องนี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureVoiceChannelBody =>
      'ช่องเสียงนี้ถูกระบุว่ามีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureLinkChannelBody =>
      'ช่องลิงก์นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจเปิดเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureCommunityUnavailableBody =>
      'คอมมูนิตี้สำหรับผู้ใหญ่นี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'หมวดหมู่สำหรับผู้ใหญ่นี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String get matureChannelUnavailableBody =>
      'ช่องสำหรับผู้ใหญ่ช่องนี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String get matureContentAppLockedBody =>
      'เนื้อหา 18+ ปิดอยู่บน iPhone และ iPad หากต้องการดูคอมมูนิตี้และช่องที่ระบุว่าเป็น 18+ ที่นี่ ให้เปิด Fluxer บนเว็บหรือบนเดสก์ท็อป ไปที่ \"ความเป็นส่วนตัว\" ในการตั้งค่า แล้วเปิด \"อนุญาตเนื้อหา 18+ บน iPhone และ iPad\"';

  @override
  String get matureMessageHiddenPreview => 'ข้อความในช่อง 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer ไม่พร้อมใช้งานสำหรับบัญชีนี้';

  @override
  String get ageRangeUnderMinimumBody =>
      'ช่วงอายุที่ Apple Account ของคุณแชร์ไว้ต่ำกว่า 13 ปี Fluxer มีไว้สำหรับผู้ที่มีอายุ 13 ปีขึ้นไปเท่านั้น';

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
  String get matureContentProceedButton => 'ดำเนินการต่อ';

  @override
  String get matureContentUnderstandButton => 'ฉันเข้าใจ';

  @override
  String get matureContentOpenLinkButton => 'เปิดลิงก์';

  @override
  String get sensitiveContentFriendDmLabel => 'ข้อความส่วนตัวจากเพื่อน';

  @override
  String get sensitiveContentNonFriendDmLabel => 'ข้อความส่วนตัวจากผู้อื่น';

  @override
  String get sensitiveContentGuildLabel => 'ข้อความในช่องคอมมูนิตี้';

  @override
  String get sensitiveContentFilterShow => 'แสดง';

  @override
  String get sensitiveContentFilterBlur => 'เบลอ';

  @override
  String get sensitiveContentFilterBlock => 'บล็อก';

  @override
  String get sensitiveContentResetButton => 'รีเซ็ต';

  @override
  String get sensitiveContentSaveButton => 'บันทึก';

  @override
  String get sensitiveContentAppLockedHint =>
      'หากต้องการเลือก \"แสดง\" ที่นี่ ให้เปิด Fluxer บนเว็บหรือบนเดสก์ท็อป ไปที่ \"ความเป็นส่วนตัว\" ในการตั้งค่า แล้วเปิด \"อนุญาตเนื้อหา 18+ บน iPhone และ iPad\"';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: 'ไฟล์ 1 ไฟล์',
    );
    return 'กำลังอัปโหลด $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'หมดอายุวันที่ $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'หมดอายุระหว่างวันที่ $start ถึง $end';
  }

  @override
  String get connectionsTitle => 'การเชื่อมต่อ';

  @override
  String connectionsDescription(String productName) {
    return 'เชื่อมโยงบัญชีและโดเมนภายนอกเข้ากับโปรไฟล์ $productName ของคุณ การเชื่อมต่อที่ยืนยันแล้วจะแสดงบนโปรไฟล์ของคุณเพื่อให้ผู้อื่นเห็น';
  }

  @override
  String get connectionsEmptyTitle => 'ยังไม่มีการเชื่อมต่อ';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'เชื่อมโยงบัญชี Bluesky ของคุณ หรือยืนยันความเป็นเจ้าของโดเมนเพื่อแสดงบนโปรไฟล์ของคุณ';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'ยืนยันความเป็นเจ้าของโดเมนเพื่อแสดงบนโปรไฟล์ของคุณ';

  @override
  String get connectionsAddBluesky => 'บลูสกาย';

  @override
  String get connectionsAddDomain => 'โดเมน';

  @override
  String get connectionsAddBlueskyAriaLabel => 'เพิ่มการเชื่อมต่อ Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'เพิ่มการเชื่อมต่อโดเมน';

  @override
  String get connectionEdit => 'แก้ไข';

  @override
  String get connectionRemove => 'ลบ';

  @override
  String get connectionVerifiedLabel => 'การเชื่อมต่อนี้ได้รับการยืนยันแล้ว';

  @override
  String get connectionUnverifiedLabel =>
      'การเชื่อมต่อนี้ยังไม่ได้รับการยืนยัน';

  @override
  String get connectionAddTitle => 'เพิ่มการเชื่อมต่อ';

  @override
  String get connectionTypeLabel => 'ประเภทการเชื่อมต่อ';

  @override
  String get connectionHandleLabel => 'ชื่อผู้ใช้';

  @override
  String get connectionDomainLabel => 'โดเมน';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'คุณมีการเชื่อมต่อนี้อยู่แล้ว';

  @override
  String get connectionConnectBluesky => 'เชื่อมต่อด้วย Bluesky';

  @override
  String get connectionContinue => 'ดำเนินการต่อ';

  @override
  String get connectionVerifyTitle => 'ยืนยันการเชื่อมต่อ';

  @override
  String get connectionVerifyInstructions =>
      'ใช้ระเบียนด้านล่างเพื่อพิสูจน์ความเป็นเจ้าของโดเมน';

  @override
  String get connectionDnsRecordTitle => 'ระเบียน DNS TXT';

  @override
  String get connectionDnsHostLabel => 'โฮสต์';

  @override
  String get connectionDnsValueLabel => 'ค่า';

  @override
  String get connectionCopyHost => 'คัดลอกโฮสต์';

  @override
  String get connectionCopyValue => 'คัดลอกค่า';

  @override
  String get connectionCopied => 'คัดลอกแล้ว!';

  @override
  String get connectionTokenFileTitle => 'วางไฟล์โทเค็นบนเว็บไซต์';

  @override
  String get connectionTokenFileDescription =>
      'ดาวน์โหลด **fluxer-verification** และวางไว้ในโฟลเดอร์ **.well-known** ของคุณ เพื่อให้เราสามารถตรวจสอบโดเมนได้';

  @override
  String get connectionTokenFileDownload => 'ดาวน์โหลด fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'ไฟล์มีโทเค็นการยืนยันที่เราจะดึงมาจาก **$dnsUrl**';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'บันทึก fluxer-verification';

  @override
  String get connectionVerifyButton => 'ยืนยัน';

  @override
  String get connectionBack => 'ย้อนกลับ';

  @override
  String get connectionEditTitle => 'แก้ไขการเชื่อมต่อ';

  @override
  String get connectionEditDescription =>
      'เลือกคนที่สามารถเห็นการเชื่อมต่อนี้ในโปรไฟล์ของคุณ';

  @override
  String get connectionVisibilityEveryone => 'ทุกคน';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'อนุญาตให้ทุกคนเห็นการเชื่อมต่อนี้ในโปรไฟล์ของคุณ';

  @override
  String get connectionVisibilityFriends => 'เพื่อน';

  @override
  String get connectionVisibilityFriendsDesc =>
      'อนุญาตให้เพื่อนเห็นการเชื่อมต่อนี้';

  @override
  String get connectionVisibilityCommunityMembers => 'สมาชิกคอมมูนิตี้';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'อนุญาตให้สมาชิกจากคอมมูนิตี้ที่คุณอยู่เห็นการเชื่อมต่อนี้';

  @override
  String get connectionRemoveTitle => 'ลบการเชื่อมต่อ';

  @override
  String get connectionRemoveDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบการเชื่อมต่อนี? การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get connectionRemoveConfirm => 'ลบ';

  @override
  String get connectionsLoadError => 'ไม่สามารถโหลดข้อมูลการเชื่อมต่อได้';

  @override
  String get connectionsReorderError => 'ไม่สามารถอัปเดตลำดับได้';

  @override
  String get connectionInitiateFailed =>
      'ไม่สามารถเริ่มการยืนยันได้ โปรดลองอีกครั้ง';

  @override
  String get connectionVerifyFailed =>
      'ไม่สามารถยืนยันได้ โปรดตรวจสอบระเบียน DNS ของคุณและลองอีกครั้ง';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'ไม่สามารถเริ่มการอนุญาต Bluesky ได้';

  @override
  String get connectionUpdateFailed => 'ไม่สามารถอัปเดตการเชื่อมต่อได้';

  @override
  String get connectionRemoveFailed => 'ไม่สามารถลบการเชื่อมต่อได้';

  @override
  String get connectionTokenSavedToast => 'บันทึก fluxer-verification แล้ว';

  @override
  String get connectionTokenSaveFailedToast => 'ไม่สามารถบันทึกไฟล์ได้';

  @override
  String get connectionEnterHandle => 'ป้อนชื่อผู้ใช้ Bluesky';

  @override
  String get connectionEnterDomain => 'ป้อนโดเมน';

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
  String get lookAndFeelThemeSectionTitle => 'ธีม';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'เลือกระหว่างรูปลักษณ์ตามระบบ มืด ถ่าน หรือสว่าง';

  @override
  String get lookAndFeelHdrSectionTitle => 'ช่วงไดนามิกสูง';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'ควบคุมการแสดงภาพ HDR บนจอภาพที่รองรับ HDR';

  @override
  String get lookAndFeelHdrFullName => 'ช่วงไดนามิกเต็มรูปแบบ';

  @override
  String get lookAndFeelHdrFullDescription =>
      'แสดงภาพ HDR ด้วยความสว่างและช่วงสีเต็มรูปแบบ';

  @override
  String get lookAndFeelHdrStandardName => 'ช่วงสีมาตรฐาน';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'ปรับโทนภาพ HDR เป็นช่วงมาตรฐาน ลดความสว่างสูงสุด';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'โหมดการแสดงผลช่วงไดนามิกสูง';

  @override
  String get lookAndFeelThemeDark => 'ธีมมืด';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ธีมมืด (เดิม)';

  @override
  String get lookAndFeelThemeCoal => 'ธีมถ่านหิน';

  @override
  String get lookAndFeelThemeLight => 'ธีมสว่าง';

  @override
  String get lookAndFeelThemeSystem => 'ธีมของระบบ';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'ซิงค์ธีมในอุปกรณ์ทั้งหมด';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'เมื่อเปิดใช้งาน การเปลี่ยนแปลงธีมจะซิงค์ไปยังอุปกรณ์ทั้งหมดของคุณ เมื่อปิดใช้งาน อุปกรณ์นี้จะใช้การตั้งค่าธีมของตัวเอง';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'ธีมระบบจะปิดใช้งานการซิงค์โดยอัตโนมัติเพื่อติดตามการตั้งค่าระบบของคุณบนอุปกรณ์นี้';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'ไม่สามารถซิงค์ธีมไปยังบัญชีของคุณได้ โปรดลองอีกครั้ง';

  @override
  String get lookAndFeelThemeColorsTitle => 'สีธีม';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'ปรับแต่งสีธีมแต่ละสีสำหรับอุปกรณ์นี้';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'กำลังแก้ไข $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'ซิงค์กับ Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'ใช้สีจาก Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'เมื่อเปิดใช้งาน การเปลี่ยนสีจาก Theme Studio บนเดสก์ท็อปจะมีผลกับอุปกรณ์นี้ เมื่อปิดใช้งาน อุปกรณ์นี้จะใช้สีของตัวเอง';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'ส่งการเปลี่ยนสีไปยัง Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'เมื่อเปิดใช้งาน สีที่คุณเปลี่ยนที่นี่จะซิงค์ไปยัง Theme Studio บนอุปกรณ์อื่นของคุณ เมื่อปิดใช้งาน Theme Studio บนเดสก์ท็อปจะใช้สีของตัวเอง';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'การเปลี่ยนสีจาก Theme Studio บนเดสก์ท็อปจะไม่มีผลกับอุปกรณ์นี้';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'สีหลัก';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'หากคุณตั้งวอลเปเปอร์แชทไว้ คุณจะไม่เห็นสีนี้';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'รีเซ็ตสีทั้งหมดสำหรับ $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'รีเซ็ตสีธีมใช่หรือไม่';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'การดำเนินการนี้จะลบสีที่คุณกำหนดเองสำหรับ $mode บนอุปกรณ์นี้';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'แบรนด์และปุ่ม';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'แชทและข้อความ';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'แถบด้านข้างและการนำทาง';

  @override
  String get lookAndFeelThemeColorsGroupText => 'ข้อความ';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'ส่วนหัว';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'สถานะ';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'เนื้อหาฝังและการกล่าวถึง';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'สีเน้นและการแจ้งเตือน';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'พื้นผิวและตัวควบคุม';

  @override
  String get lookAndFeelChatFontScalingTitle => 'การปรับขนาดตัวอักษรแชท';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'ปรับขนาดตัวอักษรในหน้าแชท';

  @override
  String get lookAndFeelChatFontSizeLabel => 'ขนาดตัวอักษรแชท';

  @override
  String get lookAndFeelAppZoomTitle => 'ระดับการซูมของแอป';

  @override
  String get lookAndFeelAppZoomDescription => 'ปรับระดับการซูมของแอป';

  @override
  String get lookAndFeelChatWallpaperTitle => 'วอลเปเปอร์แชท';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'เลือกพื้นหลังสำหรับแชทของคุณ สิ่งนี้จะอยู่ในอุปกรณ์นี้';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'การตั้งค่านี้จะอยู่ในอุปกรณ์นี้';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'วอลเปเปอร์แชทจะถูกบันทึกไว้ในอุปกรณ์นี้เท่านั้น และจะไม่ซิงค์ไปยังอุปกรณ์อื่น';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'ค่าเริ่มต้น';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'รูปภาพที่กำหนดเอง';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'ทุ่งดาว';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'สี $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'ไล่เฉดสี $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'ปรับความเข้มวอลเปเปอร์';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'ไม่สามารถตั้งค่ารูปภาพนั้นเป็นวอลเปเปอร์ของคุณได้';

  @override
  String get lookAndFeelMessagesSectionTitle => 'ข้อความ';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'เลือกวิธีแสดงข้อความในช่องแชท';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'ระยะห่างระหว่างกลุ่มข้อความ';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'โหมดการแสดงข้อความ';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'สบายตา';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'เลย์เอาต์กว้างขวาง แยกข้อความชัดเจน';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'กระชับ';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'เพิ่มข้อความที่มองเห็นได้สูงสุดด้วยระยะห่างที่น้อยที่สุด';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'ซ่อนรูปโปรไฟล์ผู้ใช้';

  @override
  String get lookAndFeelInterfaceTitle => 'อินเทอร์เฟซ';

  @override
  String get lookAndFeelInterfaceDescription =>
      'ปรับแต่งหน้าตาและการทำงานของแอป';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'ตัวแสดงสถานะกำลังพิมพ์ในรายการช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'เลือกว่าตัวบ่งชี้การพิมพ์จะปรากฏในรายการช่องอย่างไรเมื่อมีคนกำลังพิมพ์ในช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'ตัวบ่งชี้สถานะกำลังพิมพ์ + รูปโปรไฟล์';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'แสดงสถานะกำลังพิมพ์พร้อมรูปโปรไฟล์ในรายการช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'เฉพาะตัวแสดงสถานะกำลังพิมพ์';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'แสดงเฉพาะสถานะกำลังพิมพ์ ไม่แสดงรูปโปรไฟล์';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'ซ่อนอยู่';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'ไม่แสดงสถานะกำลังพิมพ์ในรายการช่อง';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'แสดงการพิมพ์ในช่องที่เลือก';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'เมื่อปิดใช้งาน (ค่าเริ่มต้น) ตัวบ่งชี้การพิมพ์จะไม่ปรากฏในช่องที่คุณกำลังดูอยู่';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'ทั่วไป';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'คำแนะนำแป้นพิมพ์';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'ควบคุมว่าคำแนะนำทางลัดแป้นพิมพ์จะปรากฏในคำแนะนำเครื่องมือหรือไม่';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'ซ่อนคำแนะนำแป้นพิมพ์ในคำแนะนำเครื่องมือ';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'เมื่อเปิดใช้งาน จะซ่อนป้ายทางลัดในป๊อปอัปคำแนะนำเครื่องมือ';

  @override
  String get lookAndFeelGuildSidebarTitle => 'แถบด้านข้างเซิร์ฟเวอร์';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'กำหนดค่าการแสดงข้อความส่วนตัวในแถบด้านข้างเซิร์ฟเวอร์';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ชุมชนไม่พร้อมใช้งานชั่วคราวเนื่องจากความผิดปกติของฟลักซ์คาปาซิเตอร์',
      one:
          '1 ชุมชนไม่พร้อมใช้งานชั่วคราวเนื่องจากความผิดปกติของฟลักซ์คาปาซิเตอร์',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'คอมมูนิตี้ใช้งานไม่ได้ชั่วคราว';

  @override
  String get guildUnavailableDescription =>
      'เกิดข้อผิดพลาด เรากำลังดำเนินการแก้ไขอยู่';

  @override
  String get guildNotFoundTitle => 'นี่ไม่ใช่คอมมูนิตี้ที่คุณกำลังมองหา';

  @override
  String get guildNotFoundDescription =>
      'คอมมูนิตี้ที่คุณกำลังมองหาอาจถูกลบไปแล้ว หรือคุณอาจไม่ได้รับสิทธิ์เข้าถึง';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'ขณะนี้ $communityName เข้าถึงได้เฉพาะเจ้าหน้าที่ของ $productName เท่านั้น';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'ไม่พร้อมใช้งานชั่วคราว';

  @override
  String get lookAndFeelCollapseDMsLabel => 'ยุบ DM เป็นโฟลเดอร์';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'เมื่อเปิดใช้งาน DM ที่ยังไม่ได้อ่านในแถบด้านข้างเซิร์ฟเวอร์จะถูกยุบเป็นโฟลเดอร์ในปุ่ม $productName คลิกปุ่ม $productName ขณะที่อยู่ในหน้า DM เพื่อขยายหรือยุบโฟลเดอร์';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'เปิดคอมมูนิตี้ไปที่ช่องล่าสุดของคุณ';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'เมื่อแตะคอมมูนิตี้ ระบบจะพาคุณไปยังช่องล่าสุดที่คุณดูในคอมมูนิตี้นั้นโดยตรง ปัดไปทางขวาเพื่อดูรายการช่อง';

  @override
  String get lookAndFeelChannelListSectionTitle => 'รายการช่อง';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'ควบคุมการแสดงตัวบ่งชี้ข้อความที่ยังไม่ได้อ่านสำหรับช่องที่ปิดเสียงในรายการช่อง';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'แสดงตัวบ่งชี้ข้อความที่ยังไม่ได้อ่านในช่องที่ปิดเสียง';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'เมื่อเปิดใช้งาน ช่องที่ปิดเสียงจะแสดงตัวบ่งชี้ที่ยังไม่ได้อ่านแบบจางๆ ทางด้านซ้าย การกล่าวถึงยังคงปรากฏโดยไม่คำนึงถึงการตั้งค่านี้';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'กำลังใช้งานอยู่';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'ควบคุมวิธีที่ \'กำลังใช้งานอยู่\' ปรากฏทั่วทั้งแอป';

  @override
  String get lookAndFeelShowActiveNowLabel => 'แสดงสถานะกำลังใช้งานบนหน้าหลัก';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'แสดงสถานะกำลังใช้งานบนหน้าหลักเพื่อให้เห็นเพื่อนที่กำลังใช้เสียงอยู่ คุณจะเห็นตัวอย่าง บริบทของช่อง ใครอยู่ในนั้นบ้าง และวิธีเข้าร่วมอย่างรวดเร็ว';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'ควบคุมการมองเห็นรายการโปรดทั่วทั้งแอป';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'เมื่อเปิดใช้งาน คุณสามารถตั้งค่าช่องเป็นรายการโปรด และช่องเหล่านั้นจะปรากฏในส่วนรายการโปรด เมื่อปิดใช้งาน องค์ประกอบ UI ที่เกี่ยวข้องกับรายการโปรดทั้งหมด (ปุ่ม รายการเมนู) จะถูกซ่อน รายการโปรดที่มีอยู่ของคุณจะยังคงอยู่';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'ปักดาวช่องต่างๆ จากส่วนหัวแชทเพื่อเก็บไว้ที่นี่';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'พื้นที่ส่วนตัวของคุณสำหรับเข้าถึงช่อง ข้อความส่วนตัว และกลุ่มที่คุณชื่นชอบได้อย่างรวดเร็ว กดรูปดาวบนช่องใดก็ได้เพื่อเพิ่มช่องมาที่นี่';

  @override
  String get favoritesWelcomeTip => 'ไม่ถูกใจใช่ไหม ปิดได้ทุกเมื่อ';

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
  String get favoritesCreateCategory => 'สร้างหมวดหมู่';

  @override
  String get favoritesCategoryNameLabel => 'ชื่อหมวดหมู่';

  @override
  String get favoritesHideMutedChannels => 'ซ่อนช่องที่ปิดเสียง';

  @override
  String get favoritesShowMutedChannels => 'แสดงช่องที่ปิดเสียง';

  @override
  String get favoritesSetNickname => 'ตั้งชื่อเล่น';

  @override
  String get favoritesNicknameLabel => 'ชื่อเล่น';

  @override
  String get favoritesSaveNickname => 'บันทึกชื่อเล่น';

  @override
  String get favoritesMoveToCategory => 'ย้ายไปยังหมวดหมู่';

  @override
  String get favoritesUncategorized => 'ไม่ได้จัดหมวดหมู่';

  @override
  String get favoritesOtherCategory => 'อื่น ๆ';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'การดำเนินการนี้จะซ่อนองค์ประกอบ UI ที่เกี่ยวข้องกับรายการโปรดทั้งหมด รวมถึงปุ่มและรายการเมนู รายการโปรดที่มีอยู่ของคุณจะยังคงอยู่และสามารถเปิดใช้งานใหม่ได้ทุกเมื่อจากการตั้งค่า > ขั้นสูง > รูปลักษณ์';

  @override
  String get favoritesDirectMessageSubtitle => 'ข้อความส่วนตัว';

  @override
  String get messagesMediaDisplayGroupTitle => 'การแสดงผล';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'ควบคุมวิธีการแสดงข้อความ สื่อ และเนื้อหาอื่นๆ';

  @override
  String get messagesMediaMediaGroupTitle => 'สื่อ';

  @override
  String get messagesMediaMediaGroupDescription =>
      'ปรับแต่งการตั้งค่าขนาดสื่อและปุ่ม';

  @override
  String get messagesMediaInputGroupTitle => 'การป้อนข้อความ';

  @override
  String get messagesMediaInputGroupDescription =>
      'ปรับแต่งการตั้งค่าการป้อนข้อความ';

  @override
  String get messagesMediaSidebarGroupTitle => 'แถบด้านข้าง';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'กำหนดค่าวิธีการแสดงแถบด้านข้างของชุมชน';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้น';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'ซ่อนช่องที่ปิดเสียงในแถบด้านข้างโดยอัตโนมัติเมื่อคุณเข้าร่วมชุมชนใหม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้นหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'ช่องที่ปิดเสียงในคอมมูนิตี้ใหม่ที่คุณเข้าร่วมจะถูกซ่อนโดยอัตโนมัติ คุณต้องการใช้การตั้งค่านี้กับคอมมูนิตี้ที่มีอยู่ทั้งหมดของคุณด้วยหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'หยุดซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้นหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'คอมมูนิตี้ใหม่ที่คุณเข้าร่วมจะไม่ซ่อนช่องที่ปิดเสียงโดยอัตโนมัติอีกต่อไป คุณต้องการแสดงช่องที่ปิดเสียงในคอมมูนิตี้ที่มีอยู่ทั้งหมดของคุณด้วยหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'ใช้กับทุกคอมมูนิตี้';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'แสดงในทุกคอมมูนิตี้';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'เฉพาะคอมมูนิตี้ใหม่';

  @override
  String get messagesMediaDisplaySectionTitle => 'การแสดงผลสื่อ';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'ควบคุมวิธีการแสดงรูปภาพ วิดีโอ และสื่ออื่นๆ สื่อทั้งหมดจะถูกปรับขนาดและแปลง ไฟล์ขนาดใหญ่มากที่ไม่สามารถบีบอัดเป็นตัวอย่างได้จะไม่ถูกฝังโดยไม่คำนึงถึงการตั้งค่าเหล่านี้';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'เมื่อโพสต์เป็นลิงก์ไปยังแชท';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'เมื่ออัปโหลดไปยัง $productName โดยตรง';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'แสดงตัวอย่างลิงก์';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'ควบคุมวิธีการแสดงตัวอย่างลิงก์เว็บไซต์ในแชท';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'แสดงตัวอย่างลิงก์เว็บไซต์และสื่อที่ฝัง';

  @override
  String get messagesMediaReactionsSectionTitle => 'รีแอ็กชัน';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'ตั้งค่าการแสดงอิโมจิบนข้อความ';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'แสดงรีแอ็กชันอิโมจิบนข้อความ';

  @override
  String get messagesMediaSpoilersSectionTitle => 'เนื้อหาสปอยล์';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'ควบคุมวิธีการแสดงเนื้อหาที่ถูกสปอยล์';

  @override
  String get messagesMediaSpoilersRadioLabel => 'แสดงเนื้อหาที่ถูกสปอยล์';

  @override
  String get messagesMediaSpoilersOnClickName => 'เมื่อคลิก';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'แสดงเนื้อหาสปอยล์เมื่อคลิก';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'ในช่องที่ฉันเป็นผู้ดูแล';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'แสดงเนื้อหาที่ถูกสปอยล์เสมอในช่องที่คุณได้รับอนุญาต \"จัดการข้อความ\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'ตลอดเวลา';

  @override
  String get messagesMediaSpoilersAlwaysDescription => 'แสดงเนื้อหาสปอยล์เสมอ';

  @override
  String get messagesMediaSizeSectionTitle => 'การตั้งค่าขนาดสื่อ';

  @override
  String get messagesMediaSizeSectionDescription =>
      'ปรับแต่งขนาดการแสดงผลสูงสุดสำหรับสื่อที่ฝังและแนบ ขนาดที่เล็กกว่าจะใช้พื้นที่หน้าจอน้อยกว่า ในขณะที่ขนาดที่ใหญ่กว่าจะแสดงรายละเอียดได้มากขึ้น';

  @override
  String get messagesMediaSizeEmbedLabel => 'สื่อจากลิงก์ (ที่ฝัง)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'ไฟล์แนบที่อัปโหลด';

  @override
  String get messagesMediaSizeCompactName => 'กะทัดรัด (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'ขนาดสื่อที่เล็กกว่า';

  @override
  String get messagesMediaSizeComfortableName => 'สบายตา (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'ขนาดสื่อที่ใหญ่ขึ้นพร้อมรายละเอียดเพิ่มเติม';

  @override
  String get messagesMediaGifsSectionTitle => 'พฤติกรรม GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'ควบคุมวิธีการแทรก GIF ลงในแชท';

  @override
  String get messagesMediaGifsAutoSendLabel => 'ส่ง GIF อัตโนมัติเมื่อเลือก';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'การอัปโหลดจากกล้อง';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'เลือกว่าจะเก็บรูปภาพและวิดีโอที่ถ่ายด้วยกล้องในแอปไว้ในอุปกรณ์ของคุณหรือไม่';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'บันทึกไปยังอุปกรณ์';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'การเติมข้อความอัตโนมัติ (การเติมข้อความด้วยเครื่องหมายทวิภาค)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'ควบคุมสิ่งที่ปรากฏในการเติมข้อความอัตโนมัติเมื่อคุณพิมพ์เครื่องหมายทวิภาค ปรับแต่งคำแนะนำที่จะแสดงเพื่อให้ตรงกับความต้องการของคุณ';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'แสดงอิโมจิเริ่มต้นในการเติมข้อความอัตโนมัติ';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'แสดงอิโมจิที่กำหนดเองในการเติมข้อความอัตโนมัติ';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'แสดงสติกเกอร์ในการเติมข้อความอัตโนมัติ';

  @override
  String get accessibilitySaturationTitle => 'ความอิ่มตัวของสี';

  @override
  String get accessibilityVisualGroupTitle => 'การแสดงผล';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'ขีดเส้นใต้ลิงก์เสมอ';

  @override
  String get accessibilityShowAltTextOnImagesLabel => 'แสดงข้อความอธิบายรูปภาพ';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'แสดงข้อความอธิบายรูปภาพด้านล่างรูปภาพเมื่อมีข้อความดังกล่าว';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'หรี่ข้อความขีดทับ';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'การแสดงตัวอย่างข้อความส่วนตัว';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'โหมดแสดงตัวอย่างข้อความส่วนตัว';

  @override
  String get accessibilityDmMessagePreviewAllName => 'ข้อความทั้งหมด';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'แสดงตัวอย่างข้อความสำหรับข้อความส่วนตัวทั้งหมด';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'เฉพาะข้อความส่วนตัวที่ยังไม่ได้อ่าน';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'แสดงตัวอย่างข้อความเฉพาะในข้อความส่วนตัวที่มีข้อความยังไม่ได้อ่าน';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'ไม่มี';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'ไม่แสดงตัวอย่างข้อความในรายการข้อความส่วนตัว';

  @override
  String get accessibilityScreenReaderGroupTitle => 'โปรแกรมอ่านหน้าจอ';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'ควบคุมการทำงานของ $productName กับโปรแกรมอ่านหน้าจอ';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'ประกาศข้อความใหม่';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'ให้โปรแกรมอ่านหน้าจอประกาศข้อความใหม่เมื่อมาถึงในช่องที่เปิดอยู่ เสียงแจ้งเตือนจะไม่ได้รับผลกระทบ';

  @override
  String get accessibilityTtsGroupTitle => 'การอ่านออกเสียงข้อความ';

  @override
  String get accessibilityTtsGroupDescription =>
      'เลือกระดับความเร็วสำหรับข้อความที่อ่านออกเสียง';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'ความเร็วในการเล่นเสียงพูด';

  @override
  String get accessibilityTtsPlaySampleLabel => 'เล่นตัวอย่าง';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'หยุดเสียงตัวอย่าง';

  @override
  String get accessibilityPreviewButtonLabel => 'ปุ่มดูตัวอย่าง';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'นี่คือตัวอย่างการแสดงลิงก์: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'ผู้ใช้ตัวอย่าง';

  @override
  String get accessibilityKeyboardGroupTitle => 'แป้นพิมพ์';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'แสดงวงแหวนโฟกัสบนช่องข้อความแชท';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'ปุ่ม Esc ออกจากโหมดแป้นพิมพ์';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'แสดงปุ่มลัดเมนูบริบท';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'ยืนยันก่อนเริ่มการโทร';

  @override
  String get accessibilityAnimationGroupTitle => 'ภาพเคลื่อนไหว';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'เปิดการเคลื่อนไหวแบบลดลงแล้ว แอนิเมชันเนื้อหาจึงหยุดชั่วคราวโดยค่าเริ่มต้น คุณยังคงสามารถเปิดแอนิเมชันเหล่านี้กลับมาได้เพื่อให้เล่นต่อ';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'เล่นอิโมจิเคลื่อนไหว';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'เล่น GIF อัตโนมัติ';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'เล่น GIF อัตโนมัติเมื่อ $productName อยู่ในโฟกัส';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'กำลังเล่นแม้จะเปิดโหมดลดการเคลื่อนไหวอยู่';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'หยุดชั่วคราวเนื่องจากโหมดลดการเคลื่อนไหว เปิดเพื่อให้อิโมจิเคลื่อนไหวเล่นต่อ';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'หยุดชั่วคราวเนื่องจากโหมดลดการเคลื่อนไหว เปิดเพื่อให้ GIF เล่นต่อ';

  @override
  String get accessibilityStickerAnimationsTitle => 'ภาพเคลื่อนไหวสติกเกอร์';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'การตั้งค่าภาพเคลื่อนไหวสติกเกอร์';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'เล่นภาพเคลื่อนไหวเสมอ';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'สติกเกอร์จะเคลื่อนไหวเสมอ';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'เล่นภาพเคลื่อนไหวเมื่อมีการโต้ตอบ';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'สติกเกอร์จะเคลื่อนไหวเมื่อคุณกดสติกเกอร์';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'สติกเกอร์จะเคลื่อนไหวเมื่อคุณวางเมาส์เหนือหรือโต้ตอบกับสติกเกอร์';

  @override
  String get accessibilityStickerNeverAnimateName => 'ไม่เล่นภาพเคลื่อนไหวเลย';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'สติกเกอร์จะไม่เคลื่อนไหว';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'แสดงภาพเคลื่อนไหวเสมอแม้จะเปิดโหมดลดการเคลื่อนไหว';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'การเคลื่อนไหวแบบลดจะจำกัดสติกเกอร์ให้เคลื่อนไหวเมื่อมีการโต้ตอบเท่านั้น หากต้องการให้เคลื่อนไหวตลอดเวลา ให้เลือก \'เคลื่อนไหวตลอดเวลา\'';

  @override
  String get accessibilityMotionGroupTitle => 'การเคลื่อนไหว';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'ซิงค์การตั้งค่าลดการเคลื่อนไหวกับระบบ';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'ใช้การตั้งค่าลดการเคลื่อนไหวของระบบในอุปกรณ์นี้ หรือปรับแต่งด้านล่าง';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'ลดการเคลื่อนไหว';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'ปิดภาพเคลื่อนไหวและเอฟเฟกต์การเปลี่ยนภาพ ขณะนี้ควบคุมโดยการตั้งค่าระบบของคุณ';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'ปิดภาพเคลื่อนไหวและเอฟเฟกต์การเปลี่ยนภาพทั่วทั้งแอป';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'คุณควบคุมอิโมจิ GIF และสติกเกอร์แบบเคลื่อนไหวได้ในแท็บภาพเคลื่อนไหว';

  @override
  String get accessibilityConfirmStartCallTitle => 'เริ่มการโทรหรือไม่';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการเริ่มการโทรนี้?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'เริ่มโทร';

  @override
  String get accessibilityTtsSampleDescription =>
      'ฟังตัวอย่างประโยคด้วยความเร็วที่คุณเลือก';

  @override
  String get accessibilityTtsSampleText =>
      'ด็อก ผมมาจากอนาคต ผมมาที่นี่ด้วยไทม์แมชชีนที่คุณเป็นคนประดิษฐ์ขึ้นมา ตอนนี้ผมต้องการความช่วยเหลือจากคุณเพื่อกลับไปยังปี 1985';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'การสังเคราะห์คำพูดไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'เล่นเสียงพูดไม่สำเร็จ ลองอีกครั้งหรือตรวจสอบว่าลำโพงทำงานปกติ';

  @override
  String get ttsSubstitutionUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionUnknownRole => 'บทบาทที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionCodeBlock => 'บล็อกโค้ด';

  @override
  String get ttsSubstitutionSpoiler => 'สปอยล์';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'อิโมจิ $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'คำสั่ง $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName พูดว่า: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$authorName ตอบกลับ $replyAuthorName ว่า: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'ส่งสติกเกอร์';

  @override
  String get ttsSentAttachment => 'ส่งไฟล์แนบ';

  @override
  String ttsSentAttachments(int count) {
    return 'ส่งไฟล์แนบ $count รายการ';
  }

  @override
  String get ttsSentEmbed => 'ส่ง Embed';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author ส่ง $summary';
  }

  @override
  String get dmListSentAnAttachment => 'ส่งไฟล์แนบ';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username ปักหมุดข้อความไว้ในช่องนี้แล้ว';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username เพิ่ม $userName เข้ากลุ่มแล้ว';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username เพิ่มบางคนเข้ากลุ่มแล้ว';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username ออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username นำ $userName ออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username นำบางคนออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username เปลี่ยนชื่อช่องเป็น $newName';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username เปลี่ยนชื่อช่องแล้ว';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username เปลี่ยนไอคอนช่องแล้ว';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username เริ่มการโทรแล้ว';
  }

  @override
  String get systemCallJoinTheCall => 'เข้าร่วมการโทร';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username เริ่มต้นการโทรซึ่งกินเวลา $duration';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'คุณพลาดสายจาก $username ที่นาน $duration';
  }

  @override
  String systemCallMissed(String username) {
    return 'คุณพลาดสายจาก $username';
  }

  @override
  String get systemCallDurationFewSeconds => 'ไม่กี่วินาที';

  @override
  String get systemCallDurationMinute => '1 นาที';

  @override
  String get systemCallDurationOneYear => '1 ปี';

  @override
  String get systemCallDurationOneMonth => '1 เดือน';

  @override
  String get systemCallDurationOneWeek => '1 สัปดาห์';

  @override
  String get systemCallDurationOneDay => '1 วัน';

  @override
  String get systemCallDurationOneHour => '1 ชั่วโมง';

  @override
  String systemCallDurationYears(int count) {
    return '$count ปี';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count เดือน';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count สัปดาห์';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count วัน';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ชั่วโมง';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count นาที';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'อัปเดต $productName เพื่อดูข้อความนี้';
  }

  @override
  String get voiceConnectionConfirmTitle => 'ยืนยันการเชื่อมต่อเสียง';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'คุณเชื่อมต่อกับช่องเสียงนี้จากอุปกรณ์อื่นแล้ว $count เครื่อง ต้องการทำอะไร?',
      one:
          'คุณเชื่อมต่อกับช่องเสียงนี้จากอุปกรณ์อื่นแล้ว 1 เครื่อง ต้องการทำอะไร?',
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
  String get voiceConnectionConfirmSwitch => 'เปลี่ยนมาใช้อุปกรณ์นี้';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'เข้าร่วมเลย (คงการเชื่อมต่ออื่นไว้)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'ไม่ต้องทำอะไร ฉันไม่ต้องการเข้าร่วม';

  @override
  String get voiceJoinFailedTitle => 'เข้าร่วมเสียงไม่ได้';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'ไม่สามารถตัดการเชื่อมต่ออุปกรณ์อื่นของคุณได้ ลองอีกครั้งในสักครู่';

  @override
  String get voiceChannelJoin => 'เข้าร่วมช่องเสียง';

  @override
  String get voiceCallJoin => 'เข้าร่วมสาย';

  @override
  String get voiceChannelJoinConnect => 'เชื่อมต่อกับช่องเสียง';

  @override
  String get voiceChannelNoConnectPermission =>
      'คุณไม่มีสิทธิ์เข้าร่วมช่องเสียงนี้';

  @override
  String get voiceChannelE2eeEncrypted =>
      'เนื้อหาจากไมโครโฟน กล้อง และการแชร์หน้าจอได้รับการเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get voiceCallE2eeEncrypted =>
      'เนื้อหาจากไมโครโฟน กล้อง และการแชร์หน้าจอได้รับการเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get voiceChannelE2eeBroken =>
      'การเข้ารหัสจากต้นทางถึงปลายทางไม่พร้อมใช้งาน เนื่องจากมีผู้เข้าร่วมที่ไม่รองรับอยู่ในช่องเสียงนี้';

  @override
  String get voiceCallE2eeBroken =>
      'การเข้ารหัสจากต้นทางถึงปลายทางไม่พร้อมใช้งาน เนื่องจากมีผู้เข้าร่วมที่ไม่รองรับอยู่ในสายนี้';

  @override
  String get voiceE2eeUpdateRequired =>
      'ต้องอัปเดตไคลเอ็นต์นี้ก่อนเข้าร่วมการโทรที่เข้ารหัสนี้';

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
      'ไม่สามารถเปิดไมโครโฟนของคุณได้ คุณยังคงอยู่ในสาย';

  @override
  String get voiceChannelStatusConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'อุปกรณ์มือถือ';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'อุปกรณ์เดสก์ท็อป';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'ปิดเสียงโดยชุมชน';

  @override
  String get voiceParticipantTooltipMuted => 'ปิดเสียง';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'ปิดเสียงการได้ยินโดยชุมชน';

  @override
  String get voiceParticipantTooltipDeafened => 'ปิดเสียงทั้งหมดแล้ว';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'การเชื่อมต่อ: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้เข้าร่วม $count คน',
      one: 'ผู้เข้าร่วม 1 คน',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'ออก';

  @override
  String get voiceControlMute => 'ปิดเสียง';

  @override
  String get voiceControlUnmute => 'เปิดเสียง';

  @override
  String get voiceControlDeafen => 'ปิดเสียงทั้งหมด';

  @override
  String get voiceControlUndeafen => 'เปิดเสียงทั้งหมด';

  @override
  String get voiceControlVideo => 'วิดีโอ';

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
  String get voiceControlFlipCamera => 'สลับกล้อง';

  @override
  String get voiceControlScreenShare => 'แชร์หน้าจอ';

  @override
  String get voiceScreenShareNotificationText => 'กำลังแชร์หน้าจอของคุณ';

  @override
  String get voiceControlDisconnect => 'ตัดการเชื่อมต่อ';

  @override
  String get voiceInChat => 'อยู่ในแชทเสียง';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'การเชื่อมต่อล้มเหลว';

  @override
  String get voiceConnectionRetry => 'ลองอีกครั้ง';

  @override
  String get voiceConnectionDismiss => 'ปิด';

  @override
  String get voiceCallControlsSheetLabel => 'ตัวควบคุมการโทรด้วยเสียง';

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
  String get voiceConnectionDisconnected => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'กำลังวัดเวลาแฝง...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'ข้ามไปที่ $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'ปรับขนาดแถบด้านข้าง';

  @override
  String get voiceConnectionTitle => 'การเชื่อมต่อเสียง';

  @override
  String get voiceConnectionAdvancedStats => 'ขั้นสูง';

  @override
  String get voiceShowCallAvatars => 'แสดงรูปโปรไฟล์ในสาย';

  @override
  String get voiceShowConnectionId => 'แสดง ID การเชื่อมต่อ';

  @override
  String get voiceAudioProcessing => 'การประมวลผลเสียง';

  @override
  String get voiceConnectionSessionSection => 'เซสชัน';

  @override
  String get voiceConnectionDurationLabel => 'ระยะเวลา';

  @override
  String get voiceConnectionParticipantsLabel => 'ผู้เข้าร่วม';

  @override
  String get voiceConnectionNetworkSection => 'เครือข่าย';

  @override
  String get voiceConnectionPingLabel => 'ปิง';

  @override
  String get voiceConnectionJitterLabel => 'จิตเตอร์';

  @override
  String get voiceConnectionSendLabel => 'ส่ง';

  @override
  String get voiceConnectionReceiveLabel => 'รับ';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes นาที $seconds วินาที';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency มิลลิวินาที';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter มิลลิวินาที';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth กิโลบิตต่อวินาที';
  }

  @override
  String get userAreaMuteMicrophone => 'ปิดไมโครโฟน';

  @override
  String get userAreaUnmuteMicrophone => 'เปิดไมโครโฟน';

  @override
  String get userAreaUserSettings => 'การตั้งค่าผู้ใช้';

  @override
  String get voiceParticipantMenuViewProfile => 'ดูโปรไฟล์';

  @override
  String get voiceParticipantMenuReport => 'รายงาน';

  @override
  String get voiceParticipantMenuFocus => 'โฟกัสคนนี้';

  @override
  String get voiceParticipantMenuUnfocus => 'เลิกโฟกัส';

  @override
  String get voiceParticipantMenuCommunityMute => 'ปิดไมโครโฟนในคอมมูนิตี้';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'ปิดเสียงทั้งหมดในคอมมูนิตี้';

  @override
  String get voiceParticipantMenuUserVolume => 'ระดับเสียงของผู้ใช้';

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
  String get voiceParticipantMenuStreamVolume => 'ระดับเสียงสตรีม';

  @override
  String get voiceParticipantMenuStopStreaming => 'หยุดสตรีม';

  @override
  String get voiceControlChat => 'แชท';

  @override
  String get voiceCallViewModeLabel => 'มุมมอง';

  @override
  String get voiceCallViewModeGrid => 'ตาราง';

  @override
  String get voiceCallViewModeFocus => 'โฟกัส';

  @override
  String get voicePanelSettingsSectionTitle => 'การตั้งค่าเสียง';

  @override
  String get voicePanelUseEarpieceLabel => 'ใช้หูฟัง';

  @override
  String get voiceOutputRouteSpeaker => 'ลำโพง';

  @override
  String get voiceOutputRouteEarpiece => 'ลำโพงหูฟัง';

  @override
  String get voiceOutputRouteHeadset => 'หูฟัง';

  @override
  String get voiceOutputRouteBluetooth => 'บลูทูธ';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'เปลี่ยนเอาต์พุตเสียง';

  @override
  String get voicePanelOnlyShowVideosLabel => 'แสดงเฉพาะวิดีโอ';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'แสดงเฉพาะผู้เข้าร่วมที่เปิดกล้องอยู่';

  @override
  String get voicePanelShowOwnCameraLabel => 'แสดงกล้องของฉัน';

  @override
  String get voicePrioritizeSpeakersLabel => 'จัดลำดับความสำคัญของผู้พูด';

  @override
  String get voiceTextChatShow => 'แสดงแชท';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความ',
      one: '$count ข้อความ',
    );
    return 'แสดงแชทพร้อมข้อความที่ยังไม่ได้อ่าน $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'ต้องได้รับอนุญาตจากกล้องสำหรับวิดีโอ';

  @override
  String get voiceMicPermissionRequired =>
      'อนุญาตการเข้าถึงไมโครโฟนเพื่อเปิดเสียงในการโทรนี้';

  @override
  String get voiceErrorScreenShareToggle =>
      'ไม่สามารถเริ่มแชร์หน้าจอได้ โปรดลองอีกครั้ง';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'ถูกปฏิเสธสิทธิ์การแชร์หน้าจอ';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'การแชร์หน้าจอไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get voiceWatchStream => 'ดูสตรีม';

  @override
  String get voiceStopWatching => 'หยุดดู';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => 'หยุดดูสตรีมปัจจุบัน';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'เต็มหน้าจอ';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'ออกจากโหมดเต็มหน้าจอ';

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
    return 'ซูม $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'คุณกำลังถ่ายทอดสด';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'สตรีมของคุณกำลังถ่ายทอดสดสำหรับผู้เข้าร่วม';

  @override
  String get voiceBlockedParticipantVideoHidden => 'วิดีโอจากคนที่คุณบล็อก';

  @override
  String get voiceLiveBadge => 'ถ่ายทอดสด';

  @override
  String get dmVoiceViewCall => 'ดูการโทร';

  @override
  String get dmVoiceCallFullScreen => 'เต็มหน้าจอ';

  @override
  String get dmVoiceCallFullScreenTooltip => 'เปิดการโทรแบบเต็มหน้าจอ';

  @override
  String get dmVoiceStripStatusConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get dmVoiceStripStatusInCall => 'กำลังคุยสาย';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'โทรด้วยเสียง';

  @override
  String get dmVoiceCallBarConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'การโทรโดยตรง';

  @override
  String get dmVoiceCallBarGroupPrimary => 'การโทรแบบกลุ่ม';

  @override
  String get dmVoiceCallBarIssueFallback => 'ปัญหาเกี่ยวกับเสียง';

  @override
  String get dmVoiceFullscreenTitle => 'เสียง';

  @override
  String get voiceCallBarGuildConnectedFallback => 'เชื่อมต่อเสียงแล้ว';

  @override
  String get notificationsPageTitle => 'การแจ้งเตือน';

  @override
  String get notificationsFilterUnreads => 'ยังไม่ได้อ่าน';

  @override
  String get notificationsFilterMentions => 'การกล่าวถึง';

  @override
  String get notificationsBookmarksTooltip => 'บุ๊กมาร์ก';

  @override
  String get notificationsMentionFilterTooltip => 'ตัวกรองการกล่าวถึง';

  @override
  String get notificationsMentionFiltersTitle => 'ตัวกรองการกล่าวถึง';

  @override
  String get notificationsMentionIncludeEveryone =>
      'รวมการกล่าวถึง @everyone และ @here';

  @override
  String get notificationsMentionIncludeRoles => 'รวมการกล่าวถึงบทบาท';

  @override
  String get notificationsMentionIncludeGuilds =>
      'รวมการกล่าวถึงทั้งหมดในคอมมูนิตี้';

  @override
  String get notificationsNoUnreadTitle => 'ไม่มีข้อความที่ยังไม่ได้อ่าน';

  @override
  String get notificationsNoUnreadBody => 'อ่านครบหมดแล้ว';

  @override
  String get notificationsNoMentionsTitle => 'ไม่มีการกล่าวถึงล่าสุด';

  @override
  String get notificationsNoMentionsBody =>
      'การกล่าวถึงคุณทั้งหมดจะปรากฏที่นี่เป็นเวลา 7 วัน';

  @override
  String get notificationsMentionsEndTitle => 'คุณดูจนหมดแล้ว';

  @override
  String get notificationsMentionsEndBody =>
      'คุณเห็นการกล่าวถึงล่าสุดทั้งหมดแล้ว ไม่ต้องกังวล จะมีเพิ่มเข้ามาอีกเร็วๆ นี้';

  @override
  String get notificationsJump => 'ข้ามไป';

  @override
  String get notificationsRemoveMentionTooltip => 'ลบการกล่าวถึง';

  @override
  String get notificationsViewAllUnread => 'ดูทั้งหมดที่ยังไม่ได้อ่าน';

  @override
  String get notificationsMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get notificationsExpand => 'ขยาย';

  @override
  String get notificationsCollapse => 'ยุบ';

  @override
  String get notificationsMessageUnavailable => 'ไม่สามารถโหลดข้อความนี้ได้';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author กล่าวถึงคุณใน $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ตอบกลับคุณใน $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author กล่าวถึงคุณ:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ตอบกลับคุณ:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'ส่งคำตอบกลับ';

  @override
  String get notificationsRecentActivity => 'กิจกรรมล่าสุด';

  @override
  String get notificationsRemoveNotification => 'ลบการแจ้งเตือน';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining ตัวอักษรที่เหลือ';
  }

  @override
  String get characterCounterTooLong => 'ข้อความยาวเกินไป';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'ข้อความยาวได้สูงสุด $maxLengthString ตัวอักษร โปรดย่อข้อความนี้เพื่อส่ง';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining ตัวอักษรที่เหลือ รับ $productName เพื่อเขียนได้สูงสุด $premiumMaxLength ตัวอักษร';
  }

  @override
  String get chatMessageFailedToSend => 'ส่งข้อความไม่สำเร็จ';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'ส่งข้อความไม่สำเร็จ แตะเพื่อดูตัวเลือก';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'ไม่สามารถส่งข้อความของคุณได้ โดยปกติจะเป็นเพราะคุณไม่ได้อยู่ในชุมชนเดียวกับผู้รับ หรือผู้รับยอมรับเฉพาะข้อความส่วนตัวจากเพื่อนเท่านั้น คุณอาจต้องปรับการตั้งค่าความเป็นส่วนตัวข้อความส่วนตัวของคุณใน $settingsPath';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'ส่งข้อความของคุณไม่ได้ คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความส่วนตัวได้';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'ส่งข้อความไม่ได้ คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความได้';

  @override
  String get chatSendFailureContentBlocked =>
      'ไม่สามารถส่งข้อความของคุณได้ เนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคุณคิดว่านี่เป็นความผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'ไม่สามารถส่งข้อความของคุณได้ เนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคุณคิดว่านี่เป็นความผิดพลาด โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'ไม่สามารถส่งข้อความของคุณได้เนื่องจากมีอิโมจิหรือสติกเกอร์สำหรับผู้ใหญ่ที่ไม่ได้รับอนุญาตในบริบทนี้';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'มีเพียงคุณเท่านั้นที่เห็นข้อความนี้';

  @override
  String get chatClientSystemDismiss => 'ปิด';

  @override
  String get privacyDashboardCommunicationSection => 'การสื่อสาร';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'ความเป็นส่วนตัวของโปรไฟล์';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'เพื่อนและข้อความส่วนตัว';

  @override
  String get privacyDashboardActivitySharingSection => 'การแชร์กิจกรรม';

  @override
  String get privacyDashboardSensitiveContentSection => 'เนื้อหาที่ละเอียดอ่อน';

  @override
  String get privacyDashboardDataExportSection => 'การส่งออกข้อมูล';

  @override
  String get privacyDashboardDataDeletionSection => 'การลบข้อมูล';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'ใครดูโปรไฟล์ทั้งหมดของคุณได้บ้าง';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'เพื่อนและคอมมูนิตี้ทั้งหมด';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนและทุกคนในคอมมูนิตี้ของคุณเห็น';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'เฉพาะเพื่อนและคอมมูนิตี้ขนาดเล็ก';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนและสมาชิกในคอมมูนิตี้ที่มีสมาชิก 200 คนหรือน้อยกว่าเห็น';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'เฉพาะเพื่อน';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนเห็นเท่านั้น';

  @override
  String get privacyDashboardFriendRequestsTitle => 'คำขอเป็นเพื่อน';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'ทุกคน';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'เพื่อนของเพื่อน';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'สมาชิกคอมมูนิตี้';

  @override
  String get privacyDashboardDirectMessagesTitle => 'ข้อความส่วนตัว';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคอมมูนิตี้';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'อนุญาตข้อความส่วนตัวจากบอทของคอมมูนิตี้';

  @override
  String get privacyDashboardIncomingCallsTitle => 'สายเรียกเข้า';

  @override
  String get privacyDashboardAllowedCallers => 'ผู้ที่โทรหาคุณได้';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'บล็อกสายเรียกเข้าทั้งหมด';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'อนุญาตให้เฉพาะเพื่อนโทรหาคุณเท่านั้น (แนะนำ)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'อนุญาตให้เพื่อนและกลุ่มเพิ่มเติมที่คุณเลือก';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'อนุญาตให้ทุกคนโทรหาคุณได้ แม้แต่คนแปลกหน้า';

  @override
  String get privacyDashboardAdditionalGroups => 'กลุ่มเพิ่มเติม';

  @override
  String get privacyDashboardRingBehavior => 'ลักษณะการโทร';

  @override
  String get privacyDashboardSilentCalls => 'ปิดเสียงสายเรียกเข้าจากทุกคน';

  @override
  String get privacyDashboardGroupDmTitle => 'ใครเพิ่มคุณเข้ากลุ่มได้บ้าง';

  @override
  String get privacyDashboardAllowedInvites => 'ผู้ที่เชิญคุณได้';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'ห้ามใครเพิ่มคุณเข้ากลุ่มแชทโดยไม่ได้รับอนุญาต';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'อนุญาตให้เพื่อนเพิ่มคุณได้โดยไม่ต้องขอ (แนะนำ)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'อนุญาตให้เพื่อนและกลุ่มเพิ่มเติมเพิ่มคุณได้';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'อนุญาตให้ทุกคนเพิ่มคุณเข้ากลุ่มแชทได้โดยไม่ต้องขอ';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'กิจกรรมเสียงในส่วนกำลังใช้งานอยู่';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'แชร์กิจกรรมเสียงของคุณกับเพื่อน';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'แชร์กิจกรรมเสียงกับเพื่อนทั้งหมดหรือไม่';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'หยุดแชร์กิจกรรมเสียงกับเพื่อนทั้งหมดใช่หรือไม่';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'คุณกำลังจะเริ่มแชร์กิจกรรมเสียงของคุณกับเพื่อนทุกคนที่คุณมี รวมถึงเพื่อนในอนาคตด้วย ซึ่งจะส่งการอัปเดตถึงเพื่อนทุกคนและสามารถเปลี่ยนแปลงได้อีกครั้งใน 24 ชั่วโมง';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'คุณกำลังจะหยุดแชร์กิจกรรมเสียงของคุณกับเพื่อนทุกคน รวมถึงเพื่อนในอนาคตด้วย การดำเนินการนี้จะส่งการอัปเดตถึงเพื่อนทุกคน และจะสามารถเปลี่ยนแปลงได้อีกครั้งใน 24 ชั่วโมง';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'ใช่ แชร์กับเพื่อนทั้งหมด';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'ใช่ หยุดแชร์';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'จะใช้งานได้อีกครั้งใน $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'อัปเดตการแชร์กิจกรรมเสียงแล้ว';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'ไม่สามารถอัปเดตการแชร์กิจกรรมเสียงได้ในขณะนี้';

  @override
  String get privacyDashboardDataExportDesc =>
      'สร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ของข้อมูลบัญชีของคุณ รวมถึงข้อความและ URL ของไฟล์แนบ ผู้ใช้ส่วนใหญ่ต้องการทุกอย่าง แต่คุณสามารถจำกัดขอบเขตได้ด้านล่าง';

  @override
  String get privacyDashboardExportMyData => 'ส่งออกข้อมูลของฉัน';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'ลบข้อความที่คุณส่งในข้อความส่วนตัว แชทกลุ่ม และคอมมูนิตี้อย่างถาวร การดำเนินการนี้จะทำงานเบื้องหลัง และคุณจะได้รับข้อความส่วนตัวแจ้งเมื่อเสร็จสิ้น';

  @override
  String get privacyDashboardDeleteMyMessages => 'ลบข้อความของฉัน';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคอมมูนิตี้ไหม';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'บล็อกข้อความส่วนตัวจากสมาชิกคอมมูนิตี้ใช่หรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'อนุญาตให้บอทส่งข้อความส่วนตัวถึงคุณหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'บล็อกไม่ให้บอทส่งข้อความส่วนตัวถึงคุณใช่หรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'คุณต้องการอนุญาตให้สมาชิกในคอมมูนิตี้ที่คุณอยู่ส่งข้อความส่วนตัวถึงคุณด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'คุณต้องการบล็อกข้อความส่วนตัวจากสมาชิกในคอมมูนิตี้ที่คุณอยู่ด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'คุณต้องการอนุญาตให้บอทจากคอมมูนิตี้ที่คุณอยู่ส่งข้อความส่วนตัวถึงคุณด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'คุณต้องการบล็อกบอทจากชุมชนที่คุณเป็นสมาชิกอยู่ด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'คุณสามารถเปลี่ยนการตั้งค่านี้ต่อชุมชนได้โดยการกดที่ชื่อชุมชนค้างไว้แล้วเลือก การตั้งค่าความเป็นส่วนตัว';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'อนุญาตสำหรับทุกคอมมูนิตี้';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'บล็อกสำหรับทุกคอมมูนิตี้';

  @override
  String get privacyDashboardDmConfirmSkip => 'ข้ามขั้นตอนนี้';

  @override
  String get privacyDashboardDataRequestGoBack => 'ย้อนกลับ';

  @override
  String get privacyDashboardDataRequestExportTitle => 'ส่งออกข้อมูลของฉัน';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'ลบข้อความของฉัน';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'เราจะดำเนินการโดยเร็วที่สุด คุณจะได้รับอีเมลเมื่อไฟล์เก็บถาวรของคุณพร้อมใช้งาน';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'เราจะดำเนินการให้เร็วที่สุด คุณจะได้รับข้อความส่วนตัวจากเราเมื่อดำเนินการเสร็จสิ้น';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'สิ่งที่ต้องการรวม';

  @override
  String get privacyDashboardDataRequestExportEverything => 'ทุกอย่าง';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'ส่งออกข้อความทั้งหมดที่คุณเคยส่ง รวมถึงการตั้งค่าบัญชี การเป็นสมาชิก และข้อมูลเมตาของคุณทั้งหมด';

  @override
  String get privacyDashboardDataRequestExportCustom => 'เลือกเอง';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'เลือกประเภทการสนทนา คอมมูนิตี้ และช่วงเวลาที่จะรวมไว้ในไฟล์เก็บถาวร';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'เลือกสิ่งที่ต้องการรวม';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'เลือกประเภทการสนทนาที่ต้องการล้างข้อมูล';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'เฉพาะที่ที่ฉันเข้าถึงไม่ได้แล้ว';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'ลบเฉพาะข้อความจากคอมมูนิตี้และแชทกลุ่มที่คุณออกมาแล้วหรือถูกนำออกแล้ว';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'การสนทนาใดบ้าง';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'เลือกประเภทการสนทนาที่คุณต้องการรวม';

  @override
  String get privacyDashboardDataRequestKindDms => 'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'ข้อความส่วนตัวที่ปิดไปแล้ว';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'แชทกลุ่ม';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'คอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'คอมมูนิตี้ใดบ้าง';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'ตัวกรองคอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'รวมทั้งหมด ยกเว้นที่เลือก';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'เฉพาะที่เลือกไว้';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'ขณะนี้คุณยังไม่ได้อยู่ในคอมมูนิตี้ใดๆ';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestDateMode => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestAllTime => 'ทุกช่วงเวลา';

  @override
  String get privacyDashboardDataRequestCustomRange => 'กำหนดช่วงเอง';

  @override
  String get privacyDashboardDataRequestStartDate => 'วันที่เริ่มต้น';

  @override
  String get privacyDashboardDataRequestEndDate => 'วันที่สิ้นสุด';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'เว้นช่องใดช่องหนึ่งว่างไว้ เพื่อไม่กำหนดขอบเขตของช่วงเวลาด้านนั้น';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'เลือกประเภทการสนทนาที่จะรวมอย่างน้อยหนึ่งประเภท';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'วันที่เริ่มต้นต้องเร็วกว่าวันที่สิ้นสุด';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'ตรวจสอบและยืนยัน';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'เราจะสร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ของทุกข้อความที่คุณเคยส่ง และจะส่งอีเมลแจ้งให้คุณทราบเมื่อไฟล์พร้อมใช้งาน ลิงก์ดาวน์โหลดในอีเมลนั้นจะหมดอายุใน 7 วัน';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'เราจะสร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ซึ่งตรงกับตัวกรองด้านล่าง และจะส่งอีเมลแจ้งให้คุณทราบเมื่อไฟล์พร้อมใช้งาน ลิงก์ดาวน์โหลดในอีเมลจะหมดอายุหลังจาก 7 วัน';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'ลบข้อความที่ตรงกับตัวกรองด้านล่างอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'เมื่อเริ่มแล้วจะไม่สามารถกู้คืนได้ เราจะส่งข้อความส่วนตัวถึงคุณเมื่อดำเนินการเสร็จสิ้น';

  @override
  String get privacyDashboardDataRequestRequestExport => 'ขอส่งออกข้อมูล';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'ลบข้อความ';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'ขอบเขต';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'การสนทนา';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'คอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'ไม่มี';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'ตั้งแต่ $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'จนถึง $end';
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
      other: '$count ชุมชน',
      one: '$count ชุมชน',
    );
    return 'ทั้งหมด ยกเว้น $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชุมชน',
      one: '$count ชุมชน',
    );
    return 'เพียง $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'ข้อความส่วนตัวที่ปิดไปแล้ว';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'ข้อความส่วนตัว (ทั้งที่เปิดและปิด)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'แชทกลุ่ม';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'คอมมูนิตี้';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'และ $minutes นาที',
      one: 'และ $minutes นาที',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
      one: '$seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'ไม่สามารถโหลดการตั้งค่าความเป็นส่วนตัวได้';

  @override
  String get privacyDashboardRetry => 'ลองอีกครั้ง';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'ไม่สามารถบันทึกการตั้งค่าเนื้อหาที่ละเอียดอ่อนได้';

  @override
  String get privacyDashboardDataRequestFailed =>
      'ไม่สามารถดำเนินการตามคำขอได้สำเร็จ';

  @override
  String get chatMessageDeleteFailed => 'ล้มเหลวในการลบข้อความ';

  @override
  String get chatMessageAddReaction => 'เพิ่มรีแอ็กชัน';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'แตะสองครั้งที่ข้อความเพื่อ';

  @override
  String get doubleTapEditHint => 'แตะสองครั้งที่ข้อความของคุณเพื่อแก้ไข';

  @override
  String get doubleTapReactionEdit => 'แก้ไข';

  @override
  String get doubleTapReactionEditTitle => 'แก้ไขค่าเริ่มต้น';

  @override
  String get doubleTapReactionEditSubtitle => 'เลือกอิโมจิแตะสองครั้ง';

  @override
  String get messagesMediaGesturesSectionTitle => 'ท่าทาง';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'กำหนดการแตะสองครั้งและการปัดบนข้อความ';

  @override
  String get messagesMediaGesturesReactionLabel => 'อิโมจิรีแอ็กชัน';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'ใช้เมื่อตั้งค่าการแตะสองครั้งให้เพิ่มรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'การทำงานเมื่อแตะสองครั้ง';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'เพิ่มรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'เพิ่มอิโมจิแตะสองครั้งเริ่มต้นของคุณเป็นรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'แก้ไขข้อความ';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'เปิดตัวแก้ไขบนข้อความที่คุณส่ง ข้อความอื่นจะไม่ได้รับผลกระทบ';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'ไม่ทำอะไร';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'ปิดใช้งานการแตะสองครั้ง';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => 'ปัดจากขวาไปซ้าย';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'ปัดเพื่อตอบกลับ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'ปัดข้อความเพื่อตอบกลับ และกดค้างเพื่อแก้ไขข้อความของคุณ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'แสดงรายละเอียดช่อง';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'ปัดข้อความหรือแตะส่วนหัวของช่องเพื่อเปิดรายละเอียดช่องในแผงด้านข้าง';

  @override
  String get chatMessageEdit => 'แก้ไขข้อความ';

  @override
  String get chatMessageReply => 'ตอบกลับ';

  @override
  String get notificationReplyPlaceholder => 'ข้อความ';

  @override
  String get notificationReplyFailed => 'ส่งข้อความตอบกลับไม่ได้';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'ข้อความ';

  @override
  String get notificationChannelDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get notificationChannelForumPosts => 'โพสต์ใหม่ในฟอรัม';

  @override
  String get notificationChannelMessagesSilent => 'ข้อความแบบไม่มีเสียง';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'ข้อความส่วนตัวแบบไม่มีเสียง';

  @override
  String get notificationChannelDescription => 'ข้อความและการแจ้งเตือน';

  @override
  String get notificationNewMessageFallback => 'ข้อความใหม่';

  @override
  String get notificationLocalUserName => 'ฉัน';

  @override
  String get notificationGroupDmTitle => 'DM กลุ่ม';

  @override
  String get notificationUnknownSender => 'ไม่ทราบ';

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
  String get chatMessageForward => 'ส่งต่อ';

  @override
  String get forwardMessageTitle => 'ส่งต่อข้อความ';

  @override
  String get forwardSearchHint => 'ค้นหาแชทหรือ DM';

  @override
  String get forwardDirectMessagesSection => 'ข้อความส่วนตัว';

  @override
  String get forwardCommentHint => 'เพิ่มความคิดเห็น (ไม่บังคับ)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'ส่ง ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'ไม่พบช่อง';

  @override
  String get forwardSuccessToast => 'ส่งต่อข้อความแล้ว';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'ไม่สามารถแสดงความคิดเห็นได้เนื่องจากช่องที่เลือกเปิดใช้งานโหมดหน่วงเวลา';

  @override
  String get forwardSendSlowmodeBlocked =>
      'กำลังรอให้โหมดจำกัดเวลาในช่องที่เลือกอย่างน้อยหนึ่งช่องสิ้นสุด';

  @override
  String get slowmodeRateLimitedTitle => 'โหมดจำกัดเวลาทำงานอยู่';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'โหมดหน่วงเวลาเปิดอยู่ — รออีก $duration ก่อนส่งข้อความถัดไป';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'การอัปโหลดโดยตรงถูกปิดใช้งานในช่วงโหมดหน่วงเวลา';

  @override
  String get shareMediaTitle => 'แชร์ไปยัง';

  @override
  String get shareMediaMessageHint => 'เพิ่มข้อความเสริม…';

  @override
  String get shareMediaSendButton => 'ส่ง';

  @override
  String get shareMediaSuccessToast => 'แชร์สื่อแล้ว';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'แชร์ไปยังปลายทาง $count รายการ';
  }

  @override
  String get shareMediaFailedToast => 'แชร์สื่อไม่สำเร็จ';

  @override
  String get forwardDestinationNoSendPermission =>
      'คุณไม่สามารถส่งข้อความที่นี่ได้';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'คุณไม่สามารถฝังลิงก์ที่นี่ได้';

  @override
  String get forwardDestinationNoAttachPermission =>
      'คุณไม่สามารถแนบไฟล์ที่นี่ได้';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'การส่งข้อความในคอมมูนิตี้นี้ถูกปิดอยู่';

  @override
  String get forwardDestinationTimedOut => 'คุณถูกจำกัดการสื่อสารในชุมชนนี้';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'โหมดหน่วงเวลา - รอ $remaining';
  }

  @override
  String get chatMessageCopyText => 'คัดลอกข้อความ';

  @override
  String get chatMessageCopyEmbedText => 'คัดลอกข้อความที่ฝัง';

  @override
  String get chatMessageTranslate => 'แปลภาษา';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'แปลจาก $language';
  }

  @override
  String get chatMessageSeeOriginal => 'ดูต้นฉบับ';

  @override
  String get chatMessageSeeTranslation => 'ดูการแปล';

  @override
  String get chatMessageTranslating => 'กำลังแปล…';

  @override
  String get chatMessageTranslateFailed => 'แปลข้อความนี้ไม่ได้';

  @override
  String get chatMessageTranslateUnavailable =>
      'การแปลไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get chatMessageSpeak => 'อ่านข้อความออกเสียง';

  @override
  String get chatMessageStopSpeaking => 'หยุดพูด';

  @override
  String get chatMessagePin => 'ปักหมุดข้อความ';

  @override
  String get chatMessageUnpin => 'เลิกปักหมุดข้อความ';

  @override
  String get chatMessageUnpinIt => 'เลิกปักหมุด';

  @override
  String get chatMessageBookmark => 'บุ๊กมาร์กข้อความ';

  @override
  String get chatMessageRemoveBookmark => 'ลบบุ๊กมาร์ก';

  @override
  String get chatMessageMarkAsUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String get chatMessageCopyMessageLink => 'คัดลอกลิงก์ข้อความ';

  @override
  String get chatMessageOpenLink => 'เปิดลิงก์';

  @override
  String get chatMessageCopyLink => 'คัดลอกลิงก์';

  @override
  String get chatMessageCopyMessageId => 'คัดลอก ID ข้อความ';

  @override
  String get chatMessageViewReactions => 'ดูรีแอ็กชัน';

  @override
  String get chatMessageRemoveAllReactions => 'ลบรีแอ็กชันทั้งหมด';

  @override
  String get chatMessageDebug => 'ดีบักข้อความ';

  @override
  String get messageAlertNote => 'โน้ต';

  @override
  String get messageAlertTip => 'เคล็ดลับ';

  @override
  String get messageAlertImportant => 'สำคัญ';

  @override
  String get messageAlertWarning => 'คำเตือน';

  @override
  String get messageAlertCaution => 'ข้อควรระวัง';

  @override
  String get chatMessageDebugSheetTitle => 'ดีบักข้อความ';

  @override
  String get chatMessageDebugCopyJson => 'คัดลอก JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'คัดลอก JSON ข้อความไปยังคลิปบอร์ดแล้ว';

  @override
  String get chatReactionsSheetTitle => 'รีแอ็กชัน';

  @override
  String get chatReactionsSheetEmpty => 'ยังไม่มีใครใช้รีแอ็กชันนี้';

  @override
  String get chatReactionAddFailed => 'ไม่สามารถเพิ่มอิโมจิได้';

  @override
  String get chatReactionRemoveFailed => 'ไม่สามารถลบอิโมจิได้';

  @override
  String get chatMessageReport => 'รายงานข้อความ';

  @override
  String get reportFlowTitleMessage => 'รายงานข้อความ';

  @override
  String get reportFlowTitleUserProfile => 'รายงานโปรไฟล์';

  @override
  String get reportFlowTitleCommunity => 'รายงานคอมมูนิตี้';

  @override
  String get reportFlowSummaryTitle => 'ตรวจสอบรายงานของคุณ';

  @override
  String get reportFlowSummarySubtitle => 'ตรวจสอบให้แน่ใจว่าถูกต้องก่อนส่ง';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'รายงานเฉพาะสิ่งที่คุณเชื่อด้วยความสุจริตใจว่าละเมิดกฎ การใช้รายงานในทางที่ผิดขัดต่อ$guidelinesของเรา';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'หลักเกณฑ์คอมมูนิตี้';

  @override
  String get reportFlowDisclaimerNoLink =>
      'รายงานเฉพาะสิ่งที่คุณเชื่อด้วยความสุจริตใจว่าละเมิดกฎ และโปรดอย่าส่งรายงานเดียวกันซ้ำ';

  @override
  String get reportFlowSelectedMessage => 'ข้อความที่คุณกำลังรายงาน';

  @override
  String get reportFlowSelectedPerson => 'บุคคลที่คุณกำลังรายงาน';

  @override
  String get reportFlowSelectedCommunity => 'คอมมูนิตี้ที่คุณกำลังรายงาน';

  @override
  String get reportFlowReportCategory => 'คำตอบของคุณ';

  @override
  String get reportFlowSubmit => 'ส่งรายงาน';

  @override
  String get reportFlowBack => 'ย้อนกลับ';

  @override
  String get reportFlowNext => 'ถัดไป';

  @override
  String get reportFlowDone => 'เสร็จสิ้น';

  @override
  String get reportFlowThankYouTitle => 'ส่งรายงานแล้ว';

  @override
  String get reportFlowThankYouNoReportTitle => 'ขอบคุณที่แจ้งให้เราทราบ';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'ทีมความปลอดภัยของ $productName จะตรวจสอบรายงานของคุณ เราจะไม่เปิดเผยว่ารายงานนี้มาจากคุณ';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'ผู้ดูแลระบบของอินสแตนซ์นี้จะตรวจสอบรายงานของคุณ เราจะไม่เปิดเผยว่ารายงานนี้มาจากคุณ';

  @override
  String get reportFlowThankYouNoReportBody =>
      'ขอบคุณที่แจ้งให้เราทราบ เรื่องนี้เพียงอย่างเดียวยังไม่ถือว่าละเมิดกฎของเรา เราจึงไม่ได้ส่งรายงาน หากมุ่งเป้าไปที่ใครบางคนหรือใช้ถ้อยคำเหยียดหยาม โปรดรายงานอีกครั้งและเลือก “เนื้อหาที่ล่วงละเมิดหรือเป็นอันตราย”';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'ขอบคุณที่แจ้งให้เราทราบ เรื่องนี้เพียงอย่างเดียวยังไม่ถือว่าละเมิดกฎของเรา เราจึงไม่ได้ส่งรายงาน';

  @override
  String get reportFlowMoreYouCanDo => 'ตัวเลือกของคุณ';

  @override
  String reportFlowBlockName(String name) {
    return 'บล็อก $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'ซ่อนข้อความของพวกเขาและหยุดไม่ให้ส่งข้อความถึงคุณ';

  @override
  String get reportFlowBlockButton => 'บล็อก';

  @override
  String get reportFlowBlockedButton => 'ถูกบล็อก';

  @override
  String get reportFlowUrgentBanner =>
      'หากมีใครกำลังตกอยู่ในอันตรายเฉพาะหน้า โปรดติดต่อหน่วยบริการฉุกเฉินในพื้นที่ก่อน';

  @override
  String get reportFlowLoadFailed => 'ไม่สามารถโหลดแบบฟอร์มรายงานได้';

  @override
  String get reportFlowTryAgain => 'ลองอีกครั้ง';

  @override
  String get reportFlowOutdated =>
      'แบบฟอร์มรายงานมีการเปลี่ยนแปลง โปรดเริ่มใหม่';

  @override
  String get reportFlowAlreadyReported => 'คุณได้รายงานข้อความนี้ไปแล้ว';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'คุณได้รายงานโปรไฟล์นี้ไปแล้ววันนี้';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'คุณได้รายงานคอมมูนิตี้นี้ไปแล้ว';

  @override
  String get reportFlowRateLimited =>
      'คุณส่งรายงานเร็วเกินไป ลองอีกครั้งภายหลัง';

  @override
  String get reportFlowSubmitFailed => 'ส่งรายงานของคุณไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get reportFlowAccountSetupRequired =>
      'ยืนยันบัญชีและอีเมลของคุณเพื่อส่งรายงาน';

  @override
  String get chatMessageSuppressEmbeds => 'ไม่แสดงตัวอย่างลิงก์';

  @override
  String get chatMessageUnsuppressEmbeds => 'แสดงตัวอย่างลิงก์';

  @override
  String get chatMessageDelete => 'ลบข้อความ';

  @override
  String get chatMessageDeleteConfirmTitle => 'ลบข้อความ';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบข้อความนี้';

  @override
  String get chatMessageDeleteAttachment => 'ลบไฟล์แนบ';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบไฟล์แนบนี้';

  @override
  String get chatMessageEditAttachmentAltText => 'แก้ไขข้อความอธิบายรูปภาพ';

  @override
  String get chatMessageMore => 'เพิ่มเติม';

  @override
  String get chatEditingMessage => 'กำลังแก้ไขข้อความ';

  @override
  String get chatReplyOriginalDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String get chatReplyOriginalFailedToLoad => 'ไม่สามารถโหลดข้อความต้นฉบับได้';

  @override
  String get chatReplyAttachedMedia => 'ข้อความมีสื่อที่แนบมา';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้อความที่ถูกบล็อก $count รายการ',
      one: 'ข้อความที่ถูกบล็อก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความสแปมที่อาจเกิดขึ้น',
      one: 'ข้อความสแปมที่อาจเกิดขึ้น 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'ซ่อนการตอบกลับเนื่องจากคุณบล็อกผู้เขียนต้นฉบับ';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'ซ่อนการตอบกลับ เนื่องจากผู้เขียนต้นฉบับถูกระบุว่าเป็นผู้ส่งสแปม';

  @override
  String get devMarkAsSpamLocally => 'ทำเครื่องหมายว่าเป็นสแปมเฉพาะเครื่องนี้';

  @override
  String get devIgnoreSpamFlag => 'ไม่สนใจการแจ้งว่าเป็นสแปม';

  @override
  String get chatMessagesLoadError => 'ไม่สามารถโหลดข้อความได้';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'โหลดข้อความไม่สำเร็จ';

  @override
  String get chatReplyMentionOverrideTitle =>
      'ข้ามการตั้งค่าการกล่าวถึงหรือไม่';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname ต้องการให้กล่าวถึงเมื่อตอบกลับ จะส่งโดยไม่กล่าวถึงหรือไม่';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname ไม่ต้องการให้กล่าวถึงเมื่อตอบกลับ จะส่งโดยกล่าวถึงอยู่ดีหรือไม่';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'ไม่สนใจการตั้งค่า';

  @override
  String get chatReplyMentionDisableTooltip =>
      'คลิกเพื่อปิดการแจ้งเตือนผู้ใช้ที่คุณกำลังตอบกลับ';

  @override
  String get chatReplyMentionEnableTooltip =>
      'คลิกเพื่อเปิดการแจ้งเตือนผู้ใช้ที่คุณกำลังตอบกลับ';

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
  String get chatReplyMentionAccessibilityLabel => 'Mention ผู้ที่ตอบกลับ';

  @override
  String get chatReplyMentionOn => 'เปิด';

  @override
  String get chatReplyMentionOff => 'ปิด';

  @override
  String chatReplyingTo(String authorName) {
    return 'กำลังตอบกลับ $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'ส่งต่อจาก $source';
  }

  @override
  String get chatForwardedLabel => 'ส่งต่อแล้ว';

  @override
  String get chatForwardedFromLabel => 'ส่งต่อจาก';

  @override
  String get chatReplyCancel => 'ยกเลิกตอบกลับ';

  @override
  String get chatEditMessageHint => 'แก้ไขข้อความ';

  @override
  String get chatEditNoChanges => 'ไม่มีการเปลี่ยนแปลงที่ต้องบันทึก';

  @override
  String get chatEditFailed => 'อัปเดตข้อความของคุณไม่สำเร็จ';

  @override
  String get chatEditFailedEditAgain => 'แก้ไขอีกครั้ง';

  @override
  String get chatChannelNotReady =>
      'ช่องนี้ยังไม่พร้อม โปรดลองอีกครั้งในสักครู่';

  @override
  String get chatMessageEdited => '(แก้ไขแล้ว)';

  @override
  String get chatMessageSilent => 'นี่คือข้อความ @silent';

  @override
  String chatMessageTimestampToday(String time) {
    return 'วันนี้ เวลา $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'เมื่อวานนี้ เวลา $time';
  }

  @override
  String get mediaViewerImagePreview => 'ตัวอย่างรูปภาพ';

  @override
  String get mediaViewerClose => 'ปิดหน้าต่างดูมีเดีย';

  @override
  String get mediaViewerOpenInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get mediaViewerOptions => 'ตัวเลือกสื่อ';

  @override
  String get mediaViewerCopyLink => 'คัดลอกลิงก์';

  @override
  String get mediaViewerForward => 'ส่งต่อ';

  @override
  String get mediaViewerZoomIn => 'ซูมเข้า';

  @override
  String get mediaViewerZoomOut => 'ซูมออก';

  @override
  String get mediaViewerPreviousAttachment => 'ไฟล์แนบก่อนหน้า';

  @override
  String get mediaViewerNextAttachment => 'ไฟล์แนบถัดไป';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'ไฟล์แนบ $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'ปิด';

  @override
  String get videoPlayerPlay => 'เล่น';

  @override
  String get videoPlayerPause => 'หยุดชั่วคราว';

  @override
  String get videoPlayerVolume => 'ระดับเสียง';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'ความเร็วในการเล่น ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'เต็มหน้าจอ';

  @override
  String get chatAttachmentVideoToggleControls => 'สลับการควบคุมวิดีโอ';

  @override
  String get chatAttachmentVideoMute => 'ปิดเสียงวิดีโอ';

  @override
  String get chatAttachmentVideoUnmute => 'เปิดเสียงวิดีโอ';

  @override
  String get chatAttachmentVideoPlay => 'เล่นวิดีโอ';

  @override
  String get chatAttachmentVideoPause => 'หยุดวิดีโอชั่วคราว';

  @override
  String get chatAttachmentVideoProgress => 'ความคืบหน้าของวิดีโอ';

  @override
  String get chatVideoPlaybackFailed => 'ไม่สามารถเล่นวิดีโอนี้ได้';

  @override
  String get chatImageCouldNotLoad => 'ไม่สามารถโหลดรูปภาพนี้ได้';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'แจ้งเตือนผู้ใช้ที่มีบทบาทนี้และมีสิทธิ์เข้าถึงช่องนี้';

  @override
  String get composerAutocompleteSuggestions => 'คำแนะนำ';

  @override
  String get composerAutocompleteCommandsHeading => 'คำสั่ง';

  @override
  String get composerAutocompleteChoicesHeading => 'ตัวเลือก';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'อาร์กิวเมนต์เสริม';

  @override
  String get composerAutocompleteStickersHeading => 'สติกเกอร์';

  @override
  String get composerAutocompleteEmojisHeading => 'อิโมจิ';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'ไม่พบ GIF';

  @override
  String get composerCommandShrugDescription =>
      'เพิ่ม ¯\\_(ツ)_/¯ ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandTableflipDescription =>
      'เพิ่ม (╯°□°)╯︵ ┻━┻ ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandUnflipDescription =>
      'เพิ่ม ┬─┬ ノ( ゜-゜ノ) ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandMeDescription =>
      'ส่งข้อความแบบบรรยายการกระทำ (แสดงเป็นตัวเอียง)';

  @override
  String get composerCommandSpoilerDescription =>
      'ส่งข้อความสปอยล์ (จะซ่อนข้อความไว้)';

  @override
  String get composerCommandTtsDescription => 'ส่งข้อความแบบอ่านออกเสียง';

  @override
  String get composerCommandNickDescription =>
      'เปลี่ยนชื่อเล่นของคุณในคอมมูนิตี้นี้';

  @override
  String get composerCommandKickDescription => 'เตะสมาชิกออกจากคอมมูนิตี้นี้';

  @override
  String get composerCommandBanDescription => 'แบนสมาชิกออกจากคอมมูนิตี้นี้';

  @override
  String get composerCommandMsgDescription => 'ส่งข้อความส่วนตัวถึงผู้ใช้';

  @override
  String get composerCommandSavedDescription => 'ส่งรายการสื่อที่บันทึกไว้';

  @override
  String get composerCommandStickerDescription => 'ส่งสติกเกอร์';

  @override
  String get composerCommandGifDescription => 'ค้นหาและส่ง GIF';

  @override
  String get composerCommandMemberOption => 'สมาชิกที่จะดำเนินการ';

  @override
  String get composerCommandReasonOption => 'เหตุผล (ไม่บังคับ)';

  @override
  String get composerCommandMessageOption => 'ข้อความที่จะส่ง';

  @override
  String get composerCommandQueryOption => 'สิ่งที่ต้องการค้นหา';

  @override
  String get composerCommandNicknameOption =>
      'ชื่อเล่นใหม่ของคุณ หรือเว้นว่างไว้เพื่อรีเซ็ต';

  @override
  String get composerCommandDeleteMessagesOption =>
      'จะลบประวัติข้อความล่าสุดของสมาชิกจำนวนเท่าใด';

  @override
  String get composerCommandDeleteMessagesNone => 'ไม่ลบข้อความใดๆ';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '$count วันที่ผ่านมา';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get composerCommandOptionRequired => 'ตัวเลือกนี้จำเป็น โปรดระบุค่า';

  @override
  String get composerCommandClear => 'ล้างคำสั่ง';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'คุณเปลี่ยนชื่อเล่นในคอมมูนิตี้นี้จาก **$previousNickname** เป็น **$newNickname**';
  }

  @override
  String get composerCommandUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String composerCommandMsgFailed(String username) {
    return 'ส่งข้อความถึง **$username** ไม่สำเร็จ พวกเขาอาจปิดใช้งานข้อความส่วนตัว หรือคุณอาจถูกบล็อก';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count เพิ่มเติม';
  }

  @override
  String get addGuildModalTitle => 'เพิ่มคอมมูนิตี้';

  @override
  String get addGuildModalLandingDescription =>
      'สร้างคอมมูนิตี้ใหม่หรือเข้าร่วมคอมมูนิตี้ที่มีอยู่';

  @override
  String get addGuildCreateCommunity => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildImportDiscordTemplate => 'นำเข้าเทมเพลต Discord';

  @override
  String get addGuildJoinTitle => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildJoinDescription => 'ป้อนลิงก์เชิญเพื่อเข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildInviteLinkLabel => 'ลิงก์เชิญ';

  @override
  String get addGuildJoinSubmit => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildInviteInvalid => 'คำเชิญนี้ไม่ถูกต้องหรือไม่ถูกต้องแล้ว';

  @override
  String get addGuildCreateTitle => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildCreateDescription =>
      'สร้างคอมมูนิตี้ให้คุณและเพื่อนๆ ได้แชทกัน';

  @override
  String get addGuildCreateNameLabel => 'ชื่อคอมมูนิตี้';

  @override
  String get addGuildCreateSubmit => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildCreateFailed => 'ไม่สามารถสร้างชุมชนได้ โปรดลองอีกครั้ง';

  @override
  String get addGuildCreateClaimTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get addGuildCreateClaimDescription =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะสร้างคอมมูนิตี้ได้';

  @override
  String get addGuildCreateVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get addGuildCreateVerifyDescription =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะสร้างคอมมูนิตี้ได้';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหวเมื่อสร้างคอมมูนิตี้ใหม่ ใช้ภาพนิ่งแทน';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'การสร้างคอมมูนิตี้แสดงว่าคุณตกลงที่จะปฏิบัติตามและยึดถือ ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'แนวทางปฏิบัติของชุมชน $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'อินสแตนซ์นี้มีชุมชนเดียว จึงไม่สามารถสร้างชุมชนเพิ่มเติมได้';

  @override
  String get addGuildCreateChangeIcon => 'เปลี่ยนไอคอน';

  @override
  String get addGuildCreateIconLabel => 'ไอคอนคอมมูนิตี้';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG ขนาดสูงสุด 10MB แนะนำ: 512×512px';

  @override
  String get addGuildImportDescription =>
      'วาง URL เทมเพลต Discord เพื่อนำเข้าโครงสร้างไปยังชุมชนใหม่';

  @override
  String get addGuildImportUrlLabel => 'URL เทมเพลต';

  @override
  String get addGuildImportUrlInvalid =>
      'กรุณากรอก URL หรือโค้ดเทมเพลต Discord ที่ถูกต้อง';

  @override
  String get addGuildImportFetchFailed =>
      'ไม่สามารถดึงเทมเพลตชุมชนได้ เทมเพลตอาจไม่มีอยู่ หรือบริการภายนอกไม่พร้อมใช้งาน';

  @override
  String get addGuildImportInvalidResponse =>
      'นี่ไม่ใช่เทมเพลตการตอบกลับที่ถูกต้อง';

  @override
  String get addGuildImportTemplateLabel => 'เทมเพลต';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return 'ข้อความ $textChannelCount ช่อง, เสียง $voiceChannelCount ช่อง, $categoryCount หมวดหมู่, $roleCount บทบาท';
  }

  @override
  String get addGuildImportRemoveIcon => 'ลบไอคอน';

  @override
  String get addGuildImportTemplateInvalid =>
      'ข้อมูลเทมเพลตชุมชนไม่ถูกต้องหรือไม่สมบูรณ์';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'ลบรีแอ็กชันทั้งหมด';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบอิโมจิทั้งหมดออกจากข้อความนี้';

  @override
  String get chatMessagePinConfirm => 'ปักหมุด';

  @override
  String get chatMessagePinConfirmDescription =>
      'ปักหมุดข้อความนี้ในช่องเพื่อให้ทุกคนเห็น';

  @override
  String get chatMessageUnpinConfirmTitle => 'เลิกปักหมุดข้อความ';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'ส่งรายการปักหมุดนี้ย้อนเวลากลับไปไหม';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username ปักหมุด $messageLink ไว้ในช่องนี้ ดู $allPinsLink';
  }

  @override
  String get systemPinMessageMessageLink => 'ข้อความ';

  @override
  String get systemPinMessageAllPinsLink => 'ข้อความที่ปักหมุดทั้งหมด';

  @override
  String get channelPinsEmptyTitle => 'ไม่มีข้อความปักหมุด';

  @override
  String get channelPinsEmptyDescription => 'ข้อความที่ปักหมุดจะแสดงที่นี่';

  @override
  String get channelDetailsFallbackTitle => 'รายละเอียด';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'กลุ่ม DM · สมาชิก $count คน';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'ปิดการสนทนากับ $name หรือไม่?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'ออกจาก $name ไหม';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'การตั้งค่าช่อง';

  @override
  String get channelDetailsGroupSettingsTitle => 'ตั้งค่ากลุ่ม';

  @override
  String get channelDetailsDmSettingsTitle => 'การตั้งค่าข้อความส่วนตัว';

  @override
  String get channelDetailsInvitePeople => 'เชิญผู้คน';

  @override
  String get channelDetailsCopyLink => 'คัดลอกลิงก์';

  @override
  String get channelMenuCopyChannelLink => 'คัดลอกลิงก์ช่อง';

  @override
  String get channelMenuCopyRedirectLink => 'คัดลอกลิงก์เปลี่ยนเส้นทาง';

  @override
  String get channelDetailsAddFriendsToGroup => 'เพิ่มเพื่อนเข้ากลุ่ม';

  @override
  String get channelDetailsGroupInvites => 'คำเชิญกลุ่ม';

  @override
  String get channelDetailsEditChannel => 'แก้ไขช่อง';

  @override
  String get channelDetailsDeleteChannel => 'ลบช่อง';

  @override
  String get channelSettingsEditCategory => 'แก้ไขหมวดหมู่';

  @override
  String get channelSettingsTabOverview => 'ภาพรวม';

  @override
  String get channelSettingsTabPermissions => 'สิทธิ์';

  @override
  String get channelSettingsTabInvites => 'คำเชิญ';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'ลบช่อง';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $channelName นี้? การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $categoryName การดำเนินการนี้จะไม่สามารถย้อนกลับได้';
  }

  @override
  String get channelSettingsDeleteCategory => 'ลบหมวดหมู่';

  @override
  String get channelSettingsChannelUpdated => 'อัปเดตช่องแล้ว';

  @override
  String get channelSettingsChannelName => 'ชื่อช่อง';

  @override
  String get channelSettingsCategoryName => 'ชื่อหมวดหมู่';

  @override
  String get channelSettingsMyCategory => 'หมวดหมู่ของฉัน';

  @override
  String get categoryExpandCategory => 'ขยายหมวดหมู่';

  @override
  String get categoryCollapseCategory => 'ยุบหมวดหมู่';

  @override
  String get categoryExpandAllCategories => 'ขยายหมวดหมู่ทั้งหมด';

  @override
  String get categoryCollapseAllCategories => 'ยุบหมวดหมู่ทั้งหมด';

  @override
  String get categoryMuteCategory => 'ปิดเสียงหมวดหมู่นี้';

  @override
  String get categoryUnmuteCategory => 'เลิกปิดเสียงหมวดหมู่';

  @override
  String get categoryCopyCategoryId => 'คัดลอก ID หมวดหมู่';

  @override
  String get categoryIdCopied => 'คัดลอก ID หมวดหมู่แล้ว';

  @override
  String get channelSettingsChannelNamePlaceholder => 'ทั่วไป';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'หัวข้อ';

  @override
  String get channelSettingsTopicPlaceholder => 'เพิ่มหัวข้อในช่องนี้';

  @override
  String get channelSettingsInsertEmoji => 'แทรกอิโมจิ';

  @override
  String get channelSettingsTopicTooLongTitle => 'หัวข้อช่องยาวเกินไป';

  @override
  String get channelSettingsTopicTooLongMessage => 'ย่อหัวข้อแล้วลองอีกครั้ง';

  @override
  String get channelSettingsSlowmode => 'โหมดจำกัดเวลา';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'รอระหว่างข้อความ \"$bypassSlowmodePermissionLabel\" สามารถข้ามได้';
  }

  @override
  String get channelSettingsSlowmodeOff => 'ปิด';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds วินาที';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute นาที';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour ชั่วโมง';
  }

  @override
  String get channelSettingsVoiceQuality => 'คุณภาพเสียง';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'บิตเรตที่สูงขึ้น = คุณภาพดีขึ้นและใช้แบนด์วิธมากขึ้น';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'จำกัดจำนวนผู้เข้าร่วม';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'จำนวนสมาชิกสูงสุดที่เข้าร่วมได้พร้อมกัน 0 หมายถึงไม่จำกัด';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผู้เข้าร่วม',
      one: '1 ผู้เข้าร่วม',
      zero: '∞ ไม่จำกัด',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'ขีดจำกัดการเชื่อมต่อ';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'จำนวนการเชื่อมต่อสูงสุดที่สมาชิกหนึ่งคนสามารถใช้งานได้ในช่องนี้';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การเชื่อมต่อ',
      one: '1 การเชื่อมต่อ',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'ภูมิภาคเสียง';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'เลือกภูมิภาคเสียงสำหรับช่องนี้ ภูมิภาคอัตโนมัติจะใช้ภูมิภาคที่ใกล้ที่สุด';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'อัตโนมัติ';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'ไม่สามารถโหลดภูมิภาคเสียงได้';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'เปลี่ยนการตั้งค่าระดับ $scopeLevel สำหรับช่องนี้ เนื้อหาสำหรับผู้ใหญ่จะแสดงหลังประตูทางเข้า';
  }

  @override
  String get channelSettingsMatureContentInherit => 'สืบทอด';

  @override
  String get channelSettingsMatureContentOn => 'เปิด';

  @override
  String get channelSettingsMatureContentOff => 'ปิด';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'ตั้งค่าช่องนี้สำหรับเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'เปิดช่องทางนี้ให้แสดงเนื้อหาสำหรับผู้ใหญ่ได้';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'สืบทอดมาจาก $inheritedSourceLabel: เปิด';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'สืบทอดมาจาก $inheritedSourceLabel: ปิด';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'หมวดหมู่';

  @override
  String get channelSettingsMatureContentCommunityScope => 'คอมมูนิตี้';

  @override
  String get channelSettingsContentWarningToggle =>
      'แสดงคำเตือนเนื้อหาในช่องนี้';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'เปิดการแจ้งเตือนเพื่อขอความยินยอมก่อนเข้าสู่แชนเนลนี้';

  @override
  String get channelSettingsContentWarningText => 'ข้อความเตือนที่กำหนดเอง';

  @override
  String get channelSettingsContentWarningDefault => 'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get channelSettingsUnknownRole => 'บทบาทที่ไม่รู้จัก';

  @override
  String get channelSettingsUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'การตั้งค่าการเข้าถึง';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'แก้ไขสิทธิ์สำหรับ $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'กลับไปที่การตั้งค่าสิทธิ์';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'ตั้งค่าการเข้าถึงพื้นฐานสำหรับช่องนี้';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'กำหนดการตั้งค่าเฉพาะสำหรับบทบาทนี้';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'กำหนดการตั้งค่าเฉพาะสำหรับสมาชิกนี้';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'ค้นหาสิทธิ์…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'อัปเดตการเข้าถึงช่องแล้ว';

  @override
  String get channelSettingsPermissionsTitle => 'การควบคุมการเข้าถึง';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'ช่องนี้ซิงค์กับหมวดหมู่หลัก ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'ช่องนี้ไม่ได้ซิงค์กับหมวดหมู่หลัก ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'ซิงค์กับหมวดหมู่';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'ช่องซิงค์กับหมวดหมู่หลักแล้ว';

  @override
  String get channelSettingsPermissionsAddOverride => 'เพิ่มการตั้งค่าเฉพาะ';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'ค้นหาบทบาทหรือสมาชิก…';

  @override
  String get channelSettingsDeleteInvite => 'ลบคำเชิญ';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'ลบคำเชิญนี้ใช่หรือไม่ การดำเนินการนี้จะยกเลิกไม่ได้';

  @override
  String get channelSettingsCopyInviteCode => 'คัดลอกรหัสเชิญ';

  @override
  String get channelSettingsCopyInviteUrl => 'คัดลอก URL คำเชิญ';

  @override
  String get channelSettingsWebhookCreated => 'สร้าง webhook แล้ว';

  @override
  String get channelSettingsWebhookCreateFailed => 'สร้าง webhook ไม่สำเร็จ';

  @override
  String get channelSettingsCreateWebhook => 'สร้าง webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'จัดการลิงก์เชิญสำหรับช่องนี้';

  @override
  String get channelSettingsInvitesCreate => 'สร้างคำเชิญ';

  @override
  String get channelSettingsInvitesEmpty => 'ไม่มีลิงก์เชิญ';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'ช่องนี้ยังไม่มีลิงก์เชิญ สร้างลิงก์เพื่อเชิญผู้คนมาที่ช่องนี้';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลดลิงก์เชิญสำหรับช่องนี้ ลองอีกครั้ง';

  @override
  String get channelSettingsWebhooksDescription =>
      'จัดการ webhook ขาเข้าที่สามารถโพสต์ข้อความในช่องนี้ได้';

  @override
  String get channelSettingsWebhooksEmpty => 'ไม่มี webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'ยังไม่มีการตั้งค่า webhook สำหรับช่องนี้ สร้าง webhook เพื่อให้แอปพลิเคชันภายนอกสามารถโพสต์ข้อความได้';

  @override
  String get channelSettingsWebhooksUnsupported => 'ช่องนี้ไม่รองรับ webhook';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อดูและแก้ไขเว็บฮุกสำหรับช่องนี้';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'โหลด webhook ไม่สำเร็จ';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลด webhook สำหรับช่องนี้ ลองอีกครั้ง';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'สร้างโดย $creator เมื่อ $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'รูปโปรไฟล์';

  @override
  String get channelSettingsWebhooksUploadImage => 'อัปโหลดรูปภาพ';

  @override
  String get channelSettingsWebhooksRemove => 'ลบ';

  @override
  String get channelSettingsWebhooksName => 'ชื่อ';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'ชื่อ webhook';

  @override
  String get channelSettingsWebhooksChannel => 'ช่อง';

  @override
  String get channelSettingsWebhooksUrl => 'URL ของ webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'คัดลอก URL ของ webhook';

  @override
  String get channelSettingsWebhooksDelete => 'ลบ webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'ไม่สามารถลบ webhook นี้ได้';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'ลบ webhook นี้หรือไม่? การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String get channelMenuOpenChat => 'เปิดแชท';

  @override
  String get channelMenuDuplicateChannel => 'ทำซ้ำช่อง';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'ช่องใหม่จะใช้สิทธิ์เดียวกับ $channelName';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'ช่องเสียงใหม่จะใช้สิทธิ์ จำนวนผู้ใช้สูงสุด และบิตเรตเดียวกับ $channelName';
  }

  @override
  String get channelMenuMoveToCategory => 'ย้ายไปยังหมวดหมู่';

  @override
  String get channelMenuNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get channelMoveCategoryFullTitle => 'หมวดหมู่เต็ม';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'หมวดหมู่นี้มีช่องครบตามจำนวนสูงสุดที่ $maxChannelsPerCategory ช่องแล้ว';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'รีเซ็ตสถานะข้อตกลงเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในช่องนี้ใช่หรือไม่';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'ข้อความทั้งหมดที่คุณเคยส่งในช่องนี้จะถูกลบอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'ลบข้อความของฉัน';

  @override
  String get channelMenuDeletedYourMessages => 'ลบข้อความของคุณแล้ว';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'ลบข้อความของคุณไม่ได้';

  @override
  String get channelDetailsSystemMessage => 'ข้อความระบบ';

  @override
  String get channelDetailsTextChannel => 'ช่องข้อความ';

  @override
  String get channelDetailsVoiceChannel => 'ช่องเสียง';

  @override
  String get channelDetailsCategory => 'หมวดหมู่';

  @override
  String get channelDetailsLinkChannel => 'ลิงก์ช่อง';

  @override
  String get channelDetailsGenericChannel => 'ช่อง';

  @override
  String get channelDetailsMutedConversation => 'ปิดเสียงการสนทนา';

  @override
  String get channelDetailsUnmutedConversation => 'ยกเลิกการปิดเสียงการสนทนา';

  @override
  String get channelDetailsMutedChannel => 'ปิดเสียงช่อง';

  @override
  String get channelDetailsUnmutedChannel => 'ยกเลิกการปิดเสียงช่อง';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'อัปเดตการตั้งค่าการแจ้งเตือนแล้ว';

  @override
  String get channelDetailsTabMembers => 'สมาชิก';

  @override
  String get channelDetailsTabPins => 'ข้อความปักหมุด';

  @override
  String get channelDetailsActionMute => 'ปิดเสียง';

  @override
  String get channelDetailsActionUnmute => 'ยกเลิกปิดเสียง';

  @override
  String get channelDetailsActionSearch => 'ค้นหา';

  @override
  String get channelDetailsActionMore => 'เพิ่มเติม';

  @override
  String get channelDetailsMembersEmptyTitle => 'ไม่มีสมาชิกให้แสดง';

  @override
  String get channelDetailsMembersEmptyBody =>
      'สมาชิกจะปรากฏที่นี่เมื่อข้อมูลชุมชนโหลดเสร็จแล้ว';

  @override
  String get memberListPermissionDeniedTitle =>
      'คุณไม่สามารถดูรายชื่อสมาชิกได้';

  @override
  String get memberListPermissionDeniedBody =>
      'คุณไม่สามารถดูสมาชิกของช่องนี้ในคอมมูนิตี้นี้ได้';

  @override
  String get memberListUnavailableTitle => 'ไม่สามารถดูรายชื่อสมาชิกได้';

  @override
  String get memberListUnavailableBody =>
      'ขณะนี้ยังไม่สามารถดูรายชื่อสมาชิกในคอมมูนิตี้นี้ได้';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'ไม่สามารถโหลดหมุดได้';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'สมาชิกที่มีสิทธิ์ \"ปักหมุดข้อความ\" สามารถปักหมุดข้อความเพื่อให้ทุกคนเห็นได้';

  @override
  String get channelDetailsPinsDmEndHint =>
      'คุณสามารถปักหมุดข้อความในบทสนทนานี้เพื่อให้ทุกคนเห็นได้';

  @override
  String get channelDetailsPinsEndReached => 'คุณดูจนหมดแล้ว';

  @override
  String get channelHeaderPinnedMessages => 'ข้อความปักหมุด';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'ข้อความปักหมุด, ที่ยังไม่ได้อ่าน';

  @override
  String get channelHeaderMemberList => 'รายชื่อสมาชิก';

  @override
  String get channelHeaderInbox => 'กล่องข้อความ';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'การตั้งค่าการแจ้งเตือน, ปิดเสียง';

  @override
  String get channelHeaderOpenDetails => 'เปิดรายละเอียดช่อง';

  @override
  String get channelDetailsSearchTitle => 'ค้นหา';

  @override
  String get channelDetailsSearchHint => 'ค้นหาข้อความ';

  @override
  String get channelDetailsSearchFilterFrom => 'จาก';

  @override
  String get channelDetailsSearchFilterHas => 'มี';

  @override
  String get channelDetailsSearchFilterIn => 'ใน';

  @override
  String get channelDetailsSearchFilterMentions => 'การกล่าวถึง';

  @override
  String get channelDetailsSearchFilterMore => 'เพิ่มเติม';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'ใช้งานอยู่';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count ช่อง';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count ผู้ใช้';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'ผู้ใช้';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'บอท';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'เว็บฮุก';

  @override
  String get channelDetailsSearchFilterByChannel => 'กรองตามช่อง';

  @override
  String get channelDetailsSearchChannelsHint => 'ค้นหาช่อง';

  @override
  String get channelDetailsSearchChannelsEmpty => 'ไม่พบช่อง';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'ปักหมุด';

  @override
  String get channelDetailsSearchPinnedTrue => 'ปักหมุดเท่านั้น';

  @override
  String get channelDetailsSearchPinnedFalse => 'ไม่รวมรายการปักหมุด';

  @override
  String get channelDetailsSearchClearFilter => 'ล้าง';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'ประเภทผู้เขียน';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'วันที่';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'โหมดวันที่';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'เลือกวันที่';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'ลิงก์โฮสต์';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'ชื่อไฟล์มีคำว่า';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'นามสกุลไฟล์';

  @override
  String get channelDetailsSearchContentPoll => 'โพล';

  @override
  String get channelDetailsSearchContentPollDescription => 'ข้อความที่มีโพล';

  @override
  String get channelDetailsSearchContentForward => 'ส่งต่อ';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'ข้อความที่ส่งต่อ';

  @override
  String get channelDetailsSearchFilterSort => 'จัดเรียง';

  @override
  String get channelHeaderSearchFiltersTitle => 'ตัวกรองการค้นหา';

  @override
  String get channelHeaderSearchRecentTitle => 'การค้นหาล่าสุด';

  @override
  String get channelHeaderSearchUsersTitle => 'ผู้ใช้';

  @override
  String get channelHeaderSearchChannelsTitle => 'ช่อง';

  @override
  String get channelHeaderSearchValuesTitle => 'ค่า';

  @override
  String get channelHeaderSearchDatesTitle => 'วันที่';

  @override
  String get channelHeaderSearchDefaultBadge => 'ค่าเริ่มต้น';

  @override
  String get channelHeaderSearchClearHistory => 'ล้าง';

  @override
  String get channelSearchRemoveRecent => 'ลบออกจากการค้นหาล่าสุด';

  @override
  String get channelSearchFiltersButton => 'ตัวกรอง';

  @override
  String get channelSearchFilterMenuTitle => 'กรองผลลัพธ์';

  @override
  String get channelSearchFilterFromLabel => 'จากบุคคลที่ระบุ';

  @override
  String get channelSearchFilterMentionsLabel => 'กล่าวถึงบุคคลที่ระบุ';

  @override
  String get channelSearchFilterHasLabel => 'มีลิงก์ ไฟล์ หรือเนื้อหาฝัง';

  @override
  String get channelSearchFilterInLabel => 'ในช่องที่ระบุ';

  @override
  String get channelSearchFilterDuringLabel => 'ส่งในวันที่ระบุ';

  @override
  String get channelSearchFilterBeforeLabel => 'ส่งก่อนวันที่ระบุ';

  @override
  String get channelSearchFilterAfterLabel => 'ส่งหลังวันที่ระบุ';

  @override
  String get channelSearchFilterPinnedLabel => 'ปักหมุดหรือไม่ได้ปักหมุด';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'ตามประเภทผู้เขียน';

  @override
  String get channelSearchDateToday => 'วันนี้';

  @override
  String get channelSearchDateYesterday => 'เมื่อวานนี้';

  @override
  String get channelSearchTabMessages => 'ข้อความ';

  @override
  String get channelSearchTabImages => 'รูปภาพ';

  @override
  String get channelSearchTabPins => 'ข้อความปักหมุด';

  @override
  String get channelSearchTabLinks => 'ลิงก์';

  @override
  String get channelSearchTabFiles => 'ไฟล์';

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
  String get channelHeaderSearchFilterDescFrom => 'ผู้ใช้';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ผู้ใช้';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'ลิงก์, ไฟล์แนบ, รูปภาพ, วิดีโอ, เสียง, ไฟล์, สติกเกอร์, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescOn => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescDuring => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescAfter => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescIn => 'ช่อง';

  @override
  String get channelHeaderSearchFilterDescPinned => 'จริงหรือไม่จริง';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'ผู้ใช้, บอท หรือเว็บฮุค';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'โฮสต์เนม เช่น example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'ส่วนหนึ่งของชื่อไฟล์แนบ';

  @override
  String get channelHeaderSearchFilterDescFileType => 'นามสกุลไฟล์ เช่น png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'เวลาที่โพสต์ หรือ ความเกี่ยวข้อง';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'จากน้อยไปมาก หรือ จากมากไปน้อย';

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
      other: '$countString ผลลัพธ์',
      one: '1 ผลลัพธ์',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'กรองตามผู้ใช้';

  @override
  String get channelDetailsSearchFilterByContent => 'กรองตามเนื้อหา';

  @override
  String get channelDetailsSearchSortBy => 'เรียงผลลัพธ์ตาม';

  @override
  String get channelDetailsSearchIn => 'ค้นหาใน';

  @override
  String get channelDetailsSearchEmptyTitle => 'ค้นหาในบทสนทนานี้';

  @override
  String get channelDetailsSearchEmptyBody =>
      'พิมพ์ข้อความ ผู้เขียน หรือตัวกรองเนื้อหาเพื่อค้นหาข้อความ';

  @override
  String get channelDetailsSearchIndexingTitle => 'กำลังจัดทำดัชนีข้อความ';

  @override
  String get channelDetailsSearchIndexingBody =>
      'ลองใหม่อีกครั้งในไม่ช้าเมื่อการค้นหาเสร็จสิ้นการจัดทำดัชนีขอบเขตนี้';

  @override
  String get channelDetailsSearchNoResultsTitle => 'ไม่พบผลลัพธ์';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'ลองใช้คำค้นหาหรือตัวกรองอื่น';

  @override
  String get channelDetailsMembersOnline => 'ออนไลน์';

  @override
  String get channelDetailsMembersOffline => 'ออฟไลน์';

  @override
  String get channelDetailsMemberYou => 'คุณ';

  @override
  String get channelDetailsSearchUsersHint => 'ค้นหาผู้ใช้';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'พิมพ์เพื่อค้นหาสมาชิก';

  @override
  String get channelDetailsSearchUsersEmpty => 'ไม่พบผู้ใช้';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'ไม่มีผู้ใช้ให้เลือก';

  @override
  String get channelDetailsDone => 'เสร็จสิ้น';

  @override
  String get channelDetailsHasFilterPrompt => 'แสดงข้อความที่มี:';

  @override
  String get channelDetailsRetry => 'ลองอีกครั้ง';

  @override
  String get channelDetailsPinnedMessageTitle => 'ข้อความปักหมุด';

  @override
  String get channelDetailsSearchResultTitle => 'ผลการค้นหา';

  @override
  String get channelDetailsJumpToMessage => 'ไปยังข้อความ';

  @override
  String get channelDetailsUnpinMessage => 'เลิกปักหมุดข้อความ';

  @override
  String get channelDetailsCopyMessageLink => 'คัดลอกลิงก์ข้อความ';

  @override
  String get channelDetailsCopyMessageId => 'คัดลอก ID ข้อความ';

  @override
  String get channelDetailsMessageUnpinned => 'เลิกปักหมุดข้อความแล้ว';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'คอมมูนิตี้ปัจจุบัน';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'ข้อความส่วนตัวปัจจุบัน';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'ทุกคอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'เฉพาะข้อความส่วนตัว';

  @override
  String get channelDetailsSearchScopeAllDms => 'ข้อความส่วนตัวทั้งหมด';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'เฉพาะข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get channelDetailsSearchScopeOpenDms => 'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'ข้อความส่วนตัวทั้งหมด + คอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'ข้อความส่วนตัวที่เปิดอยู่ + คอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'ค้นหาเฉพาะในคอมมูนิตี้ปัจจุบัน';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'ค้นหาเฉพาะในข้อความส่วนตัวปัจจุบัน';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'ในทุกชุมชนที่คุณอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'เฉพาะข้อความส่วนตัวทั้งหมดที่คุณเคยเข้าร่วม';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'ในข้อความส่วนตัวทั้งหมดที่คุณเคยเข้าร่วม';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'ในข้อความส่วนตัวทั้งหมดที่คุณเปิดอยู่เท่านั้น';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'ใน DM ทั้งหมดที่คุณเปิดอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'ในทุกข้อความส่วนตัวที่คุณเคยมี + ทุกชุมชนที่คุณอยู่ในปัจจุบัน';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'ใน DM ทั้งหมดที่คุณเปิดอยู่ + ในทุกชุมชนที่คุณเป็นสมาชิก';

  @override
  String get channelDetailsSearchSortNewest => 'ใหม่สุดขึ้นก่อน';

  @override
  String get channelDetailsSearchSortOldest => 'เก่าสุดขึ้นก่อน';

  @override
  String get channelDetailsSearchSortRelevance => 'เกี่ยวข้องมากที่สุด';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'แสดงข้อความล่าสุดก่อน';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'แสดงข้อความเก่าสุดก่อน';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'แสดงข้อความที่เกี่ยวข้องมากที่สุดก่อน';

  @override
  String get channelDetailsSearchContentImage => 'อัปโหลดรูปภาพ';

  @override
  String get channelDetailsSearchContentVideo => 'อัปโหลดวิดีโอ';

  @override
  String get channelDetailsSearchContentAudio => 'อัปโหลดเสียง';

  @override
  String get channelDetailsSearchContentFile => 'อัปโหลดไฟล์';

  @override
  String get channelDetailsSearchContentLink => 'ลิงก์';

  @override
  String get channelDetailsSearchContentEmbed =>
      'ตัวอย่างลิงก์หรือเนื้อหาที่ฝัง';

  @override
  String get channelDetailsSearchContentSticker => 'สติกเกอร์';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'เฉพาะไฟล์รูปภาพที่อัปโหลด';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'เฉพาะไฟล์วิดีโอที่อัปโหลด';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'เฉพาะไฟล์เสียงที่อัปโหลด';

  @override
  String get channelDetailsSearchContentFileDescription => 'ไฟล์แนบที่อัปโหลด';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL ที่พิมพ์ไว้ในเนื้อหาข้อความ';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'ตัวอย่างลิงก์ที่ดึงมาแล้วและการฝังเนื้อหาแบบสมบูรณ์ ไม่ใช่ไฟล์ที่อัปโหลด';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'สติกเกอร์ที่แนบกับข้อความ';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count ประเภท';
  }

  @override
  String get personalNotesTitle => 'บันทึกส่วนตัว';

  @override
  String get personalNotesSubtitle =>
      'พื้นที่ส่วนตัวสำหรับจดความคิดและสิ่งที่ต้องจำ';

  @override
  String groupDmWelcome(String displayName) {
    return 'ยินดีต้อนรับสู่ $displayName เพิ่มเพื่อนเพื่อเริ่มกลุ่มกันเลย';
  }

  @override
  String get groupDmWelcomeEditGroup => 'แก้ไขกลุ่ม';

  @override
  String get groupDmWelcomeAddFriends => 'เพิ่มเพื่อนเข้ากลุ่ม';

  @override
  String get dmGroupInvites => 'คำเชิญ';

  @override
  String get groupDmEditTitle => 'แก้ไขกลุ่ม';

  @override
  String get groupDmGroupName => 'ชื่อกลุ่ม';

  @override
  String get groupDmMyGroup => 'กลุ่มของฉัน';

  @override
  String get groupDmGroupNameMaxLength => 'ชื่อกลุ่มต้องไม่เกิน 100 ตัวอักษร';

  @override
  String get groupDmGroupIcon => 'ไอคอนกลุ่ม';

  @override
  String get groupDmUploadIcon => 'อัปโหลดไอคอน';

  @override
  String get groupDmChangeIcon => 'เปลี่ยนไอคอน';

  @override
  String get groupDmRemoveIcon => 'ลบไอคอน';

  @override
  String get groupDmUpdated => 'อัปเดตกลุ่มแล้ว';

  @override
  String get groupDmUpdateFailed => 'อัปเดตกลุ่มไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหว ใช้ภาพนิ่งแทน';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => 'ไม่รองรับไอคอนเคลื่อนไหว';

  @override
  String get groupDmIconFileTooLargeTitle => 'ไฟล์ไอคอนมีขนาดใหญ่เกินไป';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'ไฟล์ไอคอนใหญ่เกินไป เลือกไฟล์ที่มีขนาดเล็กกว่า $maxSize';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'รูปแบบไอคอนที่ไม่รองรับ';

  @override
  String get groupDmUnsupportedIconFormatBody => 'ไม่รองรับประเภทไฟล์นี้';

  @override
  String get groupDmInvalidImage => 'รูปภาพไม่ถูกต้อง';

  @override
  String get groupDmInvalidImageBody => 'รูปภาพนี้ไม่ถูกต้อง ลองใช้รูปอื่น';

  @override
  String get groupDmAddFriends => 'เพิ่ม';

  @override
  String get groupDmOrSendInvite => 'หรือส่งคำเชิญให้เพื่อน:';

  @override
  String get groupDmGenerateInviteLink => 'สร้างลิงก์เชิญ';

  @override
  String get groupDmCreateInvite => 'สร้าง';

  @override
  String get groupDmInviteExpires24Hours => 'คำเชิญจะหมดอายุใน 24 ชั่วโมง';

  @override
  String get groupDmAddFriendFailed =>
      'เพิ่มเพื่อนคนนี้เข้ากลุ่มไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get groupDmGroupFull =>
      'กลุ่มนี้เต็มแล้ว นำสมาชิกบางคนออกก่อนจึงจะเพิ่มคนอื่นได้';

  @override
  String get groupDmRateLimited =>
      'คุณกำลังดำเนินการเร็วเกินไป โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get groupDmCreateInviteFailedBody =>
      'สร้างลิงก์เชิญไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get guildNavbarCreateInviteFailed =>
      'สร้างลิงก์เชิญไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'คุณไม่มีสิทธิ์สร้างคำเชิญในช่องนี้';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'ชุมชนนี้ถึงขีดจำกัดการเชิญแล้ว';

  @override
  String get groupDmCopyInviteFailed => 'คัดลอกลิงก์เชิญไม่สำเร็จ';

  @override
  String get groupDmInvitesOwnerOnly =>
      'เฉพาะเจ้าของกลุ่มเท่านั้นที่จัดการคำเชิญได้';

  @override
  String get groupDmNoInvitesCreated => 'ยังไม่มีคำเชิญ';

  @override
  String get groupDmLoadingInvites => 'กำลังโหลดคำเชิญ...';

  @override
  String get groupDmInvitesLoadFailed => 'โหลดคำเชิญไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'เพิกถอนคำเชิญนี้ใช่ไหม การดำเนินการนี้จะย้อนกลับไม่ได้';

  @override
  String get groupDmInviteRevoked => 'ยกเลิกคำเชิญแล้ว';

  @override
  String get groupDmRemoveFromGroup => 'นำออกจากกลุ่ม';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'นำ $userName ออกจากกลุ่มใช่หรือไม่';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'ลบ';

  @override
  String get groupDmRemovedFromGroup => 'นำออกจากกลุ่มแล้ว';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName ยังอยู่ในกลุ่ม โปรดลองอีกครั้งในอีกสักครู่';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'สร้างโดย $name หมดอายุใน $time';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'นี่คือจุดเริ่มต้นของ $channelName';
  }

  @override
  String get personalNotesComposerHint => 'ส่งข้อความถึงตัวเอง';

  @override
  String channelComposerHint(String channelName) {
    return 'ส่งข้อความไปยัง #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'ส่งข้อความไปยัง @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'ส่งข้อความไปยัง $groupName';
  }

  @override
  String get groupDmComposerHint => 'กลุ่มข้อความ';

  @override
  String get composerHint => 'ข้อความ';

  @override
  String get composerOpenExpressionPicker => 'เปิดตัวเลือกอิโมจิ';

  @override
  String get composerShowKeyboard => 'แสดงแป้นพิมพ์';

  @override
  String get composerCloseAttachmentPanel => 'ปิดตัวเลือกไฟล์แนบ';

  @override
  String get composerSendMessage => 'ส่งข้อความ';

  @override
  String get chatAttachmentPanelPhotos => 'รูปภาพ';

  @override
  String get chatAttachmentPanelFiles => 'ไฟล์';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'จำเป็นต้องเข้าถึงคลังรูปภาพ';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'อนุญาตให้เข้าถึงคลังรูปภาพเพื่อเรียกดูและแนบรูปภาพและวิดีโอล่าสุด';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'เปิดการตั้งค่า';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'จะแสดงเฉพาะรูปภาพและวิดีโอที่คุณเลือกแชร์ไว้ที่นี่';

  @override
  String get chatAttachmentLibraryLimitedManage => 'จัดการ';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', กำลังส่ง';

  @override
  String get messageAccessibilityFailedSuffix => ', ส่งไม่สำเร็จ';

  @override
  String get messageAccessibilityAttachmentSummary => 'ไฟล์แนบ';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return 'ไฟล์แนบ $count รายการ';
  }

  @override
  String get messageAccessibilityImageSummary => 'รูปภาพ';

  @override
  String get messageAccessibilityVideoSummary => 'วิดีโอ';

  @override
  String get messageAccessibilityAudioSummary => 'ไฟล์เสียง';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'สติกเกอร์ $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'ไฟล์ $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'ไฟล์แนบที่ถูกซ่อน';

  @override
  String get messageAccessibilityEmbedSummary => 'การฝัง';

  @override
  String get messageAccessibilityEmptySummary => 'ข้อความ';

  @override
  String get personalNotesPrivateSpace => 'พื้นที่ส่วนตัวของคุณ';

  @override
  String get purgePersonalNotes => 'ล้างบันทึกส่วนตัว';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'การดำเนินการนี้จะลบข้อความและไฟล์แนบทั้งหมดในบันทึกส่วนตัวของคุณอย่างถาวร ซึ่งไม่สามารถยกเลิกได้';

  @override
  String get purgePersonalNotesConfirmButton => 'ล้าง';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'ล้างข้อความ $count รายการออกจากบันทึกส่วนตัวแล้ว';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'บันทึกส่วนตัวว่างเปล่าอยู่แล้ว';

  @override
  String get purgePersonalNotesFailed => 'ไม่สามารถล้างบันทึกส่วนตัวได้';

  @override
  String get userSettingsGroupYourAccount => 'บัญชีของคุณ';

  @override
  String get userSettingsGroupBilling => 'การเรียกเก็บเงิน';

  @override
  String get userSettingsGroupApplication => 'แอปพลิเคชัน';

  @override
  String get userSettingsGroupDeveloper => 'นักพัฒนา';

  @override
  String get userSettingsGroupStaffOnly => 'เฉพาะทีมงาน';

  @override
  String get userSettingsSearchPlaceholder => 'ค้นหาการตั้งค่า...';

  @override
  String get userSettingsSearchClear => 'ล้างการค้นหา';

  @override
  String get userSettingsSearchNoResults => 'ไม่พบการตั้งค่า';

  @override
  String get userSettingsCopyLinkToSection => 'คัดลอกลิงก์ไปยังส่วน';

  @override
  String get userSettingsCopyLinkToPage => 'คัดลอกลิงก์ไปยังหน้า';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'หน้า $productName';
  }

  @override
  String get userSettingsNavProfile => 'โปรไฟล์';

  @override
  String get userSettingsNavSecurityLogin => 'ความปลอดภัยและการเข้าสู่ระบบ';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'ของขวัญ';

  @override
  String get giftSettingsClaimAccountTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get giftSettingsClaimAccountDescription =>
      'ยืนยันบัญชีของคุณเพื่อรับหรือจัดการรหัสของขวัญ Plutonium';

  @override
  String get giftSettingsRedeemTitle => 'แลกของขวัญ';

  @override
  String get giftSettingsRedeemDescription =>
      'กรอกรหัสของขวัญเพื่อรับ Plutonium สำหรับบัญชีของคุณ';

  @override
  String get giftSettingsRedeemPlaceholder => 'ป้อนรหัสของขวัญ…';

  @override
  String get giftSettingsRedeemButton => 'แลก';

  @override
  String get giftSettingsRedeemSuccess =>
      'แลกรับของขวัญสำเร็จแล้ว ขอให้สนุกกับ Plutonium นะ';

  @override
  String get giftSettingsPurchasedTitle => 'ของขวัญที่ซื้อแล้ว';

  @override
  String get giftSettingsPurchasedDescription =>
      'จัดการโค้ดของขวัญ Plutonium ที่คุณซื้อไปแล้ว แชร์ลิงก์ของขวัญให้คนพิเศษ หรือแลกรับด้วยตัวเอง!';

  @override
  String get giftSettingsEmptyTitle => 'ยังไม่มีของขวัญ';

  @override
  String get giftSettingsEmptyDescription =>
      'ซื้อของขวัญ Plutonium จากแท็บ Plutonium เพื่อแชร์กับเพื่อนๆ';

  @override
  String get giftSettingsGoToPlutonium => 'ไปที่ Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'โหลดคลังของขวัญไม่สำเร็จ';

  @override
  String get giftSettingsLoadFailedDescription => 'ลองอีกครั้งในภายหลัง';

  @override
  String get giftSettingsTryAgain => 'ลองอีกครั้ง';

  @override
  String get giftSettingsGiftUrl => 'ลิงก์ของขวัญ';

  @override
  String get giftSettingsCopy => 'คัดลอก';

  @override
  String get giftSettingsCopied => 'คัดลอกแล้ว';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'ซื้อเมื่อ $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'แลกรับแล้ว $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'รับโดย $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'แลกของขวัญนี้แล้ว';

  @override
  String get giftSettingsRedeemForYourself => 'แลกให้ตัวเอง';

  @override
  String get giftSettingsShareWithFriend => 'แชร์ให้เพื่อน';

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
  String get premiumMonthly => 'รายเดือน';

  @override
  String get premiumYearly => 'รายปี';

  @override
  String get premiumBuyGift => 'ซื้อของขวัญ';

  @override
  String get premiumScrollPrompt =>
      'เลื่อนลงเพื่อดูสิทธิประโยชน์ทั้งหมดที่มีให้สำหรับ Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'ฟรีเทียบกับ Plutonium';

  @override
  String get premiumFreeColumn => 'ฟรี';

  @override
  String get premiumGiftBannerOne => 'คุณมีรหัสของขวัญใหม่รอคุณอยู่!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'คุณมีโค้ดของขวัญใหม่ $count รายการรอคุณอยู่!';
  }

  @override
  String get premiumViewGifts => 'ดูของขวัญ';

  @override
  String get premiumReadyToUpgrade => 'พร้อมจะอัปเกรดหรือยัง?';

  @override
  String get premiumReadyToBuyGift => 'พร้อมซื้อของขวัญหรือยัง?';

  @override
  String get premiumManageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get premiumRedeemGiftCode => 'แลกรหัสของขวัญ';

  @override
  String get premiumGiftBadge => 'ของขวัญ';

  @override
  String get premiumCancelSubscriptionTitle => 'ยกเลิกการสมัครสมาชิกใช่หรือไม่';

  @override
  String get premiumCancelSubscriptionBody =>
      'คุณจะยังคงได้รับสิทธิประโยชน์จนถึงวันต่ออายุครั้งถัดไป จากนั้นจะมีระยะเวลาผ่อนผัน 3 วันในการสมัครสมาชิกอีกครั้งเพื่อรักษาประวัติการเป็นสมาชิกของคุณไว้';

  @override
  String get premiumCancelSubscriptionConfirm => 'ยกเลิกการสมัครสมาชิก';

  @override
  String get premiumPurchaseHistoryTitle => 'ประวัติการซื้อ';

  @override
  String get premiumPurchaseHistoryDescription =>
      'ใบแจ้งหนี้ล่าสุดของคุณ หากต้องการเปลี่ยนวิธีการชำระเงินสำหรับการสมัครใช้งานของคุณ ให้เพิ่มหรือเลือกวิธีการชำระเงินในพอร์ทัลการเรียกเก็บเงิน แล้วตั้งเป็นค่าเริ่มต้น';

  @override
  String get premiumManagePaymentMethods => 'จัดการวิธีการชำระเงิน';

  @override
  String get premiumSelfServeRefundButton => 'คืนเงินการซื้อล่าสุด';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'การซื้อถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': 'การซื้อถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': 'การซื้อถือว่าคุณยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'คุณได้ยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>แล้วเมื่อทำการซื้อ',
      'terms':
          'คุณได้ยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>แล้วเมื่อทำการซื้อ',
      'other':
          'คุณได้ยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>แล้วเมื่อทำการซื้อ',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': '<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': '<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'ใช้งานได้ถึง $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'กำลังยกเลิก';

  @override
  String premiumCancelsOn(String date) {
    return 'จะยกเลิกในวันที่ $date สิทธิประโยชน์จะยังคงใช้งานได้จนถึงตอนนั้น';
  }

  @override
  String get premiumReactivateSubscription => 'เปิดใช้งานอีกครั้ง';

  @override
  String premiumGiftedUntil(String date) {
    return 'ได้รับเป็นของขวัญจนถึงวันที่ $date จะไม่ต่ออายุอัตโนมัติ';
  }

  @override
  String get premiumGiftGraceEnded =>
      'เวลาของขวัญของคุณหมดแล้ว สมัครสมาชิกเพื่อรับ Plutonium ต่อไป';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'คุณจะถูกเรียกเก็บเงินทันที เวลาของขวัญที่เหลือของคุณจะถูกเพิ่มหลังจากช่วงเวลาที่ชำระเงินของคุณ ดังนั้นจะไม่มีการสูญเสีย';

  @override
  String get premiumComparisonFeatureColumn => 'ฟีเจอร์';

  @override
  String get premiumDisclaimerRefund =>
      'ขอคืนเงินด้วยตนเองได้ภายใน 3 วันหลังชำระเงิน และทำได้หนึ่งครั้งทุก 30 วัน การคืนเงินค่าสมัครสมาชิกจะเป็นการยกเลิกการสมัครสมาชิกด้วย ผู้ซื้อใน EU/EEA สละสิทธิ์ยกเลิกสัญญาภายใน 14 วันตอนชำระเงิน เพื่อเข้าถึงเนื้อหาได้ทันที โปรดใช้ปุ่มขอคืนเงินในแอปแทนการปฏิเสธการชำระเงินกับธนาคาร การปฏิเสธการชำระเงินอาจทำให้บัญชีของคุณถูกจำกัดอย่างถาวร Stripe เป็นผู้ดูแลการชำระเงินอย่างปลอดภัย เราไม่เห็นหมายเลขบัตรแบบเต็มของคุณ';

  @override
  String get premiumTermsOfService => 'ข้อกำหนดในการให้บริการ';

  @override
  String get premiumPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get premiumCheckoutStartFailedTitle => 'ไม่สามารถเริ่มชำระเงินได้';

  @override
  String get premiumCheckoutStartFailedBody =>
      'เกิดข้อผิดพลาดขณะเริ่มต้นการชำระเงิน โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumPlanUnavailable =>
      'แพ็กเกจนี้ไม่พร้อมใช้งาน โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'แพ็กเกจนี้ไม่พร้อมใช้งาน โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'ราคาในแอปเวอร์ชันนี้สูงขึ้นเล็กน้อย เนื่องจาก $percent ของการชำระเงินแต่ละครั้งใช้เป็นต้นทุนการจัดจำหน่ายแอป';
  }

  @override
  String get premiumCompletePaymentTitle => 'ชำระเงินให้เสร็จสมบูรณ์';

  @override
  String get premiumCompletePaymentBody =>
      'คุณกำลังไปยัง Stripe เพื่อดำเนินการชำระเงินให้เสร็จสิ้น กลับไปที่ Fluxer เมื่อคุณดำเนินการเสร็จแล้ว';

  @override
  String get premiumChoosePaymentMethodTitle => 'เลือกช่องทางการชำระเงิน';

  @override
  String get premiumPixPaymentPromptDescription =>
      'ชำระเงินด้วย Pix อัตโนมัติเพื่ออนุญาตให้เรียกเก็บเงินเป็นประจำโดยตรงจากธนาคารในบราซิลของคุณ หรือเลือกใช้บัตรเพื่อป้อนข้อมูลบัตรเครดิตในหน้าถัดไปของ Stripe';

  @override
  String get premiumUsePix => 'ใช้ Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'ชำระเงินด้วย UPI เพื่อตั้งค่า e-mandate ที่เป็นไปตามข้อกำหนดของ RBI จากธนาคารอินเดียของคุณ หรือเลือกใช้บัตรเพื่อกรอกข้อมูลบัตรเครดิตในหน้าถัดไปของ Stripe';

  @override
  String get premiumUseUpi => 'ใช้ UPI';

  @override
  String get premiumUseCard => 'ใช้บัตร';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'ไม่สามารถเปิดพอร์ทัลการเรียกเก็บเงินได้';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'เกิดข้อผิดพลาดขณะเปิดพอร์ทัลการเรียกเก็บเงิน โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumAlreadyVisionaryTitle => 'คุณเป็น Visionary อยู่แล้ว';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary มีสิทธิ์เข้าถึงถาวรอยู่แล้ว จึงไม่จำเป็นต้องสมัครสมาชิกแบบต่ออายุอัตโนมัติ คุณยังสามารถซื้อของขวัญให้ผู้อื่นได้';

  @override
  String get premiumExistingSubscriptionTitle => 'มีการสมัครสมาชิกอยู่แล้ว';

  @override
  String get premiumExistingSubscriptionBody =>
      'เราพบการสมัครใช้งาน Fluxer Plutonium ที่มีอยู่สำหรับบัญชีนี้ จัดการได้ที่พอร์ทัลการเรียกเก็บเงินที่ปลอดภัยเพื่ออัปเดตรายละเอียดการชำระเงินหรือตรวจสอบสถานะการต่ออายุ หากคุณเพิ่งชำระเงิน โปรดรอสักครู่แล้วเปิดหน้านี้อีกครั้ง';

  @override
  String get premiumPurchasesDisabledTitle => 'ไม่สามารถซื้อได้';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'การซื้อถูกปิดใช้งานสำหรับบัญชีนี้ ติดต่อ $supportEmail หากดูเหมือนว่ามีข้อผิดพลาด';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'การซื้อถูกปิดใช้งานสำหรับบัญชีนี้ ติดต่อผู้ดูแลระบบของอินสแตนซ์นี้หากดูเหมือนว่ามีข้อผิดพลาด';

  @override
  String get premiumClaimAccountToPurchase =>
      'รับสิทธิ์บัญชีของคุณเพื่อซื้อ Fluxer Plutonium';

  @override
  String get premiumVerifyEmailToPurchase =>
      'คุณต้องยืนยันอีเมลของคุณก่อนจึงจะสามารถซื้อ Fluxer Plutonium ได้';

  @override
  String get premiumPerkCommunities => 'คอมมูนิตี้';

  @override
  String get premiumPerkMessageCharacterLimit => 'ขีดจำกัดตัวอักษรของข้อความ';

  @override
  String get premiumPerkFileUploadSize => 'ขนาดไฟล์ที่อัปโหลด';

  @override
  String get premiumPerkUseAnimatedEmojis => 'ใช้อิโมจิเคลื่อนไหว';

  @override
  String get premiumPerkVideoQuality => 'คุณภาพวิดีโอ';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'รูปโปรไฟล์และแบนเนอร์แบบเคลื่อนไหว';

  @override
  String get premiumPerkEarlyAccess => 'เข้าถึงฟีเจอร์ใหม่ก่อนใคร';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'สูงสุด 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly หรือ $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'หรือ';

  @override
  String get storePlutoniumManageHeading => 'การสมัครสมาชิกของคุณ';

  @override
  String get storePlutoniumCompareProfile => 'โปรไฟล์แยกสำหรับแต่ละคอมมูนิตี้';

  @override
  String get storePlutoniumCompareBadge => 'ป้ายสมาชิกบนโปรไฟล์ของคุณ';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'พื้นหลังโทรวิดีโอที่คุณบันทึกได้';

  @override
  String get storePlutoniumCompareCommunities => 'คอมมูนิตี้ที่คุณเข้าร่วมได้';

  @override
  String get storePlutoniumCompareCharacters => 'อักขระในข้อความเดียว';

  @override
  String get storePlutoniumCompareUpload =>
      'ไฟล์ที่ใหญ่ที่สุดที่คุณสามารถอัปโหลดได้';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'ใช้อิโมจิเคลื่อนไหวในข้อความ';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'ใช้อิโมจิและสติกเกอร์ที่กำหนดเองในคอมมูนิตี้ใดก็ได้';

  @override
  String get storePlutoniumCompareAvatar =>
      'รูปโปรไฟล์และแบนเนอร์แบบเคลื่อนไหว';

  @override
  String get storePlutoniumCompareThemes => 'ธีมแบบกำหนดเองสำหรับแอป';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'เรียนรู้เพิ่มเติมเกี่ยวกับ Visionary';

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
      'อิโมจิและสติกเกอร์ที่กำหนดเองในทุกแชท';

  @override
  String get storePlutoniumHighlightProfile =>
      'โปรไฟล์เคลื่อนไหว ป้าย และตัวเลข 4 หลักที่เลือกเอง';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'โปรไฟล์แยกสำหรับแต่ละคอมมูนิตี้';

  @override
  String get storePlutoniumHighlightsMore => 'และอีกมากมาย';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'ต่ออายุอัตโนมัติผ่าน Google Play จนกว่าคุณจะยกเลิก';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'ต่ออายุอัตโนมัติผ่าน App Store จนกว่าคุณจะยกเลิก';

  @override
  String get storePlutoniumAppleEula =>
      'ข้อกำหนดการใช้งานมาตรฐานของ Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'กู้คืนการซื้อ';

  @override
  String get storePlutoniumRestoreDone =>
      'กู้คืนการสมัครสมาชิก Plutonium ของคุณแล้ว';

  @override
  String get storePlutoniumRestoreNothing =>
      'ไม่มีการสมัครสมาชิก Plutonium ให้กู้คืนสำหรับ Apple Account นี้';

  @override
  String get storePlutoniumRestoreFailed =>
      'กู้คืนการซื้อไม่ได้ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'คุณมีการสมัครสมาชิก Fluxer Plutonium อยู่แล้ว';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account บนอุปกรณ์นี้ชำระค่า Plutonium ให้กับบัญชี Fluxer อื่นอยู่แล้ว';

  @override
  String get storePlutoniumClaimFailedTitle => 'ไม่ได้เพิ่ม Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store ยืนยันการซื้อของคุณแล้ว แต่ไม่สามารถเพิ่ม Plutonium ให้กับบัญชีนี้ได้ แตะ \"กู้คืนการซื้อ\" เพื่อลองอีกครั้ง หรือติดต่อฝ่ายสนับสนุนหากยังใช้ไม่ได้';

  @override
  String get storePlutoniumWaiting =>
      'ได้รับคำสั่งซื้อแล้ว Plutonium จะแสดงที่นี่เมื่อเปิดใช้งาน';

  @override
  String get storePlutoniumApprovalPending =>
      'การซื้อของคุณกำลังรอการอนุมัติ Plutonium จะถูกเพิ่มในบัญชีของคุณเมื่อได้รับการอนุมัติ';

  @override
  String get storePlutoniumLoadFailed =>
      'โหลดแพ็กเกจ Plutonium ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get storePlutoniumRetry => 'ลองอีกครั้ง';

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
      'Visionary มีสิทธิ์เข้าถึงถาวรอยู่แล้ว จึงไม่จำเป็นต้องมีการสมัครสมาชิกแบบประจำ';

  @override
  String get userSettingsNavPrivacyDashboard => 'แดชบอร์ดความเป็นส่วนตัว';

  @override
  String get userSettingsNavAuthorizedApps => 'แอปที่ได้รับอนุญาต';

  @override
  String get userSettingsNavBlockedUsers => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get userSettingsNavLinkedDevices => 'อุปกรณ์ที่เชื่อมโยง';

  @override
  String get userSettingsNavConnections => 'การเชื่อมต่อ';

  @override
  String get userSettingsNavLookAndFeel => 'รูปลักษณ์และการแสดงผล';

  @override
  String get userSettingsNavAccessibility => 'การช่วยสำหรับการเข้าถึง';

  @override
  String get userSettingsNavChat => 'แชท';

  @override
  String get userSettingsNavAudioAndVideo => 'เสียงและวิดีโอ';

  @override
  String get userSettingsNavShortcuts => 'ปุ่มลัด';

  @override
  String get audioAndVideoAudioSectionTitle => 'เสียง';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'ตั้งค่าไมโครโฟน ลำโพง และการประมวลผลเสียงของคุณ';

  @override
  String get audioAndVideoVideoSectionTitle => 'วิดีโอ';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'ตั้งค่าคุณภาพกล้องและการแชร์หน้าจอของคุณ';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'การทำงานขณะอยู่ในสาย';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'ควบคุมการแจ้งเตือนเพื่อยืนยันระหว่างการโทรด้วยเสียงและวิดีโอ';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'อุปกรณ์อินพุต';

  @override
  String get audioAndVideoOutputDeviceLabel => 'อุปกรณ์เอาต์พุต';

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
  String get audioAndVideoDefaultDeviceLabel => 'ค่าเริ่มต้น';

  @override
  String get audioAndVideoUseSpeakerLabel => 'ใช้ลำโพง';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'เมื่อปิดอยู่ เสียงจะเล่นผ่านลำโพงหูฟังหรือหูฟังที่เชื่อมต่อ';

  @override
  String get audioAndVideoInputVolumeLabel => 'ระดับเสียงไมโครโฟน';

  @override
  String get audioAndVideoOutputVolumeLabel => 'ระดับเสียงลำโพง';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'การประมวลผลเสียง';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'เน้นเสียงพูด';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'แนะนำ: ปรับปรุงไมโครโฟนของคุณเพื่อให้เสียงพูดชัดเจน';

  @override
  String get audioAndVideoDirectInputLabel => 'อินพุตโดยตรง';

  @override
  String get audioAndVideoDirectInputDescription =>
      'ส่งเสียงของคุณโดยไม่มีการปรับแต่ง เหมาะที่สุดหากคุณใช้ซอฟต์แวร์เสียงภายนอก';

  @override
  String get audioAndVideoCustomProfileLabel => 'กำหนดเอง';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'ปรับการตั้งค่าแต่ละรายการด้วยตัวเอง: การลดเสียงรบกวน การตัดเสียงสะท้อน และเกน';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'การลดเสียงรบกวน';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'ไม่มี';

  @override
  String get audioAndVideoEchoCancellationLabel => 'การตัดเสียงสะท้อน';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'ควบคุมอัตราขยายเสียงอัตโนมัติ';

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
  String get audioAndVideoMicTestSectionTitle => 'ทดสอบไมโครโฟน';

  @override
  String get audioAndVideoMicTestStartLabel => 'เริ่มทดสอบไมโครโฟน';

  @override
  String get audioAndVideoMicTestStopLabel => 'หยุดทดสอบไมโครโฟน';

  @override
  String get audioAndVideoCameraLabel => 'กล้อง';

  @override
  String get audioAndVideoMirrorCameraLabel => 'กลับด้านกล้อง';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'คุณภาพกล้อง';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'คุณภาพการแชร์หน้าจอ';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'อัตราเฟรม';

  @override
  String get audioAndVideoFrameRate15Label => '15 เฟรมต่อวินาที';

  @override
  String get audioAndVideoFrameRate30Label => '30 เฟรมต่อวินาที';

  @override
  String get audioAndVideoFrameRate60Label => '60 เฟรมต่อวินาที';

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
      'ไม่ถามเมื่อซ่อนกล้องของฉัน';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'ไม่ถามเมื่อซ่อนการแชร์หน้าจอของฉัน';

  @override
  String get userSettingsNavNotifications => 'การแจ้งเตือน';

  @override
  String get notificationsGeneralSectionTitle => 'ทั่วไป';

  @override
  String get notificationsEnableNotificationsLabel => 'เปิดการแจ้งเตือน';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'รับการแจ้งเตือนเมื่อคุณได้รับข้อความ คุณอาจต้องอนุญาตการแจ้งเตือนสำหรับ $productName ในการตั้งค่าอุปกรณ์ของคุณ หากต้องการควบคุมการแจ้งเตือนแต่ละช่อง/แต่ละคอมมูนิตี้ ให้เปิดการตั้งค่าการแจ้งเตือนจากเมนูของคอมมูนิตี้';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'เปิดการแจ้งเตือนบนเดสก์ท็อป';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'ใช้ศูนย์การแจ้งเตือนของระบบปฏิบัติการ หากต้องการควบคุมการแจ้งเตือนแต่ละช่อง/แต่ละคอมมูนิตี้ ให้คลิกขวาที่ไอคอนคอมมูนิตี้แล้วเปิดการตั้งค่าการแจ้งเตือน';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'หมดเวลาการแจ้งเตือนแบบพุชเมื่อไม่ใช้งาน';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName จะไม่ส่งการแจ้งเตือนแบบพุชไปยังอุปกรณ์มือถือของคุณเมื่อคุณอยู่หน้าคอมพิวเตอร์ เลือกระยะเวลาที่ต้องไม่มีการใช้งานบนเดสก์ท็อป ก่อนที่คุณจะเริ่มได้รับการแจ้งเตือนแบบพุช';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute นาที';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'การตั้งค่าการกล่าวถึง';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'การตั้งค่าการกล่าวถึงในการตอบกลับ';

  @override
  String get notificationsMentionNoPreferenceName => 'ไม่ระบุ';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'ต้องการ @mention';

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
  String get notificationsMentionPreferNoMentionName => 'ไม่ต้องการ @mention';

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
      'การแจ้งเตือนแบบอ่านออกเสียงข้อความ';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'เปิดใช้งานการอ่านออกเสียง /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'ให้ /tts อ่านข้อความของคุณออกเสียง การปิดการตั้งค่านี้จะทำให้คำสั่งเหล่านั้นเป็นข้อความปกติ';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'ปรับความเร็วในการเล่นได้ใน ';

  @override
  String get notificationsTtsAccessibilityLinkLabel =>
      'การช่วยสำหรับการเข้าถึง';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'อ่านข้อความอัตโนมัติ';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'แปลงเนื้อหาที่เข้ามาเป็นเสียงพูด ไม่ว่าจะมาจาก /tts หรือไม่ก็ตาม';

  @override
  String get notificationsTtsModeAllChannelsName => 'ทุกช่อง';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'ให้ระบบอ่านทุกข้อความที่เข้ามา ไม่ว่าจะเปิดช่องไหนอยู่ก็ตาม';

  @override
  String get notificationsTtsModeCurrentChannelName => 'เฉพาะช่องที่ใช้งานอยู่';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'อ่านออกเสียงเฉพาะช่องที่คุณกำลังดูอยู่ การอ่านออกเสียงจะตามคุณไปเมื่อเปลี่ยนช่อง';

  @override
  String get notificationsTtsModeNeverName => 'ไม่อ่านอัตโนมัติ';

  @override
  String get notificationsTtsModeNeverDescription =>
      'จะไม่มีเสียงพูดจนกว่าจะมีคนใช้คำสั่ง /tts ด้วยตัวเอง';

  @override
  String get notificationsTtsModeAriaLabel => 'อ่านออกเสียงทุกข้อความ';

  @override
  String get notificationsSoundsSectionTitle => 'เสียง';

  @override
  String get notificationsMasterVolumeLabel => 'ระดับเสียงหลัก';

  @override
  String get notificationsMasterVolumeDescription =>
      'ตั้งค่าระดับเสียงสำหรับเอฟเฟกต์เสียงทั้งหมด การตั้งค่าเฉพาะเสียงจะข้ามการตั้งค่านี้';

  @override
  String get notificationsResetToDefaultVolume =>
      'รีเซ็ตระดับเสียงเป็นค่าเริ่มต้น';

  @override
  String get notificationsDisableAllSoundsLabel => 'ปิดเสียงแจ้งเตือนทั้งหมด';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'ระบบจะยังคงใช้การตั้งค่าเสียงแจ้งเตือนเดิมของคุณ';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'แสดงเอฟเฟกต์เสียงเพิ่มเติม';

  @override
  String get notificationsShowFewerSoundEffects => 'แสดงเอฟเฟกต์เสียงให้น้อยลง';

  @override
  String get notificationsPreviewSound => 'ลองฟังเสียง';

  @override
  String get notificationsPerSoundVolumeTitle => 'ระดับเสียงแต่ละเสียง';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'ตั้งค่าระดับเสียงเฉพาะสำหรับแต่ละเสียง เสียงที่ไม่ได้ตั้งค่าเองจะใช้ระดับเสียงหลัก';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'มีการตั้งค่าระดับเสียงที่กำหนดเองไว้: $overrideCount';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'ติดตามหลัก • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'รีเซ็ต $label เป็นระดับเสียงหลัก';
  }

  @override
  String get notificationsResetAllOverrides =>
      'รีเซ็ตระดับเสียงที่กำหนดเองทั้งหมด';

  @override
  String notificationsMuteSound(String label) {
    return 'ปิดเสียง $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'เปิดเสียง $label';
  }

  @override
  String get notificationsSoundMessage => 'การแจ้งเตือนข้อความของคอมมูนิตี้';

  @override
  String get notificationsSoundDirectMessage => 'การแจ้งเตือนข้อความส่วนตัว';

  @override
  String get notificationsSoundSameChannelMessage =>
      'การแจ้งเตือนข้อความของช่องปัจจุบัน';

  @override
  String get notificationsSoundMute => 'ปิดไมโครโฟน';

  @override
  String get notificationsSoundUnmute => 'เปิดไมโครโฟน';

  @override
  String get notificationsSoundDeaf => 'ปิดเสียงทั้งหมด';

  @override
  String get notificationsSoundUndeaf => 'เลิกปิดเสียงทั้งหมด';

  @override
  String get notificationsSoundUserJoin => 'ผู้ใช้เข้าร่วมช่อง';

  @override
  String get notificationsSoundUserLeave => 'ผู้ใช้ออกจากช่อง';

  @override
  String get notificationsSoundUserMove => 'ผู้ใช้ย้ายช่อง';

  @override
  String get notificationsSoundViewerJoin => 'ผู้ชมเข้าร่วมสตรีม';

  @override
  String get notificationsSoundViewerLeave => 'ผู้ชมออกจากสตรีม';

  @override
  String get notificationsSoundVoiceDisconnect => 'เสียงถูกตัดการเชื่อมต่อ';

  @override
  String get notificationsSoundIncomingRing => 'สายเรียกเข้า';

  @override
  String get notificationsSoundCameraOn => 'เปิดกล้อง';

  @override
  String get notificationsSoundCameraOff => 'ปิดกล้อง';

  @override
  String get notificationsSoundScreenShareStart => 'เริ่มแชร์หน้าจอ';

  @override
  String get notificationsSoundScreenShareStop => 'หยุดแชร์หน้าจอ';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'ไม่สามารถอัปเดตการหมดเวลาการแจ้งเตือนแบบพุชได้ ลองอีกครั้ง';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'ไม่สามารถอัปเดตการตั้งค่าการกล่าวถึงได้ ลองอีกครั้ง';

  @override
  String get notificationsPermissionDeniedTitle => 'การแจ้งเตือนถูกบล็อก';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'ไม่สามารถเปิดใช้งานการแจ้งเตือนได้ โปรดยืนยันสิทธิ์การแจ้งเตือนเพื่อดำเนินการต่อ';

  @override
  String get notificationsPushDeliveryProviderLabel => 'ผู้ให้บริการพุช';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'ตัวกระจาย';

  @override
  String get notificationsPushDeliveryDistributorNone => 'ยังไม่ได้เลือก';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'เลือกตัวกระจาย';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'เปลี่ยนตัวกระจายการพุช';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'เกตเวย์';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'ตัวส่งต่อ Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'กำลังใช้งาน';

  @override
  String get notificationsPushDeliveryRelayOff => 'ปิด';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'ไม่ได้ใช้';

  @override
  String get notificationsPushRelaySectionTitle =>
      'ตัวส่งต่อการแจ้งเตือนแบบพุช';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider ส่งการแจ้งเตือนแบบพุชผ่านบริการของตนเองเท่านั้น การแจ้งเตือนของอุปกรณ์นี้จึงผ่านตัวส่งต่อของ Fluxer';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'ใช้ตัวส่งต่อพุชของ Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'หากปิดใช้งาน การลงทะเบียนพุชของอุปกรณ์นี้จะถูกลบ และอุปกรณ์จะหยุดรับการแจ้งเตือนแบบพุช';

  @override
  String get pushRelayConsentTitle => 'ตัวส่งต่อการแจ้งเตือนแบบพุช';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider ส่งการแจ้งเตือนแบบพุชผ่านบริการของตนเองเท่านั้น การแจ้งเตือนของอุปกรณ์นี้จึงผ่านตัวส่งต่อของ Fluxer';
  }

  @override
  String get pushRelayConsentNoticePrefix =>
      'หากต้องการเปิดการแจ้งเตือนแบบพุชบนอุปกรณ์นี้ โปรดยอมรับ';

  @override
  String get pushRelayConsentNoticeLink =>
      'ประกาศความเป็นส่วนตัวของตัวส่งต่อพุช';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' คุณยอมรับเพียงครั้งเดียวต่ออุปกรณ์';

  @override
  String get pushRelayConsentAgree => 'ยอมรับและดำเนินการต่อ';

  @override
  String get pushRelayConsentDecline => 'ไม่ใช่ตอนนี้';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'ภาษาและเวลา';

  @override
  String get languageAndTimeLanguageSectionTitle => 'ภาษาของแอป';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'เลือกภาษาที่จะใช้ทั่วทั้งแอป';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'รูปแบบเวลา';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'เลือกวิธีแสดงเวลาในแอป';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'การเลือกรูปแบบเวลา';

  @override
  String get languageAndTimeTimeFormatAuto => 'อัตโนมัติ';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 ชั่วโมง';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 ชั่วโมง';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'รูปแบบเวลาตามภาษาของแอป: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'รูปแบบเวลาตามระบบ: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'ใช้รูปแบบเวลาตามภาษาของระบบ';

  @override
  String get languageAndTimeTimeFormatSyncFailed => 'อัปเดตรูปแบบเวลาไม่สำเร็จ';

  @override
  String get userSettingsNavDefaultApps => 'แอปเริ่มต้น';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'เว็บเบราว์เซอร์';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'เลือกเบราว์เซอร์ที่จะเปิดเมื่อคุณแตะลิงก์';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'หากมีการติดตั้งแอปสำหรับเว็บไซต์ ลิงก์จะเปิดในแอปนั้นก่อน';

  @override
  String get defaultAppsWebBrowserInApp => 'เบราว์เซอร์ในแอป';

  @override
  String get defaultAppsWebBrowserExternal => 'เบราว์เซอร์ภายนอก';

  @override
  String get userSettingsNavAppIcon => 'ไอคอนแอป';

  @override
  String get appIconSectionTitle => 'ไอคอนแอป';

  @override
  String get appIconSectionDescription =>
      'เลือกไอคอนที่จะแสดงบนหน้าจอหลักของคุณ';

  @override
  String get appIconSectionDescriptionAndroid =>
      'เลือกไอคอนที่จะแสดงบนหน้าจอหลักของคุณ การเปลี่ยนไอคอนจะรีสตาร์ทแอป';

  @override
  String get appIconAndroidChangeTitle => 'เปลี่ยนไอคอนแอปใช่หรือไม่';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer จะรีสตาร์ทเพื่อใช้ไอคอนหน้าจอหลักใหม่';

  @override
  String get appIconAndroidChangeConfirm => 'เปลี่ยนไอคอน';

  @override
  String get appIconOptionDefault => 'ค่าเริ่มต้น';

  @override
  String get appIconOptionStarfield => 'ทุ่งดาว';

  @override
  String get appIconOptionSweden => 'สวีเดน';

  @override
  String get appIconOptionGreyscale => 'ขาวดำ';

  @override
  String get appIconOptionRainbow => 'สีรุ้ง';

  @override
  String get appIconOptionWaves => 'คลื่น';

  @override
  String get appIconOptionChromaticAberration => 'ความคลาดสี';

  @override
  String get appIconOptionDefaultBrutalist => 'บรูทัลลิสต์';

  @override
  String get appIconOptionGreyscaleBrutalist => 'บรูทัลลิสต์ขาวดำ';

  @override
  String get appIconUnsupported =>
      'การเปลี่ยนไอคอนแอปไม่สามารถใช้งานได้บนอุปกรณ์นี้';

  @override
  String get userSettingsNavAdvanced => 'ขั้นสูง';

  @override
  String get advancedPerformanceReportingTitle => 'การรายงานประสิทธิภาพ';

  @override
  String get advancedCrashReportingSectionDescription =>
      'ช่วย Fluxer แก้ไขข้อบกพร่องในแอปนี้โดยแชร์ข้อมูลข้อขัดข้องและประสิทธิภาพ ตัวเลือกนี้ปิดอยู่โดยค่าเริ่มต้น';

  @override
  String get advancedPerformanceReportingLabel =>
      'ส่งรายงานข้อขัดข้องและประสิทธิภาพ';

  @override
  String get advancedCrashReportingDescription =>
      'รายงานจะถูกส่งไปยังระบบติดตามข้อผิดพลาดของ Fluxer แม้ว่าคุณจะลงชื่อเข้าใช้อินสแตนซ์อื่นอยู่ก็ตาม รายงานจะเชื่อมโยงกับ ID แบบสุ่มของการติดตั้งนี้ และจะไม่มี ID บัญชีของคุณ ชื่ออินสแตนซ์ หรือเนื้อหาข้อความ';

  @override
  String get observabilityReportingConsentTitle => 'ช่วยแก้ไขข้อขัดข้อง';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer ปิดตัวลงโดยไม่คาดคิด การส่งรายงานข้อขัดข้องช่วยให้เราค้นหาและแก้ไขปัญหาได้เร็วขึ้น';

  @override
  String get observabilityReportingConsentBody =>
      'รายงานประกอบด้วยบันทึกข้อขัดข้อง ข้อผิดพลาด ข้อมูลประสิทธิภาพ ระยะเวลาของคำขอเครือข่าย และหน้าจอกับการแตะที่นำไปสู่ปัญหา ซึ่งเชื่อมโยงกับรหัสสุ่มของการติดตั้งนี้ รายงานจะไม่มีเนื้อหาข้อความเลย และจะส่งไปยังระบบติดตามข้อผิดพลาดของ Fluxer เองเท่านั้น คุณปิดตัวเลือกนี้ได้ทุกเมื่อ';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'หากต้องการเปิดใช้งานภายหลัง ให้ไปที่ การตั้งค่า → ขั้นสูง → $reportingToggle';
  }

  @override
  String get observabilityReportingConsentAgree => 'ส่งรายงานข้อขัดข้อง';

  @override
  String get observabilityReportingConsentDecline => 'ไม่ต้องถามอีก';

  @override
  String get observabilityReportingConsentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get advancedSettingsConfigure => 'กำหนดค่า';

  @override
  String get advancedSettingsCategoryPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get advancedSettingsCategoryAppearance => 'รูปลักษณ์';

  @override
  String get advancedSettingsCategoryAccessibility => 'การช่วยสำหรับการเข้าถึง';

  @override
  String get advancedSettingsCategoryChat => 'แชท';

  @override
  String get advancedSettingsCategoryMedia => 'สื่อ';

  @override
  String get advancedSettingsCategoryVoice => 'เสียง';

  @override
  String get advancedSettingsCategoryDeveloper => 'นักพัฒนา';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'เปิดใช้งานการเลือกข้อความ';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'อนุญาตให้เลือกข้อความในแอป';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'เปิดใช้งานภาพตัวอย่างการเลื่อนวิดีโอ';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'ภาพขนาดย่อหรือเฟรมสดขณะเลื่อนวิดีโอ';

  @override
  String get advancedSettingHapticFeedbackLabel => 'การสั่น';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'การสั่นเพื่อตอบสนองต่อการแตะและการดำเนินการต่างๆ จะไม่ซิงค์ข้ามอุปกรณ์';

  @override
  String get advancedSettingShowNekoLabel => 'แสดง Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'แมวเนโกะที่ไล่ตามเคอร์เซอร์ของคุณ';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'แสดง Neko ที่ช่องป้อนข้อความแชทของคุณ';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'ภาพเคลื่อนไหวซูมตอนเปิด';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'ย่อโลโก้ออกเมื่อออกจากหน้าจอเริ่มต้น';

  @override
  String get advancedSettingSplashQuotesLabel => 'คำคมบนหน้าจอเริ่มต้น';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'แสดงคำคมแบบสุ่มบนหน้าจอเริ่มต้น ไม่ซิงค์ข้ามอุปกรณ์';

  @override
  String get advancedSettingKeyboardHintsLabel => 'คำแนะนำแป้นพิมพ์';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'แสดงปุ่มลัดแป้นพิมพ์ในคำแนะนำเครื่องมือ';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'ลักษณะการเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'ยืนยันหรือดับเบิลคลิกเพื่อเข้าร่วมช่องเสียงของคอมมูนิตี้';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'ต้องดับเบิลคลิกเพื่อเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'ยืนยันก่อนเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingAutoSendGifsLabel => 'ส่ง GIF อัตโนมัติเมื่อเลือก';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'ส่ง GIF จากตัวเลือก GIF ทันทีโดยไม่ต้องยืนยัน';

  @override
  String get advancedSettingMediaButtonsLabel => 'ปุ่มสื่อ';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'ปรับแต่งปุ่มและตัวบ่งชี้ที่จะแสดงบนไฟล์แนบสื่อและการฝัง';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'อัปโหลดไฟล์แนบก่อนส่ง';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'เริ่มอัปโหลดไฟล์แนบเมื่อเพิ่มลงในช่องข้อความ';

  @override
  String get advancedSettingStripTrackingLabel =>
      'ลบพารามิเตอร์ติดตามออกจาก URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'ลบพารามิเตอร์ติดตามออกจาก URL ในข้อความที่คุณส่งโดยอัตโนมัติ';

  @override
  String get advancedSettingTrustAllLinksLabel => 'เชื่อถือลิงก์ภายนอกทั้งหมด';

  @override
  String get advancedSettingSearchEnginesLabel => 'เครื่องมือค้นหา';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'กำหนดค่าเครื่องมือค้นหาที่จะใช้เมื่อเลือกข้อความ';

  @override
  String get advancedSettingTranslatorsLabel => 'ผู้แปล';

  @override
  String get advancedSettingTranslatorsDescription =>
      'กำหนดค่าผู้ให้บริการแปลที่ใช้สำหรับข้อความที่เลือก';

  @override
  String get advancedSettingReverseImageSearchLabel => 'ค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'ผู้ให้บริการค้นหารูปภาพแบบย้อนกลับ';

  @override
  String get advancedSettingMessageActionBarLabel => 'แถบการทำงานของข้อความ';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'ปรับแต่งแถบการทำงานที่ปรากฏขึ้นเมื่อวางเมาส์เหนือข้อความ';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'เติมอิโมจิอัตโนมัติ';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'เลือกสิ่งที่แสดงเมื่อคุณพิมพ์เครื่องหมายโคลอนในช่องป้อนข้อความ';

  @override
  String get advancedSettingInputButtonsLabel => 'ปุ่มป้อนข้อความ';

  @override
  String get advancedSettingInputButtonsDescription =>
      'เลือกปุ่มที่จะแสดงในช่องป้อนข้อความ';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'เลื่อนไปด้านล่างเมื่อส่งข้อความ';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'เลือกวิธีที่แชทจะเลื่อนหลังจากที่คุณส่งข้อความ';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'ข้ามการยืนยัน \"ทำเครื่องหมายว่าอ่านแล้วทั้งหมด\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'ทำเครื่องหมายช่องที่ยังไม่ได้อ่านทั้งหมดในกล่องข้อความว่าอ่านแล้วทันที โดยไม่ต้องยืนยัน';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้น';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'ซ่อนช่องที่คุณปิดเสียงจากแถบด้านข้างของคอมมูนิตี้';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'แสดงตัวบ่งชี้ GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'แสดงตัวบ่งชี้วันหมดอายุของไฟล์แนบ';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'แสดงปุ่มลบ';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'แสดงปุ่มดาวน์โหลด';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'แสดงปุ่มซ่อนเนื้อหาที่ฝัง';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'แสดงแถบการทำงานของข้อความ';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'แสดงเฉพาะปุ่มเพิ่มเติม';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'แสดงรีแอ็กชันด่วน';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'เปิดใช้ Shift เพื่อขยาย';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'แสดงอิโมจิเริ่มต้นในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'แสดงอิโมจิที่กำหนดเองในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'แสดงสติกเกอร์ในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowGifsButtonLabel => 'แสดงปุ่ม GIF';

  @override
  String get advancedSettingShowStickersButtonLabel => 'แสดงปุ่มสติกเกอร์';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'แสดงปุ่มอิโมจิ';

  @override
  String get advancedSettingShowSendButtonLabel => 'แสดงปุ่มส่ง';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'แสดงการแจ้งเตือนอุปกรณ์ใหม่';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'แจ้งเตือนเมื่อมีอุปกรณ์เสียงใหม่';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'การควบคุมระดับเสียงการเชื่อมต่อ';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'แสดงแถบเลื่อนระดับเสียงของผู้เข้าร่วมตามอุปกรณ์ในเมนูเสียง';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'พฤติกรรมการแสดงตัวอย่างการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'พฤติกรรมของตัวอย่าง ป๊อปเอาต์ และภาพขนาดย่อของสตรีม';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'ตัวแปลงสัญญาณการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'ตัวแปลงสัญญาณวิดีโอสำหรับการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenShareCodecAuto => 'อัตโนมัติ (แนะนำ)';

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
      'หยุดแสดงตัวอย่างการแชร์หน้าจอของฉันชั่วคราวเมื่อแอปอยู่เบื้องหลัง';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'ซ่อนภาพตัวอย่างสตรีมของฉัน';

  @override
  String get advancedSettingDeveloperModeLabel => 'เปิดโหมดนักพัฒนา';

  @override
  String get advancedSettingDeveloperModeDescription => 'เปิดโหมดนักพัฒนา';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'เครื่องมือค้นหาเริ่มต้น';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'เลือกเครื่องมือค้นหาที่จะใช้เป็นค่าเริ่มต้นเมื่อค้นหาข้อความที่เลือก';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'เครื่องมือค้นหาในตัว';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'เปิดหรือปิดเครื่องมือค้นหาในตัว เครื่องมือค้นหาที่เปิดใช้งานจะแสดงในเมนูบริบทข้อความเมื่อเลือกข้อความ';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'เครื่องมือค้นหาที่กำหนดเอง';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'เพิ่มเครื่องมือค้นหาของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$query\' เป็นตัวยึดสำหรับข้อความค้นหา';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'เพิ่มเครื่องมือค้นหา';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'เปิดใช้งานเครื่องมือค้นหาอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'ลบเครื่องมือค้นหา';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'เครื่องมือแปลภาษาเริ่มต้น';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'เลือกเครื่องมือแปลภาษาที่จะใช้เป็นค่าเริ่มต้นเมื่อแปลข้อความที่เลือก';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'เครื่องมือแปลภาษาในตัว';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'เปิดหรือปิดเครื่องมือแปลภาษาในตัว เครื่องมือแปลภาษาที่เปิดใช้งานจะแสดงในเมนูบริบทของข้อความเมื่อเลือกข้อความ';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'เครื่องมือแปลภาษาที่กำหนดเอง';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'เพิ่มตัวแปลของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$query\' เป็นตัวยึดสำหรับข้อความที่จะแปล';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'เพิ่มบริการแปลภาษา';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'เปิดใช้งานเครื่องมือแปลภาษาอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'ลบเครื่องมือแปลภาษา';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'การค้นหารูปภาพย้อนกลับเริ่มต้น';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'เลือกบริการค้นหารูปภาพย้อนกลับที่จะใช้เป็นค่าเริ่มต้นเมื่อค้นหารูปภาพ';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'ค้นหารูปภาพย้อนกลับในตัว';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'เปิดหรือปิดผู้ให้บริการค้นหารูปภาพย้อนกลับในตัว ผู้ให้บริการที่เปิดใช้งานจะแสดงในตัวเลือกของรูปภาพ';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'ค้นหารูปภาพย้อนกลับแบบกำหนดเอง';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'เพิ่มผู้ให้บริการค้นหารูปภาพย้อนกลับของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$url\' เป็นตัวยึดตำแหน่งสำหรับ URL ของรูปภาพ';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'เพิ่มการค้นหารูปภาพย้อนกลับ';

  @override
  String searchProviderSearchWith(String engine) {
    return 'ค้นหาด้วย $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'แปลด้วย $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'เปิดใช้งานผู้ให้บริการค้นหารูปภาพย้อนกลับอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'ลบเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingAddSearchEngineTitle => 'เพิ่มเครื่องมือค้นหา';

  @override
  String get advancedSettingEditSearchEngineTitle => 'แก้ไขเครื่องมือค้นหา';

  @override
  String get advancedSettingAddTranslatorTitle => 'เพิ่มผู้ให้บริการแปลภาษา';

  @override
  String get advancedSettingEditTranslatorTitle => 'แก้ไขผู้ให้บริการแปลภาษา';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'เพิ่มเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'แก้ไขเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingSearchProviderNameLabel => 'ชื่อ';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'รูปแบบ URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'เครื่องมือค้นหาของฉัน';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'นักแปลของฉัน';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'การค้นหารูปภาพย้อนกลับของฉัน';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'ใช้ \'$query\' ในตำแหน่งที่ควรแทรกข้อความค้นหา';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'ใช้ \'$query\' ในที่ที่ควรแทรกข้อความที่จะแปล';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'ใช้ \'$url\' ในตำแหน่งที่ต้องการแทรก URL ของรูปภาพ';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'ต้องระบุชื่อ';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'ต้องระบุรูปแบบ URL';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'รูปแบบ URL ต้องมีตัวยึดตำแหน่ง \"$query\"';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'รูปแบบ URL ต้องมีตัวยึดตำแหน่ง \"$url\"';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'รูปแบบ URL ต้องเป็น URL ที่ถูกต้อง';

  @override
  String get advancedSettingAddSearchProviderAction => 'เพิ่ม';

  @override
  String get advancedSettingEditSearchProviderAction => 'แก้ไข';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'ลบ';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $engineName';
  }

  @override
  String get userSettingsNavApplications => 'แอปพลิเคชัน';

  @override
  String get userSettingsNavAppLogs => 'บันทึกแอป';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'นโยบายความเป็นส่วนตัวของแอป Fluxer';

  @override
  String get userSettingsTitle => 'การตั้งค่า';

  @override
  String get userSettingsCopyAppInfo => 'คัดลอกข้อมูลแอป';

  @override
  String get userSettingsNavDeveloperTools => 'เครื่องมือสำหรับนักพัฒนา';

  @override
  String get userSettingsNavLimitsConfig => 'การตั้งค่าขีดจำกัด';

  @override
  String get userSettingsNavFeatureFlags => 'ฟีเจอร์แฟล็ก';

  @override
  String get userSettingsNavHelp => 'ความช่วยเหลือและการสนับสนุน';

  @override
  String get userSettingsNavWhatsNew => 'มีอะไรใหม่';

  @override
  String get userSettingsJoinFluxerLabs => 'เข้าร่วม Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'ส่งความคิดเห็น';

  @override
  String get userSettingsNavAppLicenses => 'ใบอนุญาตแอป';

  @override
  String get userSettingsAppLicensesDescription =>
      'ซอฟต์แวร์โอเพนซอร์สที่ใช้ในแอปนี้ แอปนี้สร้างด้วย Flutter';

  @override
  String get userSettingsAppLicensesLoadError =>
      'ไม่สามารถโหลดรายการใบอนุญาตแอปได้';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ใบอนุญาต',
      one: '1 ใบอนุญาต',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'ออกจากระบบ';

  @override
  String get userSettingsLogOutConfirmTitle => 'ออกจากระบบหรือไม่';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'คุณสามารถลงชื่อเข้าใช้ได้ทุกเมื่อ';

  @override
  String get quickSwitcherTabSearch => 'ค้นหา';

  @override
  String get quickSwitcherTabFriends => 'เพื่อน';

  @override
  String get quickSwitcherSearchPlaceholder => 'ค้นหาช่อง ผู้คน หรือคอมมูนิตี้';

  @override
  String get quickSwitcherSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get quickSwitcherNoMatchesFound => 'ไม่พบผลลัพธ์';

  @override
  String get quickSwitcherEmptyHint =>
      'ลองใช้ชื่ออื่น หรือใช้คำนำหน้า @ / # / ! / * เพื่อกรองผลลัพธ์';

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
  String get quickSwitcherSectionPeople => 'ผู้คน';

  @override
  String get quickSwitcherSectionTextChannels => 'ช่องข้อความ';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ช่องเสียง';

  @override
  String get quickSwitcherSectionCommunities => 'คอมมูนิตี้';

  @override
  String get quickSwitcherHomeLabel => 'หน้าแรก';

  @override
  String get quickSwitcherDirectMessagesLabel => 'ข้อความส่วนตัว';

  @override
  String get quickSwitcherUserSettingsLabel => 'การตั้งค่าผู้ใช้';

  @override
  String get quickSwitcherNotificationsLabel => 'การแจ้งเตือน';

  @override
  String get quickSwitcherBookmarksLabel => 'บุ๊กมาร์ก';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'ลบบุ๊กมาร์ก';

  @override
  String get savedMessagesAddedToast => 'เพิ่มไปยังบุ๊กมาร์กแล้ว';

  @override
  String get savedMessagesRemovedToast => 'นำออกจากบุ๊กมาร์กแล้ว';

  @override
  String get quickSwitcherMentionsLabel => 'การกล่าวถึง';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'ยังไม่มีเพื่อน';

  @override
  String get quickSwitcherFriendsEmptyHint => 'เพิ่มเพื่อนเพื่อเริ่มต้นใช้งาน';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'ไม่มีเพื่อนที่ตรงกับการค้นหานี้';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'ลองใช้ชื่ออื่น';

  @override
  String get uiClose => 'ปิด';

  @override
  String get chatJumpToBottom => 'เลื่อนไปยังด้านล่าง';

  @override
  String get chatUnreadDividerNew => 'ใหม่';

  @override
  String get uiConfirm => 'ยืนยัน';

  @override
  String get uiUnderstood => 'รับทราบ';

  @override
  String get uiLoading => 'กำลังโหลด';

  @override
  String get uiSearch => 'ค้นหา';

  @override
  String get uiStartCall => 'เริ่มโทร';

  @override
  String get uiStartVideoCall => 'เริ่มวิดีโอคอล';

  @override
  String get uiPlay => 'เล่น';

  @override
  String get uiPause => 'หยุดชั่วคราว';

  @override
  String get uiDownload => 'ดาวน์โหลด';

  @override
  String get uiMoreActions => 'การดำเนินการเพิ่มเติม';

  @override
  String get uiUnsavedChanges => 'การเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get uiReset => 'รีเซ็ต';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'เปิดตัวเลือกสี';

  @override
  String get uiSelectPlaceholder => 'เลือก';

  @override
  String get uiSearchPlaceholder => 'ค้นหา';

  @override
  String get uiNoOptionsFound => 'ไม่พบตัวเลือก';

  @override
  String get uiDismissNotification => 'ปิดการแจ้งเตือน';

  @override
  String get uiColorPickerTitle => 'ตัวเลือกสี';

  @override
  String get mentionConfirmTitle => 'กล่าวถึงทุกคนหรือไม่?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิก $count คน ดำเนินการต่อหรือไม่?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิกที่ออนไลน์อยู่ $count คน ดำเนินการต่อหรือไม่?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิก $count คนที่มีบทบาท $roleName ต่อไปไหม';
  }

  @override
  String get mentionConfirmButton => 'กล่าวถึง';

  @override
  String get composerEmojiUnavailable => 'คุณไม่สามารถใช้อีโมจินี้ที่นี่ได้';

  @override
  String get instanceUrlLabel => 'URL อินสแตนซ์';

  @override
  String get instanceUrlPlaceholder => 'ป้อน URL อินสแตนซ์ (เช่น fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'ใช้ fluxer.com สำหรับอินสแตนซ์อย่างเป็นทางการ หรือ URL ที่ถูกต้องของอินสแตนซ์ที่โฮสต์เอง';

  @override
  String get resetToDefaultInstance => 'รีเซ็ตเป็น Fluxer';

  @override
  String get instanceConnect => 'เชื่อมต่อ';

  @override
  String get instanceConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get instanceConnectFailed => 'เชื่อมต่ออินสแตนซ์ไม่สำเร็จ';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'ไม่สามารถเชื่อมต่อกับ $domain ได้ ลองอีกครั้ง';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'ไม่สามารถอ่านการกำหนดค่าของอินสแตนซ์นี้ได้ โปรดตรวจสอบที่อยู่แล้วลองอีกครั้ง';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'อินสแตนซ์นี้ล้าสมัยเกินไปสำหรับแอปนี้ โปรดขอให้ผู้ดูแล $domain อัปเดต Fluxer';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain ใช้ Fluxer เวอร์ชันที่ใหม่กว่าแอปนี้ โปรดอัปเดตแอปแล้วลองอีกครั้ง';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain ไม่ได้ใช้การเชื่อมต่อที่ปลอดภัย (https) Fluxer จะเชื่อมต่อผ่าน http เฉพาะกับอินสแตนซ์ในเครือข่ายภายในของคุณเท่านั้น';
  }

  @override
  String get instanceCompatibilityTitle => 'ไม่สามารถใช้อินสแตนซ์นี้ได้';

  @override
  String get instanceCompatibilityRetry => 'ลองอีกครั้ง';

  @override
  String get instanceCompatibilityUpdateApp => 'อัปเดตแอป';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'ตรวจสอบหน้าสถานะเพื่อดูข้อมูลอัปเดต';

  @override
  String get instanceCompatibilityStatusPageLink => 'หน้าสถานะ';

  @override
  String get recentInstances => 'อินสแตนซ์ล่าสุด';

  @override
  String removeRecentInstance(String domain) {
    return 'นำ $domain ออกจากอินสแตนซ์ล่าสุด';
  }

  @override
  String get instanceSheetTitle => 'เชื่อมต่อกับอินสแตนซ์';

  @override
  String get changeInstance => 'เปลี่ยน';

  @override
  String get instanceConnectionRequired =>
      'เชื่อมต่อกับอินสแตนซ์เพื่อลงชื่อเข้าใช้';

  @override
  String get guildNavbarDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'สำรวจคอมมูนิตี้';

  @override
  String get discoveryExplore => 'สำรวจ';

  @override
  String get discoveryExplorePublicCommunities => 'สำรวจชุมชนสาธารณะ';

  @override
  String get discoveryListingSubheading =>
      'ต้องการลงรายการชุมชนของคุณที่นี่หรือไม่? สมัครหากคุณมีคุณสมบัติตรงตามข้อกำหนดใน การตั้งค่าชุมชน > สำรวจ';

  @override
  String get discoverySearchCommunities => 'ค้นหาคอมมูนิตี้';

  @override
  String get discoveryFilterByLanguage => 'กรองตามภาษา';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'ทุกภาษา';

  @override
  String get discoveryAllCategories => 'ทั้งหมด';

  @override
  String get discoveryCategoryGaming => 'เกม';

  @override
  String get discoveryCategoryMusic => 'เพลง';

  @override
  String get discoveryCategoryEntertainment => 'บันเทิง';

  @override
  String get discoveryCategoryEducation => 'การศึกษา';

  @override
  String get discoveryCategoryScienceAndTechnology => 'วิทยาศาสตร์และเทคโนโลยี';

  @override
  String get discoveryCategoryContentCreator => 'ผู้สร้างเนื้อหา';

  @override
  String get discoveryCategoryAnimeAndManga => 'อนิเมะและมังงะ';

  @override
  String get discoveryCategoryMoviesAndTv => 'ภาพยนตร์และทีวี';

  @override
  String get discoveryCategoryOther => 'อื่น ๆ';

  @override
  String get discoveryNoCommunitiesMatch => 'ไม่พบคอมมูนิตี้ที่ตรงกัน';

  @override
  String get discoveryJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'เข้าร่วมแล้ว';

  @override
  String discoveryOnlineCount(String count) {
    return '$count ออนไลน์';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString สมาชิก',
      one: 'สมาชิก 1 คน',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'ไม่มีคำอธิบาย';

  @override
  String get discoveryCommunities => 'คอมมูนิตี้';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'ไม่สามารถเข้าร่วมคอมมูนิตี้นี้ได้';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'เกิดข้อผิดพลาด โปรดลองอีกครั้งในภายหลัง';

  @override
  String get discoveryJoinErrorFullTitle => 'คอมมูนิตี้นี้เต็มแล้ว';

  @override
  String get discoveryJoinErrorFullMessage =>
      'คอมมูนิตี้นี้มีสมาชิกเต็มแล้ว คุณจึงเข้าร่วมตอนนี้ไม่ได้';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'คุณถึงขีดจำกัดจำนวนคอมมูนิตี้แล้ว';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'คุณเข้าร่วมคอมมูนิตี้ครบจำนวนสูงสุดแล้ว ออกจากคอมมูนิตี้หนึ่งแล้วลองอีกครั้ง';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'คุณไม่สามารถเข้าร่วมคอมมูนิตี้นี้ได้';

  @override
  String get discoveryJoinErrorBannedMessage => 'คุณถูกแบนจากคอมมูนิตี้นี้แล้ว';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'คอมมูนิตี้นี้ไม่พร้อมใช้งานแล้ว';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'คอมมูนิตี้นี้อาจออกจากหน้าสำรวจหรือปิดรับสมาชิกใหม่ไปแล้ว รีเฟรชหน้านี้แล้วจะไม่เห็นอีก';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'คุณทำเร็วเกินไป';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get guildNavbarAddCommunity => 'เพิ่มคอมมูนิตี้';

  @override
  String get guildNavbarHelp => 'ช่วยเหลือ';

  @override
  String get scrollIndicatorNew => 'ใหม่';

  @override
  String get scrollIndicatorNewMessages => 'ข้อความใหม่';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'ยุบ $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'เลือกแล้ว';

  @override
  String get guildNavbarGuildUnread => 'ยังไม่ได้อ่าน';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การกล่าวถึง',
      one: 'การกล่าวถึง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'ปิดเสียง';

  @override
  String get authShowPassword => 'แสดงรหัสผ่าน';

  @override
  String get authHidePassword => 'ซ่อนรหัสผ่าน';

  @override
  String get authCheckStillWorking => 'กำลังดำเนินการอยู่…';

  @override
  String get authVerificationFailed => 'ยืนยันตัวตนไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get chatLoadingMessages => 'กำลังโหลดข้อความ';

  @override
  String get friendsMessageFriend => 'ส่งข้อความ';

  @override
  String get friendsFriendActions => 'การดำเนินการของเพื่อน';

  @override
  String get friendsAcceptRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get friendsDeclineRequest => 'ปฏิเสธคำขอเป็นเพื่อน';

  @override
  String get friendsCancelRequest => 'ยกเลิกคำขอเป็นเพื่อน';

  @override
  String get friendsOpenInbox => 'กล่องข้อความ';

  @override
  String get friendsPageTitle => 'เพื่อนของฉัน';

  @override
  String get friendsActiveNowTitle => 'กำลังใช้งานอยู่';

  @override
  String get friendsActiveNowEmptyTitle => 'ตอนนี้เงียบจังเลย...';

  @override
  String get friendsActiveNowEmptyBody =>
      'เมื่อเพื่อนของคุณกำลังใช้งานช่องเสียง กิจกรรมของพวกเขาจะแสดงที่นี่';

  @override
  String get friendsTabOnline => 'ออนไลน์';

  @override
  String get friendsTabAll => 'ทั้งหมด';

  @override
  String get friendsTabPending => 'รอดำเนินการ';

  @override
  String get friendsTabBlocked => 'ถูกบล็อก';

  @override
  String get friendsSearchOnline => 'ค้นหาเพื่อนที่ออนไลน์';

  @override
  String get friendsSearchAll => 'ค้นหาเพื่อน';

  @override
  String get friendsSearchPending => 'ค้นหาคำขอที่รอดำเนินการ';

  @override
  String get friendsSearchBlocked => 'ค้นหาผู้ใช้ที่ถูกบล็อก';

  @override
  String get friendsEmptySearchTitle => 'ไม่มีเพื่อนที่ตรงกับการค้นหานี้';

  @override
  String get friendsEmptySearchBody => 'ลองใช้ชื่ออื่นหรือตรวจสอบการสะกด';

  @override
  String get friendsEmptyOnlineTitle => 'ไม่มีเพื่อนออนไลน์';

  @override
  String get friendsEmptyOnlineBody => 'เมื่อเพื่อนออนไลน์ จะมาปรากฏตรงนี้';

  @override
  String get friendsEmptyAllTitle => 'ยังไม่มีเพื่อน';

  @override
  String get friendsEmptyAllBody => 'ไปที่ไหนก็ต้องมีเพื่อนเยอะๆ';

  @override
  String get friendsEmptyPendingTitle => 'ไม่มีคำขอที่รอดำเนินการ';

  @override
  String get friendsEmptyPendingBody =>
      'คำขอเป็นเพื่อนที่รอดำเนินการจะแสดงที่นี่';

  @override
  String get friendsEmptyBlockedBody => 'คุณยังไม่ได้บล็อกใคร';

  @override
  String get friendsOutgoingStatus => 'คำขอเป็นเพื่อนที่ส่งไปแล้ว';

  @override
  String get friendsBlockedStatus => 'ถูกบล็อก';

  @override
  String get profileRemoveFriend => 'ลบเพื่อน';

  @override
  String get profileUnblockUser => 'เลิกบล็อกผู้ใช้';

  @override
  String get profileAcceptFriendRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get profileCancelFriendRequest => 'ยกเลิกคำขอเป็นเพื่อน';

  @override
  String get profileSendFriendRequest => 'เพิ่มเพื่อน';

  @override
  String get accountOverflowMenu => 'ตัวเลือกบัญชี';

  @override
  String get navHome => 'หน้าหลัก';

  @override
  String get navNotifications => 'การแจ้งเตือน';

  @override
  String get navYou => 'คุณ';

  @override
  String get guildFolderSettingsTitle => 'การตั้งค่าโฟลเดอร์';

  @override
  String get guildFolderNameLabel => 'ชื่อโฟลเดอร์';

  @override
  String get guildFolderColorLabel => 'สีของโฟลเดอร์';

  @override
  String get guildFolderShowIconWhenCollapsed => 'แสดงไอคอนเมื่อยุบ';

  @override
  String get guildFolderIconLabel => 'ไอคอนโฟลเดอร์';

  @override
  String get guildFolderDelete => 'ลบโฟลเดอร์';

  @override
  String get guildFolderIconFolder => 'โฟลเดอร์';

  @override
  String get guildFolderIconStar => 'ดาว';

  @override
  String get guildFolderIconHeart => 'หัวใจ';

  @override
  String get guildFolderIconBookmark => 'บุ๊กมาร์ก';

  @override
  String get guildFolderIconGameController => 'จอยเกม';

  @override
  String get guildFolderIconShield => 'โล่';

  @override
  String get guildFolderIconMusicNote => 'โน้ตเพลง';

  @override
  String get guildFolderMarkAsRead => 'ทำเครื่องหมายโฟลเดอร์ว่าอ่านแล้ว';

  @override
  String get guildBulkMuteCommunities => 'ปิดเสียงคอมมูนิตี้ทั้งหมด';

  @override
  String get guildBulkUnmuteCommunities => 'เลิกปิดเสียงคอมมูนิตี้ทั้งหมด';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'การตั้งค่าการแจ้งเตือนของคอมมูนิตี้';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'การตั้งค่าความเป็นส่วนตัวของคอมมูนิตี้';

  @override
  String get guildBulkAllowEveryoneAndHere => 'อนุญาตให้ @everyone และ @here';

  @override
  String get guildBulkAllowRoleMentions => 'อนุญาตให้กล่าวถึงบทบาท';

  @override
  String get guildBulkEnableMobilePush => 'เปิดการแจ้งเตือนแบบพุชบนมือถือ';

  @override
  String get guildBulkDisableMobilePush => 'ปิดการแจ้งเตือนบนมือถือ';

  @override
  String get guildBulkAllowDirectMessages => 'อนุญาตข้อความส่วนตัว';

  @override
  String get guildBulkBlockDirectMessages => 'บล็อกข้อความส่วนตัว';

  @override
  String get guildBulkAllowBotDirectMessages => 'อนุญาตให้บอทส่งข้อความส่วนตัว';

  @override
  String get guildBulkBlockBotDirectMessages => 'บล็อกข้อความส่วนตัวจากบอท';

  @override
  String get guildNavbarGroupDm => 'แชทกลุ่ม';

  @override
  String get guildNavbarCreateChannel => 'สร้างช่อง';

  @override
  String get guildNavbarChannelType => 'ประเภทช่อง';

  @override
  String get guildNavbarTextChannel => 'ช่องข้อความ';

  @override
  String get guildNavbarTextChannelDescription =>
      'ส่งข้อความ รูปภาพ GIF และอิโมจิ';

  @override
  String get guildNavbarVoiceChannel => 'ช่องเสียง';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'พูดคุยกันด้วยเสียง วิดีโอ และการแชร์หน้าจอ';

  @override
  String get guildNavbarLinkChannel => 'ช่องลิงก์';

  @override
  String get guildNavbarLinkChannelDescription =>
      'เข้าถึงเว็บไซต์หรือแหล่งข้อมูลภายนอกได้อย่างรวดเร็ว';

  @override
  String get guildNavbarNameLabel => 'ชื่อ';

  @override
  String get guildNavbarNewChannelHint => 'ช่องใหม่';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'เลือกประเภทช่อง';

  @override
  String get guildNavbarPrivateChannel => 'ช่องส่วนตัว';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'เฉพาะสมาชิกและบทบาทที่เลือกเท่านั้นที่จะดูช่องนี้ได้';

  @override
  String get guildNavbarAddMembersOrRoles => 'เพิ่มสมาชิกหรือบทบาท';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'ค้นหาสมาชิกหรือบทบาท';

  @override
  String get guildNavbarCreateCategory => 'สร้างหมวดหมู่';

  @override
  String get guildNavbarNewCategoryHint => 'หมวดหมู่ใหม่';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'ชวนเพื่อนมาที่ $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'ผู้รับจะถูกนำไปยัง #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get guildNavbarNoFriendsYet => 'ยังไม่มีเพื่อน';

  @override
  String get guildNavbarNoResults => 'ไม่พบผลลัพธ์';

  @override
  String get guildNavbarInviteLinkPrompt => 'หรือส่งลิงก์เชิญให้เพื่อน:';

  @override
  String get guildNavbarInviteLink => 'ลิงก์เชิญ';

  @override
  String get guildNavbarCopy => 'คัดลอก';

  @override
  String get guildNavbarCopied => 'คัดลอกแล้ว!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'ลิงก์เชิญของคุณจะหมดอายุใน 7 วัน';

  @override
  String get guildNavbarInviteNeverExpires => 'ลิงก์เชิญนี้จะไม่มีวันหมดอายุ';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'ลิงก์เชิญของคุณจะหมดอายุใน $duration';
  }

  @override
  String get guildNavbarEditInviteLink => 'แก้ไขลิงก์เชิญ';

  @override
  String get guildNavbarInviteLinkSettings => 'การตั้งค่าลิงก์เชิญ';

  @override
  String get guildNavbarExpireAfter => 'หมดอายุใน';

  @override
  String get guildNavbarMaxUses => 'จำนวนครั้งที่ใช้ได้สูงสุด';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'ให้สิทธิ์เข้าเป็นสมาชิกชั่วคราว';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'สมาชิกจะถูกลบออกเมื่อออฟไลน์ เว้นแต่จะได้รับมอบหมายบทบาท';

  @override
  String get guildNavbarCreateNewLink => 'สร้างลิงก์ใหม่';

  @override
  String get guildNavbarSent => 'ส่งแล้ว';

  @override
  String get guildNavbarInvite => 'เชิญ';

  @override
  String get guildNavbarLeaveCommunityTitle => 'ออกจากคอมมูนิตี้';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการออกจากชุมชนนี้? คุณจะไม่สามารถดูข้อความใดๆ ได้อีกต่อไป';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'ออกจากคอมมูนิตี้';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในคอมมูนิตี้นี้ใช่หรือไม่';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'ลบข้อความทั้งหมดที่คุณส่งที่นี่อย่างถาวร ในทุกช่อง จะไม่สามารถยกเลิกได้';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'ลบข้อความของฉัน';

  @override
  String get guildNavbarDeletedYourMessages => 'ลบข้อความของคุณแล้ว';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'ลบข้อความของคุณไม่ได้';

  @override
  String get guildNavbarRemoveOverride => 'ลบการตั้งค่าเฉพาะ';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'ปิดเสียงจนถึง $formattedDate';
  }

  @override
  String get channelMutedHint => 'ปิดเสียงอยู่';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'เข้าถึงได้โดยเจ้าหน้าที่ $productName เท่านั้น';
  }

  @override
  String get guildNavbarInvitesPaused => 'ขณะนี้ปิดรับคำเชิญในคอมมูนิตี้นี้';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'ระงับคำเชิญชั่วคราวหลังจากการโจมตีที่น่าสงสัย';

  @override
  String get guildNavbarDurationNever => 'ไม่หมดอายุ';

  @override
  String get guildNavbarDuration30Minutes => '30 นาที';

  @override
  String get guildNavbarDuration1Hour => '1 ชั่วโมง';

  @override
  String get guildNavbarDuration6Hours => '6 ชั่วโมง';

  @override
  String get guildNavbarDuration12Hours => '12 ชั่วโมง';

  @override
  String get guildNavbarDuration1Day => '1 วัน';

  @override
  String get guildNavbarDuration7Days => '7 วัน';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count วินาที';
  }

  @override
  String get guildNavbarNever => 'ไม่เลย';

  @override
  String get guildNavbarNoLimit => 'ไม่จำกัด';

  @override
  String get guildNavbarOneUse => 'ใช้ได้ 1 ครั้ง';

  @override
  String guildNavbarUses(int count) {
    return '$count ครั้ง';
  }

  @override
  String get guildMenuMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get guildMenuInviteMembers => 'เชิญสมาชิก';

  @override
  String get guildMenuCommunitySettings => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildMenuEditCommunityProfile => 'แก้ไขโปรไฟล์คอมมูนิตี้';

  @override
  String get guildMenuUnmuteCommunity => 'เลิกปิดเสียงคอมมูนิตี้';

  @override
  String get guildMenuMuteCommunity => 'ปิดเสียงคอมมูนิตี้';

  @override
  String get guildMenuHideMutedChannels => 'ซ่อนช่องที่ปิดเสียง';

  @override
  String get guildMenuDebugCommunity => 'ดีบักคอมมูนิตี้';

  @override
  String get guildMenuCopyCommunityId => 'คัดลอก ID คอมมูนิตี้';

  @override
  String get guildMenuReportCommunity => 'รายงานคอมมูนิตี้';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'จนถึง $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'ทั่วไป';

  @override
  String get guildMenuSettingsRoles => 'บทบาทและสิทธิ์';

  @override
  String get guildMenuSettingsEmoji => 'อิโมจิ';

  @override
  String get guildMenuSettingsStickers => 'สติกเกอร์';

  @override
  String get guildMenuSettingsSafetyModeration => 'ความปลอดภัยและการกลั่นกรอง';

  @override
  String get guildMenuSettingsActivityLog => 'บันทึกกิจกรรม';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'สำรวจ';

  @override
  String get guildMenuSettingsMembers => 'สมาชิก';

  @override
  String get guildMenuSettingsInviteLinks => 'คำเชิญ';

  @override
  String get guildMenuSettingsBans => 'การแบน';

  @override
  String get guildMenuSettingsChannels => 'ช่อง';

  @override
  String get guildSettingsNoPermission => 'คุณไม่มีสิทธิ์ดูแท็บการตั้งค่านี้';

  @override
  String get guildSettingsOverviewIconTitle => 'ไอคอน';

  @override
  String get guildSettingsOverviewBannerTitle => 'แบนเนอร์';

  @override
  String get guildSettingsOverviewNameTitle => 'ชื่อ';

  @override
  String get guildSettingsOverviewNameHint => 'คอมมูนิตี้สุดเจ๋งของฉัน';

  @override
  String get guildSettingsCreateRole => 'สร้างบทบาท';

  @override
  String get guildSettingsRolesListTitle => 'บทบาท';

  @override
  String get guildSettingsRolesNewRole => 'บทบาทใหม่';

  @override
  String get guildSettingsRolesDeleteRole => 'ลบบทบาท';

  @override
  String get guildSettingsRolesBackToRoles => 'กลับไปที่บทบาท';

  @override
  String get guildSettingsBackToSettings => 'กลับไปที่การตั้งค่า';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'แก้ไข \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'ตั้งค่าบทบาทและสิทธิ์';

  @override
  String get guildSettingsRolesDisplaySection => 'การแสดงผล';

  @override
  String get guildSettingsRolesRoleName => 'ชื่อบทบาท';

  @override
  String get guildSettingsRolesRoleColor => 'สีของบทบาท';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'พิมพ์สี (hex, rgb(), hsl() หรือชื่อ) หรือใช้เครื่องมือเลือกสี';

  @override
  String get guildSettingsRolesShowSeparately => 'แสดงบทบาทนี้แยกต่างหาก';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'แสดงสมาชิกที่มีบทบาทนี้ในส่วนของตนเองในรายการสมาชิก';

  @override
  String get guildSettingsRolesAllowMentions => 'อนุญาตให้กล่าวถึงบทบาทนี้';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'สมาชิกที่มีสิทธิ์ \"$permission\" สามารถกล่าวถึงบทบาทได้เสมอ โดยไม่คำนึงถึงการตั้งค่านี้';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'ไอคอนบทบาท';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'อัปโหลดรูปภาพหรือเลือกอิโมจิ ข้างชื่อสมาชิกจะแสดงไอคอนของบทบาทสูงสุดที่มีไอคอน';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats ขนาดอย่างน้อย $minimumSize ไม่เกิน $maxSize';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'อัปโหลดไอคอนบทบาท';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'ไอคอนบทบาทปัจจุบัน $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'ไอคอนบทบาทปัจจุบัน รูปภาพที่อัปโหลด';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'เลือกอิโมจิ';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'อัปโหลดรูปภาพ';

  @override
  String get guildSettingsRolesRoleIconRemove => 'ลบไอคอน';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหว ใช้ภาพนิ่งแทน';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'ไม่รองรับไฟล์ประเภทนี้ ประเภทที่รองรับคือ $formats';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'โหลดรูปภาพนี้ไม่ได้ ลองใช้รูปอื่น';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'ลักษณะการแสดงผลของข้อความ';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'ไอคอนบทบาท $roleName';
  }

  @override
  String get roleIconCropTitle => 'ครอบตัดไอคอนบทบาท';

  @override
  String get roleIconCropSave => 'บันทึกไอคอน';

  @override
  String get roleIconCropSkip => 'ข้ามการครอบตัด';

  @override
  String get roleIconCropFailed => 'ครอบตัดไอคอนไม่สำเร็จ ลองอีกครั้ง';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'ลากเพื่อปรับตำแหน่งไอคอนบทบาท และใช้ล้อเลื่อนเมาส์หรือบีบนิ้วเพื่อซูม ขนาดขั้นต่ำที่แนะนำคือ $minimumWidth×$minimumHeight พิกเซล';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'ใช้ปุ่มนี้เพื่อล้างสิทธิ์ทั้งหมดอย่างรวดเร็ว';

  @override
  String get guildSettingsRolesClearPermissions => 'ล้างสิทธิ์';

  @override
  String get guildSettingsRolesPermissionsSection => 'สิทธิ์';

  @override
  String get guildSettingsRolesSearchPermissions => 'ค้นหาสิทธิ์';

  @override
  String get guildSettingsRolesDenseLayout => 'เลย์เอาต์กระชับ';

  @override
  String get guildSettingsRolesComfyLayout => 'เลย์เอาต์ที่ดูสบายตา';

  @override
  String get guildSettingsRolesSingleColumn => 'คอลัมน์เดียว';

  @override
  String get guildSettingsRolesTwoColumns => 'สองคอลัมน์';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'ไม่พบสิทธิ์';

  @override
  String get guildSettingsRolesHoistOrder => 'ลำดับการแสดงแยก';

  @override
  String get guildSettingsRolesResetHoistOrder => 'รีเซ็ตเป็นค่าเริ่มต้น';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'ลากบทบาทเพื่อจัดเรียงลำดับการแสดงในรายการสมาชิก';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'ไม่มีบทบาทที่แสดงแยกกัน เปิดใช้ \"แสดงบทบาทนี้แยกกัน\" ในบทบาทเพื่อดูที่นี่';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อแก้ไขสิทธิ์เหล่านี้';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'คุณไม่สามารถแก้ไขบทบาทที่เท่ากันหรือสูงกว่าบทบาทสูงสุดของคุณได้';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'คุณไม่สามารถให้สิทธิ์ที่คุณไม่มีได้';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'คุณไม่สามารถลบสิทธิ์นี้ได้ เนื่องจากจะเป็นการลบสิทธิ์ออกจากตัวคุณเอง';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'อัปเดตบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesCreatedSuccess => 'สร้างบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesDeletedSuccess => 'ลบบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'ลำดับการแสดงแยกกลับเป็นค่าเริ่มต้นแล้ว';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'ต้องระบุชื่อบทบาท';

  @override
  String get guildSettingsRolesNameRequiredBody => 'ตั้งชื่อบทบาทก่อนบันทึก';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'สร้างบทบาทไม่ได้';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'อัปเดตบทบาทไม่ได้';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'ลบบทบาทไม่ได้';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" ลบไม่ได้ ลองอีกครั้ง';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'รีเซ็ตลำดับการแสดงแยกไม่สำเร็จ';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'ลองอีกครั้งในอีกสักครู่';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบสิทธิ์ $name สมาชิกทุกคนที่มีสิทธิ์นี้จะไม่มีสิทธิ์อีกต่อไป';
  }

  @override
  String get permissionCategoryCommunityWide => 'ทั้งคอมมูนิตี้';

  @override
  String get permissionCategoryMessagesMedia => 'ข้อความและสื่อ';

  @override
  String get permissionCategoryModeration => 'การดูแล';

  @override
  String get permissionCategoryChannelAccess => 'การเข้าถึงช่อง';

  @override
  String get permissionCategoryChannelManagement => 'การจัดการช่อง';

  @override
  String get permissionCategoryAudioVideo => 'เสียงและวิดีโอ';

  @override
  String get permissionAdministrator => 'ผู้ดูแลระบบ';

  @override
  String get permissionAdministratorDescription =>
      'ให้สิทธิ์ทั้งหมดและข้ามข้อจำกัดของช่อง มีความละเอียดอ่อนสูง';

  @override
  String get permissionViewActivityLog => 'ดูบันทึกกิจกรรม';

  @override
  String get permissionViewActivityLogDescription =>
      'อ่านบันทึกกิจกรรมของคอมมูนิตี้เกี่ยวกับการเปลี่ยนแปลงและการดำเนินการดูแล';

  @override
  String get permissionManageCommunity => 'จัดการคอมมูนิตี้';

  @override
  String get permissionManageCommunityDescription =>
      'แก้ไขการตั้งค่าทั่วไป เช่น ชื่อ คำอธิบาย และไอคอน';

  @override
  String get permissionManageRoles => 'จัดการบทบาท';

  @override
  String get permissionManageRolesDescription =>
      'สร้าง แก้ไข หรือลบบทบาทที่ต่ำกว่าบทบาทสูงสุดของคุณ รวมถึงแก้ไขการแทนที่สิทธิ์ช่องได้ด้วย';

  @override
  String get permissionManageChannels => 'จัดการช่อง';

  @override
  String get permissionManageChannel => 'จัดการช่อง';

  @override
  String get permissionManageChannelDescription =>
      'เปลี่ยนชื่อและแก้ไขการตั้งค่าช่องนี้';

  @override
  String get permissionManagePermissions => 'จัดการสิทธิ์';

  @override
  String get permissionManagePermissionsDescription =>
      'แก้ไขการแทนที่สิทธิ์สำหรับบทบาทและสมาชิกในช่องนี้';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'สร้าง แก้ไข หรือลบ webhook สำหรับช่องนี้';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'ดูรายชื่อสมาชิกของช่องนี้';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'จัดการลิงก์เชิญสำหรับช่องนี้';

  @override
  String get permissionOverwriteDeny => 'ปฏิเสธ';

  @override
  String get permissionOverwriteInherit => 'เป็นกลาง (สืบทอดค่า)';

  @override
  String get permissionOverwriteAllow => 'อนุญาต';

  @override
  String get permissionOverwriteSetAllHelp =>
      'ใช้ปุ่มเหล่านี้เพื่อตั้งค่าสิทธิ์ทั้งหมดอย่างรวดเร็ว';

  @override
  String get permissionManageChannelsDescription =>
      'สร้าง แก้ไข หรือลบช่องและหมวดหมู่';

  @override
  String get permissionKickMembers => 'เตะสมาชิกออก';

  @override
  String get permissionBanMembers => 'แบนสมาชิก';

  @override
  String get permissionCreateInviteLinks => 'สร้างลิงก์เชิญ';

  @override
  String get permissionChangeOwnNickname => 'เปลี่ยนชื่อเล่นของตัวเอง';

  @override
  String get permissionChangeOwnNicknameDescription => 'อัปเดตชื่อเล่นของคุณ';

  @override
  String get permissionManageNicknames => 'จัดการชื่อเล่น';

  @override
  String get permissionManageNicknamesDescription =>
      'เปลี่ยนชื่อเล่นของสมาชิกคนอื่น';

  @override
  String get permissionCreateEmojiStickers => 'สร้างอิโมจิและสติกเกอร์';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'อัปโหลดอิโมจิและสติกเกอร์ใหม่ รวมถึงจัดการผลงานของคุณเอง';

  @override
  String get permissionManageEmojiStickers => 'จัดการอิโมจิและสติกเกอร์';

  @override
  String get permissionManageEmojiStickersDescription =>
      'แก้ไขหรือลบอิโมจิและสติกเกอร์ที่สมาชิกคนอื่นสร้างไว้';

  @override
  String get permissionManageWebhooks => 'จัดการ webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'สร้าง แก้ไข หรือลบ webhook';

  @override
  String get permissionSendMessages => 'ส่งข้อความ';

  @override
  String get permissionSendTtsMessages => 'ส่งข้อความ TTS';

  @override
  String get permissionSendTtsMessagesDescription => 'ส่งข้อความเสียงพูด';

  @override
  String get permissionManageMessages => 'จัดการข้อความ';

  @override
  String get permissionManageMessagesDescription =>
      'ลบข้อความของสมาชิกคนอื่นได้ การปักหมุดข้อความจะถูกควบคุมแยกต่างหาก';

  @override
  String get permissionPinMessages => 'ปักหมุดข้อความ';

  @override
  String get permissionEmbedLinks => 'ฝังลิงก์';

  @override
  String get permissionAttachFiles => 'แนบไฟล์';

  @override
  String get permissionMentionEveryone => 'ใช้ @everyone/@here และ @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'กล่าวถึงทุกคนหรือบทบาทใดก็ได้ (แม้ว่าบทบาทนั้นจะไม่ได้ตั้งค่าให้กล่าวถึงได้ก็ตาม)';

  @override
  String get permissionUseExternalEmoji => 'ใช้อิโมจิจากภายนอก';

  @override
  String get permissionUseExternalEmojiDescription =>
      'ใช้อิโมจิจากคอมมูนิตี้อื่น';

  @override
  String get permissionUseExternalStickers => 'ใช้สติกเกอร์จากภายนอก';

  @override
  String get permissionAddReactions => 'เพิ่มรีแอ็กชัน';

  @override
  String get permissionAddReactionsDescription =>
      'เพิ่มรีแอ็กชันใหม่ให้ข้อความ';

  @override
  String get permissionBypassSlowmode => 'ข้ามโหมดจำกัดเวลา';

  @override
  String get permissionBypassSlowmodeDescription =>
      'ข้ามการจำกัดอัตราการส่งข้อความของแต่ละช่อง';

  @override
  String get permissionTimeOutMembers => 'พักการใช้งานสมาชิกชั่วคราว';

  @override
  String get permissionTimeOutMembersDescription =>
      'ระงับไม่ให้สมาชิกส่งข้อความ แสดงรีแอ็กชัน และเข้าร่วมช่องเสียงตามระยะเวลาที่กำหนด';

  @override
  String get permissionViewChannel => 'ดูช่อง';

  @override
  String get permissionViewChannelMembers => 'ดูสมาชิกช่อง';

  @override
  String get permissionViewChannelMembersDescription =>
      'ดูรายชื่อสมาชิกของช่องต่างๆ ในคอมมูนิตี้นี้';

  @override
  String get permissionConnect => 'เชื่อมต่อ';

  @override
  String get permissionSpeak => 'พูด';

  @override
  String get permissionStreamVideo => 'สตรีมวิดีโอ';

  @override
  String get permissionUseVoiceActivity => 'ใช้การตรวจจับเสียงพูด';

  @override
  String get permissionUseVoiceActivityDescription =>
      'หากไม่มีสิทธิ์นี้ จะต้องใช้การกดเพื่อพูด';

  @override
  String get permissionPrioritySpeaker => 'ผู้พูดสำคัญ';

  @override
  String get permissionMuteMembers => 'ปิดไมโครโฟนของสมาชิก';

  @override
  String get permissionDeafenMembers => 'ปิดเสียงทั้งหมดของสมาชิก';

  @override
  String get permissionMoveMembers => 'ย้ายสมาชิก';

  @override
  String get permissionMoveMembersDescription =>
      'ลากสมาชิกไปยังช่องอื่นที่พวกเขาสามารถเข้าถึงได้';

  @override
  String get permissionSetVoiceRegion => 'ตั้งค่าภูมิภาคเสียง';

  @override
  String get permissionManageThreads => 'จัดการเธรด';

  @override
  String get permissionManageThreadsDescription =>
      'เปลี่ยนชื่อ เก็บถาวร ล็อก และลบเธรด ตั้งค่าโหมดจำกัดเวลา และดูเธรดส่วนตัว';

  @override
  String get permissionCreatePublicThreads => 'สร้างเธรดสาธารณะ';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'เริ่มเธรดที่ทุกคนที่ดูช่องได้สามารถมองเห็น';

  @override
  String get permissionCreatePrivateThreads => 'สร้างเธรดส่วนตัว';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'เริ่มเธรดสำหรับผู้ที่ได้รับเชิญเท่านั้น';

  @override
  String get permissionSendMessagesInThreads => 'ส่งข้อความในเธรด';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'ส่งข้อความในเธรดและโพสต์ฟอรัม';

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
  String get threadErrorArchived => 'เธรดนี้ถูกเก็บถาวรแล้ว';

  @override
  String get threadErrorLocked =>
      'เธรดนี้ถูกล็อก เฉพาะผู้ดูแลเท่านั้นที่โพสต์หรือเปิดใหม่ได้';

  @override
  String get threadErrorAlreadyCreated => 'มีเธรดสำหรับข้อความนี้อยู่แล้ว';

  @override
  String get threadErrorMaxActiveThreads =>
      'คอมมูนิตี้นี้มีเธรดที่ใช้งานอยู่ครบจำนวนสูงสุดแล้ว';

  @override
  String get threadErrorMaxMembers => 'เธรดนี้มีสมาชิกครบจำนวนสูงสุดแล้ว';

  @override
  String get threadErrorMaxPinnedPosts =>
      'ปักหมุดโพสต์ได้เพียงหนึ่งโพสต์ในฟอรัมนี้';

  @override
  String get threadErrorMaxForumTags => 'ฟอรัมมีแท็กได้สูงสุด 20 แท็ก';

  @override
  String get threadErrorTagNamesUnique => 'ชื่อแท็กต้องไม่ซ้ำกัน';

  @override
  String get threadErrorNoTagsForEveryone =>
      'เพิ่มแท็กที่ทุกคนใช้ได้ก่อนกำหนดให้ต้องใส่แท็ก';

  @override
  String get threadErrorTagRequired =>
      'เลือกแท็กอย่างน้อยหนึ่งแท็กสำหรับโพสต์นี้';

  @override
  String get threadErrorUnknownTag => 'แท็กที่เลือกไว้บางแท็กไม่มีอยู่แล้ว';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'การตั้งค่าการแจ้งเตือนเหล่านั้นใช้กับเธรดไม่ได้';

  @override
  String get threadErrorSearchIndexNotReady =>
      'โพสต์ยังอยู่ระหว่างการจัดทำดัชนี โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get threadErrorInvalidChannelType =>
      'การดำเนินการนี้ไม่พร้อมใช้งานในช่องนี้';

  @override
  String get threadCreate => 'สร้างเธรด';

  @override
  String get threadName => 'ชื่อเธรด';

  @override
  String get threadNameRequired => 'โปรดตั้งชื่อเธรด';

  @override
  String get threadNewThreadPlaceholder => 'เธรดใหม่';

  @override
  String get threadPrivate => 'เธรดส่วนตัว';

  @override
  String get threadPrivateDescription =>
      'เฉพาะผู้ที่คุณเชิญและผู้ดูแลเท่านั้นที่สามารถเห็นเธรดนี้ได้';

  @override
  String get threadStarterMessage => 'ข้อความ';

  @override
  String get threadStarterMessagePlaceholder =>
      'พิมพ์ข้อความเพื่อเริ่มการสนทนา!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'คุณสามารถเริ่มเธรดใหม่ได้ในอีก $seconds วินาที',
      one: 'คุณสามารถเริ่มเธรดใหม่ได้ในอีก 1 วินาที',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'ไม่สามารถสร้างเธรดได้: $detail';
  }

  @override
  String get threadBrowserTitle => 'เธรด';

  @override
  String get threadBrowserActive => 'ใช้งานอยู่';

  @override
  String get threadBrowserArchived => 'ปิดแล้ว';

  @override
  String get threadBrowserJoined => 'เข้าร่วมแล้ว';

  @override
  String get threadBrowserOtherActive => 'เธรดอื่นที่ใช้งานอยู่';

  @override
  String get threadBrowserPublic => 'เธรดสาธารณะ';

  @override
  String get threadBrowserPrivate => 'เธรดส่วนตัว';

  @override
  String get threadBrowserEmpty =>
      'ไม่มีเธรด จดจ่อกับบทสนทนาได้ด้วยเธรด ซึ่งเป็นช่องข้อความชั่วคราว';

  @override
  String get threadBrowserArchivedEmpty => 'ไม่มีเธรดที่ปิดแล้ว';

  @override
  String get threadBrowserLoadMore => 'โหลดเพิ่มเติม';

  @override
  String get threadBrowserSearch => 'ค้นหาเธรด';

  @override
  String get threadBrowserSearchEmpty => 'ไม่พบเธรดที่ตรงกัน';

  @override
  String get threadBrowserSearchEmptyHint =>
      'ลองใช้ชื่ออื่น หรือตรวจสอบแท็บอื่น';

  @override
  String get threadBrowserSearchFailed =>
      'ไม่สามารถค้นหาเธรดได้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get threadBrowserSearchIndexing =>
      'กำลังเตรียมการค้นหาสำหรับคอมมูนิตี้นี้ จะลองอีกครั้งในอีกสักครู่...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความ',
      one: '1 ข้อความ',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'บทบาทที่ถูกกล่าวถึงบางบทบาทไม่ได้ถูกเพิ่มเข้าในเธรดนี้';

  @override
  String get threadMembers => 'สมาชิกเธรด';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สมาชิก $count คน',
      one: 'สมาชิก 1 คน',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'ยังไม่มีใครเข้าร่วมเธรดนี้';

  @override
  String threadRemoveMember(String name) {
    return 'นำ $name ออกจากเธรด';
  }

  @override
  String get threadJoin => 'เข้าร่วมเธรด';

  @override
  String get threadLeave => 'ออกจากเธรด';

  @override
  String get threadJoinNotice =>
      'เข้าร่วมเธรดนี้เพื่อติดตามในรายการช่องของคุณและรับการแจ้งเตือน';

  @override
  String get threadArchivedNotice =>
      'เธรดนี้ถูกปิดแล้ว การส่งข้อความจะเปิดเธรดนี้อีกครั้ง';

  @override
  String get threadLockedNotice =>
      'เธรดนี้ถูกล็อกแล้ว เฉพาะผู้ดูแลเท่านั้นที่สามารถส่งข้อความได้';

  @override
  String get threadArchive => 'ปิดเธรด';

  @override
  String get threadUnarchive => 'เปิดเธรดอีกครั้ง';

  @override
  String get threadLock => 'ล็อกเธรด';

  @override
  String get threadUnlock => 'ปลดล็อกเธรด';

  @override
  String get threadDelete => 'ลบเธรด';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $threadName การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get threadDeleted => 'ลบเธรดแล้ว';

  @override
  String get threadMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get threadMute => 'ปิดเสียงเธรด';

  @override
  String get threadUnmute => 'เลิกปิดเสียงเธรด';

  @override
  String get threadMuted => 'ปิดเสียงเธรดแล้ว';

  @override
  String get threadUnmuted => 'เลิกปิดเสียงเธรดแล้ว';

  @override
  String get threadNotificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String get threadNotificationParentDefault => 'ใช้ค่าเริ่มต้นของช่อง';

  @override
  String get threadCopyLink => 'คัดลอกลิงก์';

  @override
  String get threadCopyId => 'คัดลอกรหัสเธรด';

  @override
  String get threadMoreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get threadSettings => 'การตั้งค่าเธรด';

  @override
  String get threadSettingsSaved => 'บันทึกการตั้งค่าเธรดแล้ว';

  @override
  String get threadAutoArchive => 'ซ่อนหลังไม่ใช้งาน';

  @override
  String get threadAutoArchiveDescription =>
      'เธรดจะไม่แสดงในรายการช่องอีกหลังจากไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get threadDefaultAutoArchive =>
      'ค่าเริ่มต้นการซ่อนเมื่อไม่มีการใช้งาน';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'เธรดใหม่จะไม่แสดงในรายการช่องอีกหลังจากไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get threadDefaultSlowmode => 'โหมดหน่วงเวลาเริ่มต้นของเธรด';

  @override
  String get threadAutoArchiveOneHour => '1 ชั่วโมง';

  @override
  String get threadAutoArchiveOneDay => '24 ชั่วโมง';

  @override
  String get threadAutoArchiveThreeDays => '3 วัน';

  @override
  String get threadAutoArchiveOneWeek => '1 สัปดาห์';

  @override
  String get threadInvitable => 'อนุญาตให้ทุกคนเชิญได้';

  @override
  String get threadInvitableDescription =>
      'สมาชิกของเธรดส่วนตัวนี้สามารถเพิ่มผู้อื่นได้';

  @override
  String threadStartedBy(String name) {
    return 'เริ่มโดย $name';
  }

  @override
  String get threadStarterDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username เริ่มเธรด: $threadLink ดู$allThreadsLink';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'เธรดทั้งหมด';

  @override
  String get systemThreadCreatedThreadFallback => 'เธรด';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username เริ่มเธรด';
  }

  @override
  String get guildSettingsEmojiEmpty => 'ยังไม่มีอิโมจิที่กำหนดเอง';

  @override
  String get guildSettingsStickersEmpty => 'ยังไม่มีสติกเกอร์ที่กำหนดเอง';

  @override
  String get guildSettingsModerationVerificationTitle => 'การยืนยันตัวตนสมาชิก';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'เลือกสิ่งที่สมาชิกต้องมีก่อนที่จะโพสต์หรือส่งข้อความส่วนตัวถึงสมาชิกในคอมมูนิตี้ได้';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'สมาชิกที่มีบทบาทสามารถข้ามการตรวจสอบเหล่านี้ได้ สำหรับพื้นที่สาธารณะ เราแนะนำให้เปิดใช้งานการยืนยัน';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'คอมมูนิตี้ที่แสดงในหน้าสำรวจต้องมีการยืนยันอีเมลเป็นอย่างน้อย คุณจะเลือก \"ไม่มี\" ไม่ได้ขณะที่คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจ';

  @override
  String get guildSettingsModerationMatureTitle =>
      'เนื้อหาสำหรับผู้ใหญ่และคำเตือนเนื้อหา';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'กำหนดการติดป้ายเนื้อหาสำหรับผู้ใหญ่และการเตือนเนื้อหาที่เป็นทางเลือกสำหรับสมาชิก';

  @override
  String get guildSettingsModerationMatureToggle => 'เนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'ทำเครื่องหมายว่าชุมชนนี้มีเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsVerificationNone => 'ไม่มี';

  @override
  String get guildSettingsVerificationNoneDescription => 'ไม่ต้องยืนยันตัวตน';

  @override
  String get guildSettingsVerificationLow => 'ต่ำ';

  @override
  String get guildSettingsVerificationLowDescription =>
      'ต้องมีที่อยู่อีเมลที่ยืนยันแล้ว';

  @override
  String get guildSettingsVerificationMedium => 'ปานกลาง';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'ต้องมีที่อยู่อีเมลที่ยืนยันแล้ว และบัญชีที่มีอายุอย่างน้อย 5 นาที';

  @override
  String get guildSettingsVerificationHigh => 'สูง';

  @override
  String get guildSettingsVerificationHighDescription =>
      'ต้องมีทุกอย่างเหมือนระดับกลาง และเป็นสมาชิกของคอมมูนิตี้มาแล้วอย่างน้อย 10 นาที';

  @override
  String get guildSettingsAuditLogDescription =>
      'ติดตามการดำเนินการของผู้ดูแลทั่วทั้งคอมมูนิตี้';

  @override
  String get guildSettingsAuditLogEmpty => 'ยังไม่มีบันทึก';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'การดำเนินการดูแลและการเปลี่ยนแปลงคอมมูนิตี้จะแสดงที่นี่';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'ผู้ใช้ทั้งหมด';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'ทุกการกระทำ';

  @override
  String get guildSettingsAuditLogNoReason => 'ไม่มีการระบุเหตุผล';

  @override
  String get guildSettingsAuditLogUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get guildSettingsAuditLogReason => 'เหตุผล';

  @override
  String get guildSettingsAuditLogSomeone => 'ใครบางคน';

  @override
  String get guildSettingsAuditLogSomething => 'บางสิ่งบางอย่าง';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'เอนทิตีที่ไม่รู้จัก';

  @override
  String get guildSettingsAuditLogNothing => 'ไม่มีอะไร';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'เป้าหมายที่ไม่รู้จัก';

  @override
  String get auditLogActionGuildUpdate => 'อัปเดตคอมมูนิตี้แล้ว';

  @override
  String get auditLogActionChannelCreate => 'สร้างช่องแล้ว';

  @override
  String get auditLogActionChannelUpdate => 'อัปเดตช่องแล้ว';

  @override
  String get auditLogActionChannelDelete => 'ช่องถูกลบแล้ว';

  @override
  String get auditLogActionThreadCreate => 'สร้างเธรดแล้ว';

  @override
  String get auditLogActionThreadUpdate => 'อัปเดตเธรดแล้ว';

  @override
  String get auditLogActionThreadDelete => 'ลบเธรดแล้ว';

  @override
  String get auditLogActionChannelOverwriteCreate => 'เพิ่มการเขียนทับช่อง';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'อัปเดตการเขียนทับช่อง';

  @override
  String get auditLogActionChannelOverwriteDelete => 'ลบการเขียนทับช่อง';

  @override
  String get auditLogActionMemberKick => 'เตะสมาชิกออกแล้ว';

  @override
  String get auditLogActionMemberPrune => 'สมาชิกถูกลบ';

  @override
  String get auditLogActionMemberBanAdd => 'แบนสมาชิกแล้ว';

  @override
  String get auditLogActionMemberBanRemove => 'ยกเลิกแบนสมาชิกแล้ว';

  @override
  String get auditLogActionMemberUpdate => 'อัปเดตสมาชิกแล้ว';

  @override
  String get auditLogActionMemberRoleUpdate => 'อัปเดตบทบาทสมาชิกแล้ว';

  @override
  String get auditLogActionMemberMove => 'ย้ายสมาชิกแล้ว';

  @override
  String get auditLogActionMemberDisconnect => 'ตัดการเชื่อมต่อสมาชิกแล้ว';

  @override
  String get auditLogActionBotAdd => 'เพิ่มบอทแล้ว';

  @override
  String get auditLogActionRoleCreate => 'สร้างบทบาทแล้ว';

  @override
  String get auditLogActionRoleUpdate => 'อัปเดตบทบาทแล้ว';

  @override
  String get auditLogActionRoleDelete => 'ลบบทบาทแล้ว';

  @override
  String get auditLogActionInviteCreate => 'สร้างคำเชิญแล้ว';

  @override
  String get auditLogActionInviteUpdate => 'อัปเดตคำเชิญแล้ว';

  @override
  String get auditLogActionInviteDelete => 'ลบคำเชิญแล้ว';

  @override
  String get auditLogActionWebhookCreate => 'สร้าง webhook แล้ว';

  @override
  String get auditLogActionWebhookUpdate => 'อัปเดต webhook แล้ว';

  @override
  String get auditLogActionWebhookDelete => 'ลบ webhook แล้ว';

  @override
  String get auditLogActionEmojiCreate => 'สร้างอิโมจิแล้ว';

  @override
  String get auditLogActionEmojiUpdate => 'อัปเดตอิโมจิแล้ว';

  @override
  String get auditLogActionEmojiDelete => 'ลบอิโมจิแล้ว';

  @override
  String get auditLogActionStickerCreate => 'สร้างสติกเกอร์แล้ว';

  @override
  String get auditLogActionStickerUpdate => 'อัปเดตสติกเกอร์แล้ว';

  @override
  String get auditLogActionStickerDelete => 'ลบสติกเกอร์แล้ว';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'ลบข้อความแล้ว';

  @override
  String get auditLogActionMessageBulkDelete => 'ลบข้อความหลายรายการแล้ว';

  @override
  String get auditLogActionMessagePin => 'ปักหมุดข้อความแล้ว';

  @override
  String get auditLogActionMessageUnpin => 'เลิกปักหมุดข้อความแล้ว';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor อัปเดตการตั้งค่าชุมชนแล้ว';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor สร้างช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor อัปเดตช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor ลบช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor เริ่มเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor อัปเดตเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor ลบเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor เพิ่มสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor เพิ่มสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor อัปเดตสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor อัปเดตสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor ลบสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ลบสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor เตะ $target ออกแล้ว';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor แบน $target แล้ว';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor เลิกแบน $target แล้ว';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor อัปเดต $target แล้ว';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor อัปเดตบทบาทสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor ลบสมาชิกที่ไม่มีความเคลื่อนไหวแล้ว';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor ลบสมาชิกที่ไม่มีความเคลื่อนไหวเป็นเวลา $days วันแล้ว';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor ย้าย $target ไปยังช่องเสียงอื่นแล้ว';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ย้าย $target ไปยังช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ตัดการเชื่อมต่อเสียงของ $target แล้ว';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor เพิ่มบอท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor สร้างบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor อัปเดตบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor ลบบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor สร้างคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor สร้างคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor อัปเดตคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor อัปเดตคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor ลบคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ลบคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor สร้างเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor อัปเดตเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor ลบเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor เพิ่มอิโมจิ $target';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor อัปเดตอิโมจิ $target';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor ลบอิโมจิ $target';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor เพิ่มสติกเกอร์ $target';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor อัปเดตสติกเกอร์ $target';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor ลบสติกเกอร์ $target';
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
    return '$actor ลบข้อความ';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor ลบข้อความใน $channel';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor ลบข้อความหลายรายการ';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor ลบข้อความ $count รายการ';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor ลบข้อความหลายรายการใน $channel';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor ลบข้อความ $count รายการใน $channel';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor ปักหมุดข้อความ';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor ปักหมุดข้อความใน $channel';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor เลิกปักหมุดข้อความ';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor เลิกปักหมุดข้อความใน $channel';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ดำเนินการตรวจสอบบน $target';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'อัปเดต $field จาก $oldValue เป็น $newValue';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'ตั้งค่า $field เป็น $newValue';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'ล้าง $field (เดิมคือ $oldValue)';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'อัปเดต $field';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'เปลี่ยนชื่อชุมชนเป็น $name';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'อัปเดตไอคอนชุมชน';

  @override
  String get auditLogChangePausedInvites => 'หยุดรับคำเชิญชั่วคราวแล้ว';

  @override
  String get auditLogChangeResumedInvites => 'กลับมารับคำเชิญแล้ว';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'เปิดแบนเนอร์แบบแยกแล้ว';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'ปิดแบนเนอร์แบบแยกแล้ว';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'อนุญาตชื่อช่องข้อความแบบยืดหยุ่นแล้ว';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'เลิกอนุญาตชื่อช่องข้อความแบบยืดหยุ่นแล้ว';

  @override
  String get auditLogChangeHidOwnerCrown => 'ซ่อนมงกุฎของเจ้าของคอมมูนิตี้แล้ว';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'เลิกซ่อนมงกุฎของเจ้าของคอมมูนิตี้แล้ว';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'อนุญาตให้ผู้อื่นโคลนอิโมจิของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'เลิกอนุญาตให้ผู้อื่นโคลนอิโมจิของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'อนุญาตให้ผู้อื่นโคลนสติกเกอร์ของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'เลิกอนุญาตให้ผู้อื่นโคลนสติกเกอร์ของคอมมูนิตี้นี้แล้ว';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'เปลี่ยนชื่อช่องเป็น $name';
  }

  @override
  String get auditLogChangeClearedTopic => 'ล้างหัวข้อ';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'อัปเดตหัวข้อเป็น $topic';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'เปิดใช้งานเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'ปิดใช้งานเนื้อหาสำหรับผู้ใหญ่';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'ตั้งชื่อเล่นเป็น $nickname';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'ลบชื่อเล่น $nickname';
  }

  @override
  String get auditLogChangeMutedMember => 'ปิดเสียงสมาชิก';

  @override
  String get auditLogChangeUnmutedMember => 'เปิดเสียงสมาชิก';

  @override
  String get auditLogChangeDeafenedMember => 'ปิดเสียงสมาชิก (ห้ามได้ยิน)';

  @override
  String get auditLogChangeUndeafenedMember => 'เปิดเสียงสมาชิก (ให้ได้ยิน)';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'เพิ่ม $roles';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'ลบ $roles';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'ตั้งค่าไอคอนบทบาทเป็น $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'เปลี่ยนไอคอนบทบาทจาก $oldEmoji เป็น $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'ลบไอคอนบทบาทออกแล้ว';

  @override
  String get auditLogChangeRoleIconSet => 'ตั้งไอคอนบทบาทแบบกำหนดเอง';

  @override
  String get auditLogChangeRoleIconChanged => 'เปลี่ยนไอคอนบทบาทที่กำหนดเอง';

  @override
  String get auditLogChangeRoleIconRemoved => 'ลบไอคอนบทบาทที่กำหนดเองแล้ว';

  @override
  String auditLogOptionChannel(String value) {
    return 'ช่อง: $value';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'ข้อความ: $value';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'ได้รับเชิญจาก $value';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบข้อความ $count รายการ',
      one: 'ลบข้อความ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบสมาชิก $count รายการ',
      one: 'ลบสมาชิก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'คำเชิญนี้ไม่มีวันหมดอายุ';

  @override
  String get auditLogOptionTemporaryMembership =>
      'ให้สิทธิ์การเป็นสมาชิกชั่วคราว';

  @override
  String get auditLogOptionPermanentMembership => 'ให้สิทธิ์การเป็นสมาชิกถาวร';

  @override
  String get guildSettingsWebhooksDescription =>
      'ดูและจัดการ webhook ทั้งหมดที่ตั้งค่าไว้ในคอมมูนิตี้ของคุณ';

  @override
  String get guildSettingsWebhooksEmpty => 'ไม่มี webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'ชุมชนนี้ยังไม่มีเว็บฮุคเลย ไปที่ $channelSettingsPath เพื่อสร้างเว็บฮุค';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อดูและแก้ไขเว็บฮุกสำหรับชุมชนนี้';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'โหลด webhook ไม่สำเร็จ';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลด webhook ลองอีกครั้ง';

  @override
  String get guildSettingsWebhooksUpdated => 'อัปเดต webhook แล้ว';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'อัปเดต webhook ไม่สำเร็จ';

  @override
  String get guildSettingsUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get guildSettingsCopiedUrl => 'คัดลอก URL ไปยังคลิปบอร์ดแล้ว';

  @override
  String get guildSettingsDiscoveryDescription =>
      'แสดงคอมมูนิตี้ของคุณในหน้าสำรวจ เพื่อให้คนอื่นค้นหาและเข้าร่วมได้';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'สมาชิกไม่พอ';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
      one: '$count คน',
    );
    return 'คอมมูนิตี้ของคุณต้องมีสมาชิกอย่างน้อย $_temp0 จึงจะแสดงในหน้าสำรวจได้';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'สถานะ:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'รอดำเนินการ';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'อนุมัติแล้ว';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'ถูกปฏิเสธ';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'นำออกแล้ว';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'เหตุผล: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจแล้ว คุณสามารถอัปเดตรายละเอียดประกาศด้านล่าง หรือถอนออกเพื่อนำรายการออกก็ได้';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'ใบสมัครของคุณอยู่ระหว่างการตรวจสอบ คุณยังสามารถอัปเดตรายละเอียดประกาศหรือถอนใบสมัครได้';

  @override
  String get guildSettingsDiscoveryCategory => 'หมวดหมู่';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'เลือกหมวดหมู่ที่ตรงกับคอมมูนิตี้ของคุณมากที่สุด เปลี่ยนได้ทุกเมื่อ';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'ภาษาหลัก';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'ภาษาที่คนส่วนใหญ่ในคอมมูนิตี้ของคุณใช้ ใช้เพื่อกรองผลลัพธ์ในหน้าสำรวจ';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'คำอธิบาย';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'อธิบายเกี่ยวกับคอมมูนิตี้ของคุณ';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'ต้องระบุคำอธิบาย';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'คำอธิบายต้องมีความยาวอย่างน้อย $minLength ตัวอักษร';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'คำอธิบายต้องไม่เกิน $maxLength ตัวอักษร';
  }

  @override
  String get guildSettingsDiscoveryTags => 'แท็กที่กำหนดเอง';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'เพิ่มแท็กได้สูงสุด $maxTags แท็กเพื่อให้คนอื่นค้นหาคอมมูนิตี้ของคุณเจอ แท็กจะแสดงเมื่อมีคนค้นหาในหน้าสำรวจ';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'เพิ่มแท็กแล้วกด Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'เพิ่ม';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'ลบแท็ก $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'เพิ่มแท็กไม่ได้';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'แท็กต้องมีความยาว 2 ถึง $maxLength ตัวอักษร และเป็นตัวอักษรหรือตัวเลขเท่านั้น';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'คุณสามารถเพิ่มแท็กได้สูงสุด $maxTags แท็กเท่านั้น';
  }

  @override
  String get guildSettingsDiscoveryApply => 'ใช้';

  @override
  String get guildSettingsDiscoverySave => 'บันทึก';

  @override
  String get guildSettingsDiscoveryWithdraw => 'ถอนคำขอ';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'ส่งใบสมัครเพื่อแสดงในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'อัปเดตรายการในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'ถอนใบสมัครเพื่อแสดงในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => 'ถอนใบสมัครไม่ได้';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String get guildSettingsMembersSearchHint => 'ค้นหาด้วยชื่อผู้ใช้หรือ ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return 'สมาชิก $count คน';
  }

  @override
  String get guildMembersRecentTitle => 'สมาชิกล่าสุด';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'แสดงสมาชิก $displayedCount จากทั้งหมด $totalCount คน';
  }

  @override
  String get guildMembersSort => 'จัดเรียง';

  @override
  String get guildSettingsMembersSortNewest => 'ใหม่สุดขึ้นก่อน';

  @override
  String get guildMembersSortOldest => 'เก่าสุดขึ้นก่อน';

  @override
  String get guildMembersColumnName => 'ชื่อ';

  @override
  String get guildMembersColumnMemberSince => 'สมาชิกตั้งแต่';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'เข้าร่วม $productName เมื่อ';
  }

  @override
  String get guildMembersColumnJoinMethod => 'วิธีเข้าร่วม';

  @override
  String get guildMembersColumnRoles => 'บทบาท';

  @override
  String get guildMembersFilterMemberSince => 'กรองตามวันที่เป็นสมาชิก';

  @override
  String get guildMembersFilterJoinedProduct => 'กรองตามวันที่สร้างบัญชี';

  @override
  String get guildMembersFilterJoinMethod => 'กรองตามวิธีเข้าร่วม';

  @override
  String get guildMembersFilterRoles => 'กรองตามบทบาท';

  @override
  String get guildMembersFilterAll => 'ทั้งหมด';

  @override
  String get guildMembersFilterPast1Hour => '1 ชั่วโมงที่ผ่านมา';

  @override
  String get guildMembersFilterPast24Hours => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get guildMembersFilterPast7Days => '7 วันที่ผ่านมา';

  @override
  String get guildMembersFilterPast2Weeks => '2 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast3Weeks => '3 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast4Weeks => '4 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast3Months => '3 เดือนที่ผ่านมา';

  @override
  String get guildMembersFilterCustomRange => 'กำหนดช่วงเอง...';

  @override
  String get guildMembersDateRangeTitle => 'กำหนดช่วงวันที่เอง';

  @override
  String get guildMembersDateAfter => 'หลังวันที่';

  @override
  String get guildMembersDateBefore => 'ก่อนวันที่';

  @override
  String get guildMembersClearAll => 'ล้างทั้งหมด';

  @override
  String get guildMembersRowsPerPage => 'จำนวนแถวต่อหน้า';

  @override
  String get guildMembersEmptySearch => 'ไม่มีใครตรงกับการค้นหานั้น';

  @override
  String get guildMembersLoadError =>
      'เกิดข้อผิดพลาดขณะโหลดสมาชิก โปรดลองอีกครั้งในภายหลัง';

  @override
  String get guildMembersIndexing => 'กำลังจัดทำดัชนีสมาชิก…';

  @override
  String get guildMembersJoinSourceCreator => 'ผู้สร้างคอมมูนิตี้';

  @override
  String get guildMembersJoinSourceInvite => 'เชิญ';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'เชิญ ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'ได้รับเชิญจาก $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL ที่กำหนดเอง';

  @override
  String get guildMembersJoinSourceBotInvite => 'คำเชิญบอท';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'ผู้ดูแลแพลตฟอร์ม';

  @override
  String get guildMembersJoinSourceDiscovery => 'สำรวจ';

  @override
  String get guildMembersJoinMethodUnknown => 'ไม่ทราบ';

  @override
  String get guildMembersCommunityOwner => 'เจ้าของคอมมูนิตี้';

  @override
  String get guildMembersViewAllRoles => 'ดูบทบาททั้งหมด';

  @override
  String get guildMembersJoinedJustNow => 'เมื่อสักครู่';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'สมาชิก';

  @override
  String get guildSettingsInvitesTitle => 'คำเชิญ';

  @override
  String get guildSettingsInvitesDescription =>
      'ดูคำเชิญทั้งหมดสำหรับคอมมูนิตี้นี้ หากต้องการสร้างคำเชิญใหม่ ให้ไปที่ช่องและใช้ปุ่มเชิญ';

  @override
  String get guildSettingsInvitesEmpty => 'ไม่มีลิงก์เชิญ';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'คอมมูนิตี้นี้ยังไม่มีลิงก์เชิญ ไปที่ช่องแล้วสร้างลิงก์เชิญเพื่อเชิญผู้คน';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'โหลดคำเชิญไม่สำเร็จ';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลดคำเชิญ ลองอีกครั้ง';

  @override
  String get guildSettingsInvitesTryAgain => 'ลองอีกครั้ง';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'แสดงวันที่สร้างแทนวันหมดอายุ';

  @override
  String get guildSettingsInvitesPauseInvites => 'หยุดคำเชิญชั่วคราว';

  @override
  String get guildSettingsInvitesEnableInvites => 'เปิดใช้งานคำเชิญ';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'หยุดคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'เปิดใช้งานคำเชิญสำหรับคอมมูนิตี้นี้';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'หยุดคำเชิญชั่วคราวใช่ไหม ผู้ใช้ใหม่จะไม่สามารถเข้าร่วมผ่านลิงก์เชิญได้จนกว่าคุณจะเปิดใช้งานอีกครั้ง สมาชิกปัจจุบันจะไม่ได้รับผลกระทบ';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'เปิดใช้งานคำเชิญใช่ไหม ผู้ใช้จะสามารถเข้าร่วมคอมมูนิตี้นี้ผ่านลิงก์เชิญได้อีกครั้ง';

  @override
  String get guildSettingsInvitesPause => 'หยุดชั่วคราว';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'ปิดรับคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'คำเชิญถูกหยุดชั่วคราวเนื่องจาก $productName ตรวจพบการโจมตีที่อาจเกิดขึ้น ผู้ใช้ใหม่ไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'ผู้เชิญ:';

  @override
  String get guildSettingsInvitesLabelChannel => 'ช่อง:';

  @override
  String get guildSettingsInvitesLabelCode => 'รหัส:';

  @override
  String get guildSettingsInvitesLabelUses => 'จำนวนครั้งที่ใช้:';

  @override
  String get guildSettingsInvitesLabelCreated => 'สร้างเมื่อ:';

  @override
  String get guildSettingsInvitesLabelExpires => 'หมดอายุ:';

  @override
  String get guildSettingsInvitesUnknown => 'ไม่ทราบ';

  @override
  String get guildSettingsInvitesNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get guildSettingsInvitesExpired => 'หมดอายุแล้ว';

  @override
  String get guildSettingsInvitesNever => 'ไม่เลย';

  @override
  String get guildSettingsInvitesCopyLink => 'คัดลอกลิงก์เชิญ';

  @override
  String get guildSettingsInvitesRevoke => 'เพิกถอนคำเชิญ';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'ยกเลิกคำเชิญไม่ได้';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'ลิงก์อาจยังใช้งานได้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get guildSettingsBansDescription => 'ดูและจัดการผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsBansSearchHint => 'ค้นหาผู้ที่ถูกแบน';

  @override
  String get guildSettingsBansEmpty => 'ไม่มีผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsBanExpiresLabel => 'หมดอายุ';

  @override
  String get guildSettingsBansNoSearchResults =>
      'ไม่พบการแบนที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsBanDetailsTitle => 'รายละเอียดการแบน';

  @override
  String get guildSettingsBanViewDetails => 'ดูรายละเอียด';

  @override
  String get guildSettingsBannedOn => 'แบนเมื่อ';

  @override
  String get guildSettingsBannedBy => 'แบนโดย';

  @override
  String get guildSettingsRevokeBanTitle => 'ยกเลิกแบน';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเพิกถอนการแบน $displayName? พวกเขาจะสามารถกลับเข้าร่วมชุมชนได้';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'เพิกถอนการแบนสำหรับ $displayName แล้ว';
  }

  @override
  String get guildSettingsCommunitySettings => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildSettingsDeleteCommunity => 'ลบคอมมูนิตี้';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบคอมมูนิตี้นี้ การดำเนินการนี้ไม่สามารถยกเลิกได้ ทุกช่อง ข้อความ และการตั้งค่าจะถูกลบอย่างถาวร';

  @override
  String get guildSettingsCommunityDeleted => 'ลบคอมมูนิตี้แล้ว';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'ไม่สามารถลบคอมมูนิตี้นี้ได้';

  @override
  String get guildSettingsCategoryExpressions => 'อิโมจิและสติกเกอร์';

  @override
  String get guildSettingsCategoryCommunity => 'คอมมูนิตี้';

  @override
  String get guildSettingsCategoryIntegrations => 'การผสานรวม';

  @override
  String get guildSettingsCategoryPeople => 'ผู้คน';

  @override
  String get guildSettingsOverviewBrandingTitle => 'แบรนด์';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'อัปเดตไอคอน ชื่อ แบนเนอร์ และพื้นหลังคำเชิญของคุณ';

  @override
  String get guildSettingsOverviewBannerUpload => 'อัปโหลดแบนเนอร์';

  @override
  String get guildSettingsOverviewIdleTitle => 'การตั้งค่าเมื่อไม่ได้ใช้งาน';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'กำหนดค่าช่อง AFK และหมดเวลา';

  @override
  String get guildSettingsOverviewSystemTitle => 'ระบบและข้อความต้อนรับ';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'เลือกปลายทางสำหรับข้อความระบบและการต้อนรับ';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'การแจ้งเตือนเริ่มต้น';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'คอมมูนิตี้ที่มีสมาชิกมากกว่า 250 คนจะถูกตั้งค่าเป็น \"เฉพาะเมื่อถูกกล่าวถึง\" โดยอัตโนมัติ การตั้งค่าเดิมของคุณจะยังคงอยู่และจะกลับมาใช้เมื่อจำนวนสมาชิกในคอมมูนิตี้ลดลงต่ำกว่า 250 คน';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'อนุญาตให้ตั้งชื่อช่องข้อความได้อย่างยืดหยุ่น';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'ซ่อนมงกุฎเจ้าของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewDetachedBanner => 'แบนเนอร์แยกส่วน';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'แสดงแบนเนอร์ในส่วนของตัวเองที่อยู่ใต้ส่วนหัวของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewUploadIcon => 'อัปโหลดไอคอน';

  @override
  String get guildSettingsOverviewRemoveImage => 'ลบ';

  @override
  String get guildSettingsOverviewSplashTitle => 'ภาพพื้นหลังคำเชิญ';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'พื้นหลังการฝังแชท';

  @override
  String get guildSettingsOverviewUploadBackground => 'อัปโหลดภาพพื้นหลัง';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'ไม่มีแบนเนอร์คอมมูนิตี้';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'ไม่มีภาพพื้นหลังคำเชิญ';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'ตัวอย่าง';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'ดูว่าคำเชิญของคุณแสดงต่อผู้เยี่ยมชมอย่างไร';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'ชื่อช่องข้อความ';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'มงกุฎเจ้าของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'กำหนดว่าจะแสดงไอคอนมงกุฎถัดจากเจ้าของชุมชนหรือไม่';

  @override
  String get guildSettingsSplashCardAlignment => 'การจัดวางการ์ด';

  @override
  String get guildSettingsSplashAlignmentCenter => 'กึ่งกลาง';

  @override
  String get guildSettingsSplashAlignmentLeft => 'ซ้าย';

  @override
  String get guildSettingsSplashAlignmentRight => 'ขวา';

  @override
  String get guildSettingsSplashAlignmentHint => 'ใช้ได้เฉพาะบนหน้าจอขนาดใหญ่';

  @override
  String get permissionReadMessageHistory => 'อ่านประวัติข้อความ';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'เปลี่ยนสิ่งที่ผู้ใช้ที่ไม่มี \"$permission\" สามารถมองเห็นได้';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'ใช้หน้าต่างที่กำหนดเองเพื่อตั้งค่าวันที่กำหนดเวลาประวัติข้อความสำหรับสมาชิกที่ไม่มีสิทธิ์ $permission';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'เปิดการตั้งค่าเกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'เกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'เปิดใช้งานเกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'วันที่กำหนด';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'สมาชิกที่ไม่มีสิทธิ์อ่านประวัติข้อความสามารถดูข้อความที่ส่งหลังจากวันที่นี้ได้';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'อัปเดตเกณฑ์ประวัติข้อความแล้ว';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'อนุญาตให้ใช้ตัวพิมพ์ใหญ่และเว้นวรรคในชื่อช่องข้อความ หากปิด จะจำกัดชื่อเป็นตัวพิมพ์เล็กโดยมีเครื่องหมายขีดกลางและขีดล่าง';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'ซ่อนไอคอนมงกุฎถัดจากเจ้าของชุมชนในทุกส่วน';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'ไอคอนเคลื่อนไหวต้องมีฟีเจอร์ชุมชนไอคอนเคลื่อนไหว';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'แบนเนอร์เคลื่อนไหวต้องมีฟีเจอร์ชุมชนแบนเนอร์เคลื่อนไหว';

  @override
  String get guildSettingsAfkChannel => 'ช่อง AFK / ไม่ใช้งาน';

  @override
  String get guildSettingsAfkChannelHint =>
      'ย้ายสมาชิกไปยังช่องนี้เมื่อพวกเขาไม่อยู่';

  @override
  String get guildSettingsNoAfkChannel => 'ไม่มีช่อง AFK';

  @override
  String get guildSettingsAfkTimeout => 'หมดเวลา AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 นาที';

  @override
  String get guildSettingsAfkTimeout5Min => '5 นาที';

  @override
  String get guildSettingsAfkTimeout15Min => '15 นาที';

  @override
  String get guildSettingsAfkTimeout30Min => '30 นาที';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 ชั่วโมง';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds วินาที';
  }

  @override
  String get guildSettingsSystemChannel => 'ช่องปลายทาง';

  @override
  String get guildSettingsSystemChannelHint =>
      'ข้อความต้อนรับและข้อความระบบจะปรากฏที่นี่';

  @override
  String get guildSettingsNoSystemChannel => 'ไม่มีช่องระบบ';

  @override
  String get guildSettingsHideJoinMessages => 'ซ่อนข้อความเข้าร่วม';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'ปิดข้อความการเข้าร่วมในช่องปลายทาง';

  @override
  String get guildSettingsDefaultNotifications =>
      'การตั้งค่าการแจ้งเตือนเริ่มต้น';

  @override
  String get guildSettingsNotificationsAll => 'ข้อความทั้งหมด';

  @override
  String get guildSettingsNotificationsAllDescription => 'แจ้งเตือนทุกข้อความ';

  @override
  String get guildSettingsNotificationsMentions => 'เฉพาะเมื่อถูกกล่าวถึง';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'แจ้งเตือนเฉพาะเมื่อมีการกล่าวถึง';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9). แสดงใน embed ของคำเชิญในแชท';

  @override
  String get guildSettingsModerationContentFilterTitle => 'การกรองเนื้อหา';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'คัดกรองข้อความที่มีเนื้อหาโจ่งแจ้งโดยอัตโนมัติในช่องที่ไม่ได้ระบุว่าเป็นเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'คอมมูนิตี้ที่แสดงในหน้าสำรวจต้องสแกนข้อความจากสมาชิกทุกคน คุณจะเปลี่ยนการตั้งค่านี้ไม่ได้ขณะที่คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจ';

  @override
  String get guildSettingsContentFilterOff => 'ปิด';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'ให้คอมมูนิตี้จัดการกันเอง';

  @override
  String get guildSettingsContentFilterNoRole => 'กรองสมาชิกที่ไม่มีบทบาท';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'แนะนำสำหรับคอมมูนิตี้ส่วนใหญ่';

  @override
  String get guildSettingsContentFilterAll => 'กรองทุกคน';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'ปกป้องเต็มที่เพื่อพื้นที่ที่เหมาะสำหรับทุกคนในครอบครัว';

  @override
  String get guildSettingsContentWarningToggle => 'แสดงคำเตือนเนื้อหา';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'สลับการแจ้งเตือนก่อนเข้าช่องใดๆ';

  @override
  String get guildSettingsContentWarningText => 'ข้อความเตือนที่กำหนดเอง';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get guildSettingsModeration2faTitle => 'ข้อกำหนด 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'กำหนดให้มีการยืนยันตัวตนสองปัจจัยสำหรับผู้กลั่นกรองก่อนที่พวกเขาจะสามารถแบน, ไล่ออก, ระงับเวลา หรือลบข้อความได้';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'กำหนดให้ใช้ 2FA สำหรับการดำเนินการดูแล';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'เปิดใช้งาน 2FA ในบัญชีของคุณเพื่อเปลี่ยนการตั้งค่านี้';

  @override
  String get guildSettingsEmojiSearchHint => 'ค้นหาอิโมจิ';

  @override
  String get guildSettingsEmojiUploadTitle => 'อัปโหลดอิโมจิ';

  @override
  String get guildSettingsEmojiSlotsTitle => 'ช่องอิโมจิ';

  @override
  String get guildSettingsEmojiDropZone => 'ลากและวางไฟล์อิโมจิที่นี่';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'โหลดอิโมจิไม่สำเร็จ ลองอีกครั้งในภายหลัง';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'ไม่พบอิโมจิที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'คุณใช้อิโมจิครบตามจำนวนสูงสุดแล้ว ลบอิโมจิที่มีอยู่บางส่วนออกเพื่อเพิ่มพื้นที่';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'ชื่ออิโมจิต้องมีอย่างน้อย 2 ตัวอักษร และสามารถใช้ตัวอักษร ตัวเลข และขีดล่างได้ อิโมจิต้องมีขนาดไม่เกิน $maxSize ภาพนิ่งจะถูกปรับขนาดเป็น 128x128 พิกเซลและบีบอัดโดยอัตโนมัติ ส่วนอิโมจิเคลื่อนไหวและ SVG ต้องมีขนาดไม่เกินที่กำหนดอยู่แล้ว';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => 'เพิ่มอิโมจิบางรายการไม่ได้';

  @override
  String get guildSettingsEmojiRenameTitle => 'เปลี่ยนชื่ออิโมจิ';

  @override
  String get guildSettingsEmojiRenameHint => '2-32 ตัวอักษร, ตัวเลข, ขีดล่าง';

  @override
  String get guildSettingsEmojiColumnName => 'ชื่อ';

  @override
  String get guildSettingsEmojiColumnUploader => 'อัปโหลดโดย';

  @override
  String get guildSettingsEmojiDeleteTitle => 'ลบอิโมจิ';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'ลบ :$name:? การดำเนินการนี้ไม่สามารถยกเลิกได้';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'ลบอิโมจินี้ออกจากที่จัดเก็บและ CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'ชื่ออิโมจิต้องมีความยาวอย่างน้อย 2 ตัวอักษร';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'ชื่ออิโมจิต้องมีความยาวไม่เกิน 32 ตัวอักษร';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'ชื่ออิโมจิไม่ถูกต้อง';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'เปลี่ยนชื่ออิโมจินี้ไม่ได้';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'ไม่สามารถลบอิโมจินี้ได้';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'อนุญาตให้ผู้อื่นโคลนอิโมจิของคุณได้';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'เมื่อเปิดใช้งาน สมาชิกของชุมชนอื่นจะสามารถใช้ปุ่ม \"คัดลอก\" ในแอปเพื่อคัดลอกอิโมจิที่คุณกำหนดเองได้ทันที อย่างไรก็ตาม การตั้งค่านี้ไม่ได้ป้องกันไม่ให้พวกเขาบันทึกรูปภาพและอัปโหลดด้วยตนเอง';

  @override
  String get guildSettingsCloneStickerTitle =>
      'อนุญาตให้ผู้อื่นคัดลอกสติกเกอร์ของคุณได้';

  @override
  String get guildSettingsCloneStickerDescription =>
      'เมื่อเปิดใช้งาน สมาชิกของชุมชนอื่นจะสามารถใช้ทางลัด \"โคลน\" ในแอปเพื่อคัดลอกสติกเกอร์ที่คุณกำหนดเองได้ การดำเนินการนี้ไม่ได้ป้องกันไม่ให้พวกเขาบันทึกรูปภาพและอัปโหลดด้วยตนเอง';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'เฉพาะสมาชิกที่มีสิทธิ์ \"$permission\" เท่านั้นที่สามารถเปลี่ยนแปลงสิ่งนี้ได้';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => 'อัปเดตการโคลนอิโมจิไม่ได้';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'อัปเดตการโคลนสติกเกอร์ไม่ได้';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'อิโมจิที่ไม่เคลื่อนไหว ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'อิโมจิเคลื่อนไหว ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'ค้นหาสติกเกอร์';

  @override
  String get guildSettingsStickerSlotsTitle => 'ช่องสติกเกอร์';

  @override
  String get guildSettingsStickerUploadTitle => 'อัปโหลดสติกเกอร์';

  @override
  String get guildSettingsStickerDropZone =>
      'ลากและวางไฟล์สติกเกอร์ที่นี่ (ครั้งละหนึ่งไฟล์)';

  @override
  String get guildSettingsStickerDensity => 'ความหนาแน่นของสติกเกอร์';

  @override
  String get guildSettingsStickerDensityCozy => 'โปร่งสบาย';

  @override
  String get guildSettingsStickerDensityCompact => 'กะทัดรัด';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'โหลดสติกเกอร์ไม่สำเร็จ';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'เกิดข้อผิดพลาดในการโหลดสติกเกอร์ ลองอีกครั้ง';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'ไม่พบสติกเกอร์ที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsStickerSlotsFull =>
      'คุณใช้สติกเกอร์ครบตามจำนวนสูงสุดแล้ว ลบสติกเกอร์บางส่วนออกเพื่อเพิ่มพื้นที่';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'สติกเกอร์จะถูกบันทึกที่ 320x320 พิกเซล และต้องมีขนาดไม่เกิน $maxSize ภาพนิ่งจะถูกปรับขนาดและบีบอัดโดยอัตโนมัติ สติกเกอร์เคลื่อนไหวและ SVG ต้องมีขนาดไม่เกินที่กำหนดอยู่แล้ว';
  }

  @override
  String get guildSettingsStickerAddTitle => 'เพิ่มสติกเกอร์';

  @override
  String get guildSettingsStickerEditTitle => 'แก้ไขสติกเกอร์';

  @override
  String get guildSettingsStickerNameLabel => 'ชื่อ';

  @override
  String get guildSettingsStickerNameHint => 'สติกเกอร์สุดเจ๋งของฉัน';

  @override
  String get guildSettingsStickerDescriptionLabel => 'คำอธิบาย';

  @override
  String get guildSettingsStickerDescriptionHint => 'อธิบายสติกเกอร์';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'แท็ก ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'เพิ่มแท็ก';

  @override
  String get guildSettingsStickerTagAdd => 'เพิ่ม';

  @override
  String get guildSettingsStickerNameRequired => 'ต้องระบุชื่อ';

  @override
  String get guildSettingsStickerNameTooShort =>
      'ชื่อต้องมีอย่างน้อย 2 ตัวอักษร';

  @override
  String get guildSettingsStickerNameTooLong =>
      'ชื่อต้องมีความยาวไม่เกิน 30 ตัวอักษร';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'คำอธิบายต้องมีความยาวไม่เกิน 500 ตัวอักษร';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'สร้างสติกเกอร์นี้ไม่ได้';

  @override
  String get guildSettingsStickerDeleteTitle => 'ลบสติกเกอร์';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'ลบ \"$name\" หรือไม่? การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'ลบสติกเกอร์นี้ออกจากที่จัดเก็บและ CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'ไม่สามารถลบสติกเกอร์นี้ได้';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'หากต้องการสร้างเว็ةฮุค ให้เปิดที่ $channelSettingsPath คุณยังสามารถแก้ไขและจัดระเบียบเว็ะฮุคที่มีอยู่ทั้งหมดได้ที่นี่';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'ผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsInvitesTableInviter => 'ผู้เชิญ';

  @override
  String get guildSettingsInvitesTableChannel => 'ช่อง';

  @override
  String get guildSettingsInvitesTableCode => 'รหัส';

  @override
  String get guildSettingsInvitesTableUses => 'จำนวนครั้งที่ใช้';

  @override
  String get guildSettingsInvitesTableCreated => 'สร้างเมื่อ';

  @override
  String get guildSettingsInvitesTableExpires => 'หมดอายุ';

  @override
  String get guildSettingsAuditLogFilterUser => 'กรองตามผู้ใช้';

  @override
  String get guildSettingsAuditLogFilterAction => 'กรองตามการกระทำ';

  @override
  String get createDm => 'สร้างข้อความส่วนตัว';

  @override
  String get createGroupDm => 'สร้างแชทกลุ่ม';

  @override
  String get createDmNewMessage => 'ข้อความใหม่';

  @override
  String get createDmSelectFriends => 'เลือกเพื่อน';

  @override
  String get createDmChooseFriendsSubtitle => 'เลือกเพื่อนเพื่อส่งข้อความ';

  @override
  String get createDmSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get createDmNoFriendsFound => 'ไม่พบเพื่อน';

  @override
  String get createDmNoFriendsYet => 'คุณยังไม่มีเพื่อน';

  @override
  String get createDmClaimToStartDms =>
      'ยืนยันบัญชีของคุณเพื่อเริ่มส่งข้อความส่วนตัว';

  @override
  String get createDmVerifyToStartDms =>
      'ยืนยันอีเมลของคุณเพื่อเริ่มส่งข้อความส่วนตัว';

  @override
  String get createDmVerifyYourEmail => 'ยืนยันอีเมลของคุณ';

  @override
  String get createDmNewGroup => 'สร้างกลุ่มใหม่';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'สร้างกลุ่มใหม่กับ $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'ยืนยันการสร้างกลุ่มใหม่';

  @override
  String get createDmCreateNewGroup => 'สร้างกลุ่มใหม่';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'นำ $displayName ออก';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'คุณมีกลุ่มที่มีผู้ใช้เหล่านี้อยู่แล้ว ต้องการสร้างกลุ่มใหม่อีกกลุ่มใช่ไหม ทำได้เลย!';

  @override
  String get createDmNoActivityYet => 'ยังไม่มีกิจกรรม';

  @override
  String get createDmSomeUsersCantBeAdded => 'เพิ่มผู้ใช้บางคนไม่ได้';

  @override
  String get createDmCreateWithoutThem => 'สร้างโดยไม่มีพวกเขา';

  @override
  String get createDmUnaddableIntro =>
      'ไม่สามารถเพิ่มคนเหล่านี้เข้าแชทกลุ่มนี้ได้:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'สร้าง DM กลุ่มกับผู้รับที่เหลืออีก $count คน และข้ามคนอื่นไปหรือไม่';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'ไม่มีผู้รับที่เหลือให้สร้างแชทกลุ่มด้วย';

  @override
  String get createDmUnaddableUserNotFound => 'ไม่พบผู้ใช้';

  @override
  String get createDmUnaddableBlocked =>
      'คุณไม่สามารถส่งข้อความถึงผู้ใช้นี้ได้';

  @override
  String get createDmUnaddableNotFriends => 'ไม่ได้อยู่ในรายชื่อเพื่อนของคุณ';

  @override
  String get createDmUnaddableGroupDisabled => 'ไม่อนุญาตให้เพิ่มเข้าแชทกลุ่ม';

  @override
  String get dmListMessagesTitle => 'ข้อความ';

  @override
  String get dmListDirectMessagesTitle => 'ข้อความส่วนตัว';

  @override
  String get dmListFriendsButton => 'เพื่อน';

  @override
  String get keybindsSearchShortcuts => 'ค้นหาปุ่มลัด';

  @override
  String get keybindSectionDefaults => 'ค่าเริ่มต้น';

  @override
  String get keybindSectionMessages => 'ข้อความ';

  @override
  String get keybindSectionNavigation => 'การนำทาง';

  @override
  String get keybindSectionDragAndDrop => 'ลากและวาง';

  @override
  String get keybindSectionChat => 'แชท';

  @override
  String get keybindSectionVoiceAndVideo => 'เสียงและวิดีโอ';

  @override
  String get keybindSectionMisc => 'เบ็ดเตล็ด';

  @override
  String get keybindActionShowShortcutsList => 'แสดงรายการปุ่มลัด';

  @override
  String get keybindActionCopyText => 'คัดลอกข้อความ';

  @override
  String get keybindActionMarkUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String get keybindActionFocusTextarea => 'โฟกัสช่องข้อความ';

  @override
  String get keybindActionSwitchCommunities => 'สลับคอมมูนิตี้';

  @override
  String get keybindActionSwitchChannels => 'สลับช่อง';

  @override
  String get keybindActionHistoryBack => 'ย้อนกลับในประวัติช่องที่ดูแล้ว';

  @override
  String get keybindActionHistoryForward =>
      'เลื่อนไปข้างหน้าในประวัติช่องที่ดูแล้ว';

  @override
  String get keybindActionJumpUnreadChannels =>
      'ข้ามไปมาระหว่างช่องที่ยังไม่ได้อ่าน';

  @override
  String get keybindActionJumpMentionChannels =>
      'ข้ามไปมาระหว่างช่องที่ยังไม่ได้อ่านที่มีการกล่าวถึง';

  @override
  String get keybindActionJumpCurrentCall => 'ข้ามไปที่การโทรปัจจุบัน';

  @override
  String get keybindActionToggleLastGuildDms =>
      'สลับระหว่างคอมมูนิตี้ล่าสุดและข้อความส่วนตัว';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'สลับไปคอมมูนิตี้หรือข้อความส่วนตัวก่อนหน้า';

  @override
  String get keybindActionNextCommunityOrDms =>
      'สลับไปคอมมูนิตี้หรือข้อความส่วนตัวถัดไป';

  @override
  String get keybindActionGoToDms => 'ไปที่ข้อความส่วนตัว';

  @override
  String get keybindActionGoToFirstCommunity => 'ไปที่คอมมูนิตี้แรก';

  @override
  String get keybindActionGoToSecondCommunity => 'ไปที่คอมมูนิตี้ที่สอง';

  @override
  String get keybindActionGoToThirdCommunity => 'ไปที่คอมมูนิตี้ที่สาม';

  @override
  String get keybindActionGoToFourthCommunity => 'ไปที่คอมมูนิตี้ที่สี่';

  @override
  String get keybindActionGoToFifthCommunity => 'ไปที่คอมมูนิตี้ที่ห้า';

  @override
  String get keybindActionGoToSixthCommunity => 'ไปที่คอมมูนิตี้ที่หก';

  @override
  String get keybindActionGoToSeventhCommunity => 'ไปที่คอมมูนิตี้ที่เจ็ด';

  @override
  String get keybindActionGoToEighthCommunity => 'ไปที่คอมมูนิตี้ที่แปด';

  @override
  String get keybindActionToggleQuickSwitcher => 'เปิด/ปิดตัวสลับด่วน';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'สร้างหรือเข้าร่วมคอมมูนิตี้';

  @override
  String get keybindActionStartDragAndDrop => 'เริ่มลากและวาง';

  @override
  String get keybindActionMove => 'ย้าย';

  @override
  String get keybindActionDropItem => 'วางไอเทม';

  @override
  String get keybindActionCancel => 'ยกเลิก';

  @override
  String get keybindActionMarkCommunityRead =>
      'ทำเครื่องหมายคอมมูนิตี้ว่าอ่านแล้ว';

  @override
  String get keybindActionMarkChannelRead => 'ทำเครื่องหมายช่องว่าอ่านแล้ว';

  @override
  String get keybindActionStartGroupDm => 'เริ่มแชทกลุ่ม';

  @override
  String get keybindActionTogglePinnedMessages => 'สลับข้อความปักหมุด';

  @override
  String get keybindActionToggleInbox => 'สลับกล่องข้อความ';

  @override
  String get keybindActionMarkTopInboxRead =>
      'ทำเครื่องหมายช่องบนสุดในกล่องข้อความว่าอ่านแล้ว';

  @override
  String get keybindActionMarkAllInboxRead =>
      'ทำเครื่องหมายทุกช่องในกล่องข้อความว่าอ่านแล้ว';

  @override
  String get keybindActionToggleMemberList => 'สลับรายการสมาชิกหรือแชทเสียง';

  @override
  String get keybindActionToggleEmojiPicker => 'สลับตัวเลือกอิโมจิ';

  @override
  String get keybindActionToggleGifPicker => 'สลับตัวเลือก GIF';

  @override
  String get keybindActionToggleStickerPicker => 'สลับตัวเลือกสติกเกอร์';

  @override
  String get keybindActionScrollChatUp => 'เลื่อนแชทขึ้น';

  @override
  String get keybindActionScrollChatDown => 'เลื่อนแชทลง';

  @override
  String get keybindActionJumpOldestUnread =>
      'ข้ามไปยังข้อความที่ยังไม่ได้อ่านเก่าสุด';

  @override
  String get keybindActionFocusComposer => 'โฟกัสช่องข้อความ';

  @override
  String get keybindActionUploadFile => 'อัปโหลดไฟล์';

  @override
  String get keybindActionCopyChannelLink => 'คัดลอกลิงก์ช่อง';

  @override
  String get keybindActionSendVoiceMessage => 'ส่งข้อความเสียง';

  @override
  String get keybindActionAnswerCall => 'รับสายเรียกเข้า';

  @override
  String get keybindActionDeclineCall => 'ปฏิเสธสายเรียกเข้า';

  @override
  String get keybindActionStartDmCall => 'เริ่มการโทรในข้อความส่วนตัวหรือกลุ่ม';

  @override
  String get keybindActionToggleSoundboard => 'สลับซาวด์บอร์ด';

  @override
  String get keybindActionToggleCompactCallView =>
      'ขยายหรือยุบมุมมองการโทรแบบกะทัดรัด';

  @override
  String get keybindActionPushToTalkPriority => 'กดเพื่อพูด (สำคัญ)';

  @override
  String get keybindActionVoiceActivityPriority => 'การตรวจจับเสียงพูด (สำคัญ)';

  @override
  String get keybindActionOpenHelp => 'เปิดวิธีใช้';

  @override
  String get keybindActionSearchMessages => 'ค้นหาข้อความ';

  @override
  String get keybindActionOpenContextMenu => 'เปิดเมนูตัวเลือก';

  @override
  String get keybindActionOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get keybindActionOpenThemeStudio =>
      'เปิดสตูดิโอธีมในหน้าต่างป๊อปเอาต์';

  @override
  String get keybindActionZoomIn => 'ซูมเข้า';

  @override
  String get keybindActionZoomOut => 'ซูมออก';

  @override
  String get keybindActionZoomReset => 'รีเซ็ตการซูม';

  @override
  String get clipboardPasteFailed =>
      'วางไม่ได้ คลิปบอร์ดว่างเปล่า หรือแอปนี้ไม่ได้รับอนุญาตให้เข้าถึง';

  @override
  String get homeQuickActionDms => 'ข้อความส่วนตัว';

  @override
  String get assistantNeedsLogin => 'เปิด Fluxer และลงชื่อเข้าใช้ก่อน';

  @override
  String get assistantNotInVoice => 'คุณไม่ได้อยู่ในการโทร';

  @override
  String get assistantNotFound => 'Fluxer ไม่พบรายการนั้น';

  @override
  String get assistantDmsDisabled => 'ปิดใช้งานข้อความส่วนตัวในอินสแตนซ์นี้';

  @override
  String get assistantFailed => 'Fluxer ทำสิ่งนั้นไม่สำเร็จ';

  @override
  String get assistantOkMuted => 'ปิดไมค์แล้ว';

  @override
  String get assistantOkUnmuted => 'เปิดไมค์แล้ว';

  @override
  String get assistantOkLeftVoice => 'ออกจากช่องเสียงแล้ว';

  @override
  String get assistantOkJoinedVoice => 'กำลังเข้าร่วมช่องเสียง';

  @override
  String get assistantOkStartedCall => 'กำลังเริ่มการโทร';

  @override
  String assistantOkStatusSet(String status) {
    return 'ตั้งสถานะเป็น $status แล้ว';
  }

  @override
  String get assistantOkOpened => 'กำลังเปิด Fluxer';

  @override
  String get assistantOkMessageSent => 'ส่งข้อความแล้ว';

  @override
  String get assistantOkCustomStatusSet => 'อัปเดตสถานะกำหนดเองแล้ว';

  @override
  String get assistantOkCustomStatusCleared => 'ล้างสถานะกำหนดเองแล้ว';

  @override
  String get guildNavbarAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'โพสต์อัปเดตที่คอมมูนิตี้อื่นสามารถติดตามไปยังช่องของตนเองได้';

  @override
  String get channelDetailsAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get channelSettingsAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'ให้คอมมูนิตี้อื่นติดตามช่องนี้และรับสำเนาข้อความที่คุณเผยแพร่';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'หยุดเป็นช่องประกาศหรือไม่';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ช่องกำลังติดตามช่องนี้ การแปลงเป็นช่องข้อความจะลบการติดตามเหล่านั้นออก',
      one:
          '1 ช่องกำลังติดตามช่องนี้ การแปลงเป็นช่องข้อความจะลบการติดตามนั้นออก',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'การแปลงช่องนี้เป็นช่องข้อความจะทำให้ทุกช่องที่ติดตามช่องนี้เลิกติดตาม';

  @override
  String get channelSettingsConvertChannel => 'แปลง';

  @override
  String get channelSettingsConvertFailed => 'ไม่สามารถแปลงช่องนี้ได้';

  @override
  String get channelSettingsChannelHasFollowers =>
      'ยังมีช่องอื่นติดตามช่องนี้อยู่ โปรดลบการติดตามเหล่านั้นก่อนแปลงช่อง';

  @override
  String get channelMenuFollow => 'ติดตามช่อง';

  @override
  String get channelFollowTitle => 'ติดตามช่องนี้';

  @override
  String get channelFollowBody =>
      'เลือกตำแหน่งที่ควรเผยแพร่ข้อความ คุณสามารถยกเลิกการติดตามได้ทุกเมื่อในการตั้งค่าคอมมูนิตี้ → Webhook';

  @override
  String get channelFollowCommunity => 'คอมมูนิตี้';

  @override
  String get channelFollowChannel => 'ช่อง';

  @override
  String get channelFollowAgeWarning =>
      'ช่องนี้จำกัดอายุ สามารถส่งอัปเดตไปยังช่องที่จำกัดอายุเท่านั้น';

  @override
  String get channelFollowContentWarning =>
      'ช่องนี้มีคำเตือนเนื้อหา การอัปเดตจะส่งไปยังช่องที่มีคำเตือนเนื้อหาหรือการจำกัดอายุเท่านั้น';

  @override
  String get channelFollowHiddenHint =>
      'คอมมูนิตี้และช่องที่คุณไม่สามารถจัดการ Webhook ได้จะถูกซ่อนไว้';

  @override
  String get channelFollowEmpty =>
      'คุณไม่สามารถจัดการ Webhook ในคอมมูนิตี้ใดๆ ได้ โปรดขอให้ผู้ดูแลระบบติดตามช่องนี้';

  @override
  String get channelFollowSubmit => 'ติดตาม';

  @override
  String get channelFollowFailed => 'ติดตามช่องนี้ไม่ได้';

  @override
  String get channelFollowSuccessTitle => 'กำลังมีอัปเดตเข้ามา!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'ข้อความที่เผยแพร่ใน $sourceName จะแสดงใน #$targetName';
  }

  @override
  String get channelFollowSuccessDismiss => 'เข้าใจแล้ว!';

  @override
  String get channelFollowBarrier =>
      'ติดตามช่องนี้เพื่อรับประกาศเหล่านี้ในช่องที่คุณเลือก';

  @override
  String get channelHeaderFollow => 'ติดตามช่อง';

  @override
  String get chatMessagePublish => 'เผยแพร่';

  @override
  String get chatMessagePublished => 'เผยแพร่แล้ว';

  @override
  String get chatMessagePublishConfirmTitle => 'เผยแพร่ข้อความหรือไม่';

  @override
  String get chatMessagePublishConfirmBody =>
      'การดำเนินการนี้จะส่งสำเนาไปยังทุกช่องที่ติดตามช่องนี้';

  @override
  String get chatMessagePublishedToast => 'ข้อความเผยแพร่แล้ว';

  @override
  String get chatMessageAlreadyPublished => 'ข้อความนี้เผยแพร่แล้ว';

  @override
  String get chatMessagePublishFailedTitle => 'ไม่สามารถเผยแพร่ข้อความนี้ได้';

  @override
  String get chatMessagePublishFailedBody =>
      'เกิดข้อผิดพลาด ลองอีกครั้งในภายหลัง';

  @override
  String get chatMessagePublishLimitTitle => 'ช้าลงหน่อย';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'คุณจะสามารถเผยแพร่ได้อีกครั้งใน $duration';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'คุณกำลังเผยแพร่เร็วเกินไป โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get chatMessageDeletePublished =>
      'การดำเนินการนี้จะลบสำเนาที่ส่งไปยังช่องที่ติดตามช่องนี้ด้วย';

  @override
  String get chatMessageEditPublishedTitle =>
      'แก้ไขข้อความที่เผยแพร่แล้วหรือไม่?';

  @override
  String get chatMessageEditPublishedBody =>
      'การดำเนินการนี้จะอัปเดตสำเนาที่ส่งไปยังช่องที่ติดตามช่องนี้ด้วย';

  @override
  String get chatMessageEditPublishedSave => 'บันทึก';

  @override
  String get chatMessageEditLimitTitle => 'ช้าลงหน่อย';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'คุณสามารถแก้ไขข้อความที่เผยแพร่นี้ได้อีกครั้งใน $duration';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'คุณกำลังแก้ไขข้อความที่เผยแพร่นี้เร็วเกินไป โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get chatMessageOriginalDeleted => '[ข้อความต้นฉบับถูกลบแล้ว]';

  @override
  String get userTagCommunity => 'คอมมูนิตี้';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username ตั้งให้ช่องนี้ติดตาม $source ข้อความที่เผยแพร่ที่นั่นจะปรากฏที่นี่';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username ตั้งให้ช่องนี้ติดตาม $source';
  }

  @override
  String get publishNudgeNotSent => 'ยังไม่ได้ส่งให้ผู้ติดตาม';

  @override
  String get publishNudgeHideForever => 'ไม่ต้องแสดงอีก';

  @override
  String get publishNudgeDismiss => 'ปิด';

  @override
  String get channelSettingsFollowedChannels => 'ช่องที่ติดตาม';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'ช่องประกาศที่ช่องนี้ติดตาม หากต้องการหยุดรับสำเนา ให้ยกเลิกการติดตาม';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'ช่องประกาศที่ช่องต่างๆ ในคอมมูนิตี้นี้ติดตามอยู่';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'จาก $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'หยุดอัปเดตชั่วคราวเนื่องจากช่องต้นทางไม่พร้อมใช้งานแล้ว';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'เลิกติดตาม $name ไหม';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'ช่องนี้จะหยุดรับสำเนาจากช่องประกาศนั้น';

  @override
  String get channelSettingsUnfollow => 'ยกเลิกการติดตาม';

  @override
  String get crosspostCommunityTitle => 'คอมมูนิตี้';

  @override
  String get crosspostGoToCommunity => 'ไปที่คอมมูนิตี้';

  @override
  String get crosspostJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get crosspostSourceFailed =>
      'ไม่สามารถโหลดคอมมูนิตี้นี้ได้ ลองอีกครั้งในอีกสักครู่';

  @override
  String crosspostMembers(int count) {
    return 'สมาชิก $count คน';
  }

  @override
  String crosspostOnline(int count) {
    return '$count ออนไลน์';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วินาที',
      one: '1 วินาที',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'ไม่รองรับประเภทช่องนี้';

  @override
  String get channelUnsupportedBody => 'แอปเวอร์ชันนี้ไม่รองรับช่องประเภทนี้';

  @override
  String get channelDetailsUnsupportedChannel => 'ช่องที่ไม่รองรับ';

  @override
  String get forumChannelTypeForum => 'ฟอรัม';

  @override
  String get forumChannelTypeForumDescription => 'โพสต์ที่จัดตามหัวข้อและแท็ก';

  @override
  String get forumChannelTypeMedia => 'สื่อ';

  @override
  String get forumChannelTypeMediaDescription => 'โพสต์ที่เน้นรูปภาพและวิดีโอ';

  @override
  String get forumNewPost => 'โพสต์ใหม่';

  @override
  String get forumNewMediaPost => 'โพสต์สื่อใหม่';

  @override
  String get forumSearchPosts => 'ค้นหาโพสต์';

  @override
  String get forumViewOptions => 'เรียงลำดับและมุมมอง';

  @override
  String get forumSearchIndexing =>
      'ระบบยังเตรียมการค้นหาสำหรับคอมมูนิตี้นี้อยู่ โพสต์จะแสดงที่นี่ทันทีที่พร้อม';

  @override
  String get forumNoPosts => 'ยังไม่มีโพสต์ใดๆ';

  @override
  String get forumNoPostsHint => 'เป็นคนแรกที่เริ่มบทสนทนาที่นี่';

  @override
  String get forumNoSearchResults => 'ไม่พบโพสต์ที่ตรงกับการค้นหาของคุณ';

  @override
  String get forumNoSearchResultsHint => 'ลองใช้คำอื่น หรือล้างตัวกรองแท็ก';

  @override
  String get forumCreateFirstPost => 'สร้างโพสต์แรก';

  @override
  String get forumOlderPosts => 'โพสต์เก่ากว่า';

  @override
  String get forumPostsLoadFailed => 'ไม่สามารถโหลดโพสต์ได้';

  @override
  String get forumRetry => 'ลองอีกครั้ง';

  @override
  String get forumPostPinned => 'ปักหมุดแล้ว';

  @override
  String get forumPostLocked => 'ล็อกแล้ว';

  @override
  String get forumPostArchived => 'เก็บถาวรแล้ว';

  @override
  String get forumPostNewBadge => 'ใหม่';

  @override
  String get forumPostStarterDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String get forumPostBlockedAuthor => 'โพสต์จากคนที่คุณบล็อก';

  @override
  String get threadBlockedAuthor => 'เธรดจากคนที่คุณบล็อก';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความใหม่',
      one: '$count ข้อความใหม่',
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
  String get forumPostReact => 'เพิ่มรีแอ็กชันเริ่มต้น';

  @override
  String get forumOpenPost => 'เปิดโพสต์';

  @override
  String get forumEditTags => 'แก้ไขแท็ก';

  @override
  String get forumSaveTags => 'บันทึกแท็ก';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกได้สูงสุด $count แท็ก',
      one: 'เลือกได้สูงสุด 1 แท็ก',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'ปักหมุดโพสต์';

  @override
  String get forumUnpinPost => 'เลิกปักหมุดโพสต์';

  @override
  String get forumMarkPostRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get forumReportPost => 'รายงานโพสต์';

  @override
  String get forumCopyPostLink => 'คัดลอกลิงก์';

  @override
  String get forumPostGuidelines => 'แนวทางการโพสต์';

  @override
  String get forumGuidelinesPlaceholder =>
      'บอกผู้คนว่าควรโพสต์อะไรที่นี่และโพสต์อย่างไร';

  @override
  String get forumPostTitle => 'หัวข้อ';

  @override
  String get forumPostMessage => 'ข้อความ';

  @override
  String get forumPostMessagePlaceholder => 'เขียนข้อความแรกของโพสต์ของคุณ';

  @override
  String get forumPostMediaPlaceholder => 'เพิ่มคำบรรยาย';

  @override
  String get forumPostTags => 'แท็ก';

  @override
  String get forumPostTagsRequired => 'แท็ก (จำเป็น)';

  @override
  String get forumPostAddMedia => 'เพิ่มสื่อ';

  @override
  String get forumPostAddFile => 'เพิ่มไฟล์';

  @override
  String get forumPostRemoveAttachment => 'ลบไฟล์แนบ';

  @override
  String get forumPostSubmit => 'โพสต์';

  @override
  String get forumPostTitleRequired => 'ตั้งหัวข้อให้โพสต์ของคุณ';

  @override
  String get forumPostMediaRequired =>
      'เพิ่มรูปภาพหรือวิดีโออย่างน้อยหนึ่งรายการเพื่อโพสต์ที่นี่';

  @override
  String get forumPostContentRequired => 'เขียนข้อความหรือเพิ่มไฟล์';

  @override
  String get forumSortLatestActivity => 'มีความเคลื่อนไหวล่าสุด';

  @override
  String get forumSortCreationTime => 'วันที่โพสต์';

  @override
  String get forumLayoutList => 'มุมมองรายการ';

  @override
  String get forumLayoutGallery => 'มุมมองแกลเลอรี';

  @override
  String get forumNewPostsUnread => 'แสดงว่ายังไม่ได้อ่านเมื่อมีโพสต์ใหม่';

  @override
  String get forumNewPostsUnreadDescription =>
      'ทำเครื่องหมายช่องนี้ว่ายังไม่ได้อ่านเมื่อมีคนสร้างโพสต์';

  @override
  String get forumPostSlowmode => 'โหมดหน่วงเวลาการโพสต์';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'ต้องรอระหว่างการสร้างโพสต์แต่ละครั้ง ผู้ที่มีสิทธิ์ \"$bypassSlowmodePermissionLabel\" สามารถข้ามได้';
  }

  @override
  String get forumMessageSlowmode => 'โหมดหน่วงเวลาข้อความในโพสต์';

  @override
  String get forumMessageSlowmodeDescription =>
      'โหมดหน่วงเวลาที่ใช้กับข้อความในโพสต์ใหม่';

  @override
  String get forumDefaultAutoArchive => 'ซ่อนหลังไม่ใช้งาน';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'โพสต์ใหม่จะถูกเก็บถาวรเมื่อไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get forumDefaultReaction => 'รีแอ็กชันเริ่มต้น';

  @override
  String get forumSetDefaultReaction => 'เลือกอิโมจิ';

  @override
  String get forumChangeDefaultReaction => 'เปลี่ยน';

  @override
  String get forumRemoveDefaultReaction => 'ลบ';

  @override
  String get forumDefaultSortOrder => 'ลำดับการเรียงเริ่มต้น';

  @override
  String get forumDefaultLayout => 'เค้าโครงเริ่มต้น';

  @override
  String get forumTagMatchSetting => 'ตัวกรองแท็ก';

  @override
  String get forumTagMatchSome => 'ตรงกับแท็กที่เลือกแท็กใดก็ได้';

  @override
  String get forumTagMatchAll => 'ตรงกับแท็กที่เลือกทั้งหมด';

  @override
  String get forumRequireTag => 'บังคับใส่แท็ก';

  @override
  String get forumRequireTagDescription =>
      'ผู้คนต้องเลือกแท็กอย่างน้อยหนึ่งแท็กเมื่อสร้างโพสต์';

  @override
  String get forumHideMediaDownloads => 'ซ่อนตัวเลือกดาวน์โหลดสื่อ';

  @override
  String get forumHideMediaDownloadsDescription =>
      'ซ่อนตัวเลือกดาวน์โหลด เปิดในเบราว์เซอร์ และคัดลอกลิงก์ สำหรับรูปภาพและวิดีโอในโพสต์';

  @override
  String forumTagsTitle(int count, int max) {
    return 'แท็ก ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'แท็กช่วยให้ผู้คนค้นหาและกรองโพสต์ได้ เฉพาะผู้ดูแลเท่านั้นที่ใช้แท็กที่ควบคุมโดยผู้ดูแลได้';

  @override
  String get forumCreateTag => 'สร้างแท็ก';

  @override
  String get forumEditTag => 'แก้ไขแท็ก';

  @override
  String get forumSaveTag => 'บันทึกแท็ก';

  @override
  String get forumDeleteTag => 'ลบแท็ก';

  @override
  String get forumTagName => 'ชื่อแท็ก';

  @override
  String get forumTagEmoji => 'อิโมจิ';

  @override
  String get forumTagRemoveEmoji => 'ลบอิโมจิ';

  @override
  String get forumTagModerated => 'เฉพาะผู้ดูแลเท่านั้นที่ใช้ได้';

  @override
  String get forumTagModeratedDescription =>
      'เฉพาะสมาชิกที่จัดการเธรดได้เท่านั้นที่ใส่หรือนำแท็กนี้ออกได้';

  @override
  String get forumTagModeratedBadge => 'ควบคุมโดยผู้ดูแล';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'คุณจะโพสต์ได้อีกครั้งใน $seconds วินาที',
      one: 'คุณจะโพสต์ได้อีกครั้งใน 1 วินาที',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'เริ่มในโหมด P2P ไหม';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'เสียงและวิดีโอจะส่งถึงกันโดยตรงระหว่างผู้เข้าร่วม ทำให้มีความหน่วงต่ำกว่า ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน ผู้ที่เชื่อมต่อโดยตรงไม่ได้จะเข้าร่วมไม่ได้จนกว่าจะมีคนเปลี่ยนเป็นการโทรแบบมาตรฐาน';
  }

  @override
  String get voiceP2pStartConfirm => 'เริ่มในโหมด P2P';

  @override
  String get voiceP2pStartStandard => 'เริ่มการโทรแบบมาตรฐาน';

  @override
  String get voiceP2pJoinTitle => 'เข้าร่วมการโทรแบบ P2P ไหม';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'การโทรนี้เชื่อมต่อผู้เข้าร่วมถึงกันโดยตรง ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน หากคุณเชื่อมต่อโดยตรงไม่ได้ คุณจะเข้าร่วมไม่ได้จนกว่าจะมีคนเปลี่ยนเป็นการโทรแบบมาตรฐาน';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'ช่องนี้อนุญาตเฉพาะการโทรแบบ P2P ผู้เข้าร่วมจะเชื่อมต่อถึงกันโดยตรงและเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน หากคุณเชื่อมต่อโดยตรงไม่ได้ คุณจะเข้าร่วมไม่ได้';
  }

  @override
  String get voiceP2pJoinConfirm => 'เข้าร่วม';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'ไม่ต้องถามอีก ยินยอมเสมอ';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'ยินยอมเข้าร่วมการโทรแบบ P2P เสมอ';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'เข้าร่วมการโทรแบบ P2P โดยไม่ต้องถาม ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'การเชื่อมต่อโดยตรง สื่อถูกเข้ารหัสระหว่างผู้เข้าร่วม';

  @override
  String get voiceP2pSwitchToStandard => 'สลับไปเป็นการโทรแบบมาตรฐาน';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'ทุกคนในสายจะย้ายไปใช้การโทรแบบมาตรฐานผ่านเซิร์ฟเวอร์';

  @override
  String get voiceP2pPeerFailedDescription =>
      'ไม่สามารถเชื่อมต่อโดยตรงได้ ออกจากสายหรือเปลี่ยนทุกคนไปใช้การโทรแบบมาตรฐาน';

  @override
  String get voiceP2pUnavailableError => 'ขณะนี้ไม่สามารถโทรแบบ P2P ได้';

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
      'การโทรนี้เป็นแบบ P2P และต้องได้รับความยินยอมจากคุณก่อนเข้าร่วม';

  @override
  String get voiceChannelFullError => 'สายนี้เต็มแล้ว';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'ไม่สามารถแชร์หน้าจอจากอุปกรณ์นี้ในการโทรแบบ P2P ได้';

  @override
  String get channelMenuJoinP2p => 'เริ่มการโทรแบบ P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'การโทรแบบ P2P เท่านั้น';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'ผู้เข้าร่วมจะเชื่อมต่อถึงกันโดยตรงและเห็นที่อยู่ IP ของกันและกัน ทุกคนต้องยินยอมก่อนเข้าร่วม เข้าร่วมได้สูงสุด $maxParticipants คน';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'ไม่สามารถเชื่อมต่อโดยตรงกับ $name ได้';
  }

  @override
  String get favoritesRenameCategory => 'เปลี่ยนชื่อหมวดหมู่';

  @override
  String get friendAcceptFailedTitle => 'ไม่สามารถตอบรับคำขอเป็นเพื่อนได้';

  @override
  String get friendAcceptUnavailable =>
      'คำขอเป็นเพื่อนนั้นไม่พร้อมใช้งานแล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get friendAcceptClaimToAccept =>
      'ลงทะเบียนให้เสร็จสิ้นเพื่อยอมรับคำขอเป็นเพื่อน';

  @override
  String get friendAcceptFailedMessage =>
      'ไม่สามารถตอบรับคำขอเป็นเพื่อนได้ โปรดลองอีกครั้ง';

  @override
  String get friendCancelFailedTitle => 'ยกเลิกคำขอเป็นเพื่อนไม่ได้';

  @override
  String get friendIgnoreFailedTitle => 'ไม่สามารถเพิกเฉยคำขอเป็นเพื่อนได้';

  @override
  String get friendIgnoreFailedMessage =>
      'ไม่สามารถเพิกเฉยคำขอเป็นเพื่อนได้ โปรดลองอีกครั้ง';

  @override
  String get friendRemoveFailedTitle => 'ลบเพื่อนไม่ได้';

  @override
  String get friendRemoveFailedMessage => 'นำเพื่อนคนนี้ออกไม่ได้ ลองอีกครั้ง';

  @override
  String get userBlockFailedTitle => 'บล็อกผู้ใช้ไม่ได้';

  @override
  String get userBlockSystemAccount => 'ไม่สามารถบล็อกบัญชีนี้ได้';

  @override
  String get userBlockFailedMessage => 'บล็อกผู้ใช้รายนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get userUnblockFailedTitle => 'ไม่สามารถเลิกบล็อกผู้ใช้ได้';

  @override
  String get userUnblockFailedMessage =>
      'เลิกบล็อกผู้ใช้รายนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'ยกเลิกคำขอเป็นเพื่อนที่ส่งถึง $userName ใช่หรือไม่';
  }

  @override
  String get errorSomethingWentWrongTitle => 'เกิดข้อผิดพลาด';

  @override
  String get errorUnexpectedTryAgain =>
      'เกิดข้อผิดพลาดที่ไม่คาดคิด ลองอีกครั้ง';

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
  String get errorMessagingPausedTitle => 'การส่งข้อความหยุดชั่วคราว';

  @override
  String get errorMessagingPausedMessage =>
      'ขณะนี้การส่งข้อความในบัญชีของคุณหยุดชั่วคราว โปรดดูอีเมลของคุณ แล้วทำขั้นตอนง่าย ๆ เพียงขั้นตอนเดียวเพื่อใช้งานต่อ';

  @override
  String get errorFeatureDisabledTitle => 'ปิดใช้งานฟีเจอร์ชั่วคราว';

  @override
  String get errorFeatureDisabledMessage =>
      'ฟีเจอร์นี้ถูกหยุดชั่วคราว โปรดลองอีกครั้งในภายหลัง';

  @override
  String get dmErrorStartConversationTitle => 'ไม่สามารถเริ่มการสนทนานี้ได้';

  @override
  String get dmErrorCannotMessageMessage =>
      'พวกเขาอาจไม่รับข้อความจากคุณ หรือคุณไม่ได้อยู่ในคอมมูนิตี้เดียวกันแล้ว';

  @override
  String get dmErrorUnknownUserMessage =>
      'ผู้ใช้รายนี้ไม่มีอยู่อีกต่อไปแล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get dmErrorClaimMessage =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะสามารถเริ่มข้อความส่วนตัวได้';

  @override
  String get dmErrorVerifyEmailMessage =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะสามารถเริ่มข้อความส่วนตัวได้';

  @override
  String get dmErrorTooManyRecipientsTitle => 'กลุ่มนี้มีสมาชิกมากเกินไป';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'คุณเพิ่มคนเกินจำนวนที่แชทกลุ่มอนุญาต โปรดนำออกบางคนแล้วลองอีกครั้ง';

  @override
  String get dmErrorMaxGroupDmsTitle => 'คุณถึงขีดจำกัดแชทกลุ่มแล้ว';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'คุณหรือคนที่คุณกำลังเพิ่มมีแชทกลุ่มเปิดอยู่ครบจำนวนสูงสุดแล้ว ออกจากแชทกลุ่มหนึ่งแล้วลองอีกครั้ง';

  @override
  String get groupDmAddFailedTitle => 'เพิ่มเข้ากลุ่มไม่ได้';

  @override
  String get groupDmInviteFailedTitle => 'สร้างลิงก์เชิญไม่ได้';

  @override
  String get dmCloseFailedTitle => 'ปิดข้อความส่วนตัวไม่ได้';

  @override
  String get groupDmLeaveFailedTitle => 'ออกจากกลุ่มไม่ได้';

  @override
  String get inviteJoinFailedTitle => 'ไม่สามารถเข้าร่วมคอมมูนิตี้ได้';

  @override
  String get inviteErrorPausedMessage =>
      'ผู้ดูแลระบบหยุดคำเชิญชั่วคราว คุณจึงเข้าร่วมตอนนี้ไม่ได้';

  @override
  String get inviteErrorAtCapacityTitle => 'คอมมูนิตี้เต็ม';

  @override
  String get inviteErrorAtCapacityMessage =>
      'คอมมูนิตี้นี้มีสมาชิกเต็มจำนวนแล้วและไม่สามารถรับสมาชิกใหม่ได้ในขณะนี้';

  @override
  String get inviteErrorPresenceTitle => 'ต้องเชื่อมต่อเกตเวย์';

  @override
  String get inviteErrorPresenceMessage =>
      'คำเชิญชั่วคราวต้องใช้การเชื่อมต่อแบบเรียลไทม์ ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get inviteErrorBannedTitle => 'คุณถูกแบน';

  @override
  String get inviteErrorBannedMessage =>
      'คุณถูกแบนจากคอมมูนิตี้นี้และไม่สามารถเข้าร่วมได้';

  @override
  String get inviteErrorIpBannedTitle => 'IP ของคุณถูกแบน';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP ของคุณถูกแบนจากคอมมูนิตี้นี้ คุณจึงเข้าร่วมไม่ได้';

  @override
  String get inviteErrorClaimTitle => 'ต้องยืนยันบัญชี';

  @override
  String get inviteErrorClaimMessage =>
      'เพิ่มอีเมลและรหัสผ่านลงในบัญชีของคุณก่อน';

  @override
  String get leaveCommunityFailedTitle => 'ออกจากคอมมูนิตี้ไม่สำเร็จ';

  @override
  String get leaveCommunityFailedMessage =>
      'ไม่สามารถออกได้ในขณะนี้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get chatSendFailedTitle => 'ส่งข้อความไม่สำเร็จ';

  @override
  String get chatSendFailedMessage => 'ลองส่งข้อความของคุณอีกครั้ง';

  @override
  String get chatSendTooQuickTitle => 'คุณส่งข้อความเร็วเกินไป';

  @override
  String get chatRateLimitedMessage =>
      'ช้าลงหน่อย โปรดรอสักครู่ก่อนลองอีกครั้ง';

  @override
  String get chatMatureContentTitle => 'ไม่อนุญาตเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get chatMatureContentGuildMessage =>
      'ช่องนี้ไม่ได้ถูกตั้งค่าให้มีเนื้อหาสำหรับผู้ใหญ่ เนื้อหาสำหรับผู้ใหญ่สามารถส่งได้เฉพาะในช่องที่ถูกตั้งค่าให้มีเนื้อหาสำหรับผู้ใหญ่เท่านั้น หากเหมาะสม โปรดขอให้ผู้ดูแลอัปเดตช่องนี้';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'คุณหรือบุคคลที่คุณกำลังส่งข้อความด้วยได้เลือกที่จะบล็อกสื่อที่ละเอียดอ่อนในข้อความส่วนตัวแล้ว คุณทั้งคู่สามารถเปลี่ยนแปลงการตั้งค่านี้ได้ใน $settingsPath';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'กลุ่มนี้ไม่ได้ตั้งค่าสำหรับเนื้อหาสำหรับผู้ใหญ่ เจ้าของกลุ่มสามารถเปิดใช้งานเนื้อหาสำหรับผู้ใหญ่ในการตั้งค่ากลุ่มได้ หากทุกคนในกลุ่มมีอายุ 18 ปีขึ้นไป';

  @override
  String get chatFileTooLargeTitle => 'ไฟล์มีขนาดใหญ่เกินไป';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'ไฟล์ที่คุณกำลังอัปโหลดมีขนาดเกิน $maxSize ต่อไฟล์';
  }

  @override
  String get chatHeavyTitle => 'โอ้โห หนักเลย';

  @override
  String get chatReactionsHeavyMessage =>
      'ข้อความนี้มีรีแอ็กชันเยอะมาก ต้องนำรีแอ็กชันบางส่วนออกก่อนจึงจะเพิ่มใหม่ได้';

  @override
  String get chatReactionTimedOut =>
      'คุณไม่สามารถเพิ่มรีแอ็กชันใหม่ได้ในขณะที่ถูกพักการใช้งานชั่วคราว';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '$count ไฟล์',
    );
    return 'คุณอัปโหลดได้ครั้งละ $_temp0 เท่านั้น ลองอีกครั้งโดยใช้ไฟล์น้อยลง';
  }

  @override
  String get chatEditTooQuickTitle => 'คุณแก้ไขข้อความเร็วเกินไป';

  @override
  String get chatEditFailedMessage => 'ลองแก้ไขข้อความของคุณอีกครั้ง';

  @override
  String get chatDeleteTooQuickTitle => 'คุณลบข้อความเร็วเกินไป';

  @override
  String get chatDeleteTooQuickMessage => 'รอสักครู่ก่อนลบข้อความอื่น';

  @override
  String get chatDeleteFailedTitle => 'ลบข้อความไม่ได้';

  @override
  String get chatDeleteFailedMessage => 'ลองลบข้อความอีกครั้ง';

  @override
  String get chatAttachmentDeleteFailedTitle => 'ลบไฟล์แนบไม่สำเร็จ';

  @override
  String get chatAttachmentDeleteFailedMessage => 'ลองลบไฟล์แนบนั้นอีกครั้ง';

  @override
  String get chatAltTextFailedTitle => 'อัปเดตข้อความอธิบายรูปภาพไม่ได้';

  @override
  String get chatAltTextUnknownMessage => 'ข้อความนี้ไม่มีอยู่อีกต่อไปแล้ว';

  @override
  String get chatAltTextNoPermission => 'คุณไม่สามารถแก้ไขข้อความนี้ได้';

  @override
  String get chatAltTextUnavailable =>
      'ไม่สามารถแก้ไขได้ชั่วคราว โปรดลองอีกครั้งในภายหลัง';

  @override
  String get chatAltTextFailedMessage =>
      'ไม่สามารถอัปเดตข้อความอธิบายรูปภาพได้ โปรดลองอีกครั้ง';

  @override
  String get chatPinFailedTitle => 'ปักหมุดข้อความไม่สำเร็จ';

  @override
  String get chatUnpinFailedTitle => 'เลิกปักหมุดข้อความไม่สำเร็จ';

  @override
  String get chatPinFailedMessage => 'เกิดข้อผิดพลาด โปรดลองอีกครั้งในภายหลัง';

  @override
  String get chatPinBlockedMessage =>
      'คุณไม่สามารถโต้ตอบกับผู้ใช้นี้ได้ในขณะนี้';

  @override
  String get bookmarkLimitTitle => 'ถึงขีดจำกัดบุ๊กมาร์กแล้ว';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '$count รายการ',
    );
    return 'คุณมีบุ๊กมาร์กครบ $_temp0 แล้ว ลบหนึ่งรายการเพื่อเพิ่มรายการใหม่';
  }

  @override
  String get errorContentBlockedTitle => 'เนื้อหาถูกบล็อก';

  @override
  String get errorContentBlockedMessage =>
      'ดำเนินการไม่สำเร็จเนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคิดว่าเกิดข้อผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'ดำเนินการไม่สำเร็จเนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคิดว่าเกิดข้อผิดพลาด โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String get channelDeletedToast => 'ช่องถูกลบแล้ว';

  @override
  String get categoryDeletedToast => 'ลบหมวดหมู่แล้ว';

  @override
  String get channelDeleteNoPermissionTitle => 'คุณไม่สามารถลบรายการนี้ได้';

  @override
  String get channelDeleteNoPermissionChannel => 'คุณไม่มีสิทธิ์ลบช่องนี้';

  @override
  String get channelDeleteNoPermissionCategory => 'คุณไม่มีสิทธิ์ลบหมวดหมู่นี้';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'ถูกลบไปแล้ว';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'ช่องนี้ไม่มีอยู่อีกต่อไปแล้ว อาจถูกลบไปแล้ว';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'หมวดหมู่นี้ไม่มีอยู่อีกต่อไปแล้ว อาจถูกลบไปแล้ว';

  @override
  String get channelDeleteFailedChannelTitle => 'ไม่สามารถลบช่องนี้ได้';

  @override
  String get channelDeleteFailedCategoryTitle => 'ไม่สามารถลบหมวดหมู่นี้ได้';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'ไม่สามารถอัปเดตสิทธิ์ช่องได้';

  @override
  String get channelSettingsSaveFailedTitle =>
      'ไม่สามารถบันทึกการตั้งค่าช่องได้';

  @override
  String get emojiSlotsFullTitle => 'ไม่มีช่องใส่อิโมจิว่าง';

  @override
  String get stickerSlotsFullTitle => 'ไม่มีช่องสติกเกอร์ว่าง';

  @override
  String get emojiSomeFailedMessage =>
      'ตรวจสอบไฟล์เหล่านี้แล้วลองอีกครั้งด้วยรูปภาพที่เล็กลงหรือเรียบง่ายขึ้น';

  @override
  String get emojiNameInvalidCharacters =>
      'ชื่ออิโมจิใช้ได้เฉพาะตัวอักษร ตัวเลข และขีดล่างเท่านั้น';

  @override
  String get emojiErrorGoneTitle => 'อิโมจินี้ไม่มีแล้ว';

  @override
  String get emojiRenameGoneMessage =>
      'อิโมจิอาจถูกลบไปแล้ว ชื่อจึงเปลี่ยนกลับไปเป็นชื่อเดิม';

  @override
  String get emojiRenameNoPermissionTitle =>
      'คุณไม่สามารถเปลี่ยนชื่ออิโมจินี้ได้';

  @override
  String get emojiRenameNoPermissionMessage =>
      'คุณไม่มีสิทธิ์เปลี่ยนชื่ออิโมจินี้ ชื่อจึงถูกเปลี่ยนกลับเป็นชื่อเดิม';

  @override
  String get emojiRenameRateLimitedMessage =>
      'โปรดรอสักครู่แล้วลองเปลี่ยนชื่ออีกครั้ง';

  @override
  String get emojiRenameFailedMessage =>
      'ชื่อถูกเปลี่ยนกลับเป็นชื่อเดิม โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get emojiDeleteGoneMessage => 'ดูเหมือนว่าถูกลบไปแล้ว';

  @override
  String get emojiDeleteNoPermissionTitle => 'คุณไม่สามารถลบอิโมจินี้ได้';

  @override
  String get emojiDeleteNoPermissionMessage => 'คุณไม่มีสิทธิ์ลบอิโมจินี้';

  @override
  String get emojiDeleteRateLimitedMessage => 'โปรดรอสักครู่แล้วลองลบอีกครั้ง';

  @override
  String get stickerTooLargeTitle => 'สติกเกอร์มีขนาดใหญ่เกินไป';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'บริการอัปโหลดปฏิเสธสติกเกอร์นี้เนื่องจากมีขนาดใหญ่กว่า $maxSize ลองใช้ไฟล์ที่เล็กลง รูปภาพที่เรียบง่ายขึ้น หรือภาพเคลื่อนไหวที่สั้นลง';
  }

  @override
  String get stickerCreateFailedMessage =>
      'เกิดข้อผิดพลาดขณะเตรียมสติกเกอร์นี้ ลองใช้ไฟล์อื่นหรือลองอีกครั้งในภายหลัง';

  @override
  String get stickerUpdateFailedTitle => 'อัปเดตสติกเกอร์นี้ไม่สำเร็จ';

  @override
  String get moderationTimeoutFailed =>
      'พักการใช้งานสมาชิกชั่วคราวไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationRemoveTimeoutFailed =>
      'ยกเลิกการพักการใช้งานชั่วคราวไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationKickFailed => 'เตะสมาชิกออกไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationBanFailed => 'แบนสมาชิกไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get transferOwnershipFailedTitle => 'โอนความเป็นเจ้าของไม่สำเร็จ';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'ไม่สามารถโอนความเป็นเจ้าของให้กับ $username ได้ในขณะนี้';
  }

  @override
  String get revokeBanFailedTitle => 'ยกเลิกการแบนไม่ได้';

  @override
  String get voiceModerationNoPermissionTitle => 'คุณไม่สามารถดำเนินการนี้ได้';

  @override
  String get voiceModerationNoPermissionMessage =>
      'คุณไม่มีสิทธิ์ดำเนินการนี้กับสมาชิกคนนี้';

  @override
  String get voiceModerationLeftTitle => 'พวกเขาออกจากการโทรแล้ว';

  @override
  String get voiceModerationLeftMessage =>
      'สมาชิกรายนี้ไม่ได้อยู่ในช่องเสียงแล้ว';

  @override
  String get voiceModerationUnknownMemberTitle => 'ไม่พบสมาชิก';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'สมาชิกรายนี้ไม่ได้อยู่ในคอมมูนิตี้แล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get voiceJoinTimedOut =>
      'คุณเข้าร่วมไม่ได้ในขณะที่ถูกพักการใช้งานชั่วคราว';

  @override
  String get voiceJoinClaimAccount =>
      'ยืนยันบัญชีของคุณเพื่อเข้าร่วมช่องเสียงนี้';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'ยืนยันบัญชีเพื่อเริ่มหรือเข้าร่วมการโทรแบบ 1:1';

  @override
  String get voiceJoinUserLimit =>
      'ช่องเสียงนี้มีผู้ใช้เต็มแล้ว ลองอีกครั้งในภายหลัง หรือเข้าร่วมช่องอื่น';

  @override
  String get voiceJoinConnectionLimit =>
      'คุณถึงขีดจำกัดการเชื่อมต่อของช่องเสียงนี้แล้ว';

  @override
  String get voiceJoinChannelUnavailable => 'ช่องเสียงนี้ไม่พร้อมใช้งานแล้ว';

  @override
  String get avatarUploadFailedTitle => 'อัปโหลดรูปโปรไฟล์ไม่ได้';

  @override
  String get bannerUploadFailedTitle => 'อัปโหลดแบนเนอร์ไม่ได้';

  @override
  String get animatedImageUseStatic => 'อัปโหลดรูปภาพนิ่งแทน';

  @override
  String get passkeyDeleteFailedTitle => 'ลบพาสคีย์ไม่ได้';

  @override
  String get premiumPaymentsUnavailableTitle => 'ไม่สามารถชำระเงินได้';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'ขณะนี้ไม่สามารถชำระเงินได้ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get premiumNoSubscriptionTitle => 'ไม่มีการสมัครสมาชิกที่ใช้งานอยู่';

  @override
  String get premiumNoSubscriptionMessage =>
      'เราไม่พบการสมัครสมาชิกที่ใช้งานอยู่สำหรับบัญชีนี้ โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get premiumAlreadyCancelingTitle => 'ตั้งค่าให้ยกเลิกไว้แล้ว';

  @override
  String get premiumAlreadyCancelingMessage =>
      'การสมัครของคุณถูกตั้งค่าให้ยกเลิกเมื่อสิ้นสุดรอบบิลแล้ว';

  @override
  String get premiumNotCancelingTitle => 'การสมัครสมาชิกไม่ได้ตั้งค่าให้ยกเลิก';

  @override
  String get premiumNotCancelingMessage =>
      'การสมัครของคุณไม่ได้ตั้งค่าให้ยกเลิก จึงไม่มีอะไรให้เปิดใช้งานอีกครั้ง';

  @override
  String get premiumCancelFailedTitle => 'ยกเลิกการสมัครสมาชิกไม่ได้';

  @override
  String get premiumCancelFailedMessage =>
      'เกิดข้อผิดพลาดขณะยกเลิกการสมัครสมาชิกของคุณ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumReactivateFailedTitle =>
      'เปิดใช้งานการสมัครสมาชิกของคุณอีกครั้งไม่ได้';

  @override
  String get premiumReactivateFailedMessage =>
      'เกิดข้อผิดพลาดขณะเปิดใช้งานการสมัครสมาชิกของคุณอีกครั้ง โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumRefundConfirmTitle =>
      'คืนเงินสำหรับการซื้อล่าสุดของคุณหรือไม่';

  @override
  String get premiumRefundConfirmBody =>
      'ระบบจะคืนเงินสำหรับใบแจ้งหนี้ล่าสุดของคุณและยกเลิกการสมัครสมาชิกที่เกี่ยวข้อง คุณจะไม่สามารถคืนเงินด้วยตนเองได้อีกเป็นเวลา 30 วัน';

  @override
  String get premiumRefundConfirm => 'ขอคืนเงิน';

  @override
  String get premiumRefundIssuedToast =>
      'คืนเงินแล้ว อาจใช้เวลาสองสามวันทำการจึงจะแสดงในบัญชีของคุณ';

  @override
  String get premiumRefundOutsideWindowTitle => 'เกินระยะเวลาที่ขอคืนเงินได้';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'การซื้อล่าสุดของคุณไม่อยู่ในช่วงเวลาที่สามารถขอคืนเงินได้แล้ว โปรดติดต่อฝ่ายสนับสนุนสำหรับปัญหาการเรียกเก็บเงิน';

  @override
  String get premiumRefundCooldownTitle =>
      'คุณเพิ่งขอคืนเงินไปเมื่อไม่นานมานี้';

  @override
  String get premiumRefundCooldownMessage =>
      'คุณได้ใช้การคืนเงินด้วยตนเองไปแล้วเมื่อเร็วๆ นี้ คุณสามารถคืนเงินได้อีกครั้งเมื่อช่วงเวลาคูลดาวน์สิ้นสุดลง';

  @override
  String get premiumRefundNothingTitle => 'ไม่มีรายการที่ขอคืนเงินได้';

  @override
  String get premiumRefundNothingMessage =>
      'เราไม่พบการซื้อล่าสุดที่สามารถขอคืนเงินได้ในบัญชีนี้';

  @override
  String get premiumRefundFailedTitle => 'ไม่สามารถคืนเงินการซื้อนี้ได้';

  @override
  String get premiumRefundFailedMessage =>
      'เกิดข้อผิดพลาดขณะดำเนินการคืนเงินของคุณ หากยังคงเกิดข้อผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get premiumVerifyEmailTitle => 'ยืนยันอีเมลของคุณก่อน';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'คุณต้องยืนยันอีเมลก่อนจึงจะสามารถซื้อ $productName ได้';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'ไม่สามารถชำระเงินได้';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'บัญชีนี้ถูกบล็อกไม่ให้ชำระเงิน โปรดติดต่อ $supportEmail หากคุณต้องการความช่วยเหลือ';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'การชำระเงินถูกบล็อกสำหรับบัญชีนี้';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'เชื่อมต่อกับ $domain ไม่ได้ ตรวจสอบการเชื่อมต่ออินเทอร์เน็ตแล้วลองอีกครั้ง';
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
