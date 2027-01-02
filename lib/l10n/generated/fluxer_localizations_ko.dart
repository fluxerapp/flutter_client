// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class FluxerLocalizationsKo extends FluxerLocalizations {
  FluxerLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get chatJumpToPresent => '현재 메시지로 이동';

  @override
  String get chatViewingOlderMessages => '이전 메시지를 보고 있습니다';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => '읽지 않은 첫 메시지로 이동';

  @override
  String get chatNewMessagesBarMarkAsRead => '읽음으로 표시';

  @override
  String get chatNewMessagesBarMarkRead => '읽음으로 표시';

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

    return '$compactTime 이후 새 메시지 $unreadCountString개 이상';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '새 메시지 $unreadCount개',
      one: '새 메시지 $unreadCount개',
    );
    return '$compactTime 이후 $_temp0';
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

    return '$shortTime 이후 새 메시지 $unreadCountString개 이상';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '새 메시지 $unreadCount개',
    );
    return '$shortTime 이후 $_temp0';
  }

  @override
  String get reconnectingBody => '인스턴스에 문제가 발생했습니다.\n곧 해결될 것입니다!';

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
  String get gatewayReconnectingToast => '다시 연결 중…';

  @override
  String get gatewayReconnectTryAgain => '다시 시도';

  @override
  String get gatewayConnectedToast => '연결됨';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast => '오프라인 상태입니다. 다시 온라인이 되면 Fluxer가 다시 연결됩니다.';

  @override
  String get sessionExpiredToast => '세션이 만료되었습니다. 다시 로그인해 주세요.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return '회원님의 계정은 $date에 삭제됩니다. 그 전에 로그인하면 삭제가 취소됩니다.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      '회원님의 계정은 삭제가 예약되어 있습니다. 삭제일 전에 로그인하면 삭제가 취소됩니다.';

  @override
  String get accountDeletionImmediateNotice =>
      '지금 회원님의 계정을 삭제하고 있습니다. 계정에 이메일 주소가 있으면 삭제가 끝났을 때 이메일로 알려 드립니다.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => '지금 회원님의 계정을 삭제하고 있습니다.';

  @override
  String get accountDisabledNotice =>
      '회원님의 계정은 비활성화되어 있습니다. 다시 사용하고 싶을 때 언제든 로그인하세요.';

  @override
  String splashStartupFailed(String error) {
    return '시작 실패: $error';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get splashConnectionLost => '연결 끊김';

  @override
  String get splashViewOnStatusPage => '상태 페이지에서 보기';

  @override
  String get splashConnectionIssuesPrompt => '연결에 문제가 있나요?';

  @override
  String get splashStatusPageLink => '상태 페이지';

  @override
  String get splashReadIncident => '사고 내용 보기';

  @override
  String get splashIncidentHistory => '사고 기록';

  @override
  String get nagbarLearnMore => '자세히 알아보기';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return '$localizedTime에 예정된 점검이 있습니다. 예상 소요 시간: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return '점검이 진행 중입니다. 예상 소요 시간: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => '점검이 완료되었습니다.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return '$displayName님, 계정을 등록해 액세스 권한을 잃지 않도록 하세요.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return '$displayName님, 이메일 주소를 확인해 주세요.';
  }

  @override
  String get verificationResendEmail => '이메일 재전송';

  @override
  String get verificationEmailSent => '인증 이메일을 보냈습니다. 받은편지함을 확인해 주세요.';

  @override
  String get verificationEmailRateLimited =>
      '인증 이메일을 너무 많이 요청했습니다. 잠시 기다렸다가 다시 시도해 주세요.';

  @override
  String get nagbarOpenSettings => '설정 열기';

  @override
  String get systemPermissionSettingsTitle => '권한 사용 설정';

  @override
  String get systemPermissionSettingsOpenSettings => '설정 열기';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName에서 마이크에 액세스할 수 없습니다. 기기 개인 정보 설정에서 마이크 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName에서 카메라에 액세스할 수 없습니다. 기기 개인 정보 설정에서 카메라 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName이(가) 사진 라이브러리에 액세스할 수 없습니다. 기기 개인 정보 설정에서 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName에서 알림을 보내려면 권한이 필요합니다. 기기 설정에서 권한을 활성화할 수 있습니다.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return '구독 갱신에 실패했지만 $productName 혜택을 $graceDate까지 계속 이용할 수 있습니다. 지금 조치를 취하지 않으면 모든 혜택을 잃게 됩니다.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName 구독을 갱신하지 못했습니다. $graceDate까지는 $productName 혜택을 계속 이용할 수 있습니다.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return '$productName 구독이 만료되었습니다. 혜택을 계속 이용하려면 지금 갱신하세요.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName 구독이 만료되었습니다.';
  }

  @override
  String get nagbarManageSubscription => '구독 관리';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullName에 오신 것을 환영합니다. $productName의 특별 혜택을 살펴보고 구독을 관리하세요.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName 기능 보기';
  }

  @override
  String get nagbarGiftInventoryOne => '선물 인벤토리에 새 선물 코드가 있습니다.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return '선물 인벤토리에 새 선물 코드 $count개가 있습니다.';
  }

  @override
  String get nagbarViewGiftInventory => '선물함 보기';

  @override
  String get nagbarVisionaryMfa => 'Visionary 계정을 보호하기 위해 2단계 인증을 사용 설정하세요.';

  @override
  String get nagbarEnableMfa => '2단계 인증 사용';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification => '메시지와 멘션을 놓치지 않도록 알림을 허용하세요.';

  @override
  String get nagbarEnableNotifications => '알림 켜기';

  @override
  String get email => '이메일';

  @override
  String get emailInvalid => '유효한 이메일 주소를 입력해주세요.';

  @override
  String get password => '비밀번호';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get logIn => '로그인';

  @override
  String get logInWithPasskey => '보안 키로 로그인';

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
          '로그인하면 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
      'terms': '로그인하면 <terms>이용약관</terms>에 동의하는 것으로 간주됩니다.',
      'other': '로그인하면 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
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
    return '$provider로 계속하기';
  }

  @override
  String get organizationSsoProvider => '소속 기관의 SSO 공급자로 로그인하세요.';

  @override
  String get failedToStartSso => 'SSO를 시작하지 못했습니다';

  @override
  String get ssoCancelled => 'SSO 로그인이 취소되었습니다';

  @override
  String preferSso(String provider) {
    return '$provider를 사용하시겠어요? $provider로 계속 진행하세요.';
  }

  @override
  String get needAccountPrompt => '계정이 없으신가요? ';

  @override
  String get register => '가입하기';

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
  String get orDivider => '또는';

  @override
  String get cancel => '취소';

  @override
  String get ipAuthCheckEmail => '이메일을 확인해 주세요';

  @override
  String ipAuthDescription(String email) {
    return '로그인을 승인하는 링크를 이메일로 보냈습니다. $email 받은 편지함을 열어주세요.';
  }

  @override
  String get ipAuthConnectionLost => '연결 끊김';

  @override
  String get ipAuthConnectionLostDescription =>
      '승인을 기다리는 동안 연결이 끊어졌습니다. 다시 시도해주세요.';

  @override
  String get ipAuthLinkExpired => '로그인 링크가 만료되었습니다';

  @override
  String get ipAuthLinkExpiredDescription => '이 인증 링크가 만료되었습니다. 다시 로그인해주세요.';

  @override
  String get ipAuthResendEmail => '이메일 재전송';

  @override
  String get ipAuthResent => '다시 보냄';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds초';
  }

  @override
  String get back => '뒤로';

  @override
  String get next => '다음';

  @override
  String get create => '만들기';

  @override
  String get mfaTitle => '2단계 인증';

  @override
  String get mfaChooseMethod => '인증 방법 선택';

  @override
  String get mfaMethodTotp => '인증 앱';

  @override
  String get mfaMethodWebauthn => '보안 키/패스키';

  @override
  String get mfaTotpDescription => '인증 앱의 6자리 코드 또는 백업 코드 중 하나를 입력하세요.';

  @override
  String get mfaCodeLabel => '코드';

  @override
  String get mfaTryAnotherMethod => '다른 방법 시도';

  @override
  String get mfaPasskeyUnavailable =>
      '이 인스턴스의 패스키는 이 앱에서 작동하지 않으며, 회원님의 계정에는 다른 인증 방법이 없습니다. 대신 웹에서 로그인하세요.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => '보안 키/패스키로 시도하기';

  @override
  String get mfaUseBackupCode => '백업 코드 사용';

  @override
  String get mfaUseAuthenticatorCode => '인증 앱 코드 사용';

  @override
  String get accountSelectorTitle => '계정 선택';

  @override
  String get accountSelectorDescription => '계속하려면 계정을 선택하거나 다른 계정을 추가하세요.';

  @override
  String get accountAdd => '계정 추가';

  @override
  String get accountRemoveDescription => '이 계정의 저장된 세션이 제거됩니다.';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifier에서 로그아웃할까요?';
  }

  @override
  String get accountExpired => '만료됨';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name의 세션이 만료되었습니다. 다시 로그인하세요.';
  }

  @override
  String get accountManageTitle => '계정 관리';

  @override
  String get accountSwitchFailed => '계정을 전환할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get profileTabMenuSwitchAccounts => '계정 전환';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => '상태 설정';

  @override
  String get statusOnlineStatusSection => '온라인 상태';

  @override
  String get statusOnline => '온라인';

  @override
  String get statusIdle => '자리 비움';

  @override
  String get statusDnd => '방해 금지';

  @override
  String get statusInvisible => '오프라인 표시';

  @override
  String get statusOffline => '오프라인';

  @override
  String get statusUntilIChangeIt => '변경할 때까지';

  @override
  String get statusDontClear => '지우지 않음';

  @override
  String get statusFor10Seconds => '10초 동안';

  @override
  String get statusClearAfter10Seconds => '10초';

  @override
  String get statusClearAfter15Minutes => '15분';

  @override
  String get statusClearAfter30Minutes => '30분';

  @override
  String get statusClearAfter1Hour => '1시간';

  @override
  String get statusClearAfter3Hours => '3시간';

  @override
  String get statusClearAfter4Hours => '4시간';

  @override
  String get statusClearAfter8Hours => '8시간';

  @override
  String get statusClearAfter24Hours => '24시간';

  @override
  String get statusClearAfter3Days => '3일';

  @override
  String get statusDndDescription => '데스크톱에서는 알림을 받지 않습니다';

  @override
  String get statusInvisibleDescription => '오프라인으로 표시됩니다';

  @override
  String get customStatusSetTitle => '상태 메시지 설정';

  @override
  String get customStatusCurrentHint => '상태 메시지 설정';

  @override
  String get customStatusClear => '상태 메시지 지우기';

  @override
  String get customStatusPlaceholder => '무슨 일이 일어나고 있나요?';

  @override
  String get customStatusChooseEmoji => '이모티콘 선택';

  @override
  String get customStatusClearAfter => '다음 시간 후 지우기';

  @override
  String get customStatusSave => '저장';

  @override
  String get accountActive => '사용 중인 계정';

  @override
  String get signOut => '로그아웃';

  @override
  String get suspendedTemporaryTitle => '계정이 정지되었습니다.';

  @override
  String get suspendedBannedTitle => '계정 영구 정지';

  @override
  String get suspendedClosedTitle => '계정 폐쇄';

  @override
  String get suspendedWhatHappened => '조치 내용';

  @override
  String get suspendedWhy => '사유';

  @override
  String get suspendedHowWeDecided => '결정 과정';

  @override
  String get suspendedHowToAppeal => '이의 제기 방법';

  @override
  String suspendedNoteFromTeam(String statement) {
    return '팀에서 남긴 메모: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return '결정 ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return '규칙: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return '저희 결정이 잘못되었다고 생각되면 $email(으)로 사용자 이름을 포함하여 이메일을 보내 주세요.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return '저희 결정이 잘못되었다고 생각되면 $deadline까지 $email(으)로 이메일을 보내 주세요. 결정 ID와 사용자 이름을 포함해 주세요. 이의 제기는 무료이며, 모든 이의 제기는 담당자가 직접 검토합니다.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return '저희 결정이 잘못되었다고 생각되면 $deadline까지 $email(으)로 이메일을 보내 주세요. 가능하면 계정에 등록된 이메일 주소로 보내고, 결정 ID를 포함해 주세요. 이의 제기는 무료이며, 모든 이의 제기는 담당자가 직접 검토합니다.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return '계정과 데이터 삭제를 요청하려면 계정에 등록된 주소로 $email에 이메일을 보내 주세요.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return '계정과 데이터 삭제를 요청하려면 $email(으)로 사용자 이름을 포함하여 이메일을 보내 주세요.';
  }

  @override
  String get suspendedBackToLogin => '로그인으로 돌아가기';

  @override
  String get forgotPasswordTitle => '비밀번호를 잊으셨나요?';

  @override
  String get forgotPasswordDescription => '이메일 주소를 입력하시면 비밀번호 재설정 링크를 보내드립니다.';

  @override
  String get forgotPasswordSubmit => '재설정 링크 보내기';

  @override
  String get forgotPasswordSentTitle => '이메일을 확인해 주세요';

  @override
  String get forgotPasswordSentDescription =>
      '비밀번호 재설정 안내를 이메일로 보내드렸습니다. 받은 편지함을 확인하고 비밀번호를 재설정하려면 링크를 따르세요.';

  @override
  String get forgotPasswordBackToLogin => '로그인으로 돌아가기';

  @override
  String get resetPasswordTitle => '새 비밀번호 설정';

  @override
  String get resetPasswordDescription => '재설정 프로세스를 완료하려면 아래에 새 비밀번호를 입력하세요.';

  @override
  String get resetPasswordNewPassword => '새 비밀번호';

  @override
  String get resetPasswordConfirm => '새 비밀번호 확인';

  @override
  String get resetPasswordSubmit => '비밀번호 재설정';

  @override
  String get resetPasswordMismatch => '비밀번호가 일치하지 않습니다.';

  @override
  String get recoverAccountTitle => '계정 복구';

  @override
  String get recoverAccountDescription =>
      '복구 키트를 받은 복구 키와 사용자 이름을 입력한 다음, 새 비밀번호를 선택하세요.';

  @override
  String get recoverAccountNoKit =>
      '복구 키트가 없으신가요? 이 인스턴스의 관리자에게 비밀번호 재설정 링크를 요청하세요.';

  @override
  String get recoveryKitTitle => '복구 키트';

  @override
  String get recoveryKitCreatedDescription =>
      '비밀번호를 잊으셨다면, 이 복구 키가 계정에 다시 로그인할 수 있는 유일한 방법입니다. 비밀번호 관리자나 인쇄된 복사본처럼 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitReplacedDescription =>
      '기존 복구 키는 더 이상 작동하지 않습니다. 새 복구 키를 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitRecoveredDescription =>
      '비밀번호가 재설정되었습니다. 이전 복구 키는 더 이상 작동하지 않습니다. 새 복구 키를 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitWarning =>
      '이 키를 가진 사람은 누구나 비밀번호를 재설정할 수 있습니다. 절대 공유하지 마세요.';

  @override
  String get recoveryKitKeyLabel => '복구 키';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName 복구 키트';
  }

  @override
  String get recoveryKitDocumentIntro =>
      '이 페이지를 안전한 곳에 보관하세요. 비밀번호를 잊어버렸을 때 계정에 다시 로그인하는 데 사용할 수 있습니다. 이 복구 키를 가진 사람은 누구나 비밀번호를 재설정할 수 있으므로 절대 공유하지 마세요.';

  @override
  String get recoveryKitInstanceLabel => '인스턴스';

  @override
  String get recoveryKitCreatedAtLabel => '생성됨';

  @override
  String get recoveryKitQrCaption => '스캔하여 복구 페이지를 열고 세부 정보를 미리 입력하세요.';

  @override
  String get recoveryKitStepsTitle => '계정 복구 방법';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl로 이동하거나 QR 코드를 스캔하세요.';
  }

  @override
  String get recoveryKitStepEnter => '사용자 이름과 복구 키를 입력하세요.';

  @override
  String get recoveryKitStepPassword =>
      '새 비밀번호를 선택하세요. 새 복구 키트를 받게 되며, 이 복구 키트는 더 이상 작동하지 않습니다.';

  @override
  String get recoveryKitBackupCodesTitle => '2단계 인증 백업 코드';

  @override
  String get recoveryKitBackupCodesNote => '각 코드는 인증 앱을 대신하여 한 번 사용할 수 있습니다.';

  @override
  String get recoveryKitBackupCodesFailed => '백업 코드를 불러올 수 없습니다.';

  @override
  String get recoveryKitIncludeBackupCodes => '저장되는 이미지에 2단계 인증 백업 코드 포함';

  @override
  String get recoveryKitCopy => '복사';

  @override
  String get recoveryKitCopied => '복구 키를 복사했습니다';

  @override
  String get recoveryKitSaveImage => '이미지 저장';

  @override
  String get recoveryKitSaved => '복구 키트를 저장했습니다';

  @override
  String get recoveryKitSavedToPhotos => '복구 키트를 사진에 저장했습니다';

  @override
  String get recoveryKitSaveFailed =>
      '복구 키트를 저장할 수 없습니다. 다시 시도하거나 대신 키를 복사하세요.';

  @override
  String get recoveryKitAcknowledge => '복구 키트를 안전한 곳에 보관했어요';

  @override
  String get recoveryKitCreateFailed =>
      '복구 키트를 만들 수 없습니다. 나중에 계정 설정에서 만들 수 있습니다.';

  @override
  String get recoveryKitSectionTitle => '복구 키트';

  @override
  String get recoveryKitSectionDescription => '비밀번호를 잊어버렸을 때 재설정할 수 있습니다.';

  @override
  String get recoveryKitNone => '복구 키트가 아직 없습니다';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time에 생성됨';
  }

  @override
  String get recoveryKitCreate => '복구 키트 만들기';

  @override
  String get recoveryKitCreateNew => '새 키트 만들기';

  @override
  String get recoveryKitReplaceTitle => '새 복구 키트를 만드시겠어요?';

  @override
  String get recoveryKitReplaceDescription =>
      '새 복구 키트를 만들면 현재 복구 키트는 작동을 멈춥니다.';

  @override
  String get recoveryKitReminderTitle => '복구 키트 저장';

  @override
  String get recoveryKitReminderBody =>
      '계정에 이메일 주소가 없습니다. 비밀번호를 잊으셨을 경우, 복구 키트가 유일한 복구 방법입니다. 1분이면 충분합니다.';

  @override
  String get registerUsernameSignInHint =>
      '이 사용자 이름으로 로그인합니다. 기억하기 쉬운 이름으로 선택하세요.';

  @override
  String get registerUsernameTaken => '이 사용자 이름은 이미 사용 중입니다';

  @override
  String get registerUsernameAvailable => '이 사용자 이름은 사용할 수 있습니다';

  @override
  String get claimAccountUsernameDescription =>
      '사용자 이름과 비밀번호를 선택하여 계정을 등록하세요. 이 정보로 로그인하므로 기억하기 쉬운 것으로 선택하세요.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      '계정을 아직 등록하지 않으셨습니다. 사용자 이름과 비밀번호가 없으면 다른 기기에서 로그인할 수 없으며 계정에 액세스하지 못할 수 있습니다. 지금 계정을 등록하여 안전하게 보호하세요.';

  @override
  String get registerTitle => '계정 만들기';

  @override
  String get registerDisplayName => '표시 이름 (선택 사항)';

  @override
  String get registerDisplayNameHint => '뭐라고 불러드릴까요?';

  @override
  String get registerUsername => '사용자 이름 (선택 사항)';

  @override
  String get registerUsernameHint => '비워두시면 임의의 사용자 이름이 생성됩니다';

  @override
  String get registerUsernameTagHint => '고유성을 보장하기 위해 4자리 태그가 자동으로 추가됩니다';

  @override
  String get registerDateOfBirth => '생년월일';

  @override
  String get registerDateOfBirthDone => '완료';

  @override
  String get registerDateOfBirthNotSet => '설정 안 됨';

  @override
  String get registerMonth => '월';

  @override
  String get registerDay => '일';

  @override
  String get registerYear => '년';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의합니다',
      'terms': '<terms>이용약관</terms>에 동의합니다',
      'other': '<privacy>개인정보처리방침</privacy>에 동의합니다',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      '이 인스턴스는 불쾌한 콘텐츠나 악의적인 사용자를 용납하지 않으며, 관리자가 이 규칙을 위반하는 콘텐츠와 계정을 삭제할 수 있다는 데 동의합니다.';

  @override
  String get registerConfirmPassword => '비밀번호 확인';

  @override
  String get registerSubmit => '계정 만들기';

  @override
  String get registerHaveAccount => '이미 계정이 있으신가요? ';

  @override
  String get registerPendingApproval =>
      '계정 요청이 승인 대기 중입니다. 관리자가 승인한 후 로그인할 수 있습니다.';

  @override
  String get registerClosed =>
      '현재 가입이 닫혀 있습니다. 계정을 만들려면 관리자가 제공한 가입 링크를 사용하세요.';

  @override
  String get passkeyNoCredentials => '이 앱에 대한 패스키가 없습니다. 대신 이메일과 비밀번호로 로그인하세요.';

  @override
  String get passkeyNoCredentialsForAccount =>
      '이 기기에는 이 계정의 패스키가 없습니다. 패스키를 저장한 기기나 비밀번호 관리자를 사용하세요.';

  @override
  String get passkeyDeviceNotSupported => '이 기기에서는 패스키를 지원하지 않습니다.';

  @override
  String get passkeyDomainNotAssociated =>
      '이 앱에 대한 패스키가 구성되지 않았습니다. 대신 이메일과 비밀번호로 로그인하세요.';

  @override
  String get passkeyTimeout => '패스키 인증 시간이 초과되었습니다. 다시 시도해주세요.';

  @override
  String get passkeyFailed => 'Passkey 인증에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToCreateAccount => '계정을 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToSignIn => '지금 로그인할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorServiceUnavailable =>
      '이 인스턴스를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get errorInvalidEmailOrPassword => '잘못된 이메일 또는 비밀번호입니다.';

  @override
  String get errorInvalidUsernameOrPassword => '사용자 이름 또는 비밀번호가 올바르지 않습니다.';

  @override
  String get errorUnableToSendResetLink => '재설정 링크를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToResetPassword => '비밀번호를 재설정할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get embedInviteJoin => '커뮤니티 참여하기';

  @override
  String get embedInviteGoTo => '커뮤니티로 이동';

  @override
  String embedInviteOnline(String count) {
    return '$count명 온라인';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount명 멤버';
  }

  @override
  String get embedInviteUnknownTitle => '알 수 없는 초대';

  @override
  String get embedInviteUnknownSubtitle => '새로운 초대 링크를 요청해 보세요.';

  @override
  String get embedInviteUnavailable => '초대를 사용할 수 없음';

  @override
  String get embedInviteJoinGroup => '그룹 참여';

  @override
  String get embedInviteAlreadyJoined => '이미 참여함';

  @override
  String get embedInviteDisabled => '초대 비활성화됨';

  @override
  String get embedInvitePaused => '이 커뮤니티의 초대 기능이 일시 중지되었습니다.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName에서 잠재적인 레이드를 감지했습니다. 현재 새 사용자는 참여할 수 없습니다.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      '커뮤니티에서 초대를 일시 중지했습니다. 나중에 다시 시도해 주세요.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName에서 이 커뮤니티에 잠재적인 레이드를 감지했습니다. 초대가 일시 중지되어 지금은 새 사용자가 참여할 수 없습니다.';
  }

  @override
  String get inviteAcceptTitle => '다음 커뮤니티에 초대되었습니다';

  @override
  String get inviteAcceptJoinButton => '커뮤니티 참여하기';

  @override
  String get inviteAcceptGoToButton => '커뮤니티로 이동';

  @override
  String get inviteAcceptInvitesPaused => '초대 일시 중지됨';

  @override
  String get inviteAcceptNotFoundTitle => '초대 유효하지 않음';

  @override
  String get inviteAcceptNotFoundDescription => '이 초대는 만료되었거나 유효하지 않을 수 있습니다.';

  @override
  String get invalidDeepLinkTitle => '링크를 열 수 없습니다';

  @override
  String get invalidDeepLinkDescription =>
      '이 링크가 잘못되었거나, 웹에서만 사용할 수 있거나, 액세스 권한이 없을 수 있습니다. 링크를 확인하고 다시 시도해 보세요.';

  @override
  String get invalidDeepLinkGoHomeButton => '홈으로 이동';

  @override
  String get inviteAcceptJoinGroupButton => '그룹 참여';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName님이 그룹 DM에 초대했습니다.';
  }

  @override
  String get inviteAcceptSomeone => '누군가';

  @override
  String get mentionUnknownChannel => '알-수-없는-채널';

  @override
  String get channelAccessDeniedTitle => '채널 접근이 거부되었습니다';

  @override
  String get channelAccessDeniedDescription => '이 메시지가 전송된 채널에 접근할 수 없습니다.';

  @override
  String get messageJumpLinkNoAccess => '액세스 권한 없음';

  @override
  String get okay => '확인';

  @override
  String get embedThemeTitle => '공유된 테마';

  @override
  String get embedThemeWebOnly => '테마는 웹 또는 데스크톱에서만 가져올 수 있습니다.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return '평생 $productName 비저너리';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count일',
      one: '$productName 1일',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count주',
      one: '$productName 1주',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count개월',
      one: '$productName 1개월',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count년',
      one: '$productName 1년',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return '$creatorTag님으로부터';
  }

  @override
  String get embedGiftClaimHelp => '선물을 받으려면 클릭하세요!';

  @override
  String get embedGiftAlreadyRedeemed => '이미 사용됨';

  @override
  String get embedGiftClaimAccountHelp => '선물을 받으려면 계정을 등록하세요.';

  @override
  String get embedGiftClaim => '선물 받기';

  @override
  String get embedGiftClaimAccount => '선물 받으려면 계정을 등록하세요';

  @override
  String get embedGiftUnknownTitle => '알 수 없는 선물';

  @override
  String get embedGiftUnknownSubtitle => '선물 코드가 유효하지 않거나 이미 사용되었습니다.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productName 구독을 활성화하려면 선물을 받으세요!';
  }

  @override
  String get giftAcceptAlreadyClaimed => '이미 받은 선물입니다.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      '이 선물은 iOS 앱에서 받을 수 없습니다. 데스크톱 앱에서 받을 수 있습니다.';

  @override
  String get giftAcceptMaybeLater => '나중에';

  @override
  String get giftRedeemedToast => '선물 사용 완료!';

  @override
  String get giftRedeemInvalidTitle => '유효하지 않은 선물 코드';

  @override
  String get giftRedeemInvalidMessage => '코드가 유효하지 않거나 이미 사용되었습니다.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => '선물이 이미 사용되었습니다';

  @override
  String get giftRedeemAlreadyRedeemedMessage => '이미 사용된 코드입니다.';

  @override
  String get giftRedeemNotFoundTitle => '선물을 찾을 수 없음';

  @override
  String get giftRedeemNotFoundMessage => '이 코드는 존재하지 않습니다.';

  @override
  String get giftRedeemFailedTitle => '선물 등록에 실패했습니다';

  @override
  String get giftRedeemFailedMessage => '선물을 사용할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get giftVisionaryCannotRedeemTitle => '이 선물은 사용할 수 없어요';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary 계정은 Plutonium 선물을 사용할 수 없습니다. 대신 친구에게 공유할 링크를 복사하세요.';

  @override
  String get giftCopyLink => '선물 링크 복사';

  @override
  String get privacySettings => '개인 정보 보호 설정';

  @override
  String get privacyDirectMessages => 'DM';

  @override
  String get privacyDirectMessagesDescription =>
      '이 커뮤니티의 다른 멤버로부터 직접 메시지를 허용합니다.';

  @override
  String get privacyBotDirectMessages => '봇 DM';

  @override
  String get privacyBotDirectMessagesDescription =>
      '이 커뮤니티의 봇이 보낸 직접 메시지를 받습니다.';

  @override
  String get privacyMutualDmsDisabled =>
      '커뮤니티 관리자가 이 커뮤니티에서 상호 멤버로부터의 직접 메시지 수신을 비활성화했습니다.';

  @override
  String get communityDebug => '커뮤니티 디버그';

  @override
  String get copiedToClipboard => '클립보드에 복사됨';

  @override
  String get notificationSettings => '알림 설정';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName 알림 끄기';
  }

  @override
  String get notificationMuteDescription =>
      '커뮤니티를 음소거하면 멘션되지 않는 한 읽지 않은 표시와 알림이 표시되지 않습니다.';

  @override
  String get notificationCommunitySettings => '커뮤니티 알림 설정';

  @override
  String get notificationAllMessages => '모든 메시지';

  @override
  String get notificationOnlyMentions => '멘션만';

  @override
  String get notificationNothing => '없음';

  @override
  String get notificationSuppressEveryone => '@everyone 및 @here 억제';

  @override
  String get notificationSuppressRoles => '모든 역할 멘션 @무시';

  @override
  String get notificationMobilePush => '모바일 푸시 알림';

  @override
  String get notificationOverrides => '개별 알림 설정';

  @override
  String get notificationSelectChannel => '채널 또는 카테고리 선택';

  @override
  String get notificationOnlyAtMentions => '멘션 시에만 @';

  @override
  String get notificationMuteChannel => '채널 알림 끄기';

  @override
  String get notificationUnmuteChannel => '채널 알림 켜기';

  @override
  String get notificationUseCategoryDefault => '카테고리 기본값 사용';

  @override
  String get notificationUseCommunityDefault => '커뮤니티 기본값 사용';

  @override
  String get notificationNoCategory => '카테고리 없음';

  @override
  String get dmMarkAsRead => '읽음으로 표시';

  @override
  String get dmMuteConversation => 'DM 알림 끄기';

  @override
  String get dmUnmuteConversation => 'DM 알림 켜기';

  @override
  String get dmPinDm => 'DM 고정';

  @override
  String get dmUnpinDm => 'DM 고정 해제';

  @override
  String get dmAlwaysShowInSidebar => '항상 사이드바에 표시';

  @override
  String get dmRemoveFromAlwaysShown => '항상 표시에서 제거';

  @override
  String get dmCloseDm => 'DM 닫기';

  @override
  String get dmCloseDmConfirmTitle => 'DM 닫기';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$username님과의 DM을 정말 닫으시겠어요? 나중에 언제든지 다시 열 수 있습니다.';
  }

  @override
  String get dmDeleteMyMessagesTitle => '이 대화에서 내 메시지를 삭제할까요?';

  @override
  String get dmDeleteMyMessagesDescription =>
      '이 대화에서 회원님이 보낸 모든 메시지가 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get dmCopyChannelId => '채널 ID 복사';

  @override
  String get dmChannelIdCopied => '채널 ID 복사됨';

  @override
  String get dmCopyUserId => '사용자 ID 복사';

  @override
  String get dmUserIdCopied => '사용자 ID 복사됨';

  @override
  String get dmViewProfile => '프로필 보기';

  @override
  String get dmVoiceCall => '음성 통화 시작';

  @override
  String get incomingVoiceCallTitle => '수신 음성 통화';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => '수락';

  @override
  String get incomingVoiceCallDecline => '거절';

  @override
  String get incomingVoiceCallLabel => '수신 전화';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => '무시';

  @override
  String get directVoiceCallNotEligible =>
      '지금은 이 통화를 시작할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get voiceJoinCallFailed => '이 통화에 연결할 수 없습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get voiceJoinIncomingCallFailed =>
      '이 통화에 참여할 수 없습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      '서버에서 이 통화 업데이트에 실패했습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get dmAddNote => '메모 추가';

  @override
  String get dmEditGroup => '그룹 편집';

  @override
  String get dmInviteToCommunity => '커뮤니티에 초대';

  @override
  String get dmBlock => '차단';

  @override
  String get dmLeaveGroup => '그룹 나가기';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityName 참여 초대를 보냈습니다';
  }

  @override
  String get dmInviteSendFailed => '초대를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count명';
  }

  @override
  String get dmMuteFor15Min => '15분 동안';

  @override
  String get dmMuteFor30Min => '30분 동안';

  @override
  String get dmMuteFor1Hour => '1시간 동안';

  @override
  String get dmMuteFor3Hours => '3시간 동안';

  @override
  String get dmMuteFor4Hours => '4시간 동안';

  @override
  String get dmMuteFor8Hours => '8시간 동안';

  @override
  String get dmMuteFor24Hours => '24시간 동안';

  @override
  String get dmMuteFor3Days => '3일 동안';

  @override
  String get dmMuteForever => '다시 켤 때까지';

  @override
  String get dmPinGroupDm => '그룹 DM 고정';

  @override
  String get dmUnpinGroupDm => '그룹 DM 고정 해제';

  @override
  String get dmUnnamedGroup => '이름 없는 그룹';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName님의 그룹';
  }

  @override
  String get dmChangeFriendNickname => '친구 닉네임 변경';

  @override
  String get dmRemoveFriend => '친구 삭제';

  @override
  String get dmAddFriend => '친구 추가';

  @override
  String get dmAcceptFriendRequest => '친구 요청 수락';

  @override
  String get dmIgnoreFriendRequest => '친구 요청 무시하기';

  @override
  String get dmFriendRequestSent => '친구 요청 보냄';

  @override
  String get dmUnblock => '차단 해제';

  @override
  String get dmDebugUser => '사용자 디버그';

  @override
  String get dmDebugChannel => '채널 디버그';

  @override
  String get dmDebugCategory => '카테고리 디버그';

  @override
  String get dmPinned => '고정된 DM';

  @override
  String get dmUnpinned => '고정 해제된 DM';

  @override
  String get dmMuted => 'DM 음소거됨';

  @override
  String get dmUnmuted => 'DM 음소거 해제됨';

  @override
  String get dmRemoveFriendConfirmTitle => '친구 삭제';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$username님을 친구에서 삭제하시겠어요?';
  }

  @override
  String get dmBlockConfirmTitle => '사용자 차단';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$username님을 차단하시겠어요? 이 사용자는 메시지를 보내거나 친구 요청을 보낼 수 없습니다.';
  }

  @override
  String get dmFriendRequestSentToast => '친구 요청 보냄';

  @override
  String get dmAddFriends => '친구 추가';

  @override
  String get addFriendSheetTitle => '친구 추가';

  @override
  String get addFriendUsernameLabel => '친구의 사용자 이름';

  @override
  String get addFriendSendRequest => '요청 보내기';

  @override
  String get addFriendNoUserFound => '해당 사용자 이름으로 찾을 수 있는 사용자가 없습니다.';

  @override
  String get addFriendInvalidUsername => '유효한 사용자 이름(사용자이름#0000)을 입력하세요.';

  @override
  String get addFriendOutgoingSuccess => '친구 요청 보냄';

  @override
  String get addFriendClaimTitle => '계정 등록하기';

  @override
  String get addFriendClaimDescription => '친구 요청을 보내려면 계정을 등록하세요.';

  @override
  String get addFriendVerifyTitle => '이메일 주소 인증';

  @override
  String get addFriendVerifyDescription => '친구 요청을 보내려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get addFriendVerifyEmail => '이메일 인증';

  @override
  String addFriendIncomingRequests(int count) {
    return '받은 친구 요청 ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return '보낸 친구 요청 ($count)';
  }

  @override
  String get addFriendIncomingStatus => '받은 친구 요청';

  @override
  String get addFriendOutgoingStatus => '친구 요청 보냄';

  @override
  String get addFriendViewProfile => '프로필 보기';

  @override
  String get addFriendAccept => '수락';

  @override
  String get addFriendIgnore => '무시';

  @override
  String get addFriendAcceptTitle => '친구 요청 수락';

  @override
  String get addFriendIgnoreTitle => '친구 요청 무시하기';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userName님의 친구 요청을 수락하시겠어요?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayName님의 친구 요청을 무시하시겠어요?';
  }

  @override
  String get addFriendCancelRequest => '요청 취소';

  @override
  String get addFriendCancelRequestFailed => '친구 요청을 취소할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get addFriendNotAcceptingRequests => '이 사용자는 지금 친구 요청을 받지 않습니다.';

  @override
  String get addFriendUnblockFirst => '친구 요청을 보내려면 먼저 차단을 해제하세요.';

  @override
  String get addFriendCannotSendToSelf => '자신에게 친구 요청을 보낼 수 없습니다.';

  @override
  String get addFriendAlreadyFriends => '이미 친구인 사용자입니다.';

  @override
  String get addFriendClaimToSend => '친구 요청을 보내려면 가입을 완료하세요.';

  @override
  String get addFriendVerifyToSend => '친구 요청을 보내려면 먼저 이메일을 인증하세요.';

  @override
  String get addFriendFriendsListFull =>
      '친구 목록이 가득 찼거나 상대방의 친구 목록이 가득 찼습니다. 친구를 삭제하고 다시 시도해 주세요.';

  @override
  String get addFriendSendFailedTitle => '친구 요청을 보낼 수 없습니다';

  @override
  String get addFriendSendFailedMessage => '친구 요청을 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userTagBot => '봇';

  @override
  String get userTagSystem => '시스템';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => '원하는 이모티콘을 찾아보세요';

  @override
  String get emojiSearchEmpty => '검색어와 일치하는 이모티콘이 없습니다.';

  @override
  String get emojiAutocompleteDefaultLabel => '기본 이모티콘';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return '이모티콘은 $productName의 기본 이모티콘입니다.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      '이 이모지는 이 커뮤니티에서 가져온 것입니다. 어디서든 사용할 수 있습니다.';

  @override
  String get emojiInfoCustomUnknownDescription => '커뮤니티의 맞춤 이모티콘입니다.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      '이모티콘은 커뮤니티에서 만든 이모티콘입니다. 이모티콘을 사용하려면 작성자에게 초대를 요청하세요.';

  @override
  String get emojiInfoFromHeader => '이 이모지는 다음 커뮤니티에서 가져왔습니다.';

  @override
  String get emojiInfoDiscoverableCommunity => '둘러보기에 등록됨';

  @override
  String get emojiInfoPrivateCommunity => '비공개 커뮤니티';

  @override
  String get emojiInfoVerifiedCommunity => '인증된 커뮤니티';

  @override
  String get emojiFrequentlyUsed => '자주 사용함';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => '스티커';

  @override
  String get emojiTabEmojis => '이모티콘';

  @override
  String get gifPickerSearch => 'GIF 검색';

  @override
  String get gifPickerSearchKlipy => 'Klipy 검색';

  @override
  String get gifPickerSearchTenor => 'Tenor 검색';

  @override
  String get gifPickerFavorites => '즐겨찾기';

  @override
  String get gifPickerFavoritesEmptyTitle => '아직 즐겨찾는 GIF가 없습니다';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => '인기 GIF';

  @override
  String get gifPickerNoResultsTitle => '검색 결과 없음';

  @override
  String get gifPickerNoResultsDescription => '다른 검색어를 입력해 보세요';

  @override
  String get gifPickerLoadFailedTitle => 'GIF를 불러올 수 없습니다.';

  @override
  String get gifPickerLoadFailedBody => '연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get emojiCategoryPeople => '사람';

  @override
  String get emojiCategoryNature => '자연';

  @override
  String get emojiCategoryFood => '음식 및 음료';

  @override
  String get emojiCategoryActivity => '활동';

  @override
  String get emojiCategoryTravel => '여행 및 장소';

  @override
  String get emojiCategoryObjects => '사물';

  @override
  String get emojiCategorySymbols => '기호';

  @override
  String get emojiCategoryFlags => '국기';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutonium으로 $communityCount개의 커뮤니티에서 $emojiCount개를 잠금 해제하세요.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => '다시 보지 않기';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '맞춤 이모티콘 $count개',
      one: '맞춤 이모티콘 1개',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커뮤니티 $count개',
      one: '커뮤니티 1개',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => '원하는 스티커를 찾아보세요';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => '사용할 수 있는 스티커 없음';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      '스티커가 있는 커뮤니티에 참여하면 여기에서 사용할 수 있습니다.';

  @override
  String get stickerPickerEmptyHereTitle => '사용할 수 있는 스티커 없음';

  @override
  String get stickerPickerEmptyHereBody => '이 대화에서 사용할 수 있는 스티커가 없습니다.';

  @override
  String get stickerPickerNoResultsTitle => '스티커를 찾을 수 없습니다';

  @override
  String get stickerPickerNoResultsBody => '다른 검색어를 사용해 보세요.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium으로 $communityCount의 $stickerCount를 사용해 보세요.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스티커 $count개',
      one: '스티커 1개',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => '외부 링크 경고';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productName을(를) 떠나려고 합니다';
  }

  @override
  String get externalLinkWarningDescription => '외부 링크는 위험할 수 있습니다. 주의하세요.';

  @override
  String get externalLinkWarningDestinationUrl => '대상 URL:';

  @override
  String get externalLinksSectionTitle => '외부 링크';

  @override
  String get externalLinksSectionDescription => '외부 링크 경고 처리 방식을 설정하세요.';

  @override
  String get externalLinkWarningTrustPrefix => '항상 신뢰 ';

  @override
  String get externalLinkWarningTrustSuffix => ' — 다음부터 이 경고 건너뛰기';

  @override
  String get externalLinkVisitSite => '사이트 방문';

  @override
  String get externalLinkTrustAllLabel => '모든 외부 링크 신뢰하기';

  @override
  String get externalLinkStripTrackingLabel => 'URL에서 추적 매개변수 제거';

  @override
  String get externalLinkStripTrackingDescription =>
      '보내는 메시지의 URL에서 추적 매개변수(예: utm_source, fbclid, gclid)를 자동으로 제거합니다. 링크가 다른 사람에게 도달하기 전에 정리됩니다.';

  @override
  String get externalLinkTrustAllConfirmTitle => '모든 외부 링크를 신뢰하시겠어요?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      '모든 외부 링크를 신뢰하고 모든 도메인에 대한 경고를 건너뜁니다. 기존 신뢰 도메인은 교체됩니다. 보안 수준이 낮아집니다.';

  @override
  String get externalLinkTrustAllConfirmAction => '모두 신뢰';

  @override
  String get externalLinkStopTrustingAllTitle => '모든 링크 신뢰를 중단할까요?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      '외부 링크 경고가 다시 표시됩니다. 신뢰하는 도메인은 개별적으로 추가해야 합니다.';

  @override
  String get externalLinkStopTrustingAllAction => '모두 신뢰 비활성화';

  @override
  String get externalLinkTrustedAllDescription =>
      '모든 외부 링크는 신뢰할 수 있습니다. 경고가 표시되지 않습니다.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count개의 신뢰하는 도메인이 있습니다. 외부 링크를 방문할 때 확인란을 선택하여 더 추가하세요.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      '활성화하면 외부 링크 경고가 표시되지 않습니다. 보안 수준이 낮아집니다.';

  @override
  String get imageFileTooLarge => '이미지 파일이 너무 큽니다. 10MB 미만의 파일을 선택하세요.';

  @override
  String get animatedAvatarsRequirePlutonium => '애니메이션 아바타에는 Plutonium이 필요합니다.';

  @override
  String get animatedBannersRequirePlutonium => '애니메이션 배너에는 Plutonium이 필요합니다.';

  @override
  String get animatedAvifNotSupported => '애니메이션 AVIF 지원 안 함';

  @override
  String get animatedAvifNotSupportedBody =>
      '애니메이션 AVIF 파일 자르기 및 회전은 아직 지원되지 않습니다. 계속 진행하면 원본 형식으로 업로드됩니다.';

  @override
  String get uploadAsIs => '있는 그대로 업로드';

  @override
  String get croppingAnimatedNotSupported =>
      '애니메이션 이미지 자르기는 아직 지원되지 않습니다. 원본 업로드가 사용됩니다.';

  @override
  String get cropAvatar => '아바타 자르기';

  @override
  String get cropBanner => '배너 자르기';

  @override
  String get skip => '건너뛰기';

  @override
  String get crop => '자르기';

  @override
  String get cropTouchHint => '두 손가락으로 확대/축소하고, 드래그하여 위치를 조정하세요';

  @override
  String get cropMouseHint => '모서리를 드래그하여 크기를 조절하고, 안쪽을 드래그하여 이동하세요';

  @override
  String get changeYourFluxerTag => '사용자 이름 변경';

  @override
  String get fluxerTagDescriptionBase =>
      '사용자 이름은 문자(a-z, A-Z), 숫자(0-9), 밑줄만 포함할 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다.';

  @override
  String get fluxerTagDescriptionVisionary =>
      '사용자 이름에는 문자(a-z, A-Z), 숫자(0-9) 및 밑줄만 포함될 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다. #0000부터 #9999까지 사용 가능한 4자리 태그를 선택할 수 있습니다.';

  @override
  String get fluxerTagDescriptionPremium =>
      '사용자 이름에는 문자(a-z, A-Z), 숫자(0-9) 및 밑줄만 포함될 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다. #0001부터 #9999까지 사용 가능한 4자리 태그를 선택할 수 있습니다.';

  @override
  String validationLengthRange(int min, int max) {
    return '$min자에서 $max자 사이';
  }

  @override
  String get validationAllowedChars => '문자(a-z, A-Z), 숫자(0-9), 밑줄(_)만 사용 가능';

  @override
  String get fluxerTagAlreadyTaken => '이미 사용 중인 사용자 이름입니다';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return '$username#$discriminator 사용자 이름 이미 사용 중입니다. 계속하면 자동으로 디스커리미네이터가 다시 롤링됩니다.';
  }

  @override
  String get customTagIsTemporary => '사용자 지정 태그는 임시입니다.';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return '사용자 지정 4자리 태그는 Plutonium 구독이 활성 상태인 동안에만 사용할 수 있습니다. 구독이 $date에 만료되면 3일의 유예 기간 후 태그가 무작위로 할당된 숫자로 되돌아갑니다.';
  }

  @override
  String get customTagTemporaryBody =>
      '사용자 지정 4자리 태그는 Plutonium 구독이 활성 상태인 동안에만 사용할 수 있습니다. 구독이 만료되면 3일의 유예 기간 후 태그가 무작위로 할당된 숫자로 되돌아갑니다.';

  @override
  String get iUnderstandContinue => '알겠습니다, 계속';

  @override
  String get premiumWarningPendingDiscriminator =>
      '이 사용자 이름 저장하면 Plutonium 구독이 종료될 때 사용자 지정 4자리 태그가 무작위 숫자로 되돌아갑니다. 구독이 갱신되지 않으면 태그가 변경되기 전에 3일의 유예 기간이 있습니다.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return '사용자 지정 4자리 태그(#$discriminator)는 Plutonium 구독이 활성 상태인 동안 활성입니다. 구독이 종료되거나 3일의 유예 기간 후 갱신되지 않으면 태그가 무작위 숫자로 되돌아갑니다.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '사용자 지정 4자리 태그를 사용자 지정하거나 사용자 이름을 변경할 때 유지하세요.';

  @override
  String get fluxerTagUpdated => '사용자 이름 업데이트됨';

  @override
  String get fluxerTagUpdateFailed => '사용자 이름 업데이트에 실패했습니다. 다시 시도하세요.';

  @override
  String get continueAction => '계속';

  @override
  String get profileCustomizationTitle => '프로필 맞춤 설정';

  @override
  String get profileCustomizationDescription => '프로필 모양을 편집하고 실시간 미리보기를 확인하세요';

  @override
  String get usernameLabel => '사용자 이름';

  @override
  String get claimAccountToChangeFluxerTag => '계정을 등록해야 사용자 이름을 변경할 수 있습니다';

  @override
  String get changeFluxerTag => '사용자 이름 변경';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Plutonium으로 4자리 태그(#$discriminator)를 원하는 대로 꾸며보세요';
  }

  @override
  String get changeUsernameAndTagHint => '사용자 이름 및 4자리 태그 변경';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return '맞춤 태그(#$discriminator)는 Plutonium 구독에 연결되어 있으며, 만료 시 무작위 태그로 돌아갑니다.';
  }

  @override
  String get displayNameLabel => '표시 이름';

  @override
  String get pronounsLabel => '대명사';

  @override
  String get avatarLabel => '아바타';

  @override
  String get changeAvatar => '프로필 사진 변경';

  @override
  String get removeAvatar => '아바타 삭제';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. 최대 10MB. 권장: 512×512px';

  @override
  String get bannerLabel => '배너';

  @override
  String get changeBanner => '배너 변경';

  @override
  String get removeBanner => '배너 삭제';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. 최대 10MB. 최소: 960×540px (16:9)';

  @override
  String get accentColorLabel => '강조 색상';

  @override
  String get accentColorDescription => '프로필 테두리 및 배너 색상을 사용자 지정합니다';

  @override
  String get aboutMeLabel => '소개';

  @override
  String get aboutMeHelperText => '링크, 이모티콘, 마크다운을 사용할 수 있습니다.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => '이모티콘';

  @override
  String get profileBadgesSettingsTitle => '배지';

  @override
  String get profileBadgesSettingsDescription => '다른 사람이 내 프로필에서 볼 배지를 선택하세요.';

  @override
  String get profileBadgesSettingsEmpty => '아직 배지가 없습니다.';

  @override
  String get profileBadgesSettingsLoadFailed => '배지를 불러오지 못했습니다.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '내 프로필에 $badgeLabel 표시';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => '모든 배지 보기';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '배지 +$count개 더 있음, 모두 보기',
      one: '배지 +$count개 더 있음, 모두 보기',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Visionary 배지가 표시되고 구독으로 표시되지 않을 때만 보입니다.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium 배지 개인 정보';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutonium 배지가 다른 사용자에게 표시되는 방식을 제어하세요.';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium 배지 전체 숨기기';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Plutonium 배지를 다른 사용자에게 완전히 숨깁니다.';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium 구매 날짜 숨기기';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium 구매 날짜 숨기기($date)';
  }

  @override
  String get hidePurchaseDateDescription => '배지에서 Plutonium을 처음 구매한 날짜를 삭제합니다.';

  @override
  String get maskVisionaryAsSubscription => 'Visionary를 구독으로 표시';

  @override
  String get maskVisionaryDescription => 'Visionary를 일반 구독으로 표시';

  @override
  String get hideVisionaryIdBadge => 'Visionary ID 배지 숨기기';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary ID 배지 숨기기(#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Visionary ID 배지 제거';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return '$since부터 Operator Pass 보유';
  }

  @override
  String get operatorPassShowBadgeOnProfile => '내 프로필에 배지 표시';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassName를 받은 시기 숨기기';
  }

  @override
  String get operatorPassHideCount => 'Operator Pass 개수 숨기기';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. 최대 10MB. 권장: 512×512px. 애니메이션 아바타(GIF)에는 Plutonium이 필요합니다.';

  @override
  String get bannerPlutoniumUpsell => '정적 또는 애니메이션 배너 이미지로 프로필을 꾸며 돋보이게 하세요.';

  @override
  String get getPlutonium => 'Plutonium 받기';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere => '이 버전의 앱에서는 Plutonium을 구매할 수 없습니다.';

  @override
  String get profilePreviewLabel => '미리보기';

  @override
  String get profilePreviewMessage => '메시지';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName 가입일';
  }

  @override
  String get unclaimedAccountTitle => '미등록 계정';

  @override
  String get unclaimedAccountDescription =>
      '계정이 아직 청구되지 않았습니다. 이메일과 비밀번호가 없으면 액세스 권한을 잃을 수 있습니다. 지금 계정을 청구하여 안전하게 보호하세요.';

  @override
  String get claimAccount => '계정 등록하기';

  @override
  String get profileTypeLabel => '프로필 유형';

  @override
  String get profileTypeGlobal => '글로벌 프로필';

  @override
  String get profileTypeGuildDescription =>
      '커뮤니티별 프로필을 수정하고 있습니다. 이 프로필은 현재 커뮤니티에서만 표시되며, 전역 프로필을 덮어씁니다.';

  @override
  String get communityNicknameLabel => '커뮤니티 닉네임';

  @override
  String get perGuildPremiumUpsellText =>
      '개별 커뮤니티에서 배너, 강조 색상, 소개를 맞춤 설정하려면 Plutonium이(가) 필요합니다. 커뮤니티 닉네임, 아바타, 대명사는 모든 사용자에게 무료로 제공됩니다. 움직이는 아바타에는 Plutonium이(가) 필요합니다.';

  @override
  String get avatarModeInherit => '글로벌 프로필 사용';

  @override
  String get avatarModeCustom => '맞춤 이미지 사용';

  @override
  String get avatarModeUnset => '표시 안 함';

  @override
  String get profileSavedToast => '프로필 업데이트 완료';

  @override
  String get sudoTitle => '본인 인증';

  @override
  String get sudoDescription => '이 작업은 계속 진행하기 위해 인증이 필요합니다.';

  @override
  String get sudoAuthenticatorCode => '인증 코드';

  @override
  String get sudoMethodPassword => '비밀번호';

  @override
  String get sudoMethodTotp => '인증 앱';

  @override
  String get sudoVerificationFailed => '인증에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get sudoWrongPassword => '비밀번호가 올바르지 않습니다. 다시 시도해 주세요.';

  @override
  String get sudoEmailCodeSend => '코드 이메일로 보내기';

  @override
  String get sudoEmailCodeSent => '이메일 주소로 6자리 코드를 보냈습니다.';

  @override
  String get sudoEmailCodeLabel => '이메일로 받은 코드';

  @override
  String get sudoEmailCodeResend => '새 코드 보내기';

  @override
  String get sudoSsoReauthHint => '본인 확인을 위해 다시 로그인하세요.';

  @override
  String get sudoSsoReauthButtonGeneric => '다시 로그인';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$provider(으)로 로그인';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      '다른 계정으로 로그인했습니다. 여기서 사용하는 계정으로 로그인하세요.';

  @override
  String get sudoPasskeyUnavailable =>
      '이 인스턴스의 패스키는 이 앱에서 작동하지 않습니다. 인증 앱이나 백업 코드를 사용하거나 웹에서 확인하세요.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => '계정';

  @override
  String get securityAccountDescription => '이메일, 비밀번호 및 계정 설정을 관리하세요.';

  @override
  String get securitySectionTitle => '보안';

  @override
  String get securitySectionDescription => '2단계 인증 및 암호 키로 계정을 보호하세요.';

  @override
  String get securitySectionDescriptionNoPasskeys => '2단계 인증으로 계정을 보호하세요.';

  @override
  String get securityLoginEmailSectionTitle => '이메일 설정';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName에 로그인하는 데 사용하는 이메일 주소를 관리하세요.';
  }

  @override
  String get securityLoginEmailAddressLabel => '이메일 주소';

  @override
  String get securityLoginNoEmailSet => '이메일 주소가 설정되지 않았습니다';

  @override
  String get securityLoginChangeEmail => '이메일 변경';

  @override
  String get securityLoginAddEmail => '이메일 추가';

  @override
  String get securityLoginReveal => '보기';

  @override
  String get securityLoginHide => '숨기기';

  @override
  String get securityLoginPasswordSectionTitle => '비밀번호';

  @override
  String get securityLoginPasswordSectionDescription =>
      '계정 보안을 위해 비밀번호를 변경하세요.';

  @override
  String get securityLoginCurrentPasswordLabel => '현재 비밀번호';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return '마지막 변경: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => '마지막 변경: 없음';

  @override
  String get securityLoginNoPasswordSet => '비밀번호가 설정되지 않았습니다';

  @override
  String get securityLoginChangePassword => '비밀번호 변경';

  @override
  String get securityLoginSetPassword => '비밀번호 설정';

  @override
  String get passwordChangeTitle => '비밀번호 변경';

  @override
  String get passwordChangeIntroDescription =>
      '비밀번호를 변경하기 전에 본인 확인을 위해 이메일 주소로 인증 코드를 보내드립니다.';

  @override
  String get passwordChangeStart => '시작하기';

  @override
  String get passwordChangeVerifyTitle => '이메일 주소 인증';

  @override
  String get passwordChangeVerifyDescription => '이메일 주소로 보낸 인증 코드를 입력하세요.';

  @override
  String get passwordChangeVerificationCode => '인증 코드';

  @override
  String get passwordChangeVerify => '인증하기';

  @override
  String get passwordChangeNewPasswordTitle => '새 비밀번호 설정';

  @override
  String get passwordChangeNewPasswordDescription => '아래에 새 비밀번호를 입력하세요.';

  @override
  String get passwordChangeNewPassword => '새 비밀번호';

  @override
  String get passwordChangeConfirmPassword => '새 비밀번호 확인';

  @override
  String get passwordChangeSubmit => '비밀번호 변경';

  @override
  String get passwordChangeSuccess => '비밀번호 변경 완료';

  @override
  String get passwordChangePasswordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get passwordChangeInvalidCode => '유효하지 않거나 만료된 코드입니다';

  @override
  String get emailChangeTitle => '이메일 변경';

  @override
  String get emailChangeIntroDescription =>
      '이메일 주소를 변경하기 전에 본인 확인을 위해 인증 코드를 보내드립니다.';

  @override
  String get emailChangeStart => '시작하기';

  @override
  String get emailChangeVerifyOriginalTitle => '현재 이메일 인증';

  @override
  String get emailChangeVerifyOriginalDescription =>
      '현재 이메일 주소로 전송된 인증 코드를 입력하세요.';

  @override
  String get emailChangeNewEmailTitle => '새 이메일 주소 입력';

  @override
  String get emailChangeNewEmailDescription => '사용하려는 새 이메일 주소를 입력하세요.';

  @override
  String get emailChangeNewEmailLabel => '새 이메일';

  @override
  String get emailChangeNewEmailSubmit => '인증 코드 전송';

  @override
  String get emailChangeVerifyNewTitle => '새 이메일 인증';

  @override
  String get emailChangeVerifyNewDescription => '새 이메일 주소로 전송된 인증 코드를 입력하세요.';

  @override
  String get emailChangeSuccess => '이메일 변경 완료';

  @override
  String get emailChangeInvalidCode => '유효하지 않거나 만료된 코드입니다';

  @override
  String get resend => '재전송';

  @override
  String resendCountdown(int seconds) {
    return '다시 보내기 ($seconds초)';
  }

  @override
  String get verificationCode => '인증 코드';

  @override
  String get verify => '인증하기';

  @override
  String get enable => '활성화';

  @override
  String get disable => '비활성화';

  @override
  String get delete => '삭제';

  @override
  String get save => '저장';

  @override
  String get securityTfaSectionTitle => '2단계 인증';

  @override
  String get securityTfaSectionDescription => '계정 보안을 한 단계 더 강화하세요';

  @override
  String get securityTfaAuthenticatorApp => '인증 앱';

  @override
  String get securityTfaAuthenticatorEnabled => '2단계 인증이 사용 설정되었습니다';

  @override
  String get securityTfaAuthenticatorDisabled => '인증 앱을 사용하여 2단계 인증 코드를 생성합니다';

  @override
  String get securityTfaBackupCodes => '백업 코드';

  @override
  String get securityTfaBackupCodesDescription => '계정 복구를 위한 백업 코드 확인 및 관리';

  @override
  String get securityTfaViewCodes => '코드 보기';

  @override
  String get securityPasskeysSectionTitle => '패스키';

  @override
  String get securityPasskeysSectionDescription =>
      'Passkey를 사용하여 비밀번호 없이 로그인하고 2단계 인증을 하세요.';

  @override
  String get securityPasskeysRegistered => '등록된 패스키';

  @override
  String get securityPasskeysNone => '등록된 Passkey가 없습니다.';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보안 키',
      one: '보안 키',
    );
    return '등록된 $count개의 $_temp0 (최대 10개)';
  }

  @override
  String get securityPasskeysAdd => '패스키 추가';

  @override
  String securityPasskeysAdded(String date) {
    return '추가됨: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return '마지막 사용: $date';
  }

  @override
  String get securityPasskeysRename => '이름 변경';

  @override
  String get securityPasskeysDeleteTitle => '패스키 삭제';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return '정말로 \"$name\" Passkey를 삭제하시겠습니까?';
  }

  @override
  String get securityPasskeyNameTitle => '패스키 이름 지정';

  @override
  String get securityPasskeyNameLabel => '패스키 이름';

  @override
  String get securityPasskeyNameHint => '예: YubiKey, iPhone, 회사 컴퓨터';

  @override
  String get securityClaimTitle => '보안 기능';

  @override
  String get securityClaimDescription =>
      '계정을 등록하여 2단계 인증 및 패스키와 같은 보안 기능에 액세스하세요.';

  @override
  String get securityVerifyEmailRequired =>
      '2단계 인증 또는 비밀번호 키를 설정하기 전에 이메일 주소를 인증해야 합니다.';

  @override
  String get totpEnableTitle => '인증 앱 설정';

  @override
  String get totpEnableDescription => '인증 앱으로 QR 코드를 스캔하여 2단계 인증 코드를 생성하세요.';

  @override
  String get totpEnableCodeLabel => '코드';

  @override
  String get totpEnableCodeHint => '인증 앱에서 6자리 코드를 입력하세요';

  @override
  String get totpEnableSuccess => '2단계 인증이 활성화되었습니다.';

  @override
  String get totpDisableTitle => '인증 앱 제거';

  @override
  String get totpDisableDescription => '2단계 인증을 비활성화하려면 인증 앱에서 6자리 코드를 입력하세요.';

  @override
  String get totpDisableSuccess => '2단계 인증이 해제되었습니다';

  @override
  String get backupCodesTitle => '백업 코드';

  @override
  String get backupCodesWarning =>
      '인증 앱에 액세스할 수 없고 이 코드가 없으면 계정에 영구적으로 액세스할 수 없게 됩니다. 지금 다운로드하거나 복사하여 안전한 곳에 보관하세요.';

  @override
  String get backupCodesCopy => '복사';

  @override
  String get backupCodesCopied => '백업 코드가 클립보드에 복사되었습니다.';

  @override
  String get backupCodesAcknowledge => '백업 코드를 다운로드하거나 복사하여 안전한 곳에 보관했습니다.';

  @override
  String get backupCodesDone => '완료';

  @override
  String get dangerZoneSectionTitle => '위험 구역';

  @override
  String get dangerZoneSectionDescription => '되돌릴 수 없는 파괴적인 작업';

  @override
  String get dangerZoneDisableTitle => '계정 비활성화';

  @override
  String get dangerZoneDisableDescription =>
      '계정을 일시적으로 비활성화합니다. 나중에 다시 로그인하여 재활성화할 수 있습니다.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      '계정과 개인 데이터를 삭제합니다. 메시지도 함께 삭제할 수 있습니다.';

  @override
  String get dangerZoneDeleteIntro =>
      '회원님의 계정, 프로필, 개인 데이터가 삭제됩니다. 삭제하지 않은 메시지는 이름이나 프로필 없이 보낸 곳에 그대로 남습니다.';

  @override
  String get dangerZoneDeleteMessagesLabel => '내 메시지도 삭제';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'DM, 그룹 DM, 커뮤니티에서 보낸 모든 메시지를 계정과 함께 삭제합니다.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return '데이터 사본을 보관하려면 먼저 $privacyDashboard에서 내보내기를 요청하세요.';
  }

  @override
  String get dangerZoneDeleteLater => '14일 후 삭제';

  @override
  String get dangerZoneDeleteLaterHint => '14일 동안 로그인하면 삭제를 취소할 수 있습니다.';

  @override
  String get dangerZoneDeleteSchedule => '삭제 예약';

  @override
  String get dangerZoneDeleteScheduleHint =>
      '이 인스턴스의 대기 기간이 지나면 계정이 삭제됩니다. 그 전에 로그인하면 삭제가 취소됩니다.';

  @override
  String get dangerZoneDeleteNow => '지금 삭제';

  @override
  String get dangerZoneDeleteNowConfirmTitle => '지금 계정을 삭제할까요?';

  @override
  String get dangerZoneDeleteNowConfirmBody => '계정이 즉시 삭제되며 복구할 수 없습니다.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      '회원님의 Plutonium 구독은 Apple에서 청구합니다. 계정을 삭제해도 구독은 취소되지 않으므로 먼저 App Store에서 구독을 취소하세요.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      '회원님의 Plutonium 구독은 Google Play에서 청구합니다. 계정을 삭제해도 구독은 취소되지 않으므로 먼저 Google Play에서 구독을 취소하세요.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      '계정을 비활성화하면 모든 세션에서 로그아웃됩니다. 다시 로그인하여 언제든지 계정을 다시 활성화할 수 있습니다.';

  @override
  String get dangerZoneDeleteTitle => '계정 삭제';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => '계정을 삭제할 수 없습니다';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      '회원님이 소유한 커뮤니티입니다. 계정을 삭제하기 전에 각 커뮤니티를 삭제하거나 다른 멤버에게 넘겨주세요.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      '커뮤니티를 탭하면 설정이 열립니다. \"커뮤니티 삭제\"는 맨 아래에 있습니다. 넘겨주려면 \"멤버\"를 열고 멤버를 탭한 다음, 프로필에서 점 세 개를 탭하고 \"소유권 이전\"을 선택하세요.';

  @override
  String get claimAccountTitle => '계정 등록하기';

  @override
  String get claimAccountDescription =>
      '이메일과 비밀번호를 추가하여 계정을 등록하세요. 완료하기 전에 이메일 확인을 위한 인증 코드를 보내드립니다.';

  @override
  String get claimAccountEmailLabel => '이메일';

  @override
  String get claimAccountPasswordLabel => '비밀번호';

  @override
  String get claimAccountSendCode => '코드 전송';

  @override
  String get claimAccountVerifyDescription =>
      '이메일로 전송된 코드를 입력하여 인증해 주세요. 코드가 확인되면 비밀번호가 설정됩니다.';

  @override
  String get claimAccountSuccess => '계정 등록 완료';

  @override
  String get genericError => '오류가 발생했습니다';

  @override
  String get networkErrorMessage => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get invalidCode => '잘못된 코드';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 전',
      one: '1년 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 전',
      one: '1개월 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
      one: '1일 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 전',
      one: '1주 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 후',
      one: '1분 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 후',
      one: '1시간 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 뒤',
      one: '하루 뒤',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 후',
      one: '1주 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 후',
      one: '1개월 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 후',
      one: '1년 후',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => '방금 전';

  @override
  String get authorizedAppsTitle => '연결된 앱';

  @override
  String authorizedAppsDescription(String productName) {
    return '다음 애플리케이션에 $productName 계정 액세스가 허용되었습니다.';
  }

  @override
  String get authorizedAppsEmptyTitle => '승인된 앱 없음';

  @override
  String get authorizedAppsEmptyDescription => '계정에 접근하도록 승인된 앱이 없습니다.';

  @override
  String get authorizedAppsLoadError => '승인된 앱을 불러오지 못했습니다';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date에 승인됨';
  }

  @override
  String get authorizedAppsPermissionsGranted => '권한 부여됨';

  @override
  String get authorizedAppsRevoke => '초대 취소';

  @override
  String get authorizedAppsRevokeTitle => '애플리케이션 액세스 철회';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return '정말로 $appName의 액세스를 철회하시겠습니까? 이 애플리케이션은 더 이상 계정에 액세스할 수 없습니다.';
  }

  @override
  String get authorizedAppsScopeIdentify => '기본 프로필 정보(사용자 이름, 아바타 등)에 접근';

  @override
  String get authorizedAppsScopeEmail => '이메일 주소 보기';

  @override
  String get authorizedAppsScopeGuilds => '가입한 커뮤니티 보기';

  @override
  String get authorizedAppsScopeConnections => '연결된 계정 보기';

  @override
  String get authorizedAppsScopeBot => '요청된 권한으로 봇을 커뮤니티에 추가';

  @override
  String get authorizedAppsScopeAdmin => '관리자 엔드포인트 액세스';

  @override
  String get applicationsTitle => '앱';

  @override
  String get applicationsCreate => '애플리케이션 만들기';

  @override
  String get applicationsCreateSubmit => '만들기';

  @override
  String get applicationsCreateClaimTooltip => '계정을 등록해야 애플리케이션을 만들 수 있습니다.';

  @override
  String applicationsDocsLink(String domain) {
    return '문서 읽기($domain)';
  }

  @override
  String get applicationsLoadError => '앱을 불러올 수 없습니다';

  @override
  String get applicationsLoadErrorDescription => '연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get applicationsEmptyTitle => '아직 애플리케이션이 없습니다';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName를 시작하려면 첫 번째 애플리케이션을 만드세요.';
  }

  @override
  String applicationsCreated(String date) {
    return '생성일: $date';
  }

  @override
  String get applicationsName => '애플리케이션 이름';

  @override
  String get applicationsNameHint => '내 애플리케이션';

  @override
  String get applicationsNameRequired => '애플리케이션 이름은 필수 항목입니다';

  @override
  String get applicationsBackToList => '목록으로 돌아가기';

  @override
  String get applicationsDetailLoadError => '이 애플리케이션을 불러올 수 없습니다';

  @override
  String get applicationsDetailLoadErrorDescription =>
      '다시 시도하거나 애플리케이션 목록으로 돌아가세요.';

  @override
  String get applicationsId => '애플리케이션 ID';

  @override
  String get applicationsCopyId => 'ID 복사';

  @override
  String get applicationsSecretsTitle => '보안 비밀 및 토큰';

  @override
  String get applicationsSecretsDescription =>
      '안전하게 보관하세요. 재생성하면 기존 연동이 중단됩니다.';

  @override
  String get applicationsClientSecret => '클라이언트 보안 비밀';

  @override
  String get applicationsBotToken => '봇 토큰';

  @override
  String get applicationsRegenerate => '재생성';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      '클라이언트 보안 비밀을 재생성하시겠어요?';

  @override
  String get applicationsRegenerateBotTokenTitle => '봇 토큰을 재생성하시겠어요?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      '재생성하면 현재 보안 비밀이 무효화됩니다. 이전 값을 사용하는 코드를 업데이트하세요.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      '재생성하면 현재 토큰이 무효화됩니다. 이전 값을 사용하는 코드를 모두 업데이트하세요.';

  @override
  String get applicationsClientSecretRegenerated =>
      '클라이언트 보안 비밀이 재생성되었습니다. 이전 보안 비밀을 사용하는 코드를 업데이트하세요.';

  @override
  String get applicationsBotTokenRegenerated =>
      '봇 토큰이 재생성되었습니다. 이전 토큰을 사용하는 코드를 업데이트해 주세요.';

  @override
  String get applicationsRegenerateFailed => '보안 비밀을 다시 생성할 수 없습니다';

  @override
  String get applicationsInfoTitle => '애플리케이션 정보';

  @override
  String get applicationsInfoDescription => '기본 설정 및 허용된 리디렉션 URI.';

  @override
  String get applicationsPublicBot => '공개 봇';

  @override
  String get applicationsPublicBotDescription =>
      '누구나 이 봇을 자신의 커뮤니티에 초대할 수 있도록 허용합니다.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2 코드 그랜트 필요';

  @override
  String get applicationsRequireCodeGrantDescription =>
      '이 봇을 초대할 때 리디렉션 URI와 인증 코드가 필요합니다.';

  @override
  String get applicationsRedirectUris => '리디렉션 URI';

  @override
  String get applicationsAddRedirect => '리디렉션 추가';

  @override
  String get applicationsDeleteRedirect => '리디렉션 URI 삭제';

  @override
  String get applicationsBotProfileTitle => '봇 프로필';

  @override
  String get applicationsBotProfileDescription => '봇의 아바타, 태그, 상세 프로필 정보.';

  @override
  String get applicationsBotAvatar => '봇 아바타';

  @override
  String get applicationsUsernameRequired => '사용자 이름은 필수 항목입니다';

  @override
  String get applicationsUsernameTooLong => '사용자 이름은 32자 이하여야 합니다';

  @override
  String get applicationsUsernameInvalid => '사용자 이름은 문자, 숫자, 밑줄만 포함할 수 있습니다';

  @override
  String get applicationsBotUsername => '봇 사용자 이름';

  @override
  String get applicationsDiscriminator => '식별자';

  @override
  String get applicationsBotBio => '봇 소개';

  @override
  String get applicationsBotBioHint => '놀라운 기능을 수행하는 유용한 봇입니다!';

  @override
  String get applicationsNoBotBanner => '봇 배너 없음';

  @override
  String get applicationsFriendlyBot => '친구 추가 가능 봇';

  @override
  String get applicationsFriendlyBotDescription =>
      '사용자가 이 봇에 친구 요청을 보내 수동으로 승인하도록 허용합니다.';

  @override
  String get applicationsManualFriendApproval => '친구 추가 수동 승인 필요';

  @override
  String get applicationsManualFriendApprovalDescription =>
      '이 봇에 대한 친구 요청은 수동 승인이 필요합니다.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL 빌더';

  @override
  String get applicationsOauthBuilderDescription => '범위 및 권한으로 승인 URL을 구성합니다.';

  @override
  String get applicationsScopes => '범위';

  @override
  String get applicationsRedirectUri => '리디렉션 URI';

  @override
  String get applicationsSelectRedirectUri => '리디렉션 URI 선택';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      '이 봇은 OAuth2 코드 그랜트를 사용하므로 리디렉션 URI가 필요합니다.';

  @override
  String get applicationsRedirectRequiredScopes =>
      '봇 스코프만 사용하지 않는 경우 리디렉션 URI가 필요합니다.';

  @override
  String get applicationsBotPermissions => '봇 권한';

  @override
  String get applicationsAuthorizeUrl => '승인 URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      '범위 선택 (필요한 경우 리디렉션 URI 포함)';

  @override
  String get applicationsCopyAuthorizeUrl => '승인 URL 복사';

  @override
  String get applicationsCopiedUrl => 'URL이 클립보드에 복사되었습니다';

  @override
  String get applicationsDangerTitle => '위험 구역';

  @override
  String get applicationsDangerSubtitle =>
      '이 작업은 되돌릴 수 없습니다. 앱을 삭제하면 봇도 함께 삭제됩니다.';

  @override
  String get applicationsDangerHelper => '삭제하면 애플리케이션과 자격 증명이 영구적으로 제거됩니다.';

  @override
  String get applicationsDelete => '애플리케이션 삭제';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$name을(를) 정말 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다. 봇 사용자를 포함한 모든 관련 데이터가 영구적으로 삭제됩니다.';
  }

  @override
  String get applicationsDeleteFailed => '애플리케이션을 삭제할 수 없습니다';

  @override
  String get applicationsUpdated => '애플리케이션이 업데이트되었습니다';

  @override
  String get applicationsNoChanges => '저장할 변경사항 없음';

  @override
  String get applicationsSearchBots => '앱 및 봇';

  @override
  String get applicationsSearchBotsDescription => '계정의 애플리케이션 및 봇을 만들고 관리합니다';

  @override
  String get applicationsSearchInfoDescription => '앱 기본 정보 및 리디렉션 URI 편집';

  @override
  String get applicationsSearchBotProfileDescription =>
      '봇 아바타, 태그, 소개, 배너, 친구 요청 동작 편집';

  @override
  String get applicationsSearchOauthDescription => '범위, 리디렉션, 봇 권한으로 승인 URL 생성';

  @override
  String get applicationsSearchSecretsDescription =>
      '클라이언트 보안 비밀 및 봇 토큰 보기 및 재생성';

  @override
  String get applicationsSearchBotsKeyword => '봇';

  @override
  String get applicationsSearchDocumentation => '문서';

  @override
  String get blockedUsersTitle => '차단된 사용자';

  @override
  String get blockedUsersDescription =>
      '차단된 사용자는 친구 요청을 보내거나 직접 메시지를 보낼 수 없습니다.';

  @override
  String get blockedUsersEmptyTitle => '차단된 사용자 없음';

  @override
  String get blockedUsersEmptyDescription => '아직 차단한 사용자가 없습니다.';

  @override
  String get blockedUsersLoadError => '차단된 사용자를 불러오지 못했습니다';

  @override
  String get blockedUsersUnblock => '차단 해제';

  @override
  String get blockedUsersUnblockTitle => '차단 해제';

  @override
  String blockedUsersUnblockDescription(String username) {
    return '정말로 $username의 차단을 해제하시겠습니까?';
  }

  @override
  String get blockedUsersCopyTag => '사용자 이름 복사';

  @override
  String get blockedUsersCopyId => '사용자 ID 복사';

  @override
  String get userProfileLoadError => '프로필을 불러올 수 없습니다';

  @override
  String get userProfileLoading => '프로필 불러오는 중';

  @override
  String get userProfileRetry => '다시 시도';

  @override
  String get userProfileMessage => '메시지';

  @override
  String get userProfileVoiceCall => '음성 통화';

  @override
  String get userProfileVideoCall => '영상 통화';

  @override
  String get userProfileEditProfile => '프로필 편집';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName 직원';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName 커뮤니티 팀';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName 파트너';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName 버그 헌터';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName 구독 시작일: $date';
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
    return '$date부터 $productName 비저너리';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return '비저너리 ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return '함께 아는 친구($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return '함께 아는 커뮤니티($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => '함께 아는 친구';

  @override
  String get userProfileMutualCommunitiesTitle => '함께 아는 커뮤니티';

  @override
  String get userProfileNoMutualFriends => '서로 아는 친구가 없습니다.';

  @override
  String get userProfileNoMutualCommunities => '서로 아는 커뮤니티가 없습니다.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return '닉네임: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM 열기';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$username님을 차단했습니다. 차단을 해제하기 전까지는 메시지를 보낼 수 없습니다.';
  }

  @override
  String get blockedUserComposerBarrierAction => '차단 해제';

  @override
  String get userProfileOpenDm => 'DM 열기';

  @override
  String get userProfileNoteTitle => '메모';

  @override
  String get userProfileNoteVisibility => '(나에게만 보임)';

  @override
  String get userProfileNoteSave => '저장';

  @override
  String get userProfileNoteDelete => '삭제';

  @override
  String get userProfileMemberSince => '멤버 가입일';

  @override
  String get userProfileAboutMe => '소개';

  @override
  String get userProfileRoles => '역할';

  @override
  String get memberRoleAdd => '역할 추가';

  @override
  String memberRoleRemove(String roleName) {
    return '역할 $roleName 삭제';
  }

  @override
  String get userProfileNoRolesInCommunity => '이 사용자는 이 커뮤니티에서 역할이 없습니다.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return '아직 역할이 없습니다. $rolesSettingsPath에서 역할을 추가하세요';
  }

  @override
  String get memberRolesNoRolesAvailable => '역할 없음';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return '지금은 이 커뮤니티에 할당할 역할이 없지만, $rolesSettingsPath에서 새 역할을 만들 수 있습니다.';
  }

  @override
  String get guildSettingsTitle => '커뮤니티 설정';

  @override
  String get guildSettingsRolesTab => '역할';

  @override
  String get memberRolesConfirmOk => '확인';

  @override
  String get userProfileLocalTime => '현지 시간';

  @override
  String get profileLocalTimeSettingsTitle => '프로필 현지 시간';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return '시간대를 한 번 설정하면 $productName에서 일광 절약 시간 변경 시 UTC 오프셋을 최신 상태로 유지할 수 있습니다. 다른 사용자는 정확한 시간대 식별자가 아닌 UTC 오프셋만 볼 수 있습니다.';
  }

  @override
  String get profileLocalTimeEditButton => '프로필 현지 시간 편집';

  @override
  String get profileLocalTimeTimezoneLabel => '시간대';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return '$productName에서 프로필 현지 시간의 UTC 오프셋을 계산하는 데 사용할 시간대를 선택하세요.';
  }

  @override
  String get profileLocalTimeSearchTimezones => '시간대 검색';

  @override
  String get profileLocalTimeNotSet => '설정 안 됨';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return '프로필의 현지 시간을 공유하도록 선택하면 다른 사용자는 현재 UTC 오프셋만 볼 수 있습니다. 정확한 시간대 식별자(예: $timezoneIdentifierExample)는 표시되지 않습니다. 해당 식별자는 일광 절약 시간이 바뀔 때 오프셋을 자동으로 업데이트하기 위해서만 $productName에 저장됩니다.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => '모든 사람';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      '전체 프로필을 볼 수 있는 모든 사람이 내 프로필 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get profileLocalTimePrivacyFriends => '친구';

  @override
  String get profileLocalTimePrivacyFriendsDesc => '친구가 내 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get profileLocalTimePrivacyCommunityMembers => '커뮤니티 멤버';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      '내가 속한 커뮤니티의 멤버가 내 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get userProfileSameTimeAsYou => '회원님과 동일한 시간대';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '회원님보다 $duration 빠름';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '회원님보다 $duration 느림';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '1시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '1분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '1시간',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => '사용자 이름 복사';

  @override
  String get userProfileCopyUserId => '사용자 ID 복사';

  @override
  String get userProfileViewMainProfile => '기본 프로필 보기';

  @override
  String get userProfileViewCommunityProfile => '커뮤니티 프로필 보기';

  @override
  String get userProfileBlockUser => '사용자 차단';

  @override
  String get userProfileUnblockUser => '차단 해제';

  @override
  String get userProfileRemoveFriend => '친구 삭제';

  @override
  String get userProfileBlockConfirmTitle => '사용자 차단';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$username님을 차단하시겠습니까?';
  }

  @override
  String get userProfileUnblockConfirmTitle => '차단 해제';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$username님의 차단을 해제하시겠습니까?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => '친구 삭제';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$username님을 친구 목록에서 삭제하시겠습니까?';
  }

  @override
  String get userProfileFailedSaveNote => '메모를 저장할 수 없습니다.';

  @override
  String get userProfileChangeNickname => '닉네임 변경';

  @override
  String get userProfileKick => '추방';

  @override
  String get userProfileBan => '차단';

  @override
  String get userProfileTimeout => '타임아웃';

  @override
  String get userProfileRemoveTimeout => '타임아웃 해제';

  @override
  String get userProfileTransferOwnership => '소유권 이전';

  @override
  String get userProfileReportMessage => '메시지 신고';

  @override
  String get userProfileReportUserProfile => '프로필 신고';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username님을 추방하시겠습니까?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$username님을 추방하시겠습니까? 다시 초대하면 다시 참여할 수 있습니다.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => '타임아웃 해제?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return '$username님은 이제 다시 메시지를 보내고, 반응하고, 음성 채널에 참여할 수 있습니다.';
  }

  @override
  String get userProfileTransferConfirmTitle => '소유권 이전?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return '이 커뮤니티의 소유권을 $username님에게 이전하시겠습니까? 이 작업은 되돌릴 수 없으며 모든 소유자 권한을 잃게 됩니다.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username님 차단';
  }

  @override
  String get userProfileBanDurationLabel => '차단 기간';

  @override
  String get userProfileBanCustomSecondsLabel => '사용자 지정 기간(초)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min초에서 $max초 사이의 값을 입력하세요';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => '메시지 기록 삭제';

  @override
  String get userProfileBanDeleteNone => '삭제 안 함';

  @override
  String get userProfileBanDelete24h => '지난 24시간';

  @override
  String get userProfileBanDelete7d => '지난 7일';

  @override
  String get userProfileBanReasonLabel => '사유 (선택 사항)';

  @override
  String get userProfileBanReasonHint => '차단 사유를 입력하세요';

  @override
  String get userProfileBanSubmit => '멤버 차단';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username님 타임아웃';
  }

  @override
  String get userProfileTimeoutDurationLabel => '타임아웃 기간';

  @override
  String get userProfileTimeoutSubmit => '멤버 타임아웃';

  @override
  String get userProfileNicknameLabel => '닉네임';

  @override
  String get userProfileNicknameHint => '별명 입력';

  @override
  String get userProfileNicknameSave => '저장';

  @override
  String userProfileKickSuccess(String username) {
    return '$username님을 추방했습니다';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username님을 차단했습니다';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username님 타임아웃 처리됨';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username님의 타임아웃을 해제했습니다';
  }

  @override
  String get userProfileNicknameSuccess => '닉네임이 업데이트되었습니다';

  @override
  String get userProfileTransferSuccess => '소유권이 이전되었습니다';

  @override
  String get durationPermanent => '영구';

  @override
  String get duration60Seconds => '60초';

  @override
  String get duration5Minutes => '5분';

  @override
  String get duration10Minutes => '10분';

  @override
  String get duration1Hour => '1시간';

  @override
  String get duration12Hours => '12시간';

  @override
  String get duration1Day => '1일';

  @override
  String get duration3Days => '3일';

  @override
  String get duration5Days => '5일';

  @override
  String get duration1Week => '1주';

  @override
  String get duration2Weeks => '2주';

  @override
  String get duration1Month => '1개월';

  @override
  String get durationCustom => '직접 지정…';

  @override
  String typingIndicatorOne(String name) {
    return '$name님이 입력 중...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1님과 $name2님이 입력 중...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1님, $name2님, $name3님이 입력 중...';
  }

  @override
  String get typingIndicatorMultiple => '여러 명이 입력 중...';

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
  String get typingIndicatorHandful => '몇몇 키보드 워리어들이 모이고 있습니다...';

  @override
  String get typingIndicatorSymphony => '키보드 소리의 교향곡이 시작되었습니다...';

  @override
  String get typingIndicatorFiesta => '여기서 완전한 타이핑 축제가 벌어지고 있습니다';

  @override
  String get typingIndicatorApocalypse => '와, 타이핑 대재앙이에요';

  @override
  String systemJoinGladYoureHere(String username) {
    return '$username님, 오신 것을 환영합니다!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return '$username님, 환영합니다! 편하게 이용해 보세요.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return '안녕하세요, $username님! 만나서 반갑습니다.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return '안녕하세요, $username님! 준비되면 언제든지 참여하세요.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return '안녕하세요, $username님! 이렇게 만나니 정말 반가워요!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return '안녕하세요, $username님! 즐거운 시간 보내시길 바랍니다.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return '안녕하세요, $username님! 가입을 환영합니다!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return '$username님, 오셔서 반가워요!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return '$username님, 어서 오세요!';
  }

  @override
  String systemJoinWelcome(String username) {
    return '$username님, 환영합니다!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return '$username님, 환영합니다! 함께해주셔서 기뻐요.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return '$username님, 환영합니다! 즐거운 시간 보내세요.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return '$username님, 환영합니다! 여기서 새로운 대화를 시작해 보세요.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return '$username님, 환영합니다! 함께하게 되어 기쁩니다.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return '$username님, 반갑습니다! 환영합니다.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return '$username님, 오셨군요! 함께하게 되어 반갑습니다.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return '$username님, 도착하셨네요! 이제 시작해 볼까요?';
  }

  @override
  String get relativeTimeShortNow => '방금';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간',
      one: '1시간',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월',
      one: '1개월',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년',
      one: '1년',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => '내 기기';

  @override
  String get linkedDevicesDescription =>
      '현재 계정에 로그인된 모든 기기를 확인하세요. 알 수 없는 세션은 연결을 해제하세요.';

  @override
  String get linkedDevicesCurrentDevice => '현재 기기';

  @override
  String get linkedDevicesOtherDevices => '다른 기기';

  @override
  String get linkedDevicesEnterSelection => '선택 모드 시작';

  @override
  String get linkedDevicesExitSelection => '선택 모드 종료';

  @override
  String get linkedDevicesSelectAll => '모두 선택';

  @override
  String get linkedDevicesClearSelection => '선택 해제';

  @override
  String get linkedDevicesRevokeTooltip => '기기 연결 해제';

  @override
  String get linkedDevicesSignOutAll => '다른 모든 기기에서 로그아웃';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count개 로그아웃',
      one: '기기 1개 로그아웃',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count개 로그아웃',
      one: '기기 1개 로그아웃',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => '다른 모든 기기에서 로그아웃';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선택한 기기들의 계정에서 로그아웃됩니다. 해당 기기들에서 다시 로그인해야 합니다.',
      one: '선택한 기기의 계정에서 로그아웃됩니다. 해당 기기에서 다시 로그인해야 합니다.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      '선택한 기기들의 계정에서 로그아웃됩니다. 해당 기기들에서 다시 로그인해야 합니다.';

  @override
  String get linkedDevicesSignOutConfirm => '계속';

  @override
  String get linkedDevicesLogoutDisclaimer => '로그아웃된 모든 기기에서 다시 로그인해야 합니다.';

  @override
  String get linkedDevicesLoadErrorTitle => '네트워크 오류';

  @override
  String get linkedDevicesLoadErrorDescription =>
      '시공간 연속체에 연결하는 데 문제가 있습니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 연결 해제됨',
      one: '기기 연결 해제됨',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => '로그아웃할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get linkedDevicesUnknownOs => '알 수 없는 OS';

  @override
  String get linkedDevicesUnknownPlatform => '알 수 없는 플랫폼';

  @override
  String get linkedDevicesViewDetails => '자세히 보기';

  @override
  String get linkedDevicesDetailsTitle => '기기 정보';

  @override
  String get linkedDevicesDetailsDevice => '기기';

  @override
  String get linkedDevicesDetailsClient => '클라이언트';

  @override
  String get linkedDevicesDetailsLocation => '위치';

  @override
  String get linkedDevicesDetailsIp => 'IP 주소';

  @override
  String get linkedDevicesDetailsLastUsed => '최근 사용';

  @override
  String get linkedDevicesCurrentSession => '현재 세션';

  @override
  String get linkedDevicesUnknown => '알 수 없음';

  @override
  String get slowmodeStatusEnabled => '슬로우 모드 활성화됨';

  @override
  String slowmodeStatusActive(String remaining) {
    return '슬로우 모드 활성화 중 ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return '슬로우 모드가 $durationLabel로 설정되어 있지만 회원님은 면제 대상입니다.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return '슬로우 모드가 $durationLabel로 설정되어 있습니다. 다음 메시지를 보내기 전에 기다려 주세요.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return '이 채널은 슬로우 모드가 $durationLabel로 설정되어 있습니다.';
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
  String get channelNoSendPermissionHint => '이 채널에서는 메시지를 보낼 수 없습니다.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName 직원의 시스템 공지입니다. 여기에 답장할 수 없습니다.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      '이 커뮤니티에서는 메시지 전송이 일시적으로 중지되었습니다.';

  @override
  String get channelComposerBarrierTimedOut =>
      '타임아웃 상태입니다. 타임아웃이 끝날 때까지 메시지, 반응, 음성 기능이 일시 중지됩니다.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      '이 커뮤니티에서 메시지를 보내려면 계정을 등록해야 합니다.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      '이 커뮤니티에서 메시지를 보내려면 이메일 인증이 필요합니다.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      '계정을 만든 지 얼마 되지 않아 이 커뮤니티에서 메시지를 보낼 수 없습니다.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      '이 커뮤니티에 가입한 지 얼마 되지 않아 메시지를 보낼 수 없습니다.';

  @override
  String get channelComposerBarrierVerifyEmail => '이메일 인증';

  @override
  String get accountLimitedNotice =>
      '계정의 메시지 기능이 잠시 멈춰 있어요. 이메일로 안내해 드린 간단한 단계 하나만 마치면 다시 이용할 수 있어요.';

  @override
  String get messagingPausedTextDidNotGoThrough => '문자 메시지가 전달되지 않았습니다';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail(으)로 이메일을 보내 주시면 담당자가 계정을 확인합니다. 보내 드린 이메일에 답장하셔도 됩니다.';
  }

  @override
  String get messagingPausedHelpCountryLabel => '현재 계신 국가';

  @override
  String get messagingPausedHelpCopyDetails => '세부 정보 복사';

  @override
  String get messagingPausedHelpEmailSupport => '지원팀에 이메일 보내기';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return '계정 ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return '사용자 이름: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return '계정 생성 일시: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return '국가: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge => '파일이 너무 커서 함께 보낼 수 없습니다';

  @override
  String get chatAttachmentDropToUpload => '파일을 여기에 놓아 업로드하세요';

  @override
  String get chatAttachmentDropToSend => '파일을 여기에 놓아 즉시 보내세요';

  @override
  String get voiceMessageTitle => '음성 메시지';

  @override
  String get voiceMessageHoldHint =>
      '누르고 있으면 녹음됩니다. 휴지통으로 드래그하면 삭제, 위로 밀면 잠금, 놓으면 전송됩니다.';

  @override
  String get voiceMessageDiscard => '음성 메시지 삭제';

  @override
  String get voiceMessageSend => '음성 메시지 보내기';

  @override
  String get voiceMessageMicPermissionDenied =>
      '녹음을 시작할 수 없습니다. 마이크 접근을 허용해 주세요.';

  @override
  String get voiceMessageMicInUse => '음성 메시지를 녹음하려면 음성 통화를 종료하세요.';

  @override
  String get voiceMessageRecordingFailed => '녹음하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get voiceMessageSendFailed => '음성 메시지를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get voiceMessagePlay => '재생';

  @override
  String get voiceMessagePause => '일시 정지';

  @override
  String get voiceMessageSeekForward => '음성 메시지 앞으로 건너뛰기';

  @override
  String get voiceMessageSeekBackward => '뒤로 감기';

  @override
  String get chatAttachmentEditTitle => '첨부 파일 편집';

  @override
  String get chatAttachmentFilenameLabel => '파일 이름';

  @override
  String get chatAttachmentDescriptionLabel => '설명';

  @override
  String get chatAttachmentDescriptionHint => '선택 사항: 대체 텍스트';

  @override
  String get chatAttachmentSpoilerLabel => '스포일러로 표시';

  @override
  String get chatAttachmentRemove => '첨부파일 삭제';

  @override
  String get chatAttachmentDownload => '다운로드';

  @override
  String get chatAttachmentDownloadedToast => '사진에 저장됨';

  @override
  String get chatAttachmentDownloadFailedToast => '첨부 파일을 다운로드할 수 없습니다.';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '이 첨부 파일을 저장하려면 $productName에 사진 라이브러리 접근 권한이 필요합니다.';
  }

  @override
  String get chatAttachmentExpiredTooltip => '첨부 파일 만료됨';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확장 ($count줄)',
      one: '확장 ($count줄)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '줄 ($count개 접기)',
      one: '줄 ($count개 접기)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확장 ($count개 행)',
      one: '확장 ($count개 행)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '행 $count개 접기',
      one: '행 $count개 접기',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count줄 남음)',
      one: '... ($count줄 남음)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count개 남음)',
      one: '... ($count개 남음)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => '파일 전체 보기';

  @override
  String get chatTextualPreviewChangeLanguage => '언어 변경';

  @override
  String get chatTextualPreviewSearchLanguage => '언어 검색…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => '구문 강조';

  @override
  String get chatTextualPreviewNoLanguagesFound => '검색 결과 없음';

  @override
  String get chatTextualPreviewMoreOptions => '더 보기';

  @override
  String get chatTextualPreviewWrapText => '텍스트 줄 바꿈';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return '파일이 너무 커서 미리 볼 수 없습니다(제한 ${previewLimitKb}KB).';
  }

  @override
  String get chatTextualPreviewLoadError => '미리보기를 불러올 수 없습니다.';

  @override
  String get chatTextualPreviewLanguagePlaintext => '일반 텍스트';

  @override
  String get chatTextualPreviewCopy => '복사';

  @override
  String get chatAttachmentSourceGallery => '갤러리';

  @override
  String get chatAttachmentSourceCamera => '카메라';

  @override
  String get chatAttachmentSourceBrowse => '파일 찾아보기';

  @override
  String get chatAttachmentSpoiler => '스포일러';

  @override
  String get chatMediaSpoilerOverlayLabel => '스포일러';

  @override
  String get chatMediaSpoilerRevealLabel => '스포일러 보기';

  @override
  String get matureMediaRevealButton => '보기';

  @override
  String get matureMediaRevealLabel => '민감한 미디어 보기';

  @override
  String get matureMediaAppLockedLabel => 'iPhone 및 iPad에서는 민감한 미디어가 숨겨집니다.';

  @override
  String get matureMediaMinorLockedLabel => '회원님의 계정에서는 민감한 미디어가 숨겨집니다.';

  @override
  String get matureContentTitle => '성인 콘텐츠';

  @override
  String get matureCommunityTitle => '성인 커뮤니티';

  @override
  String get matureCategoryTitle => '성인 카테고리';

  @override
  String get matureChannelTitle => '성인 채널';

  @override
  String get communityContentWarningTitle => '커뮤니티 콘텐츠 경고';

  @override
  String get categoryContentWarningTitle => '카테고리 콘텐츠 경고';

  @override
  String get channelContentWarningTitle => '채널 콘텐츠 경고';

  @override
  String get defaultContentWarningBody => '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get matureCommunityBody =>
      '이 커뮤니티는 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureCategoryBody =>
      '이 카테고리는 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureChannelBody =>
      '이 채널은 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureVoiceChannelBody =>
      '이 음성 채널은 성인용 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절한 자료가 포함될 수 있습니다.';

  @override
  String get matureLinkChannelBody =>
      '이 링크 채널은 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료가 열릴 수 있습니다.';

  @override
  String get matureCommunityUnavailableBody =>
      '이 성인 커뮤니티는 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      '이 성인 카테고리는 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String get matureChannelUnavailableBody => '이 성인 채널은 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String get matureContentAppLockedBody =>
      'iPhone 및 iPad에서는 18+ 콘텐츠가 꺼져 있습니다. 여기에서 18+로 표시된 커뮤니티와 채널을 보려면 웹이나 데스크톱에서 Fluxer를 열고 설정의 \"개인정보 보호\"로 이동한 다음 \"iPhone 및 iPad에서 18+ 콘텐츠 허용\"을(를) 켜세요.';

  @override
  String get matureMessageHiddenPreview => '18+ 채널의 메시지';

  @override
  String get ageRangeUnderMinimumTitle => '이 계정에서는 Fluxer를 이용할 수 없습니다';

  @override
  String get ageRangeUnderMinimumBody =>
      '회원님의 Apple Account에서 공유한 연령대가 13세 미만입니다. Fluxer는 13세 이상만 이용할 수 있습니다.';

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
  String get matureContentProceedButton => '계속하기';

  @override
  String get matureContentUnderstandButton => '확인했습니다';

  @override
  String get matureContentOpenLinkButton => '링크 열기';

  @override
  String get sensitiveContentFriendDmLabel => '친구에게 받은 DM';

  @override
  String get sensitiveContentNonFriendDmLabel => '다른 사람의 DM';

  @override
  String get sensitiveContentGuildLabel => '커뮤니티 채널 메시지';

  @override
  String get sensitiveContentFilterShow => '표시';

  @override
  String get sensitiveContentFilterBlur => '흐리게';

  @override
  String get sensitiveContentFilterBlock => '차단';

  @override
  String get sensitiveContentResetButton => '초기화';

  @override
  String get sensitiveContentSaveButton => '저장';

  @override
  String get sensitiveContentAppLockedHint =>
      '여기에서 \"표시\"를 선택하려면 웹이나 데스크톱에서 Fluxer를 열고 설정의 \"개인정보 보호\"로 이동한 다음 \"iPhone 및 iPad에서 18+ 콘텐츠 허용\"을(를) 켜세요.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 파일',
      one: '파일 1개',
    );
    return '$_temp0 업로드 중';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '$date 만료';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$start ~ $end 사이 만료';
  }

  @override
  String get connectionsTitle => '연결';

  @override
  String connectionsDescription(String productName) {
    return '외부 계정 및 도메인을 $productName 프로필에 연결하세요. 인증된 연결은 프로필에 표시되어 다른 사용자가 볼 수 있습니다.';
  }

  @override
  String get connectionsEmptyTitle => '아직 연결된 계정이 없습니다';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      '프로필에 표시할 Bluesky 계정을 연결하거나 도메인 소유권을 확인하세요.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      '프로필에 표시할 도메인 소유권을 확인하세요.';

  @override
  String get connectionsAddBluesky => '블루스카이';

  @override
  String get connectionsAddDomain => '도메인';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky 연결 추가';

  @override
  String get connectionsAddDomainAriaLabel => '도메인 연결 추가';

  @override
  String get connectionEdit => '편집';

  @override
  String get connectionRemove => '제거';

  @override
  String get connectionVerifiedLabel => '이 연결은 확인되었습니다.';

  @override
  String get connectionUnverifiedLabel => '이 연결은 확인되지 않았습니다.';

  @override
  String get connectionAddTitle => '연결 추가';

  @override
  String get connectionTypeLabel => '연결 유형';

  @override
  String get connectionHandleLabel => '핸들';

  @override
  String get connectionDomainLabel => '도메인';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => '이미 연결된 계정입니다.';

  @override
  String get connectionConnectBluesky => 'Bluesky로 연결';

  @override
  String get connectionContinue => '계속';

  @override
  String get connectionVerifyTitle => '연결 확인';

  @override
  String get connectionVerifyInstructions => '아래 레코드를 사용하여 도메인 소유권을 증명하세요.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT 레코드';

  @override
  String get connectionDnsHostLabel => '호스트';

  @override
  String get connectionDnsValueLabel => '값';

  @override
  String get connectionCopyHost => '호스트 복사';

  @override
  String get connectionCopyValue => '값 복사';

  @override
  String get connectionCopied => '복사됨!';

  @override
  String get connectionTokenFileTitle => '토큰 파일 제공';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification**을 다운로드하여 **.well-known** 폴더에 배치하면 도메인을 확인할 수 있습니다.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification 다운로드';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return '이 파일에는 **$dnsUrl**에서 가져올 인증 토큰이 포함되어 있습니다.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification 저장';

  @override
  String get connectionVerifyButton => '인증하기';

  @override
  String get connectionBack => '뒤로';

  @override
  String get connectionEditTitle => '연결 편집';

  @override
  String get connectionEditDescription => '내 프로필에서 이 연결을 볼 수 있는 사람을 선택하세요.';

  @override
  String get connectionVisibilityEveryone => '모든 사람';

  @override
  String get connectionVisibilityEveryoneDesc =>
      '내 프로필에서 이 연결을 모든 사람이 볼 수 있도록 허용';

  @override
  String get connectionVisibilityFriends => '친구';

  @override
  String get connectionVisibilityFriendsDesc => '친구가 이 연결을 볼 수 있도록 허용합니다';

  @override
  String get connectionVisibilityCommunityMembers => '커뮤니티 멤버';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      '내가 속한 커뮤니티의 멤버가 이 연결을 볼 수 있도록 허용합니다';

  @override
  String get connectionRemoveTitle => '연결 해제';

  @override
  String get connectionRemoveDescription => '이 연결을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get connectionRemoveConfirm => '제거';

  @override
  String get connectionsLoadError => '연결을 로드하지 못했습니다.';

  @override
  String get connectionsReorderError => '순서 업데이트 실패';

  @override
  String get connectionInitiateFailed => '확인 시작 불가. 다시 시도하세요.';

  @override
  String get connectionVerifyFailed => '확인 불가. DNS 레코드를 확인하고 다시 시도하세요.';

  @override
  String get connectionBlueskyAuthorizeFailed => 'Bluesky 인증 시작 불가.';

  @override
  String get connectionUpdateFailed => '연결 업데이트 불가';

  @override
  String get connectionRemoveFailed => '연결 삭제 불가';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification 저장됨';

  @override
  String get connectionTokenSaveFailedToast => '파일 저장 불가';

  @override
  String get connectionEnterHandle => 'Bluesky 핸들을 입력하세요.';

  @override
  String get connectionEnterDomain => '도메인을 입력하세요.';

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
  String get lookAndFeelThemeSectionTitle => '테마';

  @override
  String get lookAndFeelThemeSectionDescription =>
      '시스템, 어둡게, 석탄색 또는 밝은 모양 중에서 선택하세요.';

  @override
  String get lookAndFeelHdrSectionTitle => '높은 동적 범위';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'HDR 지원 모니터에서 HDR 이미지가 표시되는 방식을 제어합니다.';

  @override
  String get lookAndFeelHdrFullName => '풀 다이내믹 레인지';

  @override
  String get lookAndFeelHdrFullDescription => 'HDR 이미지를 최대 밝기 및 색상 범위로 표시합니다.';

  @override
  String get lookAndFeelHdrStandardName => '표준 범위';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR 이미지를 표준 범위로 톤 매핑하여 최고 밝기를 줄입니다.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR 디스플레이 모드';

  @override
  String get lookAndFeelThemeDark => '다크 테마';

  @override
  String get lookAndFeelThemeDarkLegacy => '다크 테마(기존)';

  @override
  String get lookAndFeelThemeCoal => '석탄 테마';

  @override
  String get lookAndFeelThemeLight => '라이트 테마';

  @override
  String get lookAndFeelThemeSystem => '시스템 테마';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel => '기기 간 테마 동기화';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      '활성화하면 테마 변경 사항이 모든 기기로 동기화됩니다. 비활성화하면 이 기기에서 자체 테마 설정을 사용합니다.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      '시스템 테마는 이 기기에서 시스템의 기본 설정을 추적하기 위해 동기화를 자동으로 비활성화합니다.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed => '테마를 계정으로 동기화할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get lookAndFeelThemeColorsTitle => '테마 색상';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      '이 기기에서 테마 색상을 하나씩 맞춤 설정합니다.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode 편집 중';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'Theme Studio 동기화';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel => 'Theme Studio의 색상 사용';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      '켜면 데스크톱 Theme Studio에서 변경한 색상이 이 기기에도 적용됩니다. 끄면 이 기기는 자체 색상을 유지합니다.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      '색상 변경 사항을 Theme Studio로 보내기';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      '켜면 여기서 변경한 색상이 다른 기기의 Theme Studio에 동기화됩니다. 끄면 데스크톱 Theme Studio는 자체 색상을 유지합니다.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      '데스크톱 Theme Studio의 색상 변경 사항이 이 기기에 적용되지 않습니다.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => '주요 색상';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      '채팅 배경화면을 설정한 경우 이 색상은 보이지 않습니다.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode의 모든 색상 초기화';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => '테마 색상을 초기화할까요?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return '이 기기에서 $mode에 적용한 맞춤 색상이 모두 삭제됩니다.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => '브랜드 및 버튼';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => '채팅 및 메시지';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => '사이드바 및 탐색';

  @override
  String get lookAndFeelThemeColorsGroupText => '텍스트';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => '헤더';

  @override
  String get lookAndFeelThemeColorsGroupStatus => '상태';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => '임베드 및 멘션';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => '강조 및 알림';

  @override
  String get lookAndFeelThemeColorsGroupControls => '표면 및 컨트롤';

  @override
  String get lookAndFeelChatFontScalingTitle => '채팅 글자 크기';

  @override
  String get lookAndFeelChatFontScalingDescription => '채팅 영역의 글자 크기를 조절합니다.';

  @override
  String get lookAndFeelChatFontSizeLabel => '채팅 글자 크기';

  @override
  String get lookAndFeelAppZoomTitle => '앱 확대/축소 수준';

  @override
  String get lookAndFeelAppZoomDescription => '앱 확대/축소 수준을 조정합니다.';

  @override
  String get lookAndFeelChatWallpaperTitle => '채팅 배경화면';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      '채팅 배경을 선택하세요. 이 배경은 이 기기에 저장됩니다.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip => '이 설정은 이 기기에 유지됩니다';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      '채팅 배경화면은 이 기기에만 저장되며 다른 기기로 동기화되지 않습니다.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => '기본';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => '사용자 지정 이미지';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => '별무리';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return '색상 $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return '그라데이션 $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => '배경 화면 어둡게';

  @override
  String get lookAndFeelChatWallpaperPickFailed => '이미지를 배경화면으로 설정할 수 없습니다.';

  @override
  String get lookAndFeelMessagesSectionTitle => '메시지';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      '채팅 채널에서 메시지가 표시되는 방식을 선택하세요.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => '메시지 그룹 간 간격';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => '메시지 표시 모드';

  @override
  String get lookAndFeelMessageDisplayComfyName => '편안하게';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      '메시지 사이 여백이 넉넉하고 구분이 명확한 레이아웃입니다.';

  @override
  String get lookAndFeelMessageDisplayDenseName => '좁게';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      '메시지 간격을 최소화하여 더 많은 메시지를 볼 수 있습니다.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => '사용자 아바타 숨기기';

  @override
  String get lookAndFeelInterfaceTitle => '인터페이스';

  @override
  String get lookAndFeelInterfaceDescription => '인터페이스 요소 및 동작을 사용자 지정합니다.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle => '채널 목록 입력 중 표시';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      '채널에서 누군가 입력 중일 때 채널 목록에 입력 표시기가 나타나는 방식을 선택합니다.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName => '입력 중 표시 및 아바타';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      '채널 목록에서 사용자 아바타와 함께 입력 중 표시기 보이기';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => '입력 중 표시만';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      '아바타 없이 입력 중 표시만 보기';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => '숨김';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      '채널 목록에서 입력 중 표시 안 함';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      '선택한 채널에 입력 표시';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      '비활성화(기본값)하면 현재 보고 있는 채널에 입력 표시기가 나타나지 않습니다.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => '일반';

  @override
  String get lookAndFeelKeyboardHintsTitle => '키보드 힌트';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      '툴팁에 키보드 단축키 힌트가 표시되는지 여부를 제어합니다.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => '툴팁에서 키보드 힌트 숨기기';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      '활성화하면 툴팁 팝업에서 단축키 배지가 숨겨집니다.';

  @override
  String get lookAndFeelGuildSidebarTitle => '서버 사이드바';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      '서버 사이드바에서 직접 메시지를 표시하는 방법을 구성합니다.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 커뮤니티가 플럭스 커패시터 오작동으로 인해 일시적으로 사용할 수 없습니다.',
      one: '1개의 커뮤니티가 플럭스 커패시터 오작동으로 인해 일시적으로 사용할 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => '커뮤니티를 일시적으로 이용할 수 없습니다';

  @override
  String get guildUnavailableDescription => '문제가 발생했습니다. 해결 중입니다.';

  @override
  String get guildNotFoundTitle => '찾으시는 커뮤니티가 아닌 것 같아요.';

  @override
  String get guildNotFoundDescription => '찾으시는 커뮤니티가 삭제되었거나 접근 권한이 없을 수 있습니다.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName은(는) 현재 $productName 직원만 이용할 수 있습니다';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => '일시적으로 이용 불가';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM을 폴더로 축소';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return '활성화하면 서버 사이드바의 읽지 않은 DM이 $productName 버튼 폴더로 축소됩니다. 폴더를 확장하거나 축소하려면 DM 페이지에서 $productName 버튼을 클릭하세요.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      '커뮤니티를 열 때 마지막 채널로 이동';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      '커뮤니티를 탭하면 그곳에서 마지막으로 본 채널로 바로 이동합니다. 오른쪽으로 스와이프하면 채널 목록이 표시됩니다.';

  @override
  String get lookAndFeelChannelListSectionTitle => '채널 목록';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      '채널 목록에서 음소거된 채널의 읽지 않은 메시지 표시 동작을 제어합니다.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      '음소거한 채널에 읽지 않은 메시지 표시';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      '활성화하면 음소거된 채널 왼쪽에 흐릿한 읽지 않음 표시기가 표시됩니다. 멘션은 이 설정과 관계없이 항상 표시됩니다.';

  @override
  String get lookAndFeelActiveNowSectionTitle => '활동 중';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      '앱 전체에서 지금 활동 중이 표시되는 방식을 제어합니다.';

  @override
  String get lookAndFeelShowActiveNowLabel => '홈 화면에 지금 활동 중 표시';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      '홈 화면에 지금 활동 중을 표시하면 음성 채널에 있는 친구를 확인할 수 있습니다. 미리보기, 채널 정보, 이미 참여 중인 사람, 빠르게 참여하는 방법까지 볼 수 있습니다.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      '앱 전체에서 즐겨찾기의 표시 여부를 제어합니다.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      '활성화하면 채널을 즐겨찾기에 추가할 수 있으며 즐겨찾기 섹션에 표시됩니다. 비활성화하면 즐겨찾기 관련 UI 요소(버튼, 메뉴 항목)가 모두 숨겨집니다. 기존 즐겨찾기는 유지됩니다.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription => '채팅 헤더에서 채널을 별표 표시하여 여기에 보관하세요.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      '자주 사용하는 채널, DM, 그룹을 빠르게 확인할 수 있는 나만의 공간입니다. 채널에서 별표를 눌러 여기에 추가하세요.';

  @override
  String get favoritesWelcomeTip => '마음에 들지 않으세요? 언제든지 끌 수 있습니다.';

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
  String get favoritesCreateCategory => '카테고리 만들기';

  @override
  String get favoritesCategoryNameLabel => '카테고리 이름';

  @override
  String get favoritesHideMutedChannels => '음소거된 채널 숨기기';

  @override
  String get favoritesShowMutedChannels => '음소거한 채널 표시';

  @override
  String get favoritesSetNickname => '별명 설정';

  @override
  String get favoritesNicknameLabel => '닉네임';

  @override
  String get favoritesSaveNickname => '별명 저장';

  @override
  String get favoritesMoveToCategory => '카테고리로 이동';

  @override
  String get favoritesUncategorized => '미분류';

  @override
  String get favoritesOtherCategory => '기타';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      '이렇게 하면 버튼 및 메뉴 항목을 포함한 모든 즐겨찾기 관련 UI 요소가 숨겨집니다. 기존 즐겨찾기는 유지되며 언제든지 설정 > 고급 > 모양에서 다시 활성화할 수 있습니다.';

  @override
  String get favoritesDirectMessageSubtitle => 'DM';

  @override
  String get messagesMediaDisplayGroupTitle => '표시';

  @override
  String get messagesMediaDisplayGroupDescription =>
      '메시지, 미디어 및 기타 콘텐츠가 표시되는 방식을 제어합니다.';

  @override
  String get messagesMediaMediaGroupTitle => '미디어';

  @override
  String get messagesMediaMediaGroupDescription =>
      '미디어 크기 기본 설정 및 버튼을 사용자 지정합니다.';

  @override
  String get messagesMediaInputGroupTitle => '입력';

  @override
  String get messagesMediaInputGroupDescription => '메시지 입력 설정을 사용자 지정합니다.';

  @override
  String get messagesMediaSidebarGroupTitle => '사이드바';

  @override
  String get messagesMediaSidebarGroupDescription =>
      '커뮤니티 사이드바가 표시되는 방식을 구성합니다.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel => '음소거된 채널 기본 숨기기';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      '새 커뮤니티에 참여할 때 사이드바에서 음소거된 채널을 자동으로 숨깁니다.';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      '음소거된 채널을 기본으로 숨길까요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      '새로 가입하는 커뮤니티의 음소거된 채널은 자동으로 숨겨집니다. 이 설정을 기존 모든 커뮤니티에도 적용하시겠어요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      '음소거된 채널을 기본적으로 숨기지 않을까요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      '새로 가입하는 커뮤니티에서는 음소거된 채널이 더 이상 자동으로 숨겨지지 않습니다. 기존 커뮤니티의 음소거된 채널도 모두 표시하시겠어요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      '모든 커뮤니티에 적용';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      '모든 커뮤니티에 표시';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction => '새로운 커뮤니티만';

  @override
  String get messagesMediaDisplaySectionTitle => '미디어 표시';

  @override
  String get messagesMediaDisplaySectionDescription =>
      '이미지, 동영상 및 기타 미디어가 표시되는 방식을 제어합니다. 모든 미디어는 크기가 조정되고 변환됩니다. 미리 보기로 압축할 수 없는 매우 큰 파일은 이러한 설정에 관계없이 포함되지 않습니다.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => '채팅에 링크로 게시될 때';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return '$productName에 직접 업로드할 때';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => '링크 미리보기';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      '채팅에서 웹사이트 링크가 미리 보기되는 방식을 제어합니다.';

  @override
  String get messagesMediaLinkPreviewsToggleLabel => '임베드 표시 및 웹사이트 링크 미리보기';

  @override
  String get messagesMediaReactionsSectionTitle => '반응';

  @override
  String get messagesMediaReactionsSectionDescription => '메시지에서 이모티콘 반응 설정';

  @override
  String get messagesMediaReactionsToggleLabel => '메시지에 이모티콘 반응 표시';

  @override
  String get messagesMediaSpoilersSectionTitle => '스포일러 콘텐츠';

  @override
  String get messagesMediaSpoilersSectionDescription => '스포일러 콘텐츠 표시 방식 제어';

  @override
  String get messagesMediaSpoilersRadioLabel => '스포일러 콘텐츠 표시';

  @override
  String get messagesMediaSpoilersOnClickName => '클릭 시';

  @override
  String get messagesMediaSpoilersOnClickDescription => '클릭하면 스포일러 콘텐츠 표시';

  @override
  String get messagesMediaSpoilersIfModeratorName => '내가 관리하는 채널';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '메시지 관리 권한이 있는 채널에서는 항상 스포일러 콘텐츠를 표시합니다.';

  @override
  String get messagesMediaSpoilersAlwaysName => '항상';

  @override
  String get messagesMediaSpoilersAlwaysDescription => '스포일러 콘텐츠 항상 표시';

  @override
  String get messagesMediaSizeSectionTitle => '미디어 크기 설정';

  @override
  String get messagesMediaSizeSectionDescription =>
      '포함된 미디어 및 첨부된 미디어의 최대 표시 크기를 사용자 지정합니다. 작은 크기는 화면 공간을 덜 사용하고, 큰 크기는 더 많은 세부 정보를 표시합니다.';

  @override
  String get messagesMediaSizeEmbedLabel => '링크에서 가져온 미디어(포함)';

  @override
  String get messagesMediaSizeAttachmentLabel => '업로드된 첨부 파일';

  @override
  String get messagesMediaSizeCompactName => '작게 (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => '더 작은 미디어 크기';

  @override
  String get messagesMediaSizeComfortableName => '편안하게 (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      '더 많은 세부 정보가 포함된 더 큰 미디어 크기';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF 동작';

  @override
  String get messagesMediaGifsSectionDescription => '채팅에 GIF가 삽입되는 방식 제어';

  @override
  String get messagesMediaGifsAutoSendLabel => '선택 시 GIF 자동 전송';

  @override
  String get messagesMediaCameraUploadsSectionTitle => '카메라 업로드';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      '앱 카메라로 찍은 사진과 동영상을 기기에 저장할지 선택하세요';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => '기기에 저장';

  @override
  String get messagesMediaAutocompleteSectionTitle => '표현 자동 완성 (콜론 자동 완성)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      '콜론을 입력할 때 표현 자동 완성에 표시되는 내용 제어. 기본 설정을 일치하도록 제안 표시 사용자 지정.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      '표현 자동 완성에 기본 이모티콘 표시';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      '표현 자동 완성에 맞춤 이모티콘 표시';

  @override
  String get messagesMediaAutocompleteStickersLabel => '표현 자동 완성에 스티커 표시';

  @override
  String get accessibilitySaturationTitle => '채도';

  @override
  String get accessibilityVisualGroupTitle => '시각';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => '링크 항상 밑줄 표시';

  @override
  String get accessibilityShowAltTextOnImagesLabel => '이미지에 대체 텍스트 표시';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      '이미지에 대체 텍스트가 있는 경우 이미지 아래에 표시합니다.';

  @override
  String get accessibilityDimStrikethroughTextLabel => '취소선 텍스트 흐리게 표시';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM 메시지 미리보기';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DM 메시지 미리보기 모드';

  @override
  String get accessibilityDmMessagePreviewAllName => '모든 메시지';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      '모든 DM 대화의 메시지 미리보기 표시';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => '읽지 않은 DM만';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      '읽지 않은 메시지가 있는 DM에 대해서만 메시지 미리보기 표시';

  @override
  String get accessibilityDmMessagePreviewNoneName => '없음';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DM 목록에서 메시지 미리보기를 표시하지 않음';

  @override
  String get accessibilityScreenReaderGroupTitle => '화면 낭독기';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return '화면 읽기 프로그램에서 $productName 작동 방식을 제어합니다.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel => '새 메시지 읽어주기';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      '열려 있는 채널에 새 메시지가 도착하면 화면 낭독기가 메시지를 읽어줍니다. 알림 소리에는 영향을 주지 않습니다.';

  @override
  String get accessibilityTtsGroupTitle => '텍스트 음성 변환';

  @override
  String get accessibilityTtsGroupDescription => '음성 텍스트 속도를 선택하세요.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => '음성 재생 속도';

  @override
  String get accessibilityTtsPlaySampleLabel => '샘플 재생';

  @override
  String get accessibilityTtsSilenceSampleLabel => '샘플 중지';

  @override
  String get accessibilityPreviewButtonLabel => '미리보기 버튼';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return '링크가 이렇게 표시됩니다: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => '미리보기 사용자';

  @override
  String get accessibilityKeyboardGroupTitle => '키보드';

  @override
  String get accessibilityShowTextareaFocusRingLabel => '채팅 입력창에 포커스 링 표시';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel => 'Esc 키로 키보드 모드 종료';

  @override
  String get accessibilityShowContextMenuShortcutsLabel => '상황별 메뉴 단축키 표시';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel => '통화 시작 전 확인';

  @override
  String get accessibilityAnimationGroupTitle => '애니메이션';

  @override
  String get accessibilityReducedMotionActiveNote =>
      '동작 줄이기가 켜져 있어 콘텐츠 애니메이션이 기본적으로 일시 중지됩니다. 계속 재생하려면 언제든지 다시 켤 수 있습니다.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => '움직이는 이모티콘 재생';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIF 자동 재생';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productName이(가) 포커스되면 GIF 자동 재생';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      '동작 줄이기 설정에도 애니메이션 재생 중.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      '동작 줄이기로 인해 일시 중지되었습니다. 켜면 움직이는 이모티콘이 계속 재생됩니다.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      '동작 줄이기로 인해 일시 중지되었습니다. 켜면 GIF가 계속 재생됩니다.';

  @override
  String get accessibilityStickerAnimationsTitle => '스티커 애니메이션';

  @override
  String get accessibilityStickerAnimationPreferenceLabel => '스티커 애니메이션 설정';

  @override
  String get accessibilityStickerAlwaysAnimateName => '항상 애니메이션 사용';

  @override
  String get accessibilityStickerAlwaysAnimateDescription => '스티커는 항상 움직입니다';

  @override
  String get accessibilityStickerAnimateOnInteractionName => '상호작용 시 애니메이션 재생';

  @override
  String get accessibilityStickerAnimateOnPressDescription => '스티커를 누르면 움직입니다';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      '스티커에 마우스를 올리거나 상호작용하면 움직입니다';

  @override
  String get accessibilityStickerNeverAnimateName => '애니메이션 사용 안 함';

  @override
  String get accessibilityStickerNeverAnimateDescription => '스티커는 움직이지 않습니다';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      '동작 줄이기 설정에도 항상 애니메이션 재생.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      '동작 줄이기가 활성화되면 스티커는 상호 작용 시에만 움직입니다. 항상 애니메이션을 선택하여 이 설정을 재정의할 수 있습니다.';

  @override
  String get accessibilityMotionGroupTitle => '움직임';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      '시스템과 동작 줄이기 설정 동기화';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      '이 기기의 시스템 동작 줄이기 설정을 사용하거나 아래에서 직접 조정하세요.';

  @override
  String get accessibilityReducedMotionOverrideLabel => '동작 줄이기';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      '애니메이션 및 전환 효과를 사용 중지합니다. 현재 시스템 설정에 따라 제어됩니다.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      '앱 전체의 애니메이션과 화면 전환 효과를 끕니다.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      '움직이는 이모티콘, GIF, 스티커는 애니메이션 탭에서 직접 관리할 수 있습니다.';

  @override
  String get accessibilityConfirmStartCallTitle => '통화하시겠어요?';

  @override
  String get accessibilityConfirmStartCallDescription => '이 통화를 시작하시겠어요?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => '통화 시작';

  @override
  String get accessibilityTtsSampleDescription => '선택한 속도로 샘플 문장을 들어보세요.';

  @override
  String get accessibilityTtsSampleText =>
      '박사님, 저는 미래에서 왔어요. 박사님이 발명한 타임머신을 타고 여기로 왔습니다. 이제 1985년으로 돌아가려면 박사님의 도움이 필요해요.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      '이 기기에서는 음성 합성을 사용할 수 없습니다.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      '음성 재생에 실패했습니다. 다시 시도하거나 오디오 출력이 작동하는지 확인해 주세요.';

  @override
  String get ttsSubstitutionUnknownUser => '알 수 없는 사용자';

  @override
  String get ttsSubstitutionUnknownRole => '알 수 없는 역할';

  @override
  String get ttsSubstitutionUnknownChannel => '알 수 없는 채널';

  @override
  String get ttsSubstitutionCodeBlock => '코드 블록';

  @override
  String get ttsSubstitutionSpoiler => '스포일러';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '이모티콘 $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '슬래시 $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName님: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName님에게 답장, $authorName님: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName: $description';
  }

  @override
  String get ttsSentSticker => '스티커를 보냈습니다';

  @override
  String get ttsSentAttachment => '첨부파일을 보냈습니다';

  @override
  String ttsSentAttachments(int count) {
    return '$count개의 첨부 파일을 보냈습니다';
  }

  @override
  String get ttsSentEmbed => '임베드 보냄';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author님이 $summary을(를) 보냈습니다.';
  }

  @override
  String get dmListSentAnAttachment => '첨부파일 전송됨';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username님이 이 채널에 메시지를 고정했습니다.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username님이 $userName님을 그룹에 추가했습니다.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username님이 그룹에 다른 사람을 추가했습니다.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username님이 그룹을 나갔습니다.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username님이 $userName님을 그룹에서 내보냈습니다.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username님이 그룹에서 누군가를 내보냈습니다.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username님이 채널 이름을 $newName(으)로 변경했습니다.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username님이 채널 이름을 변경했습니다.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username님이 채널 아이콘을 변경했습니다.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username님이 통화를 시작했습니다.';
  }

  @override
  String get systemCallJoinTheCall => '통화 참여하기';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username님이 통화를 시작했으며, 통화 시간은 $duration입니다.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$username님과의 통화가 $duration 동안 이어졌으나 놓치셨습니다.';
  }

  @override
  String systemCallMissed(String username) {
    return '$username님과의 통화를 놓치셨습니다.';
  }

  @override
  String get systemCallDurationFewSeconds => '몇 초';

  @override
  String get systemCallDurationMinute => '1분';

  @override
  String get systemCallDurationOneYear => '1년';

  @override
  String get systemCallDurationOneMonth => '1개월';

  @override
  String get systemCallDurationOneWeek => '1주';

  @override
  String get systemCallDurationOneDay => '1일';

  @override
  String get systemCallDurationOneHour => '1시간';

  @override
  String systemCallDurationYears(int count) {
    return '$count년';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count개월';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count주';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count일';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count시간';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count분';
  }

  @override
  String systemUnknownMessage(String productName) {
    return '이 메시지를 보려면 $productName을(를) 업데이트하세요.';
  }

  @override
  String get voiceConnectionConfirmTitle => '음성 연결 확인';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미 다른 기기 $count대에서 이 음성 채널에 연결되어 있습니다. 어떻게 하시겠습니까?',
      one: '이미 다른 기기 1대에서 이 음성 채널에 연결되어 있습니다. 어떻게 하시겠습니까?',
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
  String get voiceConnectionConfirmSwitch => '이 기기로 전환';

  @override
  String get voiceConnectionConfirmJustJoin => '참여하기 (다른 연결 유지)';

  @override
  String get voiceConnectionConfirmDoNothing => '아니요, 참여하지 않을래요';

  @override
  String get voiceJoinFailedTitle => '음성 참여에 실패했습니다';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      '다른 기기에서 연결을 해제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get voiceChannelJoin => '음성 채널 참여';

  @override
  String get voiceCallJoin => '통화 참여';

  @override
  String get voiceChannelJoinConnect => '음성 채널에 연결';

  @override
  String get voiceChannelNoConnectPermission => '이 음성 채널에 참여할 권한이 없습니다';

  @override
  String get voiceChannelE2eeEncrypted => '마이크, 카메라 및 화면 공유 콘텐츠는 종단 간 암호화됩니다.';

  @override
  String get voiceCallE2eeEncrypted => '마이크, 카메라 및 화면 공유 콘텐츠는 종단 간 암호화됩니다.';

  @override
  String get voiceChannelE2eeBroken =>
      '지원되지 않는 참여자가 이 음성 채널에 있어 종단 간 암호화를 사용할 수 없습니다.';

  @override
  String get voiceCallE2eeBroken =>
      '지원되지 않는 참여자가 통화에 참여 중이므로 종단 간 암호화를 사용할 수 없습니다.';

  @override
  String get voiceE2eeUpdateRequired => '이 암호화된 통화에 참여하려면 이 클라이언트를 업데이트해야 합니다.';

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
      '마이크를 시작할 수 없습니다. 통화에는 계속 연결되어 있습니다.';

  @override
  String get voiceChannelStatusConnecting => '연결 중…';

  @override
  String get voiceParticipantTooltipMobileDevice => '모바일 기기';

  @override
  String get voiceParticipantTooltipDesktopDevice => '데스크톱 기기';

  @override
  String get voiceParticipantTooltipCommunityMuted => '커뮤니티에서 음소거됨';

  @override
  String get voiceParticipantTooltipMuted => '음소거됨';

  @override
  String get voiceParticipantTooltipCommunityDeafened => '커뮤니티에서 소리 끔';

  @override
  String get voiceParticipantTooltipDeafened => '소리 꺼짐';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return '연결: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '참가자 $count명',
      one: '참가자 1명',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => '나가기';

  @override
  String get voiceControlMute => '마이크 음소거';

  @override
  String get voiceControlUnmute => '마이크 음소거 해제';

  @override
  String get voiceControlDeafen => '소리 끄기';

  @override
  String get voiceControlUndeafen => '소리 켜기';

  @override
  String get voiceControlVideo => '비디오';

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
  String get voiceControlFlipCamera => '카메라 전환';

  @override
  String get voiceControlScreenShare => '화면 공유';

  @override
  String get voiceScreenShareNotificationText => '화면을 공유 중입니다.';

  @override
  String get voiceControlDisconnect => '연결 끊기';

  @override
  String get voiceInChat => '음성 채팅 중';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => '연결에 실패했습니다';

  @override
  String get voiceConnectionRetry => '다시 시도';

  @override
  String get voiceConnectionDismiss => '닫기';

  @override
  String get voiceCallControlsSheetLabel => '음성 통화 컨트롤';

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
  String get voiceConnectionDisconnected => '연결 끊김';

  @override
  String voicePingMs(int currentLatency) {
    return '핑: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => '지연 시간 측정 중...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabel(으)로 이동';
  }

  @override
  String get shellResizeSidebar => '사이드바 크기 조절';

  @override
  String get voiceConnectionTitle => '음성 연결';

  @override
  String get voiceConnectionAdvancedStats => '고급';

  @override
  String get voiceShowCallAvatars => '통화 아바타 표시';

  @override
  String get voiceShowConnectionId => '연결 ID 보기';

  @override
  String get voiceAudioProcessing => '오디오 처리';

  @override
  String get voiceConnectionSessionSection => '세션';

  @override
  String get voiceConnectionDurationLabel => '기간';

  @override
  String get voiceConnectionParticipantsLabel => '참여자';

  @override
  String get voiceConnectionNetworkSection => '네트워크';

  @override
  String get voiceConnectionPingLabel => '핑';

  @override
  String get voiceConnectionJitterLabel => '지터';

  @override
  String get voiceConnectionSendLabel => '보내기';

  @override
  String get voiceConnectionReceiveLabel => '수신';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '${latency}ms';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '${jitter}ms';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '${bandwidth}kbps';
  }

  @override
  String get userAreaMuteMicrophone => '마이크 음소거';

  @override
  String get userAreaUnmuteMicrophone => '마이크 음소거 해제';

  @override
  String get userAreaUserSettings => '사용자 설정';

  @override
  String get voiceParticipantMenuViewProfile => '프로필 보기';

  @override
  String get voiceParticipantMenuReport => '신고';

  @override
  String get voiceParticipantMenuFocus => '이 사람 포커스';

  @override
  String get voiceParticipantMenuUnfocus => '포커스 해제';

  @override
  String get voiceParticipantMenuCommunityMute => '커뮤니티 음소거';

  @override
  String get voiceParticipantMenuCommunityDeafen => '커뮤니티 소리 끄기';

  @override
  String get voiceParticipantMenuUserVolume => '사용자 볼륨';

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
  String get voiceParticipantMenuStreamVolume => '스트림 볼륨';

  @override
  String get voiceParticipantMenuStopStreaming => '스트리밍 중지';

  @override
  String get voiceControlChat => '채팅';

  @override
  String get voiceCallViewModeLabel => '보기';

  @override
  String get voiceCallViewModeGrid => '그리드';

  @override
  String get voiceCallViewModeFocus => '포커스';

  @override
  String get voicePanelSettingsSectionTitle => '음성 설정';

  @override
  String get voicePanelUseEarpieceLabel => '이어폰으로 통화하기';

  @override
  String get voiceOutputRouteSpeaker => '스피커';

  @override
  String get voiceOutputRouteEarpiece => '수화기';

  @override
  String get voiceOutputRouteHeadset => '헤드폰';

  @override
  String get voiceOutputRouteBluetooth => '블루투스';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => '오디오 출력 변경';

  @override
  String get voicePanelOnlyShowVideosLabel => '동영상만 표시';

  @override
  String get voicePanelOnlyShowVideosDescription => '카메라를 켠 참가자만 표시';

  @override
  String get voicePanelShowOwnCameraLabel => '내 카메라 표시';

  @override
  String get voicePrioritizeSpeakersLabel => '발언자 우선 표시';

  @override
  String get voiceTextChatShow => '채팅 표시';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '읽지 않은 메시지 $count개',
      one: '읽지 않은 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String get voiceCameraPermissionRequired => '동영상 통화를 위해 카메라 권한이 필요합니다.';

  @override
  String get voiceMicPermissionRequired => '이 통화에서 음소거를 해제하려면 마이크 접근을 허용하세요.';

  @override
  String get voiceErrorScreenShareToggle => '화면 공유를 시작할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get voiceErrorScreenSharePermissionDenied => '화면 공유 권한이 거부되었습니다.';

  @override
  String get voiceErrorScreenShareUnsupported => '이 기기에서는 화면 공유를 사용할 수 없습니다.';

  @override
  String get voiceWatchStream => '스트림 시청';

  @override
  String get voiceStopWatching => '시청 중지';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => '현재 스트림 시청 중단';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => '전체 화면';

  @override
  String get voiceScreenShareExitFullscreenTooltip => '전체 화면 종료';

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
    return '확대 $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => '방송 중입니다';

  @override
  String get voiceOwnScreenShareSubtitle => '참가자들에게 스트림이 공개됩니다.';

  @override
  String get voiceBlockedParticipantVideoHidden => '차단한 사람의 영상';

  @override
  String get voiceLiveBadge => '라이브';

  @override
  String get dmVoiceViewCall => '통화 보기';

  @override
  String get dmVoiceCallFullScreen => '전체 화면';

  @override
  String get dmVoiceCallFullScreenTooltip => '통화를 전체 화면으로 열기';

  @override
  String get dmVoiceStripStatusConnecting => '연결 중…';

  @override
  String get dmVoiceStripStatusInCall => '통화 중';

  @override
  String get dmVoiceEmbeddedFallbackTitle => '음성 통화';

  @override
  String get dmVoiceCallBarConnecting => '연결 중…';

  @override
  String get dmVoiceCallBarDirectPrimary => '직접 통화';

  @override
  String get dmVoiceCallBarGroupPrimary => '그룹 통화';

  @override
  String get dmVoiceCallBarIssueFallback => '음성 문제';

  @override
  String get dmVoiceFullscreenTitle => '음성';

  @override
  String get voiceCallBarGuildConnectedFallback => '음성 연결됨';

  @override
  String get notificationsPageTitle => '알림';

  @override
  String get notificationsFilterUnreads => '안 읽음';

  @override
  String get notificationsFilterMentions => '멘션';

  @override
  String get notificationsBookmarksTooltip => '북마크';

  @override
  String get notificationsMentionFilterTooltip => '멘션 필터링';

  @override
  String get notificationsMentionFiltersTitle => '멘션 필터';

  @override
  String get notificationsMentionIncludeEveryone => '@everyone 및 @here 멘션 포함';

  @override
  String get notificationsMentionIncludeRoles => '역할 멘션 포함';

  @override
  String get notificationsMentionIncludeGuilds => '모든 커뮤니티 멘션 포함';

  @override
  String get notificationsNoUnreadTitle => '읽지 않은 메시지 없음';

  @override
  String get notificationsNoUnreadBody => '모두 확인했어요.';

  @override
  String get notificationsNoMentionsTitle => '최근 멘션 없음';

  @override
  String get notificationsNoMentionsBody => '나에게 온 모든 @멘션은 7일간 이곳에 표시됩니다.';

  @override
  String get notificationsMentionsEndTitle => '더 이상 내용이 없습니다';

  @override
  String get notificationsMentionsEndBody =>
      '최근 멘션을 모두 확인했습니다. 곧 더 많은 멘션이 이곳에 표시될 것입니다.';

  @override
  String get notificationsJump => '이동';

  @override
  String get notificationsRemoveMentionTooltip => '멘션 삭제';

  @override
  String get notificationsViewAllUnread => '모든 읽지 않은 메시지 보기';

  @override
  String get notificationsMarkAsRead => '읽음으로 표시';

  @override
  String get notificationsExpand => '펼치기';

  @override
  String get notificationsCollapse => '접기';

  @override
  String get notificationsMessageUnavailable => '이 메시지를 불러올 수 없습니다.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author님이 $place에서 회원님을 멘션했습니다:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author님이 $place에서 회원님에게 답장했습니다:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author님이 회원님을 멘션했습니다:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author님이 회원님에게 답장했습니다:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => '답장 보내기';

  @override
  String get notificationsRecentActivity => '최근 활동';

  @override
  String get notificationsRemoveNotification => '알림 삭제';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining자 남음';
  }

  @override
  String get characterCounterTooLong => '메시지가 너무 깁니다';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return '메시지는 최대 $maxLengthString자까지 보낼 수 있습니다. 보내려면 이 메시지를 줄이세요.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining자 남음. $productName을(를) 사용하여 최대 $premiumMaxLength자까지 작성하세요.';
  }

  @override
  String get chatMessageFailedToSend => '메시지 전송 실패';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      '메시지를 보내지 못했습니다. 옵션을 보려면 탭하세요.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return '메시지를 전달할 수 없습니다. 일반적으로 수신자와 커뮤니티를 공유하지 않거나 수신자가 친구의 직접 메시지만 허용하기 때문입니다. 또한 $settingsPath에서 직접 메시지 개인 정보 설정을 조정해야 할 수 있습니다.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      '메시지를 보낼 수 없습니다. DM을 보내려면 계정을 등록해야 합니다.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      '메시지를 보낼 수 없습니다. 메시지를 보내려면 계정을 등록해야 합니다.';

  @override
  String get chatSendFailureContentBlocked =>
      '회원님의 메시지가 안전 시스템에 의해 차단되어 전송되지 못했습니다. 오류라고 생각하시면 고객지원팀에 문의해 주세요.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      '회원님의 메시지가 안전 시스템에 의해 차단되어 전송되지 못했습니다. 오류라고 생각하시면 이 인스턴스의 관리자에게 문의해 주세요.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      '이 컨텍스트에서 허용되지 않는 성인용 이모지 또는 스티커가 포함되어 있어 메시지를 전달할 수 없습니다.';

  @override
  String get chatClientSystemOnlyYouCanSee => '이 메시지는 본인만 볼 수 있습니다.';

  @override
  String get chatClientSystemDismiss => '닫기';

  @override
  String get privacyDashboardCommunicationSection => '커뮤니케이션';

  @override
  String get privacyDashboardProfilePrivacySection => '프로필 공개 범위';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection => '친구 및 DM';

  @override
  String get privacyDashboardActivitySharingSection => '활동 공유';

  @override
  String get privacyDashboardSensitiveContentSection => '민감한 콘텐츠';

  @override
  String get privacyDashboardDataExportSection => '데이터 내보내기';

  @override
  String get privacyDashboardDataDeletionSection => '데이터 삭제';

  @override
  String get privacyDashboardProfilePrivacyTitle => '내 전체 프로필을 볼 수 있는 사람';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities => '친구 및 모든 커뮤니티에 공개';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      '전체 프로필이 친구와 커뮤니티의 모든 사람에게 표시됩니다';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      '친구 및 소규모 커뮤니티에만 공개';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      '친구, 그리고 멤버가 200명 이하인 커뮤니티의 멤버에게 전체 프로필이 표시됩니다';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => '친구에게만 공개';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      '전체 프로필은 친구에게만 표시됩니다';

  @override
  String get privacyDashboardFriendRequestsTitle => '친구 요청';

  @override
  String get privacyDashboardFriendRequestsEveryone => '모든 사람';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => '친구의 친구';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => '커뮤니티 멤버';

  @override
  String get privacyDashboardDirectMessagesTitle => 'DM';

  @override
  String get privacyDashboardDirectMessagesMembers => '커뮤니티 멤버의 DM 허용';

  @override
  String get privacyDashboardDirectMessagesBots => '커뮤니티 봇의 DM 허용';

  @override
  String get privacyDashboardIncomingCallsTitle => '수신 전화';

  @override
  String get privacyDashboardAllowedCallers => '허용된 발신자';

  @override
  String get privacyDashboardIncomingCallNobodyDesc => '모든 수신 통화 차단';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      '친구만 나에게 전화하도록 허용 (권장)';

  @override
  String get privacyDashboardIncomingCallCustomDesc => '친구 및 선택한 추가 그룹 허용';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      '모르는 사람을 포함한 모든 사람이 나에게 전화하도록 허용';

  @override
  String get privacyDashboardAdditionalGroups => '추가 그룹';

  @override
  String get privacyDashboardRingBehavior => '벨소리 설정';

  @override
  String get privacyDashboardSilentCalls => '모든 사람의 통화 무음 처리';

  @override
  String get privacyDashboardGroupDmTitle => '나를 그룹 채팅에 추가할 수 있는 사람';

  @override
  String get privacyDashboardAllowedInvites => '허용된 초대';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      '아무도 묻지 않고 그룹 채팅에 추가하지 못하도록 하세요';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      '친구만 나를 초대할 수 있도록 허용 (권장)';

  @override
  String get privacyDashboardGroupDmCustomDesc => '친구 및 추가 그룹에서 나를 추가하도록 허용';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      '모든 사람이 요청 없이 나를 그룹 채팅에 추가하도록 허용';

  @override
  String get privacyDashboardVoiceActivityTitle => '활동 중에 음성 활동 표시';

  @override
  String get privacyDashboardShareVoiceActivity => '친구와 음성 활동 공유하기';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      '모든 친구와 음성 활동을 공유하시겠어요?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      '모든 친구와 음성 활동 공유를 중단할까요?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      '모든 친구(앞으로 추가될 친구 포함)와 음성 활동을 공유하려고 합니다. 모든 친구에게 업데이트가 전송되며, 24시간이 지나야 다시 변경할 수 있습니다.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      '모든 친구(앞으로 추가될 친구 포함)와 음성 활동 공유를 중단하려고 합니다. 모든 친구에게 업데이트가 전송되며, 24시간이 지나야 다시 변경할 수 있습니다.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm => '예, 모든 친구와 공유합니다';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => '예, 공유 중지';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time 후에 다시 사용 가능';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated => '음성 활동 공유 업데이트됨';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      '지금은 음성 활동 공유를 업데이트할 수 없습니다';

  @override
  String get privacyDashboardDataExportDesc =>
      '메시지와 첨부 파일 URL을 포함한 계정 데이터를 다운로드할 수 있는 아카이브로 만듭니다. 대부분의 사용자는 전체 데이터를 받지만, 아래에서 범위를 좁힐 수 있습니다.';

  @override
  String get privacyDashboardExportMyData => '내 데이터 내보내기';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM, 그룹 DM, 커뮤니티에서 보낸 메시지를 영구적으로 삭제합니다. 이 작업은 백그라운드에서 실행되며, 완료되면 DM으로 알려드립니다.';

  @override
  String get privacyDashboardDeleteMyMessages => '내 메시지 삭제';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      '커뮤니티 멤버의 DM을 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      '커뮤니티 멤버의 DM을 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle => '봇이 DM을 보내도록 허용하시겠어요?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      '봇이 회원님에게 DM을 보내지 못하도록 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      '기존 커뮤니티 멤버가 보내는 DM도 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      '기존 커뮤니티 멤버가 보내는 DM도 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      '기존 커뮤니티의 봇이 보내는 DM도 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc => '기존 커뮤니티의 봇도 차단하시겠어요?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      '커뮤니티 이름에 길게 누르고 \'개인정보 보호 설정\'을 선택하여 커뮤니티별로 이 설정을 변경할 수도 있습니다.';

  @override
  String get privacyDashboardDmConfirmAllowAll => '모든 커뮤니티에서 허용';

  @override
  String get privacyDashboardDmConfirmBlockAll => '모든 커뮤니티에서 차단';

  @override
  String get privacyDashboardDmConfirmSkip => '건너뛰기';

  @override
  String get privacyDashboardDataRequestGoBack => '뒤로 가기';

  @override
  String get privacyDashboardDataRequestExportTitle => '내 데이터 내보내기';

  @override
  String get privacyDashboardDataRequestDeleteTitle => '내 메시지 삭제';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      '최대한 빨리 처리해 드릴게요. 아카이브가 준비되면 이메일로 알려드릴게요.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      '최대한 빨리 처리해 드릴게요. 완료되면 DM으로 알려드릴게요.';

  @override
  String get privacyDashboardDataRequestScopeTitle => '포함할 내용';

  @override
  String get privacyDashboardDataRequestExportEverything => '모든 항목';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      '지금까지 보낸 모든 메시지, 계정 설정, 멤버십, 메타데이터를 내보냅니다.';

  @override
  String get privacyDashboardDataRequestExportCustom => '직접 선택';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      '보관 파일에 포함할 대화 종류, 커뮤니티, 기간을 선택하세요.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => '포함할 항목 선택';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      '어떤 종류의 대화를 정리할지 선택하세요.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      '더 이상 액세스할 수 없는 곳만';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      '회원님이 나갔거나 추방된 커뮤니티 및 그룹 DM의 메시지만 삭제합니다.';

  @override
  String get privacyDashboardDataRequestKindsTitle => '대화 선택';

  @override
  String get privacyDashboardDataRequestKindsBody => '포함할 대화 유형을 선택하세요.';

  @override
  String get privacyDashboardDataRequestKindDms => '열려 있는 DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => '닫은 DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => '그룹 DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => '커뮤니티';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => '커뮤니티 선택';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => '커뮤니티 필터';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude => '선택된 항목 제외 모두 포함';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => '선택한 항목만';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      '현재 참여 중인 커뮤니티가 없습니다.';

  @override
  String get privacyDashboardDataRequestWhenTitle => '기간';

  @override
  String get privacyDashboardDataRequestDateMode => '기간';

  @override
  String get privacyDashboardDataRequestAllTime => '전체 기간';

  @override
  String get privacyDashboardDataRequestCustomRange => '기간 직접 지정';

  @override
  String get privacyDashboardDataRequestStartDate => '시작일';

  @override
  String get privacyDashboardDataRequestEndDate => '종료일';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      '한쪽 필드를 비워두면 해당 기간의 끝이 무제한으로 설정됩니다.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      '포함할 대화 유형을 하나 이상 선택하세요.';

  @override
  String get privacyDashboardDataRequestDateRangeError => '시작일은 종료일보다 빨라야 합니다.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => '검토 및 확인';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      '회원님이 보낸 모든 메시지의 다운로드 가능한 아카이브를 생성하고 준비가 완료되면 이메일로 알려드립니다. 이메일의 다운로드 링크는 7일 후에 만료됩니다.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      '아래 필터와 일치하는 다운로드 가능한 아카이브를 생성하여 준비되면 이메일로 보내드립니다. 이메일의 다운로드 링크는 7일 후에 만료됩니다.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      '아래 필터와 일치하는 메시지를 영구적으로 삭제합니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      '한 번 시작하면 되돌릴 수 없습니다. 완료되면 DM으로 알려드리겠습니다.';

  @override
  String get privacyDashboardDataRequestRequestExport => '내보내기 요청';

  @override
  String get privacyDashboardDataRequestDeleteMessages => '메시지 삭제';

  @override
  String get privacyDashboardDataRequestSummaryScope => '범위';

  @override
  String get privacyDashboardDataRequestSummaryConversations => '대화';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => '커뮤니티';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => '기간';

  @override
  String get privacyDashboardDataRequestSummaryNone => '없음';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return '$start부터';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end까지';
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
      other: '$count개 커뮤니티',
      one: '$count개 커뮤니티',
    );
    return '$_temp0 제외 모두';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 커뮤니티만',
      one: '$count개 커뮤니티만',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => '열려 있는 DM';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed => '닫은 DM';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth => 'DM (열림 및 닫힘)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => '그룹 DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => '커뮤니티';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '$hours시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '$minutes분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '$hours시간',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
      one: '$seconds초',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => '개인 정보 설정 로드에 실패했습니다';

  @override
  String get privacyDashboardRetry => '다시 시도';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      '민감한 콘텐츠 설정을 저장하지 못했습니다.';

  @override
  String get privacyDashboardDataRequestFailed => '요청을 완료하지 못했습니다.';

  @override
  String get chatMessageDeleteFailed => '메시지 삭제 실패';

  @override
  String get chatMessageAddReaction => '반응 추가';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => '메시지를 두 번 탭하여 반응:';

  @override
  String get doubleTapEditHint => '내 메시지를 두 번 탭하면 수정할 수 있습니다';

  @override
  String get doubleTapReactionEdit => '편집';

  @override
  String get doubleTapReactionEditTitle => '기본값 편집';

  @override
  String get doubleTapReactionEditSubtitle => '두 번 탭하여 이모티콘 선택';

  @override
  String get messagesMediaGesturesSectionTitle => '제스처';

  @override
  String get messagesMediaGesturesSectionDescription =>
      '메시지의 두 번 탭과 스와이프 동작을 설정합니다.';

  @override
  String get messagesMediaGesturesReactionLabel => '반응 이모티콘';

  @override
  String get messagesMediaGesturesReactionDescription =>
      '두 번 탭이 반응 추가로 설정되어 있을 때 사용됩니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => '두 번 탭 동작';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => '반응 추가';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      '기본 두 번 탭 이모티콘을 반응으로 추가합니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => '메시지 수정';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      '내가 보낸 메시지의 편집기를 엽니다. 다른 메시지에는 아무 동작도 하지 않습니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => '없음';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      '두 번 탭이 비활성화되어 있습니다.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => '오른쪽에서 왼쪽으로 스와이프';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => '스와이프하여 답장';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      '메시지를 스와이프하여 답장하고, 길게 눌러 내 메시지를 수정합니다.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      '채널 세부 정보 표시';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      '메시지를 스와이프하거나 채널 헤더를 탭하면 측면 패널에 채널 세부 정보가 열립니다.';

  @override
  String get chatMessageEdit => '메시지 수정';

  @override
  String get chatMessageReply => '답장';

  @override
  String get notificationReplyPlaceholder => '메시지';

  @override
  String get notificationReplyFailed => '답장을 보낼 수 없습니다';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => '메시지';

  @override
  String get notificationChannelDirectMessages => '다이렉트 메시지';

  @override
  String get notificationChannelForumPosts => '새 포럼 게시물';

  @override
  String get notificationChannelMessagesSilent => '소리 없는 메시지';

  @override
  String get notificationChannelDirectMessagesSilent => '소리 없는 다이렉트 메시지';

  @override
  String get notificationChannelDescription => '메시지 및 알림';

  @override
  String get notificationNewMessageFallback => '새 메시지';

  @override
  String get notificationLocalUserName => '나';

  @override
  String get notificationGroupDmTitle => '그룹 DM';

  @override
  String get notificationUnknownSender => '알 수 없음';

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
  String get chatMessageForward => '전달';

  @override
  String get forwardMessageTitle => '메시지 전달';

  @override
  String get forwardSearchHint => '채널 또는 DM 검색';

  @override
  String get forwardDirectMessagesSection => 'DM';

  @override
  String get forwardCommentHint => '코멘트 추가 (선택 사항)';

  @override
  String forwardSendButton(int count, int limit) {
    return '보내기 ($count/$limit)';
  }

  @override
  String get forwardEmptyState => '채널을 찾을 수 없습니다';

  @override
  String get forwardSuccessToast => '메시지 전달됨';

  @override
  String get forwardCommentSlowmodeDisabled =>
      '선택한 채널에 슬로우 모드가 활성화되어 댓글을 사용할 수 없습니다.';

  @override
  String get forwardSendSlowmodeBlocked =>
      '선택한 채널 중 일부 채널의 슬로우 모드 만료를 기다리는 중입니다.';

  @override
  String get slowmodeRateLimitedTitle => '슬로우 모드 활성화됨';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return '슬로 모드가 켜져 있습니다. $duration 후에 다시 메시지를 보내주세요.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      '슬로우 모드 중에는 직접 업로드가 비활성화됩니다.';

  @override
  String get shareMediaTitle => '공유하기';

  @override
  String get shareMediaMessageHint => '메시지 추가…';

  @override
  String get shareMediaSendButton => '보내기';

  @override
  String get shareMediaSuccessToast => '미디어 공유됨';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count개의 대상에 공유됨';
  }

  @override
  String get shareMediaFailedToast => '미디어를 공유하지 못했습니다.';

  @override
  String get forwardDestinationNoSendPermission => '여기에 메시지를 보낼 수 없습니다';

  @override
  String get forwardDestinationNoEmbedPermission => '여기에 링크를 포함할 수 없습니다';

  @override
  String get forwardDestinationNoAttachPermission => '여기에 파일을 첨부할 수 없습니다';

  @override
  String get forwardDestinationGuildSendDisabled =>
      '이 커뮤니티에서는 메시지 전송이 비활성화되어 있습니다';

  @override
  String get forwardDestinationTimedOut => '이 커뮤니티에서 타임아웃되었습니다';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return '슬로우 모드 - $remaining 후 시도하세요';
  }

  @override
  String get chatMessageCopyText => '메시지 복사';

  @override
  String get chatMessageCopyEmbedText => '임베드 텍스트 복사';

  @override
  String get chatMessageTranslate => '번역';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$language(으)로부터 번역됨';
  }

  @override
  String get chatMessageSeeOriginal => '원본 보기';

  @override
  String get chatMessageSeeTranslation => '번역 보기';

  @override
  String get chatMessageTranslating => '번역 중…';

  @override
  String get chatMessageTranslateFailed => '이 메시지를 번역할 수 없습니다.';

  @override
  String get chatMessageTranslateUnavailable => '이 기기에서는 번역을 사용할 수 없습니다.';

  @override
  String get chatMessageSpeak => '메시지 소리 내어 읽기';

  @override
  String get chatMessageStopSpeaking => '말하기 중지';

  @override
  String get chatMessagePin => '메시지 고정';

  @override
  String get chatMessageUnpin => '메시지 고정 해제';

  @override
  String get chatMessageUnpinIt => '고정 해제';

  @override
  String get chatMessageBookmark => '메시지 북마크';

  @override
  String get chatMessageRemoveBookmark => '북마크 삭제';

  @override
  String get chatMessageMarkAsUnread => '안 읽음으로 표시';

  @override
  String get chatMessageCopyMessageLink => '메시지 링크 복사';

  @override
  String get chatMessageOpenLink => '링크 열기';

  @override
  String get chatMessageCopyLink => '링크 복사';

  @override
  String get chatMessageCopyMessageId => '메시지 ID 복사';

  @override
  String get chatMessageViewReactions => '반응 보기';

  @override
  String get chatMessageRemoveAllReactions => '모든 반응 삭제';

  @override
  String get chatMessageDebug => '메시지 디버그';

  @override
  String get messageAlertNote => '메모';

  @override
  String get messageAlertTip => '팁';

  @override
  String get messageAlertImportant => '중요';

  @override
  String get messageAlertWarning => '경고';

  @override
  String get messageAlertCaution => '주의';

  @override
  String get chatMessageDebugSheetTitle => '메시지 디버그';

  @override
  String get chatMessageDebugCopyJson => 'JSON 복사';

  @override
  String get chatMessageDebugJsonCopiedToast => '메시지 JSON이 클립보드에 복사되었습니다';

  @override
  String get chatReactionsSheetTitle => '반응';

  @override
  String get chatReactionsSheetEmpty => '아직 이 반응을 남긴 사람이 없습니다.';

  @override
  String get chatReactionAddFailed => '반응을 추가하지 못했습니다';

  @override
  String get chatReactionRemoveFailed => '반응을 삭제하지 못했습니다';

  @override
  String get chatMessageReport => '메시지 신고';

  @override
  String get reportFlowTitleMessage => '메시지 신고';

  @override
  String get reportFlowTitleUserProfile => '프로필 신고';

  @override
  String get reportFlowTitleCommunity => '커뮤니티 신고';

  @override
  String get reportFlowSummaryTitle => '신고 내용 확인';

  @override
  String get reportFlowSummarySubtitle => '보내기 전에 내용이 맞는지 확인하세요.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return '규칙을 위반했다고 솔직하게 믿는 내용만 신고해 주세요. 신고를 오용하는 것은 저희의 $guidelines에 위배됩니다.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => '커뮤니티 가이드라인';

  @override
  String get reportFlowDisclaimerNoLink =>
      '규칙을 위반했다고 솔직하게 생각하는 내용만 신고해 주시고, 같은 신고를 두 번 보내지 마세요.';

  @override
  String get reportFlowSelectedMessage => '신고하려는 메시지';

  @override
  String get reportFlowSelectedPerson => '신고하려는 사람';

  @override
  String get reportFlowSelectedCommunity => '신고할 커뮤니티';

  @override
  String get reportFlowReportCategory => '회원님의 답변';

  @override
  String get reportFlowSubmit => '신고 보내기';

  @override
  String get reportFlowBack => '뒤로';

  @override
  String get reportFlowNext => '다음';

  @override
  String get reportFlowDone => '완료';

  @override
  String get reportFlowThankYouTitle => '신고 완료';

  @override
  String get reportFlowThankYouNoReportTitle => '알려 주셔서 감사합니다';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName 안전팀이 신고 내용을 검토합니다. 회원님이 신고했다는 사실은 밝히지 않습니다.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      '이 인스턴스의 관리자가 신고 내용을 검토합니다. 회원님이 신고했다는 사실은 밝히지 않습니다.';

  @override
  String get reportFlowThankYouNoReportBody =>
      '알려 주셔서 감사합니다. 이 내용만으로는 저희 규칙을 위반하지 않아 신고를 보내지 않았습니다. 특정인을 겨냥하거나 비하 표현을 사용했다면 다시 신고하고 “악의적이거나 유해한 콘텐츠”를 선택해 주세요.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      '알려 주셔서 감사합니다. 이 내용만으로는 저희 규칙을 위반하지 않아 신고를 보내지 않았습니다.';

  @override
  String get reportFlowMoreYouCanDo => '회원님의 선택지';

  @override
  String reportFlowBlockName(String name) {
    return '$name님 차단';
  }

  @override
  String get reportFlowBlockDescription =>
      '상대방의 메시지가 숨겨지고, 상대방은 회원님에게 메시지를 보낼 수 없게 됩니다';

  @override
  String get reportFlowBlockButton => '차단';

  @override
  String get reportFlowBlockedButton => '차단됨';

  @override
  String get reportFlowUrgentBanner =>
      '누군가 즉각적인 위험에 처해 있다면 먼저 현지 긴급 신고 번호로 연락하세요.';

  @override
  String get reportFlowLoadFailed => '신고 양식을 불러오지 못했습니다.';

  @override
  String get reportFlowTryAgain => '다시 시도';

  @override
  String get reportFlowOutdated => '신고 양식이 변경되었습니다. 다시 시작해 주세요.';

  @override
  String get reportFlowAlreadyReported => '이미 이 메시지를 신고했습니다.';

  @override
  String get reportFlowAlreadyReportedProfile => '이미 오늘 이 프로필을 신고했습니다.';

  @override
  String get reportFlowAlreadyReportedCommunity => '이미 이 커뮤니티를 신고했습니다.';

  @override
  String get reportFlowRateLimited => '신고를 너무 자주 보내고 있습니다. 나중에 다시 시도해 주세요.';

  @override
  String get reportFlowSubmitFailed => '신고가 전송되지 않았습니다. 다시 시도해 주세요.';

  @override
  String get reportFlowAccountSetupRequired =>
      '계정을 등록하고 이메일을 인증해야 신고를 보낼 수 있습니다.';

  @override
  String get chatMessageSuppressEmbeds => '미리보기 숨기기';

  @override
  String get chatMessageUnsuppressEmbeds => '미리보기 표시';

  @override
  String get chatMessageDelete => '메시지 삭제';

  @override
  String get chatMessageDeleteConfirmTitle => '메시지 삭제';

  @override
  String get chatMessageDeleteConfirmDescription => '이 메시지를 삭제하시겠어요?';

  @override
  String get chatMessageDeleteAttachment => '첨부 파일 삭제';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      '이 첨부 파일을 삭제하시겠어요?';

  @override
  String get chatMessageEditAttachmentAltText => '대체 텍스트 편집';

  @override
  String get chatMessageMore => '더 보기';

  @override
  String get chatEditingMessage => '메시지 수정 중';

  @override
  String get chatReplyOriginalDeleted => '원래 메시지가 삭제되었습니다';

  @override
  String get chatReplyOriginalFailedToLoad => '원래 메시지를 불러오지 못했습니다';

  @override
  String get chatReplyAttachedMedia => '첨부된 미디어가 포함된 메시지';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '차단된 메시지 $count개',
      one: '차단된 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 스팸 의심 메시지',
      one: '스팸 의심 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor => '작성자를 차단하여 답장이 숨겨졌습니다.';

  @override
  String get chatReplyHiddenSpammerAuthor => '작성자가 스팸 발신자로 표시되어 답장이 숨겨졌습니다.';

  @override
  String get devMarkAsSpamLocally => '내 기기에서 스팸으로 표시';

  @override
  String get devIgnoreSpamFlag => '스팸 표시 무시';

  @override
  String get chatMessagesLoadError => '메시지를 불러올 수 없습니다.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => '메시지를 불러오지 못했습니다';

  @override
  String get chatReplyMentionOverrideTitle => '멘션 환경설정을 무시할까요?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname님은 답장 시 멘션되는 것을 선호합니다. 그래도 멘션 없이 보내시겠어요?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname님은 멘션 없이 답장하는 것을 선호합니다. 그래도 멘션과 함께 보낼까요?';
  }

  @override
  String get chatReplyMentionIgnorePreference => '환경설정 무시';

  @override
  String get chatReplyMentionDisableTooltip => '답장하는 사용자에게 알림을 보내지 않으려면 클릭하세요.';

  @override
  String get chatReplyMentionEnableTooltip => '답장하는 사용자에게 알림을 보내려면 클릭하세요.';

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
  String get chatReplyMentionAccessibilityLabel => '답장한 사용자 멘션';

  @override
  String get chatReplyMentionOn => '켜짐';

  @override
  String get chatReplyMentionOff => '꺼짐';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorName님에게 답장 중';
  }

  @override
  String chatForwardedFrom(String source) {
    return '$source에서 전달됨';
  }

  @override
  String get chatForwardedLabel => '전달됨';

  @override
  String get chatForwardedFromLabel => '전달 출처';

  @override
  String get chatReplyCancel => '답장 취소';

  @override
  String get chatEditMessageHint => '메시지 수정';

  @override
  String get chatEditNoChanges => '저장할 변경사항 없음';

  @override
  String get chatEditFailed => '메시지를 수정하지 못했습니다';

  @override
  String get chatEditFailedEditAgain => '다시 수정';

  @override
  String get chatChannelNotReady => '채널을 아직 사용할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get chatMessageEdited => '(수정됨)';

  @override
  String get chatMessageSilent => '이 메시지는 @silent 메시지였습니다.';

  @override
  String chatMessageTimestampToday(String time) {
    return '오늘 $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return '어제 $time';
  }

  @override
  String get mediaViewerImagePreview => '이미지 미리보기';

  @override
  String get mediaViewerClose => '미디어 뷰어 닫기';

  @override
  String get mediaViewerOpenInBrowser => '브라우저에서 열기';

  @override
  String get mediaViewerOptions => '미디어 옵션';

  @override
  String get mediaViewerCopyLink => '링크 복사';

  @override
  String get mediaViewerForward => '전달';

  @override
  String get mediaViewerZoomIn => '확대';

  @override
  String get mediaViewerZoomOut => '축소';

  @override
  String get mediaViewerPreviousAttachment => '이전 첨부 파일';

  @override
  String get mediaViewerNextAttachment => '다음 첨부 파일';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return '첨부 파일 $index';
  }

  @override
  String get mediaViewerDismissBackdrop => '닫기';

  @override
  String get videoPlayerPlay => '재생';

  @override
  String get videoPlayerPause => '일시 정지';

  @override
  String get videoPlayerVolume => '볼륨';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return '재생 속도 ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => '전체 화면';

  @override
  String get chatAttachmentVideoToggleControls => '동영상 컨트롤 토글';

  @override
  String get chatAttachmentVideoMute => '동영상 음소거';

  @override
  String get chatAttachmentVideoUnmute => '동영상 음소거 해제';

  @override
  String get chatAttachmentVideoPlay => '동영상 재생';

  @override
  String get chatAttachmentVideoPause => '동영상 일시 중지';

  @override
  String get chatAttachmentVideoProgress => '동영상 진행률';

  @override
  String get chatVideoPlaybackFailed => '이 동영상을 재생할 수 없습니다.';

  @override
  String get chatImageCouldNotLoad => '이 이미지를 불러올 수 없습니다.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      '이 채널을 볼 수 있는 이 역할의 사용자에게 알림을 보냅니다.';

  @override
  String get composerAutocompleteSuggestions => '추천';

  @override
  String get composerAutocompleteCommandsHeading => '명령어';

  @override
  String get composerAutocompleteChoicesHeading => '선택 항목';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => '선택적 인수';

  @override
  String get composerAutocompleteStickersHeading => '스티커';

  @override
  String get composerAutocompleteEmojisHeading => '이모티콘';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'GIF를 찾을 수 없습니다';

  @override
  String get composerCommandShrugDescription => '메시지에 ¯\\_(ツ)_/¯를 추가합니다.';

  @override
  String get composerCommandTableflipDescription => '메시지에 (╯°□°)╯︵ ┻━┻를 추가합니다.';

  @override
  String get composerCommandUnflipDescription => '메시지에 ┬─┬ ノ( ゜-゜ノ)를 추가합니다.';

  @override
  String get composerCommandMeDescription => '액션 메시지 보내기 (기울임꼴로 표시).';

  @override
  String get composerCommandSpoilerDescription =>
      '스포일러 메시지 보내기 (스포일러 태그로 감싸집니다).';

  @override
  String get composerCommandTtsDescription => '텍스트 음성 변환(TTS) 메시지를 보냅니다.';

  @override
  String get composerCommandNickDescription => '이 커뮤니티에서 내 닉네임 변경.';

  @override
  String get composerCommandKickDescription => '이 커뮤니티에서 멤버를 추방합니다.';

  @override
  String get composerCommandBanDescription => '이 커뮤니티에서 멤버를 차단합니다.';

  @override
  String get composerCommandMsgDescription => '사용자에게 DM 보내기.';

  @override
  String get composerCommandSavedDescription => '저장된 미디어 항목 보내기.';

  @override
  String get composerCommandStickerDescription => '스티커 보내기.';

  @override
  String get composerCommandGifDescription => 'GIF 검색 및 전송.';

  @override
  String get composerCommandMemberOption => '대상 멤버';

  @override
  String get composerCommandReasonOption => '사유 (선택 사항).';

  @override
  String get composerCommandMessageOption => '보낼 메시지';

  @override
  String get composerCommandQueryOption => '검색할 내용';

  @override
  String get composerCommandNicknameOption => '새로운 닉네임입니다. 비워두면 초기화됩니다.';

  @override
  String get composerCommandDeleteMessagesOption =>
      '멤버의 최근 메시지 기록 중 얼마나 삭제할지 결정합니다.';

  @override
  String get composerCommandDeleteMessagesNone => '삭제 안 함';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '이전 $count일';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '지난 24시간';

  @override
  String get composerCommandOptionRequired => '이 옵션은 필수입니다. 값을 입력해 주세요.';

  @override
  String get composerCommandClear => '명령어 지우기';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return '이 커뮤니티에서 닉네임을 **$previousNickname**에서 **$newNickname**(으)로 변경했습니다.';
  }

  @override
  String get composerCommandUnknownUser => '알 수 없는 사용자';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username**님에게 메시지를 보내지 못했습니다. DM이 비활성화되었거나 차단되었을 수 있습니다.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '$count개 더';
  }

  @override
  String get addGuildModalTitle => '커뮤니티 추가';

  @override
  String get addGuildModalLandingDescription =>
      '새로운 커뮤니티를 만들거나 기존 커뮤니티에 참여하세요.';

  @override
  String get addGuildCreateCommunity => '커뮤니티 만들기';

  @override
  String get addGuildJoinCommunity => '커뮤니티 참여하기';

  @override
  String get addGuildImportDiscordTemplate => 'Discord 템플릿 가져오기';

  @override
  String get addGuildJoinTitle => '커뮤니티 참여하기';

  @override
  String get addGuildJoinDescription => '커뮤니티에 참여하려면 초대 링크를 입력하세요.';

  @override
  String get addGuildInviteLinkLabel => '초대 링크';

  @override
  String get addGuildJoinSubmit => '커뮤니티 참여하기';

  @override
  String get addGuildInviteInvalid => '이 초대는 유효하지 않거나 만료되었습니다.';

  @override
  String get addGuildCreateTitle => '커뮤니티 만들기';

  @override
  String get addGuildCreateDescription => '친구들과 채팅할 커뮤니티를 만드세요.';

  @override
  String get addGuildCreateNameLabel => '커뮤니티 이름';

  @override
  String get addGuildCreateSubmit => '커뮤니티 만들기';

  @override
  String get addGuildCreateFailed => '커뮤니티를 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get addGuildCreateClaimTitle => '계정 등록하기';

  @override
  String get addGuildCreateClaimDescription => '커뮤니티를 만들려면 먼저 계정을 등록해야 합니다.';

  @override
  String get addGuildCreateVerifyTitle => '이메일 주소 인증';

  @override
  String get addGuildCreateVerifyDescription =>
      '커뮤니티를 만들려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      '새 커뮤니티를 만들 때 움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      '커뮤니티를 생성하면 다음 사항을 준수하고 지지하는 데 동의합니다. ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName 커뮤니티 가이드라인';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      '이 서버는 커뮤니티가 하나만 존재하므로 추가 커뮤니티를 만들 수 없습니다.';

  @override
  String get addGuildCreateChangeIcon => '아이콘 변경';

  @override
  String get addGuildCreateIconLabel => '커뮤니티 아이콘';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. 최대 10MB. 권장: 512×512px';

  @override
  String get addGuildImportDescription =>
      '새 커뮤니티에 구조를 가져오려면 Discord 템플릿 URL을 붙여넣으세요.';

  @override
  String get addGuildImportUrlLabel => '템플릿 URL';

  @override
  String get addGuildImportUrlInvalid => '유효한 Discord 템플릿 URL 또는 코드를 입력하세요.';

  @override
  String get addGuildImportFetchFailed =>
      '커뮤니티 템플릿을 가져오지 못했습니다. 템플릿이 존재하지 않거나 외부 서비스에 연결할 수 없습니다.';

  @override
  String get addGuildImportInvalidResponse => '이것은 유효한 템플릿 응답이 아닌 것 같습니다.';

  @override
  String get addGuildImportTemplateLabel => '템플릿';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '텍스트 $textChannelCount개, 음성 $voiceChannelCount개, 카테고리 $categoryCount개, 역할 $roleCount개';
  }

  @override
  String get addGuildImportRemoveIcon => '아이콘 삭제';

  @override
  String get addGuildImportTemplateInvalid => '커뮤니티 템플릿 데이터가 유효하지 않거나 잘못되었습니다.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => '모든 반응 삭제';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      '이 메시지의 모든 반응을 삭제하시겠습니까?';

  @override
  String get chatMessagePinConfirm => '고정';

  @override
  String get chatMessagePinConfirmDescription =>
      '모든 채널 멤버가 볼 수 있도록 이 메시지를 고정합니다.';

  @override
  String get chatMessageUnpinConfirmTitle => '메시지 고정 해제';

  @override
  String get chatMessageUnpinConfirmDescription => '이 핀을 과거로 돌려보낼까요?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username님이 이 채널에 $messageLink을(를) 고정했습니다. $allPinsLink을(를) 확인하세요.';
  }

  @override
  String get systemPinMessageMessageLink => '메시지';

  @override
  String get systemPinMessageAllPinsLink => '고정된 모든 메시지';

  @override
  String get channelPinsEmptyTitle => '고정된 메시지 없음';

  @override
  String get channelPinsEmptyDescription => '고정된 메시지가 여기에 표시됩니다.';

  @override
  String get channelDetailsFallbackTitle => '세부 정보';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return '그룹 DM · $count명의 멤버';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$name님과의 대화를 종료하시겠어요?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name님, 그룹 나가기?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => '채널 설정';

  @override
  String get channelDetailsGroupSettingsTitle => '그룹 설정';

  @override
  String get channelDetailsDmSettingsTitle => 'DM 설정';

  @override
  String get channelDetailsInvitePeople => '친구 초대';

  @override
  String get channelDetailsCopyLink => '링크 복사';

  @override
  String get channelMenuCopyChannelLink => '채널 링크 복사';

  @override
  String get channelMenuCopyRedirectLink => '리디렉션 링크 복사';

  @override
  String get channelDetailsAddFriendsToGroup => '그룹에 친구 추가';

  @override
  String get channelDetailsGroupInvites => '그룹 초대';

  @override
  String get channelDetailsEditChannel => '채널 편집';

  @override
  String get channelDetailsDeleteChannel => '채널 삭제';

  @override
  String get channelSettingsEditCategory => '카테고리 편집';

  @override
  String get channelSettingsTabOverview => '개요';

  @override
  String get channelSettingsTabPermissions => '권한';

  @override
  String get channelSettingsTabInvites => '초대';

  @override
  String get channelSettingsTabWebhooks => '웹훅';

  @override
  String get channelSettingsDeleteChannel => '채널 삭제';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '$channelName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '정말 $categoryName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get channelSettingsDeleteCategory => '카테고리 삭제';

  @override
  String get channelSettingsChannelUpdated => '채널 업데이트됨';

  @override
  String get channelSettingsChannelName => '채널 이름';

  @override
  String get channelSettingsCategoryName => '카테고리 이름';

  @override
  String get channelSettingsMyCategory => '내 카테고리';

  @override
  String get categoryExpandCategory => '카테고리 펼치기';

  @override
  String get categoryCollapseCategory => '카테고리 접기';

  @override
  String get categoryExpandAllCategories => '모든 카테고리 펼치기';

  @override
  String get categoryCollapseAllCategories => '모든 카테고리 접기';

  @override
  String get categoryMuteCategory => '카테고리 알림 끄기';

  @override
  String get categoryUnmuteCategory => '카테고리 알림 켜기';

  @override
  String get categoryCopyCategoryId => '카테고리 ID 복사';

  @override
  String get categoryIdCopied => '카테고리 ID 복사됨';

  @override
  String get channelSettingsChannelNamePlaceholder => '일반';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => '주제';

  @override
  String get channelSettingsTopicPlaceholder => '이 채널에 주제 추가';

  @override
  String get channelSettingsInsertEmoji => '이모티콘 삽입';

  @override
  String get channelSettingsTopicTooLongTitle => '채널 주제가 너무 깁니다.';

  @override
  String get channelSettingsTopicTooLongMessage => '주제를 줄여서 다시 시도해 주세요.';

  @override
  String get channelSettingsSlowmode => '슬로우 모드';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return '메시지 사이에 대기합니다. \"$bypassSlowmodePermissionLabel\" 권한이 있으면 이 제한을 우회할 수 있습니다.';
  }

  @override
  String get channelSettingsSlowmodeOff => '꺼짐';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours시간';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute분';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour시간';
  }

  @override
  String get channelSettingsVoiceQuality => '음성 품질';

  @override
  String get channelSettingsVoiceQualityDescription =>
      '더 높은 비트 전송률 = 더 나은 품질 및 더 높은 대역폭 사용량.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '${kilobits}kbps';
  }

  @override
  String get channelSettingsParticipantLimit => '참여 인원 제한';

  @override
  String get channelSettingsParticipantLimitDescription =>
      '한 번에 참여할 수 있는 최대 멤버 수입니다. 0은 무제한을 의미합니다.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '참가자 $count명',
      one: '참가자 1명',
      zero: '무제한',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => '연결 제한';

  @override
  String get channelSettingsConnectionLimitDescription =>
      '이 채널에서 한 명의 멤버가 유지할 수 있는 최대 활성 연결 수입니다.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 연결',
      one: '연결 1개',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => '음성 지역';

  @override
  String get channelSettingsVoiceRegionDescription =>
      '이 채널의 음성 리전을 선택하세요. 자동은 가장 가까운 리전을 사용합니다.';

  @override
  String get channelSettingsVoiceRegionAutomatic => '자동';

  @override
  String get channelSettingsVoiceRegionsLoadFailed => '음성 지역을 불러올 수 없습니다';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      '잠시 후에 다시 시도해 주세요.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return '이 채널에 대한 $scopeLevel 수준 설정을 재정의합니다. 미성년자 이용 불가 콘텐츠는 진입 전에 게이트 뒤에 표시됩니다.';
  }

  @override
  String get channelSettingsMatureContentInherit => '상속';

  @override
  String get channelSettingsMatureContentOn => '켜짐';

  @override
  String get channelSettingsMatureContentOff => '꺼짐';

  @override
  String get channelSettingsMatureContentOnDescription =>
      '이 채널을 성인용 콘텐츠로 표시합니다.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      '이 채널의 성인 콘텐츠를 제한하지 않고 허용합니다.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel에서 상속됨: 사용';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel에서 상속됨: 해제';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => '카테고리';

  @override
  String get channelSettingsMatureContentCommunityScope => '커뮤니티';

  @override
  String get channelSettingsContentWarningToggle => '이 채널에 콘텐츠 경고 표시';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      '이 채널에 입장하기 전에 동의 프롬프트를 표시합니다.';

  @override
  String get channelSettingsContentWarningText => '맞춤 경고 문구';

  @override
  String get channelSettingsContentWarningDefault => '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get channelSettingsUnknownRole => '알 수 없는 역할';

  @override
  String get channelSettingsUnknownUser => '알 수 없는 사용자';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => '접근 권한 재정의';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name에 대한 액세스 수정';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => '재정의로 돌아가기';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      '이 채널의 기본 접근 권한 설정';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      '이 역할에 대한 권한 재정의 설정';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      '이 멤버에 대한 권한 재정의 설정';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => '권한 검색…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated => '채널 접근 권한 업데이트됨';

  @override
  String get channelSettingsPermissionsTitle => '접근 제어';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      '이 채널은 상위 카테고리와 동기화됩니다. ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      '이 채널은 상위 카테고리와 동기화되지 않았습니다. ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => '카테고리와 동기화';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      '채널이 상위 카테고리와 동기화되었습니다';

  @override
  String get channelSettingsPermissionsAddOverride => '권한 재정의 추가';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers => '역할 또는 멤버 검색…';

  @override
  String get channelSettingsDeleteInvite => '초대 삭제';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      '초대를 삭제할까요? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get channelSettingsCopyInviteCode => '초대 코드 복사';

  @override
  String get channelSettingsCopyInviteUrl => '초대 URL 복사';

  @override
  String get channelSettingsWebhookCreated => '웹훅 생성됨';

  @override
  String get channelSettingsWebhookCreateFailed => '웹훅 생성 실패';

  @override
  String get channelSettingsCreateWebhook => '웹훅 만들기';

  @override
  String get channelSettingsInvitesDescription => '이 채널에 대한 초대 링크를 관리합니다.';

  @override
  String get channelSettingsInvitesCreate => '초대 만들기';

  @override
  String get channelSettingsInvitesEmpty => '초대 링크 없음';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      '이 채널에는 아직 초대 링크가 없습니다. 링크를 만들어 사람들을 이 채널로 초대해 보세요.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      '이 채널의 초대 링크를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get channelSettingsWebhooksDescription =>
      '이 채널에 메시지를 게시할 수 있는 수신 웹훅을 관리합니다.';

  @override
  String get channelSettingsWebhooksEmpty => '웹훅 없음';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      '이 채널에 설정된 웹훅이 없습니다. 외부 애플리케이션이 메시지를 보낼 수 있도록 웹훅을 만드세요.';

  @override
  String get channelSettingsWebhooksUnsupported => '이 채널은 웹훅을 지원하지 않습니다.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return '이 채널의 웹훅을 보거나 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => '웹훅을 불러오지 못했습니다';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      '이 채널의 웹훅을 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creator님이 $date에 생성함';
  }

  @override
  String get channelSettingsWebhooksAvatar => '아바타';

  @override
  String get channelSettingsWebhooksUploadImage => '이미지 업로드';

  @override
  String get channelSettingsWebhooksRemove => '제거';

  @override
  String get channelSettingsWebhooksName => '이름';

  @override
  String get channelSettingsWebhooksNamePlaceholder => '웹훅 이름';

  @override
  String get channelSettingsWebhooksChannel => '채널';

  @override
  String get channelSettingsWebhooksUrl => '웹훅 URL';

  @override
  String get channelSettingsWebhooksCopyUrl => '웹훅 URL 복사';

  @override
  String get channelSettingsWebhooksDelete => '웹훅 삭제';

  @override
  String get channelSettingsWebhooksDeleteFailed => '이 웹훅을 삭제할 수 없습니다';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      '이 웹훅을 삭제하시겠어요? 삭제하면 복구할 수 없습니다.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => '잠시 후에 다시 시도해 주세요.';

  @override
  String get channelMenuOpenChat => '채팅 열기';

  @override
  String get channelMenuDuplicateChannel => '채널 복제';

  @override
  String channelDuplicateHelper(String channelName) {
    return '새 채널은 $channelName의 권한을 그대로 사용합니다.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return '새 음성 채널은 $channelName의 권한, 사용자 수 제한, 비트레이트를 그대로 사용합니다.';
  }

  @override
  String get channelMenuMoveToCategory => '카테고리로 이동';

  @override
  String get channelMenuNoCategory => '카테고리 없음';

  @override
  String get channelMoveCategoryFullTitle => '카테고리가 가득 찼습니다';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return '이 카테고리에는 이미 최대 $maxChannelsPerCategory개의 채널이 있습니다.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState => '성인 콘텐츠 동의 상태 재설정';

  @override
  String get channelMenuDeleteMyMessagesTitle => '이 채널에서 내 메시지를 삭제할까요?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      '이 채널에서 회원님이 보낸 모든 메시지가 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => '내 메시지 삭제';

  @override
  String get channelMenuDeletedYourMessages => '메시지를 삭제했습니다.';

  @override
  String get channelMenuCouldNotDeleteYourMessages => '내 메시지를 삭제할 수 없습니다';

  @override
  String get channelDetailsSystemMessage => '시스템 메시지';

  @override
  String get channelDetailsTextChannel => '텍스트 채널';

  @override
  String get channelDetailsVoiceChannel => '음성 채널';

  @override
  String get channelDetailsCategory => '카테고리';

  @override
  String get channelDetailsLinkChannel => '채널 연결';

  @override
  String get channelDetailsGenericChannel => '채널';

  @override
  String get channelDetailsMutedConversation => '대화가 음소거되었습니다.';

  @override
  String get channelDetailsUnmutedConversation => '대화 소리가 켜졌어요';

  @override
  String get channelDetailsMutedChannel => '채널 음소거됨';

  @override
  String get channelDetailsUnmutedChannel => '채널의 음소거를 해제했습니다.';

  @override
  String get channelDetailsNotificationSettingsUpdated => '알림 설정이 업데이트되었습니다.';

  @override
  String get channelDetailsTabMembers => '멤버';

  @override
  String get channelDetailsTabPins => '고정 메시지';

  @override
  String get channelDetailsActionMute => '음소거';

  @override
  String get channelDetailsActionUnmute => '음소거 해제';

  @override
  String get channelDetailsActionSearch => '검색';

  @override
  String get channelDetailsActionMore => '더 보기';

  @override
  String get channelDetailsMembersEmptyTitle => '멤버가 없습니다';

  @override
  String get channelDetailsMembersEmptyBody => '멤버가 여기에 표시됩니다.';

  @override
  String get memberListPermissionDeniedTitle => '멤버를 볼 수 없습니다';

  @override
  String get memberListPermissionDeniedBody => '이 커뮤니티에서는 이 채널의 멤버를 볼 수 없습니다';

  @override
  String get memberListUnavailableTitle => '멤버 목록을 불러올 수 없습니다';

  @override
  String get memberListUnavailableBody => '현재 이 커뮤니티의 멤버 목록을 불러올 수 없습니다';

  @override
  String get channelDetailsPinsLoadFailedTitle => '핀을 불러올 수 없습니다';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"메시지 고정\" 권한이 있는 멤버는 모든 사람이 볼 수 있도록 메시지를 고정할 수 있습니다.';

  @override
  String get channelDetailsPinsDmEndHint =>
      '이 대화의 메시지를 고정하여 모든 사람이 볼 수 있도록 할 수 있습니다.';

  @override
  String get channelDetailsPinsEndReached => '더 이상 내용이 없습니다';

  @override
  String get channelHeaderPinnedMessages => '고정된 메시지';

  @override
  String get channelHeaderPinnedMessagesUnread => '읽지 않은 고정 메시지';

  @override
  String get channelHeaderMemberList => '멤버 목록';

  @override
  String get channelHeaderInbox => '받은 메시지함';

  @override
  String get channelHeaderNotificationSettingsMuted => '알림 설정, 음소거됨';

  @override
  String get channelHeaderOpenDetails => '채널 세부 정보 열기';

  @override
  String get channelDetailsSearchTitle => '검색';

  @override
  String get channelDetailsSearchHint => '메시지 검색';

  @override
  String get channelDetailsSearchFilterFrom => '보낸 사람';

  @override
  String get channelDetailsSearchFilterHas => '포함';

  @override
  String get channelDetailsSearchFilterIn => '채널 내';

  @override
  String get channelDetailsSearchFilterMentions => '멘션';

  @override
  String get channelDetailsSearchFilterMore => '더 보기';

  @override
  String get channelDetailsSearchMoreFiltersActive => '활성';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '채널 $count개';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count명의 사용자';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => '사용자';

  @override
  String get channelDetailsSearchAuthorTypeBot => '봇';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => '웹훅';

  @override
  String get channelDetailsSearchFilterByChannel => '채널로 필터링';

  @override
  String get channelDetailsSearchChannelsHint => '채널 검색';

  @override
  String get channelDetailsSearchChannelsEmpty => '채널을 찾을 수 없습니다';

  @override
  String get channelDetailsSearchMoreFiltersPinned => '고정됨';

  @override
  String get channelDetailsSearchPinnedTrue => '고정된 항목만';

  @override
  String get channelDetailsSearchPinnedFalse => '고정 제외';

  @override
  String get channelDetailsSearchClearFilter => '지우기';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => '작성자 유형';

  @override
  String get channelDetailsSearchMoreFiltersDate => '날짜';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => '날짜 모드';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => '날짜 선택';

  @override
  String get channelDetailsSearchMoreFiltersLink => '호스트 이름 링크';

  @override
  String get channelDetailsSearchMoreFiltersFileName => '파일명에 포함';

  @override
  String get channelDetailsSearchMoreFiltersFileType => '파일 확장자';

  @override
  String get channelDetailsSearchContentPoll => '투표';

  @override
  String get channelDetailsSearchContentPollDescription => '투표가 포함된 메시지';

  @override
  String get channelDetailsSearchContentForward => '전달';

  @override
  String get channelDetailsSearchContentForwardDescription => '전달된 메시지';

  @override
  String get channelDetailsSearchFilterSort => '정렬';

  @override
  String get channelHeaderSearchFiltersTitle => '검색 필터';

  @override
  String get channelHeaderSearchRecentTitle => '최근 검색';

  @override
  String get channelHeaderSearchUsersTitle => '사용자';

  @override
  String get channelHeaderSearchChannelsTitle => '채널';

  @override
  String get channelHeaderSearchValuesTitle => '값';

  @override
  String get channelHeaderSearchDatesTitle => '날짜';

  @override
  String get channelHeaderSearchDefaultBadge => '기본';

  @override
  String get channelHeaderSearchClearHistory => '지우기';

  @override
  String get channelSearchRemoveRecent => '최근 검색에서 삭제';

  @override
  String get channelSearchFiltersButton => '필터';

  @override
  String get channelSearchFilterMenuTitle => '결과 필터링';

  @override
  String get channelSearchFilterFromLabel => '특정 사용자가 보낸 메시지';

  @override
  String get channelSearchFilterMentionsLabel => '특정 사용자를 멘션한 메시지';

  @override
  String get channelSearchFilterHasLabel => '링크, 파일 또는 임베드 포함';

  @override
  String get channelSearchFilterInLabel => '특정 채널에서 보낸 메시지';

  @override
  String get channelSearchFilterDuringLabel => '특정 날짜에 보낸 메시지';

  @override
  String get channelSearchFilterBeforeLabel => '특정 날짜 이전에 보낸 메시지';

  @override
  String get channelSearchFilterAfterLabel => '특정 날짜 이후에 보낸 메시지';

  @override
  String get channelSearchFilterPinnedLabel => '고정 여부';

  @override
  String get channelSearchFilterAuthorTypeLabel => '작성자 유형별';

  @override
  String get channelSearchDateToday => '오늘';

  @override
  String get channelSearchDateYesterday => '어제';

  @override
  String get channelSearchTabMessages => '메시지';

  @override
  String get channelSearchTabImages => '이미지';

  @override
  String get channelSearchTabPins => '고정 메시지';

  @override
  String get channelSearchTabLinks => '링크';

  @override
  String get channelSearchTabFiles => '파일';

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
  String get channelHeaderSearchFilterDescFrom => '사용자';

  @override
  String get channelHeaderSearchFilterDescMentions => '사용자';

  @override
  String get channelHeaderSearchFilterDescHas =>
      '링크, 임베드, 이미지, 동영상, 소리, 파일, 스티커 등';

  @override
  String get channelHeaderSearchFilterDescBefore => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescOn => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescDuring => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescAfter => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescIn => '채널';

  @override
  String get channelHeaderSearchFilterDescPinned => '참 또는 거짓';

  @override
  String get channelHeaderSearchFilterDescAuthorType => '사용자, 봇 또는 웹훅';

  @override
  String get channelHeaderSearchFilterDescLinkFrom => '예: example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => '첨부 파일 이름의 일부';

  @override
  String get channelHeaderSearchFilterDescFileType => '파일 확장자(예: png)';

  @override
  String get channelHeaderSearchFilterDescSort => '시간 또는 관련성';

  @override
  String get channelHeaderSearchFilterDescOrder => '오름차순 또는 내림차순';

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
      other: '결과 $countString개',
      one: '결과 1개',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => '사용자로 필터링';

  @override
  String get channelDetailsSearchFilterByContent => '콘텐츠로 필터링';

  @override
  String get channelDetailsSearchSortBy => '정렬 기준';

  @override
  String get channelDetailsSearchIn => '검색 범위';

  @override
  String get channelDetailsSearchEmptyTitle => '이 대화 검색';

  @override
  String get channelDetailsSearchEmptyBody =>
      '메시지를 찾으려면 텍스트, 작성자 또는 콘텐츠 필터를 입력하세요.';

  @override
  String get channelDetailsSearchIndexingTitle => '메시지 색인 생성 중';

  @override
  String get channelDetailsSearchIndexingBody =>
      '잠시 후 검색이 이 범위를 색인하는 것을 완료하면 다시 시도하세요.';

  @override
  String get channelDetailsSearchNoResultsTitle => '결과 없음';

  @override
  String get channelDetailsSearchNoResultsBody => '다른 검색어 또는 필터를 사용해 보세요.';

  @override
  String get channelDetailsMembersOnline => '온라인';

  @override
  String get channelDetailsMembersOffline => '오프라인';

  @override
  String get channelDetailsMemberYou => '나';

  @override
  String get channelDetailsSearchUsersHint => '사용자 검색';

  @override
  String get channelDetailsSearchUsersTypeToSearch => '멤버를 검색하려면 입력하세요';

  @override
  String get channelDetailsSearchUsersEmpty => '사용자를 찾을 수 없습니다';

  @override
  String get channelDetailsSearchUsersNoAvailable => '사용 가능한 사용자 없음';

  @override
  String get channelDetailsDone => '완료';

  @override
  String get channelDetailsHasFilterPrompt => '다음 내용을 포함하는 메시지 표시:';

  @override
  String get channelDetailsRetry => '다시 시도';

  @override
  String get channelDetailsPinnedMessageTitle => '고정된 메시지';

  @override
  String get channelDetailsSearchResultTitle => '검색 결과';

  @override
  String get channelDetailsJumpToMessage => '메시지로 이동';

  @override
  String get channelDetailsUnpinMessage => '메시지 고정 해제';

  @override
  String get channelDetailsCopyMessageLink => '메시지 링크 복사';

  @override
  String get channelDetailsCopyMessageId => '메시지 ID 복사';

  @override
  String get channelDetailsMessageUnpinned => '메시지 고정 해제됨';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => '현재 커뮤니티';

  @override
  String get channelDetailsSearchScopeCurrentDm => '현재 DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => '모든 커뮤니티';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => '모든 DM만';

  @override
  String get channelDetailsSearchScopeAllDms => '모든 DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => '열려 있는 DM만';

  @override
  String get channelDetailsSearchScopeOpenDms => '열려 있는 DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities => '모든 DM 및 커뮤니티';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      '열려 있는 DM + 커뮤니티';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      '현재 커뮤니티에서만 검색';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription => '현재 DM에서만 검색';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      '현재 참여 중인 모든 커뮤니티에서';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      '지금까지 참여한 모든 DM에서만';

  @override
  String get channelDetailsSearchScopeAllDmsDescription => '지금까지 참여한 모든 DM에서';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      '열려 있는 모든 DM에서';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription => '현재 열려 있는 모든 DM에서';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      '지금까지 참여한 모든 DM과 현재 참여 중인 모든 커뮤니티';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      '열려 있는 모든 DM 및 참여 중인 모든 커뮤니티';

  @override
  String get channelDetailsSearchSortNewest => '최신순';

  @override
  String get channelDetailsSearchSortOldest => '오래된 순';

  @override
  String get channelDetailsSearchSortRelevance => '정확도순';

  @override
  String get channelDetailsSearchSortNewestDescription => '최신 메시지 먼저 표시';

  @override
  String get channelDetailsSearchSortOldestDescription => '오래된 메시지 먼저 표시';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      '가장 관련성 높은 메시지 먼저 표시';

  @override
  String get channelDetailsSearchContentImage => '이미지 업로드';

  @override
  String get channelDetailsSearchContentVideo => '동영상 업로드';

  @override
  String get channelDetailsSearchContentAudio => '오디오 업로드';

  @override
  String get channelDetailsSearchContentFile => '파일 업로드';

  @override
  String get channelDetailsSearchContentLink => '링크';

  @override
  String get channelDetailsSearchContentEmbed => '링크 미리보기 또는 임베드';

  @override
  String get channelDetailsSearchContentSticker => '스티커';

  @override
  String get channelDetailsSearchContentImageDescription => '업로드된 이미지 파일만';

  @override
  String get channelDetailsSearchContentVideoDescription => '업로드된 동영상 파일만';

  @override
  String get channelDetailsSearchContentAudioDescription => '업로드된 오디오 파일만';

  @override
  String get channelDetailsSearchContentFileDescription => '업로드된 모든 첨부 파일';

  @override
  String get channelDetailsSearchContentLinkDescription => '메시지 텍스트에 입력된 URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      '업로드 파일이 아닌 링크 미리보기 및 리치 임베드';

  @override
  String get channelDetailsSearchContentStickerDescription => '메시지에 스티커 첨부됨';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count가지 유형';
  }

  @override
  String get personalNotesTitle => '개인 노트';

  @override
  String get personalNotesSubtitle => '생각과 미리 알림을 위한 나만의 공간';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName에 오신 것을 환영합니다. 친구를 추가하여 그룹을 시작하세요.';
  }

  @override
  String get groupDmWelcomeEditGroup => '그룹 편집';

  @override
  String get groupDmWelcomeAddFriends => '그룹에 친구 추가';

  @override
  String get dmGroupInvites => '초대';

  @override
  String get groupDmEditTitle => '그룹 편집';

  @override
  String get groupDmGroupName => '그룹 이름';

  @override
  String get groupDmMyGroup => '내 그룹';

  @override
  String get groupDmGroupNameMaxLength => '그룹 이름은 100자를 초과할 수 없습니다';

  @override
  String get groupDmGroupIcon => '그룹 아이콘';

  @override
  String get groupDmUploadIcon => '아이콘 업로드';

  @override
  String get groupDmChangeIcon => '아이콘 변경';

  @override
  String get groupDmRemoveIcon => '아이콘 삭제';

  @override
  String get groupDmUpdated => '그룹이 업데이트되었습니다';

  @override
  String get groupDmUpdateFailed => '그룹을 업데이트할 수 없습니다. 다시 시도하세요.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      '움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => '움직이는 아이콘은 지원되지 않습니다';

  @override
  String get groupDmIconFileTooLargeTitle => '아이콘 파일이 너무 큽니다';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return '아이콘 파일이 너무 큽니다. $maxSize보다 작은 파일을 선택하세요.';
  }

  @override
  String get groupDmUnsupportedIconFormat => '지원되지 않는 아이콘 형식';

  @override
  String get groupDmUnsupportedIconFormatBody => '지원되지 않는 파일 유형입니다.';

  @override
  String get groupDmInvalidImage => '잘못된 이미지';

  @override
  String get groupDmInvalidImageBody => '이미지가 유효하지 않습니다. 다른 이미지를 시도해 보세요.';

  @override
  String get groupDmAddFriends => '추가';

  @override
  String get groupDmOrSendInvite => '또는 친구에게 초대 보내기:';

  @override
  String get groupDmGenerateInviteLink => '초대 링크 생성';

  @override
  String get groupDmCreateInvite => '만들기';

  @override
  String get groupDmInviteExpires24Hours => '초대 링크는 24시간 후에 만료됩니다';

  @override
  String get groupDmAddFriendFailed => '그룹에 친구를 추가할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get groupDmGroupFull => '이 그룹이 가득 찼습니다. 다른 사람을 추가하려면 먼저 누군가를 내보내세요.';

  @override
  String get groupDmRateLimited => '너무 빠릅니다. 잠시 기다렸다가 다시 시도해 주세요.';

  @override
  String get groupDmCreateInviteFailedBody => '초대 링크를 생성할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get guildNavbarCreateInviteFailed => '초대 링크를 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      '이 채널에서 초대장을 만들 권한이 없습니다.';

  @override
  String get guildNavbarCreateInviteMaxInvites => '이 커뮤니티는 초대 제한에 도달했습니다.';

  @override
  String get groupDmCopyInviteFailed => '초대 링크 복사 실패';

  @override
  String get groupDmInvitesOwnerOnly => '그룹 소유자만 초대를 관리할 수 있습니다.';

  @override
  String get groupDmNoInvitesCreated => '생성된 초대 없음';

  @override
  String get groupDmLoadingInvites => '초대 불러오는 중...';

  @override
  String get groupDmInvitesLoadFailed => '초대를 불러오지 못했습니다. 다시 시도해 주세요.';

  @override
  String get groupDmInvitesRevokeConfirm => '이 초대를 취소하시겠어요? 되돌릴 수 없어요.';

  @override
  String get groupDmInviteRevoked => '초대 취소됨';

  @override
  String get groupDmRemoveFromGroup => '그룹에서 내보내기';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName님을 그룹에서 내보낼까요?';
  }

  @override
  String get groupDmRemoveFromGroupAction => '제거';

  @override
  String get groupDmRemovedFromGroup => '그룹에서 내보냈습니다';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName님이 아직 그룹에 있습니다. 잠시 후 다시 시도해 주세요.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name님이 만들었으며, $time 후에 만료됩니다.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return '$channelName의 시작입니다.';
  }

  @override
  String get personalNotesComposerHint => '자신에게 메시지 보내기';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelName에 메시지 보내기';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientName님에게 메시지 보내기';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupName에 메시지 보내기';
  }

  @override
  String get groupDmComposerHint => '메시지 그룹';

  @override
  String get composerHint => '메시지';

  @override
  String get composerOpenExpressionPicker => '이모티콘 및 미디어 선택 열기';

  @override
  String get composerShowKeyboard => '키보드 보기';

  @override
  String get composerCloseAttachmentPanel => '첨부 파일 선택 창 닫기';

  @override
  String get composerSendMessage => '메시지 보내기';

  @override
  String get chatAttachmentPanelPhotos => '사진';

  @override
  String get chatAttachmentPanelFiles => '파일';

  @override
  String get chatAttachmentLibraryPermissionTitle => '사진 보관함 접근이 필요합니다';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      '최근 사진 및 동영상을 찾아 첨부하려면 사진 보관함 접근을 허용하세요.';

  @override
  String get chatAttachmentLibraryPermissionSettings => '설정 열기';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      '공유하도록 선택한 사진과 동영상만 여기에 표시됩니다.';

  @override
  String get chatAttachmentLibraryLimitedManage => '관리';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => '보내는 중';

  @override
  String get messageAccessibilityFailedSuffix => ', 전송 실패';

  @override
  String get messageAccessibilityAttachmentSummary => '첨부 파일';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count개의 첨부 파일';
  }

  @override
  String get messageAccessibilityImageSummary => '이미지';

  @override
  String get messageAccessibilityVideoSummary => '동영상';

  @override
  String get messageAccessibilityAudioSummary => '오디오 파일';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '스티커 $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return '파일 $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => '스포일러 첨부 파일';

  @override
  String get messageAccessibilityEmbedSummary => '임베드';

  @override
  String get messageAccessibilityEmptySummary => '메시지';

  @override
  String get personalNotesPrivateSpace => '나만의 공간';

  @override
  String get purgePersonalNotes => '개인 노트 비우기';

  @override
  String get purgePersonalNotesConfirmDescription =>
      '개인 메모의 모든 메시지와 첨부 파일이 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get purgePersonalNotesConfirmButton => '비우기';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '개인 메모에서 $count개의 메시지를 삭제했습니다';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => '개인 노트가 이미 비어 있습니다';

  @override
  String get purgePersonalNotesFailed => '개인 메모를 지울 수 없습니다';

  @override
  String get userSettingsGroupYourAccount => '계정';

  @override
  String get userSettingsGroupBilling => '결제';

  @override
  String get userSettingsGroupApplication => '앱';

  @override
  String get userSettingsGroupDeveloper => '개발자';

  @override
  String get userSettingsGroupStaffOnly => '직원 전용';

  @override
  String get userSettingsSearchPlaceholder => '설정 검색...';

  @override
  String get userSettingsSearchClear => '검색 지우기';

  @override
  String get userSettingsSearchNoResults => '설정 없음';

  @override
  String get userSettingsCopyLinkToSection => '섹션 링크 복사';

  @override
  String get userSettingsCopyLinkToPage => '페이지 링크 복사';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName 페이지';
  }

  @override
  String get userSettingsNavProfile => '프로필';

  @override
  String get userSettingsNavSecurityLogin => '보안 및 로그인';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => '선물';

  @override
  String get giftSettingsClaimAccountTitle => '계정 등록하기';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium 선물 코드를 사용하거나 관리하려면 계정을 등록하세요.';

  @override
  String get giftSettingsRedeemTitle => '선물 사용하기';

  @override
  String get giftSettingsRedeemDescription =>
      '계정에 Plutonium을 등록하려면 선물 코드를 입력하세요.';

  @override
  String get giftSettingsRedeemPlaceholder => '선물 코드 입력…';

  @override
  String get giftSettingsRedeemButton => '사용하기';

  @override
  String get giftSettingsRedeemSuccess =>
      '선물이 성공적으로 사용되었습니다. Plutonium을 즐겨보세요.';

  @override
  String get giftSettingsPurchasedTitle => '구매한 선물';

  @override
  String get giftSettingsPurchasedDescription =>
      '구매한 Plutonium 선물 코드의 관리. 특별한 사람에게 선물 URL을 공유하거나 직접 사용하세요!';

  @override
  String get giftSettingsEmptyTitle => '아직 선물이 없어요';

  @override
  String get giftSettingsEmptyDescription =>
      'Plutonium 탭에서 Plutonium 선물을 구매하여 친구들과 공유하세요.';

  @override
  String get giftSettingsGoToPlutonium => 'Plutonium으로 이동';

  @override
  String get giftSettingsLoadFailedTitle => '선물함을 불러오지 못했습니다';

  @override
  String get giftSettingsLoadFailedDescription => '나중에 다시 시도해 주세요.';

  @override
  String get giftSettingsTryAgain => '다시 시도';

  @override
  String get giftSettingsGiftUrl => '선물 URL';

  @override
  String get giftSettingsCopy => '복사';

  @override
  String get giftSettingsCopied => '복사됨';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$date에 구매함';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$date에 선물함';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$name(님이) 사용하셨습니다';
  }

  @override
  String get giftSettingsAlreadyRedeemed => '선물이 사용되었습니다';

  @override
  String get giftSettingsRedeemForYourself => '내 계정으로 사용';

  @override
  String get giftSettingsShareWithFriend => '친구에게 공유하기';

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
  String get premiumMonthly => '월간';

  @override
  String get premiumYearly => '연간';

  @override
  String get premiumBuyGift => '선물 구매';

  @override
  String get premiumScrollPrompt => 'Plutonium의 모든 혜택을 보려면 아래로 스크롤하세요.';

  @override
  String get premiumFreeVsPlutonium => '무료 vs Plutonium';

  @override
  String get premiumFreeColumn => '무료';

  @override
  String get premiumGiftBannerOne => '새 선물 코드가 기다리고 있어요!';

  @override
  String premiumGiftBannerMany(int count) {
    return '새 선물 코드가 $count개 있습니다!';
  }

  @override
  String get premiumViewGifts => '선물 보기';

  @override
  String get premiumReadyToUpgrade => '업그레이드할 준비가 되셨나요?';

  @override
  String get premiumReadyToBuyGift => '선물할 준비가 되셨나요?';

  @override
  String get premiumManageSubscription => '구독 관리';

  @override
  String get premiumRedeemGiftCode => '선물 코드 사용';

  @override
  String get premiumGiftBadge => '선물';

  @override
  String get premiumCancelSubscriptionTitle => '구독을 취소하시겠어요?';

  @override
  String get premiumCancelSubscriptionBody =>
      '다음 갱신일까지 혜택이 유지되며, 3일의 유예 기간 동안 재구독하여 구독 기록을 유지할 수 있습니다.';

  @override
  String get premiumCancelSubscriptionConfirm => '구독 취소';

  @override
  String get premiumPurchaseHistoryTitle => '구매 내역';

  @override
  String get premiumPurchaseHistoryDescription =>
      '최근 청구서입니다. 구독 결제 방법을 변경하려면, 결제 포털에서 추가하거나 선택한 후 기본으로 설정하세요.';

  @override
  String get premiumManagePaymentMethods => '결제 수단 관리';

  @override
  String get premiumSelfServeRefundButton => '최근 구매 환불';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '구매하면 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
      'terms': '구매하면 <terms>이용약관</terms>에 동의하는 것으로 간주됩니다.',
      'other': '구매하면 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '구매 시 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하셨습니다.',
      'terms': '구매 시 <terms>이용약관</terms>에 동의하셨습니다.',
      'other': '구매 시 <privacy>개인정보처리방침</privacy>에 동의하셨습니다.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>',
      'terms': '<terms>이용약관</terms>',
      'other': '<privacy>개인정보처리방침</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$date까지 활성';
  }

  @override
  String get premiumSubscriptionCanceling => '취소 예정';

  @override
  String premiumCancelsOn(String date) {
    return '$date에 취소됩니다. 그때까지 혜택은 유지됩니다.';
  }

  @override
  String get premiumReactivateSubscription => '재활성화';

  @override
  String premiumGiftedUntil(String date) {
    return '$date까지 선물로 제공됩니다. 자동 갱신되지 않습니다.';
  }

  @override
  String get premiumGiftGraceEnded =>
      '선물 받은 시간이 종료되었습니다. Plutonium을(를) 계속 사용하려면 구독하세요.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      '지금 결제됩니다. 선물 받은 기간은 유료 기간 이후에 추가되므로 남은 기간이 사라지지 않습니다.';

  @override
  String get premiumComparisonFeatureColumn => '기능';

  @override
  String get premiumDisclaimerRefund =>
      '결제 후 3일 이내, 30일마다 한 번씩 직접 환불할 수 있습니다. 구독을 환불하면 구독이 취소됩니다. EU/EEA 구매자는 콘텐츠에 즉시 액세스하기 위해 결제 시 14일 철회 권리를 포기합니다. 차지백 대신 앱 내 환불 버튼을 사용하세요. 차지백은 계정을 영구적으로 제한할 수 있습니다. Stripe가 결제를 안전하게 처리하며, Fluxer는 고객님의 전체 카드 번호를 볼 수 없습니다.';

  @override
  String get premiumTermsOfService => '이용약관';

  @override
  String get premiumPrivacyPolicy => '개인정보처리방침';

  @override
  String get premiumCheckoutStartFailedTitle => '결제를 시작할 수 없습니다';

  @override
  String get premiumCheckoutStartFailedBody =>
      '결제를 시작하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumPlanUnavailable => '이용할 수 없는 플랜입니다. 고객지원팀에 문의하세요.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      '이용할 수 없는 플랜입니다. 이 인스턴스의 관리자에게 문의하세요.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return '이 버전의 앱은 각 결제 금액의 $percent가 배포 비용으로 쓰이기 때문에 가격이 조금 더 높습니다.';
  }

  @override
  String get premiumCompletePaymentTitle => '결제 완료하기';

  @override
  String get premiumCompletePaymentBody =>
      '결제를 완료하기 위해 Stripe로 이동합니다. 완료 후 Fluxer로 돌아오세요.';

  @override
  String get premiumChoosePaymentMethodTitle => '결제 수단 선택';

  @override
  String get premiumPixPaymentPromptDescription =>
      '자동 Pix 결제로 브라질 은행에서 직접 정기 결제를 승인하세요. 또는 카드 사용을 선택하여 Stripe의 다음 화면에서 신용카드를 입력하세요.';

  @override
  String get premiumUsePix => 'Pix 사용';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'UPI로 결제하여 인도 은행에서 RBI 규정을 준수하는 전자 위임장을 설정하세요. 또는 카드 사용을 선택하여 Stripe의 다음 화면에서 신용카드를 입력하세요.';

  @override
  String get premiumUseUpi => 'UPI 사용';

  @override
  String get premiumUseCard => '카드 사용';

  @override
  String get premiumCustomerPortalOpenFailedTitle => '결제 포털을 열 수 없습니다';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      '결제 포털을 여는 중 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumAlreadyVisionaryTitle => '이미 Visionary이시네요';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary에는 이미 영구 이용 권한이 포함되어 있어 반복 구독이 필요하지 않습니다. 다른 사람에게 줄 선물은 계속 구매할 수 있습니다.';

  @override
  String get premiumExistingSubscriptionTitle => '이미 구독 중입니다';

  @override
  String get premiumExistingSubscriptionBody =>
      '이 계정에 기존 Fluxer Plutonium 구독이 있습니다. 결제 정보 업데이트 또는 갱신 상태 확인은 보안 결제 포털에서 관리하세요. 방금 결제하셨다면 1분 정도 기다렸다가 이 페이지를 다시 열어주세요.';

  @override
  String get premiumPurchasesDisabledTitle => '구매 불가';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return '이 계정에서는 구매가 비활성화되어 있습니다. 문제가 잘못된 것으로 보이면 $supportEmail으로 문의하세요.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      '이 계정에서는 구매가 비활성화되어 있습니다. 문제가 잘못된 것으로 보이면 이 인스턴스의 관리자에게 문의하세요.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium을 구매하려면 계정을 등록하세요.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium을 구매하려면 먼저 이메일을 인증해야 합니다.';

  @override
  String get premiumPerkCommunities => '커뮤니티';

  @override
  String get premiumPerkMessageCharacterLimit => '메시지 글자 수 제한';

  @override
  String get premiumPerkFileUploadSize => '파일 업로드 크기';

  @override
  String get premiumPerkUseAnimatedEmojis => '움직이는 이모티콘 사용';

  @override
  String get premiumPerkVideoQuality => '동영상 화질';

  @override
  String get premiumPerkAnimatedAvatarsBanners => '움직이는 아바타 및 프로필 배너';

  @override
  String get premiumPerkEarlyAccess => '새로운 기능 미리 이용하기';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '최대 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly 또는 $yearly';
  }

  @override
  String get storePlutoniumPriceOr => '또는';

  @override
  String get storePlutoniumManageHeading => '내 구독';

  @override
  String get storePlutoniumCompareProfile => '커뮤니티별 별도 프로필';

  @override
  String get storePlutoniumCompareBadge => '프로필의 구독자 배지';

  @override
  String get storePlutoniumCompareBackgrounds => '저장할 수 있는 화상 통화 배경';

  @override
  String get storePlutoniumCompareCommunities => '가입할 수 있는 커뮤니티';

  @override
  String get storePlutoniumCompareCharacters => '단일 메시지당 글자 수';

  @override
  String get storePlutoniumCompareUpload => '업로드할 수 있는 가장 큰 파일';

  @override
  String get storePlutoniumCompareAnimatedEmoji => '메시지에서 애니메이션 이모티콘 사용';

  @override
  String get storePlutoniumCompareCustomEmoji => '어떤 커뮤니티에서든 맞춤 이모티콘 및 스티커 사용';

  @override
  String get storePlutoniumCompareAvatar => '애니메이션 아바타 및 프로필 배너';

  @override
  String get storePlutoniumCompareThemes => '앱의 맞춤 테마';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Visionary에 대해 자세히 알아보기.';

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
  String get storePlutoniumHighlightEmoji => '모든 채팅에서 사용자 지정 이모티콘 및 스티커';

  @override
  String get storePlutoniumHighlightProfile => '애니메이션 프로필, 배지, 맞춤 4자리 숫자';

  @override
  String get storePlutoniumHighlightCommunityProfile => '커뮤니티별 별도 프로필';

  @override
  String get storePlutoniumHighlightsMore => '그 외 더 많은 혜택';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      '취소할 때까지 Google Play를 통해 자동 갱신됩니다.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      '취소할 때까지 App Store를 통해 자동 갱신됩니다.';

  @override
  String get storePlutoniumAppleEula => 'Apple 표준 이용 약관(EULA)';

  @override
  String get storePlutoniumRestorePurchases => '구매 복원';

  @override
  String get storePlutoniumRestoreDone => 'Plutonium 구독이 복원되었습니다.';

  @override
  String get storePlutoniumRestoreNothing =>
      '이 Apple Account에는 복원할 Plutonium 구독이 없습니다.';

  @override
  String get storePlutoniumRestoreFailed => '구매를 복원하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get storePlutoniumAlreadySubscribed => '이미 Fluxer Plutonium을 구독 중입니다.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      '이 기기의 Apple Account는 이미 다른 Fluxer 계정의 Plutonium 요금을 결제하고 있습니다.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium이 추가되지 않았습니다';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store에서 구매를 확인했지만 이 계정에 Plutonium을 추가하지 못했습니다. \"구매 복원\"을 탭하여 다시 시도하고, 그래도 안 되면 지원팀에 문의하세요.';

  @override
  String get storePlutoniumWaiting =>
      '구매가 완료되었습니다. Plutonium이 활성화되면 여기에 표시됩니다.';

  @override
  String get storePlutoniumApprovalPending =>
      '구매 승인을 기다리고 있습니다. 승인되면 계정에 Plutonium이 추가됩니다.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium 요금제를 불러오지 못했습니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get storePlutoniumRetry => '다시 시도';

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
      'Visionary에는 영구 액세스가 포함되어 있으므로 정기 구독은 필요하지 않습니다.';

  @override
  String get userSettingsNavPrivacyDashboard => '개인정보 대시보드';

  @override
  String get userSettingsNavAuthorizedApps => '승인된 앱';

  @override
  String get userSettingsNavBlockedUsers => '차단된 사용자';

  @override
  String get userSettingsNavLinkedDevices => '연결된 기기';

  @override
  String get userSettingsNavConnections => '연결';

  @override
  String get userSettingsNavLookAndFeel => '모양 및 느낌';

  @override
  String get userSettingsNavAccessibility => '접근성';

  @override
  String get userSettingsNavChat => '채팅';

  @override
  String get userSettingsNavAudioAndVideo => '오디오 및 비디오';

  @override
  String get userSettingsNavShortcuts => '단축키';

  @override
  String get audioAndVideoAudioSectionTitle => '오디오';

  @override
  String get audioAndVideoAudioSectionDescription => '마이크, 스피커 및 음성 처리를 설정하세요.';

  @override
  String get audioAndVideoVideoSectionTitle => '비디오';

  @override
  String get audioAndVideoVideoSectionDescription => '카메라 및 화면 공유 품질을 설정하세요.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => '통화 중 동작';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      '음성 및 영상 통화 중 확인 프롬프트를 제어합니다.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => '입력 장치';

  @override
  String get audioAndVideoOutputDeviceLabel => '출력 장치';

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
  String get audioAndVideoDefaultDeviceLabel => '기본';

  @override
  String get audioAndVideoUseSpeakerLabel => '스피커 사용';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      '사용 안 함으로 설정하면 오디오가 수화기 또는 연결된 헤드폰을 통해 재생됩니다.';

  @override
  String get audioAndVideoInputVolumeLabel => '입력 볼륨';

  @override
  String get audioAndVideoOutputVolumeLabel => '출력 볼륨';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => '음성 처리';

  @override
  String get audioAndVideoFocusedVoiceLabel => '음성 포커스';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      '권장. 마이크 소리를 다듬어 말소리를 선명하게 만듭니다.';

  @override
  String get audioAndVideoDirectInputLabel => '원본 입력';

  @override
  String get audioAndVideoDirectInputDescription =>
      '오디오를 그대로 보냅니다. 외부 오디오 소프트웨어를 사용하는 경우에 가장 적합합니다.';

  @override
  String get audioAndVideoCustomProfileLabel => '사용자 지정';

  @override
  String get audioAndVideoCustomProfileDescription =>
      '노이즈 억제, 에코 제거, 게인 등 각 설정을 직접 조정하세요.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => '노이즈 억제';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => '없음';

  @override
  String get audioAndVideoEchoCancellationLabel => '에코 제거';

  @override
  String get audioAndVideoAutomaticGainControlLabel => '자동 게인 제어';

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
  String get audioAndVideoMicTestSectionTitle => '마이크 테스트';

  @override
  String get audioAndVideoMicTestStartLabel => '마이크 테스트 시작';

  @override
  String get audioAndVideoMicTestStopLabel => '마이크 테스트 중지';

  @override
  String get audioAndVideoCameraLabel => '카메라';

  @override
  String get audioAndVideoMirrorCameraLabel => '카메라 좌우 반전';

  @override
  String get audioAndVideoCameraQualitySectionTitle => '카메라 화질';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => '화면 공유 품질';

  @override
  String get audioAndVideoFrameRateSectionTitle => '프레임 속도';

  @override
  String get audioAndVideoFrameRate15Label => '초당 15프레임';

  @override
  String get audioAndVideoFrameRate30Label => '초당 30프레임';

  @override
  String get audioAndVideoFrameRate60Label => '초당 60 프레임';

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
  String get audioAndVideoSkipHideOwnCameraConfirmLabel => '카메라를 숨길 때 다시 묻지 않기';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      '내 화면 공유 숨길 때 묻지 않기';

  @override
  String get userSettingsNavNotifications => '알림';

  @override
  String get notificationsGeneralSectionTitle => '일반';

  @override
  String get notificationsEnableNotificationsLabel => '알림 켜기';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return '메시지가 오면 알림을 받습니다. 기기 설정에서 $productName 알림을 허용해야 할 수도 있습니다. 채널/커뮤니티별로 설정하려면 커뮤니티 메뉴에서 알림 설정을 여세요.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel => '데스크톱 알림 켜기';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'OS 알림 센터를 사용합니다. 채널/커뮤니티별 설정은 커뮤니티 아이콘을 마우스 오른쪽 버튼으로 클릭하여 알림 설정을 여세요.';

  @override
  String get notificationsPushInactiveTimeoutLabel => '푸시 알림 비활성 대기 시간';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName은 사용자가 컴퓨터를 사용하는 중에는 모바일 기기로 푸시 알림을 보내지 않습니다. 데스크톱에서 얼마나 오래 비활성 상태여야 푸시 알림을 받을지 선택하세요.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute분';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => '멘션 환경설정';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel => '답장 멘션 환경설정';

  @override
  String get notificationsMentionNoPreferenceName => '설정 안 함';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => '@멘션 받기 선호';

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
  String get notificationsMentionPreferNoMentionName => '@멘션 안 받기 선호';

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
  String get notificationsTtsSectionTitle => '텍스트 음성 변환 알림';

  @override
  String get notificationsTtsEnableCommandLabel => '/tts 음성 재생 활성화';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts가 내 메시지를 소리 내어 읽도록 허용합니다. 이 설정을 비활성화하면 해당 명령은 일반 텍스트로 유지됩니다.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => '재생 속도 조정 ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => '접근성';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => '메시지 자동 읽어주기';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/tts 명령어로 보냈는지 여부와 관계없이 수신된 콘텐츠를 음성으로 변환합니다.';

  @override
  String get notificationsTtsModeAllChannelsName => '모든 채널';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      '어떤 채널이 열려 있든 모든 수신 메시지를 소리 내어 읽습니다.';

  @override
  String get notificationsTtsModeCurrentChannelName => '현재 채널만';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      '현재 보고 있는 채널만 읽어줍니다. 채널을 이동해도 계속 읽어줍니다.';

  @override
  String get notificationsTtsModeNeverName => '자동으로 안 함';

  @override
  String get notificationsTtsModeNeverDescription =>
      '누군가 /tts를 직접 실행하지 않는 한 무음으로 유지됩니다.';

  @override
  String get notificationsTtsModeAriaLabel => '모든 메시지 소리 내어 읽기';

  @override
  String get notificationsSoundsSectionTitle => '소리';

  @override
  String get notificationsMasterVolumeLabel => '마스터 볼륨';

  @override
  String get notificationsMasterVolumeDescription =>
      '모든 효과음의 볼륨을 설정합니다. 개별 효과음 설정은 이 설정을 무시합니다.';

  @override
  String get notificationsResetToDefaultVolume => '기본 볼륨으로 재설정';

  @override
  String get notificationsDisableAllSoundsLabel => '모든 알림 소리 끄기';

  @override
  String get notificationsDisableAllSoundsDescription => '기존 알림음 설정은 유지됩니다.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => '효과음 더 보기';

  @override
  String get notificationsShowFewerSoundEffects => '효과음 적게 보기';

  @override
  String get notificationsPreviewSound => '사운드 미리 듣기';

  @override
  String get notificationsPerSoundVolumeTitle => '사운드별 볼륨';

  @override
  String get notificationsPerSoundVolumeDescription =>
      '개별 사운드에 대한 맞춤 볼륨을 설정합니다. 재정의되지 않은 사운드는 마스터 볼륨을 따릅니다.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return '활성 사용자 지정 사운드 볼륨 재정의: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return '마스터 설정 따름 • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label을(를) 마스터 볼륨으로 재설정';
  }

  @override
  String get notificationsResetAllOverrides => '모든 재정의 재설정';

  @override
  String notificationsMuteSound(String label) {
    return '$label 음소거';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label 음소거 해제';
  }

  @override
  String get notificationsSoundMessage => '커뮤니티 메시지 알림';

  @override
  String get notificationsSoundDirectMessage => 'DM 알림';

  @override
  String get notificationsSoundSameChannelMessage => '현재 채널 메시지 알림';

  @override
  String get notificationsSoundMute => '음성 음소거';

  @override
  String get notificationsSoundUnmute => '음성 음소거 해제';

  @override
  String get notificationsSoundDeaf => '음성 소리 끄기';

  @override
  String get notificationsSoundUndeaf => '음성 소리 켜기';

  @override
  String get notificationsSoundUserJoin => '사용자 채널 참여';

  @override
  String get notificationsSoundUserLeave => '사용자 채널 떠남';

  @override
  String get notificationsSoundUserMove => '채널 이동됨';

  @override
  String get notificationsSoundViewerJoin => '스트림에 시청자 참여';

  @override
  String get notificationsSoundViewerLeave => '스트림에서 시청자 나감';

  @override
  String get notificationsSoundVoiceDisconnect => '음성 연결 끊김';

  @override
  String get notificationsSoundIncomingRing => '수신 전화';

  @override
  String get notificationsSoundCameraOn => '카메라 켜기';

  @override
  String get notificationsSoundCameraOff => '카메라 끄기';

  @override
  String get notificationsSoundScreenShareStart => '화면 공유 시작';

  @override
  String get notificationsSoundScreenShareStop => '화면 공유 중지';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      '푸시 알림 시간 제한을 업데이트할 수 없습니다. 다시 시도하세요.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      '멘션 설정을 업데이트하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get notificationsPermissionDeniedTitle => '알림 차단됨';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      '알림을 켤 수 없습니다. 계속하려면 알림 권한을 허용해 주세요.';

  @override
  String get notificationsPushDeliveryProviderLabel => '푸시 제공자';

  @override
  String get notificationsPushDeliveryDistributorLabel => '배포자';

  @override
  String get notificationsPushDeliveryDistributorNone => '선택되지 않음';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => '배포자 선택';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      '푸시 배포자 변경';

  @override
  String get notificationsPushDeliveryGatewayLabel => '게이트웨이';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer 푸시 릴레이';

  @override
  String get notificationsPushDeliveryRelayInUse => '사용 중';

  @override
  String get notificationsPushDeliveryRelayOff => '꺼짐';

  @override
  String get notificationsPushDeliveryRelayNotUsed => '사용 안 함';

  @override
  String get notificationsPushRelaySectionTitle => '푸시 알림 릴레이';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider은(는) 자사 서비스를 통해서만 푸시 알림을 전달하므로 이 기기의 푸시는 Fluxer 릴레이를 거칩니다.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Fluxer 푸시 릴레이 사용';

  @override
  String get notificationsPushRelayConsentDescription =>
      '이 설정을 끄면 이 기기의 푸시 등록이 삭제되어 푸시 알림을 더 이상 받지 않습니다.';

  @override
  String get pushRelayConsentTitle => '푸시 알림 릴레이';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider은(는) 자사 서비스를 통해서만 푸시 알림을 전달하므로 이 기기의 푸시는 Fluxer 릴레이를 거칩니다.';
  }

  @override
  String get pushRelayConsentNoticePrefix => '이 기기에서 푸시 알림을 켜려면 ';

  @override
  String get pushRelayConsentNoticeLink => '푸시 릴레이 개인정보 고지';

  @override
  String get pushRelayConsentNoticeSuffix => '에 동의하세요. 기기당 한 번만 동의하면 됩니다.';

  @override
  String get pushRelayConsentAgree => '동의하고 계속';

  @override
  String get pushRelayConsentDecline => '나중에';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => '언어 및 시간';

  @override
  String get languageAndTimeLanguageSectionTitle => '인터페이스 언어';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      '앱 전체에서 사용할 언어를 선택하세요';

  @override
  String get languageAndTimeTimeFormatSectionTitle => '시간 형식';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      '앱 전반에 걸쳐 시간이 표시되는 방식을 선택하세요';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => '시간 형식 선택';

  @override
  String get languageAndTimeTimeFormatAuto => '자동';

  @override
  String get languageAndTimeTimeFormat12Hour => '12시간제';

  @override
  String get languageAndTimeTimeFormat24Hour => '24시간제';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return '앱 언어 시간 형식: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return '시스템 시간 형식: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat => '시간 형식에 시스템 로캘 사용';

  @override
  String get languageAndTimeTimeFormatSyncFailed => '시간 형식을 업데이트하지 못했습니다.';

  @override
  String get userSettingsNavDefaultApps => '기본 앱';

  @override
  String get defaultAppsWebBrowserSectionTitle => '웹 브라우저';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      '링크를 탭할 때 열리는 브라우저를 선택하세요.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      '앱이 설치된 사이트의 경우, 해당 앱에서 링크가 먼저 열립니다.';

  @override
  String get defaultAppsWebBrowserInApp => '인앱 브라우저';

  @override
  String get defaultAppsWebBrowserExternal => '외부 브라우저';

  @override
  String get userSettingsNavAppIcon => '앱 아이콘';

  @override
  String get appIconSectionTitle => '앱 아이콘';

  @override
  String get appIconSectionDescription => '홈 화면에 표시될 아이콘을 선택하세요.';

  @override
  String get appIconSectionDescriptionAndroid =>
      '홈 화면에 표시할 아이콘을 선택하세요. 아이콘을 변경하면 앱이 다시 시작됩니다.';

  @override
  String get appIconAndroidChangeTitle => '앱 아이콘을 변경할까요?';

  @override
  String get appIconAndroidChangeDescription =>
      '새 홈 화면 아이콘을 적용하기 위해 Fluxer가 다시 시작됩니다.';

  @override
  String get appIconAndroidChangeConfirm => '아이콘 변경';

  @override
  String get appIconOptionDefault => '기본';

  @override
  String get appIconOptionStarfield => '별무리';

  @override
  String get appIconOptionSweden => '스웨덴';

  @override
  String get appIconOptionGreyscale => '흑백';

  @override
  String get appIconOptionRainbow => '무지개';

  @override
  String get appIconOptionWaves => '물결';

  @override
  String get appIconOptionChromaticAberration => '색수차';

  @override
  String get appIconOptionDefaultBrutalist => '브루탈리스트';

  @override
  String get appIconOptionGreyscaleBrutalist => '흑백 브루탈리스트';

  @override
  String get appIconUnsupported => '이 기기에서는 앱 아이콘을 변경할 수 없습니다.';

  @override
  String get userSettingsNavAdvanced => '고급';

  @override
  String get advancedPerformanceReportingTitle => '성능 보고';

  @override
  String get advancedCrashReportingSectionDescription =>
      '충돌 및 성능 데이터를 공유하여 Fluxer가 이 앱의 버그를 고칠 수 있도록 도와주세요. 기본적으로 꺼져 있습니다.';

  @override
  String get advancedPerformanceReportingLabel => '충돌 및 성능 보고서 보내기';

  @override
  String get advancedCrashReportingDescription =>
      '다른 인스턴스에 로그인되어 있더라도 보고서는 Fluxer의 오류 추적 시스템으로 전송됩니다. 보고서는 이 설치의 임의 ID에 연결되며, 계정 ID, 인스턴스 이름, 메시지 내용은 포함되지 않습니다.';

  @override
  String get observabilityReportingConsentTitle => '충돌 문제 해결에 도움 주기';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer가 예기치 않게 종료되었습니다. 충돌 보고서를 보내 주시면 문제를 더 빨리 찾아 해결하는 데 도움이 됩니다.';

  @override
  String get observabilityReportingConsentBody =>
      '보고서에는 충돌 로그, 오류, 성능 데이터, 네트워크 요청 시간, 문제가 발생하기까지의 화면과 탭 기록이 포함되며, 이 설치에 대한 임의 ID와 연결됩니다. 메시지 내용은 절대 포함되지 않으며, 보고서는 Fluxer 자체 오류 추적기로만 전송됩니다. 언제든지 이 기능을 끌 수 있습니다.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return '나중에 켜려면 설정 → 고급 → $reportingToggle(으)로 이동하세요.';
  }

  @override
  String get observabilityReportingConsentAgree => '충돌 보고서 보내기';

  @override
  String get observabilityReportingConsentDecline => '다시 묻지 않기';

  @override
  String get observabilityReportingConsentNotNow => '나중에';

  @override
  String get advancedSettingsConfigure => '구성';

  @override
  String get advancedSettingsCategoryPrivacy => '개인정보 보호';

  @override
  String get advancedSettingsCategoryAppearance => '모양 및 느낌';

  @override
  String get advancedSettingsCategoryAccessibility => '접근성';

  @override
  String get advancedSettingsCategoryChat => '채팅';

  @override
  String get advancedSettingsCategoryMedia => '미디어';

  @override
  String get advancedSettingsCategoryVoice => '음성';

  @override
  String get advancedSettingsCategoryDeveloper => '개발자';

  @override
  String get advancedSettingEnableTextSelectionLabel => '텍스트 선택 활성화';

  @override
  String get advancedSettingEnableTextSelectionDescription => '앱 내 텍스트 선택 허용';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel => '비디오 탐색 미리보기 사용';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      '비디오 스크러빙 중 썸네일 또는 실시간 프레임';

  @override
  String get advancedSettingHapticFeedbackLabel => '햅틱 피드백';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      '탭 및 동작에 대한 진동 피드백입니다. 기기 간에 동기화되지 않습니다.';

  @override
  String get advancedSettingShowNekoLabel => '네코 표시';

  @override
  String get advancedSettingShowNekoDescription => '커서를 따라다니는 네코 고양이';

  @override
  String get advancedSettingShowNekoDescriptionTouch => '채팅 입력창에 네코 표시';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel => '스플래시 줌 애니메이션';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      '스플래시 화면을 나갈 때 로고를 축소합니다';

  @override
  String get advancedSettingSplashQuotesLabel => '시작 화면 문구';

  @override
  String get advancedSettingSplashQuotesDescription =>
      '시작 화면에 임의의 문구를 표시합니다. 기기 간에 동기화되지 않습니다.';

  @override
  String get advancedSettingKeyboardHintsLabel => '키보드 힌트';

  @override
  String get advancedSettingKeyboardHintsDescription => '툴팁에 키보드 단축키 힌트 표시';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel => '음성 채널 참여 방식';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      '커뮤니티 음성 채널 참여 시 확인 또는 더블 클릭';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      '음성 채널 참가 시 두 번 클릭 필요';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel => '음성 채널 참여 전 확인';

  @override
  String get advancedSettingAutoSendGifsLabel => '선택 시 GIF 자동 전송';

  @override
  String get advancedSettingAutoSendGifsDescription => 'GIF 선택기에서 확인 없이 자동 전송';

  @override
  String get advancedSettingMediaButtonsLabel => '미디어 버튼';

  @override
  String get advancedSettingMediaButtonsDescription =>
      '미디어 첨부 파일 및 임베드에 표시되는 버튼과 표시기를 사용자 지정합니다';

  @override
  String get advancedSettingPreuploadAttachmentsLabel => '첨부 파일을 보내기 전에 업로드하세요';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      '메시지 입력란에 첨부 파일이 추가되는 즉시 업로드를 시작합니다';

  @override
  String get advancedSettingStripTrackingLabel => 'URL에서 추적 매개변수 제거';

  @override
  String get advancedSettingStripTrackingDescription =>
      '보내는 메시지의 URL에서 추적 매개변수를 자동으로 제거';

  @override
  String get advancedSettingTrustAllLinksLabel => '모든 외부 링크 신뢰하기';

  @override
  String get advancedSettingSearchEnginesLabel => '검색 엔진';

  @override
  String get advancedSettingSearchEnginesDescription =>
      '선택한 텍스트에서 사용되는 검색 엔진을 구성합니다';

  @override
  String get advancedSettingTranslatorsLabel => '번역 서비스';

  @override
  String get advancedSettingTranslatorsDescription =>
      '선택한 텍스트에서 사용되는 번역 제공업체 구성';

  @override
  String get advancedSettingReverseImageSearchLabel => '역방향 이미지 검색';

  @override
  String get advancedSettingReverseImageSearchDescription => '역방향 이미지 검색 제공자';

  @override
  String get advancedSettingMessageActionBarLabel => '메시지 작업 표시줄';

  @override
  String get advancedSettingMessageActionBarDescription =>
      '메시지 위에 마우스를 올렸을 때 나타나는 작업 표시줄을 사용자 지정합니다';

  @override
  String get advancedSettingExpressionAutocompleteLabel => '표현 자동 완성';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      '메시지 입력란에 콜론(:)을 입력할 때 표시할 항목 선택';

  @override
  String get advancedSettingInputButtonsLabel => '메시지 입력 버튼';

  @override
  String get advancedSettingInputButtonsDescription => '메시지 입력란에 표시할 버튼 선택';

  @override
  String get advancedSettingScrollToBottomOnSendLabel => '메시지 전송 시 맨 아래로 스크롤';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      '메시지를 보낸 후 채팅이 어떻게 이동할지 선택하세요';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel => '\"모두 읽음\" 확인 건너뛰기';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      '받은 메시지함의 읽지 않은 모든 채널을 확인 요청 없이 즉시 읽음으로 표시';

  @override
  String get advancedSettingHideMutedChannelsLabel => '음소거된 채널 기본 숨기기';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      '음소거한 채널을 커뮤니티 사이드바에서 숨기기';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF 표시기 보기';

  @override
  String get advancedSettingShowAttachmentExpiryLabel => '첨부파일 만료 표시';

  @override
  String get advancedSettingShowMediaDeleteLabel => '삭제 버튼 표시';

  @override
  String get advancedSettingShowMediaDownloadLabel => '다운로드 버튼 표시';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel => '임베드 숨기기 버튼 표시';

  @override
  String get advancedSettingShowMessageActionBarLabel => '메시지 작업 표시줄 표시';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => '더보기 버튼만 표시';

  @override
  String get advancedSettingShowQuickReactionsLabel => '빠른 반응 표시';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Shift 키로 확장 사용';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      '표현 자동 완성에 기본 이모티콘 표시';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      '표현 자동 완성에 맞춤 이모티콘 표시';

  @override
  String get advancedSettingShowStickersAutocompleteLabel => '표현 자동 완성에 스티커 표시';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF 버튼 표시';

  @override
  String get advancedSettingShowStickersButtonLabel => '스티커 버튼 표시';

  @override
  String get advancedSettingShowEmojiButtonLabel => '이모티콘 버튼 표시';

  @override
  String get advancedSettingShowSendButtonLabel => '전송 버튼 표시';

  @override
  String get advancedSettingNewDeviceAlertsLabel => '새 기기 알림 표시';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      '새 오디오 장치가 연결되면 알림 표시';

  @override
  String get advancedSettingConnectionVolumeControlsLabel => '연결 볼륨 컨트롤';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      '음성 메뉴에서 기기별 참여자 볼륨 슬라이더 표시';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel => '화면 공유 미리보기 동작';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      '미리보기, 팝아웃, 스트림 썸네일 동작';

  @override
  String get advancedSettingScreenShareCodecLabel => '화면 공유 코덱';

  @override
  String get advancedSettingScreenShareCodecDescription => '화면 공유용 비디오 코덱';

  @override
  String get advancedSettingScreenShareCodecAuto => '자동 (권장)';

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
      '백그라운드에서 화면 공유 미리보기 일시 중지';

  @override
  String get advancedSettingHideStreamPreviewLabel => '내 스트림 미리보기 썸네일 숨기기';

  @override
  String get advancedSettingDeveloperModeLabel => '개발자 모드 활성화';

  @override
  String get advancedSettingDeveloperModeDescription => '개발자 모드 활성화';

  @override
  String get advancedSettingDefaultSearchEngineLabel => '기본 검색 엔진';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      '선택한 텍스트를 검색할 때 기본으로 사용할 검색 엔진을 선택하세요.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => '내장 검색 엔진';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      '내장 검색 엔진을 켜거나 끌 수 있습니다. 켜짐으로 설정된 엔진은 텍스트 선택 시 메시지 상황별 메뉴에 표시됩니다.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => '맞춤 검색 엔진';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return '사용자 지정 URL 패턴으로 검색 엔진을 추가하세요. 검색 텍스트의 자리 표시자로 \'$query\'를 사용하세요.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => '검색 엔진 추가';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      '아래에서 검색 엔진을 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => '검색 엔진 삭제';

  @override
  String get advancedSettingDefaultTranslatorLabel => '기본 번역기';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      '선택한 텍스트를 번역할 때 기본으로 사용할 번역기를 선택하세요.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => '내장 번역기';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      '내장 번역기를 켜거나 끌 수 있습니다. 번역기를 켜면 텍스트 선택 시 메시지 상황별 메뉴에 표시됩니다.';

  @override
  String get advancedSettingCustomTranslatorsLabel => '맞춤 번역기';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return '사용자 지정 URL 패턴으로 나만의 번역기를 추가하세요. 번역할 텍스트의 자리 표시자로 \'$query\'를 사용하세요.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => '번역기 추가';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      '아래에서 번역기를 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveTranslatorLabel => '번역기 삭제';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel => '기본 이미지 역검색';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      '이미지 검색 시 기본으로 사용할 역방향 이미지 검색 서비스를 선택하세요.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel => '내장된 이미지 역검색';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      '내장 이미지 역검색 제공업체를 켜거나 끌 수 있습니다. 켜진 제공업체는 이미지 옵션에 표시됩니다.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel => '맞춤 이미지 역검색';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return '사용자 지정 URL 패턴으로 나만의 이미지 검색 제공업체를 추가하세요. 이미지 URL의 자리 표시자로 \'$url\'을(를) 사용하세요.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel => '역방향 이미지 검색 추가';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engine(으)로 검색';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engine(으)로 번역';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      '아래에서 역방향 이미지 검색 제공자를 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel => '이미지 역검색 삭제';

  @override
  String get advancedSettingAddSearchEngineTitle => '검색 엔진 추가';

  @override
  String get advancedSettingEditSearchEngineTitle => '검색 엔진 편집';

  @override
  String get advancedSettingAddTranslatorTitle => '번역 서비스 추가';

  @override
  String get advancedSettingEditTranslatorTitle => '번역 서비스 편집';

  @override
  String get advancedSettingAddReverseImageSearchTitle => '역방향 이미지 검색 엔진 추가';

  @override
  String get advancedSettingEditReverseImageSearchTitle => '역방향 이미지 검색 엔진 편집';

  @override
  String get advancedSettingSearchProviderNameLabel => '이름';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL 패턴';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder => '내 검색 엔진';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder => '내 번역기';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder => '내 이미지 역검색';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '검색 텍스트를 삽입할 위치에 \'$query\'를 사용하세요.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '\'$query\'를 입력하여 검색하세요.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return '이미지 URL을 삽입할 위치에 \'$url\'을(를) 사용하세요.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => '이름을 입력해 주세요.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URL 패턴은 필수입니다.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL 패턴에는 \'$query\'가 포함되어야 합니다.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL 패턴에는 \'$url\'이(가) 포함되어야 합니다.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL 패턴은 유효한 URL이어야 합니다.';

  @override
  String get advancedSettingAddSearchProviderAction => '추가';

  @override
  String get advancedSettingEditSearchProviderAction => '편집';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => '제거';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName을(를) 삭제하시겠어요?';
  }

  @override
  String get userSettingsNavApplications => '앱';

  @override
  String get userSettingsNavAppLogs => '앱 로그';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy => 'Fluxer 앱 개인정보처리방침';

  @override
  String get userSettingsTitle => '설정';

  @override
  String get userSettingsCopyAppInfo => '앱 정보 복사';

  @override
  String get userSettingsNavDeveloperTools => '개발자 도구';

  @override
  String get userSettingsNavLimitsConfig => '제한 구성';

  @override
  String get userSettingsNavFeatureFlags => '기능 플래그';

  @override
  String get userSettingsNavHelp => '도움말 및 지원';

  @override
  String get userSettingsNavWhatsNew => '새로운 기능';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labs 가입하기';

  @override
  String get userSettingsGiveFeedback => '피드백 보내기';

  @override
  String get userSettingsNavAppLicenses => '앱 라이선스';

  @override
  String get userSettingsAppLicensesDescription =>
      '이 앱에서 사용되는 오픈소스 소프트웨어입니다. 이 앱은 Flutter로 구축되었습니다.';

  @override
  String get userSettingsAppLicensesLoadError => '앱 라이선스를 불러올 수 없습니다.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '라이선스 $count개',
      one: '라이선스 1개',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => '로그아웃';

  @override
  String get userSettingsLogOutConfirmTitle => '로그아웃하시겠어요?';

  @override
  String get userSettingsLogOutConfirmDescription => '언제든지 다시 로그인할 수 있습니다.';

  @override
  String get quickSwitcherTabSearch => '검색';

  @override
  String get quickSwitcherTabFriends => '친구';

  @override
  String get quickSwitcherSearchPlaceholder => '채널, 사람 또는 커뮤니티 검색';

  @override
  String get quickSwitcherSearchFriends => '친구 검색';

  @override
  String get quickSwitcherNoMatchesFound => '일치하는 항목 없음';

  @override
  String get quickSwitcherEmptyHint =>
      '다른 이름을 사용하거나 @ / # / ! / * 접두사를 사용하여 결과를 필터링해 보세요.';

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
  String get quickSwitcherSectionPeople => '사람';

  @override
  String get quickSwitcherSectionTextChannels => '텍스트 채널';

  @override
  String get quickSwitcherSectionVoiceChannels => '음성 채널';

  @override
  String get quickSwitcherSectionCommunities => '커뮤니티';

  @override
  String get quickSwitcherHomeLabel => '홈';

  @override
  String get quickSwitcherDirectMessagesLabel => 'DM';

  @override
  String get quickSwitcherUserSettingsLabel => '사용자 설정';

  @override
  String get quickSwitcherNotificationsLabel => '알림';

  @override
  String get quickSwitcherBookmarksLabel => '북마크';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => '북마크 삭제';

  @override
  String get savedMessagesAddedToast => '북마크에 추가됨';

  @override
  String get savedMessagesRemovedToast => '북마크에서 삭제됨';

  @override
  String get quickSwitcherMentionsLabel => '멘션';

  @override
  String get quickSwitcherFriendsEmptyTitle => '아직 친구가 없습니다';

  @override
  String get quickSwitcherFriendsEmptyHint => '친구를 추가하여 시작해 보세요.';

  @override
  String get quickSwitcherFriendsNoMatchTitle => '검색 결과와 일치하는 친구가 없습니다';

  @override
  String get quickSwitcherFriendsNoMatchHint => '다른 이름을 시도해 보세요.';

  @override
  String get uiClose => '닫기';

  @override
  String get chatJumpToBottom => '아래로 이동';

  @override
  String get chatUnreadDividerNew => '새 메시지';

  @override
  String get uiConfirm => '확인';

  @override
  String get uiUnderstood => '확인';

  @override
  String get uiLoading => '로드 중';

  @override
  String get uiSearch => '검색';

  @override
  String get uiStartCall => '통화 시작';

  @override
  String get uiStartVideoCall => '영상 통화 시작';

  @override
  String get uiPlay => '재생';

  @override
  String get uiPause => '일시 정지';

  @override
  String get uiDownload => '다운로드';

  @override
  String get uiMoreActions => '더 보기';

  @override
  String get uiUnsavedChanges => '저장되지 않은 변경사항';

  @override
  String get uiReset => '초기화';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => '색상 선택기 열기';

  @override
  String get uiSelectPlaceholder => '선택';

  @override
  String get uiSearchPlaceholder => '검색';

  @override
  String get uiNoOptionsFound => '옵션 없음';

  @override
  String get uiDismissNotification => '알림 닫기';

  @override
  String get uiColorPickerTitle => '색상 선택';

  @override
  String get mentionConfirmTitle => '모두에게 멘션하시겠어요?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count명의 멤버에게 알림이 전송됩니다. 계속하시겠어요?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count명의 온라인 멤버에게 알림이 전송됩니다. 계속하시겠어요?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return '이 작업은 $roleName 역할을 가진 $count명의 멤버에게 알림을 보냅니다. 계속하시겠어요?';
  }

  @override
  String get mentionConfirmButton => '멘션하기';

  @override
  String get composerEmojiUnavailable => '이 이모지는 사용할 수 없습니다.';

  @override
  String get instanceUrlLabel => '인스턴스 URL';

  @override
  String get instanceUrlPlaceholder => '인스턴스 URL 입력 (예: fluxer.com)';

  @override
  String get instanceUrlHelper =>
      '공식 인스턴스에는 fluxer.com을 사용하거나 자체 호스팅 인스턴스의 정확한 URL을 사용하세요.';

  @override
  String get resetToDefaultInstance => 'Fluxer로 재설정';

  @override
  String get instanceConnect => '연결';

  @override
  String get instanceConnecting => '연결 중…';

  @override
  String get instanceConnectFailed => '인스턴스에 연결하지 못했습니다';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain에 연결할 수 없습니다. 다시 시도해 주세요.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      '이 인스턴스의 구성을 읽을 수 없습니다. 주소를 확인하고 다시 시도해 주세요.';

  @override
  String instanceOutdatedForClient(String domain) {
    return '이 인스턴스는 이 앱을 지원하기에는 버전이 오래되었습니다. $domain 운영자에게 Fluxer 업데이트를 요청하세요.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain은(는) 이 앱보다 최신 버전의 Fluxer를 실행 중입니다. 앱을 업데이트한 후 다시 시도해 주세요.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain은(는) 보안 연결(https)을 사용하지 않습니다. Fluxer는 로컬 네트워크에 있는 인스턴스에만 http로 연결합니다.';
  }

  @override
  String get instanceCompatibilityTitle => '이 인스턴스를 사용할 수 없습니다';

  @override
  String get instanceCompatibilityRetry => '다시 시도';

  @override
  String get instanceCompatibilityUpdateApp => '앱 업데이트';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      '상태 페이지에서 업데이트 소식을 확인하세요.';

  @override
  String get instanceCompatibilityStatusPageLink => '상태 페이지';

  @override
  String get recentInstances => '최근 인스턴스';

  @override
  String removeRecentInstance(String domain) {
    return '$domain을(를) 최근 인스턴스에서 삭제';
  }

  @override
  String get instanceSheetTitle => '인스턴스에 연결';

  @override
  String get changeInstance => '변경';

  @override
  String get instanceConnectionRequired => '로그인하려면 인스턴스에 연결하세요';

  @override
  String get guildNavbarDirectMessages => 'DM';

  @override
  String get guildNavbarExploreDiscoverableCommunities => '커뮤니티 둘러보기';

  @override
  String get discoveryExplore => '둘러보기';

  @override
  String get discoveryExplorePublicCommunities => '공개 커뮤니티 탐색';

  @override
  String get discoveryListingSubheading =>
      '커뮤니티를 여기에 등록하고 싶으신가요? 커뮤니티 설정 > 둘러보기에서 요구 사항을 충족하는 경우 신청하세요.';

  @override
  String get discoverySearchCommunities => '커뮤니티 검색';

  @override
  String get discoveryFilterByLanguage => '언어별 필터';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => '모든 언어';

  @override
  String get discoveryAllCategories => '전체';

  @override
  String get discoveryCategoryGaming => '게임';

  @override
  String get discoveryCategoryMusic => '음악';

  @override
  String get discoveryCategoryEntertainment => '엔터테인먼트';

  @override
  String get discoveryCategoryEducation => '교육';

  @override
  String get discoveryCategoryScienceAndTechnology => '과학 및 기술';

  @override
  String get discoveryCategoryContentCreator => '콘텐츠 크리에이터';

  @override
  String get discoveryCategoryAnimeAndManga => '애니메이션 및 만화';

  @override
  String get discoveryCategoryMoviesAndTv => '영화 및 TV';

  @override
  String get discoveryCategoryOther => '기타';

  @override
  String get discoveryNoCommunitiesMatch => '일치하는 커뮤니티가 없습니다.';

  @override
  String get discoveryJoinCommunity => '커뮤니티 참여하기';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => '가입됨';

  @override
  String discoveryOnlineCount(String count) {
    return '$count명 온라인';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $countString명',
      one: '멤버 1명',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => '설명 없음.';

  @override
  String get discoveryCommunities => '커뮤니티';

  @override
  String get discoveryJoinErrorGenericTitle => '이 커뮤니티에 참여할 수 없습니다';

  @override
  String get discoveryJoinErrorGenericMessage => '문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get discoveryJoinErrorFullTitle => '이 커뮤니티는 가득 찼습니다';

  @override
  String get discoveryJoinErrorFullMessage =>
      '이 커뮤니티는 멤버 수 한도에 도달하여 지금은 참여할 수 없습니다.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => '커뮤니티 제한에 도달했습니다';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      '최대 커뮤니티 수에 도달했습니다. 커뮤니티를 하나 나간 후 다시 시도해 주세요.';

  @override
  String get discoveryJoinErrorBannedTitle => '이 커뮤니티에 참여할 수 없습니다';

  @override
  String get discoveryJoinErrorBannedMessage => '이 커뮤니티에서 차단되었습니다.';

  @override
  String get discoveryJoinErrorNotAvailableTitle => '이 커뮤니티는 더 이상 이용할 수 없습니다';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      '둘러보기에서 빠졌거나 새로운 참여를 받지 않을 수 있습니다. 페이지를 새로고침하면 다시 표시되지 않습니다.';

  @override
  String get discoveryJoinErrorRateLimitTitle => '너무 빠르시네요';

  @override
  String get discoveryJoinErrorRateLimitMessage => '잠시 기다린 후 다시 시도해 주세요.';

  @override
  String get guildNavbarAddCommunity => '커뮤니티 추가';

  @override
  String get guildNavbarHelp => '도움말';

  @override
  String get scrollIndicatorNew => '신규';

  @override
  String get scrollIndicatorNewMessages => '새 메시지';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName 접기';
  }

  @override
  String get guildNavbarGuildSelected => '선택됨';

  @override
  String get guildNavbarGuildUnread => '읽지 않음';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 멘션',
      one: '멘션 1개',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => '알림 꺼짐';

  @override
  String get authShowPassword => '비밀번호 표시';

  @override
  String get authHidePassword => '비밀번호 숨기기';

  @override
  String get authCheckStillWorking => '계속 작업 중입니다…';

  @override
  String get authVerificationFailed => '인증을 완료할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get chatLoadingMessages => '메시지 불러오는 중';

  @override
  String get friendsMessageFriend => '메시지';

  @override
  String get friendsFriendActions => '친구 작업';

  @override
  String get friendsAcceptRequest => '친구 요청 수락';

  @override
  String get friendsDeclineRequest => '친구 요청 거절';

  @override
  String get friendsCancelRequest => '친구 요청 취소';

  @override
  String get friendsOpenInbox => '받은 메시지함';

  @override
  String get friendsPageTitle => '내 친구';

  @override
  String get friendsActiveNowTitle => '활동 중';

  @override
  String get friendsActiveNowEmptyTitle => '지금은 조용하네요...';

  @override
  String get friendsActiveNowEmptyBody => '친구가 음성 채널에서 활동하면 여기에 표시됩니다.';

  @override
  String get friendsTabOnline => '온라인';

  @override
  String get friendsTabAll => '전체';

  @override
  String get friendsTabPending => '대기 중';

  @override
  String get friendsTabBlocked => '차단됨';

  @override
  String get friendsSearchOnline => '온라인 친구 검색';

  @override
  String get friendsSearchAll => '친구 검색';

  @override
  String get friendsSearchPending => '대기 중인 요청 검색';

  @override
  String get friendsSearchBlocked => '차단된 사용자 검색';

  @override
  String get friendsEmptySearchTitle => '검색 결과와 일치하는 친구가 없습니다';

  @override
  String get friendsEmptySearchBody => '다른 이름을 시도하거나 철자를 확인해 주세요.';

  @override
  String get friendsEmptyOnlineTitle => '온라인 상태인 친구가 없습니다';

  @override
  String get friendsEmptyOnlineBody => '온라인 상태가 되면 여기에 표시됩니다.';

  @override
  String get friendsEmptyAllTitle => '아직 친구가 없습니다';

  @override
  String get friendsEmptyAllBody => '새로운 친구를 더 많이 만나보세요.';

  @override
  String get friendsEmptyPendingTitle => '대기 중인 요청이 없어요';

  @override
  String get friendsEmptyPendingBody => '대기 중인 친구 요청이 여기에 표시됩니다.';

  @override
  String get friendsEmptyBlockedBody => '차단한 사람이 없습니다.';

  @override
  String get friendsOutgoingStatus => '보낸 친구 요청';

  @override
  String get friendsBlockedStatus => '차단됨';

  @override
  String get profileRemoveFriend => '친구 삭제';

  @override
  String get profileUnblockUser => '차단 해제';

  @override
  String get profileAcceptFriendRequest => '친구 요청 수락';

  @override
  String get profileCancelFriendRequest => '친구 요청 취소';

  @override
  String get profileSendFriendRequest => '친구 추가';

  @override
  String get accountOverflowMenu => '계정 옵션';

  @override
  String get navHome => '홈';

  @override
  String get navNotifications => '알림';

  @override
  String get navYou => '나';

  @override
  String get guildFolderSettingsTitle => '폴더 설정';

  @override
  String get guildFolderNameLabel => '폴더 이름';

  @override
  String get guildFolderColorLabel => '폴더 색상';

  @override
  String get guildFolderShowIconWhenCollapsed => '접었을 때 아이콘 표시';

  @override
  String get guildFolderIconLabel => '폴더 아이콘';

  @override
  String get guildFolderDelete => '폴더 삭제';

  @override
  String get guildFolderIconFolder => '폴더';

  @override
  String get guildFolderIconStar => '별';

  @override
  String get guildFolderIconHeart => '하트';

  @override
  String get guildFolderIconBookmark => '북마크';

  @override
  String get guildFolderIconGameController => '게임 컨트롤러';

  @override
  String get guildFolderIconShield => '방패';

  @override
  String get guildFolderIconMusicNote => '음표';

  @override
  String get guildFolderMarkAsRead => '폴더를 모두 읽음으로 표시';

  @override
  String get guildBulkMuteCommunities => '커뮤니티 알림 끄기';

  @override
  String get guildBulkUnmuteCommunities => '커뮤니티 알림 켜기';

  @override
  String get guildBulkCommunityNotificationSettings => '커뮤니티 알림 설정';

  @override
  String get guildBulkCommunityPrivacySettings => '커뮤니티 개인정보 설정';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone 및 @here 허용';

  @override
  String get guildBulkAllowRoleMentions => '역할 멘션 허용';

  @override
  String get guildBulkEnableMobilePush => '모바일 푸시 알림 켜기';

  @override
  String get guildBulkDisableMobilePush => '모바일 푸시 알림 끄기';

  @override
  String get guildBulkAllowDirectMessages => 'DM 허용';

  @override
  String get guildBulkBlockDirectMessages => 'DM 차단';

  @override
  String get guildBulkAllowBotDirectMessages => '봇 DM 허용';

  @override
  String get guildBulkBlockBotDirectMessages => '봇 DM 차단';

  @override
  String get guildNavbarGroupDm => '그룹 DM';

  @override
  String get guildNavbarCreateChannel => '채널 만들기';

  @override
  String get guildNavbarChannelType => '채널 유형';

  @override
  String get guildNavbarTextChannel => '텍스트 채널';

  @override
  String get guildNavbarTextChannelDescription => '메시지, 이미지, GIF, 이모지 보내기';

  @override
  String get guildNavbarVoiceChannel => '음성 채널';

  @override
  String get guildNavbarVoiceChannelDescription => '음성, 영상, 화면 공유로 함께 대화하기';

  @override
  String get guildNavbarLinkChannel => '링크 채널';

  @override
  String get guildNavbarLinkChannelDescription => '외부 웹사이트 또는 리소스에 빠르게 액세스';

  @override
  String get guildNavbarNameLabel => '이름';

  @override
  String get guildNavbarNewChannelHint => '새-채널';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => '채널 유형 선택';

  @override
  String get guildNavbarPrivateChannel => '비공개 채널';

  @override
  String get guildNavbarPrivateChannelDescription =>
      '선택한 멤버와 역할만 이 채널을 볼 수 있습니다.';

  @override
  String get guildNavbarAddMembersOrRoles => '멤버 또는 역할 추가';

  @override
  String get guildNavbarAddMembersOrRolesHint => '멤버 또는 역할 검색';

  @override
  String get guildNavbarCreateCategory => '카테고리 만들기';

  @override
  String get guildNavbarNewCategoryHint => '새 카테고리';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityName에 친구 초대';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return '초대받은 사용자는 #$channelName으로 이동합니다';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => '친구 검색';

  @override
  String get guildNavbarNoFriendsYet => '아직 친구가 없습니다';

  @override
  String get guildNavbarNoResults => '결과 없음';

  @override
  String get guildNavbarInviteLinkPrompt => '또는 친구에게 초대 링크 보내기:';

  @override
  String get guildNavbarInviteLink => '초대 링크';

  @override
  String get guildNavbarCopy => '복사';

  @override
  String get guildNavbarCopied => '복사됨!';

  @override
  String get guildNavbarInviteExpiresSevenDays => '초대 링크는 7일 후에 만료됩니다.';

  @override
  String get guildNavbarInviteNeverExpires => '이 초대 링크는 만료되지 않습니다.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return '초대 링크가 $duration 후에 만료됩니다.';
  }

  @override
  String get guildNavbarEditInviteLink => '초대 링크 편집';

  @override
  String get guildNavbarInviteLinkSettings => '초대 링크 설정';

  @override
  String get guildNavbarExpireAfter => '다음 기간 후 만료';

  @override
  String get guildNavbarMaxUses => '최대 사용 횟수';

  @override
  String get guildNavbarGrantTemporaryMembership => '임시 멤버십 부여';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      '역할이 할당되지 않은 경우 멤버가 오프라인이 되면 제거됩니다';

  @override
  String get guildNavbarCreateNewLink => '새 링크 만들기';

  @override
  String get guildNavbarSent => '보냄';

  @override
  String get guildNavbarInvite => '초대';

  @override
  String get guildNavbarLeaveCommunityTitle => '커뮤니티 나가기';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      '이 커뮤니티를 나가시겠습니까? 더 이상 메시지를 볼 수 없습니다.';

  @override
  String get guildNavbarLeaveCommunityConfirm => '커뮤니티 나가기';

  @override
  String get guildNavbarDeleteMyMessagesTitle => '이 커뮤니티에서 내 메시지를 삭제할까요?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      '모든 채널에 걸쳐 여기에 보낸 모든 메시지를 영구적으로 삭제합니다. 실행 취소할 수 없습니다.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => '내 메시지 삭제';

  @override
  String get guildNavbarDeletedYourMessages => '메시지를 삭제했습니다';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => '내 메시지를 삭제할 수 없습니다';

  @override
  String get guildNavbarRemoveOverride => '재정의 삭제';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDate까지 음소거됨';
  }

  @override
  String get channelMutedHint => '음소거됨';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return '$productName 직원만 액세스할 수 있습니다';
  }

  @override
  String get guildNavbarInvitesPaused => '이 커뮤니티에서는 현재 초대가 일시 중지되었습니다';

  @override
  String get guildNavbarInvitesPausedRaid => '레이드가 의심되어 초대가 일시 중지되었습니다';

  @override
  String get guildNavbarDurationNever => '안 함';

  @override
  String get guildNavbarDuration30Minutes => '30분';

  @override
  String get guildNavbarDuration1Hour => '1시간';

  @override
  String get guildNavbarDuration6Hours => '6시간';

  @override
  String get guildNavbarDuration12Hours => '12시간';

  @override
  String get guildNavbarDuration1Day => '1일';

  @override
  String get guildNavbarDuration7Days => '7일';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count초';
  }

  @override
  String get guildNavbarNever => '안 함';

  @override
  String get guildNavbarNoLimit => '제한 없음';

  @override
  String get guildNavbarOneUse => '1회 사용';

  @override
  String guildNavbarUses(int count) {
    return '$count회 사용';
  }

  @override
  String get guildMenuMarkAsRead => '읽음으로 표시';

  @override
  String get guildMenuInviteMembers => '멤버 초대';

  @override
  String get guildMenuCommunitySettings => '커뮤니티 설정';

  @override
  String get guildMenuEditCommunityProfile => '커뮤니티 프로필 편집';

  @override
  String get guildMenuUnmuteCommunity => '커뮤니티 알림 켜기';

  @override
  String get guildMenuMuteCommunity => '커뮤니티 알림 끄기';

  @override
  String get guildMenuHideMutedChannels => '음소거된 채널 숨기기';

  @override
  String get guildMenuDebugCommunity => '커뮤니티 디버그';

  @override
  String get guildMenuCopyCommunityId => '커뮤니티 ID 복사';

  @override
  String get guildMenuReportCommunity => '커뮤니티 신고';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTime까지';
  }

  @override
  String get guildMenuSettingsGeneral => '일반';

  @override
  String get guildMenuSettingsRoles => '역할 및 권한';

  @override
  String get guildMenuSettingsEmoji => '이모티콘';

  @override
  String get guildMenuSettingsStickers => '스티커';

  @override
  String get guildMenuSettingsSafetyModeration => '안전 및 관리';

  @override
  String get guildMenuSettingsActivityLog => '활동 로그';

  @override
  String get guildMenuSettingsWebhooks => '웹훅';

  @override
  String get guildMenuSettingsDiscovery => '둘러보기';

  @override
  String get guildMenuSettingsMembers => '멤버';

  @override
  String get guildMenuSettingsInviteLinks => '초대';

  @override
  String get guildMenuSettingsBans => '차단된 사용자';

  @override
  String get guildMenuSettingsChannels => '채널';

  @override
  String get guildSettingsNoPermission => '이 설정 탭을 볼 권한이 없습니다.';

  @override
  String get guildSettingsOverviewIconTitle => '아이콘';

  @override
  String get guildSettingsOverviewBannerTitle => '배너';

  @override
  String get guildSettingsOverviewNameTitle => '이름';

  @override
  String get guildSettingsOverviewNameHint => '내 멋진 커뮤니티';

  @override
  String get guildSettingsCreateRole => '역할 만들기';

  @override
  String get guildSettingsRolesListTitle => '역할';

  @override
  String get guildSettingsRolesNewRole => '새로운 역할';

  @override
  String get guildSettingsRolesDeleteRole => '역할 삭제';

  @override
  String get guildSettingsRolesBackToRoles => '역할로 돌아가기';

  @override
  String get guildSettingsBackToSettings => '설정으로 돌아가기';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" 수정';
  }

  @override
  String get guildSettingsRolesEditSubtitle => '역할 설정 및 권한 구성';

  @override
  String get guildSettingsRolesDisplaySection => '표시';

  @override
  String get guildSettingsRolesRoleName => '역할 이름';

  @override
  String get guildSettingsRolesRoleColor => '역할 색상';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      '색상(hex, rgb(), hsl() 또는 이름)을 입력하거나 선택 도구를 사용하세요.';

  @override
  String get guildSettingsRolesShowSeparately => '이 역할을 따로 표시';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      '이 역할을 가진 멤버를 멤버 목록에 별도 섹션으로 표시합니다.';

  @override
  String get guildSettingsRolesAllowMentions => '이 역할에 대한 멘션 허용';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return '\"$permission\" 권한이 있는 멤버는 이 설정을 무시하고 항상 역할을 멘션할 수 있습니다.';
  }

  @override
  String get guildSettingsRolesRoleIcon => '역할 아이콘';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      '이미지를 업로드하거나 이모티콘을 선택하세요. 멤버 이름 옆에는 아이콘이 있는 역할 중 가장 높은 역할의 아이콘이 표시됩니다.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. 최소 $minimumSize, 최대 $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility => '역할 아이콘 업로드';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return '현재 역할 아이콘, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      '현재 역할 아이콘, 업로드한 이미지';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => '이모티콘 선택';

  @override
  String get guildSettingsRolesRoleIconUploadImage => '이미지 업로드';

  @override
  String get guildSettingsRolesRoleIconRemove => '아이콘 삭제';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      '움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return '지원되지 않는 파일 형식입니다. 지원되는 형식은 $formats입니다.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      '이 이미지를 불러올 수 없습니다. 다른 이미지를 사용해 보세요.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage => '메시지가 표시되는 방식입니다';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return '역할 아이콘, $roleName';
  }

  @override
  String get roleIconCropTitle => '역할 아이콘 자르기';

  @override
  String get roleIconCropSave => '아이콘 저장';

  @override
  String get roleIconCropSkip => '자르기 건너뛰기';

  @override
  String get roleIconCropFailed => '아이콘 자르기에 실패했습니다. 다시 시도해 주세요.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return '역할 아이콘을 드래그하여 위치를 조정하고 스크롤 휠 또는 핀치로 확대/축소하세요. 권장 최소 크기는 $minimumWidth×$minimumHeight픽셀입니다.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      '이 버튼을 사용하여 모든 권한을 빠르게 지울 수 있습니다.';

  @override
  String get guildSettingsRolesClearPermissions => '권한 지우기';

  @override
  String get guildSettingsRolesPermissionsSection => '권한';

  @override
  String get guildSettingsRolesSearchPermissions => '권한 검색';

  @override
  String get guildSettingsRolesDenseLayout => '간결한 레이아웃';

  @override
  String get guildSettingsRolesComfyLayout => '편안한 레이아웃';

  @override
  String get guildSettingsRolesSingleColumn => '1열';

  @override
  String get guildSettingsRolesTwoColumns => '2열';

  @override
  String get guildSettingsRolesNoPermissionsFound => '일치하는 권한이 없습니다';

  @override
  String get guildSettingsRolesHoistOrder => '호이스트 순서';

  @override
  String get guildSettingsRolesResetHoistOrder => '기본값으로 재설정';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      '역할을 드래그하여 멤버 목록에 표시되는 순서를 정하세요.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      '따로 표시되는 역할이 없습니다. 역할에서 \"이 역할을 따로 표시\"를 켜면 여기에 나타납니다.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return '이 권한을 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      '회원님의 최고 역할과 같거나 그보다 높은 역할은 수정할 수 없습니다';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      '가지고 있지 않은 권한은 부여할 수 없습니다';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      '본인에게서 권한을 제거하게 되므로 이 권한을 삭제할 수 없습니다';

  @override
  String get guildSettingsRolesUpdatedSuccess => '역할이 업데이트되었습니다';

  @override
  String get guildSettingsRolesCreatedSuccess => '역할이 생성되었습니다';

  @override
  String get guildSettingsRolesDeletedSuccess => '역할이 삭제되었습니다';

  @override
  String get guildSettingsRolesHoistResetSuccess => '호이스트 순서가 기본값으로 재설정되었습니다';

  @override
  String get guildSettingsRolesNameRequiredTitle => '역할 이름은 필수입니다';

  @override
  String get guildSettingsRolesNameRequiredBody => '저장하기 전에 역할 이름을 지정해 주세요.';

  @override
  String get guildSettingsRolesCreateFailedTitle => '역할을 만들 수 없습니다';

  @override
  String get guildSettingsRolesUpdateFailedTitle => '역할을 업데이트할 수 없습니다';

  @override
  String get guildSettingsRolesDeleteFailedTitle => '역할을 삭제할 수 없습니다';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\"을(를) 삭제할 수 없습니다. 다시 시도해 주세요.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle => '호이스트 순서를 재설정할 수 없습니다';

  @override
  String get guildSettingsRolesTryAgainInAMoment => '잠시 후에 다시 시도해 주세요.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '$name 역할을 삭제하시겠어요? 이 역할이 있는 모든 멤버는 더 이상 해당 역할을 갖지 않게 됩니다.';
  }

  @override
  String get permissionCategoryCommunityWide => '커뮤니티 전체';

  @override
  String get permissionCategoryMessagesMedia => '메시지 및 미디어';

  @override
  String get permissionCategoryModeration => '모더레이션';

  @override
  String get permissionCategoryChannelAccess => '채널 접근';

  @override
  String get permissionCategoryChannelManagement => '채널 관리';

  @override
  String get permissionCategoryAudioVideo => '오디오 및 비디오';

  @override
  String get permissionAdministrator => '관리자';

  @override
  String get permissionAdministratorDescription =>
      '모든 권한을 부여하고 채널 제한을 우회합니다. 매우 민감한 권한입니다.';

  @override
  String get permissionViewActivityLog => '활동 로그 보기';

  @override
  String get permissionViewActivityLogDescription =>
      '커뮤니티의 변경 사항과 모더레이션 작업이 기록된 활동 로그를 봅니다.';

  @override
  String get permissionManageCommunity => '커뮤니티 관리';

  @override
  String get permissionManageCommunityDescription =>
      '이름, 설명, 아이콘 등 커뮤니티 전체 설정을 수정합니다.';

  @override
  String get permissionManageRoles => '역할 관리';

  @override
  String get permissionManageRolesDescription =>
      '본인의 최고 역할보다 낮은 역할을 생성, 수정 또는 삭제합니다. 채널 권한 재정의도 수정할 수 있습니다.';

  @override
  String get permissionManageChannels => '채널 관리';

  @override
  String get permissionManageChannel => '채널 관리';

  @override
  String get permissionManageChannelDescription => '이 채널의 설정을 편집하고 이름을 변경합니다.';

  @override
  String get permissionManagePermissions => '권한 관리';

  @override
  String get permissionManagePermissionsDescription =>
      '이 채널의 역할 및 멤버 권한을 수정합니다.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      '이 채널의 웹훅을 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      '이 채널의 멤버 목록을 볼 수 있습니다.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      '이 채널에 대한 초대 링크를 관리합니다.';

  @override
  String get permissionOverwriteDeny => '거부';

  @override
  String get permissionOverwriteInherit => '중립 (상속)';

  @override
  String get permissionOverwriteAllow => '허용';

  @override
  String get permissionOverwriteSetAllHelp =>
      '이 버튼을 사용하여 모든 권한을 빠르게 설정할 수 있습니다.';

  @override
  String get permissionManageChannelsDescription =>
      '채널 및 카테고리를 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionKickMembers => '멤버 추방';

  @override
  String get permissionBanMembers => '멤버 차단';

  @override
  String get permissionCreateInviteLinks => '초대 링크 만들기';

  @override
  String get permissionChangeOwnNickname => '내 닉네임 변경';

  @override
  String get permissionChangeOwnNicknameDescription => '내 닉네임을 변경합니다.';

  @override
  String get permissionManageNicknames => '닉네임 관리';

  @override
  String get permissionManageNicknamesDescription => '다른 멤버의 닉네임을 변경할 수 있습니다.';

  @override
  String get permissionCreateEmojiStickers => '이모티콘 및 스티커 만들기';

  @override
  String get permissionCreateEmojiStickersDescription =>
      '새로운 이모티콘과 스티커를 업로드하고 직접 만든 콘텐츠를 관리하세요.';

  @override
  String get permissionManageEmojiStickers => '이모티콘 및 스티커 관리';

  @override
  String get permissionManageEmojiStickersDescription =>
      '다른 멤버가 만든 이모티콘 및 스티커를 수정하거나 삭제합니다.';

  @override
  String get permissionManageWebhooks => '웹훅 관리';

  @override
  String get permissionManageWebhooksDescription => '웹훅을 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionSendMessages => '메시지 보내기';

  @override
  String get permissionSendTtsMessages => 'TTS 메시지 보내기';

  @override
  String get permissionSendTtsMessagesDescription => '음성으로 메시지 보내기';

  @override
  String get permissionManageMessages => '메시지 관리';

  @override
  String get permissionManageMessagesDescription =>
      '다른 멤버의 메시지를 삭제합니다. 고정 권한은 별도로 관리됩니다.';

  @override
  String get permissionPinMessages => '메시지 고정';

  @override
  String get permissionEmbedLinks => '링크 임베드';

  @override
  String get permissionAttachFiles => '파일 첨부';

  @override
  String get permissionMentionEveryone => '@everyone/@here 및 @역할 사용';

  @override
  String get permissionMentionEveryoneDescription =>
      '모든 사람 또는 역할을 멘션할 수 있습니다(역할 멘션이 허용되지 않은 경우에도).';

  @override
  String get permissionUseExternalEmoji => '외부 이모티콘 사용';

  @override
  String get permissionUseExternalEmojiDescription => '다른 커뮤니티의 이모티콘을 사용합니다.';

  @override
  String get permissionUseExternalStickers => '외부 스티커 사용';

  @override
  String get permissionAddReactions => '반응 추가';

  @override
  String get permissionAddReactionsDescription => '메시지에 새로운 반응을 추가합니다.';

  @override
  String get permissionBypassSlowmode => '슬로우 모드 우회';

  @override
  String get permissionBypassSlowmodeDescription => '채널별 메시지 전송 제한 무시.';

  @override
  String get permissionTimeOutMembers => '멤버 타임아웃';

  @override
  String get permissionTimeOutMembersDescription =>
      '일정 기간 동안 멤버가 메시지를 보내거나, 반응하거나, 음성 채널에 참여하지 못하게 합니다.';

  @override
  String get permissionViewChannel => '채널 보기';

  @override
  String get permissionViewChannelMembers => '채널 멤버 보기';

  @override
  String get permissionViewChannelMembersDescription =>
      '이 커뮤니티의 채널 멤버 목록을 볼 수 있습니다.';

  @override
  String get permissionConnect => '연결';

  @override
  String get permissionSpeak => '말하기';

  @override
  String get permissionStreamVideo => '비디오 스트리밍';

  @override
  String get permissionUseVoiceActivity => '음성 자동 감지 사용';

  @override
  String get permissionUseVoiceActivityDescription =>
      '이 권한이 없으면 눌러서 말하기를 사용해야 합니다.';

  @override
  String get permissionPrioritySpeaker => '우선 발언권';

  @override
  String get permissionMuteMembers => '멤버 음소거';

  @override
  String get permissionDeafenMembers => '멤버 소리 끄기';

  @override
  String get permissionMoveMembers => '멤버 이동';

  @override
  String get permissionMoveMembersDescription =>
      '접근 가능한 채널 간에 멤버를 드래그하여 이동하세요.';

  @override
  String get permissionSetVoiceRegion => '음성 지역 설정';

  @override
  String get permissionManageThreads => '스레드 관리';

  @override
  String get permissionManageThreadsDescription =>
      '스레드의 이름 변경, 보관, 잠금, 삭제와 슬로우 모드 설정을 할 수 있으며 비공개 스레드를 볼 수 있습니다.';

  @override
  String get permissionCreatePublicThreads => '공개 스레드 만들기';

  @override
  String get permissionCreatePublicThreadsDescription =>
      '채널을 볼 수 있는 모든 사람에게 보이는 스레드를 시작할 수 있습니다.';

  @override
  String get permissionCreatePrivateThreads => '비공개 스레드 만들기';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      '초대받은 사람만 참여할 수 있는 스레드를 시작할 수 있습니다.';

  @override
  String get permissionSendMessagesInThreads => '스레드에서 메시지 보내기';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      '스레드와 포럼 게시물에 메시지를 보낼 수 있습니다.';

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
  String get threadErrorArchived => '보관된 스레드입니다.';

  @override
  String get threadErrorLocked => '잠긴 스레드입니다. 모더레이터만 게시하거나 다시 열 수 있습니다.';

  @override
  String get threadErrorAlreadyCreated => '이 메시지에 대한 스레드가 이미 있습니다.';

  @override
  String get threadErrorMaxActiveThreads => '이 커뮤니티의 활성 스레드 수가 한도에 도달했습니다.';

  @override
  String get threadErrorMaxMembers => '이 스레드의 멤버 수가 한도에 도달했습니다.';

  @override
  String get threadErrorMaxPinnedPosts => '이 포럼에서는 게시물을 하나만 고정할 수 있습니다.';

  @override
  String get threadErrorMaxForumTags => '포럼에는 태그를 최대 20개까지 만들 수 있습니다.';

  @override
  String get threadErrorTagNamesUnique => '태그 이름은 서로 달라야 합니다.';

  @override
  String get threadErrorNoTagsForEveryone =>
      '태그를 필수로 지정하려면 먼저 모두가 사용할 수 있는 태그를 추가하세요.';

  @override
  String get threadErrorTagRequired => '이 게시물에 태그를 하나 이상 선택해 주세요.';

  @override
  String get threadErrorUnknownTag => '선택한 태그 중 하나가 더 이상 존재하지 않습니다.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      '스레드에 사용할 수 없는 알림 설정입니다.';

  @override
  String get threadErrorSearchIndexNotReady =>
      '게시물을 아직 색인하는 중입니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get threadErrorInvalidChannelType => '이 채널에서는 사용할 수 없는 작업입니다.';

  @override
  String get threadCreate => '스레드 만들기';

  @override
  String get threadName => '스레드 이름';

  @override
  String get threadNameRequired => '스레드 이름을 입력하세요.';

  @override
  String get threadNewThreadPlaceholder => '새 스레드';

  @override
  String get threadPrivate => '비공개 스레드';

  @override
  String get threadPrivateDescription => '초대받은 사람과 모더레이터만 이 스레드를 볼 수 있습니다.';

  @override
  String get threadStarterMessage => '메시지';

  @override
  String get threadStarterMessagePlaceholder => '대화를 시작할 메시지를 입력하세요!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초 후에 다른 스레드를 시작할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return '스레드를 시작할 수 없습니다: $detail';
  }

  @override
  String get threadBrowserTitle => '스레드';

  @override
  String get threadBrowserActive => '활성';

  @override
  String get threadBrowserArchived => '닫힘';

  @override
  String get threadBrowserJoined => '참여함';

  @override
  String get threadBrowserOtherActive => '다른 활성 스레드';

  @override
  String get threadBrowserPublic => '공개 스레드';

  @override
  String get threadBrowserPrivate => '비공개 스레드';

  @override
  String get threadBrowserEmpty => '스레드가 없습니다. 임시 텍스트 채널인 스레드로 대화에 집중해 보세요.';

  @override
  String get threadBrowserArchivedEmpty => '닫힌 스레드가 없습니다.';

  @override
  String get threadBrowserLoadMore => '더 불러오기';

  @override
  String get threadBrowserSearch => '스레드 검색';

  @override
  String get threadBrowserSearchEmpty => '일치하는 스레드가 없습니다';

  @override
  String get threadBrowserSearchEmptyHint => '다른 이름을 시도하거나 다른 탭을 확인해 보세요.';

  @override
  String get threadBrowserSearchFailed => '스레드를 검색할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get threadBrowserSearchIndexing => '커뮤니티 검색 준비 중입니다. 곧 다시 시도합니다...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      '멘션한 역할 중 일부가 이 스레드에 추가되지 않았습니다.';

  @override
  String get threadMembers => '스레드 멤버';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => '아직 이 스레드에 참여한 사람이 없습니다.';

  @override
  String threadRemoveMember(String name) {
    return '스레드에서 $name님 내보내기';
  }

  @override
  String get threadJoin => '스레드 참여';

  @override
  String get threadLeave => '스레드 나가기';

  @override
  String get threadJoinNotice => '이 스레드에 참여하면 채널 목록에 표시되고 알림을 받을 수 있습니다.';

  @override
  String get threadArchivedNotice => '이 스레드는 닫혔습니다. 메시지를 보내면 다시 열립니다.';

  @override
  String get threadLockedNotice => '이 스레드는 잠겼습니다. 모더레이터만 메시지를 보낼 수 있습니다.';

  @override
  String get threadArchive => '스레드 닫기';

  @override
  String get threadUnarchive => '스레드 다시 열기';

  @override
  String get threadLock => '스레드 잠금';

  @override
  String get threadUnlock => '스레드 잠금 해제';

  @override
  String get threadDelete => '스레드 삭제';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get threadDeleted => '스레드 삭제됨';

  @override
  String get threadMarkAsRead => '읽음으로 표시';

  @override
  String get threadMute => '스레드 알림 끄기';

  @override
  String get threadUnmute => '스레드 알림 켜기';

  @override
  String get threadMuted => '스레드 알림을 껐습니다';

  @override
  String get threadUnmuted => '스레드 알림을 켰습니다';

  @override
  String get threadNotificationSettings => '알림 설정';

  @override
  String get threadNotificationParentDefault => '채널 기본값 사용';

  @override
  String get threadCopyLink => '링크 복사';

  @override
  String get threadCopyId => '스레드 ID 복사';

  @override
  String get threadMoreOptions => '더 보기';

  @override
  String get threadSettings => '스레드 설정';

  @override
  String get threadSettingsSaved => '스레드 설정이 저장되었습니다';

  @override
  String get threadAutoArchive => '비활성 시 숨기기';

  @override
  String get threadAutoArchiveDescription =>
      '이 기간 동안 활동이 없으면 스레드가 채널 목록에 더 이상 표시되지 않습니다.';

  @override
  String get threadDefaultAutoArchive => '비활성 시 기본 숨김';

  @override
  String get threadDefaultAutoArchiveDescription =>
      '이 기간 동안 활동이 없으면 새 스레드가 채널 목록에 더 이상 표시되지 않습니다.';

  @override
  String get threadDefaultSlowmode => '기본 스레드 슬로우 모드';

  @override
  String get threadAutoArchiveOneHour => '1시간';

  @override
  String get threadAutoArchiveOneDay => '24시간';

  @override
  String get threadAutoArchiveThreeDays => '3일';

  @override
  String get threadAutoArchiveOneWeek => '1주일';

  @override
  String get threadInvitable => '누구나 초대할 수 있도록 허용';

  @override
  String get threadInvitableDescription => '이 비공개 스레드의 멤버가 다른 사람을 추가할 수 있습니다.';

  @override
  String threadStartedBy(String name) {
    return '$name님이 시작함';
  }

  @override
  String get threadStarterDeleted => '원본 메시지가 삭제되었습니다.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username님이 스레드를 시작했습니다: $threadLink. $allThreadsLink을(를) 확인하세요.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => '모든 스레드';

  @override
  String get systemThreadCreatedThreadFallback => '스레드';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username님이 스레드를 시작했습니다.';
  }

  @override
  String get guildSettingsEmojiEmpty => '아직 커스텀 이모지가 없습니다.';

  @override
  String get guildSettingsStickersEmpty => '아직 커스텀 스티커가 없습니다.';

  @override
  String get guildSettingsModerationVerificationTitle => '멤버 인증';

  @override
  String get guildSettingsModerationVerificationDescription =>
      '멤버가 게시하거나 커뮤니티 멤버에게 DM을 보내려면 갖춰야 할 조건을 선택하세요.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      '역할이 있는 멤버는 이 검사를 우회할 수 있습니다. 공개 공간의 경우, 인증 활성화를 권장합니다.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      '둘러보기에 등록된 커뮤니티는 최소한 이메일 인증이 필요합니다. 커뮤니티가 둘러보기에 등록되어 있는 동안에는 \"없음\"을 선택할 수 없습니다.';

  @override
  String get guildSettingsModerationMatureTitle => '성인 콘텐츠 및 콘텐츠 경고';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      '멤버를 위한 성인용 콘텐츠 라벨링 및 선택적 콘텐츠 경고를 구성하세요.';

  @override
  String get guildSettingsModerationMatureToggle => '성인 콘텐츠';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      '이 커뮤니티에 성인용 콘텐츠가 포함되어 있음을 표시하세요.';

  @override
  String get guildSettingsVerificationNone => '없음';

  @override
  String get guildSettingsVerificationNoneDescription => '인증이 필요하지 않습니다.';

  @override
  String get guildSettingsVerificationLow => '낮음';

  @override
  String get guildSettingsVerificationLowDescription => '인증된 이메일 주소가 필요합니다.';

  @override
  String get guildSettingsVerificationMedium => '보통';

  @override
  String get guildSettingsVerificationMediumDescription =>
      '확인된 이메일 주소와 계정 생성 후 5분 이상 경과해야 합니다.';

  @override
  String get guildSettingsVerificationHigh => '높음';

  @override
  String get guildSettingsVerificationHighDescription =>
      '보통 수준의 모든 조건에 더해, 커뮤니티에 가입한 지 10분이 지나야 합니다.';

  @override
  String get guildSettingsAuditLogDescription => '커뮤니티 전체의 모더레이터 활동을 추적합니다.';

  @override
  String get guildSettingsAuditLogEmpty => '아직 활동 로그가 없습니다';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      '모더레이션 작업 및 커뮤니티 변경 내역이 여기에 표시됩니다.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => '모든 사용자';

  @override
  String get guildSettingsAuditLogFilterAllActions => '모든 작업';

  @override
  String get guildSettingsAuditLogNoReason => '이유가 제공되지 않았습니다.';

  @override
  String get guildSettingsAuditLogUnknownUser => '알 수 없는 사용자';

  @override
  String get guildSettingsAuditLogReason => '사유';

  @override
  String get guildSettingsAuditLogSomeone => '누군가';

  @override
  String get guildSettingsAuditLogSomething => '무언가';

  @override
  String get guildSettingsAuditLogUnknownEntity => '알 수 없는 엔티티';

  @override
  String get guildSettingsAuditLogNothing => '없음';

  @override
  String get guildSettingsAuditLogUnknownTarget => '알 수 없는 대상';

  @override
  String get auditLogActionGuildUpdate => '커뮤니티 업데이트됨';

  @override
  String get auditLogActionChannelCreate => '채널 생성됨';

  @override
  String get auditLogActionChannelUpdate => '채널 업데이트됨';

  @override
  String get auditLogActionChannelDelete => '채널 삭제됨';

  @override
  String get auditLogActionThreadCreate => '스레드 생성됨';

  @override
  String get auditLogActionThreadUpdate => '스레드 업데이트됨';

  @override
  String get auditLogActionThreadDelete => '스레드 삭제됨';

  @override
  String get auditLogActionChannelOverwriteCreate => '채널 권한 추가됨';

  @override
  String get auditLogActionChannelOverwriteUpdate => '채널 권한 업데이트됨';

  @override
  String get auditLogActionChannelOverwriteDelete => '채널 권한 삭제됨';

  @override
  String get auditLogActionMemberKick => '멤버 추방됨';

  @override
  String get auditLogActionMemberPrune => '멤버 정리됨';

  @override
  String get auditLogActionMemberBanAdd => '멤버 차단됨';

  @override
  String get auditLogActionMemberBanRemove => '멤버 차단 해제됨';

  @override
  String get auditLogActionMemberUpdate => '멤버 업데이트됨';

  @override
  String get auditLogActionMemberRoleUpdate => '멤버 역할 업데이트됨';

  @override
  String get auditLogActionMemberMove => '멤버 이동됨';

  @override
  String get auditLogActionMemberDisconnect => '멤버 연결 끊김';

  @override
  String get auditLogActionBotAdd => '봇 추가됨';

  @override
  String get auditLogActionRoleCreate => '역할 생성됨';

  @override
  String get auditLogActionRoleUpdate => '역할 업데이트됨';

  @override
  String get auditLogActionRoleDelete => '역할 삭제됨';

  @override
  String get auditLogActionInviteCreate => '초대 생성됨';

  @override
  String get auditLogActionInviteUpdate => '초대 업데이트됨';

  @override
  String get auditLogActionInviteDelete => '초대 삭제됨';

  @override
  String get auditLogActionWebhookCreate => '웹훅 생성됨';

  @override
  String get auditLogActionWebhookUpdate => '웹훅 업데이트됨';

  @override
  String get auditLogActionWebhookDelete => '웹훅 삭제됨';

  @override
  String get auditLogActionEmojiCreate => '이모티콘 생성됨';

  @override
  String get auditLogActionEmojiUpdate => '이모티콘 업데이트됨';

  @override
  String get auditLogActionEmojiDelete => '이모티콘 삭제됨';

  @override
  String get auditLogActionStickerCreate => '스티커 생성됨';

  @override
  String get auditLogActionStickerUpdate => '스티커 업데이트됨';

  @override
  String get auditLogActionStickerDelete => '스티커 삭제됨';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => '메시지 삭제됨';

  @override
  String get auditLogActionMessageBulkDelete => '메시지 삭제됨';

  @override
  String get auditLogActionMessagePin => '메시지 고정됨';

  @override
  String get auditLogActionMessageUnpin => '메시지 고정 해제됨';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor님이 커뮤니티 설정을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor님이 $target 채널을 생성했습니다.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor님이 $target 채널을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor님이 $target 채널을 삭제했습니다.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor님이 $target 스레드를 시작했습니다.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor님이 $target 스레드를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor님이 $target 스레드를 삭제했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 추가했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 추가했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 삭제했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 삭제했습니다.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor님이 $target님을 추방했습니다.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor님이 $target님을 차단했습니다.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor님이 $target님의 차단을 해제했습니다.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor님이 $target님을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor님이 $target님의 역할을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor님이 비활성 멤버를 정리했습니다.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor님이 $days일 동안 비활성 멤버를 정리했습니다.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor님이 $target님을 다른 음성 채널로 이동했습니다.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $target님을 $channel로 이동했습니다.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor님이 $target님을 음성에서 연결 해제했습니다.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor님이 $target 봇을 추가했습니다.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor님이 $target 역할을 생성했습니다.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor님이 $target 역할을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor님이 $target 역할을 삭제했습니다.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor님이 $target 초대를 생성했습니다.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 생성했습니다.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor님이 $target 초대를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor님이 $target 초대를 삭제했습니다.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 삭제했습니다.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor님이 $target 웹훅을 생성했습니다.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor님이 $target 웹훅을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor님이 $target 웹훅을 삭제했습니다.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 추가했습니다.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 업데이트했습니다.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 삭제했습니다.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 추가했습니다.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 업데이트했습니다.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 삭제했습니다.';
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
    return '$actor님이 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor님이 여러 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor님이 $count개의 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor님이 $channel에서 여러 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor님이 $channel에서 $count개의 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor님이 메시지를 고정했습니다.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지를 고정했습니다.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor님이 메시지 고정을 해제했습니다.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지 고정을 해제했습니다.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor님이 $target에 대해 감사 작업을 수행했습니다.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field을(를) $oldValue에서 $newValue(으)로 업데이트했습니다.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field을(를) $newValue(으)로 설정했습니다.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field을(를) 지웠습니다 (이전 값: $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field을(를) 업데이트했습니다.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return '커뮤니티 이름을 $name(으)로 변경했습니다.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => '커뮤니티 아이콘을 업데이트했습니다.';

  @override
  String get auditLogChangePausedInvites => '초대를 일시 중지했습니다.';

  @override
  String get auditLogChangeResumedInvites => '초대를 재개했습니다.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => '분리된 배너를 켰습니다.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => '분리된 배너를 껐습니다.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      '유연한 텍스트 채널 이름을 허용했습니다.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      '유연한 텍스트 채널 이름 허용을 중단했습니다.';

  @override
  String get auditLogChangeHidOwnerCrown => '커뮤니티 소유자 왕관을 숨겼습니다.';

  @override
  String get auditLogChangeShowedOwnerCrown => '커뮤니티 소유자 왕관 숨기기를 중단했습니다.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      '다른 사용자가 이 커뮤니티의 이모티콘을 복제할 수 있도록 허용했습니다.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      '다른 사용자가 이 커뮤니티의 이모티콘을 복제할 수 없도록 변경했습니다.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      '다른 사용자가 이 커뮤니티의 스티커를 복제할 수 있도록 허용했습니다.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      '다른 사용자가 이 커뮤니티의 스티커를 복제할 수 없도록 변경했습니다.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return '채널 이름을 $name(으)로 변경했습니다.';
  }

  @override
  String get auditLogChangeClearedTopic => '주제를 지웠습니다.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return '주제를 $topic(으)로 업데이트했습니다.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => '성인 콘텐츠를 활성화했습니다.';

  @override
  String get auditLogChangeDisabledMatureContent => '성인 콘텐츠를 비활성화했습니다.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '닉네임을 $nickname(으)로 설정했습니다.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname 닉네임을 삭제했습니다.';
  }

  @override
  String get auditLogChangeMutedMember => '멤버를 음소거했습니다.';

  @override
  String get auditLogChangeUnmutedMember => '멤버 음소거를 해제했습니다.';

  @override
  String get auditLogChangeDeafenedMember => '멤버의 소리를 차단했습니다.';

  @override
  String get auditLogChangeUndeafenedMember => '멤버의 소리 차단을 해제했습니다.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles을(를) 추가했습니다.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles을(를) 삭제했습니다.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return '역할 아이콘을 $emoji(으)로 설정했습니다';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return '역할 아이콘을 $oldEmoji에서 $newEmoji(으)로 변경했습니다';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => '역할 아이콘을 삭제했습니다';

  @override
  String get auditLogChangeRoleIconSet => '커스텀 역할 아이콘을 설정했습니다';

  @override
  String get auditLogChangeRoleIconChanged => '커스텀 역할 아이콘을 변경했습니다';

  @override
  String get auditLogChangeRoleIconRemoved => '커스텀 역할 아이콘을 삭제했습니다';

  @override
  String auditLogOptionChannel(String value) {
    return '채널: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return '메시지: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$value님이 초대했습니다.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 삭제했습니다.',
      one: '메시지 1개를 삭제했습니다.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명을 추방했습니다.',
      one: '멤버 1명을 추방했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => '이 초대는 만료되지 않습니다.';

  @override
  String get auditLogOptionTemporaryMembership => '임시 멤버십을 부여합니다.';

  @override
  String get auditLogOptionPermanentMembership => '영구 멤버십을 부여합니다.';

  @override
  String get guildSettingsWebhooksDescription => '커뮤니티에 설정된 모든 웹훅을 확인하고 관리합니다.';

  @override
  String get guildSettingsWebhooksEmpty => '웹훅 없음';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return '이 커뮤니티에는 아직 웹훅이 없습니다. 웹훅을 만들려면 $channelSettingsPath로 이동하세요.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return '커뮤니티의 웹훅을 보거나 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => '웹훅을 불러오지 못했습니다';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      '웹훅을 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsWebhooksUpdated => '웹훅 업데이트됨';

  @override
  String get guildSettingsWebhooksUpdateFailed => '웹훅 업데이트 실패';

  @override
  String get guildSettingsUnknownChannel => '알 수 없는 채널';

  @override
  String get guildSettingsCopiedUrl => 'URL이 클립보드에 복사되었습니다';

  @override
  String get guildSettingsDiscoveryDescription =>
      '다른 사람들이 찾아서 참여할 수 있도록 커뮤니티를 둘러보기에 등록하세요.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => '멤버 부족';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명',
      one: '$count명',
    );
    return '커뮤니티를 둘러보기에 등록하려면 멤버가 최소 $_temp0 필요합니다.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => '상태:';

  @override
  String get guildSettingsDiscoveryStatusPending => '대기 중';

  @override
  String get guildSettingsDiscoveryStatusApproved => '승인됨';

  @override
  String get guildSettingsDiscoveryStatusRejected => '거부됨';

  @override
  String get guildSettingsDiscoveryStatusRemoved => '제외됨';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return '사유: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      '커뮤니티가 둘러보기에 등록되어 있습니다. 아래에서 등록 정보를 업데이트하거나 등록을 철회해 삭제할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      '신청이 검토 대기 중입니다. 등록 정보를 업데이트하거나 신청을 철회할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryCategory => '카테고리';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      '커뮤니티를 가장 잘 나타내는 카테고리를 선택하세요. 언제든지 변경할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => '기본 언어';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      '커뮤니티 멤버 대부분이 사용하는 언어입니다. 둘러보기에서 결과를 필터링하는 데 사용됩니다.';

  @override
  String get guildSettingsDiscoveryDescriptionField => '설명';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder => '커뮤니티에 대해 설명해 주세요';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => '설명이 필요합니다.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return '설명은 최소 $minLength자여야 합니다.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return '설명은 최대 $maxLength자까지 가능합니다.';
  }

  @override
  String get guildSettingsDiscoveryTags => '맞춤 태그';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return '최대 $maxTags개의 태그로 커뮤니티를 더 쉽게 찾을 수 있습니다. 사람들이 둘러보기에서 검색하면 태그가 표시됩니다.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => '태그를 추가하고 Enter를 누르세요';

  @override
  String get guildSettingsDiscoveryAddTag => '추가';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '태그 $tag 삭제';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => '태그를 추가할 수 없습니다';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return '태그는 2자에서 $maxLength자 사이의 영숫자여야 합니다.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return '태그는 최대 $maxTags개까지 추가할 수 있습니다.';
  }

  @override
  String get guildSettingsDiscoveryApply => '적용';

  @override
  String get guildSettingsDiscoverySave => '저장';

  @override
  String get guildSettingsDiscoveryWithdraw => '신청 철회';

  @override
  String get guildSettingsDiscoveryApplicationSent => '둘러보기 등록 신청 완료';

  @override
  String get guildSettingsDiscoveryListingUpdated => '둘러보기 등록 정보 업데이트됨';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn => '둘러보기 등록 신청 철회됨';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => '신청을 철회할 수 없습니다';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      '잠시 후에 다시 시도해 주세요.';

  @override
  String get guildSettingsMembersSearchHint => '사용자 이름 또는 ID로 검색';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count명의 멤버';
  }

  @override
  String get guildMembersRecentTitle => '최근 멤버';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '총 $totalCount명 중 $displayedCount명 표시';
  }

  @override
  String get guildMembersSort => '정렬';

  @override
  String get guildSettingsMembersSortNewest => '최신순';

  @override
  String get guildMembersSortOldest => '오래된 순';

  @override
  String get guildMembersColumnName => '이름';

  @override
  String get guildMembersColumnMemberSince => '멤버 가입일';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productName 가입일';
  }

  @override
  String get guildMembersColumnJoinMethod => '참여 방법';

  @override
  String get guildMembersColumnRoles => '역할';

  @override
  String get guildMembersFilterMemberSince => '멤버 가입일로 필터링';

  @override
  String get guildMembersFilterJoinedProduct => '계정 생성일로 필터링';

  @override
  String get guildMembersFilterJoinMethod => '가입 방식별 필터링';

  @override
  String get guildMembersFilterRoles => '역할로 필터링';

  @override
  String get guildMembersFilterAll => '전체';

  @override
  String get guildMembersFilterPast1Hour => '지난 1시간';

  @override
  String get guildMembersFilterPast24Hours => '지난 24시간';

  @override
  String get guildMembersFilterPast7Days => '지난 7일';

  @override
  String get guildMembersFilterPast2Weeks => '지난 2주';

  @override
  String get guildMembersFilterPast3Weeks => '지난 3주';

  @override
  String get guildMembersFilterPast4Weeks => '지난 4주';

  @override
  String get guildMembersFilterPast3Months => '지난 3개월';

  @override
  String get guildMembersFilterCustomRange => '범위 지정...';

  @override
  String get guildMembersDateRangeTitle => '날짜 범위 직접 지정';

  @override
  String get guildMembersDateAfter => '날짜 이후';

  @override
  String get guildMembersDateBefore => '날짜 이전';

  @override
  String get guildMembersClearAll => '모두 지우기';

  @override
  String get guildMembersRowsPerPage => '페이지당 행 수';

  @override
  String get guildMembersEmptySearch => '일치하는 검색 결과가 없습니다.';

  @override
  String get guildMembersLoadError => '멤버를 불러오는 중 문제가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get guildMembersIndexing => '멤버 색인 중…';

  @override
  String get guildMembersJoinSourceCreator => '커뮤니티 개설자';

  @override
  String get guildMembersJoinSourceInvite => '초대하기';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return '초대 ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$name님이 초대했습니다.';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => '맞춤 URL';

  @override
  String get guildMembersJoinSourceBotInvite => '봇 초대';

  @override
  String get guildMembersJoinSourcePlatformAdmin => '플랫폼 관리자';

  @override
  String get guildMembersJoinSourceDiscovery => '둘러보기';

  @override
  String get guildMembersJoinMethodUnknown => '알 수 없음';

  @override
  String get guildMembersCommunityOwner => '커뮤니티 소유자';

  @override
  String get guildMembersViewAllRoles => '모든 역할 보기';

  @override
  String get guildMembersJoinedJustNow => '방금';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => '멤버';

  @override
  String get guildSettingsInvitesTitle => '초대';

  @override
  String get guildSettingsInvitesDescription =>
      '이 커뮤니티의 모든 초대를 확인하세요. 새 초대를 만들려면 채널로 이동하여 초대 버튼을 사용하세요.';

  @override
  String get guildSettingsInvitesEmpty => '초대 링크 없음';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      '이 커뮤니티에는 아직 초대 링크가 없습니다. 채널로 이동해 초대를 만들어 사람들을 초대해 보세요.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => '초대 불러오기 실패';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      '초대를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsInvitesTryAgain => '다시 시도';

  @override
  String get guildSettingsInvitesShowCreatedDate => '만료일 대신 생성일 표시';

  @override
  String get guildSettingsInvitesPauseInvites => '초대 일시 중지';

  @override
  String get guildSettingsInvitesEnableInvites => '초대 활성화';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle => '이 커뮤니티의 초대 일시 중지';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle => '이 커뮤니티의 초대 활성화';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      '초대를 일시 중지할까요? 다시 사용 설정할 때까지 새 사용자는 초대 링크로 참여할 수 없습니다. 기존 멤버는 영향을 받지 않습니다.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      '초대 기능을 다시 사용하시겠어요? 다른 사용자가 초대 링크를 통해 이 커뮤니티에 다시 참여할 수 있습니다.';

  @override
  String get guildSettingsInvitesPause => '일시 정지';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      '이 커뮤니티의 초대 기능이 일시 중지되었습니다.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productName에서 잠재적인 레이드를 감지하여 초대 기능이 일시 중지되었습니다. 지금은 새 사용자가 참여할 수 없습니다.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => '초대자:';

  @override
  String get guildSettingsInvitesLabelChannel => '채널:';

  @override
  String get guildSettingsInvitesLabelCode => '코드:';

  @override
  String get guildSettingsInvitesLabelUses => '사용 횟수:';

  @override
  String get guildSettingsInvitesLabelCreated => '생성됨:';

  @override
  String get guildSettingsInvitesLabelExpires => '만료:';

  @override
  String get guildSettingsInvitesUnknown => '알 수 없음';

  @override
  String get guildSettingsInvitesNoCategory => '카테고리 없음';

  @override
  String get guildSettingsInvitesExpired => '만료됨';

  @override
  String get guildSettingsInvitesNever => '안 함';

  @override
  String get guildSettingsInvitesCopyLink => '초대 링크 복사';

  @override
  String get guildSettingsInvitesRevoke => '초대 취소';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => '초대를 취소할 수 없습니다';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      '링크가 여전히 유효할 수 있습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get guildSettingsBansDescription => '차단된 사용자를 확인하고 관리합니다.';

  @override
  String get guildSettingsBansSearchHint => '차단된 사용자 검색';

  @override
  String get guildSettingsBansEmpty => '차단된 사용자가 없습니다.';

  @override
  String get guildSettingsBanExpiresLabel => '만료';

  @override
  String get guildSettingsBansNoSearchResults => '검색 결과와 일치하는 차단 내역이 없습니다.';

  @override
  String get guildSettingsBanDetailsTitle => '차단 상세정보';

  @override
  String get guildSettingsBanViewDetails => '자세히 보기';

  @override
  String get guildSettingsBannedOn => '차단일';

  @override
  String get guildSettingsBannedBy => '차단한 사람';

  @override
  String get guildSettingsRevokeBanTitle => '차단 해제';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return '$displayName님의 차단을 해제하시겠습니까? 커뮤니티에 다시 참여할 수 있게 됩니다.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName님의 차단을 해제했습니다.';
  }

  @override
  String get guildSettingsCommunitySettings => '커뮤니티 설정';

  @override
  String get guildSettingsDeleteCommunity => '커뮤니티 삭제';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      '정말 이 커뮤니티를 삭제하시겠어요? 이 작업은 되돌릴 수 없으며, 모든 채널, 메시지, 설정이 영구적으로 삭제됩니다.';

  @override
  String get guildSettingsCommunityDeleted => '커뮤니티 삭제됨';

  @override
  String get guildSettingsDeleteCommunityFailed => '이 커뮤니티를 삭제할 수 없습니다';

  @override
  String get guildSettingsCategoryExpressions => '표현';

  @override
  String get guildSettingsCategoryCommunity => '커뮤니티';

  @override
  String get guildSettingsCategoryIntegrations => '연동';

  @override
  String get guildSettingsCategoryPeople => '사람';

  @override
  String get guildSettingsOverviewBrandingTitle => '브랜딩';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      '아이콘, 이름, 배너 및 초대 배경 업데이트';

  @override
  String get guildSettingsOverviewBannerUpload => '배너 업로드';

  @override
  String get guildSettingsOverviewIdleTitle => '자리 비움 설정';

  @override
  String get guildSettingsOverviewIdleDescription => 'AFK 채널 및 시간 초과 구성';

  @override
  String get guildSettingsOverviewSystemTitle => '시스템 및 환영';

  @override
  String get guildSettingsOverviewSystemDescription => '시스템 및 환영 메시지 대상 선택';

  @override
  String get guildSettingsOverviewNotificationsTitle => '기본 알림';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250명이 넘는 커뮤니티는 \"멘션만\" 설정으로 자동 전환됩니다. 원래 설정은 그대로 유지되며, 멤버 수가 250명 미만으로 줄어들면 복원됩니다.';

  @override
  String get guildSettingsOverviewFlexibleNames => '텍스트 채널 이름 자유롭게 설정 허용';

  @override
  String get guildSettingsOverviewHideOwnerCrown => '커뮤니티 소유자 크라운 숨기기';

  @override
  String get guildSettingsOverviewDetachedBanner => '분리형 배너';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      '커뮤니티 헤더 아래에 배너가 별도의 섹션으로 표시됩니다.';

  @override
  String get guildSettingsOverviewUploadIcon => '아이콘 업로드';

  @override
  String get guildSettingsOverviewRemoveImage => '제거';

  @override
  String get guildSettingsOverviewSplashTitle => '초대 배경';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => '채팅 임베드 배경';

  @override
  String get guildSettingsOverviewUploadBackground => '배경 업로드';

  @override
  String get guildSettingsOverviewNoCommunityBanner => '커뮤니티 배너 없음';

  @override
  String get guildSettingsOverviewNoInviteBackground => '초대 배경 없음';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => '미리보기';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      '초대가 방문자에게 어떻게 보이는지 확인하세요.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => '텍스트 채널 이름';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => '커뮤니티 소유자 왕관';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      '커뮤니티 소유자 옆에 왕관 아이콘이 표시되는지 여부를 구성합니다.';

  @override
  String get guildSettingsSplashCardAlignment => '카드 정렬';

  @override
  String get guildSettingsSplashAlignmentCenter => '가운데';

  @override
  String get guildSettingsSplashAlignmentLeft => '왼쪽';

  @override
  String get guildSettingsSplashAlignmentRight => '오른쪽';

  @override
  String get guildSettingsSplashAlignmentHint => '넓은 화면에서만 적용됩니다.';

  @override
  String get permissionReadMessageHistory => '메시지 기록 읽기';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '\"$permission\" 권한이 없는 사용자가 볼 수 있는 내용 변경';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return '$permission 권한이 없는 멤버의 경우 메시지 기록 임계값 날짜를 설정하려면 전용 모달을 사용하세요.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen => '메시지 기록 기준일 설정 열기';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => '메시지 기록 공개 시점';

  @override
  String get guildSettingsMessageHistoryThresholdEnable => '메시지 기록 보관 기간 사용';

  @override
  String get guildSettingsMessageHistoryThresholdDate => '기준일';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      '메시지 기록 읽기 권한이 없는 멤버는 이 날짜 이후에 보낸 메시지를 볼 수 있습니다.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      '메시지 기록 공개 시점이 업데이트되었습니다';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      '텍스트 채널 이름에 대문자와 공백을 허용합니다. 이 설정을 끄면 이름이 하이픈과 밑줄이 있는 소문자로 제한됩니다.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      '모든 표면에서 커뮤니티 소유자 옆의 왕관 아이콘을 숨깁니다.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      '애니메이션 아이콘에는 애니메이션 아이콘 커뮤니티 기능이 필요합니다.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      '애니메이션 배너에는 애니메이션 배너 커뮤니티 기능이 필요합니다.';

  @override
  String get guildSettingsAfkChannel => '자리 비움/대기 채널';

  @override
  String get guildSettingsAfkChannelHint => 'AFK 상태일 때 멤버를 이 채널로 이동합니다.';

  @override
  String get guildSettingsNoAfkChannel => 'AFK 채널 없음';

  @override
  String get guildSettingsAfkTimeout => '자리 비움 시간 제한';

  @override
  String get guildSettingsAfkTimeout1Min => '1분';

  @override
  String get guildSettingsAfkTimeout5Min => '5분';

  @override
  String get guildSettingsAfkTimeout15Min => '15분';

  @override
  String get guildSettingsAfkTimeout30Min => '30분';

  @override
  String get guildSettingsAfkTimeout1Hour => '1시간';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get guildSettingsSystemChannel => '대상 채널';

  @override
  String get guildSettingsSystemChannelHint => '환영 및 시스템 메시지가 여기에 표시됩니다.';

  @override
  String get guildSettingsNoSystemChannel => '시스템 채널 없음';

  @override
  String get guildSettingsHideJoinMessages => '참여 메시지 숨기기';

  @override
  String get guildSettingsHideJoinMessagesHint => '가입 메시지를 대상 채널에서 숨깁니다.';

  @override
  String get guildSettingsDefaultNotifications => '기본 알림 설정';

  @override
  String get guildSettingsNotificationsAll => '모든 메시지';

  @override
  String get guildSettingsNotificationsAllDescription => '모든 메시지에 대해 알림 받기';

  @override
  String get guildSettingsNotificationsMentions => '멘션만';

  @override
  String get guildSettingsNotificationsMentionsDescription => '멘션에 대해서만 알림 받기';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 최대 10MB. 최소: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 최대 10MB. 최소: 960×540px (16:9). 채팅의 초대 임베드에 표시됩니다.';

  @override
  String get guildSettingsModerationContentFilterTitle => '콘텐츠 필터링';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      '성인용으로 표시되지 않은 채널에서 노골적인 콘텐츠가 포함된 메시지를 자동으로 검사합니다.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      '둘러보기에 등록된 커뮤니티는 모든 멤버의 메시지를 스캔해야 합니다. 커뮤니티가 둘러보기에 등록되어 있는 동안에는 이 설정을 변경할 수 없습니다.';

  @override
  String get guildSettingsContentFilterOff => '꺼짐';

  @override
  String get guildSettingsContentFilterOffDescription => '커뮤니티가 자율적으로 운영되도록 허용';

  @override
  String get guildSettingsContentFilterNoRole => '역할 없는 멤버 필터링';

  @override
  String get guildSettingsContentFilterNoRoleDescription => '대부분의 커뮤니티에 권장';

  @override
  String get guildSettingsContentFilterAll => '모두 필터링';

  @override
  String get guildSettingsContentFilterAllDescription =>
      '가족 친화적인 공간을 위한 최고의 보호';

  @override
  String get guildSettingsContentWarningToggle => '콘텐츠 경고 표시';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      '모든 채널에 들어가기 전에 동의 프롬프트를 전환합니다.';

  @override
  String get guildSettingsContentWarningText => '맞춤 경고 문구';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get guildSettingsModeration2faTitle => '2단계 인증 필수';

  @override
  String get guildSettingsModeration2faDescription =>
      '밴, 추방, 타임아웃 또는 메시지 삭제 전에 관리자에게 2단계 인증을 요구합니다.';

  @override
  String get guildSettingsModeration2faSwitchLabel => '모더레이션 작업에 2단계 인증 필수';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      '이 설정을 변경하려면 계정에 2단계 인증을 사용 설정하세요';

  @override
  String get guildSettingsEmojiSearchHint => '이모티콘 검색';

  @override
  String get guildSettingsEmojiUploadTitle => '이모티콘 업로드';

  @override
  String get guildSettingsEmojiSlotsTitle => '이모티콘 슬롯';

  @override
  String get guildSettingsEmojiDropZone => '이모티콘 파일을 여기로 드래그 앤 드롭하세요';

  @override
  String get guildSettingsEmojiLoadFailed =>
      '이모티콘을 불러오지 못했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get guildSettingsEmojiSearchEmpty => '검색 결과와 일치하는 이모티콘이 없습니다.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      '이모티콘 최대 개수에 도달했습니다. 공간을 확보하려면 기존 이모티콘을 일부 삭제하세요.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return '이모티콘 이름은 2자 이상이어야 하며 문자, 숫자, 밑줄을 사용할 수 있습니다. 이모티콘 크기는 $maxSize 이하여야 합니다. 정지 이미지는 자동으로 128x128픽셀로 조정되고 압축됩니다. 애니메이션 이모티콘과 SVG는 업로드 전에 이미 제한을 충족해야 합니다.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => '일부 이모티콘을 추가할 수 없습니다';

  @override
  String get guildSettingsEmojiRenameTitle => '이모티콘 이름 변경';

  @override
  String get guildSettingsEmojiRenameHint => '2~32자, 문자, 숫자, 밑줄.';

  @override
  String get guildSettingsEmojiColumnName => '이름';

  @override
  String get guildSettingsEmojiColumnUploader => '업로드한 사람';

  @override
  String get guildSettingsEmojiDeleteTitle => '이모티콘 삭제';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return ':$name: 삭제하시겠어요? 실행 취소할 수 없습니다.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => '이 이모티콘을 저장소 및 CDN에서 삭제';

  @override
  String get guildSettingsEmojiNameTooShort => '이모티콘 이름은 2자 이상이어야 합니다';

  @override
  String get guildSettingsEmojiNameTooLong => '이모티콘 이름은 32자 이하여야 합니다';

  @override
  String get guildSettingsEmojiInvalidNameTitle => '이모티콘 이름이 유효하지 않습니다';

  @override
  String get guildSettingsEmojiRenameFailedTitle => '이 이모티콘의 이름을 변경할 수 없습니다';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => '이 이모티콘을 삭제할 수 없습니다';

  @override
  String get guildSettingsCloneEmojiTitle => '다른 사람이 내 이모티콘을 복제하도록 허용';

  @override
  String get guildSettingsCloneEmojiDescription =>
      '활성화하면 다른 커뮤니티 멤버가 인앱 원클릭 \"복제\" 단축키를 사용하여 내 맞춤 이모티콘을 복제할 수 있습니다. 이 기능은 다른 멤버가 이미지를 저장하여 직접 업로드하는 것을 막지는 않습니다.';

  @override
  String get guildSettingsCloneStickerTitle => '다른 사람이 내 스티커를 복제하도록 허용';

  @override
  String get guildSettingsCloneStickerDescription =>
      '활성화하면 다른 커뮤니티 회원들이 인앱 원클릭 \"복제\" 단축키를 사용하여 회원님의 맞춤 스티커를 복제할 수 있습니다. 이는 다른 회원들이 이미지를 저장하여 직접 업로드하는 것을 막지는 않습니다.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return '이 설정은 \"$permission\" 권한이 있는 멤버만 변경할 수 있습니다.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => '이모티콘 복제 설정을 업데이트할 수 없습니다';

  @override
  String get guildSettingsCloneStickerUpdateFailed => '스티커 복제 설정을 업데이트할 수 없습니다';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return '일반 이모지 ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return '움직이는 이모지 ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => '스티커 검색';

  @override
  String get guildSettingsStickerSlotsTitle => '스티커 슬롯';

  @override
  String get guildSettingsStickerUploadTitle => '스티커 업로드';

  @override
  String get guildSettingsStickerDropZone =>
      '스티커 파일을 여기로 드래그 앤 드롭하세요(한 번에 하나씩)';

  @override
  String get guildSettingsStickerDensity => '스티커 밀도';

  @override
  String get guildSettingsStickerDensityCozy => '아늑하게';

  @override
  String get guildSettingsStickerDensityCompact => '간략히 보기';

  @override
  String get guildSettingsStickersLoadFailedTitle => '스티커 불러오기 실패';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      '스티커를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsStickersSearchEmpty => '검색 결과와 일치하는 스티커가 없습니다.';

  @override
  String get guildSettingsStickerSlotsFull =>
      '스티커 최대 개수에 도달했습니다. 공간을 확보하려면 기존 스티커를 일부 삭제하세요.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return '스티커는 320x320픽셀로 저장되며 $maxSize 이하여야 합니다. 정지된 이미지는 자동으로 크기가 조정되고 압축됩니다. 애니메이션 스티커와 SVG는 제한 내에 있어야 합니다.';
  }

  @override
  String get guildSettingsStickerAddTitle => '스티커 추가';

  @override
  String get guildSettingsStickerEditTitle => '스티커 편집';

  @override
  String get guildSettingsStickerNameLabel => '이름';

  @override
  String get guildSettingsStickerNameHint => '내 멋진 스티커';

  @override
  String get guildSettingsStickerDescriptionLabel => '설명';

  @override
  String get guildSettingsStickerDescriptionHint => '스티커를 설명해 주세요';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return '태그 ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => '태그 추가';

  @override
  String get guildSettingsStickerTagAdd => '추가';

  @override
  String get guildSettingsStickerNameRequired => '이름을 입력해 주세요';

  @override
  String get guildSettingsStickerNameTooShort => '이름은 2자 이상이어야 합니다';

  @override
  String get guildSettingsStickerNameTooLong => '이름은 30자 이하여야 합니다';

  @override
  String get guildSettingsStickerDescriptionTooLong => '설명은 500자 이하여야 합니다';

  @override
  String get guildSettingsStickerCreateFailedTitle => '스티커를 만들 수 없습니다';

  @override
  String get guildSettingsStickerDeleteTitle => '스티커 삭제';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '\"$name\"을(를) 삭제하시겠어요? 실행 취소할 수 없습니다.';
  }

  @override
  String get guildSettingsStickerPurgeLabel => '이 스티커를 저장소 및 CDN에서 삭제';

  @override
  String get guildSettingsStickerDeleteFailedTitle => '이 스티커를 삭제할 수 없습니다';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return '웹훅을 만들려면 $channelSettingsPath을(를) 여세요. 여기에 있는 모든 기존 웹훅을 편집하고 정리할 수 있습니다.';
  }

  @override
  String get guildSettingsBannedUsersTitle => '차단된 사용자';

  @override
  String get guildSettingsInvitesTableInviter => '초대자';

  @override
  String get guildSettingsInvitesTableChannel => '채널';

  @override
  String get guildSettingsInvitesTableCode => '코드';

  @override
  String get guildSettingsInvitesTableUses => '사용 횟수';

  @override
  String get guildSettingsInvitesTableCreated => '생성됨';

  @override
  String get guildSettingsInvitesTableExpires => '만료';

  @override
  String get guildSettingsAuditLogFilterUser => '사용자로 필터링';

  @override
  String get guildSettingsAuditLogFilterAction => '작업으로 필터링';

  @override
  String get createDm => 'DM 만들기';

  @override
  String get createGroupDm => '그룹 DM 만들기';

  @override
  String get createDmNewMessage => '새 메시지';

  @override
  String get createDmSelectFriends => '친구 선택';

  @override
  String get createDmChooseFriendsSubtitle => '메시지를 보낼 친구를 선택하세요.';

  @override
  String get createDmSearchFriends => '친구 검색';

  @override
  String get createDmNoFriendsFound => '친구를 찾을 수 없습니다';

  @override
  String get createDmNoFriendsYet => '아직 친구가 없습니다';

  @override
  String get createDmClaimToStartDms => 'DM을 시작하려면 계정을 등록하세요.';

  @override
  String get createDmVerifyToStartDms => 'DM을 시작하려면 이메일을 인증하세요.';

  @override
  String get createDmVerifyYourEmail => '이메일 주소 인증';

  @override
  String get createDmNewGroup => '새로운 그룹';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userName님과 새 그룹 만들기';
  }

  @override
  String get createDmConfirmNewGroup => '새 그룹 확인';

  @override
  String get createDmCreateNewGroup => '새 그룹 만들기';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName 제거';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      '이 멤버들로 구성된 그룹이 이미 있습니다. 새 그룹을 만드시겠어요? 그래도 괜찮아요!';

  @override
  String get createDmNoActivityYet => '아직 활동이 없습니다';

  @override
  String get createDmSomeUsersCantBeAdded => '일부 사용자는 추가할 수 없습니다';

  @override
  String get createDmCreateWithoutThem => '제외하고 만들기';

  @override
  String get createDmUnaddableIntro => '다음 사용자는 그룹 DM에 추가할 수 없습니다:';

  @override
  String createDmUnaddableProceed(int count) {
    return '남은 $count명의 수신자와 그룹 DM을 만들고 나머지는 건너뛸까요?';
  }

  @override
  String get createDmUnaddableNoneRemaining => '그룹 DM을 만들 수 있는 수신자가 없습니다.';

  @override
  String get createDmUnaddableUserNotFound => '사용자를 찾을 수 없습니다';

  @override
  String get createDmUnaddableBlocked => '이 사용자에게 메시지를 보낼 수 없습니다';

  @override
  String get createDmUnaddableNotFriends => '친구 목록에 없음';

  @override
  String get createDmUnaddableGroupDisabled => '그룹 DM 추가를 허용하지 않음';

  @override
  String get dmListMessagesTitle => '메시지';

  @override
  String get dmListDirectMessagesTitle => 'DM';

  @override
  String get dmListFriendsButton => '친구';

  @override
  String get keybindsSearchShortcuts => '단축키 검색';

  @override
  String get keybindSectionDefaults => '기본값';

  @override
  String get keybindSectionMessages => '메시지';

  @override
  String get keybindSectionNavigation => '탐색';

  @override
  String get keybindSectionDragAndDrop => '드래그 앤 드롭';

  @override
  String get keybindSectionChat => '채팅';

  @override
  String get keybindSectionVoiceAndVideo => '음성 및 영상';

  @override
  String get keybindSectionMisc => '기타';

  @override
  String get keybindActionShowShortcutsList => '키보드 단축키 목록 보기';

  @override
  String get keybindActionCopyText => '텍스트 복사';

  @override
  String get keybindActionMarkUnread => '안 읽음으로 표시';

  @override
  String get keybindActionFocusTextarea => '텍스트 입력창 포커스';

  @override
  String get keybindActionSwitchCommunities => '커뮤니티 전환';

  @override
  String get keybindActionSwitchChannels => '채널 전환';

  @override
  String get keybindActionHistoryBack => '채널 방문 기록에서 뒤로 가기';

  @override
  String get keybindActionHistoryForward => '채널 방문 기록에서 앞으로 가기';

  @override
  String get keybindActionJumpUnreadChannels => '읽지 않은 채널로 이동';

  @override
  String get keybindActionJumpMentionChannels => '멘션이 있는 읽지 않은 채널로 이동';

  @override
  String get keybindActionJumpCurrentCall => '현재 통화로 이동';

  @override
  String get keybindActionToggleLastGuildDms => '마지막 커뮤니티와 DM 간 전환';

  @override
  String get keybindActionPreviousCommunityOrDms => '이전 커뮤니티 또는 DM으로 전환';

  @override
  String get keybindActionNextCommunityOrDms => '다음 커뮤니티 또는 DM으로 전환';

  @override
  String get keybindActionGoToDms => 'DM으로 이동';

  @override
  String get keybindActionGoToFirstCommunity => '첫 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSecondCommunity => '두 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToThirdCommunity => '세 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToFourthCommunity => '네 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToFifthCommunity => '다섯 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSixthCommunity => '여섯 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSeventhCommunity => '일곱 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToEighthCommunity => '여덟 번째 커뮤니티로 이동';

  @override
  String get keybindActionToggleQuickSwitcher => '빠른 전환 열기/닫기';

  @override
  String get keybindActionCreateOrJoinCommunity => '커뮤니티 만들기 또는 참여하기';

  @override
  String get keybindActionStartDragAndDrop => '끌어서 놓기 시작';

  @override
  String get keybindActionMove => '이동';

  @override
  String get keybindActionDropItem => '항목 놓기';

  @override
  String get keybindActionCancel => '취소';

  @override
  String get keybindActionMarkCommunityRead => '커뮤니티를 모두 읽음으로 표시';

  @override
  String get keybindActionMarkChannelRead => '채널을 읽음으로 표시';

  @override
  String get keybindActionStartGroupDm => '그룹 DM 시작';

  @override
  String get keybindActionTogglePinnedMessages => '고정 메시지 전환';

  @override
  String get keybindActionToggleInbox => '받은 메시지함 전환';

  @override
  String get keybindActionMarkTopInboxRead => '받은 메시지함의 최상단 채널을 읽음으로 표시';

  @override
  String get keybindActionMarkAllInboxRead => '받은 메시지함의 모든 채널을 읽음으로 표시';

  @override
  String get keybindActionToggleMemberList => '멤버 목록 또는 음성 채팅 전환';

  @override
  String get keybindActionToggleEmojiPicker => '이모티콘 선택기 전환';

  @override
  String get keybindActionToggleGifPicker => 'GIF 선택기 전환';

  @override
  String get keybindActionToggleStickerPicker => '스티커 선택기 전환';

  @override
  String get keybindActionScrollChatUp => '채팅 위로 스크롤';

  @override
  String get keybindActionScrollChatDown => '채팅 아래로 스크롤';

  @override
  String get keybindActionJumpOldestUnread => '가장 오래된 읽지 않은 메시지로 이동';

  @override
  String get keybindActionFocusComposer => '텍스트 입력창에 포커스';

  @override
  String get keybindActionUploadFile => '파일 업로드';

  @override
  String get keybindActionCopyChannelLink => '채널 링크 복사';

  @override
  String get keybindActionSendVoiceMessage => '음성 메시지 보내기';

  @override
  String get keybindActionAnswerCall => '걸려오는 전화 받기';

  @override
  String get keybindActionDeclineCall => '수신 전화 거절';

  @override
  String get keybindActionStartDmCall => 'DM 또는 그룹에서 통화 시작';

  @override
  String get keybindActionToggleSoundboard => '사운드보드 켜고 끄기';

  @override
  String get keybindActionToggleCompactCallView => '간략한 통화 보기 확장 또는 축소';

  @override
  String get keybindActionPushToTalkPriority => '눌러서 말하기 (우선순위)';

  @override
  String get keybindActionVoiceActivityPriority => '음성 활동 우선순위';

  @override
  String get keybindActionOpenHelp => '도움말 열기';

  @override
  String get keybindActionSearchMessages => '메시지 검색';

  @override
  String get keybindActionOpenContextMenu => '상황별 메뉴 열기';

  @override
  String get keybindActionOpenSettings => '설정 열기';

  @override
  String get keybindActionOpenThemeStudio => '테마 스튜디오 팝업 열기';

  @override
  String get keybindActionZoomIn => '확대';

  @override
  String get keybindActionZoomOut => '축소';

  @override
  String get keybindActionZoomReset => '확대/축소 초기화';

  @override
  String get clipboardPasteFailed =>
      '클립보드를 붙여넣을 수 없습니다. 클립보드가 비어 있거나 이 앱에서 차단되었습니다.';

  @override
  String get homeQuickActionDms => 'DM';

  @override
  String get assistantNeedsLogin => 'Fluxer를 열고 먼저 로그인하세요.';

  @override
  String get assistantNotInVoice => '통화 중이 아닙니다.';

  @override
  String get assistantNotFound => 'Fluxer에서 찾을 수 없습니다.';

  @override
  String get assistantDmsDisabled => '이 인스턴스에서는 DM이 비활성화되어 있습니다.';

  @override
  String get assistantFailed => 'Fluxer가 작업을 완료할 수 없습니다.';

  @override
  String get assistantOkMuted => '마이크를 음소거했습니다.';

  @override
  String get assistantOkUnmuted => '마이크 음소거를 해제했습니다.';

  @override
  String get assistantOkLeftVoice => '음성 채널을 나갔습니다.';

  @override
  String get assistantOkJoinedVoice => '음성 채널에 참여 중입니다.';

  @override
  String get assistantOkStartedCall => '통화 시작 중입니다.';

  @override
  String assistantOkStatusSet(String status) {
    return '상태가 $status로 설정되었습니다.';
  }

  @override
  String get assistantOkOpened => 'Fluxer를 엽니다.';

  @override
  String get assistantOkMessageSent => '메시지 전송 완료.';

  @override
  String get assistantOkCustomStatusSet => '상태 메시지가 업데이트되었습니다.';

  @override
  String get assistantOkCustomStatusCleared => '상태 메시지 설정이 지워졌습니다.';

  @override
  String get guildNavbarAnnouncementChannel => '공지 채널';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      '다른 커뮤니티에서 자신의 채널로 팔로우할 수 있는 업데이트를 게시하세요';

  @override
  String get channelDetailsAnnouncementChannel => '공지 채널';

  @override
  String get channelSettingsAnnouncementChannel => '공지 채널';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      '다른 커뮤니티에서 이 채널을 팔로우하고 게시하는 내용의 복사본을 받을 수 있습니다.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle => '공지 채널 사용을 중지하시겠어요?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 채널이 이 채널을 팔로우하고 있습니다. 이 채널을 텍스트 채널로 전환하면 팔로우가 제거됩니다.',
      one: '1개의 채널이 이 채널을 팔로우하고 있습니다. 이 채널을 텍스트 채널로 전환하면 팔로우가 제거됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      '이 채널을 텍스트 채널로 전환하면 이 채널을 팔로우하는 모든 채널의 팔로우가 해제됩니다.';

  @override
  String get channelSettingsConvertChannel => '전환';

  @override
  String get channelSettingsConvertFailed => '채널을 변환할 수 없습니다';

  @override
  String get channelSettingsChannelHasFollowers =>
      '다른 채널이 아직 이 채널을 팔로우하고 있습니다. 채널을 전환하기 전에 해당 팔로우를 제거하세요.';

  @override
  String get channelMenuFollow => '채널 팔로우';

  @override
  String get channelFollowTitle => '이 채널 팔로우';

  @override
  String get channelFollowBody =>
      '게시된 메시지를 보낼 위치를 선택하세요. 커뮤니티 설정 → 웹훅에서 언제든지 팔로우를 취소할 수 있습니다.';

  @override
  String get channelFollowCommunity => '커뮤니티';

  @override
  String get channelFollowChannel => '채널';

  @override
  String get channelFollowAgeWarning =>
      '이 채널은 연령 제한이 있습니다. 업데이트는 연령 제한 채널로만 전송될 수 있습니다.';

  @override
  String get channelFollowContentWarning =>
      '이 채널에는 콘텐츠 경고가 있습니다. 콘텐츠 경고 또는 연령 제한이 있는 채널에만 업데이트를 보낼 수 있습니다.';

  @override
  String get channelFollowHiddenHint => '웹훅을 관리할 수 없는 커뮤니티 및 채널은 숨겨집니다.';

  @override
  String get channelFollowEmpty =>
      '어떤 커뮤니티에서도 웹훅을 관리할 수 없습니다. 이 채널을 팔로우하도록 관리자에게 요청하세요.';

  @override
  String get channelFollowSubmit => '팔로우';

  @override
  String get channelFollowFailed => '이 채널을 팔로우할 수 없습니다.';

  @override
  String get channelFollowSuccessTitle => '업데이트가 도착했어요!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceName에 게시된 메시지가 #$targetName에 표시됩니다.';
  }

  @override
  String get channelFollowSuccessDismiss => '알겠습니다!';

  @override
  String get channelFollowBarrier => '이 채널을 팔로우하면 선택한 채널에서 이 공지사항을 받아볼 수 있습니다.';

  @override
  String get channelHeaderFollow => '채널 팔로우';

  @override
  String get chatMessagePublish => '게시';

  @override
  String get chatMessagePublished => '게시됨';

  @override
  String get chatMessagePublishConfirmTitle => '메시지를 게시하시겠습니까?';

  @override
  String get chatMessagePublishConfirmBody =>
      '이 메시지는 이 채널을 팔로우하는 모든 채널에 복사본을 보냅니다.';

  @override
  String get chatMessagePublishedToast => '메시지가 게시되었습니다';

  @override
  String get chatMessageAlreadyPublished => '이 메시지는 이미 게시되었습니다.';

  @override
  String get chatMessagePublishFailedTitle => '메시지를 게시할 수 없습니다';

  @override
  String get chatMessagePublishFailedBody => '문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatMessagePublishLimitTitle => '잠시만요';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration 후에 다시 게시할 수 있습니다.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      '너무 빠르게 게시하고 있습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get chatMessageDeletePublished => '이 채널을 팔로우하는 채널로 전송된 사본도 삭제됩니다.';

  @override
  String get chatMessageEditPublishedTitle => '게시된 메시지를 수정하시겠어요?';

  @override
  String get chatMessageEditPublishedBody => '이 채널을 팔로우하는 채널로 전송된 사본이 업데이트됩니다.';

  @override
  String get chatMessageEditPublishedSave => '저장';

  @override
  String get chatMessageEditLimitTitle => '잠시만요';

  @override
  String chatMessageEditLimitBody(String duration) {
    return '이 게시된 메시지는 $duration 후에 다시 수정할 수 있습니다.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      '게시된 메시지를 너무 빨리 편집하고 있습니다. 잠시 후에 다시 시도하세요.';

  @override
  String get chatMessageOriginalDeleted => '[원본 메시지가 삭제되었습니다]';

  @override
  String get userTagCommunity => '커뮤니티';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username님이 이 채널이 $source을(를) 팔로우하도록 설정했습니다. 그곳에 게시된 메시지가 여기에 표시됩니다.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username님이 이 채널이 $source을(를) 팔로우하도록 설정했습니다.';
  }

  @override
  String get publishNudgeNotSent => '아직 팔로워에게 전송되지 않았습니다.';

  @override
  String get publishNudgeHideForever => '다시 표시 안 함';

  @override
  String get publishNudgeDismiss => '닫기';

  @override
  String get channelSettingsFollowedChannels => '팔로우 중인 채널';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      '이 채널이 팔로우하는 공지 채널입니다. 복사본 수신을 중지하려면 팔로우를 취소하세요.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      '이 커뮤니티의 채널이 팔로우하는 공지 채널입니다.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return '$guildName #$channelName에서';
  }

  @override
  String get channelSettingsFollowedPaused =>
      '소스 채널을 더 이상 사용할 수 없어 업데이트가 일시 중지되었습니다.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name 팔로우를 취소하시겠어요?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      '이 채널은 해당 공지 채널로부터 더 이상 복사본을 받지 않습니다.';

  @override
  String get channelSettingsUnfollow => '팔로우 취소';

  @override
  String get crosspostCommunityTitle => '커뮤니티';

  @override
  String get crosspostGoToCommunity => '커뮤니티로 이동';

  @override
  String get crosspostJoinCommunity => '커뮤니티 가입';

  @override
  String get crosspostSourceFailed => '이 커뮤니티를 불러올 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String crosspostMembers(int count) {
    return '멤버 $count명';
  }

  @override
  String crosspostOnline(int count) {
    return '$count명 온라인';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count초',
      one: '1초',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => '지원되지 않는 채널 유형';

  @override
  String get channelUnsupportedBody => '이 앱 버전에서는 이 채널 유형을 지원하지 않습니다.';

  @override
  String get channelDetailsUnsupportedChannel => '지원되지 않는 채널';

  @override
  String get forumChannelTypeForum => '포럼';

  @override
  String get forumChannelTypeForumDescription => '주제 및 태그별로 정리된 게시물';

  @override
  String get forumChannelTypeMedia => '미디어';

  @override
  String get forumChannelTypeMediaDescription => '이미지와 동영상을 중심으로 한 게시물';

  @override
  String get forumNewPost => '새 게시물';

  @override
  String get forumNewMediaPost => '새 미디어 게시물';

  @override
  String get forumSearchPosts => '게시물 검색';

  @override
  String get forumViewOptions => '정렬 및 보기';

  @override
  String get forumSearchIndexing =>
      '이 커뮤니티의 검색을 아직 준비하는 중입니다. 준비가 끝나면 게시물이 바로 여기에 표시됩니다.';

  @override
  String get forumNoPosts => '아직 게시물이 없습니다';

  @override
  String get forumNoPostsHint => '가장 먼저 대화를 시작해 보세요.';

  @override
  String get forumNoSearchResults => '검색과 일치하는 게시물이 없습니다';

  @override
  String get forumNoSearchResultsHint => '다른 단어를 사용하거나 태그 필터를 지우세요.';

  @override
  String get forumCreateFirstPost => '첫 게시물 작성하기';

  @override
  String get forumOlderPosts => '이전 게시물';

  @override
  String get forumPostsLoadFailed => '게시물을 불러올 수 없습니다.';

  @override
  String get forumRetry => '다시 시도';

  @override
  String get forumPostPinned => '고정됨';

  @override
  String get forumPostLocked => '잠김';

  @override
  String get forumPostArchived => '보관됨';

  @override
  String get forumPostNewBadge => '새 메시지';

  @override
  String get forumPostStarterDeleted => '원본 메시지가 삭제되었습니다.';

  @override
  String get forumPostBlockedAuthor => '차단한 사람의 게시물';

  @override
  String get threadBlockedAuthor => '차단한 사람의 스레드';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 새 메시지',
      one: '$count개의 새 메시지',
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
  String get forumPostReact => '기본 반응 추가';

  @override
  String get forumOpenPost => '게시물 열기';

  @override
  String get forumEditTags => '태그 수정';

  @override
  String get forumSaveTags => '태그 저장';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '태그를 최대 $count개까지 선택하세요.',
      one: '태그를 최대 1개까지 선택하세요.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => '게시물 고정';

  @override
  String get forumUnpinPost => '게시물 고정 해제';

  @override
  String get forumMarkPostRead => '읽음으로 표시';

  @override
  String get forumReportPost => '게시물 신고';

  @override
  String get forumCopyPostLink => '링크 복사';

  @override
  String get forumPostGuidelines => '게시물 가이드라인';

  @override
  String get forumGuidelinesPlaceholder => '이곳에 무엇을 어떻게 게시해야 하는지 알려 주세요.';

  @override
  String get forumPostTitle => '제목';

  @override
  String get forumPostMessage => '메시지';

  @override
  String get forumPostMessagePlaceholder => '게시물의 첫 메시지를 작성하세요';

  @override
  String get forumPostMediaPlaceholder => '캡션 추가';

  @override
  String get forumPostTags => '태그';

  @override
  String get forumPostTagsRequired => '태그 (필수)';

  @override
  String get forumPostAddMedia => '미디어 추가';

  @override
  String get forumPostAddFile => '파일 추가';

  @override
  String get forumPostRemoveAttachment => '첨부 파일 제거';

  @override
  String get forumPostSubmit => '게시';

  @override
  String get forumPostTitleRequired => '게시물 제목을 입력하세요.';

  @override
  String get forumPostMediaRequired => '여기에 게시하려면 이미지나 동영상을 하나 이상 추가하세요.';

  @override
  String get forumPostContentRequired => '메시지를 작성하거나 파일을 추가하세요.';

  @override
  String get forumSortLatestActivity => '최근 활동';

  @override
  String get forumSortCreationTime => '게시 날짜';

  @override
  String get forumLayoutList => '목록 보기';

  @override
  String get forumLayoutGallery => '갤러리 보기';

  @override
  String get forumNewPostsUnread => '새 게시물을 읽지 않음으로 표시';

  @override
  String get forumNewPostsUnreadDescription =>
      '누군가 게시물을 만들면 이 채널을 읽지 않음으로 표시합니다.';

  @override
  String get forumPostSlowmode => '게시물 슬로우 모드';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return '게시물을 만들 때마다 기다려야 합니다. \"$bypassSlowmodePermissionLabel\" 권한이 있으면 건너뛸 수 있습니다.';
  }

  @override
  String get forumMessageSlowmode => '게시물 내 메시지 슬로우 모드';

  @override
  String get forumMessageSlowmodeDescription => '새 게시물의 메시지에 적용되는 슬로우 모드입니다.';

  @override
  String get forumDefaultAutoArchive => '비활성 시 숨기기';

  @override
  String get forumDefaultAutoArchiveDescription =>
      '새 게시물은 이 기간 동안 활동이 없으면 보관됩니다.';

  @override
  String get forumDefaultReaction => '기본 반응';

  @override
  String get forumSetDefaultReaction => '이모티콘 선택';

  @override
  String get forumChangeDefaultReaction => '변경';

  @override
  String get forumRemoveDefaultReaction => '제거';

  @override
  String get forumDefaultSortOrder => '기본 정렬 순서';

  @override
  String get forumDefaultLayout => '기본 레이아웃';

  @override
  String get forumTagMatchSetting => '태그 필터';

  @override
  String get forumTagMatchSome => '선택한 태그 중 하나라도 일치';

  @override
  String get forumTagMatchAll => '선택한 태그 모두 일치';

  @override
  String get forumRequireTag => '태그 필수';

  @override
  String get forumRequireTagDescription => '게시물을 만들 때 태그를 하나 이상 선택해야 합니다.';

  @override
  String get forumHideMediaDownloads => '미디어 다운로드 옵션 숨기기';

  @override
  String get forumHideMediaDownloadsDescription =>
      '게시물의 이미지와 동영상에서 다운로드, 브라우저에서 열기, 링크 복사를 숨깁니다.';

  @override
  String forumTagsTitle(int count, int max) {
    return '태그($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      '태그는 게시물을 찾고 필터링하는 데 도움이 됩니다. 관리 태그는 모더레이터만 적용할 수 있습니다.';

  @override
  String get forumCreateTag => '태그 만들기';

  @override
  String get forumEditTag => '태그 수정';

  @override
  String get forumSaveTag => '태그 저장';

  @override
  String get forumDeleteTag => '태그 삭제';

  @override
  String get forumTagName => '태그 이름';

  @override
  String get forumTagEmoji => '이모티콘';

  @override
  String get forumTagRemoveEmoji => '이모티콘 제거';

  @override
  String get forumTagModerated => '모더레이터만 적용 가능';

  @override
  String get forumTagModeratedDescription =>
      '스레드 관리 권한이 있는 멤버만 이 태그를 적용하거나 제거할 수 있습니다.';

  @override
  String get forumTagModeratedBadge => '관리 태그';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초 후에 다시 게시할 수 있습니다.',
      one: '1초 후에 다시 게시할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P 모드로 시작할까요?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return '오디오와 비디오가 참가자 간에 직접 전송되어 지연 시간이 더 짧습니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없는 사람은 누군가 일반 통화로 전환하기 전까지 참여할 수 없습니다.';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P 모드로 시작';

  @override
  String get voiceP2pStartStandard => '일반 통화 시작';

  @override
  String get voiceP2pJoinTitle => 'P2P 통화에 참여하시겠어요?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return '이 통화는 참가자를 직접 연결합니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없으면 누군가 일반 통화로 전환하기 전까지 참여할 수 없습니다.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return '이 채널은 P2P 통화만 허용합니다. 참가자는 직접 연결되며 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없으면 참여할 수 없습니다.';
  }

  @override
  String get voiceP2pJoinConfirm => '참여';

  @override
  String get voiceP2pAlwaysAgreeLabel => '다시 묻지 않고 항상 동의';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P 통화 참여에 항상 동의';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      '묻지 않고 P2P 통화에 참여합니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription => '직접 연결입니다. 참가자 간 미디어가 암호화됩니다.';

  @override
  String get voiceP2pSwitchToStandard => '일반 통화로 전환';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      '통화 중인 모든 사람이 서버를 통한 일반 통화로 이동합니다.';

  @override
  String get voiceP2pPeerFailedDescription =>
      '직접 연결할 수 없습니다. 통화에서 나가거나 모두를 일반 통화로 전환하세요.';

  @override
  String get voiceP2pUnavailableError => '지금은 P2P 통화를 사용할 수 없습니다.';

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
  String get voiceP2pConsentRequiredError => '이 통화는 P2P 통화이므로 참여하려면 동의가 필요합니다.';

  @override
  String get voiceChannelFullError => '이 통화는 인원이 가득 찼습니다.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P 통화에서는 이 기기에서 화면 공유를 할 수 없습니다.';

  @override
  String get channelMenuJoinP2p => 'P2P 통화 시작';

  @override
  String get channelSettingsRtcP2pLabel => 'P2P 통화만';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return '참가자는 직접 연결되며 서로의 IP 주소를 볼 수 있습니다. 참여하기 전에 모두 동의해야 합니다. 최대 $maxParticipants명까지 참여할 수 있습니다.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name님과 직접 연결할 수 없습니다';
  }

  @override
  String get favoritesRenameCategory => '카테고리 이름 변경';

  @override
  String get friendAcceptFailedTitle => '친구 요청을 수락할 수 없습니다';

  @override
  String get friendAcceptUnavailable =>
      '해당 친구 요청은 더 이상 유효하지 않습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get friendAcceptClaimToAccept => '친구 요청을 수락하려면 가입을 완료하세요.';

  @override
  String get friendAcceptFailedMessage => '친구 요청을 수락할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get friendCancelFailedTitle => '친구 요청을 취소할 수 없습니다';

  @override
  String get friendIgnoreFailedTitle => '친구 요청을 무시할 수 없습니다';

  @override
  String get friendIgnoreFailedMessage => '친구 요청을 무시할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get friendRemoveFailedTitle => '친구를 삭제할 수 없습니다';

  @override
  String get friendRemoveFailedMessage => '친구를 삭제할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userBlockFailedTitle => '사용자를 차단할 수 없습니다';

  @override
  String get userBlockSystemAccount => '이 계정은 차단할 수 없습니다.';

  @override
  String get userBlockFailedMessage => '이 사용자를 차단할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userUnblockFailedTitle => '사용자 차단을 해제할 수 없습니다';

  @override
  String get userUnblockFailedMessage => '이 사용자 차단을 해제할 수 없습니다. 다시 시도해 주세요.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userName님에게 보낸 친구 요청을 취소하시겠어요?';
  }

  @override
  String get errorSomethingWentWrongTitle => '문제가 발생했습니다';

  @override
  String get errorUnexpectedTryAgain => '예기치 않은 오류가 발생했습니다. 다시 시도해 주세요.';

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
  String get errorMessagingPausedTitle => '메시지 기능이 잠시 멈춰 있어요';

  @override
  String get errorMessagingPausedMessage =>
      '계정의 메시지 기능이 잠시 멈춰 있어요. 이메일로 안내해 드린 간단한 단계 하나만 마치면 다시 이용할 수 있어요.';

  @override
  String get errorFeatureDisabledTitle => '기능이 일시적으로 비활성화됨';

  @override
  String get errorFeatureDisabledMessage => '이 기능은 일시 중지되었습니다. 나중에 다시 시도해 주세요.';

  @override
  String get dmErrorStartConversationTitle => '대화를 시작할 수 없습니다';

  @override
  String get dmErrorCannotMessageMessage =>
      '메시지 수신을 거부했거나 더 이상 같은 커뮤니티에 속해 있지 않을 수 있습니다.';

  @override
  String get dmErrorUnknownUserMessage =>
      '이 사용자는 더 이상 존재하지 않습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get dmErrorClaimMessage => 'DM을 시작하려면 먼저 계정을 등록해야 합니다.';

  @override
  String get dmErrorVerifyEmailMessage => 'DM을 시작하려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get dmErrorTooManyRecipientsTitle => '그룹 인원이 너무 많습니다';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      '그룹 DM에 허용된 인원보다 많은 사람을 추가했습니다. 몇 명을 빼고 다시 시도해 주세요.';

  @override
  String get dmErrorMaxGroupDmsTitle => '그룹 DM 한도에 도달했습니다';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      '회원님 또는 추가하려는 상대방이 이미 그룹 DM을 최대 개수만큼 열어 두었습니다. 하나를 나간 뒤 다시 시도해 주세요.';

  @override
  String get groupDmAddFailedTitle => '그룹에 추가할 수 없습니다';

  @override
  String get groupDmInviteFailedTitle => '초대 링크를 만들 수 없습니다';

  @override
  String get dmCloseFailedTitle => 'DM을 닫을 수 없습니다';

  @override
  String get groupDmLeaveFailedTitle => '그룹을 나갈 수 없습니다';

  @override
  String get inviteJoinFailedTitle => '커뮤니티에 참여할 수 없습니다';

  @override
  String get inviteErrorPausedMessage => '관리자가 초대를 일시 중지했습니다. 지금은 참여할 수 없습니다.';

  @override
  String get inviteErrorAtCapacityTitle => '커뮤니티 정원 초과';

  @override
  String get inviteErrorAtCapacityMessage =>
      '이 커뮤니티는 최대 멤버 수에 도달하여 현재 새로운 멤버를 받을 수 없습니다.';

  @override
  String get inviteErrorPresenceTitle => '게이트웨이 연결 필요';

  @override
  String get inviteErrorPresenceMessage =>
      '임시 초대는 실시간 연결이 필요합니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get inviteErrorBannedTitle => '차단되었습니다';

  @override
  String get inviteErrorBannedMessage => '이 커뮤니티에서 차단되어 참여할 수 없습니다.';

  @override
  String get inviteErrorIpBannedTitle => '회원님의 IP가 차단되었습니다';

  @override
  String get inviteErrorIpBannedMessage =>
      '회원님의 IP 주소가 이 커뮤니티에서 차단되어 참여할 수 없습니다.';

  @override
  String get inviteErrorClaimTitle => '계정 인증 필요';

  @override
  String get inviteErrorClaimMessage => '먼저 계정에 이메일과 비밀번호를 추가하세요.';

  @override
  String get leaveCommunityFailedTitle => '커뮤니티 나가기 실패';

  @override
  String get leaveCommunityFailedMessage => '지금은 나갈 수 없습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get chatSendFailedTitle => '메시지를 보내지 못했습니다';

  @override
  String get chatSendFailedMessage => '메시지를 다시 보내보세요.';

  @override
  String get chatSendTooQuickTitle => '메시지를 너무 빨리 보내고 있습니다';

  @override
  String get chatRateLimitedMessage => '속도를 늦춰 주세요. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatMatureContentTitle => '성인 콘텐츠는 허용되지 않습니다';

  @override
  String get chatMatureContentGuildMessage =>
      '이 채널은 성인 콘텐츠로 표시되어 있지 않습니다. 성인 콘텐츠는 성인 콘텐츠로 표시된 채널에서만 보낼 수 있습니다. 적절한 경우 모더레이터에게 이 채널 설정을 변경해 달라고 요청하세요.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return '회원님 또는 상대방이 DM에서 민감한 미디어를 차단하도록 설정했습니다. 각자 $settingsPath에서 이 설정을 변경할 수 있습니다.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      '이 그룹은 성인 콘텐츠용으로 표시되지 않았습니다. 그룹의 모든 사용자가 18세 이상인 경우 그룹 소유자가 그룹 설정에서 성인 콘텐츠를 사용 설정할 수 있습니다.';

  @override
  String get chatFileTooLargeTitle => '파일 크기가 너무 큽니다';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return '업로드하려는 파일 중 하나 이상이 파일당 최대 크기인 $maxSize을(를) 초과합니다.';
  }

  @override
  String get chatHeavyTitle => '우와, 너무 많은데요';

  @override
  String get chatReactionsHeavyMessage =>
      '메시지에 반응이 너무 많아요. 더 추가하려면 일부 반응을 삭제해야 합니다.';

  @override
  String get chatReactionTimedOut => '타임아웃 중에는 새 반응을 추가할 수 없습니다.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '한 번에 $_temp0까지만 업로드할 수 있습니다. 파일 수를 줄여서 다시 시도하세요.';
  }

  @override
  String get chatEditTooQuickTitle => '메시지를 너무 빨리 수정하고 있습니다';

  @override
  String get chatEditFailedMessage => '메시지 수정을 다시 시도해 주세요.';

  @override
  String get chatDeleteTooQuickTitle => '메시지를 너무 빨리 삭제하고 있습니다';

  @override
  String get chatDeleteTooQuickMessage => '메시지를 더 삭제하기 전에 잠시 기다려 주세요.';

  @override
  String get chatDeleteFailedTitle => '메시지를 삭제하지 못했습니다';

  @override
  String get chatDeleteFailedMessage => '메시지를 다시 삭제해 보세요.';

  @override
  String get chatAttachmentDeleteFailedTitle => '첨부 파일을 삭제할 수 없습니다';

  @override
  String get chatAttachmentDeleteFailedMessage => '해당 첨부 파일을 다시 삭제해 보세요.';

  @override
  String get chatAltTextFailedTitle => '대체 텍스트를 업데이트할 수 없습니다';

  @override
  String get chatAltTextUnknownMessage => '이 메시지는 더 이상 존재하지 않습니다.';

  @override
  String get chatAltTextNoPermission => '이 메시지를 편집할 수 없습니다.';

  @override
  String get chatAltTextUnavailable =>
      '편집 기능을 일시적으로 사용할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get chatAltTextFailedMessage => '대체 텍스트를 업데이트할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get chatPinFailedTitle => '메시지 고정 실패';

  @override
  String get chatUnpinFailedTitle => '메시지 고정 해제 실패';

  @override
  String get chatPinFailedMessage => '문제가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get chatPinBlockedMessage => '지금은 이 사용자와 상호작용할 수 없습니다.';

  @override
  String get bookmarkLimitTitle => '북마크 한도에 도달했습니다';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '북마크가 $_temp0에 도달했습니다. 새로 추가하려면 하나를 삭제하세요.';
  }

  @override
  String get errorContentBlockedTitle => '콘텐츠 차단됨';

  @override
  String get errorContentBlockedMessage =>
      '요청하신 작업이 안전 시스템에 감지되어 완료되지 않았습니다. 오류라고 생각하시면 고객지원팀에 문의해 주세요.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      '요청하신 작업이 안전 시스템에 감지되어 완료되지 않았습니다. 오류라고 생각하시면 이 인스턴스의 관리자에게 문의해 주세요.';

  @override
  String get channelDeletedToast => '채널 삭제됨';

  @override
  String get categoryDeletedToast => '카테고리 삭제됨';

  @override
  String get channelDeleteNoPermissionTitle => '삭제할 수 없습니다';

  @override
  String get channelDeleteNoPermissionChannel => '이 채널을 삭제할 권한이 없습니다.';

  @override
  String get channelDeleteNoPermissionCategory => '이 카테고리를 삭제할 권한이 없습니다.';

  @override
  String get channelDeleteAlreadyDeletedTitle => '이미 삭제됨';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      '이 채널은 더 이상 존재하지 않습니다. 이미 삭제되었을 수 있습니다.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      '이 카테고리가 더 이상 존재하지 않습니다. 이미 삭제되었을 수 있습니다.';

  @override
  String get channelDeleteFailedChannelTitle => '채널을 삭제할 수 없습니다';

  @override
  String get channelDeleteFailedCategoryTitle => '카테고리를 삭제할 수 없습니다';

  @override
  String get channelPermissionsUpdateFailedTitle => '채널 권한을 업데이트할 수 없습니다';

  @override
  String get channelSettingsSaveFailedTitle => '채널 설정을 저장할 수 없습니다';

  @override
  String get emojiSlotsFullTitle => '사용 가능한 이모티콘 슬롯 없음';

  @override
  String get stickerSlotsFullTitle => '사용 가능한 스티커 슬롯 없음';

  @override
  String get emojiSomeFailedMessage => '이 파일을 검토하고 더 작거나 간단한 이미지로 다시 시도해 주세요.';

  @override
  String get emojiNameInvalidCharacters => '이모티콘 이름에는 문자, 숫자, 밑줄만 사용할 수 있습니다.';

  @override
  String get emojiErrorGoneTitle => '이 이모티콘은 더 이상 존재하지 않습니다';

  @override
  String get emojiRenameGoneMessage => '삭제되었을 수 있습니다. 이름이 이전 상태로 되돌려졌습니다.';

  @override
  String get emojiRenameNoPermissionTitle => '이 이모티콘의 이름을 변경할 수 없습니다';

  @override
  String get emojiRenameNoPermissionMessage =>
      '이 이모티콘의 이름을 변경할 권한이 없습니다. 이름은 이전 상태로 되돌아갔습니다.';

  @override
  String get emojiRenameRateLimitedMessage => '잠시 후 다시 이름을 변경해 주세요.';

  @override
  String get emojiRenameFailedMessage => '이름이 이전으로 되돌려졌습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get emojiDeleteGoneMessage => '이미 삭제된 것 같습니다.';

  @override
  String get emojiDeleteNoPermissionTitle => '이 이모티콘을 삭제할 수 없습니다';

  @override
  String get emojiDeleteNoPermissionMessage => '이 이모티콘을 삭제할 권한이 없습니다.';

  @override
  String get emojiDeleteRateLimitedMessage => '잠시 후 다시 삭제해 주세요.';

  @override
  String get stickerTooLargeTitle => '스티커 파일이 너무 큽니다';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return '업로드 서비스에서 스티커가 $maxSize보다 크다고 거부했습니다. 더 작은 파일, 더 간단한 이미지 또는 더 짧은 애니메이션을 사용해 보세요.';
  }

  @override
  String get stickerCreateFailedMessage =>
      '스티커를 준비하는 중에 문제가 발생했습니다. 다른 파일을 시도하거나 잠시 후에 다시 시도해 주세요.';

  @override
  String get stickerUpdateFailedTitle => '이 스티커를 업데이트할 수 없습니다';

  @override
  String get moderationTimeoutFailed => '멤버 타임아웃에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get moderationRemoveTimeoutFailed => '타임아웃을 해제하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get moderationKickFailed => '멤버 추방에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get moderationBanFailed => '멤버 차단에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get transferOwnershipFailedTitle => '소유권 이전에 실패했습니다';

  @override
  String transferOwnershipFailedMessage(String username) {
    return '지금은 $username님에게 소유권을 이전할 수 없습니다.';
  }

  @override
  String get revokeBanFailedTitle => '차단을 해제할 수 없습니다';

  @override
  String get voiceModerationNoPermissionTitle => '권한이 없습니다';

  @override
  String get voiceModerationNoPermissionMessage => '이 멤버에게 이 작업을 수행할 권한이 없습니다.';

  @override
  String get voiceModerationLeftTitle => '통화에서 나갔습니다';

  @override
  String get voiceModerationLeftMessage => '이 멤버는 더 이상 음성 채팅에 연결되어 있지 않습니다.';

  @override
  String get voiceModerationUnknownMemberTitle => '멤버를 찾을 수 없음';

  @override
  String get voiceModerationUnknownMemberMessage =>
      '이 멤버는 더 이상 커뮤니티에 없습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get voiceJoinTimedOut => '타임아웃 중에는 참여할 수 없습니다.';

  @override
  String get voiceJoinClaimAccount => '이 음성 채널에 참여하려면 계정을 등록하세요.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      '1:1 통화를 시작하거나 참여하려면 계정을 등록하세요.';

  @override
  String get voiceJoinUserLimit =>
      '이 음성 채널은 사용자 수 제한에 도달했습니다. 나중에 다시 시도하거나 다른 채널에 참여하세요.';

  @override
  String get voiceJoinConnectionLimit => '이 음성 채널의 연결 제한에 도달했습니다.';

  @override
  String get voiceJoinChannelUnavailable => '이 음성 채널을 더 이상 사용할 수 없습니다.';

  @override
  String get avatarUploadFailedTitle => '아바타를 업로드할 수 없습니다';

  @override
  String get bannerUploadFailedTitle => '배너를 업로드할 수 없습니다';

  @override
  String get animatedImageUseStatic => '대신 정적 이미지를 업로드하세요.';

  @override
  String get passkeyDeleteFailedTitle => '패스키를 삭제할 수 없습니다';

  @override
  String get premiumPaymentsUnavailableTitle => '결제를 이용할 수 없습니다';

  @override
  String get premiumPaymentsUnavailableMessage =>
      '결제가 일시적으로 불가능합니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get premiumNoSubscriptionTitle => '활성 구독 없음';

  @override
  String get premiumNoSubscriptionMessage =>
      '이 계정에서 활성 구독을 찾을 수 없습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get premiumAlreadyCancelingTitle => '이미 취소 예정';

  @override
  String get premiumAlreadyCancelingMessage =>
      '구독은 이미 결제 기간이 끝날 때 취소되도록 설정되어 있습니다.';

  @override
  String get premiumNotCancelingTitle => '구독이 취소 예정 상태가 아닙니다';

  @override
  String get premiumNotCancelingMessage =>
      '구독이 취소되도록 설정되어 있지 않으므로 다시 활성화할 항목이 없습니다.';

  @override
  String get premiumCancelFailedTitle => '구독을 취소할 수 없습니다';

  @override
  String get premiumCancelFailedMessage =>
      '구독을 취소하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumReactivateFailedTitle => '구독을 다시 활성화할 수 없습니다';

  @override
  String get premiumReactivateFailedMessage =>
      '구독을 다시 활성화하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumRefundConfirmTitle => '최근 구매를 환불하시겠어요?';

  @override
  String get premiumRefundConfirmBody =>
      '가장 최근 청구서가 환불되고 관련 구독이 취소됩니다. 30일 동안은 직접 환불할 수 없습니다.';

  @override
  String get premiumRefundConfirm => '구매 환불';

  @override
  String get premiumRefundIssuedToast =>
      '환불을 처리했습니다. 내역에 반영되기까지 영업일 기준 며칠이 걸릴 수 있습니다.';

  @override
  String get premiumRefundOutsideWindowTitle => '환불 기간이 지났습니다';

  @override
  String get premiumRefundOutsideWindowMessage =>
      '가장 최근 구매는 환불 가능 기간이 지났습니다. 결제 관련 문제는 고객지원팀에 문의하세요.';

  @override
  String get premiumRefundCooldownTitle => '최근에 환불하셨습니다';

  @override
  String get premiumRefundCooldownMessage =>
      '최근에 셀프 환불을 사용하셨습니다. 쿨다운 기간이 끝나면 다시 환불할 수 있습니다.';

  @override
  String get premiumRefundNothingTitle => '환불할 항목 없음';

  @override
  String get premiumRefundNothingMessage => '이 계정에서 환불할 최근 구매 내역을 찾을 수 없습니다.';

  @override
  String get premiumRefundFailedTitle => '이 구매를 환불할 수 없습니다';

  @override
  String get premiumRefundFailedMessage =>
      '환불 처리 중 문제가 발생했습니다. 문제가 계속되면 고객지원팀에 문의하세요.';

  @override
  String get premiumVerifyEmailTitle => '먼저 이메일을 인증하세요';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName을(를) 구매하려면 먼저 이메일을 인증해야 합니다.';
  }

  @override
  String get premiumCheckoutBlockedTitle => '결제 이용 불가';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return '이 계정은 결제가 차단되었습니다. 도움이 필요하시면 $supportEmail(으)로 문의하세요.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted => '이 계정의 결제가 차단되었습니다.';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain에 연결할 수 없습니다. 인터넷 연결을 확인한 후 다시 시도해 주세요.';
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
