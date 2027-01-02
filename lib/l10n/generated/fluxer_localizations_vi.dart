// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class FluxerLocalizationsVi extends FluxerLocalizations {
  FluxerLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get chatJumpToPresent => 'Đến tin nhắn mới nhất';

  @override
  String get chatViewingOlderMessages => 'Bạn đang xem tin nhắn cũ hơn';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Chuyển đến tin nhắn chưa đọc đầu tiên';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Đánh dấu đã đọc';

  @override
  String get chatNewMessagesBarMarkRead => 'Đánh dấu đã đọc';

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

    return '$unreadCountString+ tin nhắn mới kể từ $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount tin nhắn mới',
      one: '$unreadCount tin nhắn mới',
    );
    return '$_temp0 kể từ $compactTime';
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

    return '$unreadCountString+ tin nhắn mới kể từ $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount tin nhắn mới',
    );
    return '$_temp0 từ $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Có lỗi xảy ra với máy chủ này.\nSẽ được khắc phục trong giây lát!';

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
  String get gatewayReconnectingToast => 'Đang kết nối lại…';

  @override
  String get gatewayReconnectTryAgain => 'Thử lại';

  @override
  String get gatewayConnectedToast => 'Đã kết nối';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Bạn đang ngoại tuyến. Fluxer sẽ tự kết nối lại khi bạn có mạng trở lại.';

  @override
  String get sessionExpiredToast =>
      'Phiên của bạn đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Tài khoản của bạn sẽ bị xóa vào $date. Đăng nhập trước thời điểm đó sẽ hủy việc xóa.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Tài khoản của bạn đã được lên lịch xóa. Đăng nhập trước ngày xóa sẽ hủy việc xóa.';

  @override
  String get accountDeletionImmediateNotice =>
      'Chúng tôi đang xóa tài khoản của bạn. Nếu tài khoản của bạn có địa chỉ email, chúng tôi sẽ gửi email cho bạn khi hoàn tất.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Chúng tôi đang xóa tài khoản của bạn.';

  @override
  String get accountDisabledNotice =>
      'Tài khoản của bạn đã được vô hiệu hóa. Hãy đăng nhập lại bất cứ khi nào bạn muốn sử dụng.';

  @override
  String splashStartupFailed(String error) {
    return 'Không thể khởi động: $error';
  }

  @override
  String get retry => 'Thử lại';

  @override
  String get splashConnectionLost => 'Mất kết nối';

  @override
  String get splashViewOnStatusPage => 'Xem trên trang trạng thái';

  @override
  String get splashConnectionIssuesPrompt => 'Gặp vấn đề kết nối?';

  @override
  String get splashStatusPageLink => 'Trang trạng thái';

  @override
  String get splashReadIncident => 'Đọc sự cố';

  @override
  String get splashIncidentHistory => 'Lịch sử sự cố';

  @override
  String get nagbarLearnMore => 'Tìm hiểu thêm';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Lịch bảo trì vào lúc $localizedTime. Thời gian dự kiến: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Đang bảo trì. Thời gian dự kiến: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Đã hoàn tất bảo trì.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Chào $displayName, hãy xác nhận tài khoản để tránh mất quyền truy cập.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Chào $displayName, vui lòng xác minh địa chỉ email của bạn.';
  }

  @override
  String get verificationResendEmail => 'Gửi lại email';

  @override
  String get verificationEmailSent =>
      'Đã gửi email xác minh. Kiểm tra hộp thư đến của bạn.';

  @override
  String get verificationEmailRateLimited =>
      'Bạn đã yêu cầu quá nhiều email xác minh. Vui lòng đợi một lát rồi thử lại.';

  @override
  String get nagbarOpenSettings => 'Mở cài đặt';

  @override
  String get systemPermissionSettingsTitle => 'Bật quyền';

  @override
  String get systemPermissionSettingsOpenSettings => 'Mở cài đặt';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName không có quyền truy cập micrô của bạn. Bạn có thể bật tính năng này trong cài đặt quyền riêng tư của thiết bị.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName không có quyền truy cập máy ảnh của bạn. Bạn có thể bật tính năng này trong cài đặt quyền riêng tư của thiết bị.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName không có quyền truy cập vào thư viện ảnh của bạn. Bạn có thể bật quyền này trong cài đặt quyền riêng tư trên thiết bị của mình.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName không có quyền gửi thông báo. Bạn có thể bật tính năng này trong cài đặt thiết bị của mình.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Đăng ký của bạn đã không được gia hạn, nhưng bạn vẫn có quyền truy cập vào các đặc quyền của $productName cho đến ngày $graceDate. Hãy hành động ngay bây giờ nếu không bạn sẽ mất tất cả các đặc quyền.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Gói đăng ký $productName của bạn không gia hạn được. Bạn vẫn giữ các đặc quyền $productName cho đến $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Gói đăng ký $productName của bạn đã hết hạn. Gia hạn ngay để giữ các đặc quyền.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Gói đăng ký $productName của bạn đã hết hạn.';
  }

  @override
  String get nagbarManageSubscription => 'Quản lý gói đăng ký';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Chào mừng bạn đến với $productFullName. Khám phá các đặc quyền $productName của bạn và quản lý đăng ký của bạn.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Xem các tính năng của $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Bạn có một mã quà tặng mới đang chờ trong kho quà tặng của mình.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Bạn có $count mã quà tặng mới đang chờ trong kho quà tặng của mình.';
  }

  @override
  String get nagbarViewGiftInventory => 'Xem kho quà';

  @override
  String get nagbarVisionaryMfa =>
      'Bật xác thực hai yếu tố để bảo vệ tài khoản Visionary của bạn.';

  @override
  String get nagbarEnableMfa => 'Bật 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Bật thông báo để bạn không bỏ lỡ tin nhắn và lượt nhắc đến.';

  @override
  String get nagbarEnableNotifications => 'Bật thông báo';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Vui lòng nhập một địa chỉ email hợp lệ.';

  @override
  String get password => 'Mật khẩu';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get logIn => 'Đăng nhập';

  @override
  String get logInWithPasskey => 'Đăng nhập bằng khóa truy cập';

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
          'Khi đăng nhập, bạn đồng ý với <terms>Điều khoản dịch vụ</terms> và <privacy>Chính sách quyền riêng tư</privacy>.',
      'terms':
          'Khi đăng nhập, bạn đồng ý với <terms>Điều khoản dịch vụ</terms>.',
      'other':
          'Khi đăng nhập, bạn đồng ý với <privacy>Chính sách quyền riêng tư</privacy>.',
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
    return 'Tiếp tục với $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Đăng nhập bằng nhà cung cấp đăng nhập một lần của tổ chức bạn.';

  @override
  String get failedToStartSso => 'Không thể bắt đầu SSO';

  @override
  String get ssoCancelled => 'Đăng nhập SSO đã bị hủy';

  @override
  String preferSso(String provider) {
    return 'Ưu tiên dùng SSO? Tiếp tục với $provider.';
  }

  @override
  String get needAccountPrompt => 'Chưa có tài khoản? ';

  @override
  String get register => 'Đăng ký';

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
  String get orDivider => 'HOẶC';

  @override
  String get cancel => 'Hủy';

  @override
  String get ipAuthCheckEmail => 'Kiểm tra email của bạn';

  @override
  String ipAuthDescription(String email) {
    return 'Chúng tôi đã gửi một liên kết đến $email để xác thực đăng nhập này. Vui lòng kiểm tra hộp thư của bạn.';
  }

  @override
  String get ipAuthConnectionLost => 'Mất kết nối';

  @override
  String get ipAuthConnectionLostDescription =>
      'Chúng tôi đã mất kết nối khi chờ ủy quyền. Vui lòng thử lại.';

  @override
  String get ipAuthLinkExpired => 'Liên kết đăng nhập đã hết hạn';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Liên kết ủy quyền này đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String get ipAuthResendEmail => 'Gửi lại email';

  @override
  String get ipAuthResent => 'Đã gửi lại';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds giây';
  }

  @override
  String get back => 'Quay lại';

  @override
  String get next => 'Tiếp';

  @override
  String get create => 'Tạo';

  @override
  String get mfaTitle => 'Xác thực hai yếu tố';

  @override
  String get mfaChooseMethod => 'Chọn phương thức xác minh';

  @override
  String get mfaMethodTotp => 'Ứng dụng xác thực';

  @override
  String get mfaMethodWebauthn => 'Khóa bảo mật / khóa truy cập';

  @override
  String get mfaTotpDescription =>
      'Nhập mã gồm 6 chữ số từ ứng dụng xác thực của bạn hoặc một trong các mã dự phòng của bạn.';

  @override
  String get mfaCodeLabel => 'Mã';

  @override
  String get mfaTryAnotherMethod => 'Thử phương thức khác';

  @override
  String get mfaPasskeyUnavailable =>
      'Khóa truy cập từ máy chủ này không hoạt động trong ứng dụng này, và tài khoản của bạn không có phương thức xác minh nào khác. Hãy đăng nhập trên web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Thử dùng khóa bảo mật / khóa truy cập';

  @override
  String get mfaUseBackupCode => 'Dùng mã dự phòng';

  @override
  String get mfaUseAuthenticatorCode => 'Dùng mã từ ứng dụng xác thực';

  @override
  String get accountSelectorTitle => 'Chọn một tài khoản';

  @override
  String get accountSelectorDescription =>
      'Chọn một tài khoản để tiếp tục hoặc thêm tài khoản khác.';

  @override
  String get accountAdd => 'Thêm tài khoản';

  @override
  String get accountRemoveDescription =>
      'Thao tác này sẽ xóa phiên đã lưu cho tài khoản này.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Đăng xuất khỏi $identifier?';
  }

  @override
  String get accountExpired => 'Đã hết hạn';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Phiên của bạn cho $name đã hết hạn. Hãy đăng nhập lại.';
  }

  @override
  String get accountManageTitle => 'Quản lý tài khoản';

  @override
  String get accountSwitchFailed =>
      'Không thể chuyển đổi tài khoản. Vui lòng thử lại.';

  @override
  String get profileTabMenuSwitchAccounts => 'Chuyển tài khoản';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Đặt trạng thái';

  @override
  String get statusOnlineStatusSection => 'Trạng thái trực tuyến';

  @override
  String get statusOnline => 'Trực tuyến';

  @override
  String get statusIdle => 'Không hoạt động';

  @override
  String get statusDnd => 'Không làm phiền';

  @override
  String get statusInvisible => 'Ẩn';

  @override
  String get statusOffline => 'Ngoại tuyến';

  @override
  String get statusUntilIChangeIt => 'Cho đến khi tôi đổi';

  @override
  String get statusDontClear => 'Không xóa';

  @override
  String get statusFor10Seconds => 'Trong 10 giây';

  @override
  String get statusClearAfter10Seconds => '10 giây';

  @override
  String get statusClearAfter15Minutes => '15 phút';

  @override
  String get statusClearAfter30Minutes => '30 phút';

  @override
  String get statusClearAfter1Hour => '1 giờ';

  @override
  String get statusClearAfter3Hours => '3 giờ';

  @override
  String get statusClearAfter4Hours => '4 giờ';

  @override
  String get statusClearAfter8Hours => '8 giờ';

  @override
  String get statusClearAfter24Hours => '24 giờ';

  @override
  String get statusClearAfter3Days => '3 ngày';

  @override
  String get statusDndDescription =>
      'Bạn sẽ không nhận được thông báo trên máy tính';

  @override
  String get statusInvisibleDescription =>
      'Bạn sẽ hiện ở trạng thái ngoại tuyến';

  @override
  String get customStatusSetTitle => 'Đặt trạng thái tùy chỉnh';

  @override
  String get customStatusCurrentHint => 'Trạng thái tùy chỉnh';

  @override
  String get customStatusClear => 'Xóa trạng thái tùy chỉnh';

  @override
  String get customStatusPlaceholder => 'Bạn đang làm gì?';

  @override
  String get customStatusChooseEmoji => 'Chọn biểu tượng cảm xúc';

  @override
  String get customStatusClearAfter => 'Xóa sau';

  @override
  String get customStatusSave => 'Lưu';

  @override
  String get accountActive => 'Tài khoản đang hoạt động';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get suspendedTemporaryTitle => 'Tài khoản bị tạm ngưng';

  @override
  String get suspendedBannedTitle => 'Tài khoản bị cấm';

  @override
  String get suspendedClosedTitle => 'Tài khoản đã bị đóng';

  @override
  String get suspendedWhatHappened => 'Điều gì đã xảy ra';

  @override
  String get suspendedWhy => 'Lý do';

  @override
  String get suspendedHowWeDecided => 'Cách chúng tôi quyết định';

  @override
  String get suspendedHowToAppeal => 'Cách kháng nghị';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Ghi chú từ đội ngũ của chúng tôi: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID quyết định: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Quy tắc: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Nếu bạn cho rằng chúng tôi đã quyết định sai, hãy gửi email đến $email và ghi kèm tên người dùng của bạn.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Nếu bạn cho rằng chúng tôi đã quyết định sai, hãy gửi email đến $email chậm nhất vào $deadline. Ghi kèm ID quyết định và tên người dùng của bạn. Kháng nghị là miễn phí, và mỗi kháng nghị đều được một người xem xét.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Nếu bạn cho rằng chúng tôi đã quyết định sai, hãy gửi email đến $email chậm nhất vào $deadline. Nếu có thể, hãy gửi từ địa chỉ email trên tài khoản của bạn và ghi kèm ID quyết định. Kháng nghị là miễn phí, và mỗi kháng nghị đều được một người xem xét.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Để yêu cầu chúng tôi xóa tài khoản và dữ liệu của bạn, hãy gửi email đến $email từ địa chỉ email trên tài khoản của bạn.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Để yêu cầu chúng tôi xóa tài khoản và dữ liệu của bạn, hãy gửi email đến $email và ghi kèm tên người dùng của bạn.';
  }

  @override
  String get suspendedBackToLogin => 'Quay lại Đăng nhập';

  @override
  String get forgotPasswordTitle => 'Quên mật khẩu?';

  @override
  String get forgotPasswordDescription =>
      'Nhập địa chỉ email của bạn và chúng tôi sẽ gửi cho bạn một liên kết để đặt lại mật khẩu.';

  @override
  String get forgotPasswordSubmit => 'Gửi liên kết đặt lại mật khẩu';

  @override
  String get forgotPasswordSentTitle => 'Kiểm tra email của bạn';

  @override
  String get forgotPasswordSentDescription =>
      'Chúng tôi đã gửi hướng dẫn đặt lại mật khẩu đến địa chỉ email của bạn. Vui lòng kiểm tra hộp thư đến và nhấp vào liên kết để đặt lại mật khẩu.';

  @override
  String get forgotPasswordBackToLogin => 'Quay lại đăng nhập';

  @override
  String get resetPasswordTitle => 'Đặt mật khẩu mới';

  @override
  String get resetPasswordDescription =>
      'Nhập mật khẩu mới của bạn bên dưới để hoàn tất quá trình đặt lại.';

  @override
  String get resetPasswordNewPassword => 'Mật khẩu mới';

  @override
  String get resetPasswordConfirm => 'Xác nhận mật khẩu mới';

  @override
  String get resetPasswordSubmit => 'Đặt lại mật khẩu';

  @override
  String get resetPasswordMismatch => 'Mật khẩu không khớp.';

  @override
  String get recoverAccountTitle => 'Khôi phục tài khoản của bạn';

  @override
  String get recoverAccountDescription =>
      'Nhập tên người dùng và khóa khôi phục từ bộ dụng cụ khôi phục của bạn, sau đó chọn mật khẩu mới.';

  @override
  String get recoverAccountNoKit =>
      'Không có bộ phục hồi? Hãy yêu cầu quản trị viên của máy chủ này cung cấp liên kết đặt lại mật khẩu.';

  @override
  String get recoveryKitTitle => 'Bộ dụng cụ khôi phục của bạn';

  @override
  String get recoveryKitCreatedDescription =>
      'Nếu bạn quên mật khẩu, bộ công cụ này là cách duy nhất để truy cập lại tài khoản của bạn. Hãy lưu trữ nó ở một nơi an toàn, chẳng hạn như trình quản lý mật khẩu hoặc bản in.';

  @override
  String get recoveryKitReplacedDescription =>
      'Bộ công cụ khôi phục cũ của bạn không còn hoạt động nữa. Hãy cất giữ bộ công cụ mới này ở nơi an toàn.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Mật khẩu của bạn đã được đặt lại. Bộ phục hồi cũ của bạn không còn hoạt động nữa. Hãy lưu trữ bộ phục hồi mới này ở một nơi an toàn.';

  @override
  String get recoveryKitWarning =>
      'Bất kỳ ai có khóa này đều có thể đặt lại mật khẩu của bạn. Không bao giờ chia sẻ khóa này.';

  @override
  String get recoveryKitKeyLabel => 'Khóa khôi phục';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Bộ phục hồi $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Hãy giữ trang này ở nơi an toàn. Nếu bạn quên mật khẩu, bạn có thể sử dụng nó để truy cập lại vào tài khoản của mình. Bất kỳ ai có khóa khôi phục này đều có thể đặt lại mật khẩu của bạn, vì vậy đừng bao giờ chia sẻ nó.';

  @override
  String get recoveryKitInstanceLabel => 'Máy chủ';

  @override
  String get recoveryKitCreatedAtLabel => 'Đã tạo';

  @override
  String get recoveryKitQrCaption =>
      'Quét để mở trang khôi phục với thông tin chi tiết của bạn đã được điền sẵn.';

  @override
  String get recoveryKitStepsTitle => 'Cách khôi phục tài khoản của bạn';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Truy cập $recoverUrl hoặc quét mã QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Nhập tên người dùng và khóa khôi phục này.';

  @override
  String get recoveryKitStepPassword =>
      'Đặt mật khẩu mới. Bạn sẽ nhận được bộ phục hồi mới và bộ này sẽ ngừng hoạt động.';

  @override
  String get recoveryKitBackupCodesTitle => 'Mã dự phòng hai yếu tố';

  @override
  String get recoveryKitBackupCodesNote =>
      'Mỗi mã chỉ dùng được một lần thay cho ứng dụng xác thực của bạn.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Không thể tải mã dự phòng của bạn.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Bao gồm mã dự phòng xác thực hai yếu tố của tôi trong hình ảnh đã lưu';

  @override
  String get recoveryKitCopy => 'Sao chép';

  @override
  String get recoveryKitCopied => 'Đã sao chép khóa khôi phục';

  @override
  String get recoveryKitSaveImage => 'Lưu hình ảnh';

  @override
  String get recoveryKitSaved => 'Đã lưu bộ khôi phục';

  @override
  String get recoveryKitSavedToPhotos => 'Đã lưu bộ khôi phục vào Ảnh';

  @override
  String get recoveryKitSaveFailed =>
      'Không thể lưu bộ khôi phục. Hãy thử lại hoặc sao chép khóa.';

  @override
  String get recoveryKitAcknowledge =>
      'Tôi đã lưu bộ dụng cụ khôi phục của mình ở một nơi an toàn';

  @override
  String get recoveryKitCreateFailed =>
      'Không thể tạo bộ phục hồi của bạn. Bạn có thể tạo sau trong cài đặt tài khoản.';

  @override
  String get recoveryKitSectionTitle => 'Bộ phục hồi';

  @override
  String get recoveryKitSectionDescription =>
      'Cho phép bạn đặt lại mật khẩu nếu bạn quên.';

  @override
  String get recoveryKitNone => 'Bạn chưa có bộ công cụ khôi phục';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Đã tạo $time';
  }

  @override
  String get recoveryKitCreate => 'Tạo bộ phục hồi';

  @override
  String get recoveryKitCreateNew => 'Tạo bộ mới';

  @override
  String get recoveryKitReplaceTitle => 'Tạo bộ phục hồi mới?';

  @override
  String get recoveryKitReplaceDescription =>
      'Bộ công cụ hiện tại của bạn sẽ ngừng hoạt động ngay khi bộ công cụ mới được tạo.';

  @override
  String get recoveryKitReminderTitle => 'Lưu bộ dụng cụ khôi phục';

  @override
  String get recoveryKitReminderBody =>
      'Tài khoản của bạn chưa có địa chỉ email. Nếu quên mật khẩu, bộ dụng cụ khôi phục là cách duy nhất để truy cập lại. Chỉ mất một phút thôi.';

  @override
  String get registerUsernameSignInHint =>
      'Bạn đăng nhập bằng tên người dùng này. Hãy chọn một tên bạn sẽ nhớ.';

  @override
  String get registerUsernameTaken => 'Tên người dùng này đã được sử dụng';

  @override
  String get registerUsernameAvailable => 'Tên người dùng này có sẵn';

  @override
  String get claimAccountUsernameDescription =>
      'Xác nhận tài khoản của bạn bằng cách chọn tên người dùng và mật khẩu. Bạn sẽ đăng nhập bằng chúng, vì vậy hãy chọn những thông tin bạn sẽ nhớ.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Tài khoản của bạn chưa được xác nhận. Nếu không có tên người dùng và mật khẩu, bạn sẽ không thể đăng nhập từ các thiết bị khác và có thể mất quyền truy cập vào tài khoản của mình. Hãy xác nhận tài khoản ngay bây giờ để bảo mật.';

  @override
  String get registerTitle => 'Tạo tài khoản';

  @override
  String get registerDisplayName => 'Tên hiển thị (không bắt buộc)';

  @override
  String get registerDisplayNameHint => 'Mọi người nên gọi bạn là gì?';

  @override
  String get registerUsername => 'Tên người dùng (tùy chọn)';

  @override
  String get registerUsernameHint =>
      'Để trống nếu muốn tên người dùng ngẫu nhiên';

  @override
  String get registerUsernameTagHint =>
      'Một thẻ gồm 4 chữ số sẽ được thêm tự động để đảm bảo tính duy nhất';

  @override
  String get registerDateOfBirth => 'Ngày sinh';

  @override
  String get registerDateOfBirthDone => 'Xong';

  @override
  String get registerDateOfBirthNotSet => 'Chưa đặt';

  @override
  String get registerMonth => 'Tháng';

  @override
  String get registerDay => 'Ngày';

  @override
  String get registerYear => 'Năm';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Tôi đồng ý với <terms>Điều khoản dịch vụ</terms> và <privacy>Chính sách quyền riêng tư</privacy>',
      'terms': 'Tôi đồng ý với <terms>Điều khoản dịch vụ</terms>',
      'other': 'Tôi đồng ý với <privacy>Chính sách quyền riêng tư</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Tôi đồng ý rằng máy chủ này không dung thứ nội dung phản cảm hoặc người dùng lạm dụng, và quản trị viên của máy chủ có thể xóa nội dung và tài khoản vi phạm các quy tắc này.';

  @override
  String get registerConfirmPassword => 'Xác nhận mật khẩu';

  @override
  String get registerSubmit => 'Tạo tài khoản';

  @override
  String get registerHaveAccount => 'Đã có tài khoản? ';

  @override
  String get registerPendingApproval =>
      'Yêu cầu tài khoản của bạn đang chờ phê duyệt. Bạn có thể đăng nhập sau khi quản trị viên phê duyệt.';

  @override
  String get registerClosed =>
      'Hiện tại đăng ký đang đóng. Hãy dùng liên kết đăng ký từ quản trị viên để tạo tài khoản.';

  @override
  String get passkeyNoCredentials =>
      'Không tìm thấy khóa truy cập nào cho ứng dụng này. Thay vào đó, hãy đăng nhập bằng email và mật khẩu.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Thiết bị này không có khóa truy cập cho tài khoản này. Hãy dùng thiết bị hoặc trình quản lý mật khẩu mà bạn đã lưu khóa.';

  @override
  String get passkeyDeviceNotSupported =>
      'Thiết bị này không hỗ trợ khóa truy cập.';

  @override
  String get passkeyDomainNotAssociated =>
      'Mật mã không được cấu hình cho ứng dụng này. Thay vào đó, hãy đăng nhập bằng email và mật khẩu.';

  @override
  String get passkeyTimeout =>
      'Xác thực khóa truy cập đã hết thời gian. Vui lòng thử lại.';

  @override
  String get passkeyFailed =>
      'Xác thực khóa truy cập thất bại. Vui lòng thử lại.';

  @override
  String get errorUnableToCreateAccount =>
      'Không thể tạo tài khoản. Vui lòng thử lại.';

  @override
  String get errorUnableToSignIn =>
      'Không thể đăng nhập ngay bây giờ. Vui lòng thử lại.';

  @override
  String get errorServiceUnavailable =>
      'Máy chủ này tạm thời không khả dụng. Vui lòng thử lại sau.';

  @override
  String get errorInvalidEmailOrPassword => 'Email hoặc mật khẩu không hợp lệ.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Tên người dùng hoặc mật khẩu không hợp lệ.';

  @override
  String get errorUnableToSendResetLink =>
      'Không thể gửi liên kết đặt lại. Vui lòng thử lại.';

  @override
  String get errorUnableToResetPassword =>
      'Không thể đặt lại mật khẩu. Vui lòng thử lại.';

  @override
  String get embedInviteJoin => 'Tham gia cộng đồng';

  @override
  String get embedInviteGoTo => 'Đi đến cộng đồng';

  @override
  String embedInviteOnline(String count) {
    return '$count người đang trực tuyến';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount thành viên';
  }

  @override
  String get embedInviteUnknownTitle => 'Lời mời không xác định';

  @override
  String get embedInviteUnknownSubtitle => 'Thử yêu cầu một lời mời mới.';

  @override
  String get embedInviteUnavailable => 'Lời mời không khả dụng';

  @override
  String get embedInviteJoinGroup => 'Tham gia nhóm';

  @override
  String get embedInviteAlreadyJoined => 'Đã tham gia';

  @override
  String get embedInviteDisabled => 'Đã tắt lời mời';

  @override
  String get embedInvitePaused => 'Đã tạm dừng lời mời cho cộng đồng này.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName đã phát hiện một cuộc tấn công tiềm ẩn, vì vậy người dùng mới không thể tham gia ngay bây giờ.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Cộng đồng này đã tạm dừng lời mời. Bạn có thể thử lại sau.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName đã phát hiện một cuộc tấn công tiềm ẩn trong cộng đồng này. Lời mời đang bị tạm dừng, vì vậy người dùng mới không thể tham gia ngay bây giờ.';
  }

  @override
  String get inviteAcceptTitle => 'Bạn đã được mời tham gia';

  @override
  String get inviteAcceptJoinButton => 'Tham gia cộng đồng';

  @override
  String get inviteAcceptGoToButton => 'Đi đến cộng đồng';

  @override
  String get inviteAcceptInvitesPaused => 'Đã tạm dừng lời mời';

  @override
  String get inviteAcceptNotFoundTitle => 'Lời mời không hợp lệ';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Lời mời này có thể đã hết hạn hoặc không hợp lệ.';

  @override
  String get invalidDeepLinkTitle => 'Liên kết không thể mở';

  @override
  String get invalidDeepLinkDescription =>
      'Liên kết này có thể bị hỏng, chỉ khả dụng trên web hoặc bạn không có quyền truy cập. Hãy kiểm tra lại liên kết và thử lại.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Về trang chủ';

  @override
  String get inviteAcceptJoinGroupButton => 'Tham gia nhóm';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Bạn đã được mời tham gia nhóm DM bởi $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'ai đó';

  @override
  String get mentionUnknownChannel => 'kênh-không-xác-định';

  @override
  String get channelAccessDeniedTitle => 'Không thể truy cập kênh';

  @override
  String get channelAccessDeniedDescription =>
      'Bạn không có quyền truy cập vào kênh chứa tin nhắn này.';

  @override
  String get messageJumpLinkNoAccess => 'Không có quyền truy cập';

  @override
  String get okay => 'Đồng ý';

  @override
  String get embedThemeTitle => 'Chủ đề được chia sẻ';

  @override
  String get embedThemeWebOnly =>
      'Bạn chỉ có thể nhập chủ đề trên web hoặc máy tính.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (trọn đời $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày $productName',
      one: '1 ngày $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần $productName',
      one: '1 tuần $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng $productName',
      one: '1 tháng $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm $productName',
      one: '1 năm $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Từ $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Nhấn để nhận quà!';

  @override
  String get embedGiftAlreadyRedeemed => 'Đã đổi';

  @override
  String get embedGiftClaimAccountHelp => 'Xác nhận tài khoản để nhận quà này.';

  @override
  String get embedGiftClaim => 'Nhận quà';

  @override
  String get embedGiftClaimAccount => 'Xác nhận tài khoản để đổi quà';

  @override
  String get embedGiftUnknownTitle => 'Quà không xác định';

  @override
  String get embedGiftUnknownSubtitle =>
      'Mã quà tặng này không hợp lệ hoặc đã được nhận.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Nhận quà của bạn để kích hoạt gói đăng ký $productName của bạn!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Món quà này đã được nhận.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Không thể nhận quà tặng này trong ứng dụng iOS. Bạn có thể nhận quà trong ứng dụng máy tính.';

  @override
  String get giftAcceptMaybeLater => 'Để sau';

  @override
  String get giftRedeemedToast => 'Đã đổi quà thành công!';

  @override
  String get giftRedeemInvalidTitle => 'Mã quà tặng không hợp lệ';

  @override
  String get giftRedeemInvalidMessage =>
      'Mã này không hợp lệ hoặc đã được sử dụng.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Quà đã được đổi';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Mã này đã được đổi.';

  @override
  String get giftRedeemNotFoundTitle => 'Không tìm thấy quà tặng';

  @override
  String get giftRedeemNotFoundMessage => 'Mã này không tồn tại.';

  @override
  String get giftRedeemFailedTitle => 'Không thể đổi quà';

  @override
  String get giftRedeemFailedMessage =>
      'Không thể đổi quà này. Vui lòng thử lại.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Không thể đổi quà này';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Tài khoản Visionary không thể đổi quà Plutonium. Hãy sao chép liên kết để chia sẻ với bạn bè.';

  @override
  String get giftCopyLink => 'Sao chép liên kết quà tặng';

  @override
  String get privacySettings => 'Cài đặt quyền riêng tư';

  @override
  String get privacyDirectMessages => 'Tin nhắn trực tiếp';

  @override
  String get privacyDirectMessagesDescription =>
      'Cho phép tin nhắn trực tiếp từ các thành viên khác trong cộng đồng này';

  @override
  String get privacyBotDirectMessages => 'Tin nhắn trực tiếp từ bot';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Cho phép bot từ cộng đồng này gửi tin nhắn trực tiếp cho bạn';

  @override
  String get privacyMutualDmsDisabled =>
      'Quản trị viên cộng đồng đã tắt tính năng nhận tin nhắn trực tiếp chỉ từ các thành viên chung trong cộng đồng này.';

  @override
  String get communityDebug => 'Gỡ lỗi cộng đồng';

  @override
  String get copiedToClipboard => 'Đã sao chép vào bảng nhớ tạm';

  @override
  String get notificationSettings => 'Cài đặt thông báo';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Tắt thông báo $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Tắt tiếng cộng đồng sẽ ngăn các chỉ báo chưa đọc và thông báo xuất hiện trừ khi bạn được đề cập';

  @override
  String get notificationCommunitySettings => 'Cài đặt thông báo cộng đồng';

  @override
  String get notificationAllMessages => 'Tất cả tin nhắn';

  @override
  String get notificationOnlyMentions => 'Chỉ nhắc đến';

  @override
  String get notificationNothing => 'Không có gì';

  @override
  String get notificationSuppressEveryone => 'Tắt @everyone và @here';

  @override
  String get notificationSuppressRoles => 'Tắt tiếng tất cả @nhắc đến vai trò';

  @override
  String get notificationMobilePush => 'Thông báo đẩy trên di động';

  @override
  String get notificationOverrides => 'Tùy chỉnh thông báo';

  @override
  String get notificationSelectChannel => 'Chọn một kênh hoặc danh mục';

  @override
  String get notificationOnlyAtMentions => 'Chỉ @lượt nhắc';

  @override
  String get notificationMuteChannel => 'Tắt thông báo kênh';

  @override
  String get notificationUnmuteChannel => 'Bật thông báo kênh';

  @override
  String get notificationUseCategoryDefault =>
      'Dùng cài đặt mặc định của danh mục';

  @override
  String get notificationUseCommunityDefault =>
      'Sử dụng mặc định của cộng đồng';

  @override
  String get notificationNoCategory => 'Không có danh mục';

  @override
  String get dmMarkAsRead => 'Đánh dấu đã đọc';

  @override
  String get dmMuteConversation => 'Tắt thông báo tin nhắn trực tiếp';

  @override
  String get dmUnmuteConversation => 'Bật thông báo tin nhắn trực tiếp';

  @override
  String get dmPinDm => 'Ghim tin nhắn trực tiếp';

  @override
  String get dmUnpinDm => 'Bỏ ghim tin nhắn trực tiếp';

  @override
  String get dmAlwaysShowInSidebar => 'Luôn hiển thị trên thanh bên';

  @override
  String get dmRemoveFromAlwaysShown => 'Bỏ khỏi Luôn hiển thị';

  @override
  String get dmCloseDm => 'Đóng tin nhắn trực tiếp';

  @override
  String get dmCloseDmConfirmTitle => 'Đóng tin nhắn trực tiếp';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn đóng cuộc trò chuyện trực tiếp với $username không? Bạn luôn có thể mở lại sau.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Xóa tin nhắn của bạn trong cuộc trò chuyện này?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Thao tác này sẽ xóa vĩnh viễn tất cả tin nhắn bạn đã gửi trong cuộc trò chuyện này. Không thể hoàn tác.';

  @override
  String get dmCopyChannelId => 'Sao chép ID kênh';

  @override
  String get dmChannelIdCopied => 'Đã sao chép ID kênh';

  @override
  String get dmCopyUserId => 'Sao chép ID người dùng';

  @override
  String get dmUserIdCopied => 'Đã sao chép ID người dùng';

  @override
  String get dmViewProfile => 'Xem hồ sơ';

  @override
  String get dmVoiceCall => 'Bắt đầu cuộc gọi thoại';

  @override
  String get incomingVoiceCallTitle => 'Cuộc gọi thoại đến';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Chấp nhận';

  @override
  String get incomingVoiceCallDecline => 'Từ chối';

  @override
  String get incomingVoiceCallLabel => 'Cuộc gọi đến';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Bỏ qua';

  @override
  String get directVoiceCallNotEligible =>
      'Cuộc gọi này không thể bắt đầu ngay bây giờ. Vui lòng thử lại sau.';

  @override
  String get voiceJoinCallFailed =>
      'Không thể kết nối với cuộc gọi này. Hãy kiểm tra kết nối của bạn và thử lại.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Không thể tham gia cuộc gọi này. Hãy kiểm tra kết nối của bạn và thử lại.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Không thể cập nhật cuộc gọi này trên máy chủ. Hãy kiểm tra kết nối của bạn và thử lại.';

  @override
  String get dmAddNote => 'Thêm ghi chú';

  @override
  String get dmEditGroup => 'Chỉnh sửa nhóm';

  @override
  String get dmInviteToCommunity => 'Mời vào cộng đồng';

  @override
  String get dmBlock => 'Chặn';

  @override
  String get dmLeaveGroup => 'Rời nhóm';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Đã gửi lời mời tham gia $communityName';
  }

  @override
  String get dmInviteSendFailed => 'Không gửi được lời mời. Vui lòng thử lại.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count thành viên';
  }

  @override
  String get dmMuteFor15Min => 'Trong 15 phút';

  @override
  String get dmMuteFor30Min => 'Trong 30 phút';

  @override
  String get dmMuteFor1Hour => 'Trong 1 giờ';

  @override
  String get dmMuteFor3Hours => 'Trong 3 giờ';

  @override
  String get dmMuteFor4Hours => 'Trong 4 giờ';

  @override
  String get dmMuteFor8Hours => 'Trong 8 giờ';

  @override
  String get dmMuteFor24Hours => 'Trong 24 giờ';

  @override
  String get dmMuteFor3Days => 'Trong 3 ngày';

  @override
  String get dmMuteForever => 'Cho đến khi tôi bật lại';

  @override
  String get dmPinGroupDm => 'Ghim tin nhắn nhóm';

  @override
  String get dmUnpinGroupDm => 'Bỏ ghim tin nhắn nhóm';

  @override
  String get dmUnnamedGroup => 'Nhóm chưa đặt tên';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Nhóm của $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Đổi biệt danh bạn bè';

  @override
  String get dmRemoveFriend => 'Hủy kết bạn';

  @override
  String get dmAddFriend => 'Thêm bạn bè';

  @override
  String get dmAcceptFriendRequest => 'Chấp nhận lời mời kết bạn';

  @override
  String get dmIgnoreFriendRequest => 'Bỏ qua lời mời kết bạn';

  @override
  String get dmFriendRequestSent => 'Đã gửi lời mời kết bạn';

  @override
  String get dmUnblock => 'Bỏ chặn';

  @override
  String get dmDebugUser => 'Gỡ lỗi người dùng';

  @override
  String get dmDebugChannel => 'Gỡ lỗi kênh';

  @override
  String get dmDebugCategory => 'Gỡ lỗi danh mục';

  @override
  String get dmPinned => 'Đã ghim tin nhắn trực tiếp';

  @override
  String get dmUnpinned => 'Đã bỏ ghim tin nhắn trực tiếp';

  @override
  String get dmMuted => 'Tin nhắn đã tắt tiếng';

  @override
  String get dmUnmuted => 'Đã bỏ chặn tin nhắn riêng';

  @override
  String get dmRemoveFriendConfirmTitle => 'Hủy kết bạn';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn xóa $username khỏi danh sách bạn bè không?';
  }

  @override
  String get dmBlockConfirmTitle => 'Chặn người dùng';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn chặn $username không? Họ sẽ không thể nhắn tin hoặc gửi lời mời kết bạn cho bạn.';
  }

  @override
  String get dmFriendRequestSentToast => 'Đã gửi lời mời kết bạn';

  @override
  String get dmAddFriends => 'Thêm bạn bè';

  @override
  String get addFriendSheetTitle => 'Thêm bạn bè';

  @override
  String get addFriendUsernameLabel => 'Tên người dùng của bạn bè';

  @override
  String get addFriendSendRequest => 'Gửi lời mời';

  @override
  String get addFriendNoUserFound => 'Không tìm thấy ai có tên người dùng đó.';

  @override
  String get addFriendInvalidUsername =>
      'Nhập tên người dùng hợp lệ (Tên người dùng#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Đã gửi lời mời kết bạn';

  @override
  String get addFriendClaimTitle => 'Xác nhận tài khoản';

  @override
  String get addFriendClaimDescription =>
      'Xác nhận tài khoản để gửi lời mời kết bạn.';

  @override
  String get addFriendVerifyTitle => 'Xác minh email của bạn';

  @override
  String get addFriendVerifyDescription =>
      'Bạn cần xác minh địa chỉ email trước khi gửi lời mời kết bạn.';

  @override
  String get addFriendVerifyEmail => 'Xác minh email';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Yêu cầu kết bạn đến ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Yêu cầu kết bạn đã gửi ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Lời mời kết bạn đến';

  @override
  String get addFriendOutgoingStatus => 'Đã gửi lời mời kết bạn';

  @override
  String get addFriendViewProfile => 'Xem hồ sơ';

  @override
  String get addFriendAccept => 'Chấp nhận';

  @override
  String get addFriendIgnore => 'Bỏ qua';

  @override
  String get addFriendAcceptTitle => 'Chấp nhận lời mời kết bạn';

  @override
  String get addFriendIgnoreTitle => 'Bỏ qua lời mời kết bạn';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Chấp nhận lời mời kết bạn từ $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Bỏ qua lời mời kết bạn từ $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Hủy lời mời';

  @override
  String get addFriendCancelRequestFailed =>
      'Không thể hủy lời mời kết bạn. Vui lòng thử lại.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Họ không chấp nhận lời mời kết bạn vào lúc này.';

  @override
  String get addFriendUnblockFirst =>
      'Bỏ chặn họ trước để gửi lời mời kết bạn.';

  @override
  String get addFriendCannotSendToSelf =>
      'Bạn không thể tự gửi lời mời kết bạn cho chính mình.';

  @override
  String get addFriendAlreadyFriends =>
      'Bạn đã là bạn bè với người dùng này rồi.';

  @override
  String get addFriendClaimToSend => 'Hoàn tất đăng ký để gửi lời mời kết bạn.';

  @override
  String get addFriendVerifyToSend =>
      'Xác minh email của bạn trước khi gửi lời mời kết bạn.';

  @override
  String get addFriendFriendsListFull =>
      'Danh sách bạn bè của bạn hoặc của họ đã đầy. Hãy xóa bớt một người và thử lại.';

  @override
  String get addFriendSendFailedTitle => 'Không gửi được lời mời kết bạn';

  @override
  String get addFriendSendFailedMessage =>
      'Không gửi được lời mời kết bạn. Vui lòng thử lại.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Hệ thống';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Tìm biểu tượng cảm xúc bạn thích';

  @override
  String get emojiSearchEmpty =>
      'Không có biểu tượng cảm xúc nào khớp với tìm kiếm của bạn';

  @override
  String get emojiAutocompleteDefaultLabel => 'Biểu tượng cảm xúc mặc định';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Đây là biểu tượng cảm xúc mặc định trên $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Emoji này đến từ cộng đồng này. Bạn có thể sử dụng nó ở mọi nơi.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Đây là biểu tượng cảm xúc tùy chỉnh từ một cộng đồng.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Đây là biểu tượng cảm xúc tùy chỉnh từ một cộng đồng. Hãy hỏi tác giả để được mời sử dụng biểu tượng cảm xúc này.';

  @override
  String get emojiInfoFromHeader => 'Emoji này đến từ';

  @override
  String get emojiInfoDiscoverableCommunity => 'Được liệt kê trong Khám phá';

  @override
  String get emojiInfoPrivateCommunity => 'Cộng đồng riêng tư';

  @override
  String get emojiInfoVerifiedCommunity => 'Cộng đồng đã xác minh';

  @override
  String get emojiFrequentlyUsed => 'Thường dùng';

  @override
  String get emojiTabGifs => 'Ảnh GIF';

  @override
  String get emojiTabStickers => 'Nhãn dán';

  @override
  String get emojiTabEmojis => 'Biểu tượng cảm xúc';

  @override
  String get gifPickerSearch => 'Tìm ảnh GIF';

  @override
  String get gifPickerSearchKlipy => 'Tìm kiếm Klipy';

  @override
  String get gifPickerSearchTenor => 'Tìm kiếm trên Tenor';

  @override
  String get gifPickerFavorites => 'Mục yêu thích';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Chưa có GIF yêu thích nào';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF thịnh hành';

  @override
  String get gifPickerNoResultsTitle => 'Không có kết quả tìm kiếm';

  @override
  String get gifPickerNoResultsDescription => 'Thử từ khóa khác';

  @override
  String get gifPickerLoadFailedTitle => 'Không tải được ảnh GIF';

  @override
  String get gifPickerLoadFailedBody => 'Kiểm tra kết nối mạng và thử lại.';

  @override
  String get emojiCategoryPeople => 'Mọi người';

  @override
  String get emojiCategoryNature => 'Thiên nhiên';

  @override
  String get emojiCategoryFood => 'Đồ ăn & thức uống';

  @override
  String get emojiCategoryActivity => 'Hoạt động';

  @override
  String get emojiCategoryTravel => 'Du lịch & địa điểm';

  @override
  String get emojiCategoryObjects => 'Đồ vật';

  @override
  String get emojiCategorySymbols => 'Ký hiệu';

  @override
  String get emojiCategoryFlags => 'Cờ';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Mở khóa $emojiCount từ $communityCount với Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Không hiển thị lại';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biểu tượng cảm xúc tùy chỉnh',
      one: '1 biểu tượng cảm xúc tùy chỉnh',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cộng đồng',
      one: '1 cộng đồng',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Tìm nhãn dán ưng ý';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Không có nhãn dán nào';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Tham gia một cộng đồng có nhãn dán để dùng chúng tại đây.';

  @override
  String get stickerPickerEmptyHereTitle => 'Không có nhãn dán nào';

  @override
  String get stickerPickerEmptyHereBody =>
      'Không có nhãn dán nào dùng được trong cuộc trò chuyện này.';

  @override
  String get stickerPickerNoResultsTitle => 'Không tìm thấy nhãn dán nào';

  @override
  String get stickerPickerNoResultsBody => 'Hãy thử từ khóa tìm kiếm khác.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Mở khóa $stickerCount từ $communityCount với Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nhãn dán',
      one: '1 nhãn dán',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Cảnh báo liên kết ngoài';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Bạn sắp rời khỏi $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Liên kết ngoài có thể nguy hiểm. Vui lòng cẩn thận.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL đích:';

  @override
  String get externalLinksSectionTitle => 'Liên kết ngoài';

  @override
  String get externalLinksSectionDescription =>
      'Cấu hình cách xử lý cảnh báo liên kết ngoài.';

  @override
  String get externalLinkWarningTrustPrefix => 'Luôn tin cậy ';

  @override
  String get externalLinkWarningTrustSuffix => ' — bỏ qua cảnh báo này lần tới';

  @override
  String get externalLinkVisitSite => 'Truy cập trang web';

  @override
  String get externalLinkTrustAllLabel => 'Tin cậy tất cả liên kết bên ngoài';

  @override
  String get externalLinkStripTrackingLabel => 'Xóa tham số theo dõi khỏi URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Tự động xóa các tham số theo dõi (như utm_source, fbclid, gclid) khỏi URL trong tin nhắn bạn gửi. Liên kết sẽ được làm sạch trước khi đến tay người nhận.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Tin cậy tất cả liên kết ngoài?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Thao tác này sẽ tin cậy tất cả các liên kết bên ngoài và bỏ qua cảnh báo cho mọi miền. Các miền đáng tin cậy hiện có của bạn sẽ bị thay thế. Điều này kém an toàn hơn.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Tin cậy tất cả';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Ngừng tin cậy tất cả liên kết?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Cảnh báo liên kết ngoài sẽ hiển thị lại. Bạn cần thêm từng miền đáng tin cậy theo cách thủ công.';

  @override
  String get externalLinkStopTrustingAllAction => 'Tắt tin cậy tất cả';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tất cả các liên kết bên ngoài đều đáng tin cậy. Sẽ không hiển thị cảnh báo.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Bạn có $count tên miền đáng tin cậy. Thêm tên miền khác bằng cách chọn hộp kiểm khi truy cập các liên kết bên ngoài.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Khi bật, sẽ không hiển thị cảnh báo liên kết ngoài. Điều này kém an toàn hơn.';

  @override
  String get imageFileTooLarge =>
      'Tệp ảnh quá lớn. Vui lòng chọn tệp có dung lượng nhỏ hơn 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium => 'Ảnh động cần có Plutonium';

  @override
  String get animatedBannersRequirePlutonium => 'Ảnh động yêu cầu Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF động không được hỗ trợ';

  @override
  String get animatedAvifNotSupportedBody =>
      'Việc cắt và xoay tệp AVIF động chưa được hỗ trợ. Nếu bạn tiếp tục, tệp sẽ được tải lên ở dạng gốc.';

  @override
  String get uploadAsIs => 'Tải lên nguyên bản';

  @override
  String get croppingAnimatedNotSupported =>
      'Chưa hỗ trợ cắt ảnh động. Chúng tôi sẽ sử dụng ảnh gốc đã tải lên.';

  @override
  String get cropAvatar => 'Cắt ảnh đại diện';

  @override
  String get cropBanner => 'Cắt ảnh bìa';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get crop => 'Cắt ảnh';

  @override
  String get cropTouchHint => 'Chụm để thu phóng, kéo để di chuyển';

  @override
  String get cropMouseHint =>
      'Kéo các góc để thay đổi kích thước, kéo bên trong để di chuyển';

  @override
  String get changeYourFluxerTag => 'Đổi tên người dùng';

  @override
  String get fluxerTagDescriptionBase =>
      'Tên người dùng chỉ có thể chứa chữ cái (a-z, A-Z), số (0-9) và dấu gạch dưới. Tên người dùng không phân biệt chữ hoa, chữ thường.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Tên người dùng chỉ có thể chứa chữ cái (a-z, A-Z), số (0-9) và dấu gạch dưới. Tên người dùng không phân biệt chữ hoa chữ thường. Bạn có thể chọn bất kỳ thẻ gồm 4 chữ số nào có sẵn từ #0000 đến #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Tên người dùng chỉ có thể chứa chữ cái (a-z, A-Z), số (0-9) và dấu gạch dưới. Tên người dùng không phân biệt chữ hoa chữ thường. Bạn có thể chọn bất kỳ thẻ gồm 4 chữ số nào có sẵn từ #0001 đến #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Từ $min đến $max ký tự';
  }

  @override
  String get validationAllowedChars =>
      'Chỉ dùng chữ cái (a-z, A-Z), số (0-9) và dấu gạch dưới (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Tên người dùng đã được sử dụng';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Tên người dùng $username#$discriminator đã được sử dụng. Tiếp tục sẽ tự động chọn lại bộ nhận dạng của bạn.';
  }

  @override
  String get customTagIsTemporary => 'Thẻ tùy chỉnh có thời hạn';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Thẻ gồm 4 chữ số tùy chỉnh của bạn chỉ khả dụng khi gói đăng ký Plutonium của bạn còn hoạt động. Khi gói đăng ký của bạn hết hạn vào ngày $date, thẻ của bạn sẽ trở về số được chỉ định ngẫu nhiên sau thời gian ân hạn 3 ngày.';
  }

  @override
  String get customTagTemporaryBody =>
      'Thẻ gồm 4 chữ số tùy chỉnh của bạn chỉ khả dụng khi gói đăng ký Plutonium của bạn còn hoạt động. Khi gói đăng ký của bạn hết hạn, thẻ của bạn sẽ trở về số ngẫu nhiên sau thời gian ân hạn 3 ngày.';

  @override
  String get iUnderstandContinue => 'Tôi hiểu, Tiếp tục';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Nếu bạn lưu tên người dùng này, thẻ gồm 4 chữ số tùy chỉnh của bạn sẽ trở về số ngẫu nhiên khi gói đăng ký Plutonium của bạn kết thúc. Nếu gói đăng ký của bạn không được gia hạn, bạn sẽ có 3 ngày gia hạn trước khi thẻ thay đổi.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Thẻ gồm 4 chữ số tùy chỉnh của bạn (#$discriminator) sẽ hoạt động khi gói đăng ký Plutonium của bạn còn hiệu lực. Nếu gói đăng ký của bạn kết thúc hoặc không gia hạn sau thời gian ân hạn 3 ngày, thẻ của bạn sẽ trở về số ngẫu nhiên.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Tùy chỉnh thẻ 4 chữ số của bạn hoặc giữ nguyên khi đổi tên người dùng';

  @override
  String get fluxerTagUpdated => 'Đã cập nhật tên người dùng';

  @override
  String get fluxerTagUpdateFailed =>
      'Không thể cập nhật tên người dùng. Vui lòng thử lại.';

  @override
  String get continueAction => 'Tiếp tục';

  @override
  String get profileCustomizationTitle => 'Tùy chỉnh hồ sơ';

  @override
  String get profileCustomizationDescription =>
      'Chỉnh sửa giao diện hồ sơ và xem trước trực tiếp';

  @override
  String get usernameLabel => 'Tên người dùng';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Xác nhận tài khoản để đổi tên người dùng';

  @override
  String get changeFluxerTag => 'Đổi tên người dùng';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Tùy chỉnh thẻ gồm 4 chữ số của bạn (#$discriminator) theo ý muốn với Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Đổi tên người dùng và thẻ gồm 4 chữ số của bạn';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Thẻ tùy chỉnh của bạn (#$discriminator) được liên kết với gói đăng ký Plutonium của bạn và sẽ trở về thẻ ngẫu nhiên nếu hết hạn.';
  }

  @override
  String get displayNameLabel => 'Tên hiển thị';

  @override
  String get pronounsLabel => 'Đại từ nhân xưng';

  @override
  String get avatarLabel => 'Ảnh đại diện';

  @override
  String get changeAvatar => 'Đổi ảnh đại diện';

  @override
  String get removeAvatar => 'Xóa ảnh đại diện';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Tối đa 10MB. Khuyến nghị: 512×512px';

  @override
  String get bannerLabel => 'Ảnh bìa';

  @override
  String get changeBanner => 'Đổi ảnh bìa';

  @override
  String get removeBanner => 'Xóa ảnh bìa';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Tối đa 10MB. Tối thiểu: 960×540px (tỷ lệ 16:9)';

  @override
  String get accentColorLabel => 'Màu nhấn';

  @override
  String get accentColorDescription =>
      'Tùy chỉnh màu viền và màu ảnh bìa trên hồ sơ của bạn';

  @override
  String get aboutMeLabel => 'Giới thiệu';

  @override
  String get aboutMeHelperText =>
      'Bạn có thể dùng liên kết, biểu tượng cảm xúc và Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Biểu tượng cảm xúc';

  @override
  String get profileBadgesSettingsTitle => 'Huy hiệu';

  @override
  String get profileBadgesSettingsDescription =>
      'Chọn những huy hiệu người khác thấy trên hồ sơ của bạn.';

  @override
  String get profileBadgesSettingsEmpty => 'Bạn chưa có huy hiệu nào.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Không thể tải huy hiệu của bạn.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Hiển thị $badgeLabel trên hồ sơ của bạn';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Hiện tất cả huy hiệu';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count huy hiệu nữa, hiện tất cả',
      one: '+$count huy hiệu nữa, hiện tất cả',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Chỉ hiển thị khi huy hiệu Visionary của bạn đang hiện và không hiển thị dưới dạng gói đăng ký.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Quyền riêng tư Huy hiệu Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Kiểm soát cách huy hiệu Plutonium của bạn hiển thị với người khác';

  @override
  String get hidePlutoniumBadgeLabel => 'Ẩn hoàn toàn huy hiệu Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Ẩn hoàn toàn huy hiệu Plutonium của bạn khỏi người dùng khác';

  @override
  String get hidePlutoniumPurchaseDate => 'Ẩn ngày mua Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Ẩn ngày mua Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Xóa khi bạn lần đầu mua Plutonium khỏi huy hiệu của bạn';

  @override
  String get maskVisionaryAsSubscription =>
      'Hiển thị Visionary dưới dạng gói đăng ký';

  @override
  String get maskVisionaryDescription =>
      'Hiển thị Visionary của bạn dưới dạng gói đăng ký thông thường';

  @override
  String get hideVisionaryIdBadge => 'Ẩn huy hiệu Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Ẩn huy hiệu ID Visionary (số thứ tự #$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Gỡ huy hiệu Visionary ID của bạn';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Có Operator Pass từ $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Hiển thị huy hiệu trên hồ sơ của tôi';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ẩn thời điểm bạn có $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Ẩn số lượng Operator Pass bạn có';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Tối đa 10MB. Khuyến nghị: 512×512px. Ảnh đại diện động (GIF) yêu cầu Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Tùy chỉnh hồ sơ của bạn với ảnh biểu ngữ tĩnh hoặc động để làm nổi bật nó.';

  @override
  String get getPlutonium => 'Nhận Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Không thể mua Plutonium trong phiên bản ứng dụng này.';

  @override
  String get profilePreviewLabel => 'Xem trước';

  @override
  String get profilePreviewMessage => 'Nhắn tin';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Thành viên $productName từ';
  }

  @override
  String get unclaimedAccountTitle => 'Tài khoản chưa xác nhận';

  @override
  String get unclaimedAccountDescription =>
      'Tài khoản của bạn chưa được xác nhận. Nếu không có email và mật khẩu, bạn có thể mất quyền truy cập. Hãy xác nhận tài khoản của bạn ngay bây giờ để bảo mật.';

  @override
  String get claimAccount => 'Xác nhận tài khoản';

  @override
  String get profileTypeLabel => 'Loại hồ sơ';

  @override
  String get profileTypeGlobal => 'Hồ sơ chung';

  @override
  String get profileTypeGuildDescription =>
      'Bạn đang chỉnh sửa hồ sơ riêng cho cộng đồng này. Hồ sơ này sẽ chỉ hiển thị trong cộng đồng này và sẽ ghi đè lên hồ sơ chung của bạn.';

  @override
  String get communityNicknameLabel => 'Biệt danh cộng đồng';

  @override
  String get perGuildPremiumUpsellText =>
      'Cần Plutonium để tùy chỉnh ảnh bìa, màu nhấn và tiểu sử cho từng cộng đồng. Biệt danh, ảnh đại diện và đại từ nhân xưng trong cộng đồng miễn phí cho mọi người. Ảnh đại diện động cần Plutonium.';

  @override
  String get avatarModeInherit => 'Dùng hồ sơ chung';

  @override
  String get avatarModeCustom => 'Dùng ảnh tùy chỉnh';

  @override
  String get avatarModeUnset => 'Không hiển thị';

  @override
  String get profileSavedToast => 'Đã cập nhật hồ sơ';

  @override
  String get sudoTitle => 'Xác minh danh tính của bạn';

  @override
  String get sudoDescription => 'Hành động này yêu cầu xác minh để tiếp tục.';

  @override
  String get sudoAuthenticatorCode => 'Mã xác thực';

  @override
  String get sudoMethodPassword => 'Mật khẩu';

  @override
  String get sudoMethodTotp => 'Trình xác thực';

  @override
  String get sudoVerificationFailed => 'Xác minh thất bại. Vui lòng thử lại.';

  @override
  String get sudoWrongPassword => 'Mật khẩu không đúng. Vui lòng thử lại.';

  @override
  String get sudoEmailCodeSend => 'Gửi mã qua email cho tôi';

  @override
  String get sudoEmailCodeSent =>
      'Chúng tôi đã gửi mã gồm 6 chữ số đến địa chỉ email của bạn.';

  @override
  String get sudoEmailCodeLabel => 'Mã trong email';

  @override
  String get sudoEmailCodeResend => 'Gửi mã mới';

  @override
  String get sudoSsoReauthHint => 'Đăng nhập lại để xác nhận đó là bạn.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Đăng nhập lại';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Đăng nhập bằng $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Bạn đã đăng nhập vào một tài khoản khác. Hãy đăng nhập bằng tài khoản bạn đang dùng ở đây.';

  @override
  String get sudoPasskeyUnavailable =>
      'Khóa truy cập từ máy chủ này không hoạt động trong ứng dụng này. Hãy dùng ứng dụng xác thực hoặc mã dự phòng, hoặc xác nhận trên web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Tài khoản';

  @override
  String get securityAccountDescription =>
      'Quản lý email, mật khẩu và cài đặt tài khoản của bạn';

  @override
  String get securitySectionTitle => 'Bảo mật';

  @override
  String get securitySectionDescription =>
      'Bảo vệ tài khoản của bạn bằng xác thực hai yếu tố và khóa truy cập';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Bảo vệ tài khoản của bạn bằng xác thực hai yếu tố';

  @override
  String get securityLoginEmailSectionTitle => 'Cài đặt email';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Quản lý địa chỉ email bạn dùng để đăng nhập vào $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Địa chỉ email';

  @override
  String get securityLoginNoEmailSet => 'Chưa đặt địa chỉ email';

  @override
  String get securityLoginChangeEmail => 'Đổi email';

  @override
  String get securityLoginAddEmail => 'Thêm email';

  @override
  String get securityLoginReveal => 'Hiện';

  @override
  String get securityLoginHide => 'Ẩn';

  @override
  String get securityLoginPasswordSectionTitle => 'Mật khẩu';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Thay đổi mật khẩu của bạn để giữ cho tài khoản an toàn';

  @override
  String get securityLoginCurrentPasswordLabel => 'Mật khẩu hiện tại';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Đổi lần cuối: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Lần cuối thay đổi: Chưa bao giờ';

  @override
  String get securityLoginNoPasswordSet => 'Chưa đặt mật khẩu';

  @override
  String get securityLoginChangePassword => 'Đổi mật khẩu';

  @override
  String get securityLoginSetPassword => 'Đặt mật khẩu';

  @override
  String get passwordChangeTitle => 'Đổi mật khẩu';

  @override
  String get passwordChangeIntroDescription =>
      'Chúng tôi sẽ gửi một mã xác minh đến địa chỉ email của bạn để xác nhận danh tính trước khi thay đổi mật khẩu.';

  @override
  String get passwordChangeStart => 'Bắt đầu';

  @override
  String get passwordChangeVerifyTitle => 'Xác minh email của bạn';

  @override
  String get passwordChangeVerifyDescription =>
      'Nhập mã xác minh đã gửi đến địa chỉ email của bạn.';

  @override
  String get passwordChangeVerificationCode => 'Mã xác minh';

  @override
  String get passwordChangeVerify => 'Xác minh';

  @override
  String get passwordChangeNewPasswordTitle => 'Đặt mật khẩu mới';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Nhập mật khẩu mới của bạn bên dưới.';

  @override
  String get passwordChangeNewPassword => 'Mật khẩu mới';

  @override
  String get passwordChangeConfirmPassword => 'Xác nhận mật khẩu mới';

  @override
  String get passwordChangeSubmit => 'Đổi mật khẩu';

  @override
  String get passwordChangeSuccess => 'Đã đổi mật khẩu';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Mật khẩu không khớp';

  @override
  String get passwordChangeInvalidCode => 'Mã không hợp lệ hoặc đã hết hạn';

  @override
  String get emailChangeTitle => 'Đổi email';

  @override
  String get emailChangeIntroDescription =>
      'Chúng tôi sẽ gửi mã xác minh để xác minh danh tính của bạn trước khi thay đổi địa chỉ email.';

  @override
  String get emailChangeStart => 'Bắt đầu';

  @override
  String get emailChangeVerifyOriginalTitle => 'Xác minh email hiện tại';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Nhập mã xác minh được gửi đến địa chỉ email hiện tại của bạn.';

  @override
  String get emailChangeNewEmailTitle => 'Nhập email mới';

  @override
  String get emailChangeNewEmailDescription =>
      'Nhập địa chỉ email mới bạn muốn sử dụng.';

  @override
  String get emailChangeNewEmailLabel => 'Email mới';

  @override
  String get emailChangeNewEmailSubmit => 'Gửi mã xác minh';

  @override
  String get emailChangeVerifyNewTitle => 'Xác minh email mới';

  @override
  String get emailChangeVerifyNewDescription =>
      'Nhập mã xác minh được gửi đến địa chỉ email mới của bạn.';

  @override
  String get emailChangeSuccess => 'Đã đổi email';

  @override
  String get emailChangeInvalidCode => 'Mã không hợp lệ hoặc đã hết hạn';

  @override
  String get resend => 'Gửi lại';

  @override
  String resendCountdown(int seconds) {
    return 'Gửi lại (${seconds}s)';
  }

  @override
  String get verificationCode => 'Mã xác minh';

  @override
  String get verify => 'Xác minh';

  @override
  String get enable => 'Bật';

  @override
  String get disable => 'Tắt';

  @override
  String get delete => 'Xóa';

  @override
  String get save => 'Lưu';

  @override
  String get securityTfaSectionTitle => 'Xác thực hai yếu tố';

  @override
  String get securityTfaSectionDescription =>
      'Thêm một lớp bảo mật cho tài khoản của bạn';

  @override
  String get securityTfaAuthenticatorApp => 'Ứng dụng xác thực';

  @override
  String get securityTfaAuthenticatorEnabled => 'Đã bật xác thực hai yếu tố';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Dùng ứng dụng xác thực để tạo mã cho xác thực hai yếu tố';

  @override
  String get securityTfaBackupCodes => 'Mã dự phòng';

  @override
  String get securityTfaBackupCodesDescription =>
      'Xem và quản lý mã dự phòng để khôi phục tài khoản';

  @override
  String get securityTfaViewCodes => 'Xem mã';

  @override
  String get securityPasskeysSectionTitle => 'Khóa truy cập';

  @override
  String get securityPasskeysSectionDescription =>
      'Dùng mã khóa để đăng nhập không cần mật khẩu và xác thực 2 yếu tố';

  @override
  String get securityPasskeysRegistered => 'Khóa truy cập đã đăng ký';

  @override
  String get securityPasskeysNone => 'Chưa đăng ký khóa truy cập nào';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'khóa truy cập',
      one: 'khóa truy cập',
    );
    return '$count $_temp0 đã đăng ký (tối đa 10)';
  }

  @override
  String get securityPasskeysAdd => 'Thêm khóa truy cập';

  @override
  String securityPasskeysAdded(String date) {
    return 'Đã thêm: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Sử dụng lần cuối: $date';
  }

  @override
  String get securityPasskeysRename => 'Đổi tên';

  @override
  String get securityPasskeysDeleteTitle => 'Xóa khóa truy cập';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Bạn có chắc chắn muốn xóa khóa truy cập \"$name\" không?';
  }

  @override
  String get securityPasskeyNameTitle => 'Đặt tên khóa truy cập';

  @override
  String get securityPasskeyNameLabel => 'Tên khóa truy cập';

  @override
  String get securityPasskeyNameHint =>
      'Ví dụ: YubiKey, iPhone, máy tính làm việc';

  @override
  String get securityClaimTitle => 'Tính năng bảo mật';

  @override
  String get securityClaimDescription =>
      'Xác nhận tài khoản để truy cập các tính năng bảo mật như xác thực hai yếu tố và khóa truy cập.';

  @override
  String get securityVerifyEmailRequired =>
      'Bạn phải xác minh địa chỉ email của mình trước khi có thể thiết lập xác thực hai yếu tố hoặc khóa truy cập.';

  @override
  String get totpEnableTitle => 'Thiết lập ứng dụng xác thực';

  @override
  String get totpEnableDescription =>
      'Quét mã QR bằng ứng dụng xác thực của bạn để tạo mã cho xác thực hai yếu tố.';

  @override
  String get totpEnableCodeLabel => 'Mã';

  @override
  String get totpEnableCodeHint =>
      'Nhập mã gồm 6 chữ số từ ứng dụng xác thực của bạn';

  @override
  String get totpEnableSuccess => 'Xác thực hai yếu tố đã được bật';

  @override
  String get totpDisableTitle => 'Gỡ ứng dụng xác thực';

  @override
  String get totpDisableDescription =>
      'Nhập mã gồm 6 chữ số từ ứng dụng xác thực của bạn để tắt xác thực hai yếu tố.';

  @override
  String get totpDisableSuccess => 'Đã tắt xác thực hai yếu tố';

  @override
  String get backupCodesTitle => 'Mã dự phòng';

  @override
  String get backupCodesWarning =>
      'Nếu bạn mất quyền truy cập vào ứng dụng xác thực và không có các mã này, bạn sẽ bị khóa vĩnh viễn khỏi tài khoản của mình. Tải xuống hoặc sao chép chúng ngay bây giờ và lưu trữ ở nơi an toàn.';

  @override
  String get backupCodesCopy => 'Sao chép';

  @override
  String get backupCodesCopied => 'Mã khôi phục đã sao chép vào khay nhớ tạm';

  @override
  String get backupCodesAcknowledge =>
      'Tôi đã tải xuống hoặc sao chép mã sao lưu của mình và lưu trữ chúng ở một nơi an toàn.';

  @override
  String get backupCodesDone => 'Xong';

  @override
  String get dangerZoneSectionTitle => 'Khu vực nguy hiểm';

  @override
  String get dangerZoneSectionDescription =>
      'Các hành động không thể hoàn tác và có thể gây hậu quả nghiêm trọng';

  @override
  String get dangerZoneDisableTitle => 'Vô hiệu hóa tài khoản';

  @override
  String get dangerZoneDisableDescription =>
      'Tạm thời vô hiệu hóa tài khoản của bạn. Bạn có thể kích hoạt lại sau bằng cách đăng nhập lại.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Xóa tài khoản và dữ liệu cá nhân của bạn. Bạn cũng có thể xóa cả tin nhắn của mình.';

  @override
  String get dangerZoneDeleteIntro =>
      'Tài khoản, hồ sơ và dữ liệu cá nhân của bạn sẽ bị xóa. Những tin nhắn bạn không xóa vẫn ở nơi bạn đã gửi, nhưng không còn kèm tên hoặc hồ sơ của bạn.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Xóa cả tin nhắn của tôi';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Xóa mọi tin nhắn bạn đã gửi trong tin nhắn trực tiếp, tin nhắn nhóm và cộng đồng, cùng với tài khoản của bạn.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Để giữ một bản sao dữ liệu của bạn, hãy yêu cầu xuất dữ liệu trong $privacyDashboard trước.';
  }

  @override
  String get dangerZoneDeleteLater => 'Xóa sau 14 ngày';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Bạn có thể hủy bằng cách đăng nhập trong 14 ngày đó.';

  @override
  String get dangerZoneDeleteSchedule => 'Lên lịch xóa';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Tài khoản của bạn sẽ bị xóa sau thời gian chờ của máy chủ này. Đăng nhập trước thời điểm đó sẽ hủy việc xóa.';

  @override
  String get dangerZoneDeleteNow => 'Xóa ngay';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Xóa tài khoản của bạn ngay?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Tài khoản của bạn sẽ bị xóa ngay lập tức và không thể khôi phục.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Gói đăng ký Plutonium của bạn do Apple tính phí. Xóa tài khoản không hủy gói đăng ký này, vì vậy hãy hủy gói trong App Store trước.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Gói đăng ký Plutonium của bạn do Google Play tính phí. Xóa tài khoản không hủy gói đăng ký này, vì vậy hãy hủy gói trong Google Play trước.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Tắt tài khoản của bạn sẽ đăng xuất bạn khỏi tất cả các phiên. Bạn có thể bật lại tài khoản của mình bất kỳ lúc nào bằng cách đăng nhập lại.';

  @override
  String get dangerZoneDeleteTitle => 'Xóa tài khoản';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Không thể xóa tài khoản';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Bạn đang sở hữu các cộng đồng này. Hãy xóa từng cộng đồng hoặc chuyển cho một thành viên khác trước khi xóa tài khoản.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Nhấn vào một cộng đồng để mở phần cài đặt của cộng đồng đó. \"Xóa cộng đồng\" nằm ở cuối trang. Để chuyển cộng đồng cho người khác, hãy mở \"Thành viên\", nhấn vào một thành viên, nhấn vào dấu ba chấm trên hồ sơ của họ và chọn \"Chuyển quyền sở hữu\".';

  @override
  String get claimAccountTitle => 'Xác nhận tài khoản';

  @override
  String get claimAccountDescription =>
      'Xác nhận tài khoản của bạn bằng cách thêm email và mật khẩu. Chúng tôi sẽ gửi mã để xác minh email của bạn trước khi hoàn tất.';

  @override
  String get claimAccountEmailLabel => 'Email';

  @override
  String get claimAccountPasswordLabel => 'Mật khẩu';

  @override
  String get claimAccountSendCode => 'Gửi mã';

  @override
  String get claimAccountVerifyDescription =>
      'Nhập mã chúng tôi đã gửi đến email của bạn để xác minh. Mật khẩu của bạn sẽ được đặt sau khi mã được xác nhận.';

  @override
  String get claimAccountSuccess => 'Đã xác nhận tài khoản thành công';

  @override
  String get genericError => 'Đã xảy ra lỗi';

  @override
  String get networkErrorMessage => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get invalidCode => 'Mã không hợp lệ';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm trước',
      one: '1 năm trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng trước',
      one: '1 tháng trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày trước',
      one: '1 ngày trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ trước',
      one: '1 giờ trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút trước',
      one: '1 phút trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần trước',
      one: '1 tuần trước',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'trong $count phút',
      one: 'trong 1 phút',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'trong $count giờ',
      one: 'trong 1 giờ',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'trong $count ngày',
      one: 'trong 1 ngày',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần',
      one: '1 tuần',
    );
    return 'trong $_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng',
      one: '1 tháng',
    );
    return 'trong $_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'trong $count năm',
      one: 'trong 1 năm',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'vừa xong';

  @override
  String get authorizedAppsTitle => 'Ứng dụng được cấp quyền';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Các ứng dụng này đã được cấp quyền truy cập vào tài khoản $productName của bạn.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Không có ứng dụng được ủy quyền';

  @override
  String get authorizedAppsEmptyDescription =>
      'Bạn chưa cấp quyền cho ứng dụng nào truy cập tài khoản của mình.';

  @override
  String get authorizedAppsLoadError => 'Không tải được ứng dụng được ủy quyền';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Đã ủy quyền vào $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Quyền đã cấp';

  @override
  String get authorizedAppsRevoke => 'Thu hồi';

  @override
  String get authorizedAppsRevokeTitle => 'Thu hồi quyền truy cập ứng dụng';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Bạn có chắc chắn muốn thu hồi quyền truy cập của $appName không? Ứng dụng này sẽ không còn quyền truy cập vào tài khoản của bạn nữa.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Truy cập thông tin hồ sơ cơ bản của bạn (tên người dùng, ảnh đại diện, v.v.)';

  @override
  String get authorizedAppsScopeEmail => 'Xem địa chỉ email của bạn';

  @override
  String get authorizedAppsScopeGuilds =>
      'Xem các cộng đồng mà bạn là thành viên';

  @override
  String get authorizedAppsScopeConnections => 'Xem các tài khoản đã kết nối';

  @override
  String get authorizedAppsScopeBot =>
      'Thêm bot vào cộng đồng với các quyền được yêu cầu';

  @override
  String get authorizedAppsScopeAdmin => 'Truy cập các điểm cuối quản trị';

  @override
  String get applicationsTitle => 'Ứng dụng';

  @override
  String get applicationsCreate => 'Tạo ứng dụng';

  @override
  String get applicationsCreateSubmit => 'Tạo';

  @override
  String get applicationsCreateClaimTooltip =>
      'Xác nhận tài khoản để tạo ứng dụng.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Đọc tài liệu ($domain)';
  }

  @override
  String get applicationsLoadError => 'Không thể tải ứng dụng';

  @override
  String get applicationsLoadErrorDescription =>
      'Kiểm tra kết nối mạng và thử lại.';

  @override
  String get applicationsEmptyTitle => 'Chưa có ứng dụng nào';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Tạo ứng dụng đầu tiên của bạn để bắt đầu với $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Đã tạo $date';
  }

  @override
  String get applicationsName => 'Tên ứng dụng';

  @override
  String get applicationsNameHint => 'Ứng dụng của tôi';

  @override
  String get applicationsNameRequired => 'Tên ứng dụng là bắt buộc';

  @override
  String get applicationsBackToList => 'Quay lại danh sách';

  @override
  String get applicationsDetailLoadError => 'Không thể tải ứng dụng này';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Thử lại hoặc quay lại danh sách ứng dụng.';

  @override
  String get applicationsId => 'ID ứng dụng';

  @override
  String get applicationsCopyId => 'Sao chép ID';

  @override
  String get applicationsSecretsTitle => 'Mã bí mật & token';

  @override
  String get applicationsSecretsDescription =>
      'Hãy bảo mật những thông tin này. Việc tạo lại sẽ làm hỏng các tích hợp hiện có.';

  @override
  String get applicationsClientSecret => 'Mã bí mật của máy khách';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Tạo lại';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Tạo lại mã bí mật của máy khách?';

  @override
  String get applicationsRegenerateBotTokenTitle => 'Tạo lại token bot?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Việc tạo lại sẽ làm mất hiệu lực mã bí mật hiện tại. Hãy cập nhật mọi đoạn mã đang dùng giá trị cũ.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Việc tạo lại sẽ làm mất hiệu lực token hiện tại. Hãy cập nhật mọi đoạn mã đang dùng giá trị cũ.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Đã tạo lại mã bí mật của máy khách. Hãy cập nhật bất kỳ mã nào đang sử dụng mã bí mật cũ.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Đã tạo lại token bot. Hãy cập nhật mọi đoạn mã đang dùng token cũ.';

  @override
  String get applicationsRegenerateFailed => 'Không thể tạo lại khóa bí mật';

  @override
  String get applicationsInfoTitle => 'Thông tin ứng dụng';

  @override
  String get applicationsInfoDescription =>
      'Cài đặt cơ bản và URI chuyển hướng được phép.';

  @override
  String get applicationsPublicBot => 'Bot công khai';

  @override
  String get applicationsPublicBotDescription =>
      'Cho phép mọi người mời bot này vào cộng đồng của họ.';

  @override
  String get applicationsRequireCodeGrant => 'Yêu cầu cấp quyền OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Yêu cầu URI chuyển hướng và mã ủy quyền khi mời bot này.';

  @override
  String get applicationsRedirectUris => 'URI chuyển hướng';

  @override
  String get applicationsAddRedirect => 'Thêm chuyển hướng';

  @override
  String get applicationsDeleteRedirect => 'Xóa URI chuyển hướng';

  @override
  String get applicationsBotProfileTitle => 'Hồ sơ bot';

  @override
  String get applicationsBotProfileDescription =>
      'Ảnh đại diện, thẻ và thông tin chi tiết phong phú cho bot của bạn.';

  @override
  String get applicationsBotAvatar => 'Ảnh đại diện bot';

  @override
  String get applicationsUsernameRequired => 'Cần có tên người dùng';

  @override
  String get applicationsUsernameTooLong =>
      'Tên người dùng phải có tối đa 32 ký tự';

  @override
  String get applicationsUsernameInvalid =>
      'Tên người dùng chỉ có thể chứa chữ cái, số và dấu gạch dưới';

  @override
  String get applicationsBotUsername => 'Tên người dùng bot';

  @override
  String get applicationsDiscriminator => 'Mã phân biệt';

  @override
  String get applicationsBotBio => 'Tiểu sử bot';

  @override
  String get applicationsBotBioHint =>
      'Một bot hữu ích có thể làm được nhiều điều tuyệt vời!';

  @override
  String get applicationsNoBotBanner => 'Không có ảnh bìa bot';

  @override
  String get applicationsFriendlyBot => 'Bot thân thiện';

  @override
  String get applicationsFriendlyBotDescription =>
      'Cho phép người dùng gửi lời mời kết bạn đến bot này để phê duyệt thủ công.';

  @override
  String get applicationsManualFriendApproval =>
      'Yêu cầu duyệt bạn bè thủ công';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Lời mời kết bạn với bot này cần được phê duyệt thủ công.';

  @override
  String get applicationsOauthBuilderTitle => 'Trình tạo URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Tạo URL ủy quyền với các phạm vi và quyền.';

  @override
  String get applicationsScopes => 'Phạm vi';

  @override
  String get applicationsRedirectUri => 'URI chuyển hướng';

  @override
  String get applicationsSelectRedirectUri => 'Chọn URI chuyển hướng';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Cần có URI chuyển hướng vì bot này yêu cầu cấp quyền bằng mã OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Cần có URI chuyển hướng khi không chỉ dùng phạm vi bot.';

  @override
  String get applicationsBotPermissions => 'Quyền của bot';

  @override
  String get applicationsAuthorizeUrl => 'URL ủy quyền';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Chọn phạm vi (và URI chuyển hướng nếu cần)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Sao chép URL ủy quyền';

  @override
  String get applicationsCopiedUrl => 'Đã sao chép URL vào bảng nhớ tạm';

  @override
  String get applicationsDangerTitle => 'Khu vực nguy hiểm';

  @override
  String get applicationsDangerSubtitle =>
      'Thao tác này không thể hoàn tác. Việc gỡ ứng dụng cũng sẽ xóa bot của ứng dụng.';

  @override
  String get applicationsDangerHelper =>
      'Sau khi xóa, ứng dụng và thông tin đăng nhập của ứng dụng sẽ bị gỡ vĩnh viễn.';

  @override
  String get applicationsDelete => 'Xóa ứng dụng';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Bạn có chắc chắn muốn xóa $name không? Hành động này không thể hoàn tác. Tất cả dữ liệu liên quan, bao gồm người dùng bot, sẽ bị xóa vĩnh viễn.';
  }

  @override
  String get applicationsDeleteFailed => 'Không thể xóa ứng dụng';

  @override
  String get applicationsUpdated => 'Đã cập nhật ứng dụng thành công';

  @override
  String get applicationsNoChanges => 'Không có thay đổi nào để lưu';

  @override
  String get applicationsSearchBots => 'Ứng dụng & bot';

  @override
  String get applicationsSearchBotsDescription =>
      'Tạo và quản lý ứng dụng, bot cho tài khoản của bạn';

  @override
  String get applicationsSearchInfoDescription =>
      'Chỉnh sửa thông tin cơ bản và URI chuyển hướng của ứng dụng';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Chỉnh sửa ảnh đại diện, thẻ, tiểu sử, ảnh bìa và hành vi yêu cầu kết bạn của bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Tạo URL ủy quyền với phạm vi, chuyển hướng và quyền của bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Xem và tạo lại mã bí mật của máy khách và token bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bot';

  @override
  String get applicationsSearchDocumentation => 'Tài liệu';

  @override
  String get blockedUsersTitle => 'Người dùng bị chặn';

  @override
  String get blockedUsersDescription =>
      'Người dùng bị chặn không thể gửi lời mời kết bạn hoặc nhắn tin trực tiếp cho bạn.';

  @override
  String get blockedUsersEmptyTitle => 'Không có người dùng bị chặn';

  @override
  String get blockedUsersEmptyDescription => 'Bạn chưa chặn ai.';

  @override
  String get blockedUsersLoadError => 'Không tải được người dùng bị chặn';

  @override
  String get blockedUsersUnblock => 'Bỏ chặn';

  @override
  String get blockedUsersUnblockTitle => 'Bỏ chặn người dùng';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Bạn có chắc chắn muốn bỏ chặn $username không?';
  }

  @override
  String get blockedUsersCopyTag => 'Sao chép tên người dùng';

  @override
  String get blockedUsersCopyId => 'Sao chép ID người dùng';

  @override
  String get userProfileLoadError => 'Không thể tải hồ sơ';

  @override
  String get userProfileLoading => 'Đang tải hồ sơ';

  @override
  String get userProfileRetry => 'Thử lại';

  @override
  String get userProfileMessage => 'Nhắn tin';

  @override
  String get userProfileVoiceCall => 'Cuộc gọi thoại';

  @override
  String get userProfileVideoCall => 'Gọi video';

  @override
  String get userProfileEditProfile => 'Chỉnh sửa hồ sơ';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Nhân viên $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Nhóm Cộng đồng $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Đối tác $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Người săn lỗi $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Người đăng ký $premiumProductFullName từ $date';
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
    return '$productName Visionary từ $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Bạn chung ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Cộng đồng chung ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Bạn chung';

  @override
  String get userProfileMutualCommunitiesTitle => 'Cộng đồng chung';

  @override
  String get userProfileNoMutualFriends => 'Không tìm thấy bạn chung.';

  @override
  String get userProfileNoMutualCommunities =>
      'Không tìm thấy cộng đồng chung nào.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Biệt danh: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Mở tin nhắn trực tiếp';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Bạn đã chặn $username. Bạn sẽ không thể gửi tin nhắn trừ khi bỏ chặn họ.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Bỏ chặn';

  @override
  String get userProfileOpenDm => 'Mở tin nhắn trực tiếp';

  @override
  String get userProfileNoteTitle => 'Ghi chú';

  @override
  String get userProfileNoteVisibility => '(chỉ mình bạn thấy)';

  @override
  String get userProfileNoteSave => 'Lưu';

  @override
  String get userProfileNoteDelete => 'Xóa';

  @override
  String get userProfileMemberSince => 'Thành viên từ';

  @override
  String get userProfileAboutMe => 'Giới thiệu';

  @override
  String get userProfileRoles => 'Vai trò';

  @override
  String get memberRoleAdd => 'Thêm vai trò';

  @override
  String memberRoleRemove(String roleName) {
    return 'Gỡ vai trò $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Người dùng này không có vai trò nào trong cộng đồng này.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Chưa có vai trò nào. Thêm vai trò trong $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Không có vai trò nào';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Hiện tại không có vai trò nào để gán trong cộng đồng này, nhưng bạn có thể tạo một vai trò mới trong $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Cài đặt cộng đồng';

  @override
  String get guildSettingsRolesTab => 'Vai trò';

  @override
  String get memberRolesConfirmOk => 'Đồng ý';

  @override
  String get userProfileLocalTime => 'Giờ địa phương';

  @override
  String get profileLocalTimeSettingsTitle => 'Giờ địa phương trên hồ sơ';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Đặt múi giờ một lần để $productName luôn cập nhật độ lệch UTC của bạn khi giờ mùa hè thay đổi. Những người khác chỉ thấy độ lệch UTC của bạn, không thấy mã định danh múi giờ chính xác.';
  }

  @override
  String get profileLocalTimeEditButton =>
      'Chỉnh sửa giờ địa phương trên hồ sơ';

  @override
  String get profileLocalTimeTimezoneLabel => 'Múi giờ';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Chọn múi giờ mà $productName sử dụng để tính toán độ lệch UTC cho thời gian hiển thị trên hồ sơ của bạn.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Tìm múi giờ';

  @override
  String get profileLocalTimeNotSet => 'Chưa đặt';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Những người khác chỉ thấy được độ lệch UTC hiện tại của bạn khi bạn chọn chia sẻ giờ địa phương trong hồ sơ. Họ không thấy mã định danh múi giờ chính xác của bạn, chẳng hạn như $timezoneIdentifierExample. $productName chỉ lưu mã định danh đó để độ lệch có thể tự động cập nhật khi giờ mùa hè thay đổi.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Mọi người';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Cho phép bất kỳ ai xem được hồ sơ đầy đủ của bạn thấy giờ địa phương của bạn';

  @override
  String get profileLocalTimePrivacyFriends => 'Bạn bè';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Cho phép bạn bè xem giờ địa phương của bạn';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Thành viên cộng đồng';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Cho phép thành viên từ các cộng đồng bạn tham gia xem giờ địa phương của bạn';

  @override
  String get userProfileSameTimeAsYou => 'Cùng múi giờ với bạn';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Sớm hơn bạn $duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Chậm hơn bạn $duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours giờ',
      one: '1 giờ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
      one: '1 phút',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours giờ',
      one: '1 giờ',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Sao chép tên người dùng';

  @override
  String get userProfileCopyUserId => 'Sao chép ID người dùng';

  @override
  String get userProfileViewMainProfile => 'Xem hồ sơ chính';

  @override
  String get userProfileViewCommunityProfile => 'Xem hồ sơ cộng đồng';

  @override
  String get userProfileBlockUser => 'Chặn người dùng';

  @override
  String get userProfileUnblockUser => 'Bỏ chặn người dùng';

  @override
  String get userProfileRemoveFriend => 'Hủy kết bạn';

  @override
  String get userProfileBlockConfirmTitle => 'Chặn người dùng';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn chặn $username không?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Bỏ chặn người dùng';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn bỏ chặn $username không?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Hủy kết bạn';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn xóa $username khỏi danh sách bạn bè không?';
  }

  @override
  String get userProfileFailedSaveNote => 'Không thể lưu ghi chú';

  @override
  String get userProfileChangeNickname => 'Đổi biệt danh';

  @override
  String get userProfileKick => 'Đuổi';

  @override
  String get userProfileBan => 'Cấm';

  @override
  String get userProfileTimeout => 'Tạm dừng';

  @override
  String get userProfileRemoveTimeout => 'Gỡ tạm dừng';

  @override
  String get userProfileTransferOwnership => 'Chuyển quyền sở hữu';

  @override
  String get userProfileReportMessage => 'Báo cáo tin nhắn';

  @override
  String get userProfileReportUserProfile => 'Báo cáo hồ sơ';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Đá $username chứ?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Bạn có chắc chắn muốn kick $username không? Họ có thể tham gia lại bằng một lời mời mới.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Xóa thời gian chờ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Việc xóa thời gian chờ sẽ cho phép $username gửi tin nhắn, phản ứng và tham gia lại các kênh thoại.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Chuyển quyền sở hữu?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Chuyển quyền sở hữu cộng đồng này cho $username? Hành động này không thể hoàn tác và bạn sẽ mất tất cả các đặc quyền của chủ sở hữu.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Cấm $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Thời hạn cấm';

  @override
  String get userProfileBanCustomSecondsLabel => 'Thời gian tùy chỉnh (giây)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Bất kỳ giá trị nào từ $min đến $max giây';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Xóa lịch sử tin nhắn';

  @override
  String get userProfileBanDeleteNone => 'Không xóa gì cả';

  @override
  String get userProfileBanDelete24h => '24 giờ qua';

  @override
  String get userProfileBanDelete7d => '7 ngày qua';

  @override
  String get userProfileBanReasonLabel => 'Lý do (không bắt buộc)';

  @override
  String get userProfileBanReasonHint => 'Nhập lý do cấm';

  @override
  String get userProfileBanSubmit => 'Cấm thành viên';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Chặn $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Thời lượng tạm dừng';

  @override
  String get userProfileTimeoutSubmit => 'Hết thời gian chờ thành viên';

  @override
  String get userProfileNicknameLabel => 'Biệt danh';

  @override
  String get userProfileNicknameHint => 'Nhập biệt danh';

  @override
  String get userProfileNicknameSave => 'Lưu';

  @override
  String userProfileKickSuccess(String username) {
    return 'Đã kick $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Đã cấm $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Đã chặn $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Đã gỡ hết thời gian chờ của $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Đã cập nhật biệt danh';

  @override
  String get userProfileTransferSuccess => 'Đã chuyển quyền sở hữu';

  @override
  String get durationPermanent => 'Vĩnh viễn';

  @override
  String get duration60Seconds => '60 giây';

  @override
  String get duration5Minutes => '5 phút';

  @override
  String get duration10Minutes => '10 phút';

  @override
  String get duration1Hour => '1 giờ';

  @override
  String get duration12Hours => '12 giờ';

  @override
  String get duration1Day => '1 ngày';

  @override
  String get duration3Days => '3 ngày';

  @override
  String get duration5Days => '5 ngày';

  @override
  String get duration1Week => '1 tuần';

  @override
  String get duration2Weeks => '2 tuần';

  @override
  String get duration1Month => '1 tháng';

  @override
  String get durationCustom => 'Tùy chỉnh…';

  @override
  String typingIndicatorOne(String name) {
    return '$name đang nhập...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 và $name2 đang gõ...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 và $name3 đang gõ...';
  }

  @override
  String get typingIndicatorMultiple => 'Một vài người đang nhập...';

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
  String get typingIndicatorHandful => 'Một vài chiến thần bàn phím đang gõ...';

  @override
  String get typingIndicatorSymphony => 'Đang có người gõ phím...';

  @override
  String get typingIndicatorFiesta =>
      'Một bữa tiệc gõ phím đang diễn ra sôi nổi';

  @override
  String get typingIndicatorApocalypse =>
      'Chà, nhiều người đang gõ tin nhắn quá';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Vui vì có bạn ở đây, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Chào mừng, $username! Cứ tự nhiên như ở nhà nhé.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Chào $username! Rất vui khi có bạn ở đây.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Chào $username! Cứ tham gia bất cứ khi nào bạn sẵn sàng nhé.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Chào $username, rất vui được gặp bạn!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Chào bạn, $username! Chúc bạn có thời gian vui vẻ nhé.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Chào mừng $username đến với cộng đồng!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Mừng bạn đã đến, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Mời vào, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Chào mừng, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Chào mừng, $username! Chúng tôi rất vui vì bạn đã ở đây.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Chào mừng, $username! Chúc bạn có khoảng thời gian vui vẻ tại đây.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Chào mừng, $username! Cuộc trò chuyện tiếp theo của bạn bắt đầu tại đây.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Chào mừng, $username. Rất vui được gặp bạn tại đây.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Rất vui được gặp bạn, $username! Chào mừng bạn đến với cộng đồng.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Bạn đến rồi, $username! Rất vui khi có bạn tham gia cùng chúng tôi.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Bạn đã đến, $username! Cùng bắt đầu nào.';
  }

  @override
  String get relativeTimeShortNow => 'vừa xong';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ',
      one: '1 giờ',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
      one: '1 ngày',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count th',
      one: '1 th',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm',
      one: '1 năm',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Thiết bị của tôi';

  @override
  String get linkedDevicesDescription =>
      'Xem tất cả các thiết bị hiện đang đăng nhập vào tài khoản của bạn. Thu hồi bất kỳ phiên nào bạn không nhận ra.';

  @override
  String get linkedDevicesCurrentDevice => 'Thiết bị hiện tại';

  @override
  String get linkedDevicesOtherDevices => 'Thiết bị khác';

  @override
  String get linkedDevicesEnterSelection => 'Vào chế độ chọn';

  @override
  String get linkedDevicesExitSelection => 'Thoát chế độ chọn';

  @override
  String get linkedDevicesSelectAll => 'Chọn tất cả';

  @override
  String get linkedDevicesClearSelection => 'Bỏ chọn';

  @override
  String get linkedDevicesRevokeTooltip => 'Thu hồi thiết bị';

  @override
  String get linkedDevicesSignOutAll =>
      'Đăng xuất khỏi tất cả các thiết bị khác';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đăng xuất $count thiết bị',
      one: 'Đăng xuất 1 thiết bị',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đăng xuất khỏi $count thiết bị',
      one: 'Đăng xuất khỏi 1 thiết bị',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Đăng xuất khỏi tất cả các thiết bị khác';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Thao tác này sẽ đăng xuất các thiết bị đã chọn khỏi tài khoản của bạn. Bạn sẽ cần đăng nhập lại trên các thiết bị đó.',
      one:
          'Thao tác này sẽ đăng xuất thiết bị đã chọn khỏi tài khoản của bạn. Bạn sẽ cần đăng nhập lại trên thiết bị đó.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Thao tác này sẽ đăng xuất các thiết bị đã chọn khỏi tài khoản của bạn. Bạn sẽ cần đăng nhập lại trên các thiết bị đó.';

  @override
  String get linkedDevicesSignOutConfirm => 'Tiếp tục';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Bạn sẽ phải đăng nhập lại trên tất cả các thiết bị đã đăng xuất';

  @override
  String get linkedDevicesLoadErrorTitle => 'Lỗi mạng';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Chúng tôi gặp sự cố khi kết nối với không-thời gian. Vui lòng kiểm tra kết nối của bạn và thử lại.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thu hồi thiết bị',
      one: 'Đã thu hồi thiết bị',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Không thể đăng xuất. Vui lòng thử lại.';

  @override
  String get linkedDevicesUnknownOs => 'Hệ điều hành không xác định';

  @override
  String get linkedDevicesUnknownPlatform => 'Nền tảng không xác định';

  @override
  String get linkedDevicesViewDetails => 'Xem chi tiết';

  @override
  String get linkedDevicesDetailsTitle => 'Chi tiết thiết bị';

  @override
  String get linkedDevicesDetailsDevice => 'Thiết bị';

  @override
  String get linkedDevicesDetailsClient => 'Ứng dụng khách';

  @override
  String get linkedDevicesDetailsLocation => 'Vị trí';

  @override
  String get linkedDevicesDetailsIp => 'Địa chỉ IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Lần sử dụng cuối cùng';

  @override
  String get linkedDevicesCurrentSession => 'Phiên hiện tại';

  @override
  String get linkedDevicesUnknown => 'Không rõ';

  @override
  String get slowmodeStatusEnabled => 'Chế độ chậm đang bật';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Chế độ chậm đang hoạt động ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Chế độ chậm được đặt thành $durationLabel, nhưng bạn được miễn trừ.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Chế độ chậm được đặt thành $durationLabel. Hãy đợi trước khi gửi tin nhắn khác.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Chế độ chậm được đặt thành $durationLabel cho kênh này.';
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
      'Bạn không thể gửi tin nhắn trong kênh này.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Thông báo hệ thống từ đội ngũ $productName. Bạn không thể trả lời tại đây.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Tính năng nhắn tin đang tạm dừng trong cộng đồng này.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Bạn đang bị tạm dừng. Bạn không thể nhắn tin, bày tỏ cảm xúc hay dùng thoại cho đến khi hết thời gian tạm dừng.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Bạn cần xác nhận tài khoản để gửi tin nhắn trong cộng đồng này.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Bạn cần xác minh email để gửi tin nhắn trong cộng đồng này.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Tài khoản của bạn còn quá mới để gửi tin nhắn trong cộng đồng này.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Bạn chưa phải là thành viên đủ lâu để gửi tin nhắn trong cộng đồng này.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Xác minh email';

  @override
  String get accountLimitedNotice =>
      'Tính năng nhắn tin trên tài khoản của bạn đang tạm dừng. Hãy kiểm tra email và làm một bước đơn giản để tiếp tục.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Tin nhắn SMS của tôi không đến nơi';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Gửi email đến $supportEmail và một nhân viên sẽ kiểm tra tài khoản của bạn. Bạn cũng có thể trả lời email chúng tôi đã gửi cho bạn.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Quốc gia bạn đang ở';

  @override
  String get messagingPausedHelpCopyDetails => 'Sao chép chi tiết';

  @override
  String get messagingPausedHelpEmailSupport => 'Gửi email cho bộ phận hỗ trợ';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID tài khoản: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Tên người dùng: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Tài khoản được tạo: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Quốc gia: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Các tệp này quá lớn để gửi cùng nhau';

  @override
  String get chatAttachmentDropToUpload => 'Thả tệp để tải lên';

  @override
  String get chatAttachmentDropToSend => 'Thả tệp để gửi ngay';

  @override
  String get voiceMessageTitle => 'Tin nhắn thoại';

  @override
  String get voiceMessageHoldHint =>
      'Nhấn giữ để ghi âm. Kéo vào thùng rác để xóa, vuốt lên để khóa, hoặc thả ra để gửi.';

  @override
  String get voiceMessageDiscard => 'Hủy tin nhắn thoại';

  @override
  String get voiceMessageSend => 'Gửi tin nhắn thoại';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Không thể bắt đầu ghi âm. Vui lòng cho phép truy cập micrô.';

  @override
  String get voiceMessageMicInUse =>
      'Rời khỏi cuộc gọi thoại để ghi âm tin nhắn thoại.';

  @override
  String get voiceMessageRecordingFailed => 'Ghi âm không thành công. Thử lại.';

  @override
  String get voiceMessageSendFailed =>
      'Không gửi được tin nhắn thoại. Vui lòng thử lại.';

  @override
  String get voiceMessagePlay => 'Phát';

  @override
  String get voiceMessagePause => 'Tạm dừng';

  @override
  String get voiceMessageSeekForward => 'Tua tới';

  @override
  String get voiceMessageSeekBackward => 'Lùi lại';

  @override
  String get chatAttachmentEditTitle => 'Chỉnh sửa tệp đính kèm';

  @override
  String get chatAttachmentFilenameLabel => 'Tên tệp';

  @override
  String get chatAttachmentDescriptionLabel => 'Mô tả';

  @override
  String get chatAttachmentDescriptionHint => 'Văn bản thay thế tùy chọn';

  @override
  String get chatAttachmentSpoilerLabel => 'Đánh dấu là spoiler';

  @override
  String get chatAttachmentRemove => 'Xóa tệp đính kèm';

  @override
  String get chatAttachmentDownload => 'Tải xuống';

  @override
  String get chatAttachmentDownloadedToast => 'Đã lưu vào ảnh';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Không thể tải xuống tệp đính kèm';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName cần quyền truy cập vào thư viện ảnh của bạn để lưu tệp đính kèm này.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Tệp đính kèm đã hết hạn';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mở rộng ($count dòng)',
      one: 'Mở rộng ($count dòng)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thu gọn ($count dòng)',
      one: 'Thu gọn ($count dòng)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mở rộng ($count hàng)',
      one: 'Mở rộng ($count hàng)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thu gọn ($count hàng)',
      one: 'Thu gọn ($count hàng)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (còn $count dòng)',
      one: '... (còn $count dòng)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (còn lại $count hàng)',
      one: '... (còn lại $count hàng)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Xem toàn bộ tệp';

  @override
  String get chatTextualPreviewChangeLanguage => 'Đổi ngôn ngữ';

  @override
  String get chatTextualPreviewSearchLanguage => 'Tìm ngôn ngữ…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Tô sáng cú pháp';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Không tìm thấy kết quả nào';

  @override
  String get chatTextualPreviewMoreOptions => 'Tùy chọn khác';

  @override
  String get chatTextualPreviewWrapText => 'Ngắt dòng';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Tệp quá lớn để xem trước nội tuyến (giới hạn $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Không thể tải bản xem trước.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Văn bản thuần túy';

  @override
  String get chatTextualPreviewCopy => 'Sao chép';

  @override
  String get chatAttachmentSourceGallery => 'Thư viện ảnh';

  @override
  String get chatAttachmentSourceCamera => 'Máy ảnh';

  @override
  String get chatAttachmentSourceBrowse => 'Duyệt tệp';

  @override
  String get chatAttachmentSpoiler => 'Nội dung ẩn';

  @override
  String get chatMediaSpoilerOverlayLabel => 'NỘI DUNG ẨN';

  @override
  String get chatMediaSpoilerRevealLabel => 'Hiện nội dung ẩn';

  @override
  String get matureMediaRevealButton => 'Hiện';

  @override
  String get matureMediaRevealLabel => 'Hiện phương tiện nhạy cảm';

  @override
  String get matureMediaAppLockedLabel =>
      'Phương tiện nhạy cảm bị ẩn trên iPhone và iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Phương tiện nhạy cảm bị ẩn đối với tài khoản của bạn.';

  @override
  String get matureContentTitle => 'Nội dung người lớn';

  @override
  String get matureCommunityTitle => 'Cộng đồng nội dung người lớn';

  @override
  String get matureCategoryTitle => 'Danh mục nội dung người lớn';

  @override
  String get matureChannelTitle => 'Kênh nội dung người lớn';

  @override
  String get communityContentWarningTitle => 'Cảnh báo nội dung cộng đồng';

  @override
  String get categoryContentWarningTitle => 'Cảnh báo nội dung danh mục';

  @override
  String get channelContentWarningTitle => 'Cảnh báo nội dung kênh';

  @override
  String get defaultContentWarningBody => 'Phần này có chứa nội dung nhạy cảm.';

  @override
  String get matureCommunityBody =>
      'Cộng đồng này được đánh dấu là có nội dung người lớn và có thể chứa nội dung không phù hợp với một số người dùng.';

  @override
  String get matureCategoryBody =>
      'Danh mục này được đánh dấu là có nội dung người lớn và có thể chứa nội dung không phù hợp với một số người dùng.';

  @override
  String get matureChannelBody =>
      'Kênh này được đánh dấu là có nội dung người lớn và có thể chứa nội dung không phù hợp với một số người dùng.';

  @override
  String get matureVoiceChannelBody =>
      'Kênh thoại này được đánh dấu là nội dung người lớn và có thể chứa nội dung không phù hợp với một số người dùng.';

  @override
  String get matureLinkChannelBody =>
      'Kênh liên kết này được đánh dấu là có nội dung người lớn và có thể mở ra nội dung không phù hợp với một số người dùng.';

  @override
  String get matureCommunityUnavailableBody =>
      'Cộng đồng có nội dung người lớn này không khả dụng với tài khoản của bạn.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Danh mục có nội dung người lớn này không khả dụng với tài khoản của bạn.';

  @override
  String get matureChannelUnavailableBody =>
      'Kênh có nội dung người lớn này không khả dụng với tài khoản của bạn.';

  @override
  String get matureContentAppLockedBody =>
      'Nội dung 18+ đang tắt trên iPhone và iPad. Để xem các cộng đồng và kênh được đánh dấu 18+ tại đây, hãy mở Fluxer trên web hoặc trên máy tính, vào \"Quyền riêng tư\" trong phần cài đặt và bật \"Cho phép nội dung 18+ trên iPhone và iPad\".';

  @override
  String get matureMessageHiddenPreview => 'Tin nhắn trong kênh 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer không khả dụng cho tài khoản này';

  @override
  String get ageRangeUnderMinimumBody =>
      'Khoảng độ tuổi mà Apple Account của bạn chia sẻ là dưới 13 tuổi. Fluxer chỉ dành cho người từ 13 tuổi trở lên.';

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
  String get matureContentProceedButton => 'Tiếp tục';

  @override
  String get matureContentUnderstandButton => 'Tôi đã hiểu';

  @override
  String get matureContentOpenLinkButton => 'Mở liên kết';

  @override
  String get sensitiveContentFriendDmLabel => 'Tin nhắn trực tiếp từ bạn bè';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Tin nhắn trực tiếp từ người khác';

  @override
  String get sensitiveContentGuildLabel => 'Tin nhắn trong kênh cộng đồng';

  @override
  String get sensitiveContentFilterShow => 'Hiển thị';

  @override
  String get sensitiveContentFilterBlur => 'Làm mờ';

  @override
  String get sensitiveContentFilterBlock => 'Chặn';

  @override
  String get sensitiveContentResetButton => 'Đặt lại';

  @override
  String get sensitiveContentSaveButton => 'Lưu';

  @override
  String get sensitiveContentAppLockedHint =>
      'Để chọn \"Hiển thị\" tại đây, hãy mở Fluxer trên web hoặc trên máy tính, vào \"Quyền riêng tư\" trong phần cài đặt và bật \"Cho phép nội dung 18+ trên iPhone và iPad\".';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tệp',
      one: '1 tệp',
    );
    return 'Đang tải lên $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Hết hạn vào $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Hết hạn từ $start đến $end';
  }

  @override
  String get connectionsTitle => 'Kết nối';

  @override
  String connectionsDescription(String productName) {
    return 'Liên kết các tài khoản và miền bên ngoài với hồ sơ $productName của bạn. Các kết nối đã xác minh sẽ hiển thị trên hồ sơ của bạn để người khác xem.';
  }

  @override
  String get connectionsEmptyTitle => 'Chưa có kết nối nào';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Liên kết tài khoản Bluesky của bạn hoặc xác minh quyền sở hữu tên miền để hiển thị chúng trên hồ sơ của bạn.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Xác minh quyền sở hữu tên miền để hiển thị trên hồ sơ của bạn.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Tên miền';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Thêm kết nối Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Thêm kết nối tên miền';

  @override
  String get connectionEdit => 'Chỉnh sửa';

  @override
  String get connectionRemove => 'Xóa';

  @override
  String get connectionVerifiedLabel => 'Kết nối này đã được xác minh.';

  @override
  String get connectionUnverifiedLabel => 'Kết nối này chưa được xác minh.';

  @override
  String get connectionAddTitle => 'Thêm kết nối';

  @override
  String get connectionTypeLabel => 'Loại kết nối';

  @override
  String get connectionHandleLabel => 'Tên người dùng';

  @override
  String get connectionDomainLabel => 'Tên miền';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Bạn đã có kết nối này rồi.';

  @override
  String get connectionConnectBluesky => 'Kết nối với Bluesky';

  @override
  String get connectionContinue => 'Tiếp tục';

  @override
  String get connectionVerifyTitle => 'Xác minh kết nối';

  @override
  String get connectionVerifyInstructions =>
      'Sử dụng bản ghi bên dưới để chứng minh quyền sở hữu tên miền.';

  @override
  String get connectionDnsRecordTitle => 'Bản ghi DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Giá trị';

  @override
  String get connectionCopyHost => 'Sao chép host';

  @override
  String get connectionCopyValue => 'Sao chép giá trị';

  @override
  String get connectionCopied => 'Đã sao chép!';

  @override
  String get connectionTokenFileTitle => 'Cung cấp tệp token';

  @override
  String get connectionTokenFileDescription =>
      'Tải xuống **fluxer-verification** và đặt nó vào thư mục **.well-known** của bạn để chúng tôi có thể xác thực miền.';

  @override
  String get connectionTokenFileDownload => 'Tải xuống fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Tệp này chứa mã thông báo xác minh mà chúng tôi sẽ lấy từ **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Lưu fluxer-verification';

  @override
  String get connectionVerifyButton => 'Xác minh';

  @override
  String get connectionBack => 'Quay lại';

  @override
  String get connectionEditTitle => 'Chỉnh sửa kết nối';

  @override
  String get connectionEditDescription =>
      'Chọn người có thể xem kết nối này trên hồ sơ của bạn.';

  @override
  String get connectionVisibilityEveryone => 'Mọi người';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Cho phép mọi người xem kết nối này trên hồ sơ của bạn';

  @override
  String get connectionVisibilityFriends => 'Bạn bè';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Cho phép bạn bè xem kết nối này';

  @override
  String get connectionVisibilityCommunityMembers => 'Thành viên cộng đồng';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Cho phép thành viên từ các cộng đồng bạn tham gia xem kết nối này';

  @override
  String get connectionRemoveTitle => 'Xóa kết nối';

  @override
  String get connectionRemoveDescription =>
      'Bạn có chắc chắn muốn xóa kết nối này không? Hành động này không thể hoàn tác.';

  @override
  String get connectionRemoveConfirm => 'Xóa';

  @override
  String get connectionsLoadError => 'Không tải được danh sách kết nối';

  @override
  String get connectionsReorderError => 'Không thể cập nhật thứ tự';

  @override
  String get connectionInitiateFailed => 'Không thể bắt đầu xác minh. Thử lại.';

  @override
  String get connectionVerifyFailed =>
      'Không thể xác minh. Hãy kiểm tra bản ghi DNS của bạn và thử lại.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Không thể bắt đầu ủy quyền Bluesky.';

  @override
  String get connectionUpdateFailed => 'Không thể cập nhật kết nối';

  @override
  String get connectionRemoveFailed => 'Không thể xóa kết nối';

  @override
  String get connectionTokenSavedToast => 'Đã lưu fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Không thể lưu tệp';

  @override
  String get connectionEnterHandle => 'Nhập một tên người dùng Bluesky.';

  @override
  String get connectionEnterDomain => 'Nhập một tên miền.';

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
  String get lookAndFeelThemeSectionTitle => 'Giao diện';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Chọn giao diện hệ thống, tối, than hoặc sáng.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Dải tương phản động cao';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kiểm soát cách hiển thị hình ảnh HDR trên màn hình có hỗ trợ HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Dải tương phản động đầy đủ';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Hiển thị ảnh HDR với độ sáng và dải màu đầy đủ.';

  @override
  String get lookAndFeelHdrStandardName => 'Dải tiêu chuẩn';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Ánh xạ tông màu ảnh HDR về dải tiêu chuẩn, giảm độ sáng tối đa.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Chế độ hiển thị dải tương phản động cao';

  @override
  String get lookAndFeelThemeDark => 'Giao diện tối';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Giao diện tối (cũ)';

  @override
  String get lookAndFeelThemeCoal => 'Giao diện Than';

  @override
  String get lookAndFeelThemeLight => 'Giao diện sáng';

  @override
  String get lookAndFeelThemeSystem => 'Giao diện hệ thống';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Đồng bộ giao diện trên các thiết bị';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Khi bật, thay đổi giao diện sẽ đồng bộ hóa tới tất cả thiết bị của bạn. Khi tắt, thiết bị này sẽ sử dụng cài đặt giao diện riêng.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Chủ đề hệ thống tự động tắt đồng bộ hóa để theo dõi tùy chọn của hệ thống trên thiết bị này.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Không thể đồng bộ giao diện với tài khoản của bạn. Vui lòng thử lại.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Màu giao diện';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Tùy chỉnh từng màu giao diện cho thiết bị này.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Đang chỉnh sửa $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Đồng bộ với Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Dùng màu từ Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Khi bật, các thay đổi màu từ Theme Studio trên máy tính sẽ áp dụng trên thiết bị này. Khi tắt, thiết bị này giữ màu riêng.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Gửi thay đổi màu tới Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Khi bật, các màu bạn thay đổi ở đây sẽ đồng bộ tới Theme Studio trên các thiết bị khác của bạn. Khi tắt, Theme Studio trên máy tính giữ màu riêng.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Các thay đổi màu từ Theme Studio trên máy tính sẽ không áp dụng trên thiết bị này.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Màu thiết yếu';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Nếu bạn đã đặt hình nền trò chuyện, bạn sẽ không thấy màu này.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Đặt lại tất cả màu cho $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Đặt lại màu giao diện?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Thao tác này sẽ xóa các màu tùy chỉnh của bạn cho $mode trên thiết bị này.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Thương hiệu & nút';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Trò chuyện & tin nhắn';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Thanh bên & điều hướng';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Văn bản';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Tiêu đề';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Trạng thái';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Nội dung nhúng & lượt nhắc';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Màu nhấn & cảnh báo';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Bề mặt & điều khiển';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Tỷ lệ cỡ chữ trò chuyện';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Điều chỉnh cỡ chữ trong cuộc trò chuyện.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Cỡ chữ trò chuyện';

  @override
  String get lookAndFeelAppZoomTitle => 'Mức thu phóng ứng dụng';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Điều chỉnh mức thu phóng của ứng dụng.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Hình nền trò chuyện';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Chọn hình nền cho cuộc trò chuyện. Hình nền này sẽ được lưu trên thiết bị này.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Cài đặt này chỉ có trên thiết bị này';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Hình nền trò chuyện chỉ được lưu trên thiết bị này và không đồng bộ hóa với các thiết bị khác.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Mặc định';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Ảnh tùy chỉnh';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Bầu trời sao';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Màu $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Dải màu $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Làm mờ hình nền';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Không thể đặt ảnh đó làm hình nền của bạn.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Tin nhắn';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Chọn cách tin nhắn hiển thị trong các kênh trò chuyện.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Khoảng cách giữa các nhóm tin nhắn';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Chế độ hiển thị tin nhắn';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Thoải mái';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Bố cục rộng rãi với các tin nhắn được phân tách rõ ràng.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Dày đặc';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Hiển thị tối đa số tin nhắn với khoảng cách tối thiểu.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Ẩn ảnh đại diện người dùng';

  @override
  String get lookAndFeelInterfaceTitle => 'Giao diện';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Tùy chỉnh giao diện và hành vi ứng dụng.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Hiển thị trạng thái đang nhập trong danh sách kênh';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Chọn cách hiển thị chỉ báo đang gõ trong danh sách kênh khi ai đó đang gõ trong kênh.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Chỉ báo đang nhập + ảnh đại diện';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Hiển thị trạng thái đang nhập tin nhắn với ảnh đại diện trong danh sách kênh';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Chỉ hiện chỉ báo đang nhập';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Chỉ hiển thị trạng thái đang nhập, không hiển thị ảnh đại diện';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Đã ẩn';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Không hiển thị trạng thái đang nhập trong danh sách kênh';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Hiển thị trạng thái đang gõ trên kênh đã chọn';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Khi tắt (mặc định), chỉ báo đang gõ sẽ không hiển thị trên kênh bạn đang xem.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'chung';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Gợi ý bàn phím';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Kiểm soát việc các gợi ý phím tắt có xuất hiện trong chú giải công cụ hay không.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Ẩn gợi ý bàn phím trong chú giải công cụ';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Khi bật, các huy hiệu phím tắt sẽ bị ẩn trong các cửa sổ bật lên gợi ý.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Thanh bên máy chủ';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Tùy chỉnh cách thanh bên máy chủ hiển thị tin nhắn trực tiếp.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cộng đồng hiện không khả dụng do trục trặc bộ tụ flux.',
      one: '1 cộng đồng hiện không khả dụng do trục trặc bộ tụ flux.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Cộng đồng tạm thời không khả dụng';

  @override
  String get guildUnavailableDescription =>
      'Đã xảy ra lỗi. Chúng tôi đang khắc phục.';

  @override
  String get guildNotFoundTitle => 'Đây không phải cộng đồng bạn tìm kiếm.';

  @override
  String get guildNotFoundDescription =>
      'Cộng đồng bạn tìm kiếm có thể đã bị xóa hoặc bạn không có quyền truy cập.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Hiện tại, $communityName chỉ dành cho nhân viên của $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tạm thời không khả dụng';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Thu gọn DM vào thư mục';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Khi bật, các DM chưa đọc trong thanh bên máy chủ sẽ được thu gọn thành một thư mục trên nút $productName. Nhấp vào nút $productName khi ở trang DM để mở rộng hoặc thu gọn thư mục.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Mở cộng đồng ở kênh bạn xem gần nhất';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Nhấn vào một cộng đồng sẽ đưa bạn trực tiếp đến kênh bạn xem gần nhất ở đó. Vuốt sang phải để xem danh sách kênh.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Danh sách kênh';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kiểm soát cách hiển thị chỉ báo chưa đọc cho kênh đã tắt tiếng trong danh sách kênh.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Hiển thị chỉ báo chưa đọc trên các kênh đã tắt tiếng';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Khi bật, các kênh đã tắt tiếng sẽ hiển thị chỉ báo chưa đọc mờ ở bên trái. Lượt nhắc vẫn xuất hiện bất kể cài đặt này.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Đang hoạt động';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Kiểm soát cách Hiển thị Trực tuyến xuất hiện trong ứng dụng.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Hiển thị trạng thái hoạt động trên màn hình chính';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Hiển thị trạng thái hoạt động trên màn hình chính để xem bạn bè đang trong cuộc gọi thoại. Bạn sẽ thấy bản xem trước, ngữ cảnh kênh, những người đã có mặt và cách nhanh chóng để tham gia.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Kiểm soát khả năng hiển thị của mục yêu thích trên toàn bộ ứng dụng.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Khi bật, bạn có thể đánh dấu kênh yêu thích và chúng sẽ xuất hiện trong mục Yêu thích. Khi tắt, tất cả các yếu tố giao diện người dùng liên quan đến yêu thích (nút, mục menu) sẽ bị ẩn. Các mục yêu thích hiện có của bạn sẽ được giữ nguyên.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Ghim các kênh từ đầu cuộc trò chuyện để giữ chúng ở đây.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Không gian riêng của bạn để truy cập nhanh vào các kênh, tin nhắn trực tiếp và nhóm yêu thích. Nhấn vào biểu tượng ngôi sao trên bất kỳ kênh nào để thêm vào đây.';

  @override
  String get favoritesWelcomeTip =>
      'Không phù hợp với bạn? Tắt bất cứ lúc nào.';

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
  String get favoritesCreateCategory => 'Tạo danh mục';

  @override
  String get favoritesCategoryNameLabel => 'Tên danh mục';

  @override
  String get favoritesHideMutedChannels => 'Ẩn các kênh đã tắt tiếng';

  @override
  String get favoritesShowMutedChannels => 'Hiện các kênh đã tắt tiếng';

  @override
  String get favoritesSetNickname => 'Đặt biệt danh';

  @override
  String get favoritesNicknameLabel => 'Biệt danh';

  @override
  String get favoritesSaveNickname => 'Lưu biệt danh';

  @override
  String get favoritesMoveToCategory => 'Di chuyển đến danh mục';

  @override
  String get favoritesUncategorized => 'Chưa phân loại';

  @override
  String get favoritesOtherCategory => 'Khác';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Thao tác này sẽ ẩn tất cả các yếu tố giao diện người dùng liên quan đến mục yêu thích, bao gồm nút và mục menu. Các mục yêu thích hiện có của bạn sẽ được giữ nguyên và có thể được bật lại bất kỳ lúc nào từ Cài đặt > Nâng cao > Giao diện.';

  @override
  String get favoritesDirectMessageSubtitle => 'Tin nhắn trực tiếp';

  @override
  String get messagesMediaDisplayGroupTitle => 'Hiển thị';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Kiểm soát cách tin nhắn, phương tiện và nội dung khác được hiển thị.';

  @override
  String get messagesMediaMediaGroupTitle => 'Phương tiện';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Tùy chỉnh tùy chọn kích thước phương tiện và các nút.';

  @override
  String get messagesMediaInputGroupTitle => 'Nhập liệu';

  @override
  String get messagesMediaInputGroupDescription =>
      'Tùy chỉnh cài đặt nhập tin nhắn.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Thanh bên';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Tùy chỉnh cách hiển thị thanh bên cộng đồng.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Ẩn các kênh đã tắt tiếng theo mặc định';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Tự động ẩn các kênh đã tắt tiếng trong thanh bên khi bạn tham gia cộng đồng mới';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Ẩn các kênh đã tắt tiếng theo mặc định?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Các cộng đồng mới bạn tham gia sẽ tự động ẩn những kênh đã tắt thông báo. Bạn có muốn áp dụng cài đặt này cho tất cả các cộng đồng hiện có của mình không?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Ngừng ẩn các kênh đã tắt tiếng theo mặc định?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Các cộng đồng mới bạn tham gia sẽ không còn tự động ẩn kênh đã tắt thông báo. Bạn có muốn hiển thị các kênh đã tắt thông báo trong tất cả các cộng đồng hiện có của mình không?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Áp dụng cho tất cả cộng đồng';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Hiển thị trong tất cả cộng đồng';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Chỉ cộng đồng mới';

  @override
  String get messagesMediaDisplaySectionTitle => 'Hiển thị phương tiện';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Kiểm soát cách hình ảnh, video và các phương tiện khác được hiển thị. Tất cả phương tiện sẽ được thay đổi kích thước và chuyển đổi. Các tệp cực lớn không thể nén thành bản xem trước sẽ không được nhúng bất kể cài đặt này.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Khi đăng dưới dạng liên kết vào cuộc trò chuyện';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Khi tải trực tiếp lên $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Xem trước liên kết';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Kiểm soát cách xem trước các liên kết trang web trong cuộc trò chuyện';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Hiển thị nội dung nhúng và xem trước liên kết web';

  @override
  String get messagesMediaReactionsSectionTitle => 'Cảm xúc';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Cài đặt biểu tượng cảm xúc để phản hồi tin nhắn';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Hiển thị cảm xúc trên tin nhắn';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Nội dung ẩn';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Kiểm soát cách hiển thị nội dung ẩn';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Hiển thị nội dung ẩn';

  @override
  String get messagesMediaSpoilersOnClickName => 'Khi nhấp';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Hiện nội dung ẩn khi nhấp';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Trong các kênh tôi kiểm duyệt';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Luôn hiển thị nội dung ẩn trong các kênh mà bạn có quyền \"Quản lý tin nhắn\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Luôn luôn';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Luôn hiển thị nội dung spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Tùy chọn kích thước phương tiện';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Tùy chỉnh kích thước hiển thị tối đa cho phương tiện nhúng và đính kèm. Kích thước nhỏ hơn sẽ chiếm ít không gian màn hình hơn, trong khi kích thước lớn hơn sẽ hiển thị nhiều chi tiết hơn.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Phương tiện từ liên kết (nhúng)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Tệp đính kèm đã tải lên';

  @override
  String get messagesMediaSizeCompactName => 'Nhỏ gọn (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Kích thước phương tiện nhỏ hơn';

  @override
  String get messagesMediaSizeComfortableName => 'Thoải mái (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Kích thước phương tiện lớn hơn với nhiều chi tiết hơn';

  @override
  String get messagesMediaGifsSectionTitle => 'Cài đặt GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Kiểm soát cách GIF được chèn vào cuộc trò chuyện';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Tự động gửi ảnh GIF khi được chọn';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Tải lên từ máy ảnh';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Chọn xem ảnh và video chụp bằng camera trong ứng dụng có được lưu trên thiết bị của bạn không';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Lưu vào thiết bị';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Tự động hoàn thành biểu thức (tự động hoàn thành dấu hai chấm)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Kiểm soát những gì xuất hiện trong gợi ý biểu thức khi bạn gõ dấu hai chấm. Tùy chỉnh các gợi ý hiển thị để phù hợp với sở thích của bạn.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Hiển thị biểu tượng cảm xúc mặc định trong gợi ý biểu cảm';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Hiển thị biểu tượng cảm xúc tùy chỉnh trong tự động hoàn tất biểu cảm';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Hiển thị nhãn dán trong gợi ý biểu cảm';

  @override
  String get accessibilitySaturationTitle => 'Độ bão hòa';

  @override
  String get accessibilityVisualGroupTitle => 'Hiển thị';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Luôn gạch chân liên kết';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Hiển thị văn bản thay thế trên hình ảnh';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Hiển thị văn bản thay thế bên dưới hình ảnh khi có sẵn.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Làm mờ văn bản gạch ngang';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Xem trước tin nhắn DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Chế độ xem trước tin nhắn DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tất cả tin nhắn';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Hiển thị bản xem trước cho tất cả tin nhắn trực tiếp';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Chỉ tin nhắn trực tiếp chưa đọc';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Chỉ hiện bản xem trước tin nhắn cho các tin nhắn trực tiếp chưa đọc';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Không';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Không hiển thị bản xem trước tin nhắn trong danh sách tin nhắn trực tiếp';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Trình đọc màn hình';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Kiểm soát cách $productName hoạt động với trình đọc màn hình.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Thông báo tin nhắn mới';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Cho phép trình đọc màn hình thông báo tin nhắn mới khi chúng đến trong kênh đang mở. Âm thanh thông báo không bị ảnh hưởng.';

  @override
  String get accessibilityTtsGroupTitle => 'Chuyển văn bản thành giọng nói';

  @override
  String get accessibilityTtsGroupDescription =>
      'Chọn tốc độ cho văn bản được đọc to.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Tốc độ phát giọng nói';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Phát thử';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Dừng phát thử';

  @override
  String get accessibilityPreviewButtonLabel => 'Nút xem trước';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Đây là cách các liên kết xuất hiện: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Xem trước người dùng';

  @override
  String get accessibilityKeyboardGroupTitle => 'Bàn phím';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Hiển thị vòng lấy nét trên vùng nhập văn bản trò chuyện';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Phím Escape thoát chế độ bàn phím';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Hiện phím tắt menu ngữ cảnh';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Xác nhận trước khi bắt đầu cuộc gọi';

  @override
  String get accessibilityAnimationGroupTitle => 'Hoạt ảnh';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Đã bật chế độ giảm chuyển động nên các ảnh động nội dung bị tạm dừng theo mặc định. Bạn vẫn có thể bật lại bất kỳ ảnh động nào để tiếp tục phát.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Phát biểu tượng cảm xúc động';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'Tự động phát ảnh GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Tự động phát ảnh GIF khi cửa sổ $productName đang hoạt động';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Đang phát dù đã giảm chuyển động.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Đã tạm dừng do giảm chuyển động. Bật để tiếp tục phát biểu tượng cảm xúc động.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Đã tạm dừng do giảm chuyển động. Bật để tiếp tục phát ảnh GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Ảnh động nhãn dán';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Tùy chọn ảnh động nhãn dán';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Luôn phát ảnh động';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Nhãn dán sẽ luôn chuyển động';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Phát ảnh động khi tương tác';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Nhãn dán sẽ phát ảnh động khi bạn nhấn vào';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Nhãn dán sẽ phát ảnh động khi bạn di chuột hoặc tương tác với chúng';

  @override
  String get accessibilityStickerNeverAnimateName =>
      'Không bao giờ phát ảnh động';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Nhãn dán sẽ không bao giờ phát ảnh động';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Luôn phát ảnh động dù đã bật giảm chuyển động.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Chế độ giảm chuyển động giới hạn nhãn dán chỉ hiển thị ảnh động khi có tương tác. Chọn luôn hiển thị ảnh động để ghi đè.';

  @override
  String get accessibilityMotionGroupTitle => 'Chuyển động';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Đồng bộ cài đặt giảm chuyển động với hệ thống';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Sử dụng tùy chọn giảm chuyển động của hệ thống trên thiết bị này hoặc tùy chỉnh bên dưới.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Giảm chuyển động';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Tắt hiệu ứng động và chuyển tiếp. Hiện do cài đặt hệ thống của bạn kiểm soát.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Tắt hiệu ứng động và chuyển tiếp trong ứng dụng.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Biểu tượng cảm xúc động, ảnh GIF và nhãn dán vẫn nằm trong tầm kiểm soát của bạn trong tab Hoạt ảnh.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Bắt đầu cuộc gọi?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Bạn có chắc chắn muốn bắt đầu cuộc gọi này không?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Bắt đầu cuộc gọi';

  @override
  String get accessibilityTtsSampleDescription =>
      'Nghe thử câu mẫu với tốc độ đã chọn.';

  @override
  String get accessibilityTtsSampleText =>
      'Bác sĩ, tôi đến từ tương lai. Tôi đến đây bằng cỗ máy thời gian do chính bác sĩ phát minh. Giờ thì tôi cần bác sĩ giúp để quay về năm 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Tính năng tổng hợp giọng nói không khả dụng trên thiết bị này.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Phát giọng nói không thành công. Hãy thử lại hoặc kiểm tra xem đầu ra âm thanh có hoạt động không.';

  @override
  String get ttsSubstitutionUnknownUser => 'người dùng không xác định';

  @override
  String get ttsSubstitutionUnknownRole => 'vai trò không xác định';

  @override
  String get ttsSubstitutionUnknownChannel => 'kênh không xác định';

  @override
  String get ttsSubstitutionCodeBlock => 'khối mã';

  @override
  String get ttsSubstitutionSpoiler => 'nội dung ẩn';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'biểu tượng cảm xúc $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'lệnh $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName đã nói: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Trả lời $replyAuthorName, $authorName nói: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'đã gửi một nhãn dán';

  @override
  String get ttsSentAttachment => 'đã gửi một tệp đính kèm';

  @override
  String ttsSentAttachments(int count) {
    return 'đã gửi $count tệp đính kèm';
  }

  @override
  String get ttsSentEmbed => 'đã gửi một nhúng';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author đã gửi $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Đã gửi một tệp đính kèm';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username đã ghim một tin nhắn vào kênh này.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username đã thêm $userName vào nhóm.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username đã thêm một người vào nhóm.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username đã rời nhóm.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username đã xóa $userName khỏi nhóm.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username đã xóa một người khỏi nhóm.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username đã đổi tên kênh thành $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username đã đổi tên kênh.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username đã thay đổi biểu tượng kênh.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username đã bắt đầu một cuộc gọi.';
  }

  @override
  String get systemCallJoinTheCall => 'Tham gia cuộc gọi';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username đã bắt đầu một cuộc gọi kéo dài $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Bạn đã bỏ lỡ cuộc gọi từ $username kéo dài $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Bạn đã bỏ lỡ cuộc gọi từ $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'vài giây';

  @override
  String get systemCallDurationMinute => 'một phút';

  @override
  String get systemCallDurationOneYear => '1 năm';

  @override
  String get systemCallDurationOneMonth => '1 tháng';

  @override
  String get systemCallDurationOneWeek => '1 tuần';

  @override
  String get systemCallDurationOneDay => '1 ngày';

  @override
  String get systemCallDurationOneHour => '1 giờ';

  @override
  String systemCallDurationYears(int count) {
    return '$count năm';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count tháng';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count tuần';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count ngày';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count giờ';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count phút';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Cập nhật $productName để xem tin nhắn này.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Xác nhận kết nối thoại';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bạn đã kết nối với kênh thoại này từ $count thiết bị khác. Bạn muốn làm gì?',
      one:
          'Bạn đã kết nối với kênh thoại này từ 1 thiết bị khác. Bạn muốn làm gì?',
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
  String get voiceConnectionConfirmSwitch => 'Chuyển sang thiết bị này';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Chỉ tham gia (giữ các kết nối khác)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Không làm gì cả, tôi không muốn tham gia';

  @override
  String get voiceJoinFailedTitle => 'Không thể tham gia Giọng nói';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Không thể ngắt kết nối các thiết bị khác của bạn. Vui lòng thử lại sau.';

  @override
  String get voiceChannelJoin => 'Tham gia kênh thoại';

  @override
  String get voiceCallJoin => 'Tham gia cuộc gọi';

  @override
  String get voiceChannelJoinConnect => 'Kết nối với kênh thoại';

  @override
  String get voiceChannelNoConnectPermission =>
      'Bạn không có quyền tham gia kênh thoại này';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Micrô, camera và nội dung chia sẻ màn hình được mã hóa đầu cuối.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Micrô, camera và nội dung chia sẻ màn hình được mã hóa đầu cuối.';

  @override
  String get voiceChannelE2eeBroken =>
      'Không có mã hóa đầu cuối vì có người tham gia không được hỗ trợ trong kênh thoại này.';

  @override
  String get voiceCallE2eeBroken =>
      'Không có mã hóa đầu cuối vì một người tham gia không được hỗ trợ đang ở trong cuộc gọi này.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Bạn cần cập nhật ứng dụng này trước khi tham gia cuộc gọi được mã hóa.';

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
      'Không thể bật micrô của bạn. Bạn vẫn đang trong cuộc gọi.';

  @override
  String get voiceChannelStatusConnecting => 'Đang kết nối…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Thiết bị di động';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Thiết bị máy tính';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Đã tắt tiếng bởi cộng đồng';

  @override
  String get voiceParticipantTooltipMuted => 'Đã tắt tiếng';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Cộng đồng đã tắt tiếng';

  @override
  String get voiceParticipantTooltipDeafened => 'Đã tắt tiếng nghe';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Kết nối: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người tham gia',
      one: '1 người tham gia',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Rời đi';

  @override
  String get voiceControlMute => 'Tắt tiếng';

  @override
  String get voiceControlUnmute => 'Bật tiếng';

  @override
  String get voiceControlDeafen => 'Tắt tiếng nghe';

  @override
  String get voiceControlUndeafen => 'Bật tiếng nghe';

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
  String get voiceControlFlipCamera => 'Chuyển camera';

  @override
  String get voiceControlScreenShare => 'Chia sẻ màn hình';

  @override
  String get voiceScreenShareNotificationText =>
      'Đang chia sẻ màn hình của bạn.';

  @override
  String get voiceControlDisconnect => 'Ngắt kết nối';

  @override
  String get voiceInChat => 'Trong trò chuyện thoại';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Kết nối thất bại';

  @override
  String get voiceConnectionRetry => 'Thử lại';

  @override
  String get voiceConnectionDismiss => 'Bỏ qua';

  @override
  String get voiceCallControlsSheetLabel => 'Điều khiển cuộc gọi thoại';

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
  String get voiceConnectionDisconnected => 'Đã ngắt kết nối';

  @override
  String voicePingMs(int currentLatency) {
    return 'Độ trễ: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => 'Đang đo độ trễ...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Chuyển đến $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Thay đổi kích thước thanh bên';

  @override
  String get voiceConnectionTitle => 'Kết nối thoại';

  @override
  String get voiceConnectionAdvancedStats => 'Nâng cao';

  @override
  String get voiceShowCallAvatars => 'Hiện ảnh đại diện cuộc gọi';

  @override
  String get voiceShowConnectionId => 'Hiện ID kết nối';

  @override
  String get voiceAudioProcessing => 'Xử lý âm thanh';

  @override
  String get voiceConnectionSessionSection => 'Phiên';

  @override
  String get voiceConnectionDurationLabel => 'Thời lượng';

  @override
  String get voiceConnectionParticipantsLabel => 'Người tham gia';

  @override
  String get voiceConnectionNetworkSection => 'Mạng';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Độ trễ biến động';

  @override
  String get voiceConnectionSendLabel => 'Gửi';

  @override
  String get voiceConnectionReceiveLabel => 'Nhận';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes phút $seconds giây';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency mili giây';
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
  String get userAreaMuteMicrophone => 'Tắt micrô';

  @override
  String get userAreaUnmuteMicrophone => 'Bật tiếng micrô';

  @override
  String get userAreaUserSettings => 'Cài đặt người dùng';

  @override
  String get voiceParticipantMenuViewProfile => 'Xem hồ sơ';

  @override
  String get voiceParticipantMenuReport => 'Báo cáo';

  @override
  String get voiceParticipantMenuFocus => 'Tập trung vào người này';

  @override
  String get voiceParticipantMenuUnfocus => 'Bỏ tập trung';

  @override
  String get voiceParticipantMenuCommunityMute => 'Tắt tiếng trong cộng đồng';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Tắt tiếng nghe trong cộng đồng';

  @override
  String get voiceParticipantMenuUserVolume => 'Âm lượng người dùng';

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
  String get voiceParticipantMenuStreamVolume => 'Âm lượng luồng phát';

  @override
  String get voiceParticipantMenuStopStreaming => 'Dừng chia sẻ màn hình';

  @override
  String get voiceControlChat => 'Trò chuyện';

  @override
  String get voiceCallViewModeLabel => 'Xem';

  @override
  String get voiceCallViewModeGrid => 'Lưới';

  @override
  String get voiceCallViewModeFocus => 'Tiêu điểm';

  @override
  String get voicePanelSettingsSectionTitle => 'Cài đặt thoại';

  @override
  String get voicePanelUseEarpieceLabel => 'Dùng tai nghe';

  @override
  String get voiceOutputRouteSpeaker => 'Loa';

  @override
  String get voiceOutputRouteEarpiece => 'Tai nghe';

  @override
  String get voiceOutputRouteHeadset => 'Tai nghe';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Đổi đầu ra âm thanh';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Chỉ hiển thị video';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Chỉ hiển thị những người tham gia đang bật camera.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Hiện camera của tôi';

  @override
  String get voicePrioritizeSpeakersLabel => 'Ưu tiên người nói';

  @override
  String get voiceTextChatShow => 'Hiện trò chuyện';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn chưa đọc',
      one: '$count tin nhắn chưa đọc',
    );
    return 'Hiện trò chuyện có $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Cần có quyền truy cập camera để sử dụng video.';

  @override
  String get voiceMicPermissionRequired =>
      'Cho phép truy cập micrô để bật tiếng trong cuộc gọi này.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Không thể bắt đầu chia sẻ màn hình. Vui lòng thử lại.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Quyền chia sẻ màn hình đã bị từ chối.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Chia sẻ màn hình không khả dụng trên thiết bị này.';

  @override
  String get voiceWatchStream => 'Xem luồng';

  @override
  String get voiceStopWatching => 'Dừng xem';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Ngừng xem luồng hiện tại';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Toàn màn hình';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Thoát toàn màn hình';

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
    return 'Thu phóng $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Bạn đang phát sóng';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Luồng của bạn đang hoạt động cho những người tham gia.';

  @override
  String get voiceBlockedParticipantVideoHidden => 'Video từ người bạn đã chặn';

  @override
  String get voiceLiveBadge => 'Trực tiếp';

  @override
  String get dmVoiceViewCall => 'Xem cuộc gọi';

  @override
  String get dmVoiceCallFullScreen => 'Toàn màn hình';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Mở cuộc gọi toàn màn hình';

  @override
  String get dmVoiceStripStatusConnecting => 'Đang kết nối…';

  @override
  String get dmVoiceStripStatusInCall => 'Đang trong cuộc gọi';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Cuộc gọi thoại';

  @override
  String get dmVoiceCallBarConnecting => 'Đang kết nối…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Cuộc gọi trực tiếp';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Cuộc gọi nhóm';

  @override
  String get dmVoiceCallBarIssueFallback => 'Sự cố thoại';

  @override
  String get dmVoiceFullscreenTitle => 'Thoại';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Đã kết nối thoại';

  @override
  String get notificationsPageTitle => 'Thông báo';

  @override
  String get notificationsFilterUnreads => 'Chưa đọc';

  @override
  String get notificationsFilterMentions => 'Lượt nhắc đến';

  @override
  String get notificationsBookmarksTooltip => 'Tin nhắn đã lưu';

  @override
  String get notificationsMentionFilterTooltip => 'Lọc lượt nhắc đến';

  @override
  String get notificationsMentionFiltersTitle => 'Bộ lọc đề cập';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Bao gồm các lượt nhắc @everyone và @here';

  @override
  String get notificationsMentionIncludeRoles =>
      'Bao gồm cả lượt đề cập đến vai trò';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Bao gồm tất cả lượt nhắc trong cộng đồng';

  @override
  String get notificationsNoUnreadTitle => 'Không có tin nhắn chưa đọc';

  @override
  String get notificationsNoUnreadBody => 'Bạn đã xem hết tin nhắn mới.';

  @override
  String get notificationsNoMentionsTitle => 'Không có lượt nhắc gần đây';

  @override
  String get notificationsNoMentionsBody =>
      'Tất cả @nhắc đến bạn sẽ xuất hiện tại đây trong 7 ngày.';

  @override
  String get notificationsMentionsEndTitle => 'Bạn đã xem hết';

  @override
  String get notificationsMentionsEndBody =>
      'Bạn đã xem tất cả các đề cập gần đây của mình. Đừng lo, sẽ sớm có thêm đề cập ở đây.';

  @override
  String get notificationsJump => 'Chuyển đến';

  @override
  String get notificationsRemoveMentionTooltip => 'Xóa lượt nhắc đến';

  @override
  String get notificationsViewAllUnread => 'Xem tất cả tin chưa đọc';

  @override
  String get notificationsMarkAsRead => 'Đánh dấu đã đọc';

  @override
  String get notificationsExpand => 'Mở rộng';

  @override
  String get notificationsCollapse => 'Thu gọn';

  @override
  String get notificationsMessageUnavailable =>
      'Tin nhắn này không thể tải được.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author đã nhắc đến bạn trong $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author đã trả lời bạn trong $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author đã nhắc đến bạn:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author đã trả lời bạn:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Gửi trả lời';

  @override
  String get notificationsRecentActivity => 'Hoạt động gần đây';

  @override
  String get notificationsRemoveNotification => 'Xóa thông báo';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Còn lại $remaining ký tự';
  }

  @override
  String get characterCounterTooLong => 'Tin nhắn quá dài';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Tin nhắn có thể dài tối đa $maxLengthString ký tự. Hãy rút ngắn tin nhắn này để gửi.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return 'Còn $remaining ký tự. Nhận $productName để viết tối đa $premiumMaxLength ký tự.';
  }

  @override
  String get chatMessageFailedToSend => 'Không gửi được tin nhắn';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Không gửi được tin nhắn. Nhấn để xem tùy chọn.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Tin nhắn của bạn không thể được gửi. Điều này thường xảy ra vì bạn không chung cộng đồng với người nhận hoặc người nhận chỉ chấp nhận tin nhắn trực tiếp từ bạn bè. Bạn cũng có thể cần điều chỉnh cài đặt quyền riêng tư tin nhắn trực tiếp của mình trong $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Không gửi được tin nhắn. Bạn cần xác nhận tài khoản để gửi tin nhắn trực tiếp.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Không gửi được tin nhắn. Bạn cần xác nhận tài khoản để gửi tin nhắn.';

  @override
  String get chatSendFailureContentBlocked =>
      'Tin nhắn của bạn không thể gửi đi vì đã bị hệ thống an toàn của chúng tôi gắn cờ. Nếu bạn cho rằng đây là lỗi, vui lòng liên hệ bộ phận hỗ trợ.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Tin nhắn của bạn không thể gửi đi vì đã bị hệ thống an toàn của chúng tôi gắn cờ. Nếu bạn cho rằng đây là lỗi, vui lòng liên hệ quản trị viên của máy chủ này.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Tin nhắn của bạn không thể gửi vì chứa biểu tượng cảm xúc hoặc nhãn dán nhạy cảm không được phép trong ngữ cảnh này.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Chỉ bạn mới xem được tin nhắn này.';

  @override
  String get chatClientSystemDismiss => 'Bỏ qua';

  @override
  String get privacyDashboardCommunicationSection => 'Giao tiếp';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Quyền riêng tư của hồ sơ';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Bạn bè & tin nhắn trực tiếp';

  @override
  String get privacyDashboardActivitySharingSection => 'Chia sẻ hoạt động';

  @override
  String get privacyDashboardSensitiveContentSection => 'Nội dung nhạy cảm';

  @override
  String get privacyDashboardDataExportSection => 'Xuất dữ liệu';

  @override
  String get privacyDashboardDataDeletionSection => 'Xóa dữ liệu';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Ai có thể xem hồ sơ đầy đủ của bạn';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Bạn bè và tất cả cộng đồng';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Hồ sơ đầy đủ của bạn hiển thị với bạn bè và bất kỳ ai trong cộng đồng của bạn';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Chỉ bạn bè và cộng đồng nhỏ';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Hồ sơ đầy đủ của bạn hiển thị với bạn bè và thành viên của các cộng đồng có từ 200 thành viên trở xuống';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Chỉ bạn bè';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Hồ sơ đầy đủ của bạn chỉ hiển thị với bạn bè';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Lời mời kết bạn';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Mọi người';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Bạn của bạn bè';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Thành viên cộng đồng';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Tin nhắn trực tiếp';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Cho phép thành viên cộng đồng nhắn tin trực tiếp';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Cho phép bot cộng đồng nhắn tin trực tiếp';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Cuộc gọi đến';

  @override
  String get privacyDashboardAllowedCallers => 'Người gọi được phép';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Chặn tất cả cuộc gọi đến';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Chỉ cho phép bạn bè gọi cho bạn (được khuyến nghị)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Cho phép bạn bè và các nhóm khác bạn chọn';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Cho phép mọi người gọi cho bạn, kể cả người lạ';

  @override
  String get privacyDashboardAdditionalGroups => 'Nhóm bổ sung';

  @override
  String get privacyDashboardRingBehavior => 'Hành vi đổ chuông';

  @override
  String get privacyDashboardSilentCalls => 'Tắt tiếng cuộc gọi từ mọi người';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Ai có thể thêm bạn vào nhóm trò chuyện';

  @override
  String get privacyDashboardAllowedInvites => 'Lời mời được phép';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Không ai có thể thêm bạn vào nhóm chat mà chưa có sự cho phép';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Chỉ cho phép bạn bè thêm bạn mà không cần hỏi (khuyên dùng)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Cho phép bạn bè và các nhóm khác thêm bạn';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Cho phép mọi người thêm bạn vào nhóm mà không cần hỏi';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Hoạt động thoại trong mục Đang hoạt động';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Chia sẻ hoạt động thoại của bạn với bạn bè';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Chia sẻ hoạt động trò chuyện thoại với tất cả bạn bè?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Dừng chia sẻ hoạt động thoại với tất cả bạn bè?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Bạn sắp chia sẻ hoạt động thoại của mình với tất cả bạn bè hiện tại và cả những người bạn sẽ kết nối trong tương lai. Thao tác này sẽ gửi thông báo cập nhật đến tất cả họ và chỉ có thể thay đổi lại sau 24 giờ.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Bạn sắp ngừng chia sẻ hoạt động thoại của mình với tất cả bạn bè, bao gồm cả những người bạn trong tương lai. Thao tác này sẽ gửi thông báo cập nhật đến tất cả họ và chỉ có thể thay đổi lại sau 24 giờ.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Có, chia sẻ với tất cả bạn bè';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'Có, ngừng chia sẻ';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Có thể dùng lại sau $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Đã cập nhật chia sẻ hoạt động thoại';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Không thể cập nhật chia sẻ hoạt động thoại ngay bây giờ';

  @override
  String get privacyDashboardDataExportDesc =>
      'Tạo bản lưu trữ dữ liệu tài khoản của bạn để tải xuống, bao gồm tin nhắn và URL tệp đính kèm. Hầu hết mọi người đều muốn tải tất cả, nhưng bạn có thể thu hẹp phạm vi bên dưới.';

  @override
  String get privacyDashboardExportMyData => 'Xuất dữ liệu của tôi';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Xóa vĩnh viễn các tin nhắn bạn đã gửi trong tin nhắn trực tiếp, tin nhắn nhóm và cộng đồng. Thao tác này chạy ngầm và bạn sẽ nhận được tin nhắn trực tiếp khi hoàn tất.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Xóa tin nhắn của tôi';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Cho phép thành viên cộng đồng nhắn tin trực tiếp?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Chặn tin nhắn trực tiếp từ thành viên cộng đồng?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Cho phép bot gửi tin nhắn trực tiếp cho bạn?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Chặn bot gửi tin nhắn trực tiếp cho bạn?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Bạn có muốn cho phép thành viên của các cộng đồng hiện có nhắn tin trực tiếp cho bạn không?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Bạn có muốn chặn tin nhắn trực tiếp từ các thành viên trong cộng đồng hiện có của mình không?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Bạn có muốn cho phép bot từ các cộng đồng hiện có gửi tin nhắn trực tiếp cho bạn không?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Bạn có muốn chặn bot khỏi các cộng đồng hiện có của mình không?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Bạn cũng có thể thay đổi cài đặt này cho từng cộng đồng bằng cách nhấn giữ tên cộng đồng và chọn Cài đặt quyền riêng tư.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Cho phép tất cả cộng đồng';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Chặn ở tất cả cộng đồng';

  @override
  String get privacyDashboardDmConfirmSkip => 'Bỏ qua bước này';

  @override
  String get privacyDashboardDataRequestGoBack => 'Quay lại';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Xuất dữ liệu của tôi';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Xóa tin nhắn của tôi';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Chúng tôi sẽ xử lý yêu cầu này sớm nhất có thể. Bạn sẽ nhận được email khi bản lưu trữ của bạn đã sẵn sàng.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Chúng tôi sẽ xử lý việc này sớm nhất có thể. Bạn sẽ nhận được tin nhắn trực tiếp từ chúng tôi khi hoàn tất.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Nội dung cần đưa vào';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Mọi thứ';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Xuất tất cả tin nhắn bạn đã gửi, cùng với cài đặt tài khoản, tư cách thành viên và siêu dữ liệu của bạn.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Lựa chọn tùy chỉnh';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Chọn loại cuộc trò chuyện, cộng đồng và khoảng thời gian để đưa vào kho lưu trữ.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Chọn nội dung cần đưa vào';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Chọn loại cuộc trò chuyện để dọn dẹp.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Chỉ những nơi tôi không còn quyền truy cập';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Chỉ xóa tin nhắn trong các cộng đồng và tin nhắn nhóm mà bạn đã rời khỏi hoặc bị xóa khỏi.';

  @override
  String get privacyDashboardDataRequestKindsTitle =>
      'Những cuộc trò chuyện nào';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Bật/tắt các loại cuộc trò chuyện bạn muốn đưa vào.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Tin nhắn trực tiếp đang mở';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Tin nhắn trực tiếp đã đóng';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Tin nhắn nhóm';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Cộng đồng';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Cộng đồng nào';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Bộ lọc cộng đồng';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Bao gồm tất cả trừ những mục đã chọn';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Chỉ những mục đã chọn';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Hiện bạn chưa tham gia cộng đồng nào.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Khoảng thời gian';

  @override
  String get privacyDashboardDataRequestDateMode => 'Khoảng thời gian';

  @override
  String get privacyDashboardDataRequestAllTime => 'Toàn bộ thời gian';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Khoảng thời gian tùy chỉnh';

  @override
  String get privacyDashboardDataRequestStartDate => 'Ngày bắt đầu';

  @override
  String get privacyDashboardDataRequestEndDate => 'Ngày kết thúc';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Để trống trường nào thì mốc thời gian đó sẽ không bị giới hạn.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Chọn ít nhất một loại cuộc trò chuyện để đưa vào.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Ngày bắt đầu phải sớm hơn ngày kết thúc.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Xem lại và xác nhận';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Chúng tôi sẽ tạo một bản lưu trữ có thể tải xuống của tất cả tin nhắn bạn đã gửi và gửi email cho bạn khi bản lưu trữ sẵn sàng. Liên kết tải xuống trong email đó sẽ hết hạn sau 7 ngày.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Chúng tôi sẽ tạo một bản lưu trữ có thể tải xuống khớp với các bộ lọc bên dưới và gửi email cho bạn khi bản lưu trữ sẵn sàng. Liên kết tải xuống trong email đó sẽ hết hạn sau 7 ngày.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Xóa vĩnh viễn các tin nhắn khớp với bộ lọc bên dưới. Thao tác này không thể hoàn tác.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Không thể khôi phục sau khi quá trình này bắt đầu. Chúng tôi sẽ nhắn tin trực tiếp cho bạn khi hoàn tất.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Yêu cầu xuất dữ liệu';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Xóa tin nhắn';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Phạm vi';

  @override
  String get privacyDashboardDataRequestSummaryConversations =>
      'Cuộc trò chuyện';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Cộng đồng';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Khoảng thời gian';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Không';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Từ $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Đến $end';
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
      other: '$count cộng đồng',
      one: '$count cộng đồng',
    );
    return 'Tất cả trừ $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cộng đồng',
      one: '$count cộng đồng',
    );
    return 'Chỉ $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Tin nhắn trực tiếp đang mở';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Tin nhắn trực tiếp đã đóng';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Tin nhắn trực tiếp (đang mở và đã đóng)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Tin nhắn nhóm';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Cộng đồng';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours giờ',
      one: '$hours giờ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
      one: '$minutes phút',
    );
    return '$_temp0 và $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours giờ',
      one: '$hours giờ',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
      one: '$minutes phút',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds giây',
      one: '$seconds giây',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Không tải được cài đặt quyền riêng tư';

  @override
  String get privacyDashboardRetry => 'Thử lại';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Không thể lưu cài đặt nội dung nhạy cảm.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Không thể hoàn thành yêu cầu.';

  @override
  String get chatMessageDeleteFailed => 'Xóa tin nhắn lỗi';

  @override
  String get chatMessageAddReaction => 'Thêm cảm xúc';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint =>
      'Chạm hai lần vào tin nhắn để bày tỏ cảm xúc';

  @override
  String get doubleTapEditHint => 'Nhấn đúp vào tin nhắn của bạn để chỉnh sửa';

  @override
  String get doubleTapReactionEdit => 'Chỉnh sửa';

  @override
  String get doubleTapReactionEditTitle => 'Chỉnh sửa mặc định';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Chọn biểu tượng cảm xúc nhấn đúp';

  @override
  String get messagesMediaGesturesSectionTitle => 'Cử chỉ';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Thiết lập thao tác nhấn đúp và vuốt trên tin nhắn.';

  @override
  String get messagesMediaGesturesReactionLabel =>
      'Biểu tượng cảm xúc khi nhấn đúp';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Dùng khi thao tác nhấn đúp được đặt là thêm cảm xúc.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'Thao tác nhấn đúp';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Thêm cảm xúc';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Thêm biểu tượng cảm xúc nhấn đúp mặc định của bạn làm cảm xúc.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Chỉnh sửa tin nhắn';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Mở trình chỉnh sửa trên tin nhắn bạn đã gửi. Các tin nhắn khác không bị ảnh hưởng.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Không có gì';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Nhấn đúp đã bị tắt.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Vuốt từ phải sang trái';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Vuốt để trả lời';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Vuốt một tin nhắn để trả lời, nhấn giữ để chỉnh sửa tin nhắn của bạn.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Hiện chi tiết kênh';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Vuốt một tin nhắn hoặc nhấn vào tiêu đề kênh để mở chi tiết kênh trong bảng bên.';

  @override
  String get chatMessageEdit => 'Chỉnh sửa tin nhắn';

  @override
  String get chatMessageReply => 'Trả lời';

  @override
  String get notificationReplyPlaceholder => 'Tin nhắn';

  @override
  String get notificationReplyFailed => 'Không thể gửi trả lời';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Tin nhắn';

  @override
  String get notificationChannelDirectMessages => 'Tin nhắn trực tiếp';

  @override
  String get notificationChannelForumPosts => 'Bài đăng diễn đàn mới';

  @override
  String get notificationChannelMessagesSilent => 'Tin nhắn không có âm thanh';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Tin nhắn trực tiếp không có âm thanh';

  @override
  String get notificationChannelDescription => 'Tin nhắn và cảnh báo';

  @override
  String get notificationNewMessageFallback => 'Tin nhắn mới';

  @override
  String get notificationLocalUserName => 'Tôi';

  @override
  String get notificationGroupDmTitle => 'Nhóm DM';

  @override
  String get notificationUnknownSender => 'Không rõ';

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
  String get chatMessageForward => 'Chuyển tiếp';

  @override
  String get forwardMessageTitle => 'Chuyển tiếp tin nhắn';

  @override
  String get forwardSearchHint => 'Tìm kênh hoặc tin nhắn';

  @override
  String get forwardDirectMessagesSection => 'Tin nhắn trực tiếp';

  @override
  String get forwardCommentHint => 'Thêm bình luận (tùy chọn)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Gửi ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Không tìm thấy kênh nào';

  @override
  String get forwardSuccessToast => 'Đã chuyển tiếp tin nhắn';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Không thể gửi bình luận vì kênh đã chọn đã bật chế độ chậm.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Đang chờ chế độ chậm trong một hoặc nhiều kênh đã chọn hết hạn.';

  @override
  String get slowmodeRateLimitedTitle => 'Chế độ chậm đang bật';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Chế độ chậm đang bật — đợi $duration trước khi gửi tin nhắn khác.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Tải lên trực tiếp bị tắt trong chế độ làm chậm.';

  @override
  String get shareMediaTitle => 'Chia sẻ tới';

  @override
  String get shareMediaMessageHint => 'Thêm tin nhắn tùy chọn…';

  @override
  String get shareMediaSendButton => 'Gửi';

  @override
  String get shareMediaSuccessToast => 'Đã chia sẻ phương tiện';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Đã chia sẻ tới $count đích';
  }

  @override
  String get shareMediaFailedToast => 'Không thể chia sẻ phương tiện';

  @override
  String get forwardDestinationNoSendPermission =>
      'Bạn không thể gửi tin nhắn ở đây';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Bạn không thể nhúng liên kết ở đây';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Bạn không thể đính kèm tệp ở đây';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Đã tắt tính năng gửi tin nhắn trong cộng đồng này';

  @override
  String get forwardDestinationTimedOut =>
      'Bạn đang bị tạm khóa trong cộng đồng này';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Chế độ chậm - đợi $remaining';
  }

  @override
  String get chatMessageCopyText => 'Sao chép tin nhắn';

  @override
  String get chatMessageCopyEmbedText => 'Sao chép văn bản nhúng';

  @override
  String get chatMessageTranslate => 'Dịch';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Đã dịch từ $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Xem bản gốc';

  @override
  String get chatMessageSeeTranslation => 'Xem bản dịch';

  @override
  String get chatMessageTranslating => 'Đang dịch…';

  @override
  String get chatMessageTranslateFailed => 'Không thể dịch tin nhắn này.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Không thể dịch trên thiết bị này.';

  @override
  String get chatMessageSpeak => 'Đọc tin nhắn';

  @override
  String get chatMessageStopSpeaking => 'Dừng đọc';

  @override
  String get chatMessagePin => 'Ghim tin nhắn';

  @override
  String get chatMessageUnpin => 'Bỏ ghim tin nhắn';

  @override
  String get chatMessageUnpinIt => 'Bỏ ghim';

  @override
  String get chatMessageBookmark => 'Lưu tin nhắn';

  @override
  String get chatMessageRemoveBookmark => 'Bỏ lưu tin nhắn';

  @override
  String get chatMessageMarkAsUnread => 'Đánh dấu là chưa đọc';

  @override
  String get chatMessageCopyMessageLink => 'Sao chép liên kết tin nhắn';

  @override
  String get chatMessageOpenLink => 'Mở liên kết';

  @override
  String get chatMessageCopyLink => 'Sao chép liên kết';

  @override
  String get chatMessageCopyMessageId => 'Sao chép ID tin nhắn';

  @override
  String get chatMessageViewReactions => 'Xem cảm xúc';

  @override
  String get chatMessageRemoveAllReactions => 'Xóa tất cả cảm xúc';

  @override
  String get chatMessageDebug => 'Gỡ lỗi tin nhắn';

  @override
  String get messageAlertNote => 'Ghi chú';

  @override
  String get messageAlertTip => 'Mẹo';

  @override
  String get messageAlertImportant => 'Quan trọng';

  @override
  String get messageAlertWarning => 'Cảnh báo';

  @override
  String get messageAlertCaution => 'Thận trọng';

  @override
  String get chatMessageDebugSheetTitle => 'Gỡ lỗi tin nhắn';

  @override
  String get chatMessageDebugCopyJson => 'Sao chép JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Đã sao chép JSON tin nhắn vào khay nhớ tạm';

  @override
  String get chatReactionsSheetTitle => 'Cảm xúc';

  @override
  String get chatReactionsSheetEmpty =>
      'Chưa có ai bày tỏ cảm xúc bằng biểu tượng này.';

  @override
  String get chatReactionAddFailed => 'Không thể thêm biểu tượng cảm xúc';

  @override
  String get chatReactionRemoveFailed => 'Không thể xóa biểu tượng cảm xúc';

  @override
  String get chatMessageReport => 'Báo cáo tin nhắn';

  @override
  String get reportFlowTitleMessage => 'Báo cáo tin nhắn';

  @override
  String get reportFlowTitleUserProfile => 'Báo cáo hồ sơ';

  @override
  String get reportFlowTitleCommunity => 'Báo cáo cộng đồng';

  @override
  String get reportFlowSummaryTitle => 'Kiểm tra báo cáo của bạn';

  @override
  String get reportFlowSummarySubtitle =>
      'Hãy đảm bảo mọi thứ trông ổn trước khi bạn gửi.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Chỉ báo cáo những nội dung bạn thực sự tin là vi phạm quy tắc. Lạm dụng tính năng báo cáo là đi ngược lại $guidelines của chúng tôi.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'nguyên tắc cộng đồng';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Chỉ báo cáo những gì bạn thực sự tin là vi phạm quy tắc và vui lòng không gửi cùng một báo cáo hai lần.';

  @override
  String get reportFlowSelectedMessage => 'Tin nhắn bạn đang báo cáo';

  @override
  String get reportFlowSelectedPerson => 'Người bạn đang báo cáo';

  @override
  String get reportFlowSelectedCommunity => 'Cộng đồng bạn đang báo cáo';

  @override
  String get reportFlowReportCategory => 'Câu trả lời của bạn';

  @override
  String get reportFlowSubmit => 'Gửi báo cáo';

  @override
  String get reportFlowBack => 'Quay lại';

  @override
  String get reportFlowNext => 'Tiếp';

  @override
  String get reportFlowDone => 'Xong';

  @override
  String get reportFlowThankYouTitle => 'Đã gửi báo cáo';

  @override
  String get reportFlowThankYouNoReportTitle => 'Cảm ơn bạn đã báo cáo';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Đội ngũ an toàn của $productName sẽ xem xét báo cáo của bạn. Chúng tôi sẽ không tiết lộ báo cáo này đến từ bạn.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Quản trị viên của máy chủ này sẽ xem xét báo cáo của bạn. Chúng tôi sẽ không tiết lộ báo cáo này đến từ bạn.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Cảm ơn bạn đã cho chúng tôi biết. Bản thân điều này không vi phạm quy tắc của chúng tôi, vì vậy chúng tôi đã không gửi báo cáo. Nếu nội dung này nhắm vào ai đó hoặc sử dụng lời lẽ miệt thị, hãy báo cáo lại và chọn “Nội dung lạm dụng hoặc có hại”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Cảm ơn bạn đã cho chúng tôi biết. Bản thân điều này không vi phạm quy tắc của chúng tôi, vì vậy chúng tôi đã không gửi báo cáo.';

  @override
  String get reportFlowMoreYouCanDo => 'Các tùy chọn của bạn';

  @override
  String reportFlowBlockName(String name) {
    return 'Chặn $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Ẩn tin nhắn của họ và chặn họ gửi tin nhắn cho bạn';

  @override
  String get reportFlowBlockButton => 'Chặn';

  @override
  String get reportFlowBlockedButton => 'Đã chặn';

  @override
  String get reportFlowUrgentBanner =>
      'Nếu có người đang gặp nguy hiểm cấp bách, trước tiên hãy liên hệ dịch vụ khẩn cấp tại địa phương.';

  @override
  String get reportFlowLoadFailed => 'Không thể tải biểu mẫu báo cáo.';

  @override
  String get reportFlowTryAgain => 'Thử lại';

  @override
  String get reportFlowOutdated =>
      'Biểu mẫu báo cáo đã thay đổi. Vui lòng bắt đầu lại.';

  @override
  String get reportFlowAlreadyReported => 'Bạn đã báo cáo tin nhắn này rồi.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Bạn đã báo cáo hồ sơ này hôm nay.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Bạn đã báo cáo cộng đồng này rồi.';

  @override
  String get reportFlowRateLimited =>
      'Bạn đang gửi báo cáo quá nhanh. Vui lòng thử lại sau.';

  @override
  String get reportFlowSubmitFailed =>
      'Không gửi được báo cáo của bạn. Vui lòng thử lại.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Xác nhận tài khoản và xác minh email của bạn để gửi báo cáo.';

  @override
  String get chatMessageSuppressEmbeds => 'Ẩn nội dung nhúng';

  @override
  String get chatMessageUnsuppressEmbeds => 'Bật lại nhúng';

  @override
  String get chatMessageDelete => 'Xóa tin nhắn';

  @override
  String get chatMessageDeleteConfirmTitle => 'Xóa tin nhắn';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Bạn có chắc chắn muốn xóa tin nhắn này không?';

  @override
  String get chatMessageDeleteAttachment => 'Xóa tệp đính kèm';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Bạn có chắc muốn xóa tệp đính kèm này không?';

  @override
  String get chatMessageEditAttachmentAltText => 'Chỉnh sửa văn bản thay thế';

  @override
  String get chatMessageMore => 'Thêm';

  @override
  String get chatEditingMessage => 'Đang chỉnh sửa tin nhắn';

  @override
  String get chatReplyOriginalDeleted => 'Tin nhắn gốc đã bị xóa';

  @override
  String get chatReplyOriginalFailedToLoad => 'Không tải được tin nhắn gốc';

  @override
  String get chatReplyAttachedMedia => 'Tin nhắn có đính kèm phương tiện';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn bị chặn',
      one: '1 tin nhắn bị chặn',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn có thể là spam',
      one: '1 tin nhắn có thể là spam',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Không hiển thị tin nhắn trả lời vì người gửi ban đầu đã bị chặn.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Không hiển thị tin nhắn trả lời vì người gửi ban đầu bị đánh dấu là người gửi spam.';

  @override
  String get devMarkAsSpamLocally => 'Đánh dấu là spam (trên máy này)';

  @override
  String get devIgnoreSpamFlag => 'Bỏ qua đánh dấu spam';

  @override
  String get chatMessagesLoadError => 'Không thể tải tin nhắn.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Không tải được tin nhắn';

  @override
  String get chatReplyMentionOverrideTitle => 'Ghi đè tùy chọn nhắc đến?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname thích được nhắc đến trong các tin nhắn trả lời. Bạn vẫn muốn gửi mà không nhắc đến họ chứ?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname không muốn được nhắc đến trong các tin nhắn trả lời. Bạn vẫn muốn gửi kèm nhắc đến họ chứ?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Bỏ qua tùy chọn';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Nhấn để tắt thông báo cho người bạn đang trả lời.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Nhấn để bật thông báo cho người bạn đang trả lời.';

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
      'Đề cập người dùng đã trả lời';

  @override
  String get chatReplyMentionOn => 'BẬT';

  @override
  String get chatReplyMentionOff => 'TẮT';

  @override
  String chatReplyingTo(String authorName) {
    return 'Đang trả lời $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Chuyển tiếp từ $source';
  }

  @override
  String get chatForwardedLabel => 'Đã chuyển tiếp';

  @override
  String get chatForwardedFromLabel => 'Chuyển tiếp từ';

  @override
  String get chatReplyCancel => 'Hủy trả lời';

  @override
  String get chatEditMessageHint => 'Chỉnh sửa tin nhắn';

  @override
  String get chatEditNoChanges => 'Không có thay đổi nào để lưu';

  @override
  String get chatEditFailed => 'Tin nhắn của bạn chưa được cập nhật';

  @override
  String get chatEditFailedEditAgain => 'Chỉnh sửa lại';

  @override
  String get chatChannelNotReady =>
      'Kênh này chưa sẵn sàng. Vui lòng thử lại sau.';

  @override
  String get chatMessageEdited => '(đã chỉnh sửa)';

  @override
  String get chatMessageSilent => 'Đây là một tin nhắn @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Hôm nay lúc $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Hôm qua lúc $time';
  }

  @override
  String get mediaViewerImagePreview => 'Xem trước hình ảnh';

  @override
  String get mediaViewerClose => 'Đóng trình xem phương tiện';

  @override
  String get mediaViewerOpenInBrowser => 'Mở trong trình duyệt';

  @override
  String get mediaViewerOptions => 'Tùy chọn phương tiện';

  @override
  String get mediaViewerCopyLink => 'Sao chép liên kết';

  @override
  String get mediaViewerForward => 'Chuyển tiếp';

  @override
  String get mediaViewerZoomIn => 'Phóng to';

  @override
  String get mediaViewerZoomOut => 'Thu nhỏ';

  @override
  String get mediaViewerPreviousAttachment => 'Tệp đính kèm trước';

  @override
  String get mediaViewerNextAttachment => 'Tệp đính kèm tiếp theo';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Tệp đính kèm $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Bỏ qua';

  @override
  String get videoPlayerPlay => 'Phát';

  @override
  String get videoPlayerPause => 'Tạm dừng';

  @override
  String get videoPlayerVolume => 'Âm lượng';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Tốc độ phát ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Toàn màn hình';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Bật/tắt tùy chọn điều khiển video';

  @override
  String get chatAttachmentVideoMute => 'Tắt tiếng video';

  @override
  String get chatAttachmentVideoUnmute => 'Bỏ tắt tiếng video';

  @override
  String get chatAttachmentVideoPlay => 'Phát video';

  @override
  String get chatAttachmentVideoPause => 'Tạm dừng video';

  @override
  String get chatAttachmentVideoProgress => 'Tiến độ video';

  @override
  String get chatVideoPlaybackFailed => 'Không thể phát video này.';

  @override
  String get chatImageCouldNotLoad => 'Không thể tải hình ảnh này.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Thông báo cho những người dùng có vai trò này và có quyền xem kênh này.';

  @override
  String get composerAutocompleteSuggestions => 'Gợi ý';

  @override
  String get composerAutocompleteCommandsHeading => 'Lệnh';

  @override
  String get composerAutocompleteChoicesHeading => 'Lựa chọn';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Các đối số tùy chọn';

  @override
  String get composerAutocompleteStickersHeading => 'Nhãn dán';

  @override
  String get composerAutocompleteEmojisHeading => 'Biểu tượng cảm xúc';

  @override
  String get composerAutocompleteGifsHeading => 'Ảnh GIF';

  @override
  String get composerAutocompleteNoGifs => 'Không tìm thấy ảnh GIF nào';

  @override
  String get composerCommandShrugDescription =>
      'Thêm ¯\\_(ツ)_/¯ vào tin nhắn của bạn.';

  @override
  String get composerCommandTableflipDescription =>
      'Thêm (╯°□°)╯︵ ┻━┻ vào tin nhắn của bạn.';

  @override
  String get composerCommandUnflipDescription =>
      'Thêm ┬─┬ ノ( ゜-゜ノ) vào tin nhắn của bạn.';

  @override
  String get composerCommandMeDescription =>
      'Gửi tin nhắn hành động (hiển thị nghiêng).';

  @override
  String get composerCommandSpoilerDescription =>
      'Gửi tin nhắn ẩn (sẽ được bọc trong thẻ ẩn).';

  @override
  String get composerCommandTtsDescription =>
      'Gửi tin nhắn chuyển văn bản thành giọng nói.';

  @override
  String get composerCommandNickDescription =>
      'Đổi biệt danh của bạn trong cộng đồng này.';

  @override
  String get composerCommandKickDescription =>
      'Đuổi một thành viên khỏi cộng đồng này.';

  @override
  String get composerCommandBanDescription =>
      'Cấm một thành viên khỏi cộng đồng này.';

  @override
  String get composerCommandMsgDescription =>
      'Gửi tin nhắn trực tiếp cho người dùng.';

  @override
  String get composerCommandSavedDescription => 'Gửi một mục media đã lưu.';

  @override
  String get composerCommandStickerDescription => 'Gửi nhãn dán.';

  @override
  String get composerCommandGifDescription => 'Tìm và gửi ảnh GIF.';

  @override
  String get composerCommandMemberOption => 'Thành viên được nhắm mục tiêu.';

  @override
  String get composerCommandReasonOption => 'Lý do (tùy chọn).';

  @override
  String get composerCommandMessageOption => 'Tin nhắn cần gửi.';

  @override
  String get composerCommandQueryOption => 'Nội dung cần tìm kiếm.';

  @override
  String get composerCommandNicknameOption =>
      'Biệt danh mới của bạn, hoặc để trống để đặt lại.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Lượng lịch sử tin nhắn gần đây của thành viên sẽ bị xóa.';

  @override
  String get composerCommandDeleteMessagesNone => 'Không xóa gì cả';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '$count ngày trước';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 giờ qua';

  @override
  String get composerCommandOptionRequired =>
      'Tùy chọn này là bắt buộc. Vui lòng cung cấp giá trị.';

  @override
  String get composerCommandClear => 'Xóa lệnh';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Bạn đã đổi biệt danh của mình trong cộng đồng này từ **$previousNickname** thành **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Người dùng không xác định';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Không thể gửi tin nhắn tới **$username**. Họ có thể đã tắt tin nhắn trực tiếp hoặc bạn có thể đã bị chặn.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return 'Thêm $count nữa';
  }

  @override
  String get addGuildModalTitle => 'Thêm cộng đồng';

  @override
  String get addGuildModalLandingDescription =>
      'Tạo cộng đồng mới hoặc tham gia cộng đồng có sẵn.';

  @override
  String get addGuildCreateCommunity => 'Tạo cộng đồng';

  @override
  String get addGuildJoinCommunity => 'Tham gia cộng đồng';

  @override
  String get addGuildImportDiscordTemplate => 'Nhập mẫu Discord';

  @override
  String get addGuildJoinTitle => 'Tham gia cộng đồng';

  @override
  String get addGuildJoinDescription =>
      'Nhập liên kết mời để tham gia cộng đồng.';

  @override
  String get addGuildInviteLinkLabel => 'Liên kết mời';

  @override
  String get addGuildJoinSubmit => 'Tham gia cộng đồng';

  @override
  String get addGuildInviteInvalid =>
      'Lời mời này không hợp lệ hoặc đã hết hạn.';

  @override
  String get addGuildCreateTitle => 'Tạo cộng đồng';

  @override
  String get addGuildCreateDescription =>
      'Tạo một cộng đồng để bạn và bạn bè trò chuyện.';

  @override
  String get addGuildCreateNameLabel => 'Tên cộng đồng';

  @override
  String get addGuildCreateSubmit => 'Tạo cộng đồng';

  @override
  String get addGuildCreateFailed =>
      'Không thể tạo cộng đồng. Vui lòng thử lại.';

  @override
  String get addGuildCreateClaimTitle => 'Xác nhận tài khoản';

  @override
  String get addGuildCreateClaimDescription =>
      'Bạn cần xác nhận tài khoản trước khi tạo cộng đồng.';

  @override
  String get addGuildCreateVerifyTitle => 'Xác minh email của bạn';

  @override
  String get addGuildCreateVerifyDescription =>
      'Bạn cần xác minh địa chỉ email trước khi tạo cộng đồng.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Không hỗ trợ biểu tượng động khi tạo cộng đồng mới. Vui lòng sử dụng ảnh tĩnh.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Khi tạo cộng đồng, bạn đồng ý tuân thủ và duy trì ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Hướng dẫn cộng đồng $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Máy chủ này chỉ có một cộng đồng, nên không thể tạo thêm cộng đồng nào khác.';

  @override
  String get addGuildCreateChangeIcon => 'Đổi biểu tượng';

  @override
  String get addGuildCreateIconLabel => 'Biểu tượng cộng đồng';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Tối đa 10MB. Khuyến nghị: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Dán URL mẫu Discord để nhập cấu trúc của nó vào một cộng đồng mới.';

  @override
  String get addGuildImportUrlLabel => 'URL mẫu';

  @override
  String get addGuildImportUrlInvalid => 'Nhập URL hoặc mã mẫu Discord hợp lệ.';

  @override
  String get addGuildImportFetchFailed =>
      'Không thể tải cộng đồng mẫu. Mẫu có thể không tồn tại hoặc dịch vụ bên ngoài không khả dụng.';

  @override
  String get addGuildImportInvalidResponse =>
      'Đây không có vẻ là phản hồi mẫu hợp lệ.';

  @override
  String get addGuildImportTemplateLabel => 'Mẫu';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount kênh văn bản, $voiceChannelCount kênh thoại, $categoryCount danh mục, $roleCount vai trò';
  }

  @override
  String get addGuildImportRemoveIcon => 'Xóa biểu tượng';

  @override
  String get addGuildImportTemplateInvalid =>
      'Dữ liệu mẫu cộng đồng không hợp lệ hoặc bị lỗi định dạng.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Xóa tất cả cảm xúc';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Bạn có chắc chắn muốn xóa tất cả các phản ứng khỏi tin nhắn này không?';

  @override
  String get chatMessagePinConfirm => 'Ghim';

  @override
  String get chatMessagePinConfirmDescription =>
      'Ghim tin nhắn này lên kênh để mọi người cùng xem.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Bỏ ghim tin nhắn';

  @override
  String get chatMessageUnpinConfirmDescription => 'Gửi ghim này về quá khứ?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username đã ghim $messageLink vào kênh này. Xem $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'một tin nhắn';

  @override
  String get systemPinMessageAllPinsLink => 'tất cả tin nhắn được ghim';

  @override
  String get channelPinsEmptyTitle => 'Không có tin nhắn đã ghim';

  @override
  String get channelPinsEmptyDescription =>
      'Các tin nhắn đã ghim sẽ hiển thị ở đây.';

  @override
  String get channelDetailsFallbackTitle => 'Chi tiết';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Nhóm DM · $count thành viên';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Đóng cuộc trò chuyện của bạn với $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Rời khỏi $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Cài đặt kênh';

  @override
  String get channelDetailsGroupSettingsTitle => 'Cài đặt nhóm';

  @override
  String get channelDetailsDmSettingsTitle => 'Cài đặt tin nhắn trực tiếp';

  @override
  String get channelDetailsInvitePeople => 'Mời mọi người';

  @override
  String get channelDetailsCopyLink => 'Sao chép liên kết';

  @override
  String get channelMenuCopyChannelLink => 'Sao chép liên kết kênh';

  @override
  String get channelMenuCopyRedirectLink => 'Sao chép liên kết chuyển hướng';

  @override
  String get channelDetailsAddFriendsToGroup => 'Thêm bạn bè vào nhóm';

  @override
  String get channelDetailsGroupInvites => 'Lời mời nhóm';

  @override
  String get channelDetailsEditChannel => 'Chỉnh sửa kênh';

  @override
  String get channelDetailsDeleteChannel => 'Xóa kênh';

  @override
  String get channelSettingsEditCategory => 'Chỉnh sửa danh mục';

  @override
  String get channelSettingsTabOverview => 'Tổng quan';

  @override
  String get channelSettingsTabPermissions => 'Quyền';

  @override
  String get channelSettingsTabInvites => 'Lời mời';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'Xóa kênh';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Bạn có chắc chắn muốn xóa $channelName không? Hành động này không thể hoàn tác.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Bạn có chắc chắn muốn xóa $categoryName không? Hành động này không thể hoàn tác.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Xóa danh mục';

  @override
  String get channelSettingsChannelUpdated => 'Đã cập nhật kênh';

  @override
  String get channelSettingsChannelName => 'Tên kênh';

  @override
  String get channelSettingsCategoryName => 'Tên danh mục';

  @override
  String get channelSettingsMyCategory => 'Danh mục của tôi';

  @override
  String get categoryExpandCategory => 'Mở rộng danh mục';

  @override
  String get categoryCollapseCategory => 'Thu gọn danh mục';

  @override
  String get categoryExpandAllCategories => 'Mở rộng tất cả danh mục';

  @override
  String get categoryCollapseAllCategories => 'Thu gọn tất cả danh mục';

  @override
  String get categoryMuteCategory => 'Tắt thông báo danh mục';

  @override
  String get categoryUnmuteCategory => 'Bật thông báo danh mục';

  @override
  String get categoryCopyCategoryId => 'Sao chép ID danh mục';

  @override
  String get categoryIdCopied => 'Đã sao chép ID danh mục';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Chung';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Chủ đề';

  @override
  String get channelSettingsTopicPlaceholder => 'Thêm chủ đề cho kênh này';

  @override
  String get channelSettingsInsertEmoji => 'Chèn biểu tượng cảm xúc';

  @override
  String get channelSettingsTopicTooLongTitle => 'Chủ đề kênh quá dài.';

  @override
  String get channelSettingsTopicTooLongMessage => 'Rút gọn chủ đề và thử lại.';

  @override
  String get channelSettingsSlowmode => 'Chế độ chậm';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Chờ giữa các tin nhắn. \"$bypassSlowmodePermissionLabel\" có thể bỏ qua nó.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Tắt';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds giây';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours giờ';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute phút';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour giờ';
  }

  @override
  String get channelSettingsVoiceQuality => 'Chất lượng thoại';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Bitrate cao hơn = chất lượng tốt hơn và sử dụng nhiều băng thông hơn.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Giới hạn người tham gia';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Số lượng thành viên tối đa có thể tham gia cùng lúc. 0 nghĩa là không giới hạn.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người tham gia',
      one: '1 người tham gia',
      zero: 'Vô hạn',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Giới hạn kết nối';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Số kết nối hoạt động tối đa mà một thành viên có thể giữ trong kênh này.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kết nối',
      one: '1 kết nối',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Vùng thoại';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Chọn một khu vực giọng nói cho kênh này. Tự động sẽ sử dụng khu vực gần nhất.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Tự động';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Không thể tải vùng thoại';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Thử lại sau giây lát.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Ghi đè cài đặt cấp độ $scopeLevel cho kênh này. Nội dung nhạy cảm sẽ được hiển thị sau một lớp cổng trước khi vào.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Kế thừa';

  @override
  String get channelSettingsMatureContentOn => 'Bật';

  @override
  String get channelSettingsMatureContentOff => 'Tắt';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Đánh dấu kênh này là có nội dung người lớn.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Để kênh này mở cho nội dung người lớn.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Kế thừa từ $inheritedSourceLabel: bật';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Kế thừa từ $inheritedSourceLabel: tắt';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Danh mục';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Cộng đồng';

  @override
  String get channelSettingsContentWarningToggle =>
      'Hiển thị cảnh báo nội dung trong kênh này';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Bật lời nhắc đồng ý trước khi vào kênh này.';

  @override
  String get channelSettingsContentWarningText => 'Văn bản cảnh báo tùy chỉnh';

  @override
  String get channelSettingsContentWarningDefault =>
      'Phần này có chứa nội dung nhạy cảm.';

  @override
  String get channelSettingsUnknownRole => 'Vai trò không xác định';

  @override
  String get channelSettingsUnknownUser => 'Người dùng không xác định';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Ghi đè quyền truy cập';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Chỉnh sửa quyền truy cập cho $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Quay lại phần ghi đè';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Cấu hình quyền truy cập cơ bản cho kênh này';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Cấu hình quyền riêng cho vai trò này';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Cấu hình quyền riêng cho thành viên này';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Tìm quyền…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Đã cập nhật quyền truy cập kênh';

  @override
  String get channelSettingsPermissionsTitle => 'Kiểm soát truy cập';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Kênh này được đồng bộ với danh mục cha ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Kênh này không được đồng bộ với danh mục cha ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Đồng bộ với danh mục';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kênh đã đồng bộ với danh mục mẹ';

  @override
  String get channelSettingsPermissionsAddOverride => 'Thêm quyền ghi đè';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Tìm kiếm vai trò hoặc thành viên…';

  @override
  String get channelSettingsDeleteInvite => 'Xóa lời mời';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Xóa lời mời này? Không thể hoàn tác.';

  @override
  String get channelSettingsCopyInviteCode => 'Sao chép mã mời';

  @override
  String get channelSettingsCopyInviteUrl => 'Sao chép URL mời';

  @override
  String get channelSettingsWebhookCreated => 'Đã tạo webhook';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Tạo webhook không thành công';

  @override
  String get channelSettingsCreateWebhook => 'Tạo webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Quản lý các liên kết mời cho kênh này.';

  @override
  String get channelSettingsInvitesCreate => 'Tạo lời mời';

  @override
  String get channelSettingsInvitesEmpty => 'Không có liên kết mời';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Kênh này chưa có liên kết mời nào. Tạo một liên kết để mời mọi người vào kênh này.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Đã xảy ra lỗi khi tải liên kết mời cho kênh này. Vui lòng thử lại.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Quản lý các webhook đến có thể đăng tin nhắn vào kênh này.';

  @override
  String get channelSettingsWebhooksEmpty => 'Không có webhook nào';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Kênh này chưa được thiết lập webhook nào. Hãy tạo một webhook để cho phép các ứng dụng bên ngoài đăng tin nhắn.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Kênh này không hỗ trợ webhook.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Bạn cần quyền \"$permission\" để xem và chỉnh sửa webhook cho kênh này.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'Không tải được webhook';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Đã xảy ra lỗi khi tải webhook cho kênh này. Vui lòng thử lại.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Được tạo bởi $creator vào $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Ảnh đại diện';

  @override
  String get channelSettingsWebhooksUploadImage => 'Tải ảnh lên';

  @override
  String get channelSettingsWebhooksRemove => 'Xóa';

  @override
  String get channelSettingsWebhooksName => 'Tên';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Tên webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Kênh';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Sao chép URL webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Xóa webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'Không thể xóa webhook này';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Xóa webhook này? Không thể hoàn tác.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'Thử lại sau giây lát.';

  @override
  String get channelMenuOpenChat => 'Mở trò chuyện';

  @override
  String get channelMenuDuplicateChannel => 'Tạo bản sao kênh';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Kênh mới sẽ dùng lại các quyền từ $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Kênh thoại mới sẽ dùng lại các quyền, giới hạn người dùng và tốc độ bit từ $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Chuyển sang danh mục';

  @override
  String get channelMenuNoCategory => 'Không có danh mục';

  @override
  String get channelMoveCategoryFullTitle => 'Danh mục đã đầy';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Danh mục này đã chứa số kênh tối đa là $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Đặt lại trạng thái đồng ý nội dung người lớn';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Xóa tin nhắn của bạn trong kênh này?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Thao tác này sẽ xóa vĩnh viễn tất cả tin nhắn bạn đã gửi trong kênh này. Không thể hoàn tác.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Xóa tin nhắn của tôi';

  @override
  String get channelMenuDeletedYourMessages => 'Đã xóa tin nhắn của bạn';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Không thể xóa tin nhắn của bạn';

  @override
  String get channelDetailsSystemMessage => 'Tin nhắn hệ thống';

  @override
  String get channelDetailsTextChannel => 'Kênh văn bản';

  @override
  String get channelDetailsVoiceChannel => 'Kênh thoại';

  @override
  String get channelDetailsCategory => 'Danh mục';

  @override
  String get channelDetailsLinkChannel => 'Liên kết kênh';

  @override
  String get channelDetailsGenericChannel => 'Kênh';

  @override
  String get channelDetailsMutedConversation => 'Cuộc trò chuyện đã tắt tiếng';

  @override
  String get channelDetailsUnmutedConversation => 'Đã bỏ chặn cuộc trò chuyện';

  @override
  String get channelDetailsMutedChannel => 'Kênh đã tắt tiếng';

  @override
  String get channelDetailsUnmutedChannel => 'Đã bỏ tắt tiếng kênh';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Đã cập nhật cài đặt thông báo';

  @override
  String get channelDetailsTabMembers => 'Thành viên';

  @override
  String get channelDetailsTabPins => 'Tin đã ghim';

  @override
  String get channelDetailsActionMute => 'Tắt tiếng';

  @override
  String get channelDetailsActionUnmute => 'Bật tiếng';

  @override
  String get channelDetailsActionSearch => 'Tìm kiếm';

  @override
  String get channelDetailsActionMore => 'Thêm';

  @override
  String get channelDetailsMembersEmptyTitle =>
      'Không có thành viên nào để hiển thị';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Thành viên sẽ xuất hiện ở đây khi dữ liệu cộng đồng được tải.';

  @override
  String get memberListPermissionDeniedTitle => 'Bạn không thể xem thành viên';

  @override
  String get memberListPermissionDeniedBody =>
      'Bạn không thể xem thành viên của kênh này trong cộng đồng này';

  @override
  String get memberListUnavailableTitle => 'Không có danh sách thành viên';

  @override
  String get memberListUnavailableBody =>
      'Danh sách thành viên tạm thời không khả dụng trong cộng đồng này';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Không thể tải các tin nhắn được ghim';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Thành viên có quyền \"Ghim tin nhắn\" có thể ghim tin nhắn để mọi người cùng xem.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Bạn có thể ghim tin nhắn trong cuộc trò chuyện này để mọi người cùng xem.';

  @override
  String get channelDetailsPinsEndReached => 'Bạn đã xem hết';

  @override
  String get channelHeaderPinnedMessages => 'Tin nhắn đã ghim';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Tin nhắn ghim, chưa đọc';

  @override
  String get channelHeaderMemberList => 'Danh sách thành viên';

  @override
  String get channelHeaderInbox => 'Hộp thư đến';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Cài đặt thông báo, tắt tiếng';

  @override
  String get channelHeaderOpenDetails => 'Mở chi tiết kênh';

  @override
  String get channelDetailsSearchTitle => 'Tìm kiếm';

  @override
  String get channelDetailsSearchHint => 'Tìm tin nhắn';

  @override
  String get channelDetailsSearchFilterFrom => 'Từ';

  @override
  String get channelDetailsSearchFilterHas => 'Có';

  @override
  String get channelDetailsSearchFilterIn => 'Trong';

  @override
  String get channelDetailsSearchFilterMentions => 'Lượt nhắc đến';

  @override
  String get channelDetailsSearchFilterMore => 'Thêm';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Đang hoạt động';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kênh';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count người dùng';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Người dùng';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Lọc theo kênh';

  @override
  String get channelDetailsSearchChannelsHint => 'Tìm kênh';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Không tìm thấy kênh nào';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Đã ghim';

  @override
  String get channelDetailsSearchPinnedTrue => 'Chỉ ghim';

  @override
  String get channelDetailsSearchPinnedFalse => 'Loại trừ ghim';

  @override
  String get channelDetailsSearchClearFilter => 'Xóa';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Loại tác giả';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Ngày';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Chế độ ngày';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Chọn một ngày';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Tên miền liên kết';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Tên tệp chứa';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Định dạng tệp';

  @override
  String get channelDetailsSearchContentPoll => 'Cuộc thăm dò';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Tin nhắn có một cuộc thăm dò';

  @override
  String get channelDetailsSearchContentForward => 'Chuyển tiếp';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Tin nhắn đã chuyển tiếp';

  @override
  String get channelDetailsSearchFilterSort => 'Sắp xếp';

  @override
  String get channelHeaderSearchFiltersTitle => 'Bộ lọc tìm kiếm';

  @override
  String get channelHeaderSearchRecentTitle => 'Tìm kiếm gần đây';

  @override
  String get channelHeaderSearchUsersTitle => 'Người dùng';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kênh';

  @override
  String get channelHeaderSearchValuesTitle => 'Giá trị';

  @override
  String get channelHeaderSearchDatesTitle => 'Ngày';

  @override
  String get channelHeaderSearchDefaultBadge => 'Mặc định';

  @override
  String get channelHeaderSearchClearHistory => 'Xóa';

  @override
  String get channelSearchRemoveRecent => 'Xóa khỏi tìm kiếm gần đây';

  @override
  String get channelSearchFiltersButton => 'Bộ lọc';

  @override
  String get channelSearchFilterMenuTitle => 'Lọc kết quả';

  @override
  String get channelSearchFilterFromLabel => 'Từ một người cụ thể';

  @override
  String get channelSearchFilterMentionsLabel => 'Nhắc đến một người cụ thể';

  @override
  String get channelSearchFilterHasLabel =>
      'Có liên kết, tệp hoặc nội dung nhúng';

  @override
  String get channelSearchFilterInLabel => 'Trong một kênh cụ thể';

  @override
  String get channelSearchFilterDuringLabel => 'Gửi vào một ngày';

  @override
  String get channelSearchFilterBeforeLabel => 'Gửi trước một ngày';

  @override
  String get channelSearchFilterAfterLabel => 'Gửi sau một ngày';

  @override
  String get channelSearchFilterPinnedLabel => 'Đã ghim hoặc chưa ghim';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Theo loại tác giả';

  @override
  String get channelSearchDateToday => 'Hôm nay';

  @override
  String get channelSearchDateYesterday => 'Hôm qua';

  @override
  String get channelSearchTabMessages => 'Tin nhắn';

  @override
  String get channelSearchTabImages => 'Hình ảnh';

  @override
  String get channelSearchTabPins => 'Tin đã ghim';

  @override
  String get channelSearchTabLinks => 'Liên kết';

  @override
  String get channelSearchTabFiles => 'Tệp';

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
  String get channelHeaderSearchFilterDescFrom => 'một người dùng';

  @override
  String get channelHeaderSearchFilterDescMentions => 'một người dùng';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'liên kết, ảnh nhúng, ảnh, video, âm thanh, tệp, nhãn dán, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'một ngày hoặc phạm vi ngày';

  @override
  String get channelHeaderSearchFilterDescOn => 'một ngày hoặc phạm vi ngày';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'một ngày hoặc phạm vi ngày';

  @override
  String get channelHeaderSearchFilterDescAfter => 'một ngày hoặc phạm vi ngày';

  @override
  String get channelHeaderSearchFilterDescIn => 'một kênh';

  @override
  String get channelHeaderSearchFilterDescPinned => 'đúng hoặc sai';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'người dùng, bot hoặc webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'một tên máy chủ, ví dụ: example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'một phần của tên tệp đính kèm';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'một phần mở rộng tệp, ví dụ: png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'thời gian hoặc mức độ liên quan';

  @override
  String get channelHeaderSearchFilterDescOrder => 'tăng dần hoặc giảm dần';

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
      other: '$countString kết quả',
      one: '1 kết quả',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Lọc theo người dùng';

  @override
  String get channelDetailsSearchFilterByContent => 'Lọc theo nội dung';

  @override
  String get channelDetailsSearchSortBy => 'Sắp xếp kết quả theo';

  @override
  String get channelDetailsSearchIn => 'Tìm kiếm trong';

  @override
  String get channelDetailsSearchEmptyTitle => 'Tìm kiếm cuộc trò chuyện này';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Nhập văn bản, tác giả hoặc bộ lọc nội dung để tìm tin nhắn.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Tin nhắn đang được lập chỉ mục';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Thử lại sau khi tìm kiếm hoàn tất lập chỉ mục phạm vi này.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Không có kết quả';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Thử các cụm từ hoặc bộ lọc tìm kiếm khác.';

  @override
  String get channelDetailsMembersOnline => 'Trực tuyến';

  @override
  String get channelDetailsMembersOffline => 'Ngoại tuyến';

  @override
  String get channelDetailsMemberYou => 'Bạn';

  @override
  String get channelDetailsSearchUsersHint => 'Tìm kiếm người dùng';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Nhập để tìm kiếm thành viên';

  @override
  String get channelDetailsSearchUsersEmpty => 'Không tìm thấy người dùng nào';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Không có người dùng nào';

  @override
  String get channelDetailsDone => 'Xong';

  @override
  String get channelDetailsHasFilterPrompt => 'Hiển thị tin nhắn có chứa:';

  @override
  String get channelDetailsRetry => 'Thử lại';

  @override
  String get channelDetailsPinnedMessageTitle => 'Tin nhắn được ghim';

  @override
  String get channelDetailsSearchResultTitle => 'Kết quả tìm kiếm';

  @override
  String get channelDetailsJumpToMessage => 'Chuyển đến tin nhắn';

  @override
  String get channelDetailsUnpinMessage => 'Bỏ ghim tin nhắn';

  @override
  String get channelDetailsCopyMessageLink => 'Sao chép liên kết tin nhắn';

  @override
  String get channelDetailsCopyMessageId => 'Sao chép ID tin nhắn';

  @override
  String get channelDetailsMessageUnpinned => 'Đã bỏ ghim tin nhắn';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Cộng đồng hiện tại';

  @override
  String get channelDetailsSearchScopeCurrentDm =>
      'Tin nhắn trực tiếp hiện tại';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Tất cả cộng đồng';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Chỉ tin nhắn trực tiếp';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tất cả tin nhắn trực tiếp';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Chỉ tin nhắn trực tiếp đang mở';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Tin nhắn trực tiếp đang mở';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tất cả tin nhắn trực tiếp + cộng đồng';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Tin nhắn trực tiếp đang mở + cộng đồng';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Chỉ tìm trong cộng đồng hiện tại';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Chỉ tìm trong tin nhắn trực tiếp hiện tại';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Trong tất cả các Cộng đồng bạn đang tham gia';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Chỉ trong tất cả các tin nhắn trực tiếp bạn từng tham gia';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Trong tất cả các tin nhắn trực tiếp bạn từng tham gia';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Trong tất cả các DM bạn đang mở';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Trong tất cả các DM bạn đang mở';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Trong tất cả các tin nhắn trực tiếp bạn từng có + tất cả các Cộng đồng bạn đang tham gia';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Trong tất cả các DM bạn đang mở + tất cả các Cộng đồng bạn đang tham gia';

  @override
  String get channelDetailsSearchSortNewest => 'Mới nhất trước';

  @override
  String get channelDetailsSearchSortOldest => 'Cũ nhất trước';

  @override
  String get channelDetailsSearchSortRelevance => 'Phù hợp nhất';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Hiển thị tin nhắn gần đây nhất trước';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Hiển thị tin nhắn cũ nhất trước';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Hiển thị tin nhắn liên quan nhất trước';

  @override
  String get channelDetailsSearchContentImage => 'Tải ảnh lên';

  @override
  String get channelDetailsSearchContentVideo => 'Tải video lên';

  @override
  String get channelDetailsSearchContentAudio => 'Tải âm thanh lên';

  @override
  String get channelDetailsSearchContentFile => 'Tải tệp lên';

  @override
  String get channelDetailsSearchContentLink => 'Liên kết';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Xem trước hoặc nhúng liên kết';

  @override
  String get channelDetailsSearchContentSticker => 'Nhãn dán';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Chỉ ảnh đã tải lên';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Chỉ video đã tải lên';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Chỉ các tệp âm thanh đã tải lên';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Bất kỳ tệp đính kèm nào đã tải lên';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL được nhập trong nội dung tin nhắn';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Bản xem trước liên kết và nội dung nhúng, không phải tệp tải lên';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Nhãn dán đính kèm tin nhắn';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count loại';
  }

  @override
  String get personalNotesTitle => 'Ghi chú cá nhân';

  @override
  String get personalNotesSubtitle =>
      'Không gian riêng tư để ghi chú và nhắc nhở';

  @override
  String groupDmWelcome(String displayName) {
    return 'Chào mừng bạn đến với $displayName. Thêm bạn bè để bắt đầu cuộc trò chuyện nhóm.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Chỉnh sửa nhóm';

  @override
  String get groupDmWelcomeAddFriends => 'Thêm bạn bè vào nhóm';

  @override
  String get dmGroupInvites => 'Lời mời';

  @override
  String get groupDmEditTitle => 'Chỉnh sửa nhóm';

  @override
  String get groupDmGroupName => 'Tên nhóm';

  @override
  String get groupDmMyGroup => 'Nhóm của tôi';

  @override
  String get groupDmGroupNameMaxLength =>
      'Tên nhóm không được vượt quá 100 ký tự';

  @override
  String get groupDmGroupIcon => 'Ảnh nhóm';

  @override
  String get groupDmUploadIcon => 'Tải biểu tượng lên';

  @override
  String get groupDmChangeIcon => 'Đổi biểu tượng';

  @override
  String get groupDmRemoveIcon => 'Xóa biểu tượng';

  @override
  String get groupDmUpdated => 'Đã cập nhật nhóm';

  @override
  String get groupDmUpdateFailed => 'Không thể cập nhật nhóm. Thử lại.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Không hỗ trợ biểu tượng động. Vui lòng sử dụng ảnh tĩnh.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Không hỗ trợ biểu tượng động';

  @override
  String get groupDmIconFileTooLargeTitle => 'Tệp biểu tượng quá lớn';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Tệp biểu tượng quá lớn. Vui lòng chọn tệp có kích thước nhỏ hơn $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Định dạng biểu tượng không được hỗ trợ';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Loại tệp không được hỗ trợ.';

  @override
  String get groupDmInvalidImage => 'Hình ảnh không hợp lệ';

  @override
  String get groupDmInvalidImageBody =>
      'Hình ảnh không hợp lệ. Hãy thử ảnh khác.';

  @override
  String get groupDmAddFriends => 'Thêm';

  @override
  String get groupDmOrSendInvite => 'hoặc gửi lời mời đến một người bạn:';

  @override
  String get groupDmGenerateInviteLink => 'Tạo liên kết mời';

  @override
  String get groupDmCreateInvite => 'Tạo';

  @override
  String get groupDmInviteExpires24Hours =>
      'Lời mời của bạn sẽ hết hạn sau 24 giờ';

  @override
  String get groupDmAddFriendFailed =>
      'Không thể thêm người bạn này vào nhóm. Vui lòng thử lại.';

  @override
  String get groupDmGroupFull =>
      'Nhóm này đã đầy. Hãy xóa bớt một người trước khi thêm người khác.';

  @override
  String get groupDmRateLimited =>
      'Bạn đang thao tác quá nhanh. Vui lòng đợi một lát rồi thử lại.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Không thể tạo liên kết mời. Vui lòng thử lại.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Không thể tạo liên kết mời. Vui lòng thử lại.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Bạn không có quyền tạo lời mời trong kênh này.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Cộng đồng này đã đạt giới hạn mời.';

  @override
  String get groupDmCopyInviteFailed => 'Không thể sao chép liên kết mời';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Chỉ chủ nhóm mới có thể quản lý lời mời.';

  @override
  String get groupDmNoInvitesCreated => 'Chưa tạo lời mời nào';

  @override
  String get groupDmLoadingInvites => 'Đang tải lời mời...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Không tải được lời mời. Vui lòng thử lại.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Thu hồi lời mời này? Không thể hoàn tác.';

  @override
  String get groupDmInviteRevoked => 'Đã thu hồi lời mời';

  @override
  String get groupDmRemoveFromGroup => 'Xóa khỏi nhóm';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Xóa $userName khỏi nhóm?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Xóa';

  @override
  String get groupDmRemovedFromGroup => 'Đã xóa khỏi nhóm';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName vẫn còn trong nhóm. Hãy thử lại sau giây lát.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Được tạo bởi $name. Hết hạn sau $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Đây là phần bắt đầu của $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Nhắn tin cho bản thân';

  @override
  String channelComposerHint(String channelName) {
    return 'Nhắn tin trong #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Nhắn tin cho @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Nhắn tin cho $groupName';
  }

  @override
  String get groupDmComposerHint => 'Nhóm tin nhắn';

  @override
  String get composerHint => 'Nhắn tin';

  @override
  String get composerOpenExpressionPicker => 'Mở bộ chọn biểu tượng cảm xúc';

  @override
  String get composerShowKeyboard => 'Hiển thị bàn phím';

  @override
  String get composerCloseAttachmentPanel => 'Đóng trình chọn tệp đính kèm';

  @override
  String get composerSendMessage => 'Gửi tin nhắn';

  @override
  String get chatAttachmentPanelPhotos => 'Ảnh';

  @override
  String get chatAttachmentPanelFiles => 'Tệp';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Cần quyền truy cập thư viện ảnh';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Cho phép truy cập thư viện ảnh để duyệt và đính kèm ảnh cùng video gần đây.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Mở cài đặt';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Chỉ những ảnh và video bạn đã chọn chia sẻ mới được hiển thị ở đây.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Quản lý';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', đang gửi';

  @override
  String get messageAccessibilityFailedSuffix => ', không gửi được';

  @override
  String get messageAccessibilityAttachmentSummary => 'một tệp đính kèm';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count tệp đính kèm';
  }

  @override
  String get messageAccessibilityImageSummary => 'một ảnh';

  @override
  String get messageAccessibilityVideoSummary => 'một video';

  @override
  String get messageAccessibilityAudioSummary => 'một tệp âm thanh';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'nhãn dán $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'tệp $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'một tệp đính kèm bị ẩn';

  @override
  String get messageAccessibilityEmbedSummary => 'một nội dung nhúng';

  @override
  String get messageAccessibilityEmptySummary => 'một tin nhắn';

  @override
  String get personalNotesPrivateSpace => 'Không gian riêng tư của bạn';

  @override
  String get purgePersonalNotes => 'Xóa ghi chú cá nhân';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Thao tác này sẽ xóa vĩnh viễn mọi tin nhắn và tệp đính kèm trong ghi chú cá nhân của bạn. Thao tác này không thể hoàn tác.';

  @override
  String get purgePersonalNotesConfirmButton => 'Xóa sạch';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Đã xóa $count tin nhắn khỏi ghi chú cá nhân';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Ghi chú cá nhân vốn đã trống';

  @override
  String get purgePersonalNotesFailed => 'Không thể xóa ghi chú cá nhân';

  @override
  String get userSettingsGroupYourAccount => 'Tài khoản của bạn';

  @override
  String get userSettingsGroupBilling => 'Thanh toán';

  @override
  String get userSettingsGroupApplication => 'Ứng dụng';

  @override
  String get userSettingsGroupDeveloper => 'Nhà phát triển';

  @override
  String get userSettingsGroupStaffOnly => 'Chỉ dành cho nhân viên';

  @override
  String get userSettingsSearchPlaceholder => 'Tìm kiếm cài đặt...';

  @override
  String get userSettingsSearchClear => 'Xóa tìm kiếm';

  @override
  String get userSettingsSearchNoResults => 'Không tìm thấy cài đặt nào';

  @override
  String get userSettingsCopyLinkToSection => 'Sao chép liên kết đến phần này';

  @override
  String get userSettingsCopyLinkToPage => 'Sao chép liên kết đến trang';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Trang $productName';
  }

  @override
  String get userSettingsNavProfile => 'Hồ sơ';

  @override
  String get userSettingsNavSecurityLogin => 'Bảo mật & Đăng nhập';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Quà tặng';

  @override
  String get giftSettingsClaimAccountTitle => 'Xác nhận tài khoản';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Nhận tài khoản của bạn để đổi hoặc quản lý mã quà tặng Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Đổi quà';

  @override
  String get giftSettingsRedeemDescription =>
      'Nhập mã quà tặng để đổi Plutonium cho tài khoản của bạn.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Nhập mã quà tặng…';

  @override
  String get giftSettingsRedeemButton => 'Đổi quà';

  @override
  String get giftSettingsRedeemSuccess =>
      'Đã đổi quà thành công. Tận hưởng Plutonium của bạn.';

  @override
  String get giftSettingsPurchasedTitle => 'Quà đã mua';

  @override
  String get giftSettingsPurchasedDescription =>
      'Quản lý mã quà tặng Plutonium đã mua của bạn. Chia sẻ URL quà tặng với người đặc biệt hoặc tự mình đổi quà!';

  @override
  String get giftSettingsEmptyTitle => 'Chưa có quà nào';

  @override
  String get giftSettingsEmptyDescription =>
      'Mua quà Plutonium từ tab Plutonium để chia sẻ với bạn bè.';

  @override
  String get giftSettingsGoToPlutonium => 'Đi tới Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'Không tải được kho quà';

  @override
  String get giftSettingsLoadFailedDescription => 'Thử lại sau.';

  @override
  String get giftSettingsTryAgain => 'Thử lại';

  @override
  String get giftSettingsGiftUrl => 'URL quà tặng';

  @override
  String get giftSettingsCopy => 'Sao chép';

  @override
  String get giftSettingsCopied => 'Đã sao chép';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Đã mua $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Đã đổi $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Đã đổi bởi $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Món quà này đã được đổi';

  @override
  String get giftSettingsRedeemForYourself => 'Đổi cho bản thân';

  @override
  String get giftSettingsShareWithFriend => 'Chia sẻ với bạn bè';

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
  String get premiumMonthly => 'Hàng tháng';

  @override
  String get premiumYearly => 'Hàng năm';

  @override
  String get premiumBuyGift => 'Mua quà tặng';

  @override
  String get premiumScrollPrompt =>
      'Cuộn xuống để xem tất cả các đặc quyền đi kèm với Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Miễn phí và Plutonium';

  @override
  String get premiumFreeColumn => 'Miễn phí';

  @override
  String get premiumGiftBannerOne => 'Bạn có một mã quà tặng mới đang chờ bạn!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Bạn có $count mã quà tặng mới đang chờ bạn!';
  }

  @override
  String get premiumViewGifts => 'Xem quà';

  @override
  String get premiumReadyToUpgrade => 'Sẵn sàng nâng cấp?';

  @override
  String get premiumReadyToBuyGift => 'Sẵn sàng mua quà chưa?';

  @override
  String get premiumManageSubscription => 'Quản lý gói đăng ký';

  @override
  String get premiumRedeemGiftCode => 'Đổi mã quà tặng';

  @override
  String get premiumGiftBadge => 'Quà tặng';

  @override
  String get premiumCancelSubscriptionTitle => 'Hủy gói đăng ký?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Bạn giữ các đặc quyền của mình cho đến ngày gia hạn tiếp theo, sau đó có thời gian ân hạn 3 ngày để đăng ký lại và giữ lịch sử đăng ký của mình.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Hủy gói đăng ký';

  @override
  String get premiumPurchaseHistoryTitle => 'Lịch sử mua hàng';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Các hóa đơn gần đây của bạn. Để thay đổi phương thức thanh toán cho gói đăng ký của bạn, hãy thêm hoặc chọn một phương thức trong cổng thanh toán và đặt nó làm mặc định.';

  @override
  String get premiumManagePaymentMethods => 'Quản lý phương thức thanh toán';

  @override
  String get premiumSelfServeRefundButton => 'Hoàn tiền giao dịch gần nhất';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Khi mua, bạn đồng ý với <terms>Điều khoản dịch vụ</terms> và <privacy>Chính sách quyền riêng tư</privacy>.',
      'terms': 'Khi mua, bạn đồng ý với <terms>Điều khoản dịch vụ</terms>.',
      'other':
          'Khi mua, bạn đồng ý với <privacy>Chính sách quyền riêng tư</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Khi mua, bạn đã đồng ý với <terms>Điều khoản dịch vụ</terms> và <privacy>Chính sách quyền riêng tư</privacy>.',
      'terms': 'Khi mua, bạn đã đồng ý với <terms>Điều khoản dịch vụ</terms>.',
      'other':
          'Khi mua, bạn đã đồng ý với <privacy>Chính sách quyền riêng tư</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Điều khoản dịch vụ</terms> và <privacy>Chính sách quyền riêng tư</privacy>',
      'terms': '<terms>Điều khoản dịch vụ</terms>',
      'other': '<privacy>Chính sách quyền riêng tư</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Còn hiệu lực đến $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Đang hủy';

  @override
  String premiumCancelsOn(String date) {
    return 'Hủy vào $date. Các đặc quyền vẫn còn hiệu lực cho đến lúc đó.';
  }

  @override
  String get premiumReactivateSubscription => 'Kích hoạt lại';

  @override
  String premiumGiftedUntil(String date) {
    return 'Đã tặng đến $date. Không tự động gia hạn.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Thời gian quà tặng của bạn đã kết thúc. Hãy đăng ký để tiếp tục nhận Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Bạn sẽ bị tính phí ngay bây giờ. Thời gian quà tặng còn lại của bạn sẽ được cộng dồn vào sau thời gian đã thanh toán, vì vậy sẽ không bị mất đi.';

  @override
  String get premiumComparisonFeatureColumn => 'Tính năng';

  @override
  String get premiumDisclaimerRefund =>
      'Bạn có thể tự hoàn tiền trong vòng 3 ngày kể từ khi thanh toán, mỗi 30 ngày một lần. Hoàn tiền gói đăng ký sẽ hủy gói đó. Người mua ở EU/EEA từ bỏ quyền hủy hợp đồng trong 14 ngày khi thanh toán để truy cập nội dung ngay lập tức. Hãy dùng nút hoàn tiền trong ứng dụng thay vì yêu cầu bồi hoàn. Yêu cầu bồi hoàn có thể hạn chế vĩnh viễn tài khoản của bạn. Stripe xử lý thanh toán an toàn. Chúng tôi không bao giờ thấy toàn bộ số thẻ của bạn.';

  @override
  String get premiumTermsOfService => 'Điều khoản dịch vụ';

  @override
  String get premiumPrivacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get premiumCheckoutStartFailedTitle => 'Không thể bắt đầu thanh toán';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Đã xảy ra lỗi khi bắt đầu thanh toán. Vui lòng thử lại sau giây lát.';

  @override
  String get premiumPlanUnavailable =>
      'Gói này không khả dụng. Hãy liên hệ bộ phận hỗ trợ.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Gói này không khả dụng. Hãy liên hệ quản trị viên của máy chủ này.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Giá trong phiên bản ứng dụng này cao hơn một chút vì $percent của mỗi khoản thanh toán được dùng cho chi phí phân phối ứng dụng.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Hoàn tất thanh toán';

  @override
  String get premiumCompletePaymentBody =>
      'Bạn sẽ được chuyển hướng đến Stripe để hoàn tất thanh toán. Quay lại Fluxer sau khi hoàn tất.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Chọn phương thức thanh toán';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Thanh toán bằng Pix tự động để ủy quyền các khoản phí định kỳ trực tiếp từ ngân hàng Brazil của bạn. Hoặc chọn sử dụng thẻ để nhập thẻ tín dụng trên màn hình tiếp theo của Stripe.';

  @override
  String get premiumUsePix => 'Sử dụng Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Thanh toán bằng UPI để thiết lập ủy quyền điện tử tuân thủ RBI từ ngân hàng Ấn Độ của bạn. Hoặc chọn sử dụng thẻ để nhập thẻ tín dụng trên màn hình tiếp theo của Stripe.';

  @override
  String get premiumUseUpi => 'Sử dụng UPI';

  @override
  String get premiumUseCard => 'Dùng thẻ';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Không thể mở cổng thanh toán';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Đã xảy ra lỗi khi mở cổng thanh toán. Vui lòng thử lại sau giây lát.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Bạn đã là Visionary rồi';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary đã bao gồm quyền truy cập vĩnh viễn, nên bạn không cần đăng ký định kỳ. Bạn vẫn có thể mua quà tặng cho người khác.';

  @override
  String get premiumExistingSubscriptionTitle => 'Gói đăng ký đã tồn tại';

  @override
  String get premiumExistingSubscriptionBody =>
      'Chúng tôi tìm thấy một gói đăng ký Fluxer Plutonium hiện có cho tài khoản này. Quản lý gói đăng ký đó trong cổng thanh toán bảo mật để cập nhật chi tiết thanh toán hoặc kiểm tra trạng thái gia hạn. Nếu bạn vừa thanh toán, hãy đợi một phút và mở lại trang này.';

  @override
  String get premiumPurchasesDisabledTitle =>
      'Tính năng mua hàng không khả dụng';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Giao dịch đã bị tắt cho tài khoản này. Liên hệ $supportEmail nếu bạn thấy có gì đó không đúng.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Giao dịch đã bị tắt cho tài khoản này. Liên hệ quản trị viên của máy chủ này nếu bạn thấy có gì đó không đúng.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Xác nhận tài khoản của bạn để mua Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Bạn cần xác minh email trước khi có thể mua Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Cộng đồng';

  @override
  String get premiumPerkMessageCharacterLimit => 'Giới hạn ký tự tin nhắn';

  @override
  String get premiumPerkFileUploadSize => 'Kích thước tệp tải lên';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Dùng biểu tượng cảm xúc động';

  @override
  String get premiumPerkVideoQuality => 'Chất lượng video';

  @override
  String get premiumPerkAnimatedAvatarsBanners => 'Ảnh đại diện & ảnh bìa động';

  @override
  String get premiumPerkEarlyAccess => 'Truy cập sớm các tính năng mới';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Lên đến 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly hoặc $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'hoặc';

  @override
  String get storePlutoniumManageHeading => 'Gói đăng ký của bạn';

  @override
  String get storePlutoniumCompareProfile =>
      'Một hồ sơ riêng cho mỗi cộng đồng';

  @override
  String get storePlutoniumCompareBadge =>
      'Huy hiệu người đăng ký trên hồ sơ của bạn';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Hình nền cuộc gọi video bạn có thể lưu';

  @override
  String get storePlutoniumCompareCommunities =>
      'Cộng đồng bạn có thể tham gia';

  @override
  String get storePlutoniumCompareCharacters => 'Ký tự trong một tin nhắn';

  @override
  String get storePlutoniumCompareUpload => 'Tệp lớn nhất bạn có thể tải lên';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Sử dụng biểu tượng cảm xúc động trong tin nhắn';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Sử dụng biểu tượng cảm xúc và nhãn dán tùy chỉnh trong mọi cộng đồng';

  @override
  String get storePlutoniumCompareAvatar => 'Ảnh đại diện và banner hồ sơ động';

  @override
  String get storePlutoniumCompareThemes => 'Chủ đề tùy chỉnh cho ứng dụng';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Tìm hiểu thêm về Visionary.';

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
      'Biểu tượng cảm xúc và nhãn dán tùy chỉnh trong mọi cuộc trò chuyện';

  @override
  String get storePlutoniumHighlightProfile =>
      'Hồ sơ động, huy hiệu và số tùy chỉnh gồm 4 chữ số';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Một hồ sơ riêng cho mỗi cộng đồng';

  @override
  String get storePlutoniumHighlightsMore => 'Và nhiều hơn nữa';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Tự động gia hạn qua Google Play cho đến khi bạn hủy.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Tự động gia hạn qua App Store cho đến khi bạn hủy.';

  @override
  String get storePlutoniumAppleEula =>
      'Điều khoản sử dụng tiêu chuẩn của Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Khôi phục giao dịch mua';

  @override
  String get storePlutoniumRestoreDone =>
      'Đã khôi phục gói đăng ký Plutonium của bạn.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Không có gói đăng ký Plutonium nào để khôi phục cho Apple Account này.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Không thể khôi phục giao dịch mua. Hãy thử lại sau giây lát.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Bạn đã có gói đăng ký Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account trên thiết bị này đã thanh toán Plutonium cho một tài khoản Fluxer khác.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Chưa thêm được Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store đã xác nhận giao dịch mua của bạn, nhưng không thể thêm Plutonium vào tài khoản này. Nhấn \"Khôi phục giao dịch mua\" để thử lại, hoặc liên hệ bộ phận hỗ trợ nếu vẫn không được.';

  @override
  String get storePlutoniumWaiting =>
      'Đã nhận giao dịch mua. Plutonium sẽ hiển thị ở đây sau khi được kích hoạt.';

  @override
  String get storePlutoniumApprovalPending =>
      'Giao dịch mua của bạn đang chờ phê duyệt. Plutonium sẽ được thêm vào tài khoản của bạn sau khi được phê duyệt.';

  @override
  String get storePlutoniumLoadFailed =>
      'Không thể tải các gói Plutonium. Hãy kiểm tra kết nối và thử lại.';

  @override
  String get storePlutoniumRetry => 'Thử lại';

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
      'Visionary đã bao gồm quyền truy cập vĩnh viễn, vì vậy không cần gói đăng ký định kỳ.';

  @override
  String get userSettingsNavPrivacyDashboard =>
      'Bảng điều khiển quyền riêng tư';

  @override
  String get userSettingsNavAuthorizedApps => 'Ứng dụng được ủy quyền';

  @override
  String get userSettingsNavBlockedUsers => 'Người dùng bị chặn';

  @override
  String get userSettingsNavLinkedDevices => 'Thiết bị đã liên kết';

  @override
  String get userSettingsNavConnections => 'Kết nối';

  @override
  String get userSettingsNavLookAndFeel => 'Giao diện';

  @override
  String get userSettingsNavAccessibility => 'Trợ năng';

  @override
  String get userSettingsNavChat => 'Trò chuyện';

  @override
  String get userSettingsNavAudioAndVideo => 'Âm thanh & video';

  @override
  String get userSettingsNavShortcuts => 'Phím tắt';

  @override
  String get audioAndVideoAudioSectionTitle => 'Âm thanh';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Cài đặt micro, loa và xử lý giọng nói của bạn.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Cấu hình chất lượng camera và chia sẻ màn hình của bạn.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Hành vi khi đang gọi';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kiểm soát các lời nhắc xác nhận trong các cuộc gọi thoại và video.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Thiết bị đầu vào';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Thiết bị đầu ra';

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
  String get audioAndVideoDefaultDeviceLabel => 'Mặc định';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Sử dụng loa';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Khi tắt, âm thanh sẽ phát qua tai nghe hoặc tai nghe được kết nối.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Âm lượng đầu vào';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Âm lượng đầu ra';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Xử lý giọng nói';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Tập trung giọng nói';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Được đề xuất. Xử lý âm thanh micrô để giọng nói rõ ràng hơn.';

  @override
  String get audioAndVideoDirectInputLabel => 'Đầu vào trực tiếp';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Gửi âm thanh của bạn nguyên bản. Tốt nhất nếu bạn đang dùng phần mềm âm thanh bên ngoài.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Tùy chỉnh';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Tự điều chỉnh từng cài đặt: khử tiếng ồn, loại bỏ tiếng vọng và độ lợi.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Khử tiếng ồn';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Không';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Khử tiếng vọng';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Tự động điều chỉnh độ lợi';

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
  String get audioAndVideoMicTestSectionTitle => 'Kiểm tra mic';

  @override
  String get audioAndVideoMicTestStartLabel => 'Bắt đầu kiểm tra micrô';

  @override
  String get audioAndVideoMicTestStopLabel => 'Dừng kiểm tra micrô';

  @override
  String get audioAndVideoCameraLabel => 'Máy ảnh';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Phản chiếu camera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Chất lượng camera';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Chất lượng chia sẻ màn hình';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Tốc độ khung hình';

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
      'Không hỏi khi ẩn camera của tôi';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Không hỏi khi ẩn chia sẻ màn hình của tôi';

  @override
  String get userSettingsNavNotifications => 'Thông báo';

  @override
  String get notificationsGeneralSectionTitle => 'Chung';

  @override
  String get notificationsEnableNotificationsLabel => 'Bật thông báo';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Nhận thông báo khi bạn có tin nhắn. Bạn có thể cần cho phép $productName gửi thông báo trong cài đặt thiết bị của mình. Để kiểm soát thông báo cho từng kênh/cộng đồng, hãy mở cài đặt thông báo từ menu của cộng đồng.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Bật thông báo trên máy tính';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Sử dụng trung tâm thông báo của hệ điều hành. Để kiểm soát thông báo cho từng kênh/cộng đồng, nhấp chuột phải vào biểu tượng cộng đồng và mở cài đặt thông báo.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Thời gian không hoạt động trước khi nhận thông báo đẩy';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName sẽ không gửi thông báo đẩy đến thiết bị di động của bạn khi bạn đang sử dụng máy tính. Chọn khoảng thời gian bạn cần không hoạt động trên máy tính trước khi nhận được thông báo đẩy.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute phút';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Tùy chọn nhắc đến';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Tùy chọn nhắc đến khi trả lời';

  @override
  String get notificationsMentionNoPreferenceName => 'Không có ưu tiên';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Ưu tiên @nhắc đến';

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
      'Ưu tiên không @nhắc đến';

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
      'Thông báo chuyển văn bản thành giọng nói';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Bật phát giọng nói cho /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Cho phép /tts đọc to tin nhắn của bạn. Tắt cài đặt này sẽ giữ các lệnh đó dưới dạng văn bản thông thường.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Điều chỉnh tốc độ phát trong ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Trợ năng';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'Tự động đọc tin nhắn';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Chuyển đổi nội dung đến thành giọng nói, bất kể nội dung đó có đến từ /tts hay không.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Mọi kênh';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Đọc to mọi tin nhắn đến, bất kể bạn đang mở kênh nào.';

  @override
  String get notificationsTtsModeCurrentChannelName =>
      'Chỉ kênh đang hoạt động';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Chỉ đọc kênh bạn đang xem. Tính năng đọc sẽ chuyển theo bạn khi bạn đổi kênh.';

  @override
  String get notificationsTtsModeNeverName => 'Không bao giờ tự động';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Giữ im lặng trừ khi có người chạy lệnh /tts thủ công.';

  @override
  String get notificationsTtsModeAriaLabel => 'Đọc to tất cả tin nhắn';

  @override
  String get notificationsSoundsSectionTitle => 'Âm thanh';

  @override
  String get notificationsMasterVolumeLabel => 'Âm lượng chính';

  @override
  String get notificationsMasterVolumeDescription =>
      'Đặt mức âm lượng cho mọi hiệu ứng âm thanh. Các tùy chỉnh riêng cho từng âm thanh sẽ bỏ qua cài đặt này.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Đặt lại về âm lượng mặc định';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Tắt tất cả âm thanh thông báo';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Cài đặt âm thanh thông báo hiện có của bạn sẽ được giữ nguyên.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Hiển thị nhiều hiệu ứng âm thanh hơn';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Hiển thị ít hiệu ứng âm thanh hơn';

  @override
  String get notificationsPreviewSound => 'Nghe thử âm thanh';

  @override
  String get notificationsPerSoundVolumeTitle => 'Âm lượng từng âm thanh';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Đặt âm lượng tùy chỉnh cho từng âm thanh. Các âm thanh không có cài đặt riêng sẽ theo âm lượng chính.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Số lượng ghi đè âm lượng tùy chỉnh đang áp dụng: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Theo cài đặt chung • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Đặt lại $label về âm lượng chính';
  }

  @override
  String get notificationsResetAllOverrides => 'Đặt lại tất cả ghi đè';

  @override
  String notificationsMuteSound(String label) {
    return 'Tắt âm thanh thông báo cho $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Bật âm thanh thông báo cho $label';
  }

  @override
  String get notificationsSoundMessage => 'Thông báo tin nhắn cộng đồng';

  @override
  String get notificationsSoundDirectMessage => 'Thông báo tin nhắn trực tiếp';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Thông báo tin nhắn kênh hiện tại';

  @override
  String get notificationsSoundMute => 'Tắt micrô';

  @override
  String get notificationsSoundUnmute => 'Bật micrô';

  @override
  String get notificationsSoundDeaf => 'Tắt tiếng nghe';

  @override
  String get notificationsSoundUndeaf => 'Bật tiếng nghe';

  @override
  String get notificationsSoundUserJoin => 'Người dùng tham gia kênh';

  @override
  String get notificationsSoundUserLeave => 'Người dùng rời kênh';

  @override
  String get notificationsSoundUserMove => 'Người dùng đã chuyển kênh';

  @override
  String get notificationsSoundViewerJoin =>
      'Người xem tham gia luồng trực tiếp';

  @override
  String get notificationsSoundViewerLeave =>
      'Người xem rời khỏi luồng trực tiếp';

  @override
  String get notificationsSoundVoiceDisconnect => 'Đã ngắt kết nối thoại';

  @override
  String get notificationsSoundIncomingRing => 'Cuộc gọi đến';

  @override
  String get notificationsSoundCameraOn => 'Bật camera';

  @override
  String get notificationsSoundCameraOff => 'Tắt camera';

  @override
  String get notificationsSoundScreenShareStart => 'Bắt đầu chia sẻ màn hình';

  @override
  String get notificationsSoundScreenShareStop => 'Dừng chia sẻ màn hình';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Không thể cập nhật thời gian chờ thông báo đẩy. Thử lại.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Không thể cập nhật tùy chọn đề cập. Thử lại.';

  @override
  String get notificationsPermissionDeniedTitle => 'Đã chặn thông báo';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Không thể bật thông báo. Vui lòng cho phép quyền thông báo để tiếp tục.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Nhà cung cấp thông báo đẩy';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Bộ phân phối';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Chưa chọn';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Chọn bộ phân phối';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Đổi bộ phân phối thông báo đẩy';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Cổng';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel =>
      'Máy chuyển tiếp Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Đang dùng';

  @override
  String get notificationsPushDeliveryRelayOff => 'Tắt';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Không dùng';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Bộ chuyển tiếp thông báo đẩy';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider chỉ gửi thông báo đẩy qua dịch vụ của riêng họ, nên thông báo cho thiết bị này đi qua bộ chuyển tiếp của Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Dùng bộ chuyển tiếp đẩy của Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Tắt tùy chọn này sẽ xóa đăng ký đẩy của thiết bị, nên thiết bị sẽ ngừng nhận thông báo đẩy.';

  @override
  String get pushRelayConsentTitle => 'Bộ chuyển tiếp thông báo đẩy';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider chỉ gửi thông báo đẩy qua dịch vụ của riêng họ, nên thông báo cho thiết bị này đi qua bộ chuyển tiếp của Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Đồng ý với ';

  @override
  String get pushRelayConsentNoticeLink =>
      'thông báo quyền riêng tư của bộ chuyển tiếp đẩy';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' để bật thông báo đẩy trên thiết bị này. Bạn chỉ cần đồng ý một lần cho mỗi thiết bị.';

  @override
  String get pushRelayConsentAgree => 'Đồng ý và tiếp tục';

  @override
  String get pushRelayConsentDecline => 'Để sau';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Ngôn ngữ & Thời gian';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Ngôn ngữ giao diện';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Chọn ngôn ngữ được sử dụng trong ứng dụng';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Định dạng thời gian';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Chọn cách hiển thị thời gian trong ứng dụng';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Chọn định dạng thời gian';

  @override
  String get languageAndTimeTimeFormatAuto => 'Tự động';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 giờ';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 giờ';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Định dạng giờ theo ngôn ngữ ứng dụng: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Định dạng giờ của hệ thống: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Dùng ngôn ngữ hệ thống cho định dạng thời gian';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Không cập nhật được định dạng thời gian';

  @override
  String get userSettingsNavDefaultApps => 'Ứng dụng mặc định';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Trình duyệt web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Chọn trình duyệt nào sẽ mở khi bạn nhấn vào một liên kết.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Nếu một ứng dụng đã được cài đặt cho một trang web, các liên kết sẽ mở trong ứng dụng đó trước.';

  @override
  String get defaultAppsWebBrowserInApp => 'Trình duyệt trong ứng dụng';

  @override
  String get defaultAppsWebBrowserExternal => 'Trình duyệt ngoài';

  @override
  String get userSettingsNavAppIcon => 'Biểu tượng ứng dụng';

  @override
  String get appIconSectionTitle => 'Biểu tượng ứng dụng';

  @override
  String get appIconSectionDescription =>
      'Chọn biểu tượng xuất hiện trên màn hình chính của bạn.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Chọn biểu tượng xuất hiện trên màn hình chính của bạn. Đổi biểu tượng sẽ khởi động lại ứng dụng.';

  @override
  String get appIconAndroidChangeTitle => 'Đổi biểu tượng ứng dụng?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer sẽ khởi động lại để áp dụng biểu tượng mới trên màn hình chính.';

  @override
  String get appIconAndroidChangeConfirm => 'Đổi biểu tượng';

  @override
  String get appIconOptionDefault => 'Mặc định';

  @override
  String get appIconOptionStarfield => 'Bầu trời sao';

  @override
  String get appIconOptionSweden => 'Thụy Điển';

  @override
  String get appIconOptionGreyscale => 'Thang xám';

  @override
  String get appIconOptionRainbow => 'Cầu vồng';

  @override
  String get appIconOptionWaves => 'Sóng';

  @override
  String get appIconOptionChromaticAberration => 'Quang sai màu';

  @override
  String get appIconOptionDefaultBrutalist => 'Thô mộc';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalist thang xám';

  @override
  String get appIconUnsupported =>
      'Thay đổi biểu tượng ứng dụng không khả dụng trên thiết bị này.';

  @override
  String get userSettingsNavAdvanced => 'Nâng cao';

  @override
  String get advancedPerformanceReportingTitle => 'Báo cáo hiệu suất';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Giúp Fluxer sửa lỗi trong ứng dụng này bằng cách chia sẻ dữ liệu sự cố và hiệu năng. Tính năng này mặc định đang tắt.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Gửi báo cáo sự cố và hiệu suất';

  @override
  String get advancedCrashReportingDescription =>
      'Báo cáo được gửi tới hệ thống theo dõi lỗi của Fluxer, kể cả khi bạn đăng nhập vào máy chủ khác. Báo cáo được liên kết với một ID ngẫu nhiên của lượt cài đặt này và không bao gồm ID tài khoản của bạn, tên máy chủ hay nội dung tin nhắn.';

  @override
  String get observabilityReportingConsentTitle => 'Giúp sửa lỗi sự cố';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer đã đóng đột ngột. Gửi báo cáo sự cố giúp chúng tôi tìm và sửa vấn đề nhanh hơn.';

  @override
  String get observabilityReportingConsentBody =>
      'Báo cáo bao gồm nhật ký sự cố, lỗi, dữ liệu hiệu suất, thời gian của các yêu cầu mạng, cùng các màn hình và thao tác chạm dẫn đến sự cố, được liên kết với một ID ngẫu nhiên cho bản cài đặt này. Báo cáo không bao giờ chứa nội dung tin nhắn và chỉ được gửi đến hệ thống theo dõi lỗi riêng của Fluxer. Bạn có thể tắt tính năng này bất cứ lúc nào.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Để bật sau, hãy mở Cài đặt → Nâng cao → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Gửi báo cáo sự cố';

  @override
  String get observabilityReportingConsentDecline => 'Không hỏi lại';

  @override
  String get observabilityReportingConsentNotNow => 'Để sau';

  @override
  String get advancedSettingsConfigure => 'Cấu hình';

  @override
  String get advancedSettingsCategoryPrivacy => 'Quyền riêng tư';

  @override
  String get advancedSettingsCategoryAppearance => 'Giao diện';

  @override
  String get advancedSettingsCategoryAccessibility => 'Trợ năng';

  @override
  String get advancedSettingsCategoryChat => 'Trò chuyện';

  @override
  String get advancedSettingsCategoryMedia => 'Phương tiện';

  @override
  String get advancedSettingsCategoryVoice => 'Thoại';

  @override
  String get advancedSettingsCategoryDeveloper => 'Nhà phát triển';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'Bật chọn văn bản';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Cho phép chọn văn bản trong ứng dụng';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Bật hình thu nhỏ khi tua video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Hình thu nhỏ hoặc khung hình trực tiếp khi tua video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Phản hồi rung';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Phản hồi rung khi chạm và thực hiện hành động. Sẽ không đồng bộ hóa trên các thiết bị.';

  @override
  String get advancedSettingShowNekoLabel => 'Hiện Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Mèo Neko đuổi theo con trỏ chuột của bạn';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Hiển thị Neko trên ô nhập tin nhắn của bạn';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Hoạt ảnh thu phóng khi khởi động';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Thu nhỏ logo khi rời khỏi màn hình chờ';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Câu trích dẫn trên màn hình chờ';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Hiển thị một câu trích dẫn ngẫu nhiên trên màn hình chờ. Không đồng bộ giữa các thiết bị.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Gợi ý bàn phím';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Gợi ý phím tắt trong chú giải công cụ';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Hành vi khi tham gia kênh thoại';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Xác nhận hoặc nhấp đúp để tham gia kênh thoại cộng đồng';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Yêu cầu nhấp đúp để vào kênh thoại';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Xác nhận trước khi vào kênh thoại';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Tự động gửi ảnh GIF khi được chọn';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Tự động gửi ảnh GIF từ bộ chọn mà không cần xác nhận';

  @override
  String get advancedSettingMediaButtonsLabel => 'Nút phương tiện';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Tùy chỉnh các nút và chỉ báo hiển thị trên tệp media đính kèm và nội dung nhúng';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Tải lên tệp đính kèm trước khi gửi';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Bắt đầu tải lên các tệp đính kèm ngay khi chúng được thêm vào ô nhập liệu tin nhắn';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Xóa tham số theo dõi khỏi URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Tự động xóa tham số theo dõi khỏi URL trong tin nhắn bạn gửi';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Tin cậy tất cả liên kết bên ngoài';

  @override
  String get advancedSettingSearchEnginesLabel => 'Công cụ tìm kiếm';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Cấu hình các công cụ tìm kiếm được sử dụng khi chọn văn bản';

  @override
  String get advancedSettingTranslatorsLabel => 'Công cụ dịch';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Cấu hình các nhà cung cấp dịch thuật được sử dụng khi chọn văn bản';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Tìm kiếm hình ảnh ngược';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Nhà cung cấp tìm kiếm hình ảnh ngược';

  @override
  String get advancedSettingMessageActionBarLabel => 'Thanh tác vụ tin nhắn';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Tùy chỉnh thanh hành động hiển thị khi di chuột qua tin nhắn';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Tự động hoàn tất biểu cảm';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Chọn nội dung hiển thị khi bạn nhập dấu hai chấm trong ô nhập tin nhắn';

  @override
  String get advancedSettingInputButtonsLabel => 'Nút nhập tin nhắn';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Chọn các nút hiển thị trong ô nhập tin nhắn';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Cuộn xuống cuối khi gửi tin nhắn';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Chọn cách khung trò chuyện di chuyển sau khi bạn gửi tin nhắn';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Bỏ qua xác nhận \"Đánh dấu tất cả đã đọc\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Đánh dấu tất cả kênh chưa đọc trong hộp thư đến là đã đọc ngay lập tức, không cần xác nhận';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Ẩn các kênh đã tắt tiếng theo mặc định';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Ẩn các kênh đã tắt tiếng khỏi thanh bên cộng đồng';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Hiển thị chỉ báo GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Hiển thị chỉ báo hết hạn tệp đính kèm';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Hiện nút xoá';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Hiện nút tải xuống';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel => 'Hiển thị nút tắt nhúng';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Hiển thị thanh tác vụ tin nhắn';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'Chỉ hiển thị nút thêm';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Hiện cảm xúc nhanh';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Bật Shift để mở rộng';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Hiển thị biểu tượng cảm xúc mặc định trong gợi ý biểu cảm';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Hiển thị biểu tượng cảm xúc tùy chỉnh trong tự động hoàn tất biểu cảm';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Hiển thị nhãn dán trong gợi ý biểu cảm';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Hiện nút GIF';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Hiện nút nhãn dán';

  @override
  String get advancedSettingShowEmojiButtonLabel =>
      'Hiện nút biểu tượng cảm xúc';

  @override
  String get advancedSettingShowSendButtonLabel => 'Hiện nút gửi';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Hiển thị cảnh báo thiết bị mới';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Hỏi khi phát hiện thiết bị âm thanh mới';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Điều khiển âm lượng kết nối';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Hiển thị thanh trượt âm lượng người tham gia theo từng thiết bị trong menu thoại';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Hành vi xem trước chia sẻ màn hình';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Hành vi của xem trước, cửa sổ riêng và hình thu nhỏ luồng phát';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec chia sẻ màn hình';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec video để chia sẻ màn hình';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Tự động (được khuyến nghị)';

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
      'Tạm dừng xem trước chia sẻ màn hình của tôi khi chạy nền';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Ẩn hình thu nhỏ xem trước luồng của tôi';

  @override
  String get advancedSettingDeveloperModeLabel => 'Bật chế độ nhà phát triển';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Bật chế độ nhà phát triển';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Công cụ tìm kiếm mặc định';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Chọn công cụ tìm kiếm mặc định khi bạn tìm kiếm văn bản đã chọn.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Công cụ tìm kiếm tích hợp';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Bật hoặc tắt các công cụ tìm kiếm tích hợp. Các công cụ được bật sẽ xuất hiện trong menu ngữ cảnh tin nhắn khi bạn chọn văn bản.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Công cụ tìm kiếm tùy chỉnh';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Thêm công cụ tìm kiếm của riêng bạn với một mẫu URL tùy chỉnh. Sử dụng \'$query\' làm trình giữ chỗ cho văn bản tìm kiếm.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Thêm công cụ tìm kiếm';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Bật ít nhất một công cụ tìm kiếm bên dưới.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Xóa công cụ tìm kiếm';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Trình dịch mặc định';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Chọn trình dịch mặc định khi dịch văn bản đã chọn.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Trình dịch tích hợp';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Bật hoặc tắt trình dịch tích hợp. Trình dịch đã bật sẽ xuất hiện trong menu ngữ cảnh tin nhắn khi bạn chọn văn bản.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Trình dịch tùy chỉnh';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Thêm trình dịch của riêng bạn với một mẫu URL tùy chỉnh. Sử dụng \'$query\' làm trình giữ chỗ cho văn bản cần dịch.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Thêm trình dịch';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Bật ít nhất một trình dịch bên dưới.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Xóa trình dịch';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Tìm kiếm hình ảnh ngược mặc định';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Chọn dịch vụ tìm kiếm hình ảnh ngược được dùng làm mặc định khi tìm kiếm một hình ảnh.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Tìm kiếm hình ảnh ngược tích hợp';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Bật hoặc tắt các nhà cung cấp tìm kiếm hình ảnh ngược tích hợp. Các nhà cung cấp đã bật sẽ xuất hiện trong tùy chọn của hình ảnh.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Tìm kiếm hình ảnh ngược tùy chỉnh';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Thêm nhà cung cấp tìm kiếm hình ảnh đảo ngược của riêng bạn với một mẫu URL tùy chỉnh. Sử dụng \'$url\' làm trình giữ chỗ cho URL hình ảnh.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Thêm tìm kiếm hình ảnh ngược';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Tìm kiếm bằng $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Dịch bằng $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Bật ít nhất một nhà cung cấp tìm kiếm hình ảnh ngược bên dưới.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Xóa tìm kiếm hình ảnh ngược';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Thêm công cụ tìm kiếm';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Chỉnh sửa công cụ tìm kiếm';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Thêm nhà cung cấp dịch thuật';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Chỉnh sửa nhà cung cấp dịch thuật';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Thêm công cụ tìm kiếm hình ảnh ngược';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Chỉnh sửa công cụ tìm kiếm hình ảnh ngược';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Tên';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Mẫu URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Công cụ tìm kiếm của tôi';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Trình dịch của tôi';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Tìm kiếm hình ảnh ngược của tôi';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Sử dụng \'$query\' để chèn văn bản tìm kiếm.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Sử dụng \'$query\' để chèn văn bản cần dịch.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Sử dụng \'$url\' để chèn URL ảnh.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Tên là bắt buộc.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'Cần có mẫu URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Mẫu URL phải chứa trình giữ chỗ \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Mẫu URL phải chứa placeholder \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Mẫu URL phải là một URL hợp lệ.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Thêm';

  @override
  String get advancedSettingEditSearchProviderAction => 'Chỉnh sửa';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Xóa';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Bạn có chắc chắn muốn xóa $engineName không?';
  }

  @override
  String get userSettingsNavApplications => 'Ứng dụng';

  @override
  String get userSettingsNavAppLogs => 'Nhật ký ứng dụng';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Chính sách quyền riêng tư của ứng dụng Fluxer';

  @override
  String get userSettingsTitle => 'Cài đặt';

  @override
  String get userSettingsCopyAppInfo => 'Sao chép thông tin ứng dụng';

  @override
  String get userSettingsNavDeveloperTools => 'Công cụ nhà phát triển';

  @override
  String get userSettingsNavLimitsConfig => 'Cấu hình giới hạn';

  @override
  String get userSettingsNavFeatureFlags => 'Cờ tính năng';

  @override
  String get userSettingsNavHelp => 'Trợ giúp và hỗ trợ';

  @override
  String get userSettingsNavWhatsNew => 'Có gì mới';

  @override
  String get userSettingsJoinFluxerLabs => 'Tham gia Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Gửi phản hồi';

  @override
  String get userSettingsNavAppLicenses => 'Giấy phép ứng dụng';

  @override
  String get userSettingsAppLicensesDescription =>
      'Phần mềm mã nguồn mở được sử dụng trong ứng dụng này. Ứng dụng này được xây dựng bằng Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Không thể tải danh sách giấy phép ứng dụng.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giấy phép',
      one: '1 giấy phép',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Đăng xuất';

  @override
  String get userSettingsLogOutConfirmTitle => 'Đăng xuất?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Bạn có thể đăng nhập lại bất cứ lúc nào.';

  @override
  String get quickSwitcherTabSearch => 'Tìm kiếm';

  @override
  String get quickSwitcherTabFriends => 'Bạn bè';

  @override
  String get quickSwitcherSearchPlaceholder => 'Tìm kênh, người hoặc cộng đồng';

  @override
  String get quickSwitcherSearchFriends => 'Tìm bạn bè';

  @override
  String get quickSwitcherNoMatchesFound => 'Không tìm thấy kết quả nào';

  @override
  String get quickSwitcherEmptyHint =>
      'Thử tên khác hoặc dùng tiền tố @ / # / ! / * để lọc kết quả.';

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
  String get quickSwitcherSectionPeople => 'Mọi người';

  @override
  String get quickSwitcherSectionTextChannels => 'Kênh văn bản';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Kênh thoại';

  @override
  String get quickSwitcherSectionCommunities => 'Cộng đồng';

  @override
  String get quickSwitcherHomeLabel => 'Trang chủ';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Tin nhắn trực tiếp';

  @override
  String get quickSwitcherUserSettingsLabel => 'Cài đặt người dùng';

  @override
  String get quickSwitcherNotificationsLabel => 'Thông báo';

  @override
  String get quickSwitcherBookmarksLabel => 'Tin nhắn đã lưu';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Bỏ lưu tin nhắn';

  @override
  String get savedMessagesAddedToast => 'Đã thêm vào tin nhắn đã lưu';

  @override
  String get savedMessagesRemovedToast => 'Đã xóa khỏi tin nhắn đã lưu';

  @override
  String get quickSwitcherMentionsLabel => 'Lượt nhắc đến';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Chưa có bạn bè nào';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Thêm bạn bè để bắt đầu.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Không có người bạn nào khớp với tìm kiếm đó';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Thử một tên khác.';

  @override
  String get uiClose => 'Đóng';

  @override
  String get chatJumpToBottom => 'Nhảy đến cuối';

  @override
  String get chatUnreadDividerNew => 'Mới';

  @override
  String get uiConfirm => 'Xác nhận';

  @override
  String get uiUnderstood => 'Đã hiểu';

  @override
  String get uiLoading => 'Đang tải';

  @override
  String get uiSearch => 'Tìm kiếm';

  @override
  String get uiStartCall => 'Bắt đầu cuộc gọi';

  @override
  String get uiStartVideoCall => 'Bắt đầu cuộc gọi video';

  @override
  String get uiPlay => 'Phát';

  @override
  String get uiPause => 'Tạm dừng';

  @override
  String get uiDownload => 'Tải xuống';

  @override
  String get uiMoreActions => 'Thao tác khác';

  @override
  String get uiUnsavedChanges => 'Thay đổi chưa lưu';

  @override
  String get uiReset => 'Đặt lại';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Mở bảng chọn màu';

  @override
  String get uiSelectPlaceholder => 'Chọn';

  @override
  String get uiSearchPlaceholder => 'Tìm kiếm';

  @override
  String get uiNoOptionsFound => 'Không tìm thấy tùy chọn nào';

  @override
  String get uiDismissNotification => 'Tắt thông báo';

  @override
  String get uiColorPickerTitle => 'Bộ chọn màu';

  @override
  String get mentionConfirmTitle => 'Nhắc đến mọi người?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Thao tác này sẽ thông báo cho $count thành viên. Tiếp tục?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Thao tác này sẽ thông báo cho $count thành viên đang trực tuyến. Tiếp tục?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Thao tác này sẽ thông báo cho $count thành viên có vai trò $roleName. Tiếp tục?';
  }

  @override
  String get mentionConfirmButton => 'Nhắc đến';

  @override
  String get composerEmojiUnavailable =>
      'Bạn không thể dùng biểu tượng cảm xúc đó ở đây.';

  @override
  String get instanceUrlLabel => 'URL của máy chủ';

  @override
  String get instanceUrlPlaceholder =>
      'Nhập URL của máy chủ (ví dụ: fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Sử dụng fluxer.com cho máy chủ chính thức hoặc URL chính xác của máy chủ tự lưu trữ.';

  @override
  String get resetToDefaultInstance => 'Đặt lại về Fluxer';

  @override
  String get instanceConnect => 'Kết nối';

  @override
  String get instanceConnecting => 'Đang kết nối…';

  @override
  String get instanceConnectFailed => 'Không thể kết nối tới máy chủ';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Không thể kết nối tới $domain. Vui lòng thử lại.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Không thể đọc cấu hình của máy chủ này. Hãy kiểm tra địa chỉ rồi thử lại.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Máy chủ này đã lỗi thời so với ứng dụng. Hãy nhờ người quản lý $domain cập nhật Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain đang chạy phiên bản Fluxer mới hơn ứng dụng này. Hãy cập nhật ứng dụng rồi thử lại.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain không dùng kết nối bảo mật (https). Fluxer chỉ kết nối qua http đến các máy chủ trong mạng cục bộ của bạn.';
  }

  @override
  String get instanceCompatibilityTitle => 'Không thể dùng máy chủ này';

  @override
  String get instanceCompatibilityRetry => 'Thử lại';

  @override
  String get instanceCompatibilityUpdateApp => 'Cập nhật ứng dụng';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Hãy xem trang trạng thái để biết thông tin cập nhật.';

  @override
  String get instanceCompatibilityStatusPageLink => 'trang trạng thái';

  @override
  String get recentInstances => 'Các máy chủ gần đây';

  @override
  String removeRecentInstance(String domain) {
    return 'Xóa $domain khỏi các máy chủ gần đây';
  }

  @override
  String get instanceSheetTitle => 'Kết nối tới máy chủ';

  @override
  String get changeInstance => 'Thay đổi';

  @override
  String get instanceConnectionRequired => 'Kết nối với máy chủ để đăng nhập';

  @override
  String get guildNavbarDirectMessages => 'Tin nhắn trực tiếp';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Khám phá cộng đồng';

  @override
  String get discoveryExplore => 'Khám phá';

  @override
  String get discoveryExplorePublicCommunities =>
      'Khám phá cộng đồng công khai';

  @override
  String get discoveryListingSubheading =>
      'Muốn liệt kê cộng đồng của bạn ở đây? Hãy đăng ký nếu bạn đáp ứng các yêu cầu trong cài đặt cộng đồng của bạn > Khám phá.';

  @override
  String get discoverySearchCommunities => 'Tìm cộng đồng';

  @override
  String get discoveryFilterByLanguage => 'Lọc theo ngôn ngữ';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Tất cả ngôn ngữ';

  @override
  String get discoveryAllCategories => 'Tất cả';

  @override
  String get discoveryCategoryGaming => 'Trò chơi';

  @override
  String get discoveryCategoryMusic => 'Âm nhạc';

  @override
  String get discoveryCategoryEntertainment => 'Giải trí';

  @override
  String get discoveryCategoryEducation => 'Giáo dục';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Khoa học & công nghệ';

  @override
  String get discoveryCategoryContentCreator => 'Nhà sáng tạo nội dung';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime và manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Phim & TV';

  @override
  String get discoveryCategoryOther => 'Khác';

  @override
  String get discoveryNoCommunitiesMatch => 'Không có cộng đồng nào khớp.';

  @override
  String get discoveryJoinCommunity => 'Tham gia cộng đồng';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Đã tham gia';

  @override
  String discoveryOnlineCount(String count) {
    return '$count trực tuyến';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thành viên',
      one: '1 thành viên',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Không có mô tả.';

  @override
  String get discoveryCommunities => 'Cộng đồng';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Không thể tham gia cộng đồng này';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Đã xảy ra lỗi. Vui lòng thử lại sau giây lát.';

  @override
  String get discoveryJoinErrorFullTitle => 'Cộng đồng này đã đầy';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Cộng đồng này đã đạt đến giới hạn thành viên, nên bạn không thể tham gia ngay bây giờ.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Bạn đã đạt đến giới hạn cộng đồng';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Bạn đã tham gia số lượng cộng đồng tối đa. Hãy rời khỏi một cộng đồng và thử lại.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Bạn không thể tham gia cộng đồng này';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Bạn đã bị cấm khỏi cộng đồng này.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Cộng đồng này không còn khả dụng';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Có thể cộng đồng này đã rời khỏi Khám phá hoặc đã ngừng nhận thành viên mới. Hãy làm mới trang và bạn sẽ không thấy cộng đồng này nữa.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Bạn đang thao tác quá nhanh';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Vui lòng đợi một lát rồi thử lại.';

  @override
  String get guildNavbarAddCommunity => 'Thêm cộng đồng';

  @override
  String get guildNavbarHelp => 'Trợ giúp';

  @override
  String get scrollIndicatorNew => 'Mới';

  @override
  String get scrollIndicatorNewMessages => 'Tin nhắn mới';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Thu gọn $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'đã chọn';

  @override
  String get guildNavbarGuildUnread => 'chưa đọc';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thông báo',
      one: '1 thông báo',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'đã tắt tiếng';

  @override
  String get authShowPassword => 'Hiện mật khẩu';

  @override
  String get authHidePassword => 'Ẩn mật khẩu';

  @override
  String get authCheckStillWorking => 'Vẫn đang xử lý…';

  @override
  String get authVerificationFailed =>
      'Không thể hoàn tất xác minh. Vui lòng thử lại.';

  @override
  String get chatLoadingMessages => 'Đang tải tin nhắn';

  @override
  String get friendsMessageFriend => 'Nhắn tin';

  @override
  String get friendsFriendActions => 'Thao tác bạn bè';

  @override
  String get friendsAcceptRequest => 'Chấp nhận lời mời kết bạn';

  @override
  String get friendsDeclineRequest => 'Từ chối lời mời kết bạn';

  @override
  String get friendsCancelRequest => 'Hủy lời mời kết bạn';

  @override
  String get friendsOpenInbox => 'Hộp thư đến';

  @override
  String get friendsPageTitle => 'Bạn bè của tôi';

  @override
  String get friendsActiveNowTitle => 'Đang hoạt động';

  @override
  String get friendsActiveNowEmptyTitle => 'Hiện tại khá yên tĩnh...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Khi bạn bè đang hoạt động trong kênh thoại, hoạt động của họ sẽ hiển thị ở đây.';

  @override
  String get friendsTabOnline => 'Trực tuyến';

  @override
  String get friendsTabAll => 'Tất cả';

  @override
  String get friendsTabPending => 'Đang chờ';

  @override
  String get friendsTabBlocked => 'Đã chặn';

  @override
  String get friendsSearchOnline => 'Tìm bạn bè đang online';

  @override
  String get friendsSearchAll => 'Tìm bạn bè';

  @override
  String get friendsSearchPending => 'Tìm kiếm yêu cầu đang chờ';

  @override
  String get friendsSearchBlocked => 'Tìm người dùng bị chặn';

  @override
  String get friendsEmptySearchTitle =>
      'Không có người bạn nào khớp với tìm kiếm đó';

  @override
  String get friendsEmptySearchBody =>
      'Thử tên khác hoặc kiểm tra lại chính tả.';

  @override
  String get friendsEmptyOnlineTitle => 'Không có bạn bè nào trực tuyến';

  @override
  String get friendsEmptyOnlineBody =>
      'Khi họ trực tuyến, họ sẽ xuất hiện ngay tại đây.';

  @override
  String get friendsEmptyAllTitle => 'Chưa có bạn bè nào';

  @override
  String get friendsEmptyAllBody =>
      'Nơi chúng ta sắp đến cần thêm nhiều bạn bè.';

  @override
  String get friendsEmptyPendingTitle => 'Không có yêu cầu đang chờ';

  @override
  String get friendsEmptyPendingBody =>
      'Các lời mời kết bạn đang chờ sẽ hiển thị ở đây.';

  @override
  String get friendsEmptyBlockedBody => 'Bạn chưa chặn ai.';

  @override
  String get friendsOutgoingStatus => 'Đã gửi lời mời kết bạn';

  @override
  String get friendsBlockedStatus => 'Đã chặn';

  @override
  String get profileRemoveFriend => 'Hủy kết bạn';

  @override
  String get profileUnblockUser => 'Bỏ chặn người dùng';

  @override
  String get profileAcceptFriendRequest => 'Chấp nhận lời mời kết bạn';

  @override
  String get profileCancelFriendRequest => 'Hủy lời mời kết bạn';

  @override
  String get profileSendFriendRequest => 'Thêm bạn bè';

  @override
  String get accountOverflowMenu => 'Tùy chọn tài khoản';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navNotifications => 'Thông báo';

  @override
  String get navYou => 'Bạn';

  @override
  String get guildFolderSettingsTitle => 'Cài đặt thư mục';

  @override
  String get guildFolderNameLabel => 'Tên thư mục';

  @override
  String get guildFolderColorLabel => 'Màu thư mục';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Hiện biểu tượng khi thu gọn';

  @override
  String get guildFolderIconLabel => 'Biểu tượng thư mục';

  @override
  String get guildFolderDelete => 'Xóa thư mục';

  @override
  String get guildFolderIconFolder => 'Thư mục';

  @override
  String get guildFolderIconStar => 'Ngôi sao';

  @override
  String get guildFolderIconHeart => 'Trái tim';

  @override
  String get guildFolderIconBookmark => 'Dấu trang';

  @override
  String get guildFolderIconGameController => 'Tay cầm chơi game';

  @override
  String get guildFolderIconShield => 'Khiên';

  @override
  String get guildFolderIconMusicNote => 'Nốt nhạc';

  @override
  String get guildFolderMarkAsRead => 'Đánh dấu thư mục đã đọc';

  @override
  String get guildBulkMuteCommunities => 'Tắt thông báo tất cả cộng đồng';

  @override
  String get guildBulkUnmuteCommunities => 'Bật thông báo tất cả cộng đồng';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Cài đặt thông báo cộng đồng';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Cài đặt quyền riêng tư của cộng đồng';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Cho phép @everyone và @here';

  @override
  String get guildBulkAllowRoleMentions => 'Cho phép nhắc đến vai trò';

  @override
  String get guildBulkEnableMobilePush => 'Bật thông báo đẩy trên di động';

  @override
  String get guildBulkDisableMobilePush => 'Tắt thông báo đẩy trên di động';

  @override
  String get guildBulkAllowDirectMessages => 'Cho phép tin nhắn trực tiếp';

  @override
  String get guildBulkBlockDirectMessages => 'Chặn tin nhắn trực tiếp';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Cho phép bot nhắn tin trực tiếp';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Chặn tin nhắn trực tiếp từ bot';

  @override
  String get guildNavbarGroupDm => 'Tin nhắn nhóm';

  @override
  String get guildNavbarCreateChannel => 'Tạo kênh';

  @override
  String get guildNavbarChannelType => 'Loại kênh';

  @override
  String get guildNavbarTextChannel => 'Kênh văn bản';

  @override
  String get guildNavbarTextChannelDescription =>
      'Gửi tin nhắn, ảnh, ảnh GIF và biểu tượng cảm xúc';

  @override
  String get guildNavbarVoiceChannel => 'Kênh thoại';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Trò chuyện cùng nhau bằng giọng nói, video và chia sẻ màn hình';

  @override
  String get guildNavbarLinkChannel => 'Liên kết Kênh';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Truy cập nhanh vào một trang web hoặc tài nguyên bên ngoài';

  @override
  String get guildNavbarNameLabel => 'Tên';

  @override
  String get guildNavbarNewChannelHint => 'kênh-mới';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Chọn loại kênh';

  @override
  String get guildNavbarPrivateChannel => 'Kênh riêng tư';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Chỉ những thành viên và vai trò được chọn mới có thể xem kênh này.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Thêm thành viên hoặc vai trò';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Tìm kiếm thành viên hoặc vai trò';

  @override
  String get guildNavbarCreateCategory => 'Tạo danh mục';

  @override
  String get guildNavbarNewCategoryHint => 'Danh mục mới';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Mời bạn bè đến $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Người nhận sẽ được đưa đến #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Tìm bạn bè';

  @override
  String get guildNavbarNoFriendsYet => 'Chưa có bạn bè nào';

  @override
  String get guildNavbarNoResults => 'Không có kết quả';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Hoặc, gửi một liên kết mời cho bạn bè:';

  @override
  String get guildNavbarInviteLink => 'Liên kết mời';

  @override
  String get guildNavbarCopy => 'Sao chép';

  @override
  String get guildNavbarCopied => 'Đã sao chép!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Liên kết mời của bạn sẽ hết hạn sau 7 ngày.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Liên kết mời này sẽ không bao giờ hết hạn.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Liên kết mời của bạn sẽ hết hạn sau $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Chỉnh sửa liên kết mời';

  @override
  String get guildNavbarInviteLinkSettings => 'Cài đặt liên kết mời';

  @override
  String get guildNavbarExpireAfter => 'Hết hạn sau';

  @override
  String get guildNavbarMaxUses => 'Số lượt dùng tối đa';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Cấp quyền thành viên tạm thời';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Thành viên sẽ bị xóa khi họ ngoại tuyến trừ khi được chỉ định một vai trò';

  @override
  String get guildNavbarCreateNewLink => 'Tạo liên kết mới';

  @override
  String get guildNavbarSent => 'Đã gửi';

  @override
  String get guildNavbarInvite => 'Mời';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Rời khỏi cộng đồng';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Bạn có chắc chắn muốn rời khỏi cộng đồng này không? Bạn sẽ không còn có thể xem bất kỳ tin nhắn nào nữa.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Rời khỏi cộng đồng';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Xóa tin nhắn của bạn trong cộng đồng này?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Xóa vĩnh viễn mọi tin nhắn bạn đã gửi ở đây, trên mọi kênh. Không thể hoàn tác.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Xóa tin nhắn của tôi';

  @override
  String get guildNavbarDeletedYourMessages => 'Đã xóa tin nhắn của bạn';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Không thể xóa tin nhắn của bạn';

  @override
  String get guildNavbarRemoveOverride => 'Xóa ghi đè';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Tắt tiếng cho đến $formattedDate';
  }

  @override
  String get channelMutedHint => 'Đã tắt thông báo';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Chỉ dành cho nhân viên $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Lời mời hiện đang bị tạm dừng trong cộng đồng này';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Đã tạm dừng lời mời sau khi nghi ngờ có cuộc tấn công';

  @override
  String get guildNavbarDurationNever => 'không bao giờ';

  @override
  String get guildNavbarDuration30Minutes => '30 phút';

  @override
  String get guildNavbarDuration1Hour => '1 giờ';

  @override
  String get guildNavbarDuration6Hours => '6 giờ';

  @override
  String get guildNavbarDuration12Hours => '12 giờ';

  @override
  String get guildNavbarDuration1Day => '1 ngày';

  @override
  String get guildNavbarDuration7Days => '7 ngày';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count giây';
  }

  @override
  String get guildNavbarNever => 'Không bao giờ';

  @override
  String get guildNavbarNoLimit => 'Không giới hạn';

  @override
  String get guildNavbarOneUse => '1 lượt dùng';

  @override
  String guildNavbarUses(int count) {
    return '$count lượt sử dụng';
  }

  @override
  String get guildMenuMarkAsRead => 'Đánh dấu đã đọc';

  @override
  String get guildMenuInviteMembers => 'Mời thành viên';

  @override
  String get guildMenuCommunitySettings => 'Cài đặt cộng đồng';

  @override
  String get guildMenuEditCommunityProfile => 'Chỉnh sửa hồ sơ cộng đồng';

  @override
  String get guildMenuUnmuteCommunity => 'Bật thông báo cộng đồng';

  @override
  String get guildMenuMuteCommunity => 'Tắt thông báo cộng đồng';

  @override
  String get guildMenuHideMutedChannels => 'Ẩn các kênh đã tắt tiếng';

  @override
  String get guildMenuDebugCommunity => 'Gỡ lỗi cộng đồng';

  @override
  String get guildMenuCopyCommunityId => 'Sao chép ID cộng đồng';

  @override
  String get guildMenuReportCommunity => 'Báo cáo cộng đồng';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Cho đến $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Chung';

  @override
  String get guildMenuSettingsRoles => 'Vai trò & Quyền hạn';

  @override
  String get guildMenuSettingsEmoji => 'Biểu tượng cảm xúc';

  @override
  String get guildMenuSettingsStickers => 'Nhãn dán';

  @override
  String get guildMenuSettingsSafetyModeration => 'An toàn & Kiểm duyệt';

  @override
  String get guildMenuSettingsActivityLog => 'Nhật ký hoạt động';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'Khám phá';

  @override
  String get guildMenuSettingsMembers => 'Thành viên';

  @override
  String get guildMenuSettingsInviteLinks => 'Lời mời';

  @override
  String get guildMenuSettingsBans => 'Danh sách cấm';

  @override
  String get guildMenuSettingsChannels => 'Kênh';

  @override
  String get guildSettingsNoPermission =>
      'Bạn không có quyền xem tab cài đặt này.';

  @override
  String get guildSettingsOverviewIconTitle => 'Biểu tượng';

  @override
  String get guildSettingsOverviewBannerTitle => 'Ảnh bìa';

  @override
  String get guildSettingsOverviewNameTitle => 'Tên';

  @override
  String get guildSettingsOverviewNameHint => 'Cộng đồng tuyệt vời của tôi';

  @override
  String get guildSettingsCreateRole => 'Tạo vai trò';

  @override
  String get guildSettingsRolesListTitle => 'Vai trò';

  @override
  String get guildSettingsRolesNewRole => 'Vai trò mới';

  @override
  String get guildSettingsRolesDeleteRole => 'Xóa vai trò';

  @override
  String get guildSettingsRolesBackToRoles => 'Quay lại vai trò';

  @override
  String get guildSettingsBackToSettings => 'Quay lại cài đặt';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Chỉnh sửa \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Cấu hình cài đặt và quyền của vai trò';

  @override
  String get guildSettingsRolesDisplaySection => 'Hiển thị';

  @override
  String get guildSettingsRolesRoleName => 'Tên vai trò';

  @override
  String get guildSettingsRolesRoleColor => 'Màu vai trò';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Nhập màu (hex, rgb(), hsl() hoặc tên) hoặc dùng công cụ chọn màu.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Hiển thị vai trò này riêng biệt';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Liệt kê các thành viên có vai trò này ở một mục riêng trong danh sách thành viên.';

  @override
  String get guildSettingsRolesAllowMentions => 'Cho phép nhắc đến vai trò này';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Thành viên có quyền \"$permission\" luôn có thể đề cập đến vai trò, bất kể cài đặt này.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Biểu tượng vai trò';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Tải lên một hình ảnh hoặc chọn biểu tượng cảm xúc. Bên cạnh tên thành viên sẽ hiển thị biểu tượng của vai trò cao nhất có biểu tượng.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Tối thiểu $minimumSize, tối đa $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Tải biểu tượng vai trò lên';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Biểu tượng vai trò hiện tại, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Biểu tượng vai trò hiện tại, ảnh đã tải lên';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Chọn biểu tượng cảm xúc';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Tải ảnh lên';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Xóa biểu tượng';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Không hỗ trợ biểu tượng động. Vui lòng sử dụng ảnh tĩnh.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Không hỗ trợ loại tệp này. Các loại được hỗ trợ: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Không thể tải hình ảnh này. Hãy thử hình khác.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Đây là cách tin nhắn hiển thị';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Biểu tượng vai trò, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Cắt ảnh biểu tượng vai trò';

  @override
  String get roleIconCropSave => 'Lưu biểu tượng';

  @override
  String get roleIconCropSkip => 'Bỏ qua cắt ảnh';

  @override
  String get roleIconCropFailed =>
      'Cắt biểu tượng không thành công. Vui lòng thử lại.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Kéo để định vị lại biểu tượng vai trò và dùng con lăn chuột hoặc chụm để thu phóng. Kích thước tối thiểu được đề xuất là $minimumWidth×$minimumHeight pixel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Dùng nút này để nhanh chóng xóa tất cả quyền.';

  @override
  String get guildSettingsRolesClearPermissions => 'Xóa quyền';

  @override
  String get guildSettingsRolesPermissionsSection => 'Quyền';

  @override
  String get guildSettingsRolesSearchPermissions => 'Tìm quyền';

  @override
  String get guildSettingsRolesDenseLayout => 'Bố cục dày đặc';

  @override
  String get guildSettingsRolesComfyLayout => 'Bố cục thoải mái';

  @override
  String get guildSettingsRolesSingleColumn => 'Một cột';

  @override
  String get guildSettingsRolesTwoColumns => 'Hai cột';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Không tìm thấy quyền nào';

  @override
  String get guildSettingsRolesHoistOrder => 'Thứ tự hiển thị';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Đặt lại về mặc định';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Kéo các vai trò để tùy chỉnh thứ tự hiển thị trong danh sách thành viên.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Không có vai trò nổi bật. Bật \"Hiển thị vai trò này riêng biệt\" cho một vai trò để xem ở đây.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Bạn cần quyền \"$permission\" để chỉnh sửa các quyền này';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Bạn không thể chỉnh sửa vai trò ngang hoặc cao hơn vai trò cao nhất của mình';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Bạn không thể cấp quyền mà mình không có';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Bạn không thể xóa quyền này vì nó sẽ xóa quyền của chính bạn';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Đã cập nhật vai trò thành công';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Đã tạo vai trò thành công';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Đã xóa vai trò thành công';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Đã đặt lại thứ tự hiển thị về mặc định';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Tên vai trò là bắt buộc';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Đặt tên cho vai trò trước khi lưu.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Không thể tạo vai trò';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Không thể cập nhật vai trò';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Không thể xóa vai trò';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" không thể xóa. Thử lại.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Không thể đặt lại thứ tự hiển thị';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Thử lại sau giây lát.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Bạn có chắc chắn muốn xóa vai trò $name không? Bất kỳ thành viên nào có vai trò này sẽ không còn giữ nó nữa.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Toàn cộng đồng';

  @override
  String get permissionCategoryMessagesMedia => 'Tin nhắn & phương tiện';

  @override
  String get permissionCategoryModeration => 'Kiểm duyệt';

  @override
  String get permissionCategoryChannelAccess => 'Quyền truy cập kênh';

  @override
  String get permissionCategoryChannelManagement => 'Quản lý kênh';

  @override
  String get permissionCategoryAudioVideo => 'Âm thanh & video';

  @override
  String get permissionAdministrator => 'Quản trị viên';

  @override
  String get permissionAdministratorDescription =>
      'Cấp tất cả quyền và bỏ qua các hạn chế kênh. Rất nhạy cảm.';

  @override
  String get permissionViewActivityLog => 'Xem nhật ký hoạt động';

  @override
  String get permissionViewActivityLogDescription =>
      'Đọc nhật ký hoạt động của cộng đồng về các thay đổi và hành động kiểm duyệt.';

  @override
  String get permissionManageCommunity => 'Quản lý cộng đồng';

  @override
  String get permissionManageCommunityDescription =>
      'Chỉnh sửa cài đặt chung như tên, mô tả và biểu tượng.';

  @override
  String get permissionManageRoles => 'Quản lý vai trò';

  @override
  String get permissionManageRolesDescription =>
      'Tạo, chỉnh sửa hoặc xóa các vai trò dưới vai trò cao nhất của bạn. Cũng cho phép chỉnh sửa quyền ghi đè kênh.';

  @override
  String get permissionManageChannels => 'Quản lý kênh';

  @override
  String get permissionManageChannel => 'Quản lý kênh';

  @override
  String get permissionManageChannelDescription =>
      'Đổi tên và chỉnh sửa cài đặt kênh này.';

  @override
  String get permissionManagePermissions => 'Quản lý quyền';

  @override
  String get permissionManagePermissionsDescription =>
      'Chỉnh sửa quyền ghi đè cho vai trò và thành viên trong kênh này.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Tạo, chỉnh sửa hoặc xóa webhook cho kênh này.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Xem danh sách thành viên của kênh này.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Quản lý các liên kết mời cho kênh này.';

  @override
  String get permissionOverwriteDeny => 'Từ chối';

  @override
  String get permissionOverwriteInherit => 'Trung lập (kế thừa)';

  @override
  String get permissionOverwriteAllow => 'Cho phép';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Dùng các nút này để nhanh chóng đặt tất cả quyền.';

  @override
  String get permissionManageChannelsDescription =>
      'Tạo, chỉnh sửa hoặc xóa kênh và danh mục.';

  @override
  String get permissionKickMembers => 'Đuổi thành viên';

  @override
  String get permissionBanMembers => 'Cấm thành viên';

  @override
  String get permissionCreateInviteLinks => 'Tạo liên kết mời';

  @override
  String get permissionChangeOwnNickname => 'Đổi biệt danh của mình';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Cập nhật biệt danh của bạn.';

  @override
  String get permissionManageNicknames => 'Quản lý biệt danh';

  @override
  String get permissionManageNicknamesDescription =>
      'Đổi biệt danh của thành viên khác.';

  @override
  String get permissionCreateEmojiStickers =>
      'Tạo biểu tượng cảm xúc và nhãn dán';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Tải lên biểu tượng cảm xúc và nhãn dán mới, đồng thời quản lý các nội dung bạn đã tạo.';

  @override
  String get permissionManageEmojiStickers =>
      'Quản lý biểu tượng cảm xúc và nhãn dán';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Chỉnh sửa hoặc xóa biểu tượng cảm xúc và nhãn dán do thành viên khác tạo.';

  @override
  String get permissionManageWebhooks => 'Quản lý webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'Tạo, chỉnh sửa hoặc xóa webhook.';

  @override
  String get permissionSendMessages => 'Gửi tin nhắn';

  @override
  String get permissionSendTtsMessages => 'Gửi tin nhắn TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Gửi tin nhắn đọc thành tiếng.';

  @override
  String get permissionManageMessages => 'Quản lý tin nhắn';

  @override
  String get permissionManageMessagesDescription =>
      'Xóa tin nhắn của thành viên khác. Ghim tin nhắn được kiểm soát riêng.';

  @override
  String get permissionPinMessages => 'Ghim tin nhắn';

  @override
  String get permissionEmbedLinks => 'Nhúng liên kết';

  @override
  String get permissionAttachFiles => 'Đính kèm tệp';

  @override
  String get permissionMentionEveryone => 'Sử dụng @everyone/@here và @vai trò';

  @override
  String get permissionMentionEveryoneDescription =>
      'Nhắc đến tất cả mọi người hoặc bất kỳ vai trò nào (ngay cả khi vai trò đó không được đặt là có thể nhắc đến).';

  @override
  String get permissionUseExternalEmoji =>
      'Sử dụng biểu tượng cảm xúc bên ngoài';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Sử dụng biểu tượng cảm xúc từ các cộng đồng khác.';

  @override
  String get permissionUseExternalStickers => 'Sử dụng nhãn dán bên ngoài';

  @override
  String get permissionAddReactions => 'Thêm cảm xúc';

  @override
  String get permissionAddReactionsDescription =>
      'Thêm cảm xúc mới vào tin nhắn.';

  @override
  String get permissionBypassSlowmode => 'Bỏ qua chế độ chậm';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Bỏ qua giới hạn tốc độ gửi tin nhắn cho từng kênh.';

  @override
  String get permissionTimeOutMembers => 'Tạm dừng thành viên';

  @override
  String get permissionTimeOutMembersDescription =>
      'Ngăn thành viên gửi tin nhắn, bày tỏ cảm xúc và tham gia kênh thoại trong một khoảng thời gian.';

  @override
  String get permissionViewChannel => 'Xem kênh';

  @override
  String get permissionViewChannelMembers => 'Xem thành viên kênh';

  @override
  String get permissionViewChannelMembersDescription =>
      'Xem danh sách thành viên của các kênh trong cộng đồng này.';

  @override
  String get permissionConnect => 'Kết nối';

  @override
  String get permissionSpeak => 'Nói';

  @override
  String get permissionStreamVideo => 'Truyền phát video';

  @override
  String get permissionUseVoiceActivity =>
      'Sử dụng tính năng kích hoạt bằng giọng nói';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Nếu không có quyền này, bạn phải dùng chế độ nhấn để nói.';

  @override
  String get permissionPrioritySpeaker => 'Người nói ưu tiên';

  @override
  String get permissionMuteMembers => 'Tắt tiếng thành viên';

  @override
  String get permissionDeafenMembers => 'Tắt tiếng nghe thành viên';

  @override
  String get permissionMoveMembers => 'Di chuyển thành viên';

  @override
  String get permissionMoveMembersDescription =>
      'Kéo thành viên giữa các kênh mà họ có thể truy cập.';

  @override
  String get permissionSetVoiceRegion => 'Đặt vùng thoại';

  @override
  String get permissionManageThreads => 'Quản lý luồng';

  @override
  String get permissionManageThreadsDescription =>
      'Đổi tên, lưu trữ, khóa và xóa luồng, đặt chế độ chậm cho luồng và xem luồng riêng tư.';

  @override
  String get permissionCreatePublicThreads => 'Tạo luồng công khai';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Bắt đầu luồng mà mọi người có thể xem kênh đều thấy được.';

  @override
  String get permissionCreatePrivateThreads => 'Tạo luồng riêng tư';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Bắt đầu luồng chỉ dành cho người được mời.';

  @override
  String get permissionSendMessagesInThreads => 'Gửi tin nhắn trong luồng';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Gửi tin nhắn trong luồng và bài đăng diễn đàn.';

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
  String get threadErrorArchived => 'Luồng này đã được lưu trữ.';

  @override
  String get threadErrorLocked =>
      'Luồng này đã bị khóa. Chỉ người kiểm duyệt mới có thể đăng hoặc mở lại.';

  @override
  String get threadErrorAlreadyCreated => 'Tin nhắn này đã có luồng.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Cộng đồng này đã đạt giới hạn số luồng đang hoạt động.';

  @override
  String get threadErrorMaxMembers => 'Luồng này đã đạt giới hạn thành viên.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Chỉ có thể ghim một bài đăng trong diễn đàn này.';

  @override
  String get threadErrorMaxForumTags => 'Một diễn đàn có thể có tối đa 20 thẻ.';

  @override
  String get threadErrorTagNamesUnique => 'Tên thẻ không được trùng nhau.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Hãy thêm một thẻ mà mọi người đều dùng được trước khi bắt buộc chọn thẻ.';

  @override
  String get threadErrorTagRequired => 'Chọn ít nhất một thẻ cho bài đăng này.';

  @override
  String get threadErrorUnknownTag =>
      'Một trong các thẻ đã chọn không còn tồn tại.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Các cài đặt thông báo đó không hợp lệ cho luồng.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Các bài đăng vẫn đang được lập chỉ mục. Hãy thử lại sau giây lát.';

  @override
  String get threadErrorInvalidChannelType =>
      'Thao tác này không khả dụng trong kênh này.';

  @override
  String get threadCreate => 'Tạo luồng';

  @override
  String get threadName => 'Tên luồng';

  @override
  String get threadNameRequired => 'Hãy đặt tên cho luồng.';

  @override
  String get threadNewThreadPlaceholder => 'Luồng mới';

  @override
  String get threadPrivate => 'Luồng riêng tư';

  @override
  String get threadPrivateDescription =>
      'Chỉ những người bạn mời và người kiểm duyệt mới có thể xem luồng này.';

  @override
  String get threadStarterMessage => 'Tin nhắn';

  @override
  String get threadStarterMessagePlaceholder =>
      'Nhập tin nhắn để bắt đầu cuộc trò chuyện!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Bạn có thể bắt đầu luồng khác sau $seconds giây.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Không thể tạo luồng: $detail';
  }

  @override
  String get threadBrowserTitle => 'Luồng';

  @override
  String get threadBrowserActive => 'Đang hoạt động';

  @override
  String get threadBrowserArchived => 'Đã đóng';

  @override
  String get threadBrowserJoined => 'Đã tham gia';

  @override
  String get threadBrowserOtherActive => 'Các luồng hoạt động khác';

  @override
  String get threadBrowserPublic => 'Luồng công khai';

  @override
  String get threadBrowserPrivate => 'Luồng riêng tư';

  @override
  String get threadBrowserEmpty =>
      'Không có luồng nào. Hãy tập trung vào một cuộc trò chuyện bằng luồng, một kênh văn bản tạm thời.';

  @override
  String get threadBrowserArchivedEmpty => 'Không có luồng nào đã đóng.';

  @override
  String get threadBrowserLoadMore => 'Tải thêm';

  @override
  String get threadBrowserSearch => 'Tìm kiếm luồng';

  @override
  String get threadBrowserSearchEmpty => 'Không có luồng nào khớp';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Thử một tên khác hoặc kiểm tra tab khác.';

  @override
  String get threadBrowserSearchFailed =>
      'Không thể tìm kiếm các luồng. Vui lòng thử lại sau.';

  @override
  String get threadBrowserSearchIndexing =>
      'Tính năng tìm kiếm đang được chuẩn bị cho cộng đồng này. Sẽ thử lại trong giây lát...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Một số vai trò được nhắc đến chưa được thêm vào luồng này.';

  @override
  String get threadMembers => 'Thành viên luồng';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thành viên',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Chưa có ai tham gia luồng này.';

  @override
  String threadRemoveMember(String name) {
    return 'Xóa $name khỏi luồng';
  }

  @override
  String get threadJoin => 'Tham gia luồng';

  @override
  String get threadLeave => 'Rời khỏi luồng';

  @override
  String get threadJoinNotice =>
      'Tham gia luồng này để theo dõi trong danh sách kênh của bạn và nhận thông báo.';

  @override
  String get threadArchivedNotice =>
      'Luồng này đã đóng. Gửi tin nhắn sẽ mở lại luồng.';

  @override
  String get threadLockedNotice =>
      'Luồng này đã bị khóa. Chỉ người kiểm duyệt mới có thể gửi tin nhắn.';

  @override
  String get threadArchive => 'Đóng luồng';

  @override
  String get threadUnarchive => 'Mở lại luồng';

  @override
  String get threadLock => 'Khóa luồng';

  @override
  String get threadUnlock => 'Mở khóa luồng';

  @override
  String get threadDelete => 'Xóa luồng';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Bạn có chắc muốn xóa $threadName không? Không thể hoàn tác thao tác này.';
  }

  @override
  String get threadDeleted => 'Đã xóa luồng';

  @override
  String get threadMarkAsRead => 'Đánh dấu đã đọc';

  @override
  String get threadMute => 'Tắt thông báo luồng';

  @override
  String get threadUnmute => 'Bật thông báo luồng';

  @override
  String get threadMuted => 'Đã tắt thông báo luồng';

  @override
  String get threadUnmuted => 'Đã bật thông báo luồng';

  @override
  String get threadNotificationSettings => 'Cài đặt thông báo';

  @override
  String get threadNotificationParentDefault => 'Sử dụng mặc định của kênh';

  @override
  String get threadCopyLink => 'Sao chép liên kết';

  @override
  String get threadCopyId => 'Sao chép ID luồng';

  @override
  String get threadMoreOptions => 'Tùy chọn khác';

  @override
  String get threadSettings => 'Cài đặt luồng';

  @override
  String get threadSettingsSaved => 'Đã lưu cài đặt luồng';

  @override
  String get threadAutoArchive => 'Ẩn sau thời gian không hoạt động';

  @override
  String get threadAutoArchiveDescription =>
      'Luồng sẽ không còn hiển thị trong danh sách kênh sau khoảng thời gian không hoạt động này.';

  @override
  String get threadDefaultAutoArchive =>
      'Mặc định ẩn sau thời gian không hoạt động';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Luồng mới sẽ không còn hiển thị trong danh sách kênh sau khoảng thời gian không hoạt động này.';

  @override
  String get threadDefaultSlowmode => 'Chế độ chậm mặc định của luồng';

  @override
  String get threadAutoArchiveOneHour => '1 giờ';

  @override
  String get threadAutoArchiveOneDay => '24 giờ';

  @override
  String get threadAutoArchiveThreeDays => '3 ngày';

  @override
  String get threadAutoArchiveOneWeek => '1 tuần';

  @override
  String get threadInvitable => 'Cho phép mọi người mời';

  @override
  String get threadInvitableDescription =>
      'Thành viên của luồng riêng tư này có thể thêm người khác.';

  @override
  String threadStartedBy(String name) {
    return 'Bắt đầu bởi $name';
  }

  @override
  String get threadStarterDeleted => 'Tin nhắn gốc đã bị xóa.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username đã bắt đầu một luồng: $threadLink. Xem $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tất cả luồng';

  @override
  String get systemThreadCreatedThreadFallback => 'một luồng';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username đã bắt đầu một luồng.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Chưa có biểu tượng cảm xúc tùy chỉnh nào.';

  @override
  String get guildSettingsStickersEmpty => 'Chưa có nhãn dán tùy chỉnh nào.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Xác minh thành viên';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Chọn những gì thành viên phải có trước khi họ có thể đăng bài hoặc nhắn tin trực tiếp cho thành viên cộng đồng.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Thành viên có vai trò có thể bỏ qua các kiểm tra này. Đối với không gian công cộng, chúng tôi khuyên bạn nên bật xác minh.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Các cộng đồng được liệt kê trong Khám phá cần có ít nhất mức xác minh email. Bạn không thể chọn \"Không\" khi cộng đồng của bạn đang được liệt kê trong Khám phá.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Nội dung người lớn & cảnh báo nội dung';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Cấu hình nhãn nội dung nhạy cảm và cảnh báo nội dung tùy chọn cho thành viên.';

  @override
  String get guildSettingsModerationMatureToggle => 'Nội dung người lớn';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Đánh dấu cộng đồng này là có nội dung người lớn.';

  @override
  String get guildSettingsVerificationNone => 'Không';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Không yêu cầu xác minh.';

  @override
  String get guildSettingsVerificationLow => 'Thấp';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Yêu cầu địa chỉ email đã xác minh.';

  @override
  String get guildSettingsVerificationMedium => 'Trung bình';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Yêu cầu địa chỉ email đã xác minh và tài khoản đã tạo ít nhất 5 phút.';

  @override
  String get guildSettingsVerificationHigh => 'Cao';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Yêu cầu mọi điều kiện của mức trung bình và phải là thành viên của cộng đồng ít nhất 10 phút.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Theo dõi hành động của người kiểm duyệt trong cộng đồng.';

  @override
  String get guildSettingsAuditLogEmpty => 'Chưa có nhật ký';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Các hành động kiểm duyệt và thay đổi cộng đồng sẽ hiển thị ở đây.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tất cả người dùng';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Tất cả hành động';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Không có lý do nào được cung cấp.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Người dùng không xác định';

  @override
  String get guildSettingsAuditLogReason => 'Lý do';

  @override
  String get guildSettingsAuditLogSomeone => 'ai đó';

  @override
  String get guildSettingsAuditLogSomething => 'gì đó';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'thực thể không xác định';

  @override
  String get guildSettingsAuditLogNothing => 'Không có gì';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Mục tiêu không xác định';

  @override
  String get auditLogActionGuildUpdate => 'Đã cập nhật cộng đồng';

  @override
  String get auditLogActionChannelCreate => 'Đã tạo kênh';

  @override
  String get auditLogActionChannelUpdate => 'Đã cập nhật kênh';

  @override
  String get auditLogActionChannelDelete => 'Đã xóa kênh';

  @override
  String get auditLogActionThreadCreate => 'Đã tạo luồng';

  @override
  String get auditLogActionThreadUpdate => 'Đã cập nhật luồng';

  @override
  String get auditLogActionThreadDelete => 'Đã xóa luồng';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Đã thêm quyền ghi đè kênh';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'Đã cập nhật quyền kênh';

  @override
  String get auditLogActionChannelOverwriteDelete => 'Đã xóa quyền ghi đè kênh';

  @override
  String get auditLogActionMemberKick => 'Đã đuổi thành viên';

  @override
  String get auditLogActionMemberPrune => 'Đã xoá thành viên không hoạt động';

  @override
  String get auditLogActionMemberBanAdd => 'Đã cấm thành viên';

  @override
  String get auditLogActionMemberBanRemove => 'Đã bỏ cấm thành viên';

  @override
  String get auditLogActionMemberUpdate => 'Đã cập nhật thành viên';

  @override
  String get auditLogActionMemberRoleUpdate => 'Đã cập nhật vai trò thành viên';

  @override
  String get auditLogActionMemberMove => 'Đã chuyển thành viên';

  @override
  String get auditLogActionMemberDisconnect => 'Đã ngắt kết nối thành viên';

  @override
  String get auditLogActionBotAdd => 'Đã thêm bot';

  @override
  String get auditLogActionRoleCreate => 'Đã tạo vai trò';

  @override
  String get auditLogActionRoleUpdate => 'Đã cập nhật vai trò';

  @override
  String get auditLogActionRoleDelete => 'Đã xóa vai trò';

  @override
  String get auditLogActionInviteCreate => 'Đã tạo lời mời';

  @override
  String get auditLogActionInviteUpdate => 'Đã cập nhật lời mời';

  @override
  String get auditLogActionInviteDelete => 'Đã xóa lời mời';

  @override
  String get auditLogActionWebhookCreate => 'Đã tạo webhook';

  @override
  String get auditLogActionWebhookUpdate => 'Đã cập nhật webhook';

  @override
  String get auditLogActionWebhookDelete => 'Đã xóa webhook';

  @override
  String get auditLogActionEmojiCreate => 'Đã tạo biểu tượng cảm xúc';

  @override
  String get auditLogActionEmojiUpdate => 'Đã cập nhật biểu tượng cảm xúc';

  @override
  String get auditLogActionEmojiDelete => 'Đã xóa biểu tượng cảm xúc';

  @override
  String get auditLogActionStickerCreate => 'Đã tạo nhãn dán';

  @override
  String get auditLogActionStickerUpdate => 'Đã cập nhật nhãn dán';

  @override
  String get auditLogActionStickerDelete => 'Đã xóa nhãn dán';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Đã xóa tin nhắn';

  @override
  String get auditLogActionMessageBulkDelete => 'Đã xóa nhiều tin nhắn';

  @override
  String get auditLogActionMessagePin => 'Đã ghim tin nhắn';

  @override
  String get auditLogActionMessageUnpin => 'Đã bỏ ghim tin nhắn';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor đã cập nhật cài đặt cộng đồng.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor đã tạo kênh $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor đã cập nhật kênh $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor đã xóa kênh $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor đã bắt đầu luồng $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor đã cập nhật luồng $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor đã xóa luồng $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor đã thêm quyền cho kênh của $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã thêm quyền kênh cho $target trong $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor đã cập nhật quyền của kênh cho $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã cập nhật quyền của kênh cho $target trong $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor đã xóa quyền của kênh cho $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã xóa quyền của kênh đối với $target trong $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor đã kick $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor đã cấm $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor đã bỏ cấm $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor đã cập nhật $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor đã cập nhật vai trò cho $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor đã xóa thành viên không hoạt động.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor đã xóa thành viên không hoạt động trong $days ngày.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor đã chuyển $target sang kênh thoại khác.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã chuyển $target sang $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor đã ngắt kết nối $target khỏi giọng nói.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor đã thêm bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor đã tạo vai trò $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor đã cập nhật vai trò của $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor đã xóa vai trò $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor đã tạo lời mời $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã tạo lời mời $target cho $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor đã cập nhật lời mời $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã cập nhật lời mời $target cho $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor đã xóa lời mời $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor đã xóa lời mời $target cho $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor đã tạo webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor đã cập nhật webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor đã xóa webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor đã thêm biểu tượng cảm xúc $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor đã cập nhật biểu tượng cảm xúc $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor đã xóa biểu tượng cảm xúc $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor đã thêm nhãn dán $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor đã cập nhật sticker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor đã xóa sticker $target.';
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
    return '$actor đã xóa một tin nhắn.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor đã xóa một tin nhắn trong $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor đã xóa nhiều tin nhắn.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor đã xóa $count tin nhắn.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor đã xóa nhiều tin nhắn trong $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor đã xóa $count tin nhắn trong $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor đã ghim một tin nhắn.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor đã ghim một tin nhắn trong $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor đã bỏ ghim một tin nhắn.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor đã bỏ ghim một tin nhắn trong $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor đã thực hiện hành động kiểm toán trên $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Đã cập nhật $field từ $oldValue thành $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Đặt $field thành $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Đã xóa $field (trước đó là $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Đã cập nhật $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Đã đổi tên cộng đồng thành $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Đã cập nhật biểu tượng cộng đồng.';

  @override
  String get auditLogChangePausedInvites => 'Đã tạm dừng lời mời.';

  @override
  String get auditLogChangeResumedInvites => 'Đã tiếp tục lời mời.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Đã bật ảnh bìa tách rời.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Đã tắt ảnh bìa tách rời.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Đã cho phép tên kênh văn bản linh hoạt.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Đã ngừng cho phép tên kênh văn bản linh hoạt.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Đã ẩn vương miện của chủ cộng đồng.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Đã ngừng ẩn vương miện của chủ cộng đồng.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Đã cho phép người khác sao chép biểu tượng cảm xúc của cộng đồng này.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Đã ngừng cho phép người khác sao chép biểu tượng cảm xúc của cộng đồng này.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Đã cho phép người khác sao chép nhãn dán của cộng đồng này.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Đã ngừng cho phép người khác sao chép nhãn dán của cộng đồng này.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Đã đổi tên kênh thành $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Đã xoá chủ đề.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Đã cập nhật chủ đề thành $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Đã bật nội dung nhạy cảm.';

  @override
  String get auditLogChangeDisabledMatureContent => 'Đã tắt nội dung nhạy cảm.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Đặt biệt danh thành $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Đã xóa biệt danh $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Đã tắt tiếng thành viên.';

  @override
  String get auditLogChangeUnmutedMember => 'Đã bỏ chặn thành viên.';

  @override
  String get auditLogChangeDeafenedMember => 'Đã tắt tiếng thành viên.';

  @override
  String get auditLogChangeUndeafenedMember => 'Bỏ chặn thành viên.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Đã thêm $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Đã xóa $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Đã đặt biểu tượng vai trò thành $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Đã đổi biểu tượng vai trò từ $oldEmoji thành $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Đã xóa biểu tượng vai trò';

  @override
  String get auditLogChangeRoleIconSet =>
      'Đã đặt biểu tượng tùy chỉnh cho vai trò';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Đã thay đổi biểu tượng tùy chỉnh của vai trò';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Đã xóa biểu tượng tùy chỉnh của vai trò';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kênh: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Tin nhắn: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Được mời bởi $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn.',
      one: '$count tin nhắn.',
    );
    return 'Đã xóa $_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count thành viên.',
      one: 'Đã xóa $count thành viên.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Lời mời này không bao giờ hết hạn.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Cấp quyền thành viên tạm thời.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Cấp quyền thành viên vĩnh viễn.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Xem và quản lý mọi webhook được cấu hình trong cộng đồng của bạn.';

  @override
  String get guildSettingsWebhooksEmpty => 'Không có webhook nào';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Cộng đồng này chưa có webhook nào. Hãy truy cập $channelSettingsPath để tạo một webhook.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Bạn cần quyền \"$permission\" để xem và chỉnh sửa webhook cho cộng đồng này.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Không tải được webhook';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Đã xảy ra lỗi khi tải webhook. Vui lòng thử lại.';

  @override
  String get guildSettingsWebhooksUpdated => 'Đã cập nhật webhook';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Cập nhật webhook không thành công';

  @override
  String get guildSettingsUnknownChannel => 'Kênh không xác định';

  @override
  String get guildSettingsCopiedUrl => 'Đã sao chép URL vào bảng nhớ tạm';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Đưa cộng đồng của bạn vào Khám phá để người khác có thể tìm thấy và tham gia.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Không đủ thành viên';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thành viên',
    );
    return 'Cộng đồng của bạn cần có ít nhất $_temp0 trước khi có thể được liệt kê trong Khám phá.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Trạng thái:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Đang chờ';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Đã duyệt';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Đã từ chối';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Đã gỡ';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Lý do: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Cộng đồng của bạn đã được liệt kê trong Khám phá. Bạn có thể cập nhật thông tin chi tiết bên dưới hoặc rút lại để gỡ bỏ.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Đơn đăng ký của bạn đang chờ xét duyệt. Bạn vẫn có thể cập nhật chi tiết hoặc rút lại đơn đăng ký.';

  @override
  String get guildSettingsDiscoveryCategory => 'Danh mục';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Chọn danh mục mô tả đúng nhất về cộng đồng của bạn. Bạn có thể thay đổi bất cứ lúc nào.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Ngôn ngữ chính';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Ngôn ngữ mà hầu hết cộng đồng của bạn sử dụng. Ngôn ngữ này được dùng để lọc kết quả trong Khám phá.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Mô tả';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Mô tả về cộng đồng của bạn';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Cần có mô tả.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Mô tả phải có ít nhất $minLength ký tự.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Mô tả không được dài quá $maxLength ký tự.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Thẻ tùy chỉnh';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Tối đa $maxTags thẻ giúp mọi người tìm thấy cộng đồng của bạn. Các thẻ này hiển thị khi mọi người tìm kiếm trong Khám phá.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Thêm thẻ và nhấn Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Thêm';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Xóa thẻ $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Không thể thêm thẻ';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Thẻ phải có từ 2 đến $maxLength ký tự và chỉ chứa chữ cái và số.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Bạn chỉ có thể thêm tối đa $maxTags thẻ.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Áp dụng';

  @override
  String get guildSettingsDiscoverySave => 'Lưu';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Rút đơn';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Đã gửi đơn đăng ký Khám phá';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Đã cập nhật thông tin trên Khám phá';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Đã rút đơn đăng ký Khám phá';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Không thể rút đơn đăng ký';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Thử lại sau giây lát.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Tìm theo tên người dùng hoặc ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count thành viên';
  }

  @override
  String get guildMembersRecentTitle => 'Thành viên gần đây';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Hiển thị $displayedCount trên tổng số $totalCount thành viên';
  }

  @override
  String get guildMembersSort => 'Sắp xếp';

  @override
  String get guildSettingsMembersSortNewest => 'Mới nhất trước';

  @override
  String get guildMembersSortOldest => 'Cũ nhất trước';

  @override
  String get guildMembersColumnName => 'Tên';

  @override
  String get guildMembersColumnMemberSince => 'Thành viên từ';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Đã tham gia $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Cách tham gia';

  @override
  String get guildMembersColumnRoles => 'Vai trò';

  @override
  String get guildMembersFilterMemberSince => 'Lọc theo ngày tham gia';

  @override
  String get guildMembersFilterJoinedProduct => 'Lọc theo ngày tạo tài khoản';

  @override
  String get guildMembersFilterJoinMethod => 'Lọc theo cách thức tham gia';

  @override
  String get guildMembersFilterRoles => 'Lọc theo vai trò';

  @override
  String get guildMembersFilterAll => 'Tất cả';

  @override
  String get guildMembersFilterPast1Hour => '1 giờ qua';

  @override
  String get guildMembersFilterPast24Hours => '24 giờ qua';

  @override
  String get guildMembersFilterPast7Days => '7 ngày qua';

  @override
  String get guildMembersFilterPast2Weeks => '2 tuần qua';

  @override
  String get guildMembersFilterPast3Weeks => '3 tuần qua';

  @override
  String get guildMembersFilterPast4Weeks => '4 tuần qua';

  @override
  String get guildMembersFilterPast3Months => '3 tháng qua';

  @override
  String get guildMembersFilterCustomRange => 'Khoảng thời gian tùy chỉnh...';

  @override
  String get guildMembersDateRangeTitle => 'Khoảng thời gian tùy chỉnh';

  @override
  String get guildMembersDateAfter => 'Sau ngày';

  @override
  String get guildMembersDateBefore => 'Trước ngày';

  @override
  String get guildMembersClearAll => 'Xóa tất cả';

  @override
  String get guildMembersRowsPerPage => 'Số hàng mỗi trang';

  @override
  String get guildMembersEmptySearch => 'Không có ai khớp với tìm kiếm đó.';

  @override
  String get guildMembersLoadError =>
      'Đã xảy ra lỗi khi tải thành viên. Vui lòng thử lại sau.';

  @override
  String get guildMembersIndexing => 'Đang lập chỉ mục thành viên…';

  @override
  String get guildMembersJoinSourceCreator => 'Người tạo cộng đồng';

  @override
  String get guildMembersJoinSourceInvite => 'Mời';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Mời ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Được mời bởi $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL tùy chỉnh';

  @override
  String get guildMembersJoinSourceBotInvite => 'Lời mời bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Quản trị viên nền tảng';

  @override
  String get guildMembersJoinSourceDiscovery => 'Khám phá';

  @override
  String get guildMembersJoinMethodUnknown => 'Không rõ';

  @override
  String get guildMembersCommunityOwner => 'Chủ sở hữu cộng đồng';

  @override
  String get guildMembersViewAllRoles => 'Xem tất cả vai trò';

  @override
  String get guildMembersJoinedJustNow => 'Vừa xong';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút trước',
      one: '1 phút trước',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ trước',
      one: '1 giờ trước',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Thành viên';

  @override
  String get guildSettingsInvitesTitle => 'Lời mời';

  @override
  String get guildSettingsInvitesDescription =>
      'Xem tất cả lời mời cho cộng đồng này. Để tạo lời mời mới, hãy vào một kênh và dùng nút mời.';

  @override
  String get guildSettingsInvitesEmpty => 'Không có liên kết mời';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Cộng đồng này chưa có liên kết mời nào. Hãy vào một kênh và tạo lời mời để mời mọi người.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Không tải được lời mời';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Đã xảy ra lỗi khi tải lời mời. Vui lòng thử lại.';

  @override
  String get guildSettingsInvitesTryAgain => 'Thử lại';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Hiển thị ngày tạo thay vì ngày hết hạn';

  @override
  String get guildSettingsInvitesPauseInvites => 'Tạm dừng lời mời';

  @override
  String get guildSettingsInvitesEnableInvites => 'Bật lời mời';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Tạm dừng lời mời cho cộng đồng này';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Bật lời mời cho cộng đồng này';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Tạm dừng lời mời? Người dùng mới sẽ không thể tham gia qua liên kết mời cho đến khi bạn bật lại. Thành viên hiện tại sẽ không bị ảnh hưởng.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Bật lời mời? Người dùng sẽ lại có thể tham gia cộng đồng này qua liên kết mời.';

  @override
  String get guildSettingsInvitesPause => 'Tạm dừng';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Đã tạm dừng lời mời cho cộng đồng này.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Lời mời đang tạm dừng vì $productName phát hiện một cuộc tấn công tiềm ẩn. Người dùng mới hiện không thể tham gia.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Người mời:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kênh:';

  @override
  String get guildSettingsInvitesLabelCode => 'Mã:';

  @override
  String get guildSettingsInvitesLabelUses => 'Lượt dùng:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Đã tạo:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Hết hạn:';

  @override
  String get guildSettingsInvitesUnknown => 'Không rõ';

  @override
  String get guildSettingsInvitesNoCategory => 'Không có danh mục';

  @override
  String get guildSettingsInvitesExpired => 'Đã hết hạn';

  @override
  String get guildSettingsInvitesNever => 'Không bao giờ';

  @override
  String get guildSettingsInvitesCopyLink => 'Sao chép liên kết mời';

  @override
  String get guildSettingsInvitesRevoke => 'Thu hồi lời mời';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Không thể thu hồi lời mời';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Liên kết có thể vẫn hoạt động. Vui lòng thử lại sau ít phút.';

  @override
  String get guildSettingsBansDescription =>
      'Xem và quản lý người dùng bị cấm.';

  @override
  String get guildSettingsBansSearchHint => 'Tìm kiếm lệnh cấm';

  @override
  String get guildSettingsBansEmpty => 'Không có người dùng nào bị cấm.';

  @override
  String get guildSettingsBanExpiresLabel => 'Hết hạn';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Không tìm thấy lệnh cấm nào khớp với tìm kiếm của bạn.';

  @override
  String get guildSettingsBanDetailsTitle => 'Chi tiết lệnh cấm';

  @override
  String get guildSettingsBanViewDetails => 'Xem chi tiết';

  @override
  String get guildSettingsBannedOn => 'Bị cấm vào';

  @override
  String get guildSettingsBannedBy => 'Bị cấm bởi';

  @override
  String get guildSettingsRevokeBanTitle => 'Bỏ cấm';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Bạn có chắc chắn muốn gỡ bỏ lệnh cấm đối với $displayName không? Họ sẽ có thể tham gia lại cộng đồng.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Đã thu hồi lệnh cấm đối với $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Cài đặt cộng đồng';

  @override
  String get guildSettingsDeleteCommunity => 'Xóa cộng đồng';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Bạn có chắc chắn muốn xóa cộng đồng này không? Thao tác này không thể hoàn tác. Tất cả kênh, tin nhắn và cài đặt sẽ bị xóa vĩnh viễn.';

  @override
  String get guildSettingsCommunityDeleted => 'Đã xoá cộng đồng';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Không thể xóa cộng đồng này';

  @override
  String get guildSettingsCategoryExpressions => 'Biểu cảm';

  @override
  String get guildSettingsCategoryCommunity => 'Cộng đồng';

  @override
  String get guildSettingsCategoryIntegrations => 'Tích hợp';

  @override
  String get guildSettingsCategoryPeople => 'Mọi người';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Thương hiệu';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Cập nhật biểu tượng, tên, biểu ngữ và ảnh nền lời mời của bạn';

  @override
  String get guildSettingsOverviewBannerUpload => 'Tải ảnh bìa lên';

  @override
  String get guildSettingsOverviewIdleTitle => 'Cài đặt AFK';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Thiết lập kênh AFK và thời gian chờ';

  @override
  String get guildSettingsOverviewSystemTitle => 'Hệ thống & chào mừng';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Chọn đích đến cho tin nhắn hệ thống và chào mừng';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Thông báo mặc định';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Các cộng đồng có hơn 250 người sẽ tự động chuyển sang chế độ \"chỉ nhắc đến\". Cài đặt ban đầu của bạn sẽ được giữ nguyên và khôi phục nếu số thành viên cộng đồng giảm xuống dưới 250 người.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Cho phép đặt tên kênh văn bản linh hoạt';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Ẩn vương miện chủ sở hữu cộng đồng';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Ảnh bìa tách riêng';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Hiển thị ảnh bìa trong phần riêng bên dưới tiêu đề cộng đồng.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Tải biểu tượng lên';

  @override
  String get guildSettingsOverviewRemoveImage => 'Xóa';

  @override
  String get guildSettingsOverviewSplashTitle => 'Ảnh nền lời mời';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Ảnh nền nhúng trò chuyện';

  @override
  String get guildSettingsOverviewUploadBackground => 'Tải ảnh nền lên';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Không có ảnh bìa cộng đồng';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Không có ảnh nền lời mời';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Xem trước';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Xem trước lời mời của bạn sẽ hiển thị thế nào với khách truy cập.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Tên kênh văn bản';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Vương miện chủ sở hữu cộng đồng';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Cấu hình xem biểu tượng vương miện có hiển thị bên cạnh chủ sở hữu cộng đồng hay không';

  @override
  String get guildSettingsSplashCardAlignment => 'Căn chỉnh thẻ';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Căn giữa';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Trái';

  @override
  String get guildSettingsSplashAlignmentRight => 'Phải';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Chỉ áp dụng trên màn hình rộng.';

  @override
  String get permissionReadMessageHistory => 'Đọc lịch sử tin nhắn';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Thay đổi những gì người dùng không có $permission có thể xem';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Sử dụng một cửa sổ bật lên riêng để đặt ngày giới hạn lịch sử tin nhắn cho các thành viên không có quyền $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Mở ngưỡng lịch sử tin nhắn';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Ngưỡng lịch sử tin nhắn';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Bật ngưỡng lịch sử tin nhắn';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Ngày giới hạn';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Thành viên không có quyền Đọc Lịch sử Tin nhắn có thể xem tin nhắn được gửi sau ngày này.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Đã cập nhật ngưỡng lịch sử tin nhắn';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Cho phép chữ in hoa và dấu cách trong tên kênh văn bản. Tắt sẽ giới hạn tên chỉ dùng chữ thường với dấu gạch nối và dấu gạch dưới.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Ẩn biểu tượng vương miện bên cạnh chủ sở hữu cộng đồng trên mọi giao diện.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Biểu tượng động yêu cầu tính năng cộng đồng Biểu tượng động.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Ảnh động nền cộng đồng yêu cầu tính năng Ảnh động nền của cộng đồng.';

  @override
  String get guildSettingsAfkChannel => 'Kênh AFK / không hoạt động';

  @override
  String get guildSettingsAfkChannelHint =>
      'Di chuyển thành viên đến kênh này khi họ không hoạt động.';

  @override
  String get guildSettingsNoAfkChannel => 'Không có kênh AFK';

  @override
  String get guildSettingsAfkTimeout => 'Thời gian chờ AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 phút';

  @override
  String get guildSettingsAfkTimeout5Min => '5 phút';

  @override
  String get guildSettingsAfkTimeout15Min => '15 phút';

  @override
  String get guildSettingsAfkTimeout30Min => '30 phút';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 giờ';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds giây';
  }

  @override
  String get guildSettingsSystemChannel => 'Kênh đích';

  @override
  String get guildSettingsSystemChannelHint =>
      'Tin nhắn chào mừng và hệ thống sẽ xuất hiện ở đây.';

  @override
  String get guildSettingsNoSystemChannel => 'Không có kênh hệ thống';

  @override
  String get guildSettingsHideJoinMessages => 'Ẩn tin nhắn tham gia';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Ẩn tin nhắn tham gia trong kênh đích.';

  @override
  String get guildSettingsDefaultNotifications => 'Cài đặt thông báo mặc định';

  @override
  String get guildSettingsNotificationsAll => 'Tất cả tin nhắn';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Thông báo cho tất cả tin nhắn';

  @override
  String get guildSettingsNotificationsMentions => 'Chỉ nhắc đến';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Chỉ thông báo khi được nhắc đến';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Tối đa 10MB. Tối thiểu: 960×540px (tỷ lệ 16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Tối đa 10MB. Tối thiểu: 960×540px (tỷ lệ 16:9). Hiển thị trong các lượt mời nhúng trên trò chuyện.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Lọc nội dung';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Tự động sàng lọc tin nhắn có nội dung nhạy cảm trong các kênh không được đánh dấu là nội dung người lớn.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Các cộng đồng được liệt kê trong Khám phá phải quét tin nhắn từ tất cả thành viên. Bạn không thể thay đổi cài đặt này khi cộng đồng của bạn đang được liệt kê trong Khám phá.';

  @override
  String get guildSettingsContentFilterOff => 'Tắt';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Để cộng đồng tự kiểm duyệt';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Lọc thành viên chưa có vai trò';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Được đề xuất cho hầu hết các cộng đồng';

  @override
  String get guildSettingsContentFilterAll => 'Lọc tất cả';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Bảo vệ tối đa cho không gian thân thiện với gia đình';

  @override
  String get guildSettingsContentWarningToggle => 'Hiển thị cảnh báo nội dung';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Bật lời nhắc đồng ý trước khi vào bất kỳ kênh nào.';

  @override
  String get guildSettingsContentWarningText => 'Văn bản cảnh báo tùy chỉnh';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Phần này có chứa nội dung nhạy cảm.';

  @override
  String get guildSettingsModeration2faTitle => 'Yêu cầu 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Yêu cầu xác thực hai yếu tố cho người kiểm duyệt trước khi họ có thể cấm, đuổi, tạm dừng hoặc xóa tin nhắn.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Yêu cầu 2FA cho hành động kiểm duyệt';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Bật 2FA cho tài khoản của bạn để thay đổi cài đặt này';

  @override
  String get guildSettingsEmojiSearchHint => 'Tìm biểu tượng cảm xúc';

  @override
  String get guildSettingsEmojiUploadTitle => 'Tải biểu tượng cảm xúc lên';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Ô biểu tượng cảm xúc';

  @override
  String get guildSettingsEmojiDropZone =>
      'Kéo và thả tệp biểu tượng cảm xúc vào đây';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Không tải được biểu tượng cảm xúc. Vui lòng thử lại sau.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Không tìm thấy biểu tượng cảm xúc nào khớp với tìm kiếm của bạn.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Bạn đã đạt đến số lượng biểu tượng cảm xúc tối đa. Hãy xóa bớt một số biểu tượng cảm xúc hiện có để tạo chỗ trống.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Tên biểu tượng cảm xúc cần có ít nhất 2 ký tự và có thể dùng chữ cái, số và dấu gạch dưới. Biểu tượng cảm xúc phải nhỏ hơn $maxSize. Ảnh tĩnh sẽ tự động được đổi kích thước thành 128x128 pixel và nén lại. Biểu tượng cảm xúc động và SVG phải nằm sẵn trong giới hạn này.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Không thể thêm một số biểu tượng cảm xúc';

  @override
  String get guildSettingsEmojiRenameTitle => 'Đổi tên biểu tượng cảm xúc';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 ký tự, chữ cái, số, dấu gạch dưới.';

  @override
  String get guildSettingsEmojiColumnName => 'Tên';

  @override
  String get guildSettingsEmojiColumnUploader => 'Đã tải lên bởi';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Xóa biểu tượng cảm xúc';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Xóa :$name:? Thao tác này không thể hoàn tác.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Xóa biểu tượng cảm xúc này khỏi bộ nhớ và CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Tên biểu tượng cảm xúc phải có ít nhất 2 ký tự';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Tên biểu tượng cảm xúc không được dài quá 32 ký tự';

  @override
  String get guildSettingsEmojiInvalidNameTitle =>
      'Tên biểu tượng cảm xúc không hợp lệ';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Không thể đổi tên biểu tượng cảm xúc này';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Không thể xóa biểu tượng cảm xúc này';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Cho phép người khác sao chép biểu tượng cảm xúc của bạn';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Khi bật, thành viên của các cộng đồng khác có thể dùng lối tắt \"Nhân bản\" một chạm trong ứng dụng cho các biểu tượng cảm xúc tùy chỉnh của bạn. Việc này không ngăn họ lưu hình ảnh và tự tải lên.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Cho phép người khác sao chép sticker của bạn';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Khi bật, thành viên của các cộng đồng khác có thể dùng lối tắt \"Nhân bản\" một chạm trong ứng dụng cho các nhãn dán tùy chỉnh của bạn. Việc này không ngăn họ lưu hình ảnh và tự tải lên.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Chỉ những thành viên có quyền \"$permission\" mới có thể thay đổi điều này.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Không thể cập nhật cài đặt nhân bản biểu tượng cảm xúc';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Không thể cập nhật cài đặt nhân bản nhãn dán';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emoji không hoạt ảnh ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emoji động ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Tìm nhãn dán';

  @override
  String get guildSettingsStickerSlotsTitle => 'Ô nhãn dán';

  @override
  String get guildSettingsStickerUploadTitle => 'Tải nhãn dán lên';

  @override
  String get guildSettingsStickerDropZone =>
      'Kéo và thả tệp nhãn dán vào đây (từng tệp một)';

  @override
  String get guildSettingsStickerDensity => 'Mật độ nhãn dán';

  @override
  String get guildSettingsStickerDensityCozy => 'Thoải mái';

  @override
  String get guildSettingsStickerDensityCompact => 'Thu gọn';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Không tải được nhãn dán';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Đã xảy ra lỗi khi tải nhãn dán. Vui lòng thử lại.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Không tìm thấy nhãn dán nào khớp với tìm kiếm của bạn.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Bạn đã đạt đến số lượng nhãn dán tối đa. Xóa một số nhãn dán hiện có để tạo thêm chỗ trống.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Nhãn dán được lưu ở kích thước 320x320 pixel và không được vượt quá $maxSize. Ảnh tĩnh sẽ được tự động thay đổi kích thước và nén. Nhãn dán động và SVG phải đã phù hợp với giới hạn này.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Thêm nhãn dán';

  @override
  String get guildSettingsStickerEditTitle => 'Chỉnh sửa nhãn dán';

  @override
  String get guildSettingsStickerNameLabel => 'Tên';

  @override
  String get guildSettingsStickerNameHint => 'Nhãn dán tuyệt vời của tôi';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Mô tả';

  @override
  String get guildSettingsStickerDescriptionHint => 'Mô tả nhãn dán';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Thẻ ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Thêm thẻ';

  @override
  String get guildSettingsStickerTagAdd => 'Thêm';

  @override
  String get guildSettingsStickerNameRequired => 'Cần có tên';

  @override
  String get guildSettingsStickerNameTooShort => 'Tên phải có ít nhất 2 ký tự';

  @override
  String get guildSettingsStickerNameTooLong => 'Tên phải có tối đa 30 ký tự';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Mô tả phải dưới 500 ký tự';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Không thể tạo nhãn dán này';

  @override
  String get guildSettingsStickerDeleteTitle => 'Xóa nhãn dán';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Xóa \"$name\"? Thao tác này không thể hoàn tác.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Xóa nhãn dán này khỏi bộ nhớ và CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Không thể xóa sticker này';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Để tạo webhook, hãy mở $channelSettingsPath. Bạn vẫn có thể chỉnh sửa và sắp xếp tất cả các webhook hiện có tại đây.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Người dùng bị cấm';

  @override
  String get guildSettingsInvitesTableInviter => 'Người mời';

  @override
  String get guildSettingsInvitesTableChannel => 'Kênh';

  @override
  String get guildSettingsInvitesTableCode => 'Mã';

  @override
  String get guildSettingsInvitesTableUses => 'Lượt dùng';

  @override
  String get guildSettingsInvitesTableCreated => 'Đã tạo';

  @override
  String get guildSettingsInvitesTableExpires => 'Hết hạn';

  @override
  String get guildSettingsAuditLogFilterUser => 'Lọc theo người dùng';

  @override
  String get guildSettingsAuditLogFilterAction => 'Lọc theo hành động';

  @override
  String get createDm => 'Tạo tin nhắn trực tiếp';

  @override
  String get createGroupDm => 'Tạo tin nhắn nhóm';

  @override
  String get createDmNewMessage => 'Tin nhắn mới';

  @override
  String get createDmSelectFriends => 'Chọn bạn bè';

  @override
  String get createDmChooseFriendsSubtitle => 'Chọn bạn bè để nhắn tin.';

  @override
  String get createDmSearchFriends => 'Tìm bạn bè';

  @override
  String get createDmNoFriendsFound => 'Không tìm thấy bạn bè nào';

  @override
  String get createDmNoFriendsYet => 'Bạn chưa có người bạn nào';

  @override
  String get createDmClaimToStartDms =>
      'Xác nhận tài khoản để bắt đầu tin nhắn trực tiếp.';

  @override
  String get createDmVerifyToStartDms =>
      'Xác minh email của bạn để bắt đầu tin nhắn trực tiếp.';

  @override
  String get createDmVerifyYourEmail => 'Xác minh email của bạn';

  @override
  String get createDmNewGroup => 'Nhóm mới';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Tạo nhóm mới với $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Xác nhận nhóm mới';

  @override
  String get createDmCreateNewGroup => 'Tạo nhóm mới';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Xóa $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Bạn đã có một nhóm với những người dùng này rồi. Bạn có thực sự muốn tạo một nhóm mới không? Cũng được thôi!';

  @override
  String get createDmNoActivityYet => 'Chưa có hoạt động nào';

  @override
  String get createDmSomeUsersCantBeAdded => 'Không thể thêm một số người dùng';

  @override
  String get createDmCreateWithoutThem => 'Tạo nhóm không có họ';

  @override
  String get createDmUnaddableIntro =>
      'Không thể thêm những người sau vào tin nhắn nhóm này:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Tạo nhóm DM với $count người nhận còn lại và bỏ qua những người khác?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Không còn người nhận nào để tạo tin nhắn nhóm.';

  @override
  String get createDmUnaddableUserNotFound => 'Không tìm thấy người dùng';

  @override
  String get createDmUnaddableBlocked =>
      'Bạn không thể nhắn tin cho người dùng này';

  @override
  String get createDmUnaddableNotFriends =>
      'Không có trong danh sách bạn bè của bạn';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Không cho phép được thêm vào tin nhắn nhóm';

  @override
  String get dmListMessagesTitle => 'Tin nhắn';

  @override
  String get dmListDirectMessagesTitle => 'Tin nhắn trực tiếp';

  @override
  String get dmListFriendsButton => 'Bạn bè';

  @override
  String get keybindsSearchShortcuts => 'Tìm kiếm phím tắt';

  @override
  String get keybindSectionDefaults => 'Mặc định';

  @override
  String get keybindSectionMessages => 'Tin nhắn';

  @override
  String get keybindSectionNavigation => 'Điều hướng';

  @override
  String get keybindSectionDragAndDrop => 'Kéo và thả';

  @override
  String get keybindSectionChat => 'Trò chuyện';

  @override
  String get keybindSectionVoiceAndVideo => 'Thoại và video';

  @override
  String get keybindSectionMisc => 'Khác';

  @override
  String get keybindActionShowShortcutsList => 'Hiện danh sách phím tắt';

  @override
  String get keybindActionCopyText => 'Sao chép văn bản';

  @override
  String get keybindActionMarkUnread => 'Đánh dấu là chưa đọc';

  @override
  String get keybindActionFocusTextarea =>
      'Chuyển tiêu điểm vào vùng nhập văn bản';

  @override
  String get keybindActionSwitchCommunities => 'Chuyển đổi giữa các cộng đồng';

  @override
  String get keybindActionSwitchChannels => 'Chuyển đổi giữa các kênh';

  @override
  String get keybindActionHistoryBack => 'Quay lại lịch sử kênh đã xem';

  @override
  String get keybindActionHistoryForward =>
      'Đi tới kênh kế tiếp trong lịch sử đã xem';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Chuyển nhanh giữa các kênh chưa đọc';

  @override
  String get keybindActionJumpMentionChannels =>
      'Chuyển nhanh giữa các kênh chưa đọc có nhắc đến bạn';

  @override
  String get keybindActionJumpCurrentCall => 'Chuyển đến cuộc gọi hiện tại';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Chuyển qua lại giữa cộng đồng gần nhất và tin nhắn trực tiếp';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Chuyển sang cộng đồng hoặc tin nhắn trực tiếp trước đó';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Chuyển sang cộng đồng hoặc tin nhắn trực tiếp tiếp theo';

  @override
  String get keybindActionGoToDms => 'Đi đến tin nhắn trực tiếp';

  @override
  String get keybindActionGoToFirstCommunity => 'Đi đến cộng đồng đầu tiên';

  @override
  String get keybindActionGoToSecondCommunity => 'Đi đến cộng đồng thứ hai';

  @override
  String get keybindActionGoToThirdCommunity => 'Đi đến cộng đồng thứ ba';

  @override
  String get keybindActionGoToFourthCommunity => 'Đi đến cộng đồng thứ tư';

  @override
  String get keybindActionGoToFifthCommunity => 'Đi đến cộng đồng thứ năm';

  @override
  String get keybindActionGoToSixthCommunity => 'Đi đến cộng đồng thứ sáu';

  @override
  String get keybindActionGoToSeventhCommunity => 'Đi đến cộng đồng thứ bảy';

  @override
  String get keybindActionGoToEighthCommunity => 'Đi đến cộng đồng thứ tám';

  @override
  String get keybindActionToggleQuickSwitcher => 'Bật/tắt bộ chuyển đổi nhanh';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Tạo hoặc tham gia cộng đồng';

  @override
  String get keybindActionStartDragAndDrop => 'Bắt đầu kéo và thả';

  @override
  String get keybindActionMove => 'Di chuyển';

  @override
  String get keybindActionDropItem => 'Thả mục';

  @override
  String get keybindActionCancel => 'Hủy';

  @override
  String get keybindActionMarkCommunityRead => 'Đánh dấu cộng đồng là đã đọc';

  @override
  String get keybindActionMarkChannelRead => 'Đánh dấu kênh đã đọc';

  @override
  String get keybindActionStartGroupDm => 'Tạo tin nhắn nhóm';

  @override
  String get keybindActionTogglePinnedMessages => 'Bật/tắt tin nhắn đã ghim';

  @override
  String get keybindActionToggleInbox => 'Bật/tắt hộp thư đến';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Đánh dấu kênh hộp thư đến trên cùng là đã đọc';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Đánh dấu tất cả kênh hộp thư đến là đã đọc';

  @override
  String get keybindActionToggleMemberList =>
      'Bật/tắt danh sách thành viên hoặc trò chuyện thoại';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Mở/đóng bảng chọn biểu tượng cảm xúc';

  @override
  String get keybindActionToggleGifPicker => 'Mở/đóng bảng chọn GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Mở/đóng bảng chọn nhãn dán';

  @override
  String get keybindActionScrollChatUp => 'Cuộn trò chuyện lên';

  @override
  String get keybindActionScrollChatDown => 'Cuộn trò chuyện xuống';

  @override
  String get keybindActionJumpOldestUnread =>
      'Chuyển đến tin nhắn chưa đọc cũ nhất';

  @override
  String get keybindActionFocusComposer =>
      'Chuyển tiêu điểm vào vùng nhập văn bản';

  @override
  String get keybindActionUploadFile => 'Tải tệp lên';

  @override
  String get keybindActionCopyChannelLink => 'Sao chép liên kết kênh';

  @override
  String get keybindActionSendVoiceMessage => 'Gửi tin nhắn thoại';

  @override
  String get keybindActionAnswerCall => 'Trả lời cuộc gọi đến';

  @override
  String get keybindActionDeclineCall => 'Từ chối cuộc gọi đến';

  @override
  String get keybindActionStartDmCall =>
      'Bắt đầu cuộc gọi trong tin nhắn trực tiếp hoặc nhóm';

  @override
  String get keybindActionToggleSoundboard => 'Bật/tắt bảng âm thanh';

  @override
  String get keybindActionToggleCompactCallView =>
      'Mở rộng hoặc thu gọn chế độ xem cuộc gọi nhỏ gọn';

  @override
  String get keybindActionPushToTalkPriority => 'Nhấn để nói (ưu tiên)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Ưu tiên hoạt động giọng nói';

  @override
  String get keybindActionOpenHelp => 'Mở trợ giúp';

  @override
  String get keybindActionSearchMessages => 'Tìm tin nhắn';

  @override
  String get keybindActionOpenContextMenu => 'Mở menu ngữ cảnh';

  @override
  String get keybindActionOpenSettings => 'Mở cài đặt của bạn';

  @override
  String get keybindActionOpenThemeStudio => 'Mở cửa sổ bật lên studio chủ đề';

  @override
  String get keybindActionZoomIn => 'Phóng to';

  @override
  String get keybindActionZoomOut => 'Thu nhỏ';

  @override
  String get keybindActionZoomReset => 'Đặt lại thu phóng';

  @override
  String get clipboardPasteFailed =>
      'Không thể dán. Khay nhớ tạm trống hoặc bị ứng dụng này chặn.';

  @override
  String get homeQuickActionDms => 'Tin nhắn trực tiếp';

  @override
  String get assistantNeedsLogin => 'Mở Fluxer và đăng nhập trước.';

  @override
  String get assistantNotInVoice => 'Bạn không có trong cuộc gọi.';

  @override
  String get assistantNotFound => 'Fluxer không thể tìm thấy mục đó.';

  @override
  String get assistantDmsDisabled =>
      'Tin nhắn trực tiếp đã bị tắt trên máy chủ này.';

  @override
  String get assistantFailed => 'Fluxer không thể hoàn thành tác vụ đó.';

  @override
  String get assistantOkMuted => 'Đã tắt micrô.';

  @override
  String get assistantOkUnmuted => 'Đã bật micrô.';

  @override
  String get assistantOkLeftVoice => 'Đã rời kênh thoại.';

  @override
  String get assistantOkJoinedVoice => 'Đang tham gia kênh thoại.';

  @override
  String get assistantOkStartedCall => 'Đang bắt đầu cuộc gọi.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Đã đặt trạng thái thành $status.';
  }

  @override
  String get assistantOkOpened => 'Đang mở Fluxer.';

  @override
  String get assistantOkMessageSent => 'Đã gửi tin nhắn.';

  @override
  String get assistantOkCustomStatusSet => 'Đã cập nhật trạng thái tùy chỉnh.';

  @override
  String get assistantOkCustomStatusCleared => 'Đã xóa trạng thái tùy chỉnh.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kênh thông báo';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Đăng các bản cập nhật mà các cộng đồng khác có thể theo dõi vào kênh của họ';

  @override
  String get channelDetailsAnnouncementChannel => 'Kênh thông báo';

  @override
  String get channelSettingsAnnouncementChannel => 'Kênh thông báo';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Cho phép các cộng đồng khác theo dõi kênh này và nhận bản sao những gì bạn đăng.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle => 'Dừng làm kênh thông báo?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kênh đang theo dõi kênh này. Việc chuyển đổi kênh này thành kênh văn bản sẽ xóa các lượt theo dõi đó.',
      one:
          '1 kênh đang theo dõi kênh này. Việc chuyển đổi kênh này thành kênh văn bản sẽ xóa lượt theo dõi đó.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Chuyển kênh này thành kênh văn bản sẽ khiến mọi kênh đang theo dõi nó ngừng theo dõi.';

  @override
  String get channelSettingsConvertChannel => 'Chuyển đổi';

  @override
  String get channelSettingsConvertFailed => 'Không thể chuyển đổi kênh này';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Vẫn còn kênh khác đang theo dõi kênh này. Hãy xóa các lượt theo dõi đó trước khi chuyển đổi.';

  @override
  String get channelMenuFollow => 'Theo dõi kênh';

  @override
  String get channelFollowTitle => 'Theo dõi kênh này';

  @override
  String get channelFollowBody =>
      'Chọn nơi các tin nhắn đã xuất bản của kênh sẽ hiển thị. Bạn có thể bỏ theo dõi bất cứ lúc nào trong Cài đặt cộng đồng → Webhook.';

  @override
  String get channelFollowCommunity => 'Cộng đồng';

  @override
  String get channelFollowChannel => 'Kênh';

  @override
  String get channelFollowAgeWarning =>
      'Đây là kênh giới hạn độ tuổi. Các cập nhật chỉ có thể được gửi đến các kênh giới hạn độ tuổi.';

  @override
  String get channelFollowContentWarning =>
      'Kênh này có cảnh báo nội dung. Các cập nhật chỉ có thể được gửi đến các kênh có cảnh báo nội dung hoặc giới hạn độ tuổi.';

  @override
  String get channelFollowHiddenHint =>
      'Cộng đồng và kênh mà bạn không thể quản lý webhook sẽ bị ẩn.';

  @override
  String get channelFollowEmpty =>
      'Bạn không thể quản lý webhook ở bất kỳ cộng đồng nào. Hãy yêu cầu quản trị viên theo dõi kênh này.';

  @override
  String get channelFollowSubmit => 'Theo dõi';

  @override
  String get channelFollowFailed => 'Không thể theo dõi kênh này.';

  @override
  String get channelFollowSuccessTitle => 'Các bản cập nhật đang được gửi đến!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Các tin nhắn được đăng trong $sourceName sẽ hiển thị trong #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Đã hiểu!';

  @override
  String get channelFollowBarrier =>
      'Theo dõi kênh này để nhận các thông báo này trong kênh bạn chọn.';

  @override
  String get channelHeaderFollow => 'Theo dõi kênh';

  @override
  String get chatMessagePublish => 'Đăng';

  @override
  String get chatMessagePublished => 'Đã đăng';

  @override
  String get chatMessagePublishConfirmTitle => 'Đăng tin nhắn?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Thao tác này sẽ gửi một bản sao đến mọi kênh theo dõi kênh này.';

  @override
  String get chatMessagePublishedToast => 'Tin nhắn đã được đăng';

  @override
  String get chatMessageAlreadyPublished => 'Tin nhắn này đã được đăng.';

  @override
  String get chatMessagePublishFailedTitle => 'Không thể đăng tin nhắn này';

  @override
  String get chatMessagePublishFailedBody =>
      'Đã xảy ra lỗi. Vui lòng thử lại sau.';

  @override
  String get chatMessagePublishLimitTitle => 'Chậm lại chút';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Bạn có thể đăng lại sau $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Bạn đang đăng quá nhanh. Vui lòng thử lại sau.';

  @override
  String get chatMessageDeletePublished =>
      'Thao tác này cũng xóa các bản sao đã được gửi đến các kênh theo dõi kênh này.';

  @override
  String get chatMessageEditPublishedTitle => 'Chỉnh sửa tin nhắn đã đăng?';

  @override
  String get chatMessageEditPublishedBody =>
      'Thao tác này cập nhật các bản sao đã được gửi đến các kênh theo dõi kênh này.';

  @override
  String get chatMessageEditPublishedSave => 'Lưu';

  @override
  String get chatMessageEditLimitTitle => 'Chậm lại chút';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Bạn có thể chỉnh sửa lại tin nhắn đã đăng này sau $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Bạn đang chỉnh sửa tin nhắn đã đăng này quá nhanh. Vui lòng thử lại sau.';

  @override
  String get chatMessageOriginalDeleted => '[Tin nhắn gốc đã bị xóa]';

  @override
  String get userTagCommunity => 'Cộng đồng';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username đã cho kênh này theo dõi $source. Các tin nhắn được đăng ở đó sẽ xuất hiện tại đây.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username đã cho kênh này theo dõi $source.';
  }

  @override
  String get publishNudgeNotSent => 'Chưa gửi cho người theo dõi.';

  @override
  String get publishNudgeHideForever => 'Không hiển thị lại';

  @override
  String get publishNudgeDismiss => 'Bỏ qua';

  @override
  String get channelSettingsFollowedChannels => 'Kênh đang theo dõi';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Các kênh thông báo mà kênh này đang theo dõi. Bỏ theo dõi để ngừng nhận bản sao.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kênh thông báo được theo dõi bởi các kênh trong cộng đồng này.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Từ $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Đã tạm dừng cập nhật vì kênh nguồn không còn khả dụng.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Bỏ theo dõi $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Kênh này sẽ ngừng nhận bản sao từ kênh thông báo đó.';

  @override
  String get channelSettingsUnfollow => 'Bỏ theo dõi';

  @override
  String get crosspostCommunityTitle => 'Cộng đồng';

  @override
  String get crosspostGoToCommunity => 'Đi đến cộng đồng';

  @override
  String get crosspostJoinCommunity => 'Tham gia cộng đồng';

  @override
  String get crosspostSourceFailed =>
      'Không thể tải cộng đồng này. Hãy thử lại sau.';

  @override
  String crosspostMembers(int count) {
    return '$count thành viên';
  }

  @override
  String crosspostOnline(int count) {
    return '$count trực tuyến';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giây',
      one: '1 giây',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Loại kênh không được hỗ trợ';

  @override
  String get channelUnsupportedBody =>
      'Phiên bản ứng dụng này không hỗ trợ loại kênh này.';

  @override
  String get channelDetailsUnsupportedChannel => 'Kênh không được hỗ trợ';

  @override
  String get forumChannelTypeForum => 'Diễn đàn';

  @override
  String get forumChannelTypeForumDescription =>
      'Bài đăng được sắp xếp theo chủ đề và thẻ';

  @override
  String get forumChannelTypeMedia => 'Ảnh & video';

  @override
  String get forumChannelTypeMediaDescription =>
      'Bài đăng xoay quanh hình ảnh và video';

  @override
  String get forumNewPost => 'Bài đăng mới';

  @override
  String get forumNewMediaPost => 'Bài đăng phương tiện mới';

  @override
  String get forumSearchPosts => 'Tìm kiếm bài đăng';

  @override
  String get forumViewOptions => 'Sắp xếp và hiển thị';

  @override
  String get forumSearchIndexing =>
      'Tính năng tìm kiếm vẫn đang được chuẩn bị cho cộng đồng này. Bài đăng sẽ xuất hiện ở đây ngay khi sẵn sàng.';

  @override
  String get forumNoPosts => 'Chưa có bài đăng nào';

  @override
  String get forumNoPostsHint =>
      'Hãy là người đầu tiên bắt đầu cuộc trò chuyện tại đây.';

  @override
  String get forumNoSearchResults =>
      'Không có bài đăng nào khớp với tìm kiếm của bạn';

  @override
  String get forumNoSearchResultsHint =>
      'Thử dùng từ khác hoặc xóa bộ lọc thẻ.';

  @override
  String get forumCreateFirstPost => 'Tạo bài đăng đầu tiên';

  @override
  String get forumOlderPosts => 'Bài đăng cũ hơn';

  @override
  String get forumPostsLoadFailed => 'Không thể tải bài đăng.';

  @override
  String get forumRetry => 'Thử lại';

  @override
  String get forumPostPinned => 'Đã ghim';

  @override
  String get forumPostLocked => 'Đã khóa';

  @override
  String get forumPostArchived => 'Đã lưu trữ';

  @override
  String get forumPostNewBadge => 'Mới';

  @override
  String get forumPostStarterDeleted => 'Tin nhắn gốc đã bị xóa.';

  @override
  String get forumPostBlockedAuthor => 'Bài đăng từ người bạn đã chặn';

  @override
  String get threadBlockedAuthor => 'Luồng từ người bạn đã chặn';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn mới',
      one: '$count tin nhắn mới',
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
  String get forumPostReact => 'Thêm cảm xúc mặc định';

  @override
  String get forumOpenPost => 'Mở bài đăng';

  @override
  String get forumEditTags => 'Chỉnh sửa thẻ';

  @override
  String get forumSaveTags => 'Lưu thẻ';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chọn tối đa $count thẻ.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Ghim bài đăng';

  @override
  String get forumUnpinPost => 'Bỏ ghim bài đăng';

  @override
  String get forumMarkPostRead => 'Đánh dấu đã đọc';

  @override
  String get forumReportPost => 'Báo cáo bài đăng';

  @override
  String get forumCopyPostLink => 'Sao chép liên kết';

  @override
  String get forumPostGuidelines => 'Quy tắc đăng bài';

  @override
  String get forumGuidelinesPlaceholder =>
      'Cho mọi người biết nên đăng gì ở đây và đăng như thế nào.';

  @override
  String get forumPostTitle => 'Tiêu đề';

  @override
  String get forumPostMessage => 'Tin nhắn';

  @override
  String get forumPostMessagePlaceholder =>
      'Viết tin nhắn đầu tiên cho bài đăng của bạn';

  @override
  String get forumPostMediaPlaceholder => 'Thêm chú thích';

  @override
  String get forumPostTags => 'Thẻ';

  @override
  String get forumPostTagsRequired => 'Thẻ (bắt buộc)';

  @override
  String get forumPostAddMedia => 'Thêm phương tiện';

  @override
  String get forumPostAddFile => 'Thêm tệp';

  @override
  String get forumPostRemoveAttachment => 'Xóa tệp đính kèm';

  @override
  String get forumPostSubmit => 'Đăng';

  @override
  String get forumPostTitleRequired => 'Hãy đặt tiêu đề cho bài đăng của bạn.';

  @override
  String get forumPostMediaRequired =>
      'Thêm ít nhất một ảnh hoặc video để đăng ở đây.';

  @override
  String get forumPostContentRequired => 'Hãy viết tin nhắn hoặc thêm tệp.';

  @override
  String get forumSortLatestActivity => 'Hoạt động gần đây';

  @override
  String get forumSortCreationTime => 'Ngày đăng';

  @override
  String get forumLayoutList => 'Dạng danh sách';

  @override
  String get forumLayoutGallery => 'Dạng lưới ảnh';

  @override
  String get forumNewPostsUnread => 'Hiển thị chưa đọc khi có bài đăng mới';

  @override
  String get forumNewPostsUnreadDescription =>
      'Đánh dấu kênh này là chưa đọc khi có người tạo bài đăng.';

  @override
  String get forumPostSlowmode => 'Chế độ chậm khi đăng bài';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Thời gian chờ giữa các lần tạo bài đăng. Người có quyền \"$bypassSlowmodePermissionLabel\" có thể bỏ qua giới hạn này.';
  }

  @override
  String get forumMessageSlowmode => 'Chế độ chậm cho tin nhắn trong bài đăng';

  @override
  String get forumMessageSlowmodeDescription =>
      'Chế độ chậm áp dụng cho tin nhắn trong các bài đăng mới.';

  @override
  String get forumDefaultAutoArchive => 'Ẩn sau thời gian không hoạt động';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Bài đăng mới sẽ được lưu trữ sau khoảng thời gian không có hoạt động này.';

  @override
  String get forumDefaultReaction => 'Cảm xúc mặc định';

  @override
  String get forumSetDefaultReaction => 'Chọn một biểu tượng cảm xúc';

  @override
  String get forumChangeDefaultReaction => 'Thay đổi';

  @override
  String get forumRemoveDefaultReaction => 'Xóa';

  @override
  String get forumDefaultSortOrder => 'Thứ tự sắp xếp mặc định';

  @override
  String get forumDefaultLayout => 'Bố cục mặc định';

  @override
  String get forumTagMatchSetting => 'Bộ lọc thẻ';

  @override
  String get forumTagMatchSome => 'Khớp với bất kỳ thẻ nào đã chọn';

  @override
  String get forumTagMatchAll => 'Khớp với tất cả thẻ đã chọn';

  @override
  String get forumRequireTag => 'Bắt buộc gắn thẻ';

  @override
  String get forumRequireTagDescription =>
      'Mọi người phải chọn ít nhất một thẻ khi tạo bài đăng.';

  @override
  String get forumHideMediaDownloads => 'Ẩn tùy chọn tải xuống phương tiện';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Ẩn các tùy chọn tải xuống, mở trong trình duyệt và sao chép liên kết cho ảnh và video trong bài đăng.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Thẻ ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Thẻ giúp mọi người tìm và lọc bài đăng. Chỉ người kiểm duyệt mới có thể gắn thẻ được kiểm duyệt.';

  @override
  String get forumCreateTag => 'Tạo thẻ';

  @override
  String get forumEditTag => 'Chỉnh sửa thẻ';

  @override
  String get forumSaveTag => 'Lưu thẻ';

  @override
  String get forumDeleteTag => 'Xóa thẻ';

  @override
  String get forumTagName => 'Tên thẻ';

  @override
  String get forumTagEmoji => 'Biểu tượng cảm xúc';

  @override
  String get forumTagRemoveEmoji => 'Xóa biểu tượng cảm xúc';

  @override
  String get forumTagModerated => 'Chỉ người kiểm duyệt mới có thể gắn';

  @override
  String get forumTagModeratedDescription =>
      'Chỉ những thành viên có quyền quản lý luồng mới có thể gắn hoặc gỡ thẻ này.';

  @override
  String get forumTagModeratedBadge => 'Được kiểm duyệt';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Bạn có thể đăng lại sau $seconds giây.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Bắt đầu ở chế độ P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Âm thanh và video được truyền trực tiếp giữa những người tham gia, với độ trễ thấp hơn. Những người tham gia khác có thể thấy địa chỉ IP của bạn. Tối đa $maxParticipants người có thể tham gia. Ai không thể kết nối trực tiếp sẽ không thể tham gia cho đến khi có người chuyển sang cuộc gọi tiêu chuẩn.';
  }

  @override
  String get voiceP2pStartConfirm => 'Bắt đầu ở chế độ P2P';

  @override
  String get voiceP2pStartStandard => 'Bắt đầu cuộc gọi tiêu chuẩn';

  @override
  String get voiceP2pJoinTitle => 'Tham gia cuộc gọi P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Cuộc gọi này kết nối trực tiếp những người tham gia. Những người tham gia khác có thể thấy địa chỉ IP của bạn. Tối đa $maxParticipants người có thể tham gia. Nếu bạn không thể kết nối trực tiếp, bạn sẽ không thể tham gia cho đến khi có người chuyển sang cuộc gọi tiêu chuẩn.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Kênh này chỉ cho phép cuộc gọi P2P. Những người tham gia kết nối trực tiếp và có thể thấy địa chỉ IP của bạn. Tối đa $maxParticipants người có thể tham gia. Nếu bạn không thể kết nối trực tiếp, bạn sẽ không thể tham gia.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Tham gia';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Không hỏi lại, luôn đồng ý';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Luôn đồng ý tham gia cuộc gọi P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Tham gia cuộc gọi P2P mà không cần hỏi. Những người tham gia khác có thể thấy địa chỉ IP của bạn.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Kết nối trực tiếp. Âm thanh và video được mã hóa giữa những người tham gia.';

  @override
  String get voiceP2pSwitchToStandard => 'Chuyển sang cuộc gọi tiêu chuẩn';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Mọi người trong cuộc gọi sẽ chuyển sang cuộc gọi tiêu chuẩn qua máy chủ.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Không thể tạo kết nối trực tiếp. Hãy rời cuộc gọi hoặc chuyển mọi người sang cuộc gọi tiêu chuẩn.';

  @override
  String get voiceP2pUnavailableError => 'Cuộc gọi P2P hiện không khả dụng.';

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
      'Đây là cuộc gọi P2P và cần bạn đồng ý để tham gia.';

  @override
  String get voiceChannelFullError => 'Cuộc gọi này đã đầy.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Không thể chia sẻ màn hình từ thiết bị này trong cuộc gọi P2P.';

  @override
  String get channelMenuJoinP2p => 'Bắt đầu cuộc gọi P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Chỉ cuộc gọi P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Những người tham gia kết nối trực tiếp và có thể thấy địa chỉ IP của nhau. Mọi người phải đồng ý trước khi tham gia. Tối đa $maxParticipants người có thể tham gia.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Không thể kết nối trực tiếp với $name';
  }

  @override
  String get favoritesRenameCategory => 'Đổi tên danh mục';

  @override
  String get friendAcceptFailedTitle => 'Không chấp nhận được lời mời kết bạn';

  @override
  String get friendAcceptUnavailable =>
      'Lời mời kết bạn đó không còn khả dụng. Hãy làm mới và thử lại.';

  @override
  String get friendAcceptClaimToAccept =>
      'Hoàn tất đăng ký để chấp nhận lời mời kết bạn.';

  @override
  String get friendAcceptFailedMessage =>
      'Không chấp nhận được lời mời kết bạn. Vui lòng thử lại.';

  @override
  String get friendCancelFailedTitle => 'Không thể hủy lời mời kết bạn';

  @override
  String get friendIgnoreFailedTitle => 'Không thể bỏ qua lời mời kết bạn';

  @override
  String get friendIgnoreFailedMessage =>
      'Không thể bỏ qua lời mời kết bạn. Vui lòng thử lại.';

  @override
  String get friendRemoveFailedTitle => 'Không thể hủy kết bạn';

  @override
  String get friendRemoveFailedMessage =>
      'Không thể hủy kết bạn với người này. Vui lòng thử lại.';

  @override
  String get userBlockFailedTitle => 'Không thể chặn người dùng';

  @override
  String get userBlockSystemAccount => 'Không thể chặn tài khoản này.';

  @override
  String get userBlockFailedMessage =>
      'Không thể chặn người dùng này. Vui lòng thử lại.';

  @override
  String get userUnblockFailedTitle => 'Không thể bỏ chặn người dùng';

  @override
  String get userUnblockFailedMessage =>
      'Không thể bỏ chặn người dùng này. Vui lòng thử lại.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Hủy lời mời kết bạn với $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Đã xảy ra lỗi';

  @override
  String get errorUnexpectedTryAgain =>
      'Đã xảy ra lỗi không mong muốn. Vui lòng thử lại.';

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
  String get errorMessagingPausedTitle => 'Tính năng nhắn tin đang tạm dừng';

  @override
  String get errorMessagingPausedMessage =>
      'Tính năng nhắn tin trên tài khoản của bạn đang tạm dừng. Hãy kiểm tra email và làm một bước đơn giản để tiếp tục.';

  @override
  String get errorFeatureDisabledTitle => 'Tính năng tạm thời bị tắt';

  @override
  String get errorFeatureDisabledMessage =>
      'Tính năng này đang tạm dừng. Vui lòng thử lại sau.';

  @override
  String get dmErrorStartConversationTitle =>
      'Không thể bắt đầu cuộc trò chuyện này';

  @override
  String get dmErrorCannotMessageMessage =>
      'Họ có thể không nhận tin nhắn từ bạn, hoặc hai bạn không còn ở chung cộng đồng nào.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Người dùng này không còn tồn tại. Hãy làm mới và thử lại.';

  @override
  String get dmErrorClaimMessage =>
      'Bạn cần xác nhận tài khoản trước khi có thể bắt đầu tin nhắn trực tiếp.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Bạn cần xác minh địa chỉ email trước khi có thể bắt đầu tin nhắn trực tiếp.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Nhóm này có quá nhiều người';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Bạn đã thêm nhiều người hơn số lượng cho phép trong tin nhắn nhóm. Hãy xóa bớt một vài người và thử lại.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Bạn đã đạt đến giới hạn tin nhắn nhóm';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Bạn hoặc người mà bạn đang thêm đã mở số lượng tin nhắn nhóm tối đa. Hãy rời khỏi một nhóm rồi thử lại.';

  @override
  String get groupDmAddFailedTitle => 'Không thể thêm vào nhóm';

  @override
  String get groupDmInviteFailedTitle => 'Không thể tạo liên kết mời';

  @override
  String get dmCloseFailedTitle => 'Không thể đóng tin nhắn trực tiếp';

  @override
  String get groupDmLeaveFailedTitle => 'Không thể rời nhóm';

  @override
  String get inviteJoinFailedTitle => 'Không thể tham gia cộng đồng';

  @override
  String get inviteErrorPausedMessage =>
      'Quản trị viên đã tạm dừng lời mời, bạn không thể tham gia ngay bây giờ.';

  @override
  String get inviteErrorAtCapacityTitle => 'Cộng đồng đã đầy';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Cộng đồng này đã đạt đến giới hạn thành viên tối đa và hiện không chấp nhận thành viên mới.';

  @override
  String get inviteErrorPresenceTitle => 'Cần có kết nối Gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'Lời mời tạm thời cần kết nối đang hoạt động. Hãy kiểm tra kết nối của bạn và thử lại.';

  @override
  String get inviteErrorBannedTitle => 'Bạn đã bị cấm';

  @override
  String get inviteErrorBannedMessage =>
      'Bạn đã bị cấm khỏi cộng đồng này và không thể tham gia.';

  @override
  String get inviteErrorIpBannedTitle => 'IP của bạn đã bị cấm';

  @override
  String get inviteErrorIpBannedMessage =>
      'Địa chỉ IP của bạn đã bị cấm khỏi cộng đồng này và bạn không thể tham gia.';

  @override
  String get inviteErrorClaimTitle => 'Cần xác minh tài khoản';

  @override
  String get inviteErrorClaimMessage =>
      'Trước tiên, hãy thêm email và mật khẩu vào tài khoản của bạn.';

  @override
  String get leaveCommunityFailedTitle => 'Không thể rời khỏi cộng đồng';

  @override
  String get leaveCommunityFailedMessage =>
      'Không thể rời đi ngay lúc này. Vui lòng thử lại sau giây lát.';

  @override
  String get chatSendFailedTitle => 'Tin nhắn của bạn chưa được gửi';

  @override
  String get chatSendFailedMessage => 'Thử gửi lại tin nhắn của bạn.';

  @override
  String get chatSendTooQuickTitle => 'Bạn đang gửi tin nhắn quá nhanh';

  @override
  String get chatRateLimitedMessage =>
      'Hãy chậm lại và đợi một lát trước khi thử lại.';

  @override
  String get chatMatureContentTitle => 'Nội dung người lớn không được phép';

  @override
  String get chatMatureContentGuildMessage =>
      'Kênh này không được đánh dấu là nội dung người lớn. Nội dung người lớn chỉ có thể được gửi trong các kênh được đánh dấu là nội dung người lớn. Hãy yêu cầu người kiểm duyệt cập nhật kênh này nếu phù hợp.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Bạn hoặc người bạn đang nhắn tin đã chọn chặn nội dung nhạy cảm trong tin nhắn trực tiếp. Mỗi người có thể thay đổi điều này trong $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Nhóm này không được đánh dấu là có nội dung người lớn. Chủ sở hữu nhóm có thể bật \"Nội dung người lớn\" trong cài đặt nhóm nếu mọi người trong nhóm từ 18 tuổi trở lên.';

  @override
  String get chatFileTooLargeTitle => 'Kích thước tệp quá lớn';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Một hoặc nhiều tệp bạn đang tải lên vượt quá giới hạn kích thước tối đa là $maxSize cho mỗi tệp.';
  }

  @override
  String get chatHeavyTitle => 'Chà, nặng quá';

  @override
  String get chatReactionsHeavyMessage =>
      'Tin nhắn này nặng quá. Bạn cần gỡ bớt một số cảm xúc trước khi có thể thêm nữa.';

  @override
  String get chatReactionTimedOut =>
      'Bạn không thể thêm cảm xúc mới khi đang bị tạm dừng.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tệp',
    );
    return 'Bạn chỉ có thể tải lên $_temp0 mỗi lần. Hãy thử lại với ít tệp hơn.';
  }

  @override
  String get chatEditTooQuickTitle => 'Bạn đang chỉnh sửa tin nhắn quá nhanh';

  @override
  String get chatEditFailedMessage => 'Thử chỉnh sửa lại tin nhắn của bạn.';

  @override
  String get chatDeleteTooQuickTitle => 'Bạn đang xóa tin nhắn quá nhanh';

  @override
  String get chatDeleteTooQuickMessage =>
      'Đợi một lát trước khi xóa thêm tin nhắn.';

  @override
  String get chatDeleteFailedTitle => 'Không xóa được tin nhắn này';

  @override
  String get chatDeleteFailedMessage => 'Thử xóa lại tin nhắn đó.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Không thể xóa tệp đính kèm';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Hãy thử xóa tệp đính kèm đó lại.';

  @override
  String get chatAltTextFailedTitle => 'Không thể cập nhật văn bản thay thế';

  @override
  String get chatAltTextUnknownMessage => 'Tin nhắn này không còn tồn tại.';

  @override
  String get chatAltTextNoPermission => 'Bạn không thể chỉnh sửa tin nhắn này.';

  @override
  String get chatAltTextUnavailable =>
      'Tính năng chỉnh sửa tạm thời không khả dụng. Vui lòng thử lại sau.';

  @override
  String get chatAltTextFailedMessage =>
      'Không thể cập nhật văn bản thay thế. Vui lòng thử lại.';

  @override
  String get chatPinFailedTitle => 'Không ghim được tin nhắn';

  @override
  String get chatUnpinFailedTitle => 'Không thể bỏ ghim tin nhắn';

  @override
  String get chatPinFailedMessage => 'Đã xảy ra lỗi. Vui lòng thử lại sau.';

  @override
  String get chatPinBlockedMessage =>
      'Hiện tại bạn không thể tương tác với người dùng này.';

  @override
  String get bookmarkLimitTitle => 'Đã đạt giới hạn tin nhắn đã lưu';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tin nhắn đã lưu',
    );
    return 'Bạn đã có $_temp0. Hãy xóa một tin nhắn để thêm tin nhắn khác.';
  }

  @override
  String get errorContentBlockedTitle => 'Nội dung bị chặn';

  @override
  String get errorContentBlockedMessage =>
      'Hành động của bạn không thể hoàn tất vì đã bị hệ thống an toàn của chúng tôi gắn cờ. Nếu bạn cho rằng đây là lỗi, vui lòng liên hệ bộ phận hỗ trợ.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Hành động của bạn không thể hoàn tất vì đã bị hệ thống an toàn của chúng tôi gắn cờ. Nếu bạn cho rằng đây là lỗi, vui lòng liên hệ quản trị viên của máy chủ này.';

  @override
  String get channelDeletedToast => 'Đã xóa kênh';

  @override
  String get categoryDeletedToast => 'Đã xóa danh mục';

  @override
  String get channelDeleteNoPermissionTitle => 'Bạn không thể xóa mục này';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Bạn không có quyền xóa kênh này.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Bạn không có quyền xóa danh mục này.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Đã bị xóa';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Kênh này không còn tồn tại. Kênh có thể đã bị xóa.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Danh mục này không còn tồn tại. Danh mục có thể đã bị xóa.';

  @override
  String get channelDeleteFailedChannelTitle => 'Không thể xóa kênh này';

  @override
  String get channelDeleteFailedCategoryTitle => 'Không thể xóa danh mục này';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Không thể cập nhật quyền kênh';

  @override
  String get channelSettingsSaveFailedTitle => 'Không thể lưu cài đặt kênh';

  @override
  String get emojiSlotsFullTitle => 'Không còn ô trống cho biểu tượng cảm xúc';

  @override
  String get stickerSlotsFullTitle => 'Không có ô nhãn dán nào khả dụng';

  @override
  String get emojiSomeFailedMessage =>
      'Xem lại các tệp này và thử lại với hình ảnh nhỏ hơn hoặc đơn giản hơn.';

  @override
  String get emojiNameInvalidCharacters =>
      'Tên biểu tượng cảm xúc chỉ được dùng chữ cái, chữ số và dấu gạch dưới.';

  @override
  String get emojiErrorGoneTitle => 'Biểu tượng cảm xúc này không còn tồn tại';

  @override
  String get emojiRenameGoneMessage =>
      'Biểu tượng cảm xúc có thể đã bị xóa. Tên đã được khôi phục về trạng thái ban đầu.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Bạn không thể đổi tên biểu tượng cảm xúc này';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Bạn không có quyền đổi tên biểu tượng cảm xúc này. Tên đã được khôi phục về trạng thái trước đó.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Vui lòng đợi một lát rồi thử đổi tên lại.';

  @override
  String get emojiRenameFailedMessage =>
      'Tên đã được khôi phục về trạng thái trước đó. Vui lòng thử lại sau giây lát.';

  @override
  String get emojiDeleteGoneMessage => 'Có vẻ như biểu tượng này đã bị xóa.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Bạn không thể xóa biểu tượng cảm xúc này';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Bạn không có quyền xóa biểu tượng cảm xúc này.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Vui lòng đợi một lát rồi thử xóa lại.';

  @override
  String get stickerTooLargeTitle => 'Nhãn dán quá lớn';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Dịch vụ tải lên đã từ chối nhãn dán này vì lớn hơn $maxSize. Hãy thử một tệp nhỏ hơn, một hình ảnh đơn giản hơn hoặc một ảnh động ngắn hơn.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Đã xảy ra lỗi khi chuẩn bị nhãn dán này. Hãy thử một tệp khác hoặc thử lại sau giây lát.';

  @override
  String get stickerUpdateFailedTitle => 'Không thể cập nhật nhãn dán này';

  @override
  String get moderationTimeoutFailed =>
      'Không thể tạm dừng thành viên. Vui lòng thử lại.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Không thể gỡ tạm dừng. Vui lòng thử lại.';

  @override
  String get moderationKickFailed =>
      'Không thể đuổi thành viên. Vui lòng thử lại.';

  @override
  String get moderationBanFailed =>
      'Không thể cấm thành viên. Vui lòng thử lại.';

  @override
  String get transferOwnershipFailedTitle => 'Không thể chuyển quyền sở hữu';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Hiện không thể chuyển quyền sở hữu cho $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Không thể thu hồi lệnh cấm';

  @override
  String get voiceModerationNoPermissionTitle => 'Bạn không thể làm điều đó';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Bạn không có quyền thực hiện thao tác này với thành viên này.';

  @override
  String get voiceModerationLeftTitle => 'Họ đã rời cuộc gọi';

  @override
  String get voiceModerationLeftMessage =>
      'Thành viên này không còn kết nối với kênh thoại nữa.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Không tìm thấy thành viên';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Thành viên này không còn trong cộng đồng. Vui lòng làm mới và thử lại.';

  @override
  String get voiceJoinTimedOut =>
      'Bạn không thể tham gia khi đang bị tạm dừng.';

  @override
  String get voiceJoinClaimAccount =>
      'Xác nhận tài khoản để tham gia kênh thoại này.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Xác nhận tài khoản để bắt đầu hoặc tham gia cuộc gọi 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Kênh thoại này đã đạt đến giới hạn người dùng. Vui lòng thử lại sau hoặc tham gia một kênh khác.';

  @override
  String get voiceJoinConnectionLimit =>
      'Bạn đã đạt đến giới hạn kết nối của kênh thoại này.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Kênh thoại này không còn khả dụng.';

  @override
  String get avatarUploadFailedTitle => 'Không thể tải ảnh đại diện lên';

  @override
  String get bannerUploadFailedTitle => 'Không thể tải ảnh bìa lên';

  @override
  String get animatedImageUseStatic => 'Hãy tải lên ảnh tĩnh thay thế.';

  @override
  String get passkeyDeleteFailedTitle => 'Không thể xóa khóa truy cập';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Tính năng thanh toán hiện không khả dụng';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Tính năng thanh toán tạm thời không khả dụng. Vui lòng thử lại sau giây lát.';

  @override
  String get premiumNoSubscriptionTitle =>
      'Không có gói đăng ký đang hoạt động';

  @override
  String get premiumNoSubscriptionMessage =>
      'Chúng tôi không tìm thấy gói đăng ký đang hoạt động nào trên tài khoản này. Vui lòng làm mới và thử lại.';

  @override
  String get premiumAlreadyCancelingTitle => 'Đã đặt lịch hủy';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Gói đăng ký của bạn đã được đặt lịch hủy vào cuối chu kỳ thanh toán.';

  @override
  String get premiumNotCancelingTitle => 'Gói đăng ký chưa được lên lịch hủy';

  @override
  String get premiumNotCancelingMessage =>
      'Gói đăng ký của bạn chưa được đặt lịch hủy, nên không có gì để kích hoạt lại.';

  @override
  String get premiumCancelFailedTitle => 'Không thể hủy gói đăng ký của bạn';

  @override
  String get premiumCancelFailedMessage =>
      'Đã xảy ra lỗi khi hủy gói đăng ký của bạn. Vui lòng thử lại sau giây lát.';

  @override
  String get premiumReactivateFailedTitle =>
      'Không thể kích hoạt lại gói đăng ký của bạn';

  @override
  String get premiumReactivateFailedMessage =>
      'Đã xảy ra lỗi khi kích hoạt lại gói đăng ký của bạn. Vui lòng thử lại sau giây lát.';

  @override
  String get premiumRefundConfirmTitle =>
      'Hoàn tiền giao dịch gần đây nhất của bạn?';

  @override
  String get premiumRefundConfirmBody =>
      'Thao tác này sẽ hoàn tiền cho hóa đơn gần đây nhất của bạn và hủy mọi gói đăng ký liên quan. Bạn sẽ không thể tự hoàn tiền lại trong 30 ngày tới.';

  @override
  String get premiumRefundConfirm => 'Hoàn tiền giao dịch';

  @override
  String get premiumRefundIssuedToast =>
      'Đã hoàn tiền. Có thể mất vài ngày làm việc để hiển thị.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Ngoài thời gian hoàn tiền';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Giao dịch mua gần đây nhất của bạn đã quá thời gian hoàn tiền. Vui lòng liên hệ bộ phận hỗ trợ nếu có vấn đề về thanh toán.';

  @override
  String get premiumRefundCooldownTitle => 'Bạn vừa yêu cầu hoàn tiền gần đây';

  @override
  String get premiumRefundCooldownMessage =>
      'Bạn đã sử dụng tính năng tự hoàn tiền gần đây. Bạn có thể hoàn tiền lại sau khi thời gian chờ kết thúc.';

  @override
  String get premiumRefundNothingTitle => 'Không có gì để hoàn tiền';

  @override
  String get premiumRefundNothingMessage =>
      'Chúng tôi không tìm thấy giao dịch mua gần đây nào để hoàn tiền cho tài khoản này.';

  @override
  String get premiumRefundFailedTitle =>
      'Không thể hoàn tiền giao dịch mua này';

  @override
  String get premiumRefundFailedMessage =>
      'Đã xảy ra lỗi khi hoàn tiền cho bạn. Hãy liên hệ với bộ phận hỗ trợ nếu lỗi này vẫn tiếp diễn.';

  @override
  String get premiumVerifyEmailTitle => 'Xác minh email của bạn trước';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Bạn cần xác minh email trước khi có thể mua $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Thanh toán không khả dụng';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Tài khoản này đã bị chặn thanh toán. Liên hệ $supportEmail nếu bạn cần trợ giúp.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Thanh toán bị chặn cho tài khoản này.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Không thể kết nối tới $domain. Hãy kiểm tra kết nối internet của bạn rồi thử lại.';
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
