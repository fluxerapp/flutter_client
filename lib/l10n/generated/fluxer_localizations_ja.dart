// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class FluxerLocalizationsJa extends FluxerLocalizations {
  FluxerLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get chatJumpToPresent => '最新のメッセージへ';

  @override
  String get chatViewingOlderMessages => '過去のメッセージを表示しています';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => '未読の最初のメッセージに移動';

  @override
  String get chatNewMessagesBarMarkAsRead => '既読にする';

  @override
  String get chatNewMessagesBarMarkRead => '既読にする';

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

    return '新着メッセージ$unreadCountString件以上（$compactTime以降）';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '新着メッセージ$unreadCount件',
      one: '新着メッセージ$unreadCount件',
    );
    return '$_temp0（$compactTime以降）';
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

    return '新着$unreadCountString件以上（$shortTime以降）';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '新着$unreadCount件',
    );
    return '$_temp0（$shortTime以降）';
  }

  @override
  String get reconnectingBody => 'インスタンスに問題が発生しています。\nすぐに修正されます！';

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
  String get gatewayReconnectingToast => '再接続中…';

  @override
  String get gatewayReconnectTryAgain => '再試行';

  @override
  String get gatewayConnectedToast => '接続済み';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast => 'オフラインです。オンラインに戻るとFluxerは自動的に再接続します。';

  @override
  String get sessionExpiredToast => 'セッションの有効期限が切れました。もう一度サインインしてください。';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'アカウントは$dateに削除されます。それまでにサインインすると、削除はキャンセルされます。';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'アカウントの削除が予定されています。削除日までにサインインすると、削除はキャンセルされます。';

  @override
  String get accountDeletionImmediateNotice =>
      'アカウントを削除しています。アカウントにメールアドレスが登録されている場合は、完了時にメールでお知らせします。';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'アカウントを削除しています。';

  @override
  String get accountDisabledNotice =>
      'アカウントは無効になっています。使いたいときはいつでも、もう一度サインインしてください。';

  @override
  String splashStartupFailed(String error) {
    return '起動に失敗しました: $error';
  }

  @override
  String get retry => '再試行';

  @override
  String get splashConnectionLost => '接続が切れました';

  @override
  String get splashViewOnStatusPage => 'ステータスページで表示';

  @override
  String get splashConnectionIssuesPrompt => '接続に問題がありますか？';

  @override
  String get splashStatusPageLink => 'ステータスページ';

  @override
  String get splashReadIncident => 'インシデントを読む';

  @override
  String get splashIncidentHistory => 'インシデント履歴';

  @override
  String get nagbarLearnMore => '詳細はこちら';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'メンテナンスは$localizedTimeに予定されています。所要時間: $duration。';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'メンテナンス実施中です。所要時間: $duration。';
  }

  @override
  String get nagbarMaintenanceComplete => 'メンテナンスが完了しました。';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return '$displayNameさん、アカウントを登録してアクセス権を失わないようにしましょう。';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return '$displayNameさん、メールアドレスの確認をお願いします。';
  }

  @override
  String get verificationResendEmail => 'メールを再送';

  @override
  String get verificationEmailSent => '確認メールを送信しました。受信トレイをご確認ください。';

  @override
  String get verificationEmailRateLimited =>
      '確認メールの送信回数が多すぎます。しばらく待ってからもう一度お試しください。';

  @override
  String get nagbarOpenSettings => '設定を開く';

  @override
  String get systemPermissionSettingsTitle => '権限を有効にする';

  @override
  String get systemPermissionSettingsOpenSettings => '設定を開く';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productNameはマイクにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productNameはカメラにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productNameはフォトライブラリにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName は通知の送信権限がありません。デバイスの設定で有効にできます。';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'サブスクリプションの更新に失敗しましたが、$productName の特典は $graceDate まで引き続きご利用いただけます。今すぐ対応しないと、すべての特典を失います。';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productNameのサブスクリプションを更新できませんでした。$productNameの特典は$graceDateまで引き続きご利用いただけます。';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return '$productNameのサブスクリプションが期限切れになりました。特典を維持するには、今すぐ更新してください。';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productNameのサブスクリプションの有効期限が切れました。';
  }

  @override
  String get nagbarManageSubscription => 'サブスクリプションを管理';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullNameへようこそ。$productNameの特典を確認し、サブスクリプションを管理しましょう。';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName の機能を見る';
  }

  @override
  String get nagbarGiftInventoryOne => 'ギフトインベントリに新しいギフトコードが届いています。';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'ギフトインベントリに $count 件の新しいギフトコードがあります。';
  }

  @override
  String get nagbarViewGiftInventory => 'ギフトインベントリを見る';

  @override
  String get nagbarVisionaryMfa => 'Visionary アカウントを保護するために 2 要素認証を有効にしてください。';

  @override
  String get nagbarEnableMfa => '2段階認証を有効にする';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification => 'メッセージやメンションを見逃さないように、通知をオンにしましょう。';

  @override
  String get nagbarEnableNotifications => '通知をオンにする';

  @override
  String get email => 'メールアドレス';

  @override
  String get emailInvalid => '有効なメールアドレスを入力してください。';

  @override
  String get password => 'パスワード';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get logIn => 'ログイン';

  @override
  String get logInWithPasskey => 'パスキーでログイン';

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
          'サインインすると、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
      'terms': 'サインインすると、<terms>利用規約</terms>に同意したものとみなされます。',
      'other': 'サインインすると、<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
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
    return '$providerで続行';
  }

  @override
  String get organizationSsoProvider => '組織のシングルサインオンプロバイダーでサインインします。';

  @override
  String get failedToStartSso => 'SSOを開始できませんでした';

  @override
  String get ssoCancelled => 'SSOログインがキャンセルされました';

  @override
  String preferSso(String provider) {
    return 'SSOの使用を優先しますか？ $providerで続行してください。';
  }

  @override
  String get needAccountPrompt => 'アカウントが必要ですか？ ';

  @override
  String get register => '登録';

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
  String get orDivider => 'または';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ipAuthCheckEmail => 'メールを確認してください';

  @override
  String ipAuthDescription(String email) {
    return 'このログインを承認するためのリンクをメールで送信しました。$emailの受信トレイを開いてください。';
  }

  @override
  String get ipAuthConnectionLost => '接続が切れました';

  @override
  String get ipAuthConnectionLostDescription =>
      '承認を待っている間に接続が失われました。もう一度お試しください。';

  @override
  String get ipAuthLinkExpired => 'サインインリンクが期限切れました';

  @override
  String get ipAuthLinkExpiredDescription => 'この承認リンクは期限切れました。もう一度サインインしてください。';

  @override
  String get ipAuthResendEmail => 'メールを再送';

  @override
  String get ipAuthResent => '再送しました';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds秒';
  }

  @override
  String get back => '戻る';

  @override
  String get next => '次へ';

  @override
  String get create => '作成';

  @override
  String get mfaTitle => '2段階認証';

  @override
  String get mfaChooseMethod => '認証方法を選択してください';

  @override
  String get mfaMethodTotp => '認証アプリ';

  @override
  String get mfaMethodWebauthn => 'セキュリティキー / パスキー';

  @override
  String get mfaTotpDescription => '認証アプリの6桁のコードまたはバックアップコードのいずれかを入力してください。';

  @override
  String get mfaCodeLabel => 'コード';

  @override
  String get mfaTryAnotherMethod => '別の方法を試す';

  @override
  String get mfaPasskeyUnavailable =>
      'このインスタンスのパスキーはこのアプリでは使えません。また、アカウントにほかの認証方法がありません。代わりにウェブでサインインしてください。';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'セキュリティキー/パスキーを試す';

  @override
  String get mfaUseBackupCode => 'バックアップコードを使用';

  @override
  String get mfaUseAuthenticatorCode => '認証アプリのコードを使用';

  @override
  String get accountSelectorTitle => 'アカウントを選択';

  @override
  String get accountSelectorDescription => '続行するアカウントを選択するか、別のアカウントを追加してください。';

  @override
  String get accountAdd => 'アカウントを追加';

  @override
  String get accountRemoveDescription => 'このアカウントの保存済みセッションが削除されます。';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifierからサインアウトしますか？';
  }

  @override
  String get accountExpired => '期限切れ';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name のセッションの有効期限が切れました。もう一度ログインしてください。';
  }

  @override
  String get accountManageTitle => 'アカウントを管理';

  @override
  String get accountSwitchFailed => 'アカウントを切り替えられませんでした。もう一度お試しください。';

  @override
  String get profileTabMenuSwitchAccounts => 'アカウントを切り替える';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'ステータスを設定';

  @override
  String get statusOnlineStatusSection => 'オンライン状況';

  @override
  String get statusOnline => 'オンライン';

  @override
  String get statusIdle => 'アイドル状態';

  @override
  String get statusDnd => '応答不可';

  @override
  String get statusInvisible => 'オンライン状態を隠す';

  @override
  String get statusOffline => 'オフライン';

  @override
  String get statusUntilIChangeIt => '自分で変更するまで';

  @override
  String get statusDontClear => 'クリアしない';

  @override
  String get statusFor10Seconds => '10秒間';

  @override
  String get statusClearAfter10Seconds => '10秒';

  @override
  String get statusClearAfter15Minutes => '15分';

  @override
  String get statusClearAfter30Minutes => '30分';

  @override
  String get statusClearAfter1Hour => '1時間';

  @override
  String get statusClearAfter3Hours => '3時間';

  @override
  String get statusClearAfter4Hours => '4時間';

  @override
  String get statusClearAfter8Hours => '8時間';

  @override
  String get statusClearAfter24Hours => '24時間';

  @override
  String get statusClearAfter3Days => '3日間';

  @override
  String get statusDndDescription => 'デスクトップでは通知を受け取りません';

  @override
  String get statusInvisibleDescription => 'オフラインと表示されます';

  @override
  String get customStatusSetTitle => 'カスタムステータスを設定';

  @override
  String get customStatusCurrentHint => 'カスタムステータス';

  @override
  String get customStatusClear => 'カスタムステータスを削除';

  @override
  String get customStatusPlaceholder => 'いまどうしてる？';

  @override
  String get customStatusChooseEmoji => '絵文字を選択';

  @override
  String get customStatusClearAfter => '期限';

  @override
  String get customStatusSave => '保存';

  @override
  String get accountActive => '使用中のアカウント';

  @override
  String get signOut => 'サインアウト';

  @override
  String get suspendedTemporaryTitle => 'アカウントが停止されました';

  @override
  String get suspendedBannedTitle => 'アカウントは永久停止されています';

  @override
  String get suspendedClosedTitle => 'アカウントは閉鎖されています';

  @override
  String get suspendedWhatHappened => '措置の内容';

  @override
  String get suspendedWhy => '理由';

  @override
  String get suspendedHowWeDecided => '判断の経緯';

  @override
  String get suspendedHowToAppeal => '異議申し立ての方法';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'チームからのコメント: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return '決定ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'ルール: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return '判断が誤っていると思われる場合は、ユーザー名を記載して$emailまでメールでご連絡ください。';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return '判断が誤っていると思われる場合は、$deadlineまでに$emailへメールでご連絡ください。決定IDとユーザー名を記載してください。異議申し立ては無料で、1件ずつ担当者が確認します。';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return '判断が誤っていると思われる場合は、$deadlineまでに$emailへメールでご連絡ください。できればアカウントに登録されたメールアドレスから送信し、決定IDを記載してください。異議申し立ては無料で、1件ずつ担当者が確認します。';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'アカウントとデータの削除を依頼するには、アカウントに登録されたメールアドレスから$emailへメールを送ってください。';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'アカウントとデータの削除を依頼するには、ユーザー名を記載して$emailへメールを送ってください。';
  }

  @override
  String get suspendedBackToLogin => 'ログインに戻る';

  @override
  String get forgotPasswordTitle => 'パスワードをお忘れですか？';

  @override
  String get forgotPasswordDescription =>
      'メールアドレスを入力してください。パスワードをリセットするためのリンクをお送りします。';

  @override
  String get forgotPasswordSubmit => '再設定リンクを送信';

  @override
  String get forgotPasswordSentTitle => 'メールを確認してください';

  @override
  String get forgotPasswordSentDescription =>
      'パスワードリセットの手順をメールアドレス宛に送信しました。受信トレイを確認し、パスワードをリセットするためのリンクに従ってください。';

  @override
  String get forgotPasswordBackToLogin => 'ログインに戻る';

  @override
  String get resetPasswordTitle => '新しいパスワードを設定';

  @override
  String get resetPasswordDescription =>
      'リセットプロセスを完了するには、以下の新しいパスワードを入力してください。';

  @override
  String get resetPasswordNewPassword => '新しいパスワード';

  @override
  String get resetPasswordConfirm => '新しいパスワード（確認）';

  @override
  String get resetPasswordSubmit => 'パスワードをリセット';

  @override
  String get resetPasswordMismatch => 'パスワードが一致しません。';

  @override
  String get recoverAccountTitle => 'アカウントを復元する';

  @override
  String get recoverAccountDescription =>
      'ユーザー名とリカバリーキットのリカバリーキーを入力し、新しいパスワードを選択してください。';

  @override
  String get recoverAccountNoKit =>
      '復旧キットをお持ちでない場合、このインスタンスの管理者にパスワードリセットリンクを依頼してください。';

  @override
  String get recoveryKitTitle => 'リカバリーキット';

  @override
  String get recoveryKitCreatedDescription =>
      'パスワードを忘れた場合、このキットがアカウントに戻る唯一の方法です。パスワードマネージャーや印刷物など、安全な場所に保管してください。';

  @override
  String get recoveryKitReplacedDescription =>
      '古いリカバリーキットはもう使えません。新しいキットは安全な場所に保管してください。';

  @override
  String get recoveryKitRecoveredDescription =>
      'パスワードがリセットされました。以前のリカバリーキットはもう使えません。新しいキットは安全な場所に保管してください。';

  @override
  String get recoveryKitWarning => 'このキーを持つ人は誰でもパスワードをリセットできます。絶対に共有しないでください。';

  @override
  String get recoveryKitKeyLabel => 'リカバリーキー';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName のリカバリーキット';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'このページは安全な場所に保管してください。パスワードを忘れた場合、アカウントに再度アクセスするために使用できます。このリカバリーキーを持つ人は誰でもパスワードをリセットできるため、絶対に共有しないでください。';

  @override
  String get recoveryKitInstanceLabel => 'インスタンス';

  @override
  String get recoveryKitCreatedAtLabel => '作成日';

  @override
  String get recoveryKitQrCaption => '詳細が入力された復旧ページを開くにはスキャンしてください。';

  @override
  String get recoveryKitStepsTitle => 'アカウントを復元する方法';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl にアクセスするか、QR コードをスキャンしてください。';
  }

  @override
  String get recoveryKitStepEnter => 'ユーザー名とこのリカバリーキーを入力してください。';

  @override
  String get recoveryKitStepPassword =>
      '新しいパスワードを選択してください。新しいリカバリーキットが発行され、このキットは無効になります。';

  @override
  String get recoveryKitBackupCodesTitle => '2段階認証のバックアップコード';

  @override
  String get recoveryKitBackupCodesNote => '各コードは、認証アプリの代わりとして一度だけ使用できます。';

  @override
  String get recoveryKitBackupCodesFailed => 'バックアップコードを読み込めませんでした。';

  @override
  String get recoveryKitIncludeBackupCodes => '保存する画像に二要素認証のバックアップコードを含める';

  @override
  String get recoveryKitCopy => 'コピー';

  @override
  String get recoveryKitCopied => 'リカバリーキーをコピーしました';

  @override
  String get recoveryKitSaveImage => '画像を保存';

  @override
  String get recoveryKitSaved => 'リカバリーキットを保存しました';

  @override
  String get recoveryKitSavedToPhotos => 'リカバリーキットを写真に保存しました';

  @override
  String get recoveryKitSaveFailed =>
      'リカバリーキットを保存できませんでした。もう一度試すか、代わりにキーをコピーしてください。';

  @override
  String get recoveryKitAcknowledge => 'リカバリーキットは安全な場所に保管しました';

  @override
  String get recoveryKitCreateFailed =>
      'リカバリーキットを作成できませんでした。後でアカウント設定から作成できます。';

  @override
  String get recoveryKitSectionTitle => 'リカバリーキット';

  @override
  String get recoveryKitSectionDescription => 'パスワードを忘れた場合にリセットできます。';

  @override
  String get recoveryKitNone => 'リカバリーキットがまだありません';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$timeに作成';
  }

  @override
  String get recoveryKitCreate => 'リカバリーキットを作成';

  @override
  String get recoveryKitCreateNew => '新しいキットを作成';

  @override
  String get recoveryKitReplaceTitle => '新しいリカバリーキットを作成しますか？';

  @override
  String get recoveryKitReplaceDescription => '新しいキットが作成されると、現在のキットは機能しなくなります。';

  @override
  String get recoveryKitReminderTitle => 'リカバリーキットを保存';

  @override
  String get recoveryKitReminderBody =>
      'メールアドレスが登録されていません。パスワードを忘れた場合、リカバリーキットが唯一の復旧手段となります。わずか1分で作成できます。';

  @override
  String get registerUsernameSignInHint => 'このユーザー名でサインインします。覚えやすいものを選択してください。';

  @override
  String get registerUsernameTaken => 'このユーザー名は既に使用されています';

  @override
  String get registerUsernameAvailable => 'このユーザー名は利用可能です';

  @override
  String get claimAccountUsernameDescription =>
      'ユーザー名とパスワードを選んでアカウントを申請してください。これらでサインインするので、覚えておけるものを選びましょう。';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'アカウントはまだ請求されていません。ユーザー名とパスワードがないと、他のデバイスからサインインできなくなり、アカウントへのアクセスを失う可能性があります。今すぐアカウントを請求して保護してください。';

  @override
  String get registerTitle => 'アカウントを作成';

  @override
  String get registerDisplayName => '表示名（任意）';

  @override
  String get registerDisplayNameHint => 'なんて呼ばれたいですか？';

  @override
  String get registerUsername => 'ユーザー名（任意）';

  @override
  String get registerUsernameHint => '空欄にするとランダムなユーザー名が設定されます';

  @override
  String get registerUsernameTagHint => '一意性を確保するため、4桁のタグが自動的に追加されます';

  @override
  String get registerDateOfBirth => '生年月日';

  @override
  String get registerDateOfBirthDone => '完了';

  @override
  String get registerDateOfBirthNotSet => '未設定';

  @override
  String get registerMonth => '月';

  @override
  String get registerDay => '日';

  @override
  String get registerYear => '年';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意します',
      'terms': '<terms>利用規約</terms>に同意します',
      'other': '<privacy>プライバシーポリシー</privacy>に同意します',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'このインスタンスは不快なコンテンツや迷惑なユーザーを一切許容しないこと、そして管理者がこれらのルールに違反するコンテンツやアカウントを削除できることに同意します。';

  @override
  String get registerConfirmPassword => 'パスワード（確認）';

  @override
  String get registerSubmit => 'アカウント作成';

  @override
  String get registerHaveAccount => 'すでにアカウントをお持ちですか？ ';

  @override
  String get registerPendingApproval => 'アカウント申請は承認待ちです。管理者が承認するとサインインできます。';

  @override
  String get registerClosed =>
      '現在、登録は停止されています。アカウントを作成するには、管理者から受け取った登録リンクを使用してください。';

  @override
  String get passkeyNoCredentials =>
      'このアプリのパスキーが見つかりませんでした。代わりにメールとパスワードでログインしてください。';

  @override
  String get passkeyNoCredentialsForAccount =>
      'このデバイスにはこのアカウントのパスキーがありません。パスキーを保存したデバイスまたはパスワードマネージャーを使用してください。';

  @override
  String get passkeyDeviceNotSupported => 'このデバイスではパスキーはサポートされていません。';

  @override
  String get passkeyDomainNotAssociated =>
      'このアプリのパスキーが設定されていません。代わりにメールとパスワードでログインしてください。';

  @override
  String get passkeyTimeout => 'パスキー認証がタイムアウトしました。もう一度お試しください。';

  @override
  String get passkeyFailed => 'パスキー認証に失敗しました。もう一度お試しください。';

  @override
  String get errorUnableToCreateAccount => 'アカウントを作成できませんでした。もう一度お試しください。';

  @override
  String get errorUnableToSignIn => '現在サインインできません。もう一度お試しください。';

  @override
  String get errorServiceUnavailable =>
      'このインスタンスは一時的に利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get errorInvalidEmailOrPassword => 'メールアドレスまたはパスワードが無効です。';

  @override
  String get errorInvalidUsernameOrPassword => 'ユーザー名またはパスワードが正しくありません。';

  @override
  String get errorUnableToSendResetLink => 'リセットリンクを送信できませんでした。もう一度お試しください。';

  @override
  String get errorUnableToResetPassword => 'パスワードをリセットできませんでした。もう一度お試しください。';

  @override
  String get embedInviteJoin => 'コミュニティに参加';

  @override
  String get embedInviteGoTo => 'コミュニティへ';

  @override
  String embedInviteOnline(String count) {
    return '$count オンライン';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount メンバー';
  }

  @override
  String get embedInviteUnknownTitle => '不明な招待';

  @override
  String get embedInviteUnknownSubtitle => '新しい招待をリクエストしてみてください。';

  @override
  String get embedInviteUnavailable => '招待は利用できません';

  @override
  String get embedInviteJoinGroup => 'グループに参加';

  @override
  String get embedInviteAlreadyJoined => '参加済み';

  @override
  String get embedInviteDisabled => '招待が無効です';

  @override
  String get embedInvitePaused => 'このコミュニティへの招待は一時停止されています。';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productNameがレイドの可能性を検出したため、現在新しいユーザーは参加できません。';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'このコミュニティは現在、招待を一時停止しています。後でもう一度お試しください。';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productNameがこのコミュニティで潜在的なレイドを検出しました。招待は一時停止されているため、現在新しいユーザーは参加できません。';
  }

  @override
  String get inviteAcceptTitle => '招待されています';

  @override
  String get inviteAcceptJoinButton => 'コミュニティに参加';

  @override
  String get inviteAcceptGoToButton => 'コミュニティへ';

  @override
  String get inviteAcceptInvitesPaused => '招待は一時停止中';

  @override
  String get inviteAcceptNotFoundTitle => '招待が無効です';

  @override
  String get inviteAcceptNotFoundDescription => 'この招待は期限切れか無効になっている可能性があります。';

  @override
  String get invalidDeepLinkTitle => 'リンクを開けませんでした';

  @override
  String get invalidDeepLinkDescription =>
      'このリンクは壊れているか、ウェブでのみ利用可能か、アクセス権がない可能性があります。リンクを確認して、もう一度お試しください。';

  @override
  String get invalidDeepLinkGoHomeButton => 'ホームへ';

  @override
  String get inviteAcceptJoinGroupButton => 'グループに参加';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName さんからグループDMへの招待がありました';
  }

  @override
  String get inviteAcceptSomeone => '不明なユーザー';

  @override
  String get mentionUnknownChannel => '不明なチャンネル';

  @override
  String get channelAccessDeniedTitle => 'チャンネルへのアクセスが拒否されました';

  @override
  String get channelAccessDeniedDescription => 'このメッセージが送信されたチャンネルにアクセスできません。';

  @override
  String get messageJumpLinkNoAccess => 'アクセス権がありません';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => '共有テーマ';

  @override
  String get embedThemeWebOnly => 'テーマはウェブ版またはデスクトップ版でのみインポートできます。';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'ビジョナリー（$productName無期限）';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間 $productName',
      one: '1日間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間 $productName',
      one: '1週間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月間 $productName',
      one: '1か月間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年間の$productName',
      one: '1年間の$productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return '$creatorTagさんから';
  }

  @override
  String get embedGiftClaimHelp => 'クリックしてギフトを受け取りましょう！';

  @override
  String get embedGiftAlreadyRedeemed => '使用済み';

  @override
  String get embedGiftClaimAccountHelp => 'ギフトを受け取るにはアカウントを登録してください。';

  @override
  String get embedGiftClaim => 'ギフトを受け取る';

  @override
  String get embedGiftClaimAccount => 'アカウントを登録して受け取る';

  @override
  String get embedGiftUnknownTitle => '不明なギフト';

  @override
  String get embedGiftUnknownSubtitle => 'このギフトコードは無効であるか、すでに受け取り済みです。';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productNameサブスクリプションを有効にするために、ギフトを受け取ってください！';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'このギフトはすでに受け取り済みです。';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'このギフトはiOSアプリでは受け取れません。デスクトップアプリで受け取れます。';

  @override
  String get giftAcceptMaybeLater => 'また今度';

  @override
  String get giftRedeemedToast => 'ギフトを引き換えました！';

  @override
  String get giftRedeemInvalidTitle => '無効なギフトコード';

  @override
  String get giftRedeemInvalidMessage => 'このコードは無効であるか、既に使用されています。';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'ギフトはすでに引き換え済みです';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'このコードは既に使用されています。';

  @override
  String get giftRedeemNotFoundTitle => 'ギフトが見つかりません';

  @override
  String get giftRedeemNotFoundMessage => 'このコードは存在しません。';

  @override
  String get giftRedeemFailedTitle => 'ギフトの引き換えに失敗しました';

  @override
  String get giftRedeemFailedMessage => 'ギフトを引き換えられませんでした。もう一度お試しください。';

  @override
  String get giftVisionaryCannotRedeemTitle => 'このギフトは引き換えられません';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'ビジョナリーアカウントでは、Plutoniumギフトを交換できません。代わりに、リンクをコピーして友達と共有してください。';

  @override
  String get giftCopyLink => 'ギフトリンクをコピー';

  @override
  String get privacySettings => 'プライバシー設定';

  @override
  String get privacyDirectMessages => 'ダイレクトメッセージ';

  @override
  String get privacyDirectMessagesDescription =>
      'このコミュニティの他のメンバーからのダイレクトメッセージを許可する';

  @override
  String get privacyBotDirectMessages => 'ボットからのダイレクトメッセージ';

  @override
  String get privacyBotDirectMessagesDescription =>
      'このコミュニティのボットからのダイレクトメッセージを許可する';

  @override
  String get privacyMutualDmsDisabled =>
      'コミュニティ管理者は、このコミュニティ内での相互メンバーのみからのダイレクトメッセージの受信を無効にしました。';

  @override
  String get communityDebug => 'コミュニティデバッグ';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get notificationSettings => '通知設定';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildNameをミュート';
  }

  @override
  String get notificationMuteDescription =>
      'コミュニティをミュートすると、メンションされない限り、未読インジケーターや通知が表示されなくなります';

  @override
  String get notificationCommunitySettings => 'コミュニティの通知設定';

  @override
  String get notificationAllMessages => 'すべてのメッセージ';

  @override
  String get notificationOnlyMentions => 'メンションのみ';

  @override
  String get notificationNothing => 'なし';

  @override
  String get notificationSuppressEveryone => '@everyone および @here のメンションを抑制する';

  @override
  String get notificationSuppressRoles => 'すべてのロールメンションを抑制';

  @override
  String get notificationMobilePush => 'モバイルプッシュ通知';

  @override
  String get notificationOverrides => '通知の個別設定';

  @override
  String get notificationSelectChannel => 'チャンネルまたはカテゴリを選択';

  @override
  String get notificationOnlyAtMentions => 'メンションのみ';

  @override
  String get notificationMuteChannel => 'チャンネルをミュート';

  @override
  String get notificationUnmuteChannel => 'チャンネルのミュートを解除';

  @override
  String get notificationUseCategoryDefault => 'カテゴリのデフォルト設定を使用';

  @override
  String get notificationUseCommunityDefault => 'コミュニティのデフォルトを使用';

  @override
  String get notificationNoCategory => 'カテゴリなし';

  @override
  String get dmMarkAsRead => '既読にする';

  @override
  String get dmMuteConversation => 'DMをミュート';

  @override
  String get dmUnmuteConversation => 'DMのミュートを解除';

  @override
  String get dmPinDm => 'DMをピン留め';

  @override
  String get dmUnpinDm => 'DMのピン留めを解除';

  @override
  String get dmAlwaysShowInSidebar => '常にサイドバーに表示';

  @override
  String get dmRemoveFromAlwaysShown => '常に表示から削除';

  @override
  String get dmCloseDm => 'DMを閉じる';

  @override
  String get dmCloseDmConfirmTitle => 'DMを閉じる';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$usernameさんとのDMを閉じますか？後でいつでも再開できます。';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'この会話の自分のメッセージを削除しますか？';

  @override
  String get dmDeleteMyMessagesDescription =>
      'この会話であなたが送信したすべてのメッセージが完全に削除されます。この操作は元に戻せません。';

  @override
  String get dmCopyChannelId => 'チャンネルIDをコピー';

  @override
  String get dmChannelIdCopied => 'チャンネルIDをコピーしました';

  @override
  String get dmCopyUserId => 'ユーザーIDをコピー';

  @override
  String get dmUserIdCopied => 'ユーザーIDをコピーしました';

  @override
  String get dmViewProfile => 'プロフィールを見る';

  @override
  String get dmVoiceCall => '音声通話を開始';

  @override
  String get incomingVoiceCallTitle => '着信ボイスコール';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => '応答';

  @override
  String get incomingVoiceCallDecline => '拒否';

  @override
  String get incomingVoiceCallLabel => '着信';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => '無視';

  @override
  String get directVoiceCallNotEligible =>
      'この通話は現在開始できません。しばらくしてからもう一度お試しください。';

  @override
  String get voiceJoinCallFailed => 'この通話に接続できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get voiceJoinIncomingCallFailed =>
      'この通話に参加できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'サーバーへのこの通話の更新に失敗しました。接続を確認して、もう一度お試しください。';

  @override
  String get dmAddNote => 'メモを追加';

  @override
  String get dmEditGroup => 'グループを編集';

  @override
  String get dmInviteToCommunity => 'コミュニティに招待';

  @override
  String get dmBlock => 'ブロック';

  @override
  String get dmLeaveGroup => 'グループを退出';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityNameへの招待を送信しました';
  }

  @override
  String get dmInviteSendFailed => '招待を送信できませんでした。もう一度お試しください。';

  @override
  String dmGroupMemberCount(int count) {
    return '$count人';
  }

  @override
  String get dmMuteFor15Min => '15分間';

  @override
  String get dmMuteFor30Min => '30分間';

  @override
  String get dmMuteFor1Hour => '1時間';

  @override
  String get dmMuteFor3Hours => '3時間';

  @override
  String get dmMuteFor4Hours => '4時間';

  @override
  String get dmMuteFor8Hours => '8時間';

  @override
  String get dmMuteFor24Hours => '24時間';

  @override
  String get dmMuteFor3Days => '3日間';

  @override
  String get dmMuteForever => '自分でオンにするまで';

  @override
  String get dmPinGroupDm => 'グループDMをピン留め';

  @override
  String get dmUnpinGroupDm => 'グループDMのピン留めを解除';

  @override
  String get dmUnnamedGroup => '名前のないグループ';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedNameのグループ';
  }

  @override
  String get dmChangeFriendNickname => '友達のニックネームを変更';

  @override
  String get dmRemoveFriend => '友達から削除';

  @override
  String get dmAddFriend => '友達に追加';

  @override
  String get dmAcceptFriendRequest => '友達リクエストを承認';

  @override
  String get dmIgnoreFriendRequest => '友達リクエストを無視';

  @override
  String get dmFriendRequestSent => '友達リクエストを送信しました';

  @override
  String get dmUnblock => 'ブロックを解除';

  @override
  String get dmDebugUser => 'ユーザーをデバッグ';

  @override
  String get dmDebugChannel => 'チャンネルをデバッグ';

  @override
  String get dmDebugCategory => 'カテゴリーをデバッグ';

  @override
  String get dmPinned => 'DMをピン留めしました';

  @override
  String get dmUnpinned => 'DMのピン留めを解除しました';

  @override
  String get dmMuted => 'DMをミュートしました';

  @override
  String get dmUnmuted => 'DMのミュートを解除しました';

  @override
  String get dmRemoveFriendConfirmTitle => '友達から削除';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$usernameさんをフレンドから削除しますか？';
  }

  @override
  String get dmBlockConfirmTitle => 'ユーザーをブロック';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$usernameさんをブロックしますか？メッセージやフレンドリクエストを送れなくなります。';
  }

  @override
  String get dmFriendRequestSentToast => '友達リクエストを送信しました';

  @override
  String get dmAddFriends => '友達を追加';

  @override
  String get addFriendSheetTitle => '友達に追加';

  @override
  String get addFriendUsernameLabel => '相手のユーザー名';

  @override
  String get addFriendSendRequest => 'リクエストを送信';

  @override
  String get addFriendNoUserFound => 'そのユーザー名を持つユーザーは見つかりませんでした。';

  @override
  String get addFriendInvalidUsername => '有効なユーザー名（ユーザー名#0000）を入力してください。';

  @override
  String get addFriendOutgoingSuccess => '友達リクエストを送信しました';

  @override
  String get addFriendClaimTitle => 'アカウントを登録';

  @override
  String get addFriendClaimDescription => '友達リクエストを送信するにはアカウントを登録してください。';

  @override
  String get addFriendVerifyTitle => 'メールアドレスを確認';

  @override
  String get addFriendVerifyDescription => '友達リクエストを送信する前に、メールアドレスの確認が必要です。';

  @override
  String get addFriendVerifyEmail => 'メールアドレスを確認';

  @override
  String addFriendIncomingRequests(int count) {
    return '受信したフレンドリクエスト ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return '送信済みフレンドリクエスト ($count)';
  }

  @override
  String get addFriendIncomingStatus => '受信した友達リクエスト';

  @override
  String get addFriendOutgoingStatus => '友達リクエストを送信しました';

  @override
  String get addFriendViewProfile => 'プロフィールを見る';

  @override
  String get addFriendAccept => '承認';

  @override
  String get addFriendIgnore => '無視';

  @override
  String get addFriendAcceptTitle => '友達リクエストを承認';

  @override
  String get addFriendIgnoreTitle => '友達リクエストを無視';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userNameからの友達リクエストを承認しますか？';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayNameからの友達リクエストを無視しますか？';
  }

  @override
  String get addFriendCancelRequest => 'リクエストをキャンセル';

  @override
  String get addFriendCancelRequestFailed =>
      '友達リクエストをキャンセルできませんでした。もう一度お試しください。';

  @override
  String get addFriendNotAcceptingRequests => '現在、相手は友達リクエストを受け付けていません。';

  @override
  String get addFriendUnblockFirst => '友達リクエストを送信するには、まずブロックを解除してください。';

  @override
  String get addFriendCannotSendToSelf => '自分に友達リクエストを送信することはできません。';

  @override
  String get addFriendAlreadyFriends => 'このユーザーとはすでに友達です。';

  @override
  String get addFriendClaimToSend => '友達リクエストを送信するには、アカウント登録を完了してください。';

  @override
  String get addFriendVerifyToSend => '友達リクエストを送信する前にメールアドレスを確認してください。';

  @override
  String get addFriendFriendsListFull =>
      '友達リストが上限に達しているか、相手の友達リストが上限に達しています。誰かを削除してから、もう一度お試しください。';

  @override
  String get addFriendSendFailedTitle => '友達リクエストを送信できませんでした';

  @override
  String get addFriendSendFailedMessage => '友達リクエストを送信できませんでした。もう一度お試しください。';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'システム';

  @override
  String get userTagOp => '投稿者';

  @override
  String get emojiSearchPlaceholder => 'ぴったりの絵文字を見つけよう';

  @override
  String get emojiSearchEmpty => '検索に一致する絵文字はありません';

  @override
  String get emojiAutocompleteDefaultLabel => 'デフォルトの絵文字';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'これは$productNameのデフォルトの絵文字です。';
  }

  @override
  String get emojiInfoCustomGuildDescription => 'この絵文字はコミュニティのものです。どこでも使えます。';

  @override
  String get emojiInfoCustomUnknownDescription => 'これはコミュニティのカスタム絵文字です。';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'これはコミュニティのカスタム絵文字です。この絵文字を使うには、作者に招待をリクエストしてください。';

  @override
  String get emojiInfoFromHeader => 'この絵文字は〜から来ています';

  @override
  String get emojiInfoDiscoverableCommunity => '「探索」に掲載中';

  @override
  String get emojiInfoPrivateCommunity => '非公開コミュニティ';

  @override
  String get emojiInfoVerifiedCommunity => '認証済みコミュニティ';

  @override
  String get emojiFrequentlyUsed => 'よく使うもの';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'スタンプ';

  @override
  String get emojiTabEmojis => '絵文字';

  @override
  String get gifPickerSearch => 'GIFを検索';

  @override
  String get gifPickerSearchKlipy => 'Klipyを検索';

  @override
  String get gifPickerSearchTenor => 'Tenorを検索';

  @override
  String get gifPickerFavorites => 'お気に入り';

  @override
  String get gifPickerFavoritesEmptyTitle => 'お気に入りのGIFはまだありません';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'トレンドGIF';

  @override
  String get gifPickerNoResultsTitle => '検索結果なし';

  @override
  String get gifPickerNoResultsDescription => '別の検索ワードを試す';

  @override
  String get gifPickerLoadFailedTitle => 'GIFを読み込めませんでした';

  @override
  String get gifPickerLoadFailedBody => '接続を確認して、もう一度お試しください。';

  @override
  String get emojiCategoryPeople => 'ユーザー';

  @override
  String get emojiCategoryNature => '自然';

  @override
  String get emojiCategoryFood => '食べ物・飲み物';

  @override
  String get emojiCategoryActivity => 'アクティビティ';

  @override
  String get emojiCategoryTravel => '旅行・場所';

  @override
  String get emojiCategoryObjects => '物';

  @override
  String get emojiCategorySymbols => '記号';

  @override
  String get emojiCategoryFlags => '旗';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutoniumで$emojiCount個の絵文字を$communityCount個のコミュニティからアンロック。';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => '今後表示しない';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'カスタム絵文字$count個',
      one: 'カスタム絵文字1個',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コミュニティ$count個',
      one: 'コミュニティ1個',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'ぴったりのスタンプを見つけよう';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => '使えるスタンプがありません';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'スタンプのあるコミュニティに参加すると、ここで使えるようになります。';

  @override
  String get stickerPickerEmptyHereTitle => '使えるスタンプがありません';

  @override
  String get stickerPickerEmptyHereBody => 'この会話で使えるスタンプはありません。';

  @override
  String get stickerPickerNoResultsTitle => 'スタンプが見つかりませんでした';

  @override
  String get stickerPickerNoResultsBody => '別のキーワードで検索してみてください。';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutoniumで$communityCountの$stickerCountをアンロック。';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スタンプ$count個',
      one: 'スタンプ1個',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => '外部リンクの警告';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productNameから移動します';
  }

  @override
  String get externalLinkWarningDescription => '外部リンクは危険な場合があります。ご注意ください。';

  @override
  String get externalLinkWarningDestinationUrl => 'リンク先URL:';

  @override
  String get externalLinksSectionTitle => '外部リンク';

  @override
  String get externalLinksSectionDescription => '外部リンク警告の処理方法を設定します。';

  @override
  String get externalLinkWarningTrustPrefix => '常に信頼する ';

  @override
  String get externalLinkWarningTrustSuffix => ' — 次回からこの警告をスキップ';

  @override
  String get externalLinkVisitSite => 'サイトへ移動';

  @override
  String get externalLinkTrustAllLabel => 'すべての外部リンクを信頼する';

  @override
  String get externalLinkStripTrackingLabel => 'URLからトラッキングパラメーターを削除';

  @override
  String get externalLinkStripTrackingDescription =>
      '送信するメッセージ内のURLからトラッキングパラメーター（utm_source、fbclid、gclidなど）を自動的に削除します。リンクは相手に届く前にクリーンアップされます。';

  @override
  String get externalLinkTrustAllConfirmTitle => 'すべての外部リンクを信頼しますか？';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'すべての外部リンクを信頼し、ドメインごとの警告をスキップします。既存の信頼済みドメインは上書きされます。セキュリティが低下します。';

  @override
  String get externalLinkTrustAllConfirmAction => 'すべて信頼';

  @override
  String get externalLinkStopTrustingAllTitle => 'すべてのリンクの信頼を解除しますか？';

  @override
  String get externalLinkStopTrustingAllDescription =>
      '外部リンクの警告が再度表示されます。信頼できるドメインは個別に追加する必要があります。';

  @override
  String get externalLinkStopTrustingAllAction => '「すべて信頼」を無効にする';

  @override
  String get externalLinkTrustedAllDescription =>
      'すべての外部リンクは信頼済みです。警告は表示されません。';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count件の信頼済みドメインがあります。外部リンクにアクセスしたときにチェックボックスをオンにして、さらに追加してください。';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      '有効にすると、外部リンクの警告は表示されません。これは安全性が低くなります。';

  @override
  String get imageFileTooLarge => '画像ファイルが大きすぎます。10MB未満のファイルを選択してください。';

  @override
  String get animatedAvatarsRequirePlutonium => 'アニメーションアバターにはPlutoniumが必要です';

  @override
  String get animatedBannersRequirePlutonium => 'アニメーションバナーにはPlutoniumが必要です';

  @override
  String get animatedAvifNotSupported => 'アニメーションAVIFはサポートされていません';

  @override
  String get animatedAvifNotSupportedBody =>
      'アニメーションAVIFファイルの切り抜きと回転はまだサポートされていません。続行すると、元の形式でアップロードされます。';

  @override
  String get uploadAsIs => 'そのままアップロード';

  @override
  String get croppingAnimatedNotSupported =>
      'アニメーション画像の切り抜きはまだサポートされていません。元のアップロードが使用されます。';

  @override
  String get cropAvatar => 'アバターを切り抜き';

  @override
  String get cropBanner => 'バナーを切り抜き';

  @override
  String get skip => 'スキップ';

  @override
  String get crop => '切り抜く';

  @override
  String get cropTouchHint => 'ピンチでズーム、ドラッグで位置を調整';

  @override
  String get cropMouseHint => '角をドラッグしてサイズ変更、内側をドラッグして移動';

  @override
  String get changeYourFluxerTag => 'ユーザー名を変更';

  @override
  String get fluxerTagDescriptionBase =>
      'ユーザー名に使用できるのは、文字（a-z、A-Z）、数字（0-9）、アンダースコアのみです。大文字・小文字は区別されません。';

  @override
  String get fluxerTagDescriptionVisionary =>
      'ユーザー名は、文字（a-z、A-Z）、数字（0-9）、およびアンダースコアのみを含むことができます。ユーザー名は大文字と小文字を区別しません。#0000から#9999までの任意の4桁のタグを選択できます。';

  @override
  String get fluxerTagDescriptionPremium =>
      'ユーザー名は、文字（a-z、A-Z）、数字（0-9）、およびアンダースコアのみを含むことができます。ユーザー名は大文字と小文字を区別しません。#0001から#9999までの任意の4桁のタグを選択できます。';

  @override
  String validationLengthRange(int min, int max) {
    return '$minから$max文字の間';
  }

  @override
  String get validationAllowedChars => '半角英数字とアンダースコア (_) のみ使用できます';

  @override
  String get fluxerTagAlreadyTaken => 'ユーザー名は既に使用されています';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'ユーザー名 $username#$discriminatorは既に使用されています。続行すると、ディスクリミネータは自動的に再ロールされます。';
  }

  @override
  String get customTagIsTemporary => 'カスタムタグは一時的です';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'カスタムの4桁タグは、Plutoniumサブスクリプションがアクティブな間のみ利用可能です。サブスクリプションが$dateに期限切れになると、3日間の猶予期間の後、タグはランダムに割り当てられた番号に戻ります。';
  }

  @override
  String get customTagTemporaryBody =>
      'カスタムの4桁タグは、Plutoniumサブスクリプションがアクティブな間のみ利用可能です。サブスクリプションが期限切れになると、3日間の猶予期間の後、タグはランダムに割り当てられた番号に戻ります。';

  @override
  String get iUnderstandContinue => '理解しました、続行';

  @override
  String get premiumWarningPendingDiscriminator =>
      'このユーザー名、Plutoniumサブスクリプションが終了したときにカスタムの4桁タグはランダムな番号に戻ります。サブスクリプションの更新に失敗した場合、タグが変更される前に3日間の猶予期間があります。';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'カスタムの4桁タグ（#$discriminator）は、Plutoniumサブスクリプションがアクティブな間有効です。サブスクリプションが終了するか、3日間の猶予期間後に更新に失敗した場合、タグはランダムな番号に戻ります。';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '4桁のタグをカスタマイズするか、ユーザー名を変更するときに保持してください';

  @override
  String get fluxerTagUpdated => 'ユーザー名を更新しました';

  @override
  String get fluxerTagUpdateFailed => 'ユーザー名。もう一度お試しください。';

  @override
  String get continueAction => '続行';

  @override
  String get profileCustomizationTitle => 'プロフィールをカスタマイズ';

  @override
  String get profileCustomizationDescription => 'プロフィールを編集して、ライブプレビューを確認';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get claimAccountToChangeFluxerTag => 'アカウントを登録してユーザー名を変更';

  @override
  String get changeFluxerTag => 'ユーザー名を変更';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Plutoniumを使って、お好みの4桁のタグ（#$discriminator）にカスタマイズ';
  }

  @override
  String get changeUsernameAndTagHint => 'ユーザー名と4桁のタグを変更';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'カスタムタグ（#$discriminator）はPlutoniumサブスクリプションに紐づいています。期限が切れるとランダムなタグに戻ります。';
  }

  @override
  String get displayNameLabel => '表示名';

  @override
  String get pronounsLabel => '代名詞';

  @override
  String get avatarLabel => 'アバター';

  @override
  String get changeAvatar => 'アバターを変更';

  @override
  String get removeAvatar => 'アバターを削除';

  @override
  String get avatarDescription => 'PNG、JPEG、WebP、GIF。最大10MB。推奨：512×512px';

  @override
  String get bannerLabel => 'バナー';

  @override
  String get changeBanner => 'バナーを変更';

  @override
  String get removeBanner => 'バナーを削除';

  @override
  String get bannerDescription => 'PNG、JPEG、WebP、GIF。最大10MB。最小：960×540px（16:9）';

  @override
  String get accentColorLabel => 'アクセントカラー';

  @override
  String get accentColorDescription => 'プロフィール上の枠線とバナーの色をカスタマイズします';

  @override
  String get aboutMeLabel => '自己紹介';

  @override
  String get aboutMeHelperText => 'リンク、絵文字、マークダウンが使えます。';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => '絵文字';

  @override
  String get profileBadgesSettingsTitle => 'バッジ';

  @override
  String get profileBadgesSettingsDescription => 'プロフィールで他の人に表示するバッジを選べます。';

  @override
  String get profileBadgesSettingsEmpty => 'まだバッジがありません。';

  @override
  String get profileBadgesSettingsLoadFailed => 'バッジを読み込めませんでした。';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'プロフィールに$badgeLabelを表示';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'すべてのバッジを表示';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほかに+$count個のバッジ、すべて表示',
      one: 'ほかに+$count個のバッジ、すべて表示',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Visionaryバッジが表示されていて、サブスクリプションとして表示していない場合にのみ表示されます。';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutoniumバッジのプライバシー';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutoniumバッジが他者にどのように表示されるかを制御';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutoniumバッジを完全に非表示';

  @override
  String get hidePlutoniumBadgeDescription => 'Plutoniumバッジを他のユーザーから完全に非表示にする';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium購入日を非表示';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium購入日（$date）を非表示';
  }

  @override
  String get hidePurchaseDateDescription => 'Plutoniumを最初に購入した日付をバッジから削除';

  @override
  String get maskVisionaryAsSubscription => 'Visionaryをサブスクリプションとして表示';

  @override
  String get maskVisionaryDescription => 'Visionaryを通常のサブスクリプションとして表示する';

  @override
  String get hideVisionaryIdBadge => 'Visionary IDバッジを非表示';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary IDバッジ（#$sequence）を非表示';
  }

  @override
  String get hideVisionaryIdDescription => 'Visionary IDバッジを削除';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass取得日: $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'プロフィールにバッジを表示';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassNameを手に入れた時期を非表示にする';
  }

  @override
  String get operatorPassHideCount => 'Operator Passの枚数を非表示にする';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG、PNG、WebP。最大10MB。推奨：512×512px。アニメーションアバター（GIF）にはPlutoniumが必要です。';

  @override
  String get bannerPlutoniumUpsell =>
      '静止画またはアニメーションバナー画像でプロフィールをカスタマイズして目立たせましょう。';

  @override
  String get getPlutonium => 'Plutoniumを入手';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere => 'このバージョンのアプリではPlutoniumを購入できません。';

  @override
  String get profilePreviewLabel => 'プレビュー';

  @override
  String get profilePreviewMessage => 'メッセージ';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productNameのメンバー登録日';
  }

  @override
  String get unclaimedAccountTitle => '未登録アカウント';

  @override
  String get unclaimedAccountDescription =>
      'アカウントはまだ請求されていません。メールアドレスとパスワードがないと、アクセスを失う可能性があります。今すぐアカウントを請求して保護してください。';

  @override
  String get claimAccount => 'アカウントを登録';

  @override
  String get profileTypeLabel => 'プロフィールタイプ';

  @override
  String get profileTypeGlobal => 'グローバルプロフィール';

  @override
  String get profileTypeGuildDescription =>
      'コミュニティごとのプロフィールを編集中です。このプロフィールはこのコミュニティ内でのみ表示され、グローバルプロフィールよりも優先されます。';

  @override
  String get communityNicknameLabel => 'コミュニティニックネーム';

  @override
  String get perGuildPremiumUpsellText =>
      'バナー、アクセントカラー、自己紹介をコミュニティごとにカスタマイズするには、Plutoniumが必要です。コミュニティでのニックネーム、アバター、代名詞は、どなたでも無料で利用できます。アニメーションアバターにはPlutoniumが必要です。';

  @override
  String get avatarModeInherit => 'グローバルプロフィールを使用';

  @override
  String get avatarModeCustom => 'カスタム画像を使用';

  @override
  String get avatarModeUnset => '表示しない';

  @override
  String get profileSavedToast => 'プロフィールを更新しました';

  @override
  String get sudoTitle => '本人確認';

  @override
  String get sudoDescription => 'この操作を続行するには確認が必要です。';

  @override
  String get sudoAuthenticatorCode => '認証コード';

  @override
  String get sudoMethodPassword => 'パスワード';

  @override
  String get sudoMethodTotp => '認証アプリ';

  @override
  String get sudoVerificationFailed => '確認に失敗しました。もう一度お試しください。';

  @override
  String get sudoWrongPassword => 'パスワードが正しくありません。もう一度お試しください。';

  @override
  String get sudoEmailCodeSend => 'コードをメールで送信';

  @override
  String get sudoEmailCodeSent => 'メールアドレスに6桁のコードを送信しました。';

  @override
  String get sudoEmailCodeLabel => 'メールに記載されたコード';

  @override
  String get sudoEmailCodeResend => '新しいコードを送信';

  @override
  String get sudoSsoReauthHint => '本人確認のため、もう一度サインインしてください。';

  @override
  String get sudoSsoReauthButtonGeneric => 'もう一度サインイン';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$providerでサインイン';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      '別のアカウントでサインインしました。ここで使っているアカウントでサインインしてください。';

  @override
  String get sudoPasskeyUnavailable =>
      'このインスタンスのパスキーはこのアプリでは使えません。認証アプリかバックアップコードを使うか、ウェブで確認してください。';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'アカウント';

  @override
  String get securityAccountDescription => 'メールアドレス、パスワード、アカウント設定を管理する';

  @override
  String get securitySectionTitle => 'セキュリティ';

  @override
  String get securitySectionDescription => '2段階認証とパスキーでアカウントを保護する';

  @override
  String get securitySectionDescriptionNoPasskeys => '2段階認証でアカウントを保護する';

  @override
  String get securityLoginEmailSectionTitle => 'メール設定';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productNameへのサインインに使用するメールアドレスを管理する';
  }

  @override
  String get securityLoginEmailAddressLabel => 'メールアドレス';

  @override
  String get securityLoginNoEmailSet => 'メールアドレスが未設定です';

  @override
  String get securityLoginChangeEmail => 'メールアドレスを変更';

  @override
  String get securityLoginAddEmail => 'メールアドレスを追加';

  @override
  String get securityLoginReveal => '表示';

  @override
  String get securityLoginHide => '非表示';

  @override
  String get securityLoginPasswordSectionTitle => 'パスワード';

  @override
  String get securityLoginPasswordSectionDescription =>
      'アカウントを安全に保つためにパスワードを変更する';

  @override
  String get securityLoginCurrentPasswordLabel => '現在のパスワード';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return '$dateに変更しました';
  }

  @override
  String get securityLoginPasswordNeverChanged => '変更履歴：なし';

  @override
  String get securityLoginNoPasswordSet => 'パスワード未設定';

  @override
  String get securityLoginChangePassword => 'パスワードを変更';

  @override
  String get securityLoginSetPassword => 'パスワードを設定';

  @override
  String get passwordChangeTitle => 'パスワードを変更';

  @override
  String get passwordChangeIntroDescription =>
      'パスワードを変更する前に、本人確認のため、ご登録のメールアドレスに確認コードを送信します。';

  @override
  String get passwordChangeStart => '開始';

  @override
  String get passwordChangeVerifyTitle => 'メールアドレスを確認';

  @override
  String get passwordChangeVerifyDescription => 'メールアドレスに送信された確認コードを入力してください。';

  @override
  String get passwordChangeVerificationCode => '認証コード';

  @override
  String get passwordChangeVerify => '認証';

  @override
  String get passwordChangeNewPasswordTitle => '新しいパスワードを設定';

  @override
  String get passwordChangeNewPasswordDescription => '以下の新しいパスワードを入力してください。';

  @override
  String get passwordChangeNewPassword => '新しいパスワード';

  @override
  String get passwordChangeConfirmPassword => '新しいパスワード（確認）';

  @override
  String get passwordChangeSubmit => 'パスワードを変更';

  @override
  String get passwordChangeSuccess => 'パスワードを変更しました';

  @override
  String get passwordChangePasswordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get passwordChangeInvalidCode => 'コードが無効または期限切れです';

  @override
  String get emailChangeTitle => 'メールアドレスを変更';

  @override
  String get emailChangeIntroDescription =>
      'メールアドレスを変更する前に、本人確認のための認証コードをお送りします。';

  @override
  String get emailChangeStart => '開始';

  @override
  String get emailChangeVerifyOriginalTitle => '現在のメールアドレスを確認';

  @override
  String get emailChangeVerifyOriginalDescription =>
      '現在登録されているメールアドレスに送信された認証コードを入力してください。';

  @override
  String get emailChangeNewEmailTitle => '新しいメールアドレスを入力';

  @override
  String get emailChangeNewEmailDescription => '使用したい新しいメールアドレスを入力してください。';

  @override
  String get emailChangeNewEmailLabel => '新しいメールアドレス';

  @override
  String get emailChangeNewEmailSubmit => '認証コードを送信';

  @override
  String get emailChangeVerifyNewTitle => '新しいメールアドレスを確認';

  @override
  String get emailChangeVerifyNewDescription =>
      '新しいメールアドレスに送信された認証コードを入力してください。';

  @override
  String get emailChangeSuccess => 'メールアドレスを変更しました';

  @override
  String get emailChangeInvalidCode => 'コードが無効または期限切れです';

  @override
  String get resend => '再送';

  @override
  String resendCountdown(int seconds) {
    return '再送信 ($seconds秒)';
  }

  @override
  String get verificationCode => '認証コード';

  @override
  String get verify => '認証';

  @override
  String get enable => '有効にする';

  @override
  String get disable => '無効にする';

  @override
  String get delete => '削除';

  @override
  String get save => '保存';

  @override
  String get securityTfaSectionTitle => '2段階認証';

  @override
  String get securityTfaSectionDescription => 'アカウントのセキュリティをさらに強化します';

  @override
  String get securityTfaAuthenticatorApp => '認証アプリ';

  @override
  String get securityTfaAuthenticatorEnabled => '2段階認証は有効です';

  @override
  String get securityTfaAuthenticatorDisabled => '認証アプリを使用して2段階認証コードを生成する';

  @override
  String get securityTfaBackupCodes => 'バックアップコード';

  @override
  String get securityTfaBackupCodesDescription => 'アカウント復旧用のバックアップコードを表示・管理';

  @override
  String get securityTfaViewCodes => 'コードを表示';

  @override
  String get securityPasskeysSectionTitle => 'パスキー';

  @override
  String get securityPasskeysSectionDescription =>
      'パスワードなしのサインインと2段階認証にパスキーを使用する';

  @override
  String get securityPasskeysRegistered => '登録済みパスキー';

  @override
  String get securityPasskeysNone => 'パスキーは登録されていません';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パスキー$count件',
      one: 'パスキー1件',
    );
    return '$_temp0登録済み (最大10件)';
  }

  @override
  String get securityPasskeysAdd => 'パスキーを追加';

  @override
  String securityPasskeysAdded(String date) {
    return '追加日: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return '最終使用日: $date';
  }

  @override
  String get securityPasskeysRename => '名前を変更';

  @override
  String get securityPasskeysDeleteTitle => 'パスキーを削除';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'パスキー「$name」を削除してもよろしいですか？';
  }

  @override
  String get securityPasskeyNameTitle => 'パスキーに名前を付ける';

  @override
  String get securityPasskeyNameLabel => 'パスキー名';

  @override
  String get securityPasskeyNameHint => '例: YubiKey、iPhone、会社のPC';

  @override
  String get securityClaimTitle => 'セキュリティ機能';

  @override
  String get securityClaimDescription =>
      'アカウントを登録して、2段階認証やパスキーなどのセキュリティ機能にアクセスしましょう。';

  @override
  String get securityVerifyEmailRequired =>
      '2段階認証またはパスキーを設定する前に、メールアドレスを確認する必要があります。';

  @override
  String get totpEnableTitle => '認証アプリを設定';

  @override
  String get totpEnableDescription => '認証アプリでQRコードをスキャンして、2段階認証用のコードを生成してください。';

  @override
  String get totpEnableCodeLabel => 'コード';

  @override
  String get totpEnableCodeHint => '認証アプリから6桁のコードを入力してください';

  @override
  String get totpEnableSuccess => '2段階認証が有効になりました';

  @override
  String get totpDisableTitle => '認証アプリを削除';

  @override
  String get totpDisableDescription => '2段階認証を無効にするには、認証アプリから6桁のコードを入力してください。';

  @override
  String get totpDisableSuccess => '2段階認証を無効にしました';

  @override
  String get backupCodesTitle => 'バックアップコード';

  @override
  String get backupCodesWarning =>
      '認証アプリにアクセスできなくなり、これらのコードがない場合、アカウントに永久にアクセスできなくなります。今すぐダウンロードまたはコピーして、安全な場所に保管してください。';

  @override
  String get backupCodesCopy => 'コピー';

  @override
  String get backupCodesCopied => 'バックアップコードをクリップボードにコピーしました';

  @override
  String get backupCodesAcknowledge => 'バックアップコードをダウンロードまたはコピーし、安全な場所に保管しました。';

  @override
  String get backupCodesDone => '完了';

  @override
  String get dangerZoneSectionTitle => '危険な操作';

  @override
  String get dangerZoneSectionDescription => '元に戻せない破壊的な操作';

  @override
  String get dangerZoneDisableTitle => 'アカウントを無効にする';

  @override
  String get dangerZoneDisableDescription =>
      'アカウントを一時的に停止します。再度ログインすると、いつでも再開できます。';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'アカウントと個人データを削除します。メッセージも削除できます。';

  @override
  String get dangerZoneDeleteIntro =>
      'アカウント、プロフィール、個人データが削除されます。削除しなかったメッセージは、名前やプロフィールが外された状態で送信した場所に残ります。';

  @override
  String get dangerZoneDeleteMessagesLabel => 'メッセージも削除する';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'アカウントと一緒に、DM、グループDM、コミュニティで送信したすべてのメッセージを削除します。';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'データのコピーを残すには、先に$privacyDashboardでエクスポートをリクエストしてください。';
  }

  @override
  String get dangerZoneDeleteLater => '14日後に削除';

  @override
  String get dangerZoneDeleteLaterHint => '14日以内にサインインすると、キャンセルできます。';

  @override
  String get dangerZoneDeleteSchedule => '削除を予約';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'アカウントは、このインスタンスの待機期間が過ぎると削除されます。それまでにサインインすると、削除はキャンセルされます。';

  @override
  String get dangerZoneDeleteNow => '今すぐ削除';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'アカウントを今すぐ削除しますか？';

  @override
  String get dangerZoneDeleteNowConfirmBody => 'アカウントはすぐに削除され、復元できません。';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'PlutoniumのサブスクリプションはAppleから請求されています。アカウントを削除してもサブスクリプションはキャンセルされないため、先にApp Storeでキャンセルしてください。';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'PlutoniumのサブスクリプションはGoogle Playから請求されています。アカウントを削除してもサブスクリプションはキャンセルされないため、先にGoogle Playでキャンセルしてください。';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'アカウントを無効にすると、すべてのセッションからログアウトされます。再度ログインすることで、いつでもアカウントを再有効化できます。';

  @override
  String get dangerZoneDeleteTitle => 'アカウントを削除';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'アカウントを削除できません';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'あなたは以下のコミュニティのオーナーです。アカウントを削除する前に、各コミュニティを削除するか、別のメンバーに譲ってください。';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'コミュニティをタップすると設定が開きます。「コミュニティを削除」は一番下にあります。譲るには、「メンバー」を開いてメンバーをタップし、プロフィールの3つの点をタップして「所有権を移行」を選んでください。';

  @override
  String get claimAccountTitle => 'アカウントを登録';

  @override
  String get claimAccountDescription =>
      'メールアドレスとパスワードを追加してアカウントを登録してください。登録完了前に、認証コードをメールでお送りします。';

  @override
  String get claimAccountEmailLabel => 'メールアドレス';

  @override
  String get claimAccountPasswordLabel => 'パスワード';

  @override
  String get claimAccountSendCode => 'コードを送信';

  @override
  String get claimAccountVerifyDescription =>
      'メールアドレスに送信されたコードを入力して認証してください。コードが確認されると、パスワードが設定されます。';

  @override
  String get claimAccountSuccess => 'アカウントを登録しました';

  @override
  String get genericError => 'エラーが発生しました';

  @override
  String get networkErrorMessage => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get invalidCode => 'コードが無効です';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年前',
      one: '1年前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月前',
      one: '1か月前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
      one: '1日前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '1時間前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '1分前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間前',
      one: '1週間前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分後',
      one: '1分後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間後',
      one: '1時間後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count日後',
      one: '1日後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count 週間後',
      one: '1週間後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月後',
      one: '1か月後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count年後',
      one: '1年後',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'たった今';

  @override
  String get authorizedAppsTitle => '連携アプリ';

  @override
  String authorizedAppsDescription(String productName) {
    return 'これらのアプリはあなたの$productNameアカウントへのアクセスを許可されています。';
  }

  @override
  String get authorizedAppsEmptyTitle => '承認済みアプリはありません';

  @override
  String get authorizedAppsEmptyDescription => 'アカウントへのアクセスを許可したアプリはありません。';

  @override
  String get authorizedAppsLoadError => '承認済みアプリの読み込みに失敗しました';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$dateに承認済み';
  }

  @override
  String get authorizedAppsPermissionsGranted => '付与された権限';

  @override
  String get authorizedAppsRevoke => '取り消し';

  @override
  String get authorizedAppsRevokeTitle => 'アプリのアクセスを取り消す';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return '$appNameのアクセスを取り消してもよろしいですか？このアプリはあなたのアカウントにアクセスできなくなります。';
  }

  @override
  String get authorizedAppsScopeIdentify => '基本的なプロフィール情報（ユーザー名、アバターなど）にアクセス';

  @override
  String get authorizedAppsScopeEmail => 'メールアドレスを表示';

  @override
  String get authorizedAppsScopeGuilds => '参加中のコミュニティを見る';

  @override
  String get authorizedAppsScopeConnections => '連携済みアカウントを見る';

  @override
  String get authorizedAppsScopeBot => 'リクエストされた権限でボットをコミュニティに追加';

  @override
  String get authorizedAppsScopeAdmin => '管理者エンドポイントにアクセスする';

  @override
  String get applicationsTitle => 'アプリ';

  @override
  String get applicationsCreate => 'アプリを作成';

  @override
  String get applicationsCreateSubmit => '作成';

  @override
  String get applicationsCreateClaimTooltip => 'アカウントを登録して、アプリを作成しましょう。';

  @override
  String applicationsDocsLink(String domain) {
    return 'ドキュメントを読む（$domain）';
  }

  @override
  String get applicationsLoadError => 'アプリを読み込めません';

  @override
  String get applicationsLoadErrorDescription => '接続を確認して、もう一度お試しください。';

  @override
  String get applicationsEmptyTitle => 'まだアプリはありません';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiNameを始めるには、最初のアプリケーションを作成してください。';
  }

  @override
  String applicationsCreated(String date) {
    return '作成日: $date';
  }

  @override
  String get applicationsName => 'アプリ名';

  @override
  String get applicationsNameHint => '自分のアプリ';

  @override
  String get applicationsNameRequired => 'アプリ名を入力してください';

  @override
  String get applicationsBackToList => 'リストに戻る';

  @override
  String get applicationsDetailLoadError => 'このアプリを読み込めませんでした';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'もう一度お試しいただくか、アプリのリストに戻ってください。';

  @override
  String get applicationsId => 'アプリID';

  @override
  String get applicationsCopyId => 'IDをコピー';

  @override
  String get applicationsSecretsTitle => 'シークレットとトークン';

  @override
  String get applicationsSecretsDescription =>
      'これらは安全に保管してください。再生成すると、既存の連携が動作しなくなります。';

  @override
  String get applicationsClientSecret => 'クライアントシークレット';

  @override
  String get applicationsBotToken => 'ボットトークン';

  @override
  String get applicationsRegenerate => '再生成';

  @override
  String get applicationsRegenerateClientSecretTitle => 'クライアントシークレットを再生成しますか？';

  @override
  String get applicationsRegenerateBotTokenTitle => 'ボットトークンを再生成しますか？';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      '再生成すると現在のシークレットは無効になります。古い値を使用しているコードをすべて更新してください。';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      '再生成すると現在のトークンは無効になります。古い値を使用しているコードをすべて更新してください。';

  @override
  String get applicationsClientSecretRegenerated =>
      'クライアントシークレットを再生成しました。古いシークレットを使用しているコードを更新してください。';

  @override
  String get applicationsBotTokenRegenerated =>
      'ボットトークンを再生成しました。古いトークンを使用しているコードを更新してください。';

  @override
  String get applicationsRegenerateFailed => 'シークレットを再生成できませんでした';

  @override
  String get applicationsInfoTitle => 'アプリ情報';

  @override
  String get applicationsInfoDescription => '基本設定と許可されたリダイレクトURI。';

  @override
  String get applicationsPublicBot => '公開ボット';

  @override
  String get applicationsPublicBotDescription =>
      '誰でもこのボットを自分のコミュニティに招待できるようにします。';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2コードグラントを必須にする';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'このボットを招待するには、リダイレクトURIと認証コードが必要です。';

  @override
  String get applicationsRedirectUris => 'リダイレクトURI';

  @override
  String get applicationsAddRedirect => 'リダイレクトを追加';

  @override
  String get applicationsDeleteRedirect => 'リダイレクトURIを削除';

  @override
  String get applicationsBotProfileTitle => 'ボットプロフィール';

  @override
  String get applicationsBotProfileDescription => 'ボットのアバター、タグ、詳細なプロフィール情報。';

  @override
  String get applicationsBotAvatar => 'ボットのアバター';

  @override
  String get applicationsUsernameRequired => 'ユーザー名は必須です';

  @override
  String get applicationsUsernameTooLong => 'ユーザー名は32文字以内で入力してください';

  @override
  String get applicationsUsernameInvalid => 'ユーザー名には文字、数字、アンダースコアのみ使用できます';

  @override
  String get applicationsBotUsername => 'ボットのユーザー名';

  @override
  String get applicationsDiscriminator => '識別子';

  @override
  String get applicationsBotBio => 'ボットの自己紹介';

  @override
  String get applicationsBotBioHint => '便利な機能が使えるボットです！';

  @override
  String get applicationsNoBotBanner => 'ボットバナーなし';

  @override
  String get applicationsFriendlyBot => '友達になれるボット';

  @override
  String get applicationsFriendlyBotDescription =>
      'ユーザーがこのボットに友達リクエストを送信し、手動で承認できるようにします。';

  @override
  String get applicationsManualFriendApproval => '友達リクエストの手動承認を必須にする';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'このボットへの友達リクエストは手動での承認が必要です。';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URLビルダー';

  @override
  String get applicationsOauthBuilderDescription => 'スコープと権限を指定して、承認URLを作成します。';

  @override
  String get applicationsScopes => 'スコープ';

  @override
  String get applicationsRedirectUri => 'リダイレクトURI';

  @override
  String get applicationsSelectRedirectUri => 'リダイレクトURIを選択';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'このボットはOAuth2コードグラントを必要とするため、リダイレクトURIは必須です。';

  @override
  String get applicationsRedirectRequiredScopes =>
      'ボットスコープのみを使用しない場合、リダイレクトURIは必須です。';

  @override
  String get applicationsBotPermissions => 'ボットの権限';

  @override
  String get applicationsAuthorizeUrl => '認証URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder => 'スコープを選択（必要に応じてリダイレクトURIも）';

  @override
  String get applicationsCopyAuthorizeUrl => '承認URLをコピー';

  @override
  String get applicationsCopiedUrl => 'URLをクリップボードにコピーしました';

  @override
  String get applicationsDangerTitle => '危険な操作';

  @override
  String get applicationsDangerSubtitle =>
      'この操作は元に戻せません。アプリを削除すると、そのボットも削除されます。';

  @override
  String get applicationsDangerHelper => '一度削除すると、アプリと認証情報は完全に削除されます。';

  @override
  String get applicationsDelete => 'アプリケーションを削除';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$nameを削除してもよろしいですか？この操作は元に戻せません。ボットユーザーを含むすべての関連データは完全に削除されます。';
  }

  @override
  String get applicationsDeleteFailed => 'アプリを削除できませんでした';

  @override
  String get applicationsUpdated => 'アプリを更新しました';

  @override
  String get applicationsNoChanges => '保存する変更はありません';

  @override
  String get applicationsSearchBots => 'アプリとボット';

  @override
  String get applicationsSearchBotsDescription => 'アカウントのアプリとボットを作成・管理';

  @override
  String get applicationsSearchInfoDescription => 'アプリの基本情報とリダイレクトURIを編集';

  @override
  String get applicationsSearchBotProfileDescription =>
      'ボットのアバター、タグ、自己紹介、バナー、友達リクエストの動作を編集';

  @override
  String get applicationsSearchOauthDescription => 'スコープ、リダイレクト、ボット権限で認証URLを作成';

  @override
  String get applicationsSearchSecretsDescription =>
      'クライアントシークレットとボットトークンを表示・再生成';

  @override
  String get applicationsSearchBotsKeyword => 'ボット';

  @override
  String get applicationsSearchDocumentation => 'ドキュメント';

  @override
  String get blockedUsersTitle => 'ブロックしたユーザー';

  @override
  String get blockedUsersDescription =>
      'ブロックしたユーザーは、あなたに友達リクエストやダイレクトメッセージを送れません。';

  @override
  String get blockedUsersEmptyTitle => 'ブロックしたユーザーはいません';

  @override
  String get blockedUsersEmptyDescription => 'まだ誰もブロックしていません。';

  @override
  String get blockedUsersLoadError => 'ブロックしたユーザーの読み込みに失敗しました';

  @override
  String get blockedUsersUnblock => 'ブロックを解除';

  @override
  String get blockedUsersUnblockTitle => 'ブロック解除';

  @override
  String blockedUsersUnblockDescription(String username) {
    return '$usernameのブロックを解除してもよろしいですか？';
  }

  @override
  String get blockedUsersCopyTag => 'ユーザー名をコピー';

  @override
  String get blockedUsersCopyId => 'ユーザーIDをコピー';

  @override
  String get userProfileLoadError => 'プロフィールを読み込めませんでした';

  @override
  String get userProfileLoading => 'プロフィールを読み込み中';

  @override
  String get userProfileRetry => '再試行';

  @override
  String get userProfileMessage => 'メッセージ';

  @override
  String get userProfileVoiceCall => '音声通話';

  @override
  String get userProfileVideoCall => 'ビデオ通話';

  @override
  String get userProfileEditProfile => 'プロフィールを編集';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productNameスタッフ';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productNameコミュニティチーム';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productNameパートナー';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productNameバグハンター';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullNameの登録日：$date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productNameビジョナリー';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$dateより$productName Visionary';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return '共通の友達（$count）';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return '共通のコミュニティ ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => '共通の友達';

  @override
  String get userProfileMutualCommunitiesTitle => '共通のコミュニティ';

  @override
  String get userProfileNoMutualFriends => '共通の友達はいません。';

  @override
  String get userProfileNoMutualCommunities => '共通のコミュニティは見つかりませんでした。';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'ニックネーム: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DMを開く';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$usernameをブロックしました。ブロックを解除しない限り、メッセージを送信できません。';
  }

  @override
  String get blockedUserComposerBarrierAction => 'ブロックを解除';

  @override
  String get userProfileOpenDm => 'DMを開く';

  @override
  String get userProfileNoteTitle => 'メモ';

  @override
  String get userProfileNoteVisibility => '（あなただけに表示）';

  @override
  String get userProfileNoteSave => '保存';

  @override
  String get userProfileNoteDelete => '削除';

  @override
  String get userProfileMemberSince => '参加日';

  @override
  String get userProfileAboutMe => '自己紹介';

  @override
  String get userProfileRoles => 'ロール';

  @override
  String get memberRoleAdd => 'ロールを追加';

  @override
  String memberRoleRemove(String roleName) {
    return 'ロール「$roleName」を削除';
  }

  @override
  String get userProfileNoRolesInCommunity => 'このユーザーはこのコミュニティでロールを持っていません。';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'まだロールがありません。$rolesSettingsPathでロールを追加してください';
  }

  @override
  String get memberRolesNoRolesAvailable => '利用できるロールはありません';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return '現在、このコミュニティには割り当てられるロールがありませんが、$rolesSettingsPath で新しいロールを作成できます。';
  }

  @override
  String get guildSettingsTitle => 'コミュニティ設定';

  @override
  String get guildSettingsRolesTab => 'ロール';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => '現地時間';

  @override
  String get profileLocalTimeSettingsTitle => 'プロフィールの現地時間';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'タイムゾーンを設定すると、$productNameは夏時間の変更時にUTCオフセットを最新の状態に保つことができます。他のユーザーが確認できるのはUTCオフセットのみで、正確なタイムゾーン識別子は表示されません。';
  }

  @override
  String get profileLocalTimeEditButton => 'プロフィールの現地時間を編集';

  @override
  String get profileLocalTimeTimezoneLabel => 'タイムゾーン';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return '$productNameがプロフィールの現地時間のUTCオフセットを計算するために使用するタイムゾーンを選択してください。';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'タイムゾーンを検索';

  @override
  String get profileLocalTimeNotSet => '未設定';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'プロフィールでローカル時間を共有することを選択した場合、他のユーザーは現在のUTCオフセットのみを確認できます。正確なタイムゾーン識別子（例：$timezoneIdentifierExample）は表示されません。$productNameがこの識別子を保存するのは、夏時間の切り替え時にオフセットを自動で更新するためだけです。';
  }

  @override
  String get profileLocalTimePrivacyEveryone => '全員';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'プロフィールを閲覧できるすべてのユーザーに、あなたの現地の時刻の表示を許可します';

  @override
  String get profileLocalTimePrivacyFriends => '友達';

  @override
  String get profileLocalTimePrivacyFriendsDesc => '友達に現地時間の表示を許可する';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'コミュニティメンバー';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      '参加しているコミュニティのメンバーに現地時間の表示を許可する';

  @override
  String get userProfileSameTimeAsYou => 'あなたと同じ時刻です';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'あなたより$duration進んでいます';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'あなたより$duration遅れています';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 時間',
      one: '1 時間',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分',
      one: '1 分',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '1時間',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '1分',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'ユーザー名をコピー';

  @override
  String get userProfileCopyUserId => 'ユーザーIDをコピー';

  @override
  String get userProfileViewMainProfile => 'メインプロフィールを表示';

  @override
  String get userProfileViewCommunityProfile => 'コミュニティプロフィールを見る';

  @override
  String get userProfileBlockUser => 'ユーザーをブロック';

  @override
  String get userProfileUnblockUser => 'ブロック解除';

  @override
  String get userProfileRemoveFriend => '友達から削除';

  @override
  String get userProfileBlockConfirmTitle => 'ユーザーをブロック';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$usernameをブロックしますか？';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'ブロック解除';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$usernameのブロックを解除しますか？';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => '友達から削除';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$usernameを友達から削除しますか？';
  }

  @override
  String get userProfileFailedSaveNote => 'メモを保存できませんでした';

  @override
  String get userProfileChangeNickname => 'ニックネームを変更';

  @override
  String get userProfileKick => 'キック';

  @override
  String get userProfileBan => 'BAN';

  @override
  String get userProfileTimeout => 'タイムアウト';

  @override
  String get userProfileRemoveTimeout => 'タイムアウトを解除';

  @override
  String get userProfileTransferOwnership => '所有権を移行';

  @override
  String get userProfileReportMessage => 'メッセージを報告';

  @override
  String get userProfileReportUserProfile => 'プロフィールを報告';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$usernameをキックしますか？';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$usernameをキックしますか？招待があれば再参加できます。';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'タイムアウトを解除しますか？';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'タイムアウトを解除すると、$usernameは再びメッセージの送信、リアクション、ボイスチャンネルへの参加ができるようになります。';
  }

  @override
  String get userProfileTransferConfirmTitle => 'オーナー権限を譲渡しますか？';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'このコミュニティのオーナー権限を$usernameに譲渡しますか？この操作は取り消しできません。オーナー権限はすべて失われます。';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$usernameをBAN';
  }

  @override
  String get userProfileBanDurationLabel => 'BANの期間';

  @override
  String get userProfileBanCustomSecondsLabel => 'カスタム期間（秒）';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min秒から$max秒までの任意の値を入力';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'メッセージ履歴を削除';

  @override
  String get userProfileBanDeleteNone => '削除しない';

  @override
  String get userProfileBanDelete24h => '過去24時間';

  @override
  String get userProfileBanDelete7d => '過去7日間';

  @override
  String get userProfileBanReasonLabel => '理由（任意）';

  @override
  String get userProfileBanReasonHint => 'BANの理由を入力';

  @override
  String get userProfileBanSubmit => 'メンバーをBANする';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$usernameをタイムアウト';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'タイムアウト期間';

  @override
  String get userProfileTimeoutSubmit => 'メンバーをタイムアウト';

  @override
  String get userProfileNicknameLabel => 'ニックネーム';

  @override
  String get userProfileNicknameHint => 'ニックネームを入力';

  @override
  String get userProfileNicknameSave => '保存';

  @override
  String userProfileKickSuccess(String username) {
    return '$usernameをキックしました';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$usernameをBANしました';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$usernameをタイムアウトしました';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$usernameのタイムアウトを解除しました';
  }

  @override
  String get userProfileNicknameSuccess => 'ニックネームを更新しました';

  @override
  String get userProfileTransferSuccess => '所有権を移行しました';

  @override
  String get durationPermanent => '永久';

  @override
  String get duration60Seconds => '60秒';

  @override
  String get duration5Minutes => '5分';

  @override
  String get duration10Minutes => '10分';

  @override
  String get duration1Hour => '1時間';

  @override
  String get duration12Hours => '12時間';

  @override
  String get duration1Day => '1日';

  @override
  String get duration3Days => '3日間';

  @override
  String get duration5Days => '5日間';

  @override
  String get duration1Week => '1週間';

  @override
  String get duration2Weeks => '2週間';

  @override
  String get duration1Month => '1か月';

  @override
  String get durationCustom => 'カスタム…';

  @override
  String typingIndicatorOne(String name) {
    return '$nameが入力中です…';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1と$name2が入力中です…';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1、$name2、$name3が入力中です…';
  }

  @override
  String get typingIndicatorMultiple => '複数人が入力中…';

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
  String get typingIndicatorHandful => 'キーボード戦士たちが集結中です…';

  @override
  String get typingIndicatorSymphony => 'キーボードのシンフォニーが奏でられています…';

  @override
  String get typingIndicatorFiesta => 'ここでは本格的なタイピングフェスタが開催されています';

  @override
  String get typingIndicatorApocalypse => 'うわー、タイピングの嵐だ';

  @override
  String systemJoinGladYoureHere(String username) {
    return '$usernameさんが来てくれてうれしいです！';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return '$usernameさん、ようこそ！ごゆっくりどうぞ。';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'こんにちは、$usernameさん！来てくれてうれしいです。';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'こんにちは、$usernameさん！準備ができたら参加してくださいね。';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return '$usernameさん、ここで会えてうれしいです！';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'こんにちは、$usernameさん！どうぞごゆっくりお過ごしください。';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return '$usernameさん、よく来てくれました！';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinWelcome(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return '$usernameさん、ようこそ！来てくれてうれしいです。';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return '$usernameさん、ようこそ！楽しい時間をお過ごしください。';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return '$usernameさん、ようこそ！ここから新しい会話を始めましょう。';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return '$usernameさん、ようこそ。ここに来ていただけてうれしいです。';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return '$usernameさん、会えてうれしいです！ようこそ！';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return '$usernameさん、来てくれましたね！一緒に過ごせてうれしいです。';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return '$usernameさん、ようこそ！はじめましょう。';
  }

  @override
  String get relativeTimeShortNow => '今';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '1分',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
      one: '1時間',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countヶ月',
      one: '1ヶ月',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年',
      one: '1年',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'マイデバイス';

  @override
  String get linkedDevicesDescription =>
      '現在アカウントにログインしているすべてのデバイスを確認できます。認識できないセッションはすべて取り消してください。';

  @override
  String get linkedDevicesCurrentDevice => '現在のデバイス';

  @override
  String get linkedDevicesOtherDevices => 'その他のデバイス';

  @override
  String get linkedDevicesEnterSelection => '選択モードに入る';

  @override
  String get linkedDevicesExitSelection => '選択モードを終了';

  @override
  String get linkedDevicesSelectAll => 'すべて選択';

  @override
  String get linkedDevicesClearSelection => '選択を解除';

  @override
  String get linkedDevicesRevokeTooltip => 'デバイスを解除';

  @override
  String get linkedDevicesSignOutAll => '他のすべてのデバイスからサインアウト';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイス$count件からサインアウト',
      one: 'デバイス1件からサインアウト',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイス$count件からサインアウト',
      one: 'デバイス1件からサインアウト',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => '他のすべてのデバイスからサインアウト';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '選択したデバイスはアカウントからログアウトされます。それらのデバイスで再度ログインする必要があります。',
      one: '選択したデバイスはアカウントからログアウトされます。そのデバイスで再度ログインする必要があります。',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      '選択したデバイスはアカウントからログアウトされます。それらのデバイスで再度ログインする必要があります。';

  @override
  String get linkedDevicesSignOutConfirm => '続行';

  @override
  String get linkedDevicesLogoutDisclaimer => 'ログアウトしたすべてのデバイスで再度ログインする必要があります';

  @override
  String get linkedDevicesLoadErrorTitle => 'ネットワークエラー';

  @override
  String get linkedDevicesLoadErrorDescription =>
      '時空の連続体への接続に問題が発生しています。接続を確認して、もう一度お試しください。';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイスを取り消しました',
      one: 'デバイスを取り消しました',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'サインアウトできませんでした。もう一度お試しください。';

  @override
  String get linkedDevicesUnknownOs => '不明なOS';

  @override
  String get linkedDevicesUnknownPlatform => '不明なプラットフォーム';

  @override
  String get linkedDevicesViewDetails => '詳細を見る';

  @override
  String get linkedDevicesDetailsTitle => 'デバイスの詳細';

  @override
  String get linkedDevicesDetailsDevice => 'デバイス';

  @override
  String get linkedDevicesDetailsClient => 'クライアント';

  @override
  String get linkedDevicesDetailsLocation => '場所';

  @override
  String get linkedDevicesDetailsIp => 'IPアドレス';

  @override
  String get linkedDevicesDetailsLastUsed => '最終使用';

  @override
  String get linkedDevicesCurrentSession => '現在のセッション';

  @override
  String get linkedDevicesUnknown => '不明';

  @override
  String get slowmodeStatusEnabled => 'スローモードがオンです';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'スローモードがオンです（$remaining）';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'スローモードは$durationLabelに設定されていますが、あなたは免除されています。';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'スローモードが$durationLabelに設定されています。次のメッセージを送信するまで少しお待ちください。';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'このチャンネルではスローモードが$durationLabelに設定されています。';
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
  String get channelNoSendPermissionHint => 'このチャンネルではメッセージを送信できません。';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productNameスタッフからのシステムアナウンスです。ここに返信することはできません。';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'このコミュニティでのメッセージ送信は一時停止されています。';

  @override
  String get channelComposerBarrierTimedOut =>
      'タイムアウト中です。タイムアウト期間が終了するまで、メッセージ送信、リアクション、音声が一時停止されます。';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'このコミュニティでメッセージを送信するには、アカウントの登録が必要です。';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'このコミュニティでメッセージを送信するには、メールアドレスの確認が必要です。';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'アカウント作成から間もないため、このコミュニティではメッセージを送信できません。';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'このコミュニティのメンバーになってから間もないため、メッセージを送信できません。';

  @override
  String get channelComposerBarrierVerifyEmail => 'メールアドレスを確認';

  @override
  String get accountLimitedNotice =>
      'アカウントのメッセージ機能は一時停止中です。メールでご案内しているかんたんな手続きを済ませると、再開できます。';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMSが届きませんでした';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail までメールでご連絡ください。担当者がアカウントを確認します。お送りしたメールに返信していただくこともできます。';
  }

  @override
  String get messagingPausedHelpCountryLabel => '現在いる国';

  @override
  String get messagingPausedHelpCopyDetails => '詳細をコピー';

  @override
  String get messagingPausedHelpEmailSupport => 'サポートにメール';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'アカウントID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'ユーザー名: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'アカウント作成日時: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return '国: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge => 'これらのファイルは一緒に送信するには大きすぎます';

  @override
  String get chatAttachmentDropToUpload => 'ファイルをドロップしてアップロード';

  @override
  String get chatAttachmentDropToSend => 'ファイルをドロップして今すぐ送信';

  @override
  String get voiceMessageTitle => '音声メッセージ';

  @override
  String get voiceMessageHoldHint =>
      '長押しで録音。ドラッグしてゴミ箱へ移動、上にスライドしてロック、または離して送信します。';

  @override
  String get voiceMessageDiscard => 'ボイスメッセージを破棄';

  @override
  String get voiceMessageSend => 'ボイスメッセージを送信';

  @override
  String get voiceMessageMicPermissionDenied =>
      '録音を開始できません。マイクへのアクセスを許可してください。';

  @override
  String get voiceMessageMicInUse => 'ボイスメッセージを録音するには、ボイス通話を終了してください。';

  @override
  String get voiceMessageRecordingFailed => '録音に失敗しました。もう一度お試しください。';

  @override
  String get voiceMessageSendFailed => '音声メッセージを送信できませんでした。もう一度お試しください。';

  @override
  String get voiceMessagePlay => '再生';

  @override
  String get voiceMessagePause => '一時停止';

  @override
  String get voiceMessageSeekForward => '早送り';

  @override
  String get voiceMessageSeekBackward => '巻き戻す';

  @override
  String get chatAttachmentEditTitle => '添付ファイルを編集';

  @override
  String get chatAttachmentFilenameLabel => 'ファイル名';

  @override
  String get chatAttachmentDescriptionLabel => '説明';

  @override
  String get chatAttachmentDescriptionHint => 'オプションの代替テキスト';

  @override
  String get chatAttachmentSpoilerLabel => 'ネタバレにする';

  @override
  String get chatAttachmentRemove => '添付ファイルを削除';

  @override
  String get chatAttachmentDownload => 'ダウンロード';

  @override
  String get chatAttachmentDownloadedToast => '写真に保存しました';

  @override
  String get chatAttachmentDownloadFailedToast => '添付ファイルをダウンロードできませんでした';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'この添付ファイルを保存するには、$productNameにフォトライブラリへのアクセスを許可する必要があります。';
  }

  @override
  String get chatAttachmentExpiredTooltip => '添付ファイルの有効期限が切れました';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を表示)',
      one: '($count行を表示)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を隠す)',
      one: '($count行を隠す)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を表示)',
      one: '($count行を表示)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を折りたたむ)',
      one: '($count行を折りたたむ)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '…（残り$count行）',
      one: '…（残り$count行）',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '… ($count行残っています)',
      one: '… ($count行残っています)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'ファイル全体を表示';

  @override
  String get chatTextualPreviewChangeLanguage => '言語を変更';

  @override
  String get chatTextualPreviewSearchLanguage => '言語を検索…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => '構文ハイライト';

  @override
  String get chatTextualPreviewNoLanguagesFound => '結果が見つかりませんでした';

  @override
  String get chatTextualPreviewMoreOptions => 'その他のオプション';

  @override
  String get chatTextualPreviewWrapText => 'テキストを折り返す';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'ファイルが大きすぎてインラインプレビューできません（上限: $previewLimitKb KB）。';
  }

  @override
  String get chatTextualPreviewLoadError => 'プレビューを読み込めません。';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'プレーンテキスト';

  @override
  String get chatTextualPreviewCopy => 'コピー';

  @override
  String get chatAttachmentSourceGallery => 'ギャラリー';

  @override
  String get chatAttachmentSourceCamera => 'カメラ';

  @override
  String get chatAttachmentSourceBrowse => 'ファイルをブラウズ';

  @override
  String get chatAttachmentSpoiler => 'ネタバレ';

  @override
  String get chatMediaSpoilerOverlayLabel => 'ネタバレ';

  @override
  String get chatMediaSpoilerRevealLabel => 'ネタバレを表示';

  @override
  String get matureMediaRevealButton => '表示';

  @override
  String get matureMediaRevealLabel => 'センシティブなメディアを表示';

  @override
  String get matureMediaAppLockedLabel =>
      'iPhoneとiPadではセンシティブなメディアは非表示になっています。';

  @override
  String get matureMediaMinorLockedLabel =>
      'あなたのアカウントでは、センシティブなメディアは非表示になっています。';

  @override
  String get matureContentTitle => '成人向けコンテンツ';

  @override
  String get matureCommunityTitle => '成人向けコミュニティ';

  @override
  String get matureCategoryTitle => '成人向けカテゴリ';

  @override
  String get matureChannelTitle => '成人向けチャンネル';

  @override
  String get communityContentWarningTitle => 'コミュニティコンテンツの警告';

  @override
  String get categoryContentWarningTitle => 'カテゴリのコンテンツ警告';

  @override
  String get channelContentWarningTitle => 'チャンネルのコンテンツ警告';

  @override
  String get defaultContentWarningBody => 'センシティブなコンテンツが含まれています。';

  @override
  String get matureCommunityBody =>
      'このコミュニティは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureCategoryBody =>
      'このカテゴリは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureChannelBody =>
      'このチャンネルは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureVoiceChannelBody =>
      'このボイスチャンネルは成人向けコンテンツとして設定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureLinkChannelBody =>
      'このリンクチャンネルは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が表示される可能性があります。';

  @override
  String get matureCommunityUnavailableBody =>
      'この成人向けコミュニティはあなたのアカウントでは利用できません。';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody => 'この成人向けカテゴリは、あなたのアカウントでは利用できません。';

  @override
  String get matureChannelUnavailableBody => 'この成人向けチャンネルは、あなたのアカウントでは利用できません。';

  @override
  String get matureContentAppLockedBody =>
      'iPhoneとiPadでは18歳以上向けコンテンツがオフになっています。18歳以上向けに指定されたコミュニティやチャンネルをここで見るには、ウェブまたはデスクトップでFluxerを開き、設定の「プライバシー」で「iPhoneとiPadで18歳以上向けコンテンツを許可」をオンにしてください。';

  @override
  String get matureMessageHiddenPreview => '18歳以上向けチャンネルのメッセージ';

  @override
  String get ageRangeUnderMinimumTitle => 'このアカウントではFluxerを利用できません';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Accountで共有された年齢層は13歳未満です。Fluxerは13歳以上の方のみご利用いただけます。';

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
  String get matureContentProceedButton => '進む';

  @override
  String get matureContentUnderstandButton => '内容を理解しました';

  @override
  String get matureContentOpenLinkButton => 'リンクを開く';

  @override
  String get sensitiveContentFriendDmLabel => '友達からのダイレクトメッセージ';

  @override
  String get sensitiveContentNonFriendDmLabel => '他のユーザーからのダイレクトメッセージ';

  @override
  String get sensitiveContentGuildLabel => 'コミュニティチャンネルのメッセージ';

  @override
  String get sensitiveContentFilterShow => '表示';

  @override
  String get sensitiveContentFilterBlur => 'ぼかし';

  @override
  String get sensitiveContentFilterBlock => 'ブロック';

  @override
  String get sensitiveContentResetButton => 'リセット';

  @override
  String get sensitiveContentSaveButton => '保存';

  @override
  String get sensitiveContentAppLockedHint =>
      'ここで「表示」を選ぶには、ウェブまたはデスクトップでFluxerを開き、設定の「プライバシー」で「iPhoneとiPadで18歳以上向けコンテンツを許可」をオンにしてください。';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルをアップロード中',
      one: 'ファイルを1件アップロード中',
    );
    return '$_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '有効期限: $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$startから$endの間に期限切れ';
  }

  @override
  String get connectionsTitle => '接続';

  @override
  String connectionsDescription(String productName) {
    return '外部アカウントとドメインを$productNameプロフィールにリンクします。確認済みの接続はプロフィールに表示され、他のユーザーも確認できるようになります。';
  }

  @override
  String get connectionsEmptyTitle => 'まだ連携していません';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Blueskyアカウントをリンクするか、ドメインの所有権を確認してプロフィールに表示してください。';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'ドメインの所有権を確認してプロフィールに表示してください。';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'ドメイン';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky接続を追加';

  @override
  String get connectionsAddDomainAriaLabel => 'ドメイン連携を追加';

  @override
  String get connectionEdit => '編集';

  @override
  String get connectionRemove => '削除';

  @override
  String get connectionVerifiedLabel => 'この連携は確認済みです。';

  @override
  String get connectionUnverifiedLabel => 'この連携は未確認です。';

  @override
  String get connectionAddTitle => '連携を追加';

  @override
  String get connectionTypeLabel => '接続タイプ';

  @override
  String get connectionHandleLabel => 'ハンドル';

  @override
  String get connectionDomainLabel => 'ドメイン';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'この接続はすでに追加されています。';

  @override
  String get connectionConnectBluesky => 'Blueskyで接続';

  @override
  String get connectionContinue => '続行';

  @override
  String get connectionVerifyTitle => '連携を確認';

  @override
  String get connectionVerifyInstructions => '以下のレコードを使用してドメインの所有権を証明してください。';

  @override
  String get connectionDnsRecordTitle => 'DNS TXTレコード';

  @override
  String get connectionDnsHostLabel => 'ホスト';

  @override
  String get connectionDnsValueLabel => '値';

  @override
  String get connectionCopyHost => 'ホストをコピー';

  @override
  String get connectionCopyValue => '値をコピー';

  @override
  String get connectionCopied => 'コピーしました！';

  @override
  String get connectionTokenFileTitle => 'トークンファイルを配信';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification**をダウンロードし、**well-known**フォルダに配置してドメインを検証できるようにしてください。';

  @override
  String get connectionTokenFileDownload => 'fluxer-verificationをダウンロード';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'ファイルには、**$dnsUrl**から取得する検証トークンが含まれています。';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verificationを保存';

  @override
  String get connectionVerifyButton => '認証';

  @override
  String get connectionBack => '戻る';

  @override
  String get connectionEditTitle => 'つながりを編集';

  @override
  String get connectionEditDescription => 'このつながりをプロフィールで誰に公開するかを選択します。';

  @override
  String get connectionVisibilityEveryone => '全員';

  @override
  String get connectionVisibilityEveryoneDesc => 'プロフィールでこの連携を誰でも見られるようにする';

  @override
  String get connectionVisibilityFriends => '友達';

  @override
  String get connectionVisibilityFriendsDesc => '友達にこの連携を表示することを許可する';

  @override
  String get connectionVisibilityCommunityMembers => 'コミュニティメンバー';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      '参加しているコミュニティのメンバーにこの連携を表示することを許可する';

  @override
  String get connectionRemoveTitle => '連携を解除';

  @override
  String get connectionRemoveDescription => 'この接続を削除してもよろしいですか？この操作は元に戻せません。';

  @override
  String get connectionRemoveConfirm => '削除';

  @override
  String get connectionsLoadError => '接続の読み込みに失敗しました';

  @override
  String get connectionsReorderError => '順序の更新に失敗しました';

  @override
  String get connectionInitiateFailed => '確認を開始できませんでした。もう一度お試しください。';

  @override
  String get connectionVerifyFailed => '確認できませんでした。DNSレコードを確認して、もう一度お試しください。';

  @override
  String get connectionBlueskyAuthorizeFailed => 'Blueskyの認証を開始できませんでした。';

  @override
  String get connectionUpdateFailed => '接続を更新できませんでした';

  @override
  String get connectionRemoveFailed => '接続を削除できませんでした';

  @override
  String get connectionTokenSavedToast => 'fluxer-verificationを保存しました';

  @override
  String get connectionTokenSaveFailedToast => 'ファイルの保存に失敗しました';

  @override
  String get connectionEnterHandle => 'Blueskyのハンドルを入力してください。';

  @override
  String get connectionEnterDomain => 'ドメインを入力してください。';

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
  String get lookAndFeelThemeSectionTitle => 'テーマ';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'システム、ダーク、コール、ライトのいずれかの外観を選択してください。';

  @override
  String get lookAndFeelHdrSectionTitle => 'ハイダイナミックレンジ';

  @override
  String get lookAndFeelHdrSectionDescription => 'HDR対応モニターでのHDR画像の表示方法を設定します。';

  @override
  String get lookAndFeelHdrFullName => 'フルダイナミックレンジ';

  @override
  String get lookAndFeelHdrFullDescription => 'HDR画像を最大の明るさと色域で表示します。';

  @override
  String get lookAndFeelHdrStandardName => '標準レンジ';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR画像を標準範囲にトーンマップし、ピーク輝度を下げます。';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR表示モード';

  @override
  String get lookAndFeelThemeDark => 'ダークテーマ';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ダーク（レガシー）テーマ';

  @override
  String get lookAndFeelThemeCoal => '石炭テーマ';

  @override
  String get lookAndFeelThemeLight => 'ライトテーマ';

  @override
  String get lookAndFeelThemeSystem => 'システムテーマ';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel => 'テーマをデバイス間で同期';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      '有効にすると、テーマの変更がすべてのデバイスに同期されます。無効にすると、このデバイスは独自のテーマ設定を使用します。';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'システムテーマは、このデバイスでのシステムの設定を追跡するために、自動的に同期を無効にします。';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed => 'テーマをアカウントに同期できませんでした。もう一度お試しください。';

  @override
  String get lookAndFeelThemeColorsTitle => 'テーマカラー';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'このデバイスのテーマカラーを個別にカスタマイズします。';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$modeを編集中';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'Theme Studioとの同期';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel => 'Theme Studioのカラーを使用';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'オンにすると、デスクトップのTheme Studioで変更したカラーがこのデバイスにも反映されます。オフにすると、このデバイスは独自のカラーを維持します。';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'カラーの変更をTheme Studioに送信';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'オンにすると、ここで変更したカラーが他のデバイスのTheme Studioと同期されます。オフにすると、デスクトップのTheme Studioは独自のカラーを維持します。';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'デスクトップのTheme Studioでのカラー変更は、このデバイスには反映されません。';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => '基本カラー';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'チャットの壁紙を設定している場合、このカラーは表示されません。';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$modeのカラーをすべてリセット';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'テーマカラーをリセットしますか？';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'このデバイスで$modeに設定したカスタムカラーをすべて削除します。';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'ブランドとボタン';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'チャットとメッセージ';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'サイドバーとナビゲーション';

  @override
  String get lookAndFeelThemeColorsGroupText => 'テキスト';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'ヘッダー';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'ステータス';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => '埋め込みとメンション';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'アクセントとアラート';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'サーフェスとコントロール';

  @override
  String get lookAndFeelChatFontScalingTitle => 'チャットのフォントサイズ';

  @override
  String get lookAndFeelChatFontScalingDescription => 'チャット画面のフォントサイズを調整します。';

  @override
  String get lookAndFeelChatFontSizeLabel => 'チャットのフォントサイズ';

  @override
  String get lookAndFeelAppZoomTitle => 'アプリの表示サイズ';

  @override
  String get lookAndFeelAppZoomDescription => 'アプリのズームレベルを調整します。';

  @override
  String get lookAndFeelChatWallpaperTitle => 'チャットの壁紙';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'チャットの背景を選択します。この設定はデバイスに残ります。';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip => 'この設定は、このデバイスに残ります';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'チャットの壁紙は、このデバイスにのみ保存され、他のデバイスとは同期されません。';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'デフォルト';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'カスタム画像';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'スターフィールド';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'カラー $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'グラデーション $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => '壁紙を暗くする';

  @override
  String get lookAndFeelChatWallpaperPickFailed => 'その画像を壁紙に設定できませんでした。';

  @override
  String get lookAndFeelMessagesSectionTitle => 'メッセージ';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'チャットチャンネルでのメッセージ表示方法を選択します。';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'メッセージグループ間のスペース';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'メッセージ表示モード';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'ゆったり';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'メッセージがはっきりと区別できる、ゆったりとしたレイアウト。';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'コンパクト';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'メッセージの表示数を最大化し、間隔を最小限に抑えます。';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'ユーザーアバターを非表示';

  @override
  String get lookAndFeelInterfaceTitle => 'インターフェース';

  @override
  String get lookAndFeelInterfaceDescription => 'インターフェースの要素や動作をカスタマイズします。';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle => 'チャンネルリストの入力インジケーター';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      '誰かがチャンネルで入力しているときに、チャンネルリストに表示される入力中インジケーターの表示方法を選択します。';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName => '入力中インジケーターとアバター';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'チャンネルリストで入力インジケーターをユーザーアバター付きで表示';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => '入力インジケーターのみ';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'アバターなしで入力インジケーターのみを表示';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => '非表示';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'チャンネルリストで入力中表示をしない';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      '選択中のチャンネルの入力中インジケーターを表示';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      '無効（デフォルト）の場合、現在表示中のチャンネルには入力中インジケーターが表示されません。';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => '一般';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'キーボードのヒント';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'ツールチップにキーボードショートカットヒントが表示されるかどうかを制御します。';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => 'ツールチップのキーボードヒントを非表示';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      '有効にすると、ツールチップのポップアップでショートカットバッジが非表示になります。';

  @override
  String get lookAndFeelGuildSidebarTitle => 'サーバーサイドバー';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'サーバーサイドバーでダイレクトメッセージを表示する方法を設定します。';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countのコミュニティは、フラックスキャパシタの誤作動により一時的に利用できません。',
      one: '1つのコミュニティは、フラックスキャパシタの誤作動により一時的に利用できません。',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'コミュニティは一時的に利用できません';

  @override
  String get guildUnavailableDescription => '問題が発生しました。現在対応中です。';

  @override
  String get guildNotFoundTitle => 'お探しのコミュニティではありません。';

  @override
  String get guildNotFoundDescription => 'お探しのコミュニティは削除されたか、アクセス権がない可能性があります。';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityNameは現在、$productNameのスタッフメンバーのみがアクセスできます';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => '一時的に利用できません';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMをフォルダにまとめる';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return '有効にすると、サーバーサイドバーの未読DMが$productNameボタンのフォルダにまとめられます。フォルダを展開または折りたたむには、DMページで$productNameボタンをクリックしてください。';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'コミュニティを最後に見たチャンネルで開く';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'コミュニティをタップすると、そこで最後に見たチャンネルが直接開きます。右にスワイプするとチャンネルリストを表示できます。';

  @override
  String get lookAndFeelChannelListSectionTitle => 'チャンネルリスト';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'チャンネルリストでミュート中のチャンネルの未読バッジの表示を管理します。';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'ミュート中のチャンネルに未読バッジを表示';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      '有効にすると、ミュートされたチャンネルの左側に薄い未読インジケーターが表示されます。メンションは、この設定に関係なく表示されます。';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'オンライン中';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'アプリ全体でのアクティブユーザーの表示方法を制御します。';

  @override
  String get lookAndFeelShowActiveNowLabel => 'ホーム画面に「オンライン中」を表示';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'ホーム画面に「オンライン中」を表示して、通話中の友達を見つけやすくします。プレビュー、チャンネルの状況、参加中のメンバー、そしてすぐに参加する方法が表示されます。';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription => 'アプリ全体でお気に入りの表示を制御します。';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      '有効にすると、チャンネルをお気に入りに登録でき、お気に入りセクションに表示されます。無効にすると、お気に入り関連のUI要素（ボタン、メニュー項目）はすべて非表示になります。既存のお気に入りは保持されます。';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription => 'チャンネルをチャットヘッダーからスター付けすると、ここに表示されます。';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'お気に入りのチャンネル、DM、グループに素早くアクセスできる個人スペースです。チャンネルの星マークを押すとここに追加されます。';

  @override
  String get favoritesWelcomeTip => '不要な場合はいつでもオフにできます。';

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
  String get favoritesCreateCategory => 'カテゴリを作成';

  @override
  String get favoritesCategoryNameLabel => 'カテゴリ名';

  @override
  String get favoritesHideMutedChannels => 'ミュート中のチャンネルを非表示';

  @override
  String get favoritesShowMutedChannels => 'ミュート中のチャンネルを表示';

  @override
  String get favoritesSetNickname => 'ニックネームを設定';

  @override
  String get favoritesNicknameLabel => 'ニックネーム';

  @override
  String get favoritesSaveNickname => 'ニックネームを保存';

  @override
  String get favoritesMoveToCategory => 'カテゴリに移動';

  @override
  String get favoritesUncategorized => '未分類';

  @override
  String get favoritesOtherCategory => 'その他';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'これにより、ボタンやメニュー項目を含む、お気に入りに関連するすべてのUI要素が非表示になります。既存のお気に入りは保持され、いつでも設定 > 詳細 > 外観から再度有効にできます。';

  @override
  String get favoritesDirectMessageSubtitle => 'ダイレクトメッセージ';

  @override
  String get messagesMediaDisplayGroupTitle => '表示';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'メッセージ、メディア、その他のコンテンツの表示方法を制御します。';

  @override
  String get messagesMediaMediaGroupTitle => 'メディア';

  @override
  String get messagesMediaMediaGroupDescription => 'メディアのサイズ設定とボタンをカスタマイズします。';

  @override
  String get messagesMediaInputGroupTitle => '入力';

  @override
  String get messagesMediaInputGroupDescription => 'メッセージ入力設定をカスタマイズします。';

  @override
  String get messagesMediaSidebarGroupTitle => 'サイドバー';

  @override
  String get messagesMediaSidebarGroupDescription => 'コミュニティサイドバーの表示方法を設定します。';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'ミュート中のチャンネルをデフォルトで非表示にする';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      '新しいコミュニティに参加したときに、サイドバーでミュート中のチャンネルを自動的に非表示にします';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'ミュート中のチャンネルをデフォルトで非表示にしますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      '新しく参加するコミュニティでは、ミュート中のチャンネルが自動的に非表示になります。この設定を既存のすべてのコミュニティにも適用しますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'ミュートしたチャンネルをデフォルトで非表示にするのをやめますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      '今後参加するコミュニティでは、ミュート中のチャンネルが自動的に非表示になることはありません。既存のすべてのコミュニティでもミュート中のチャンネルを表示しますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'すべてのコミュニティに適用';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'すべてのコミュニティに表示';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      '新しいコミュニティのみ';

  @override
  String get messagesMediaDisplaySectionTitle => 'メディア表示';

  @override
  String get messagesMediaDisplaySectionDescription =>
      '画像、動画、その他のメディアの表示方法を制御します。すべてのメディアはサイズ変更され、変換されます。プレビューに圧縮できない非常に大きなファイルは、これらの設定に関係なく埋め込まれません。';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => 'チャットへのリンクとして投稿された場合';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return '$productNameに直接アップロードする場合';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'リンクプレビュー';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'チャットでのウェブサイトリンクのプレビュー方法を制御します';

  @override
  String get messagesMediaLinkPreviewsToggleLabel => 'ウェブサイトのリンクの埋め込みとプレビューを表示';

  @override
  String get messagesMediaReactionsSectionTitle => 'リアクション';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'メッセージのリアクション（絵文字）を設定します';

  @override
  String get messagesMediaReactionsToggleLabel => 'メッセージに絵文字リアクションを表示';

  @override
  String get messagesMediaSpoilersSectionTitle => 'ネタバレコンテンツ';

  @override
  String get messagesMediaSpoilersSectionDescription => 'ネタバレコンテンツの表示方法を制御します';

  @override
  String get messagesMediaSpoilersRadioLabel => 'ネタバレコンテンツを表示';

  @override
  String get messagesMediaSpoilersOnClickName => 'クリック時';

  @override
  String get messagesMediaSpoilersOnClickDescription => 'クリックしてネタバレコンテンツを表示';

  @override
  String get messagesMediaSpoilersIfModeratorName => '管理しているチャンネル';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '「メッセージ管理」権限を持つチャンネルでは、常にネタバレコンテンツを表示します';

  @override
  String get messagesMediaSpoilersAlwaysName => '常に表示';

  @override
  String get messagesMediaSpoilersAlwaysDescription => '常にネタバレコンテンツを表示';

  @override
  String get messagesMediaSizeSectionTitle => 'メディアサイズの表示設定';

  @override
  String get messagesMediaSizeSectionDescription =>
      '埋め込みメディアと添付メディアの最大表示サイズをカスタマイズします。小さいサイズは画面スペースを節約し、大きいサイズは詳細を表示します。';

  @override
  String get messagesMediaSizeEmbedLabel => 'リンクからのメディア（埋め込み）';

  @override
  String get messagesMediaSizeAttachmentLabel => 'アップロードされた添付ファイル';

  @override
  String get messagesMediaSizeCompactName => 'コンパクト (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'メディアサイズを小さく表示';

  @override
  String get messagesMediaSizeComfortableName => '快適 (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription => 'メディアサイズを大きく表示し、詳細を表示';

  @override
  String get messagesMediaGifsSectionTitle => 'GIFの動作';

  @override
  String get messagesMediaGifsSectionDescription => 'チャットへのGIFの挿入方法を制御します';

  @override
  String get messagesMediaGifsAutoSendLabel => '選択時にGIFを自動送信';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'カメラアップロード';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'アプリ内カメラで撮影した写真や動画をデバイスに保存するかどうかを選択します';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'デバイスに保存';

  @override
  String get messagesMediaAutocompleteSectionTitle => 'エクスプレッションの自動補完（コロン補完）';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'コロンを入力した際のエクスプレッション自動補完に表示される内容を制御します。好みに合わせて表示される候補をカスタマイズできます。';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'エクスプレッションの入力候補にデフォルトの絵文字を表示';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'エクスプレッションの入力候補にカスタム絵文字を表示';

  @override
  String get messagesMediaAutocompleteStickersLabel => 'エクスプレッションの入力候補にスタンプを表示';

  @override
  String get accessibilitySaturationTitle => '彩度';

  @override
  String get accessibilityVisualGroupTitle => '視覚';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'リンクに常に下線を表示';

  @override
  String get accessibilityShowAltTextOnImagesLabel => '画像に代替テキストを表示';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      '利用可能な場合、画像の代替テキストを画像の下に表示します。';

  @override
  String get accessibilityDimStrikethroughTextLabel => '取り消し線のテキストを薄く表示する';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DMメッセージのプレビュー';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DMメッセージのプレビューモード';

  @override
  String get accessibilityDmMessagePreviewAllName => 'すべてのメッセージ';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'すべてのDMでメッセージプレビューを表示';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => '未読のDMのみ';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      '未読メッセージがあるDMのメッセージプレビューのみ表示';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'なし';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DMリストでメッセージのプレビューを表示しない';

  @override
  String get accessibilityScreenReaderGroupTitle => 'スクリーンリーダー';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return '$productNameのスクリーンリーダーとの連携方法を制御します。';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      '新着メッセージを読み上げる';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      '開いているチャンネルに新しいメッセージが届いたときに、スクリーンリーダーで読み上げます。通知音には影響しません。';

  @override
  String get accessibilityTtsGroupTitle => 'テキスト読み上げ';

  @override
  String get accessibilityTtsGroupDescription => '音声テキストの速度を選択します。';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => '音声再生速度';

  @override
  String get accessibilityTtsPlaySampleLabel => 'サンプルを再生';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'サンプルを停止';

  @override
  String get accessibilityPreviewButtonLabel => 'プレビューボタン';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'リンクの表示例: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'プレビューユーザー';

  @override
  String get accessibilityKeyboardGroupTitle => 'キーボード';

  @override
  String get accessibilityShowTextareaFocusRingLabel => 'チャット入力欄にフォーカスリングを表示';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel => 'Escキーでキーボードモードを終了';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'コンテキストメニューのショートカットを表示';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel => '通話開始前に確認する';

  @override
  String get accessibilityAnimationGroupTitle => 'アニメーション';

  @override
  String get accessibilityReducedMotionActiveNote =>
      '視差効果を減らす設定がオンのため、コンテンツのアニメーションはデフォルトで一時停止しています。必要に応じて、個別にアニメーションをオンにできます。';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'アニメーション絵文字を再生';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIFを自動再生';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productNameにフォーカスがあるときにGIFを自動再生する';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'アニメーションを減らす設定でも再生されます。';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'アニメーションを減らす設定により一時停止中です。オンにすると、アニメーション絵文字の再生が続きます。';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'アニメーションを減らす設定により一時停止中です。オンにすると、GIFの再生が続きます。';

  @override
  String get accessibilityStickerAnimationsTitle => 'スタンプアニメーション';

  @override
  String get accessibilityStickerAnimationPreferenceLabel => 'スタンプアニメーションの設定';

  @override
  String get accessibilityStickerAlwaysAnimateName => '常にアニメーション';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'スタンプは常にアニメーション表示されます';

  @override
  String get accessibilityStickerAnimateOnInteractionName => '操作時にアニメーション';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'スタンプを押すとアニメーションが再生されます';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'スタンプにカーソルを合わせたり、操作したりするとアニメーションが再生されます';

  @override
  String get accessibilityStickerNeverAnimateName => 'アニメーションしない';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'スタンプは常にアニメーションなしで表示されます';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      '動作を減らす設定でも常にアニメーション表示されます。';

  @override
  String get accessibilityStickersReducedMotionHint =>
      '動作軽減モードでは、スタンプは操作時にアニメーション表示されます。常にアニメーション表示するには、「常にアニメーション表示」を選択してください。';

  @override
  String get accessibilityMotionGroupTitle => 'モーション';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'システムの視差効果設定に合わせる';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'このデバイスのシステムの視差効果設定に従うか、以下でカスタマイズしてください。';

  @override
  String get accessibilityReducedMotionOverrideLabel => '動きを減らす';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'アニメーションと画面遷移を無効にします。現在はシステム設定によって制御されています。';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'アプリ全体のアニメーションと画面遷移を無効にします。';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'アニメーションタブで、アニメーション絵文字、GIF、スタンプの表示を管理できます。';

  @override
  String get accessibilityConfirmStartCallTitle => '通話を開始しますか？';

  @override
  String get accessibilityConfirmStartCallDescription => 'この通話を開始してもよろしいですか？';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => '通話を開始';

  @override
  String get accessibilityTtsSampleDescription => '選択した速度でサンプル行が読み上げられます。';

  @override
  String get accessibilityTtsSampleText =>
      '博士、私は未来から来ました。あなたが発明したタイムマシンに乗って。1985年に戻るには、あなたの助けが必要です。';

  @override
  String get accessibilityTtsUnsupportedDescription => 'このデバイスでは音声合成が利用できません。';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      '音声の再生に失敗しました。もう一度お試しいただくか、音声出力が機能しているかご確認ください。';

  @override
  String get ttsSubstitutionUnknownUser => '不明なユーザー';

  @override
  String get ttsSubstitutionUnknownRole => '不明なロール';

  @override
  String get ttsSubstitutionUnknownChannel => '不明なチャンネル';

  @override
  String get ttsSubstitutionCodeBlock => 'コードブロック';

  @override
  String get ttsSubstitutionSpoiler => 'ネタバレ';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '絵文字 $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'スラッシュ$commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName、$formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorNameへの返信で、$authorNameさんが次のように言いました：$formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorNameが$description';
  }

  @override
  String get ttsSentSticker => 'スタンプを送信';

  @override
  String get ttsSentAttachment => '添付ファイルを送信しました';

  @override
  String ttsSentAttachments(int count) {
    return '$count 件の添付ファイルを送信しました';
  }

  @override
  String get ttsSentEmbed => '埋め込みを送信しました';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author が $summary を送信しました';
  }

  @override
  String get dmListSentAnAttachment => '添付ファイルを送信しました';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$usernameがこのチャンネルにメッセージをピン留めしました。';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$usernameが$userNameをグループに追加しました。';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$usernameがグループにメンバーを追加しました。';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$usernameがグループを退出しました。';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$usernameが$userNameをグループから削除しました。';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$usernameがグループからメンバーを削除しました。';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$usernameがチャンネル名を「$newName」に変更しました。';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$usernameがチャンネル名を変更しました。';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$usernameがチャンネルアイコンを変更しました。';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$usernameが通話を開始しました。';
  }

  @override
  String get systemCallJoinTheCall => '通話に参加';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$usernameさんが通話を開始しました。通話時間は$durationでした。';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$usernameさんからの通話に出られませんでした。通話時間は$durationでした。';
  }

  @override
  String systemCallMissed(String username) {
    return '$usernameさんからの通話を見逃しました。';
  }

  @override
  String get systemCallDurationFewSeconds => '数秒';

  @override
  String get systemCallDurationMinute => '1分';

  @override
  String get systemCallDurationOneYear => '1年';

  @override
  String get systemCallDurationOneMonth => '1か月';

  @override
  String get systemCallDurationOneWeek => '1週間';

  @override
  String get systemCallDurationOneDay => '1日';

  @override
  String get systemCallDurationOneHour => '1時間';

  @override
  String systemCallDurationYears(int count) {
    return '$count年';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$countか月';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count週間';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count 日';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count 時間';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count分';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'このメッセージを表示するには、$productNameをアップデートしてください。';
  }

  @override
  String get voiceConnectionConfirmTitle => '音声接続の確認';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このボイスチャンネルにはすでに$count台の他のデバイスから接続されています。どうしますか？',
      one: 'このボイスチャンネルにはすでに1台の他のデバイスから接続されています。どうしますか？',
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
  String get voiceConnectionConfirmSwitch => 'このデバイスに切り替える';

  @override
  String get voiceConnectionConfirmJustJoin => '参加する（他の接続は維持）';

  @override
  String get voiceConnectionConfirmDoNothing => '参加しない';

  @override
  String get voiceJoinFailedTitle => 'ボイスに参加できませんでした';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      '他のデバイスから切断できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get voiceChannelJoin => 'ボイスチャンネルに参加';

  @override
  String get voiceCallJoin => '通話に参加';

  @override
  String get voiceChannelJoinConnect => 'ボイスに接続';

  @override
  String get voiceChannelNoConnectPermission => 'このボイスチャンネルに参加する権限がありません';

  @override
  String get voiceChannelE2eeEncrypted =>
      'マイク、カメラ、画面共有のコンテンツはエンドツーエンドで暗号化されています。';

  @override
  String get voiceCallE2eeEncrypted => 'マイク、カメラ、画面共有のコンテンツはエンドツーエンドで暗号化されています。';

  @override
  String get voiceChannelE2eeBroken =>
      'サポートされていない参加者がこのボイスチャンネルにいるため、エンドツーエンド暗号化は利用できません。';

  @override
  String get voiceCallE2eeBroken =>
      'サポートされていない参加者がいるため、この通話ではエンドツーエンド暗号化を利用できません。';

  @override
  String get voiceE2eeUpdateRequired =>
      'この暗号化された通話に参加する前に、このクライアントを更新する必要があります。';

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
      'マイクを開始できませんでした。通話には接続されたままです。';

  @override
  String get voiceChannelStatusConnecting => '接続中…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'モバイル端末';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'デスクトップ';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'コミュニティによってミュートされています';

  @override
  String get voiceParticipantTooltipMuted => 'ミュート中';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'コミュニティによってミュート解除不可にされています';

  @override
  String get voiceParticipantTooltipDeafened => 'スピーカーミュート中';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return '接続: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '参加者$count名',
      one: '参加者1名',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => '脱退';

  @override
  String get voiceControlMute => 'ミュート';

  @override
  String get voiceControlUnmute => 'ミュート解除';

  @override
  String get voiceControlDeafen => 'スピーカーミュート';

  @override
  String get voiceControlUndeafen => 'スピーカーミュートを解除';

  @override
  String get voiceControlVideo => 'ビデオ';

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
  String get voiceControlFlipCamera => 'カメラを切り替える';

  @override
  String get voiceControlScreenShare => '画面共有';

  @override
  String get voiceScreenShareNotificationText => '画面を共有しています。';

  @override
  String get voiceControlDisconnect => '切断';

  @override
  String get voiceInChat => 'ボイスチャットに参加中';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => '接続に失敗しました';

  @override
  String get voiceConnectionRetry => '再試行';

  @override
  String get voiceConnectionDismiss => '閉じる';

  @override
  String get voiceCallControlsSheetLabel => '通話コントロール';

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
  String get voiceConnectionDisconnected => '切断されました';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping：${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => '遅延を測定中…';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabelへ移動';
  }

  @override
  String get shellResizeSidebar => 'サイドバーのサイズを変更';

  @override
  String get voiceConnectionTitle => '音声接続';

  @override
  String get voiceConnectionAdvancedStats => '詳細設定';

  @override
  String get voiceShowCallAvatars => '通話アバターを表示';

  @override
  String get voiceShowConnectionId => '接続IDを表示';

  @override
  String get voiceAudioProcessing => '音声処理';

  @override
  String get voiceConnectionSessionSection => 'セッション';

  @override
  String get voiceConnectionDurationLabel => '時間';

  @override
  String get voiceConnectionParticipantsLabel => '参加者';

  @override
  String get voiceConnectionNetworkSection => 'ネットワーク';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'ジッター';

  @override
  String get voiceConnectionSendLabel => '送信';

  @override
  String get voiceConnectionReceiveLabel => '受信';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes分 $seconds秒';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency ミリ秒';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ミリ秒';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'マイクをミュート';

  @override
  String get userAreaUnmuteMicrophone => 'マイクのミュートを解除';

  @override
  String get userAreaUserSettings => 'ユーザー設定';

  @override
  String get voiceParticipantMenuViewProfile => 'プロフィールを見る';

  @override
  String get voiceParticipantMenuReport => '報告';

  @override
  String get voiceParticipantMenuFocus => 'この人にフォーカス';

  @override
  String get voiceParticipantMenuUnfocus => 'フォーカスを外す';

  @override
  String get voiceParticipantMenuCommunityMute => 'コミュニティミュート';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'コミュニティスピーカーミュート';

  @override
  String get voiceParticipantMenuUserVolume => 'ユーザーの音量';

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
  String get voiceParticipantMenuStreamVolume => 'ストリーム音量';

  @override
  String get voiceParticipantMenuStopStreaming => 'ストリーミングを停止';

  @override
  String get voiceControlChat => 'チャット';

  @override
  String get voiceCallViewModeLabel => '表示';

  @override
  String get voiceCallViewModeGrid => 'グリッド';

  @override
  String get voiceCallViewModeFocus => 'フォーカス';

  @override
  String get voicePanelSettingsSectionTitle => '音声設定';

  @override
  String get voicePanelUseEarpieceLabel => 'イヤースピーカーを使用';

  @override
  String get voiceOutputRouteSpeaker => 'スピーカー';

  @override
  String get voiceOutputRouteEarpiece => '受話口';

  @override
  String get voiceOutputRouteHeadset => 'ヘッドホン';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'オーディオ出力を変更';

  @override
  String get voicePanelOnlyShowVideosLabel => '動画のみ表示';

  @override
  String get voicePanelOnlyShowVideosDescription => 'カメラをオンにしている参加者のみを表示';

  @override
  String get voicePanelShowOwnCameraLabel => '自分のカメラを表示';

  @override
  String get voicePrioritizeSpeakersLabel => '発言者を優先表示';

  @override
  String get voiceTextChatShow => 'チャットを表示';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の未読メッセージがあります',
      one: '$count件の未読メッセージがあります',
    );
    return '$_temp0 チャットを表示';
  }

  @override
  String get voiceCameraPermissionRequired => 'ビデオにはカメラの権限が必要です。';

  @override
  String get voiceMicPermissionRequired =>
      'この通話でミュートを解除するには、マイクへのアクセスを許可してください。';

  @override
  String get voiceErrorScreenShareToggle => '画面共有を開始できませんでした。もう一度お試しください。';

  @override
  String get voiceErrorScreenSharePermissionDenied => '画面共有の権限が拒否されました。';

  @override
  String get voiceErrorScreenShareUnsupported => 'このデバイスでは画面共有は利用できません。';

  @override
  String get voiceWatchStream => '配信を見る';

  @override
  String get voiceStopWatching => '視聴を停止';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => '現在のストリームの視聴を停止';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => '全画面表示';

  @override
  String get voiceScreenShareExitFullscreenTooltip => '全画面表示を終了';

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
    return 'ズーム $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'ブロードキャスト中です';

  @override
  String get voiceOwnScreenShareSubtitle => 'あなたのストリームは参加者に公開されています。';

  @override
  String get voiceBlockedParticipantVideoHidden => 'ブロックしたユーザーの映像';

  @override
  String get voiceLiveBadge => 'ライブ';

  @override
  String get dmVoiceViewCall => '通話を表示';

  @override
  String get dmVoiceCallFullScreen => 'フルスクリーン';

  @override
  String get dmVoiceCallFullScreenTooltip => '通話をフルスクリーンで開く';

  @override
  String get dmVoiceStripStatusConnecting => '接続中…';

  @override
  String get dmVoiceStripStatusInCall => '通話中';

  @override
  String get dmVoiceEmbeddedFallbackTitle => '音声通話';

  @override
  String get dmVoiceCallBarConnecting => '接続中…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'ダイレクト通話';

  @override
  String get dmVoiceCallBarGroupPrimary => 'グループ通話';

  @override
  String get dmVoiceCallBarIssueFallback => 'ボイスの問題';

  @override
  String get dmVoiceFullscreenTitle => '音声';

  @override
  String get voiceCallBarGuildConnectedFallback => 'ボイス接続済み';

  @override
  String get notificationsPageTitle => '通知';

  @override
  String get notificationsFilterUnreads => '未読';

  @override
  String get notificationsFilterMentions => 'メンション';

  @override
  String get notificationsBookmarksTooltip => 'ブックマーク';

  @override
  String get notificationsMentionFilterTooltip => 'メンションを絞り込む';

  @override
  String get notificationsMentionFiltersTitle => 'メンションフィルタ';

  @override
  String get notificationsMentionIncludeEveryone => '@everyoneと@hereメンションを含める';

  @override
  String get notificationsMentionIncludeRoles => 'ロールメンションを含める';

  @override
  String get notificationsMentionIncludeGuilds => 'コミュニティのメンションをすべて含める';

  @override
  String get notificationsNoUnreadTitle => '未読メッセージはありません';

  @override
  String get notificationsNoUnreadBody => 'すべて確認済みです。';

  @override
  String get notificationsNoMentionsTitle => '最近のメンションはありません';

  @override
  String get notificationsNoMentionsBody => 'あなたへの@メンションはすべて7日間ここに表示されます。';

  @override
  String get notificationsMentionsEndTitle => '最後まで表示しました';

  @override
  String get notificationsMentionsEndBody => '最近のメンションはすべて確認しました。すぐにまた表示されます。';

  @override
  String get notificationsJump => 'ジャンプ';

  @override
  String get notificationsRemoveMentionTooltip => 'メンションを削除';

  @override
  String get notificationsViewAllUnread => '未読をすべて表示';

  @override
  String get notificationsMarkAsRead => '既読にする';

  @override
  String get notificationsExpand => '展開';

  @override
  String get notificationsCollapse => '折りたたむ';

  @override
  String get notificationsMessageUnavailable => 'このメッセージを読み込めませんでした。';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$authorさんが$placeであなたをメンションしました：';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$authorさんが$placeであなたに返信しました：';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$authorさんがあなたをメンションしました：';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$authorさんがあなたに返信しました：';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => '返信を送信';

  @override
  String get notificationsRecentActivity => '最近のアクティビティ';

  @override
  String get notificationsRemoveNotification => '通知を削除';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining文字残っています';
  }

  @override
  String get characterCounterTooLong => 'メッセージが長すぎます';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'メッセージは最大$maxLengthString文字までです。送信するには、このメッセージを短くしてください。';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining文字残っています。$productNameを入手すると、最大$premiumMaxLength文字まで書けます。';
  }

  @override
  String get chatMessageFailedToSend => 'メッセージの送信に失敗しました';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'メッセージの送信に失敗しました。オプションを表示するにはタップしてください。';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'メッセージを配信できませんでした。これは通常、受信者とコミュニティを共有していないか、受信者が友人からのダイレクトメッセージのみを受け付けているためです。また、$settingsPathでご自身のダイレクトメッセージのプライバシー設定を調整する必要がある場合もあります。';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'メッセージを送信できませんでした。ダイレクトメッセージを送信するには、アカウントの登録が必要です。';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'メッセージを送信できませんでした。メッセージを送信するには、アカウントを登録する必要があります。';

  @override
  String get chatSendFailureContentBlocked =>
      'メッセージは安全システムによって不適切と判断されたため、送信できませんでした。誤りだと思われる場合は、サポートにお問い合わせください。';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'メッセージは安全システムによって不適切と判断されたため、送信できませんでした。誤りだと思われる場合は、このインスタンスの管理者にお問い合わせください。';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'このコンテキストで許可されていない成人向け絵文字またはステッカーが含まれているため、メッセージを配信できませんでした。';

  @override
  String get chatClientSystemOnlyYouCanSee => 'あなただけがこのメッセージを見ることができます。';

  @override
  String get chatClientSystemDismiss => '閉じる';

  @override
  String get privacyDashboardCommunicationSection => 'コミュニケーション';

  @override
  String get privacyDashboardProfilePrivacySection => 'プロフィールプライバシー';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection => '友達とダイレクトメッセージ';

  @override
  String get privacyDashboardActivitySharingSection => 'アクティビティの共有';

  @override
  String get privacyDashboardSensitiveContentSection => 'センシティブなコンテンツ';

  @override
  String get privacyDashboardDataExportSection => 'データのエクスポート';

  @override
  String get privacyDashboardDataDeletionSection => 'データ削除';

  @override
  String get privacyDashboardProfilePrivacyTitle => '自分のプロフィール全体を閲覧できるユーザー';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities => '友達とすべてのコミュニティ';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'プロフィール全体が友達とコミュニティのメンバーに公開されます';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities => '友達と小規模コミュニティのみ';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'あなたの完全なプロフィールは、友達とメンバー数が200人以下のコミュニティのメンバーに表示されます';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => '友達のみ';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'プロフィール全体は友達にのみ表示されます';

  @override
  String get privacyDashboardFriendRequestsTitle => '友達リクエスト';

  @override
  String get privacyDashboardFriendRequestsEveryone => '全員';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => '友達の友達';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'コミュニティメンバー';

  @override
  String get privacyDashboardDirectMessagesTitle => 'ダイレクトメッセージ';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'コミュニティメンバーからのダイレクトメッセージを許可';

  @override
  String get privacyDashboardDirectMessagesBots => 'コミュニティボットからのダイレクトメッセージを許可';

  @override
  String get privacyDashboardIncomingCallsTitle => '着信';

  @override
  String get privacyDashboardAllowedCallers => '着信を許可する相手';

  @override
  String get privacyDashboardIncomingCallNobodyDesc => 'すべての着信をブロックする';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      '友達からの通話のみを許可する（推奨）';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      '友達と、追加で選択したグループからの通話を許可する';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc => '知らない人からの着信も許可する';

  @override
  String get privacyDashboardAdditionalGroups => '追加のグループ';

  @override
  String get privacyDashboardRingBehavior => '着信時の動作';

  @override
  String get privacyDashboardSilentCalls => '全員からの着信をサイレントにする';

  @override
  String get privacyDashboardGroupDmTitle => '自分をグループチャットに追加できる人';

  @override
  String get privacyDashboardAllowedInvites => '招待を許可する相手';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'グループチャットへの追加を許可するかどうか、全員に確認する';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      '友達のみがあなたを招待できるようにする（推奨）';

  @override
  String get privacyDashboardGroupDmCustomDesc => '友達やその他のグループからの追加を許可する';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      '誰でも確認なしでグループチャットに追加できるようにする';

  @override
  String get privacyDashboardVoiceActivityTitle => '「オンライン中」での音声アクティビティ';

  @override
  String get privacyDashboardShareVoiceActivity => '音声アクティビティを友達と共有する';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'すべての友達と音声アクティビティを共有しますか？';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'すべての友達との音声アクティビティの共有を停止しますか？';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'これから、すべての友達（今後追加される友達も含む）に音声アクティビティが共有されます。全員に更新が送信され、次に変更できるのは24時間後です。';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'これから、すべての友達（今後追加される友達も含む）への音声アクティビティの共有を停止します。全員に更新が送信され、次に変更できるのは24時間後です。';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm => 'はい、すべての友達と共有します';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'はい、共有を停止します';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time後に再度利用可能になります';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated => '音声アクティビティの共有設定を更新しました';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      '現在、音声アクティビティの共有を更新できませんでした';

  @override
  String get privacyDashboardDataExportDesc =>
      'メッセージや添付ファイルのURLなど、アカウントデータのダウンロード可能なアーカイブを作成します。ほとんどのユーザーはすべてのデータを希望しますが、以下で範囲を絞り込むこともできます。';

  @override
  String get privacyDashboardExportMyData => 'データをエクスポート';

  @override
  String get privacyDashboardDataDeletionDesc =>
      '送信したメッセージをDM、グループDM、コミュニティから完全に削除します。この処理はバックグラウンドで実行され、完了するとDMでお知らせします。';

  @override
  String get privacyDashboardDeleteMyMessages => '自分のメッセージを削除';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'コミュニティメンバーからのダイレクトメッセージを許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'コミュニティメンバーからのダイレクトメッセージをブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'ボットからのダイレクトメッセージを許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'ボットからのダイレクトメッセージをブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      '既存のコミュニティのメンバーからのダイレクトメッセージも許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      '既存のコミュニティのメンバーからのダイレクトメッセージもブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      '既存のコミュニティのボットからのダイレクトメッセージも許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      '既存のコミュニティにいるbotもブロックしますか？';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'コミュニティごとにこの設定を変更することもできます。コミュニティ名を長押しして「プライバシー設定」を選択してください。';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'すべてのコミュニティで許可';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'すべてのコミュニティでブロック';

  @override
  String get privacyDashboardDmConfirmSkip => 'この手順をスキップ';

  @override
  String get privacyDashboardDataRequestGoBack => '戻る';

  @override
  String get privacyDashboardDataRequestExportTitle => 'データをエクスポート';

  @override
  String get privacyDashboardDataRequestDeleteTitle => '自分のメッセージを削除';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'できるだけ早く処理します。アーカイブの準備ができましたら、メールでお知らせします。';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'できるだけ早く処理します。完了したらDMでお知らせします。';

  @override
  String get privacyDashboardDataRequestScopeTitle => '含めるもの';

  @override
  String get privacyDashboardDataRequestExportEverything => 'すべて';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      '送信したすべてのメッセージ、アカウント設定、メンバーシップ、メタデータをエクスポートします。';

  @override
  String get privacyDashboardDataRequestExportCustom => 'カスタム選択';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'アーカイブに含める会話の種類、コミュニティ、期間を選択してください。';

  @override
  String get privacyDashboardDataRequestDeleteSelected => '含めるものを選択';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      '削除する会話の種類を選択してください。';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible => 'アクセスできなくなった場所のみ';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      '退出した、または退出させられたコミュニティとグループDMのメッセージのみを削除します。';

  @override
  String get privacyDashboardDataRequestKindsTitle => '会話の種類';

  @override
  String get privacyDashboardDataRequestKindsBody => '含める会話の種類を切り替えます。';

  @override
  String get privacyDashboardDataRequestKindDms => '開いているDM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => '閉じたDM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'グループDM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'コミュニティ';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'コミュニティを選択';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'コミュニティフィルター';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      '選択したものを除くすべてを含める';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => '選択した項目のみ';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      '現在、コミュニティに参加していません。';

  @override
  String get privacyDashboardDataRequestWhenTitle => '期間';

  @override
  String get privacyDashboardDataRequestDateMode => '期間';

  @override
  String get privacyDashboardDataRequestAllTime => '全期間';

  @override
  String get privacyDashboardDataRequestCustomRange => '期間を指定';

  @override
  String get privacyDashboardDataRequestStartDate => '開始日';

  @override
  String get privacyDashboardDataRequestEndDate => '終了日';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      '開始日または終了日を空欄にすると、その側は制限なしになります。';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      '少なくとも1種類の会話を選択してください。';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      '開始日は終了日より前に設定してください。';

  @override
  String get privacyDashboardDataRequestConfirmTitle => '内容を確認して確定';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'これまでに送信したすべてのメッセージをダウンロード可能なアーカイブとして作成し、準備ができたらメールでお知らせします。メール内のダウンロードリンクは7日後に期限切れになります。';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      '以下のフィルターに一致するダウンロード可能なアーカイブを作成し、準備ができたらメールでお知らせします。メール内のダウンロードリンクは7日後に期限切れになります。';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      '以下のフィルターに一致するメッセージを完全に削除します。この操作は元に戻せません。';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      '一度開始すると元に戻せません。完了したらDMでお知らせします。';

  @override
  String get privacyDashboardDataRequestRequestExport => 'データエクスポートをリクエスト';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'メッセージを削除';

  @override
  String get privacyDashboardDataRequestSummaryScope => '範囲';

  @override
  String get privacyDashboardDataRequestSummaryConversations => '会話';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'コミュニティ';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => '期間';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'なし';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return '$startから';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$endまで';
  }

  @override
  String privacyDashboardDataRequestSummaryBetween(String start, String end) {
    return '$start～$end';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildExclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコミュニティを除くすべて',
      one: '$countコミュニティを除くすべて',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコミュニティのみ',
      one: '$countコミュニティのみ',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => '開いているダイレクトメッセージ';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed => '閉じたダイレクトメッセージ';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'ダイレクトメッセージ（開いているもの・閉じたもの）';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'グループDM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => 'コミュニティ';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '$hours時間',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '$minutes分',
    );
    return '$_temp0と$_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '$hours時間',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒',
      one: '$seconds秒',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'プライバシー設定の読み込みに失敗しました';

  @override
  String get privacyDashboardRetry => '再試行';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      '機密コンテンツの設定の保存に失敗しました。';

  @override
  String get privacyDashboardDataRequestFailed => 'リクエストを完了できませんでした。';

  @override
  String get chatMessageDeleteFailed => 'メッセージの削除に失敗しました';

  @override
  String get chatMessageAddReaction => 'リアクションを追加';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'メッセージをダブルタップしてリアクション:';

  @override
  String get doubleTapEditHint => '自分のメッセージをダブルタップして編集';

  @override
  String get doubleTapReactionEdit => '編集';

  @override
  String get doubleTapReactionEditTitle => 'デフォルトを編集';

  @override
  String get doubleTapReactionEditSubtitle => 'ダブルタップの絵文字を選択';

  @override
  String get messagesMediaGesturesSectionTitle => 'ジェスチャー';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'メッセージのダブルタップとスワイプの動作を設定します。';

  @override
  String get messagesMediaGesturesReactionLabel => 'リアクション絵文字';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'ダブルタップでリアクションを追加する設定のときに使われます。';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'ダブルタップの動作';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'リアクションを追加';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'ダブルタップ用のデフォルト絵文字をリアクションとして追加します。';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'メッセージを編集';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      '自分が送信したメッセージの編集画面を開きます。他のメッセージには何も起こりません。';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'なし';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'ダブルタップは無効です。';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => '右から左へのスワイプ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => 'スワイプで返信';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'メッセージをスワイプして返信します。自分のメッセージは長押しで編集できます。';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'チャンネルの詳細を表示';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'メッセージをスワイプするか、チャンネルのヘッダーをタップすると、サイドパネルにチャンネルの詳細が表示されます。';

  @override
  String get chatMessageEdit => 'メッセージを編集';

  @override
  String get chatMessageReply => '返信';

  @override
  String get notificationReplyPlaceholder => 'メッセージ';

  @override
  String get notificationReplyFailed => '返信を送信できませんでした';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'メッセージ';

  @override
  String get notificationChannelDirectMessages => 'ダイレクトメッセージ';

  @override
  String get notificationChannelForumPosts => '新しいフォーラム投稿';

  @override
  String get notificationChannelMessagesSilent => 'サウンドなしのメッセージ';

  @override
  String get notificationChannelDirectMessagesSilent => 'サウンドなしのダイレクトメッセージ';

  @override
  String get notificationChannelDescription => 'メッセージとアラート';

  @override
  String get notificationNewMessageFallback => '新しいメッセージ';

  @override
  String get notificationLocalUserName => '自分';

  @override
  String get notificationGroupDmTitle => 'グループDM';

  @override
  String get notificationUnknownSender => '不明';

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
  String get chatMessageForward => '転送';

  @override
  String get forwardMessageTitle => 'メッセージを転送';

  @override
  String get forwardSearchHint => 'チャンネルまたはDMを検索';

  @override
  String get forwardDirectMessagesSection => 'ダイレクトメッセージ';

  @override
  String get forwardCommentHint => 'コメントを追加（任意）';

  @override
  String forwardSendButton(int count, int limit) {
    return '送信 ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'チャンネルが見つかりませんでした';

  @override
  String get forwardSuccessToast => 'メッセージを転送しました';

  @override
  String get forwardCommentSlowmodeDisabled =>
      '選択したチャンネルでスローモードが有効になっているため、コメントは利用できません。';

  @override
  String get forwardSendSlowmodeBlocked =>
      '選択したチャンネルのいずれかでスローモードが解除されるまで待っています。';

  @override
  String get slowmodeRateLimitedTitle => 'スローモードがオンです';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'スローモードがオンです。次のメッセージを送信するまで$durationお待ちください。';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'スローモード中はダイレクトアップロードが無効になります。';

  @override
  String get shareMediaTitle => '共有';

  @override
  String get shareMediaMessageHint => 'メッセージを追加（任意）…';

  @override
  String get shareMediaSendButton => '送信';

  @override
  String get shareMediaSuccessToast => 'メディアを共有しました';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count 件先に共有しました';
  }

  @override
  String get shareMediaFailedToast => 'メディアの共有に失敗しました';

  @override
  String get forwardDestinationNoSendPermission => 'ここにメッセージを送信できません';

  @override
  String get forwardDestinationNoEmbedPermission => 'ここにリンクを埋め込めません';

  @override
  String get forwardDestinationNoAttachPermission => 'ここにファイルを添付できません';

  @override
  String get forwardDestinationGuildSendDisabled => 'このコミュニティではメッセージを送信できません';

  @override
  String get forwardDestinationTimedOut => 'このコミュニティではタイムアウト中です';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'スローモード - $remaining待機';
  }

  @override
  String get chatMessageCopyText => 'メッセージをコピー';

  @override
  String get chatMessageCopyEmbedText => '埋め込みテキストをコピー';

  @override
  String get chatMessageTranslate => '翻訳';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$languageから翻訳';
  }

  @override
  String get chatMessageSeeOriginal => '元のメッセージを表示';

  @override
  String get chatMessageSeeTranslation => '翻訳を表示';

  @override
  String get chatMessageTranslating => '翻訳中…';

  @override
  String get chatMessageTranslateFailed => 'このメッセージを翻訳できませんでした。';

  @override
  String get chatMessageTranslateUnavailable => 'このデバイスでは翻訳を利用できません。';

  @override
  String get chatMessageSpeak => 'メッセージを読み上げる';

  @override
  String get chatMessageStopSpeaking => '読み上げを停止';

  @override
  String get chatMessagePin => 'メッセージをピン留め';

  @override
  String get chatMessageUnpin => 'メッセージのピン留めを解除';

  @override
  String get chatMessageUnpinIt => 'ピン留めを解除';

  @override
  String get chatMessageBookmark => 'メッセージをブックマーク';

  @override
  String get chatMessageRemoveBookmark => 'ブックマークを削除';

  @override
  String get chatMessageMarkAsUnread => '未読にする';

  @override
  String get chatMessageCopyMessageLink => 'メッセージリンクをコピー';

  @override
  String get chatMessageOpenLink => 'リンクを開く';

  @override
  String get chatMessageCopyLink => 'リンクをコピー';

  @override
  String get chatMessageCopyMessageId => 'メッセージIDをコピー';

  @override
  String get chatMessageViewReactions => 'リアクションを見る';

  @override
  String get chatMessageRemoveAllReactions => 'リアクションをすべて削除';

  @override
  String get chatMessageDebug => 'メッセージをデバッグ';

  @override
  String get messageAlertNote => 'メモ';

  @override
  String get messageAlertTip => 'ヒント';

  @override
  String get messageAlertImportant => '重要';

  @override
  String get messageAlertWarning => '警告';

  @override
  String get messageAlertCaution => '注意';

  @override
  String get chatMessageDebugSheetTitle => 'メッセージをデバッグ';

  @override
  String get chatMessageDebugCopyJson => 'JSONをコピー';

  @override
  String get chatMessageDebugJsonCopiedToast => 'メッセージJSONをクリップボードにコピーしました';

  @override
  String get chatReactionsSheetTitle => 'リアクション';

  @override
  String get chatReactionsSheetEmpty => 'まだ誰もリアクションしていません。';

  @override
  String get chatReactionAddFailed => 'リアクションの追加に失敗しました';

  @override
  String get chatReactionRemoveFailed => 'リアクションの削除に失敗しました';

  @override
  String get chatMessageReport => 'メッセージを報告';

  @override
  String get reportFlowTitleMessage => 'メッセージを報告';

  @override
  String get reportFlowTitleUserProfile => 'プロフィールを報告';

  @override
  String get reportFlowTitleCommunity => 'コミュニティを報告';

  @override
  String get reportFlowSummaryTitle => '報告内容の確認';

  @override
  String get reportFlowSummarySubtitle => '送信する前に、内容が正しいか確認してください。';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'ルール違反だと正直に思うものだけを報告してください。報告の悪用は、当社の$guidelinesに違反します。';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'コミュニティガイドライン';

  @override
  String get reportFlowDisclaimerNoLink =>
      'ルール違反だと正直に思うものだけを報告してください。同じ報告を複数回送信しないでください。';

  @override
  String get reportFlowSelectedMessage => '報告するメッセージ';

  @override
  String get reportFlowSelectedPerson => '報告する相手';

  @override
  String get reportFlowSelectedCommunity => '報告するコミュニティ';

  @override
  String get reportFlowReportCategory => 'あなたの回答';

  @override
  String get reportFlowSubmit => '報告を送信';

  @override
  String get reportFlowBack => '戻る';

  @override
  String get reportFlowNext => '次へ';

  @override
  String get reportFlowDone => '完了';

  @override
  String get reportFlowThankYouTitle => '報告を送信しました';

  @override
  String get reportFlowThankYouNoReportTitle => 'お知らせいただきありがとうございます';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productNameの安全チームがあなたの報告を確認します。あなたからの報告であることは明かしません。';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'このインスタンスの管理者があなたの報告を確認します。あなたからの報告であることは明かしません。';

  @override
  String get reportFlowThankYouNoReportBody =>
      'お知らせいただきありがとうございます。この内容だけでは規約違反にはあたらないため、報告は送信されませんでした。もし誰かを標的にしたり、差別的な言葉を使用したりしている場合は、再度報告して「攻撃的または有害なコンテンツ」を選択してください。';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'お知らせいただきありがとうございます。この内容だけでは規約違反にはあたらないため、報告は送信されませんでした。';

  @override
  String get reportFlowMoreYouCanDo => '選択肢';

  @override
  String reportFlowBlockName(String name) {
    return '$nameをブロック';
  }

  @override
  String get reportFlowBlockDescription =>
      '相手のメッセージを非表示にし、相手があなたにダイレクトメッセージを送れないようにします';

  @override
  String get reportFlowBlockButton => 'ブロック';

  @override
  String get reportFlowBlockedButton => 'ブロック中';

  @override
  String get reportFlowUrgentBanner =>
      '誰かに差し迫った危険がある場合は、まず現地の警察や救急などの緊急通報先に連絡してください。';

  @override
  String get reportFlowLoadFailed => '報告フォームを読み込めませんでした。';

  @override
  String get reportFlowTryAgain => '再試行';

  @override
  String get reportFlowOutdated => '報告フォームが変更されました。最初からやり直してください。';

  @override
  String get reportFlowAlreadyReported => 'このメッセージはすでに報告済みです。';

  @override
  String get reportFlowAlreadyReportedProfile => 'このプロフィールは本日すでに報告済みです。';

  @override
  String get reportFlowAlreadyReportedCommunity => 'このコミュニティはすでに報告済みです。';

  @override
  String get reportFlowRateLimited => '報告の送信間隔が短すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get reportFlowSubmitFailed => '報告を送信できませんでした。もう一度お試しください。';

  @override
  String get reportFlowAccountSetupRequired =>
      '報告を送信するには、アカウントを登録してメールアドレスを確認してください。';

  @override
  String get chatMessageSuppressEmbeds => '埋め込みを非表示';

  @override
  String get chatMessageUnsuppressEmbeds => '埋め込みを再表示';

  @override
  String get chatMessageDelete => 'メッセージを削除';

  @override
  String get chatMessageDeleteConfirmTitle => 'メッセージを削除';

  @override
  String get chatMessageDeleteConfirmDescription => 'このメッセージを削除してもよろしいですか？';

  @override
  String get chatMessageDeleteAttachment => '添付ファイルを削除';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'この添付ファイルを削除してもよろしいですか？';

  @override
  String get chatMessageEditAttachmentAltText => '代替テキストを編集';

  @override
  String get chatMessageMore => 'その他';

  @override
  String get chatEditingMessage => 'メッセージを編集中';

  @override
  String get chatReplyOriginalDeleted => '元のメッセージは削除されました';

  @override
  String get chatReplyOriginalFailedToLoad => '元のメッセージを読み込めませんでした';

  @override
  String get chatReplyAttachedMedia => 'メディアが添付されています';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ブロックされたメッセージ$count件',
      one: 'ブロックされたメッセージ1件',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のスパムメッセージの可能性',
      one: 'スパムメッセージの可能性が1件',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor => '元の投稿者がブロックされているため、返信は非表示です。';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      '元の投稿者がスパムユーザーとしてマークされているため、返信は非表示になっています。';

  @override
  String get devMarkAsSpamLocally => 'ローカルでスパムとしてマーク';

  @override
  String get devIgnoreSpamFlag => 'スパム判定を無視';

  @override
  String get chatMessagesLoadError => 'メッセージを読み込めませんでした。';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'メッセージの読み込みに失敗しました';

  @override
  String get chatReplyMentionOverrideTitle => 'メンション設定を上書きしますか？';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNicknameさんは返信時にメンションされることを希望しています。メンションなしで送信しますか？';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNicknameさんはメンションなしの返信を希望しています。このままメンションを付けて送信しますか？';
  }

  @override
  String get chatReplyMentionIgnorePreference => '設定を無視';

  @override
  String get chatReplyMentionDisableTooltip =>
      'クリックすると、返信先のユーザーへのメンションをオフにします。';

  @override
  String get chatReplyMentionEnableTooltip => 'クリックすると、返信先のユーザーへのメンションをオンにします。';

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
  String get chatReplyMentionAccessibilityLabel => '返信相手をメンション';

  @override
  String get chatReplyMentionOn => 'オン';

  @override
  String get chatReplyMentionOff => 'オフ';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorNameに返信中';
  }

  @override
  String chatForwardedFrom(String source) {
    return '$sourceから転送';
  }

  @override
  String get chatForwardedLabel => '転送';

  @override
  String get chatForwardedFromLabel => '転送元';

  @override
  String get chatReplyCancel => '返信をキャンセル';

  @override
  String get chatEditMessageHint => 'メッセージを編集';

  @override
  String get chatEditNoChanges => '保存する変更はありません';

  @override
  String get chatEditFailed => 'メッセージを更新できませんでした';

  @override
  String get chatEditFailedEditAgain => 'もう一度編集';

  @override
  String get chatChannelNotReady => 'このチャンネルはまだ準備ができていません。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageEdited => '（編集済み）';

  @override
  String get chatMessageSilent => 'これは@silentメッセージです。';

  @override
  String chatMessageTimestampToday(String time) {
    return '今日 $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return '昨日 $time';
  }

  @override
  String get mediaViewerImagePreview => '画像プレビュー';

  @override
  String get mediaViewerClose => 'メディアビューアを閉じる';

  @override
  String get mediaViewerOpenInBrowser => 'ブラウザで開く';

  @override
  String get mediaViewerOptions => 'メディアオプション';

  @override
  String get mediaViewerCopyLink => 'リンクをコピー';

  @override
  String get mediaViewerForward => '転送';

  @override
  String get mediaViewerZoomIn => '拡大';

  @override
  String get mediaViewerZoomOut => '縮小';

  @override
  String get mediaViewerPreviousAttachment => '前の添付ファイル';

  @override
  String get mediaViewerNextAttachment => '次の添付ファイル';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return '添付ファイル $index';
  }

  @override
  String get mediaViewerDismissBackdrop => '閉じる';

  @override
  String get videoPlayerPlay => '再生';

  @override
  String get videoPlayerPause => '一時停止';

  @override
  String get videoPlayerVolume => '音量';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return '再生速度 $speed倍';
  }

  @override
  String get videoPlayerFullScreen => '全画面表示';

  @override
  String get chatAttachmentVideoToggleControls => '動画コントロールの切り替え';

  @override
  String get chatAttachmentVideoMute => '動画をミュート';

  @override
  String get chatAttachmentVideoUnmute => '動画のミュートを解除';

  @override
  String get chatAttachmentVideoPlay => '動画を再生';

  @override
  String get chatAttachmentVideoPause => '動画を一時停止';

  @override
  String get chatAttachmentVideoProgress => '動画の再生位置';

  @override
  String get chatVideoPlaybackFailed => 'この動画を再生できませんでした。';

  @override
  String get chatImageCouldNotLoad => '画像を読み込めませんでした。';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'このチャンネルの閲覧権限を持つ、このロールのユーザーに通知します。';

  @override
  String get composerAutocompleteSuggestions => '候補';

  @override
  String get composerAutocompleteCommandsHeading => 'コマンド';

  @override
  String get composerAutocompleteChoicesHeading => '選択肢';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => 'オプション引数';

  @override
  String get composerAutocompleteStickersHeading => 'スタンプ';

  @override
  String get composerAutocompleteEmojisHeading => '絵文字';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'GIFが見つかりませんでした';

  @override
  String get composerCommandShrugDescription => 'メッセージに ¯\\_(ツ)_/¯ を追加します。';

  @override
  String get composerCommandTableflipDescription =>
      'メッセージに (╯°□°)╯︵ ┻━┻ を追加します。';

  @override
  String get composerCommandUnflipDescription => 'メッセージに ┬─┬ ノ( ゜-゜ノ) を追加します。';

  @override
  String get composerCommandMeDescription => 'アクションメッセージを送信します（斜体で表示されます）。';

  @override
  String get composerCommandSpoilerDescription =>
      'ネタバレメッセージを送信します（ネタバレタグで囲みます）。';

  @override
  String get composerCommandTtsDescription => 'テキスト読み上げメッセージを送信します。';

  @override
  String get composerCommandNickDescription => 'このコミュニティでのニックネームを変更します。';

  @override
  String get composerCommandKickDescription => 'このコミュニティからメンバーをキックします。';

  @override
  String get composerCommandBanDescription => 'このコミュニティからメンバーをBANします。';

  @override
  String get composerCommandMsgDescription => 'ユーザーにダイレクトメッセージを送信します。';

  @override
  String get composerCommandSavedDescription => '保存済みメディアを送信します。';

  @override
  String get composerCommandStickerDescription => 'スタンプを送信します。';

  @override
  String get composerCommandGifDescription => 'GIFを検索して送信します。';

  @override
  String get composerCommandMemberOption => '対象のメンバー';

  @override
  String get composerCommandReasonOption => '理由（任意）';

  @override
  String get composerCommandMessageOption => '送信するメッセージ';

  @override
  String get composerCommandQueryOption => '検索対象。';

  @override
  String get composerCommandNicknameOption => '新しいニックネーム。空白のままにするとリセットされます。';

  @override
  String get composerCommandDeleteMessagesOption =>
      'メンバーの最近のメッセージ履歴をどれだけ削除するか。';

  @override
  String get composerCommandDeleteMessagesNone => '削除しない';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '過去$count日間';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '過去24時間';

  @override
  String get composerCommandOptionRequired => 'このオプションは必須です。値を入力してください。';

  @override
  String get composerCommandClear => 'コマンドをクリア';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'このコミュニティでのニックネームを**$previousNickname**から**$newNickname**に変更しました。';
  }

  @override
  String get composerCommandUnknownUser => '不明なユーザー';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username** へのメッセージの送信に失敗しました。DMが無効になっているか、ブロックされている可能性があります。';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count件追加';
  }

  @override
  String get addGuildModalTitle => 'コミュニティを追加';

  @override
  String get addGuildModalLandingDescription =>
      '新しいコミュニティを作成するか、既存のコミュニティに参加しましょう。';

  @override
  String get addGuildCreateCommunity => 'コミュニティを作成';

  @override
  String get addGuildJoinCommunity => 'コミュニティに参加';

  @override
  String get addGuildImportDiscordTemplate => 'Discordテンプレートをインポート';

  @override
  String get addGuildJoinTitle => 'コミュニティに参加';

  @override
  String get addGuildJoinDescription => 'コミュニティに参加するための招待リンクを入力してください。';

  @override
  String get addGuildInviteLinkLabel => '招待リンク';

  @override
  String get addGuildJoinSubmit => 'コミュニティに参加';

  @override
  String get addGuildInviteInvalid => 'この招待は無効か、期限切れです。';

  @override
  String get addGuildCreateTitle => 'コミュニティを作成';

  @override
  String get addGuildCreateDescription => '友達とチャットするためのコミュニティを作成しましょう。';

  @override
  String get addGuildCreateNameLabel => 'コミュニティ名';

  @override
  String get addGuildCreateSubmit => 'コミュニティを作成';

  @override
  String get addGuildCreateFailed => 'コミュニティを作成できませんでした。もう一度お試しください。';

  @override
  String get addGuildCreateClaimTitle => 'アカウントを登録';

  @override
  String get addGuildCreateClaimDescription => 'コミュニティを作成する前に、アカウントの登録が必要です。';

  @override
  String get addGuildCreateVerifyTitle => 'メールアドレスを確認';

  @override
  String get addGuildCreateVerifyDescription =>
      'コミュニティを作成する前に、メールアドレスの確認が必要です。';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      '新しいコミュニティの作成時は、アニメーションアイコンを使用できません。静止画像を使用してください。';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'コミュニティを作成することにより、お客様は以下の内容に従い、遵守することに同意するものとします。 ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productNameのコミュニティガイドライン';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'このインスタンスはコミュニティが1つしか許可されていないため、追加のコミュニティを作成することはできません。';

  @override
  String get addGuildCreateChangeIcon => 'アイコンを変更';

  @override
  String get addGuildCreateIconLabel => 'コミュニティアイコン';

  @override
  String get addGuildCreateIconHint =>
      'PNG、JPEG、WebP、AVIF、HEIC、HEIF、JXL、SVG。最大10MB。推奨：512×512px';

  @override
  String get addGuildImportDescription =>
      'DiscordテンプレートのURLを貼り付けて、その構造を新しいコミュニティにインポートします。';

  @override
  String get addGuildImportUrlLabel => 'テンプレートURL';

  @override
  String get addGuildImportUrlInvalid => '有効なDiscordテンプレートのURLまたはコードを入力してください。';

  @override
  String get addGuildImportFetchFailed =>
      'コミュニティテンプレートの取得に失敗しました。テンプレートが存在しないか、外部サービスが利用できない可能性があります。';

  @override
  String get addGuildImportInvalidResponse => 'これは有効なテンプレートの応答ではないようです。';

  @override
  String get addGuildImportTemplateLabel => 'テンプレート';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return 'テキストチャンネル$textChannelCount件、ボイスチャンネル$voiceChannelCount件、カテゴリー$categoryCount件、ロール$roleCount件';
  }

  @override
  String get addGuildImportRemoveIcon => 'アイコンを削除';

  @override
  String get addGuildImportTemplateInvalid => 'コミュニティテンプレートのデータが無効または破損しています。';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'リアクションをすべて削除';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'このメッセージからすべてのリアクションを削除してもよろしいですか？';

  @override
  String get chatMessagePinConfirm => 'ピン留め';

  @override
  String get chatMessagePinConfirmDescription =>
      'このメッセージをチャンネルにピン留めし、全員に表示します。';

  @override
  String get chatMessageUnpinConfirmTitle => 'メッセージのピン留めを解除';

  @override
  String get chatMessageUnpinConfirmDescription => 'このピンを過去に戻しますか？';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$usernameさんがこのチャンネルに$messageLinkをピン留めしました。$allPinsLinkを表示。';
  }

  @override
  String get systemPinMessageMessageLink => 'メッセージ';

  @override
  String get systemPinMessageAllPinsLink => 'すべてのピン留めされたメッセージ';

  @override
  String get channelPinsEmptyTitle => 'ピン留めされたメッセージはありません';

  @override
  String get channelPinsEmptyDescription => 'ピン留めされたメッセージがここに表示されます。';

  @override
  String get channelDetailsFallbackTitle => '詳細';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'グループDM · $count人のメンバー';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$nameさんとの会話を終了しますか？';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name を退会しますか？';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'チャンネル設定';

  @override
  String get channelDetailsGroupSettingsTitle => 'グループ設定';

  @override
  String get channelDetailsDmSettingsTitle => 'DM設定';

  @override
  String get channelDetailsInvitePeople => 'メンバーを招待';

  @override
  String get channelDetailsCopyLink => 'リンクをコピー';

  @override
  String get channelMenuCopyChannelLink => 'チャンネルリンクをコピー';

  @override
  String get channelMenuCopyRedirectLink => 'リダイレクトリンクをコピー';

  @override
  String get channelDetailsAddFriendsToGroup => 'グループに友達を追加';

  @override
  String get channelDetailsGroupInvites => 'グループへの招待';

  @override
  String get channelDetailsEditChannel => 'チャンネルを編集';

  @override
  String get channelDetailsDeleteChannel => 'チャンネルを削除';

  @override
  String get channelSettingsEditCategory => 'カテゴリを編集';

  @override
  String get channelSettingsTabOverview => '概要';

  @override
  String get channelSettingsTabPermissions => '権限';

  @override
  String get channelSettingsTabInvites => '招待';

  @override
  String get channelSettingsTabWebhooks => 'ウェブフック';

  @override
  String get channelSettingsDeleteChannel => 'チャンネルを削除';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '「$channelName」を削除してもよろしいですか？この操作は元に戻せません。';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '$categoryNameを削除してもよろしいですか？この操作は元に戻せません。';
  }

  @override
  String get channelSettingsDeleteCategory => 'カテゴリを削除';

  @override
  String get channelSettingsChannelUpdated => 'チャンネルを更新しました';

  @override
  String get channelSettingsChannelName => 'チャンネル名';

  @override
  String get channelSettingsCategoryName => 'カテゴリ名';

  @override
  String get channelSettingsMyCategory => '自分のカテゴリ';

  @override
  String get categoryExpandCategory => 'カテゴリを展開';

  @override
  String get categoryCollapseCategory => 'カテゴリを折りたたむ';

  @override
  String get categoryExpandAllCategories => 'すべてのカテゴリを展開';

  @override
  String get categoryCollapseAllCategories => 'すべてのカテゴリを折りたたむ';

  @override
  String get categoryMuteCategory => 'カテゴリをミュート';

  @override
  String get categoryUnmuteCategory => 'カテゴリのミュートを解除';

  @override
  String get categoryCopyCategoryId => 'カテゴリIDをコピー';

  @override
  String get categoryIdCopied => 'カテゴリIDをコピーしました';

  @override
  String get channelSettingsChannelNamePlaceholder => '一般';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'トピック';

  @override
  String get channelSettingsTopicPlaceholder => 'このチャンネルにトピックを追加';

  @override
  String get channelSettingsInsertEmoji => '絵文字を挿入';

  @override
  String get channelSettingsTopicTooLongTitle => 'チャンネルのトピックが長すぎます。';

  @override
  String get channelSettingsTopicTooLongMessage => 'トピックを短くして、もう一度お試しください。';

  @override
  String get channelSettingsSlowmode => 'スローモード';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'メッセージ間の待機時間。\"$bypassSlowmodePermissionLabel\" はそれをバイパスできます。';
  }

  @override
  String get channelSettingsSlowmodeOff => 'オフ';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours時間';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute分';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour時間';
  }

  @override
  String get channelSettingsVoiceQuality => '音声品質';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'ビットレートが高いほど、品質は向上しますが、帯域幅の使用量も増えます。';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => '参加者上限';

  @override
  String get channelSettingsParticipantLimitDescription =>
      '一度に参加できる最大メンバー数です。0は無制限を意味します。';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人の参加者',
      one: '1 人の参加者',
      zero: '∞ 無制限',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => '接続制限';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'このチャンネルで1人のメンバーが維持できるアクティブな接続の最大数です。';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count接続',
      one: '1接続',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'ボイスリージョン';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'このチャンネルのボイスリージョンを選択してください。自動にすると、最も近いリージョンが使用されます。';

  @override
  String get channelSettingsVoiceRegionAutomatic => '自動';

  @override
  String get channelSettingsVoiceRegionsLoadFailed => 'ボイスリージョンを読み込めませんでした';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'しばらくしてからもう一度お試しください。';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'このチャンネルの$scopeLevelレベルの設定を上書きします。不適切なコンテンツは、参加前にゲートの後ろに表示されます。';
  }

  @override
  String get channelSettingsMatureContentInherit => '継承';

  @override
  String get channelSettingsMatureContentOn => 'オン';

  @override
  String get channelSettingsMatureContentOff => 'オフ';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'このチャンネルを成人向けコンテンツとしてマークします。';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'このチャンネルの成人向けコンテンツへのアクセスを制限しない';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel からの継承：オン';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel からの継承: オフ';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'カテゴリ';

  @override
  String get channelSettingsMatureContentCommunityScope => 'コミュニティ';

  @override
  String get channelSettingsContentWarningToggle => 'このチャンネルにコンテンツ警告を表示';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'このチャンネルに入る前に同意を求めるプロンプトをオンにします。';

  @override
  String get channelSettingsContentWarningText => 'カスタム警告文';

  @override
  String get channelSettingsContentWarningDefault => 'センシティブなコンテンツが含まれています。';

  @override
  String get channelSettingsUnknownRole => '不明なロール';

  @override
  String get channelSettingsUnknownUser => '不明なユーザー';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'アクセス権限の上書き';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name のアクセスを編集';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => '上書き設定に戻る';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'このチャンネルの基本アクセスを設定';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'このロールの権限の上書きを設定';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'このメンバーの権限の上書きを設定';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => '権限を検索…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'チャンネルアクセスを更新しました';

  @override
  String get channelSettingsPermissionsTitle => 'アクセス制御';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'このチャンネルは親カテゴリと同期されています ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'このチャンネルは親カテゴリと同期していません ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'カテゴリと同期';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'チャンネルを親カテゴリと同期しました';

  @override
  String get channelSettingsPermissionsAddOverride => '上書きを追加';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers => 'ロールまたはメンバーを検索…';

  @override
  String get channelSettingsDeleteInvite => '招待を削除';

  @override
  String get channelSettingsDeleteInviteConfirm => 'この招待を削除しますか？この操作は元に戻せません。';

  @override
  String get channelSettingsCopyInviteCode => '招待コードをコピー';

  @override
  String get channelSettingsCopyInviteUrl => '招待URLをコピー';

  @override
  String get channelSettingsWebhookCreated => 'ウェブフックを作成しました';

  @override
  String get channelSettingsWebhookCreateFailed => 'ウェブフックの作成に失敗しました';

  @override
  String get channelSettingsCreateWebhook => 'ウェブフックを作成';

  @override
  String get channelSettingsInvitesDescription => 'このチャンネルの招待リンクを管理します。';

  @override
  String get channelSettingsInvitesCreate => '招待を作成';

  @override
  String get channelSettingsInvitesEmpty => '招待リンクがありません';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'このチャンネルにはまだ招待リンクがありません。招待リンクを作成して、メンバーを招待しましょう。';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'このチャンネルの招待リンクの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get channelSettingsWebhooksDescription =>
      'このチャンネルにメッセージを投稿できる受信ウェブフックを管理します。';

  @override
  String get channelSettingsWebhooksEmpty => 'ウェブフックなし';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'このチャンネルにはウェブフックが設定されていません。外部アプリがメッセージを投稿できるように、ウェブフックを作成してください。';

  @override
  String get channelSettingsWebhooksUnsupported => 'このチャンネルはウェブフックに対応していません。';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'このチャンネルのWebhookを表示・編集するには、「$permission」権限が必要です。';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'ウェブフックの読み込みに失敗しました';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'このチャンネルのウェブフックの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creatorさんが$dateに作成しました';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'アバター';

  @override
  String get channelSettingsWebhooksUploadImage => '画像をアップロード';

  @override
  String get channelSettingsWebhooksRemove => '削除';

  @override
  String get channelSettingsWebhooksName => '名前';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'ウェブフック名';

  @override
  String get channelSettingsWebhooksChannel => 'チャンネル';

  @override
  String get channelSettingsWebhooksUrl => 'ウェブフックURL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'ウェブフックURLをコピー';

  @override
  String get channelSettingsWebhooksDelete => 'ウェブフックを削除';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'このウェブフックを削除できませんでした';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'このWebhookを削除しますか？元に戻すことはできません。';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'しばらくしてからもう一度お試しください。';

  @override
  String get channelMenuOpenChat => 'チャットを開く';

  @override
  String get channelMenuDuplicateChannel => 'チャンネルを複製';

  @override
  String channelDuplicateHelper(String channelName) {
    return '新しいチャンネルには$channelNameの権限が引き継がれます。';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return '新しいボイスチャンネルには$channelNameの権限、ユーザー数の上限、ビットレートが引き継がれます。';
  }

  @override
  String get channelMenuMoveToCategory => 'カテゴリに移動';

  @override
  String get channelMenuNoCategory => 'カテゴリなし';

  @override
  String get channelMoveCategoryFullTitle => 'カテゴリの上限に達しました';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'このカテゴリにはすでにチャンネルが$maxChannelsPerCategory個あり、上限に達しています。';
  }

  @override
  String get channelMenuResetMatureContentAgreeState => '成人向けコンテンツの同意状況をリセット';

  @override
  String get channelMenuDeleteMyMessagesTitle => 'このチャンネルの自分のメッセージを削除しますか？';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'このチャンネルであなたが送信したすべてのメッセージが完全に削除されます。この操作は元に戻せません。';

  @override
  String get channelMenuDeleteMyMessagesConfirm => '自分のメッセージを削除';

  @override
  String get channelMenuDeletedYourMessages => 'メッセージを削除しました';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'メッセージを削除できませんでした';

  @override
  String get channelDetailsSystemMessage => 'システムメッセージ';

  @override
  String get channelDetailsTextChannel => 'テキストチャンネル';

  @override
  String get channelDetailsVoiceChannel => 'ボイスチャンネル';

  @override
  String get channelDetailsCategory => 'カテゴリ';

  @override
  String get channelDetailsLinkChannel => 'チャンネルをリンク';

  @override
  String get channelDetailsGenericChannel => 'チャンネル';

  @override
  String get channelDetailsMutedConversation => 'ミュートされた会話';

  @override
  String get channelDetailsUnmutedConversation => '会話のミュートを解除しました';

  @override
  String get channelDetailsMutedChannel => 'チャンネルをミュートしました';

  @override
  String get channelDetailsUnmutedChannel => 'チャンネルのミュートを解除しました';

  @override
  String get channelDetailsNotificationSettingsUpdated => '通知設定を更新しました';

  @override
  String get channelDetailsTabMembers => 'メンバー';

  @override
  String get channelDetailsTabPins => 'ピン留め';

  @override
  String get channelDetailsActionMute => 'ミュート';

  @override
  String get channelDetailsActionUnmute => 'ミュート解除';

  @override
  String get channelDetailsActionSearch => '検索';

  @override
  String get channelDetailsActionMore => 'その他';

  @override
  String get channelDetailsMembersEmptyTitle => 'メンバーがいません';

  @override
  String get channelDetailsMembersEmptyBody =>
      'メンバーはコミュニティのデータが読み込まれるとここに表示されます。';

  @override
  String get memberListPermissionDeniedTitle => 'メンバーを表示できません';

  @override
  String get memberListPermissionDeniedBody =>
      'このコミュニティでは、このチャンネルのメンバーを表示できません';

  @override
  String get memberListUnavailableTitle => 'メンバーリストを利用できません';

  @override
  String get memberListUnavailableBody => 'このコミュニティでは、メンバーリストを一時的に利用できません';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'ピンを読み込めませんでした';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '「メッセージを固定する」権限を持つメンバーは、全員が見られるようにメッセージを固定できます。';

  @override
  String get channelDetailsPinsDmEndHint => 'この会話のメッセージを全員が見られるようにピン留めできます。';

  @override
  String get channelDetailsPinsEndReached => '最後まで表示しました';

  @override
  String get channelHeaderPinnedMessages => 'ピン留め済みメッセージ';

  @override
  String get channelHeaderPinnedMessagesUnread => '未読のピン留めメッセージ';

  @override
  String get channelHeaderMemberList => 'メンバーリスト';

  @override
  String get channelHeaderInbox => '受信箱';

  @override
  String get channelHeaderNotificationSettingsMuted => '通知設定、ミュート中';

  @override
  String get channelHeaderOpenDetails => 'チャンネルの詳細を開く';

  @override
  String get channelDetailsSearchTitle => '検索';

  @override
  String get channelDetailsSearchHint => 'メッセージを検索';

  @override
  String get channelDetailsSearchFilterFrom => '送信者';

  @override
  String get channelDetailsSearchFilterHas => '含む';

  @override
  String get channelDetailsSearchFilterIn => 'チャンネル内';

  @override
  String get channelDetailsSearchFilterMentions => 'メンション';

  @override
  String get channelDetailsSearchFilterMore => 'その他';

  @override
  String get channelDetailsSearchMoreFiltersActive => '有効';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count チャンネル';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count人のユーザー';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'ユーザー';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'BOT';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'ウェブフック';

  @override
  String get channelDetailsSearchFilterByChannel => 'チャンネルで絞り込む';

  @override
  String get channelDetailsSearchChannelsHint => 'チャンネルを検索';

  @override
  String get channelDetailsSearchChannelsEmpty => 'チャンネルが見つかりませんでした';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'ピン留め';

  @override
  String get channelDetailsSearchPinnedTrue => 'ピン留めのみ';

  @override
  String get channelDetailsSearchPinnedFalse => 'ピン留めを除く';

  @override
  String get channelDetailsSearchClearFilter => 'クリア';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => '作成者タイプ';

  @override
  String get channelDetailsSearchMoreFiltersDate => '日付';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => '日付モード';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => '日付を選択';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'ホスト名を表示';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'ファイル名に「」が含まれる';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'ファイル拡張子';

  @override
  String get channelDetailsSearchContentPoll => 'アンケート';

  @override
  String get channelDetailsSearchContentPollDescription => '投票付きのメッセージ';

  @override
  String get channelDetailsSearchContentForward => '転送';

  @override
  String get channelDetailsSearchContentForwardDescription => '転送されたメッセージ';

  @override
  String get channelDetailsSearchFilterSort => '並べ替え';

  @override
  String get channelHeaderSearchFiltersTitle => '検索フィルター';

  @override
  String get channelHeaderSearchRecentTitle => '最近の検索';

  @override
  String get channelHeaderSearchUsersTitle => 'ユーザー';

  @override
  String get channelHeaderSearchChannelsTitle => 'チャンネル';

  @override
  String get channelHeaderSearchValuesTitle => '値';

  @override
  String get channelHeaderSearchDatesTitle => '日付';

  @override
  String get channelHeaderSearchDefaultBadge => 'デフォルト';

  @override
  String get channelHeaderSearchClearHistory => 'クリア';

  @override
  String get channelSearchRemoveRecent => '最近の検索から削除';

  @override
  String get channelSearchFiltersButton => 'フィルター';

  @override
  String get channelSearchFilterMenuTitle => '結果を絞り込む';

  @override
  String get channelSearchFilterFromLabel => '特定の人が送信';

  @override
  String get channelSearchFilterMentionsLabel => '特定の人へのメンションを含む';

  @override
  String get channelSearchFilterHasLabel => 'リンク、ファイル、埋め込みを含む';

  @override
  String get channelSearchFilterInLabel => '特定のチャンネル内';

  @override
  String get channelSearchFilterDuringLabel => '特定の日に送信';

  @override
  String get channelSearchFilterBeforeLabel => '特定の日より前に送信';

  @override
  String get channelSearchFilterAfterLabel => '特定の日より後に送信';

  @override
  String get channelSearchFilterPinnedLabel => 'ピン留めの有無';

  @override
  String get channelSearchFilterAuthorTypeLabel => '送信者の種類';

  @override
  String get channelSearchDateToday => '今日';

  @override
  String get channelSearchDateYesterday => '昨日';

  @override
  String get channelSearchTabMessages => 'メッセージ';

  @override
  String get channelSearchTabImages => '画像';

  @override
  String get channelSearchTabPins => 'ピン留め';

  @override
  String get channelSearchTabLinks => 'リンク';

  @override
  String get channelSearchTabFiles => 'ファイル';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label（$countString）';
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
  String get channelHeaderSearchFilterDescFrom => 'ユーザー';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ユーザー';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'リンク、埋め込み、画像、動画、音声、ファイル、スタンプなど';

  @override
  String get channelHeaderSearchFilterDescBefore => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescOn => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescDuring => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescAfter => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescIn => 'チャンネル';

  @override
  String get channelHeaderSearchFilterDescPinned => '真偽';

  @override
  String get channelHeaderSearchFilterDescAuthorType => 'ユーザー、ボット、またはWebhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom => 'ホスト名（例: example.com）';

  @override
  String get channelHeaderSearchFilterDescFileName => '添付ファイル名の一部';

  @override
  String get channelHeaderSearchFilterDescFileType => 'ファイル拡張子（例: png）';

  @override
  String get channelHeaderSearchFilterDescSort => 'タイムスタンプまたは関連性';

  @override
  String get channelHeaderSearchFilterDescOrder => '昇順または降順';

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
      other: '$countString件の結果',
      one: '1件の結果',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'ユーザーで絞り込む';

  @override
  String get channelDetailsSearchFilterByContent => 'コンテンツで絞り込む';

  @override
  String get channelDetailsSearchSortBy => '結果の並べ替え';

  @override
  String get channelDetailsSearchIn => '検索範囲';

  @override
  String get channelDetailsSearchEmptyTitle => 'この会話を検索';

  @override
  String get channelDetailsSearchEmptyBody =>
      'メッセージを検索するには、テキスト、作成者、またはコンテンツフィルターを入力してください。';

  @override
  String get channelDetailsSearchIndexingTitle => 'メッセージをインデックス化しています';

  @override
  String get channelDetailsSearchIndexingBody =>
      'しばらくしてから、この範囲の検索インデックス作成が完了したら、もう一度お試しください。';

  @override
  String get channelDetailsSearchNoResultsTitle => '結果なし';

  @override
  String get channelDetailsSearchNoResultsBody => '別の検索語やフィルターを試してください。';

  @override
  String get channelDetailsMembersOnline => 'オンライン';

  @override
  String get channelDetailsMembersOffline => 'オフライン';

  @override
  String get channelDetailsMemberYou => '自分';

  @override
  String get channelDetailsSearchUsersHint => 'ユーザーを検索';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'メンバーを検索するには入力してください';

  @override
  String get channelDetailsSearchUsersEmpty => 'ユーザーが見つかりませんでした';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'ユーザーがいません';

  @override
  String get channelDetailsDone => '完了';

  @override
  String get channelDetailsHasFilterPrompt => '次の条件を含むメッセージを表示:';

  @override
  String get channelDetailsRetry => '再試行';

  @override
  String get channelDetailsPinnedMessageTitle => 'ピン留めされたメッセージ';

  @override
  String get channelDetailsSearchResultTitle => '検索結果';

  @override
  String get channelDetailsJumpToMessage => 'メッセージに移動';

  @override
  String get channelDetailsUnpinMessage => 'メッセージのピン留めを解除';

  @override
  String get channelDetailsCopyMessageLink => 'メッセージリンクをコピー';

  @override
  String get channelDetailsCopyMessageId => 'メッセージIDをコピー';

  @override
  String get channelDetailsMessageUnpinned => 'メッセージのピン留めを解除しました';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => '現在のコミュニティ';

  @override
  String get channelDetailsSearchScopeCurrentDm => '現在のDM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'すべてのコミュニティ';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'すべてのDMのみ';

  @override
  String get channelDetailsSearchScopeAllDms => 'すべてのDM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => '開いているDMのみ';

  @override
  String get channelDetailsSearchScopeOpenDms => '開いているDM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities => 'すべてのDM + コミュニティ';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      '開いているDM + コミュニティ';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      '現在のコミュニティ内のみを検索';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription => '現在のDMのみを検索';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      '参加中の全コミュニティを対象';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      '参加したことのあるすべてのDMのみ';

  @override
  String get channelDetailsSearchScopeAllDmsDescription => '参加したことのあるすべてのDM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      '開いているすべてのダイレクトメッセージで';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      '開いているすべてのダイレクトメッセージ';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'これまでのすべてのダイレクトメッセージと、現在参加中のすべてのコミュニティ';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      '開いているすべてのダイレクトメッセージと参加中のすべてのコミュニティ';

  @override
  String get channelDetailsSearchSortNewest => '新しい順';

  @override
  String get channelDetailsSearchSortOldest => '古い順';

  @override
  String get channelDetailsSearchSortRelevance => '関連度が高い順';

  @override
  String get channelDetailsSearchSortNewestDescription => '最新のメッセージを上位に表示';

  @override
  String get channelDetailsSearchSortOldestDescription => '古いメッセージを上位に表示';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      '関連度の高いメッセージを上位に表示';

  @override
  String get channelDetailsSearchContentImage => '画像アップロード';

  @override
  String get channelDetailsSearchContentVideo => '動画アップロード';

  @override
  String get channelDetailsSearchContentAudio => '音声アップロード';

  @override
  String get channelDetailsSearchContentFile => 'ファイルアップロード';

  @override
  String get channelDetailsSearchContentLink => 'リンク';

  @override
  String get channelDetailsSearchContentEmbed => 'リンクプレビューまたは埋め込み';

  @override
  String get channelDetailsSearchContentSticker => 'スタンプ';

  @override
  String get channelDetailsSearchContentImageDescription => 'アップロードされた画像ファイルのみ';

  @override
  String get channelDetailsSearchContentVideoDescription => 'アップロードされた動画ファイルのみ';

  @override
  String get channelDetailsSearchContentAudioDescription => 'アップロードされた音声ファイルのみ';

  @override
  String get channelDetailsSearchContentFileDescription => 'すべての添付ファイル';

  @override
  String get channelDetailsSearchContentLinkDescription => 'メッセージ本文に入力されたURL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      '取得済みのプレビューとリッチな埋め込み。アップロードは含みません';

  @override
  String get channelDetailsSearchContentStickerDescription => 'メッセージに添付されたスタンプ';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count 件のタイプ';
  }

  @override
  String get personalNotesTitle => '個人メモ';

  @override
  String get personalNotesSubtitle => '思考やリマインダーを記録するプライベートな場所です';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayNameへようこそ。友達を追加してグループを盛り上げましょう。';
  }

  @override
  String get groupDmWelcomeEditGroup => 'グループを編集';

  @override
  String get groupDmWelcomeAddFriends => 'グループに友達を追加';

  @override
  String get dmGroupInvites => '招待';

  @override
  String get groupDmEditTitle => 'グループを編集';

  @override
  String get groupDmGroupName => 'グループ名';

  @override
  String get groupDmMyGroup => '自分のグループ';

  @override
  String get groupDmGroupNameMaxLength => 'グループ名は100文字以内で入力してください';

  @override
  String get groupDmGroupIcon => 'グループアイコン';

  @override
  String get groupDmUploadIcon => 'アイコンをアップロード';

  @override
  String get groupDmChangeIcon => 'アイコンを変更';

  @override
  String get groupDmRemoveIcon => 'アイコンを削除';

  @override
  String get groupDmUpdated => 'グループを更新しました';

  @override
  String get groupDmUpdateFailed => 'グループを更新できませんでした。もう一度お試しください。';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'アニメーションアイコンはサポートされていません。静止画像を使用してください。';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => 'アニメーションアイコンはサポートされていません';

  @override
  String get groupDmIconFileTooLargeTitle => 'アイコンファイルが大きすぎます';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'アイコンファイルが大きすぎます。$maxSize より小さいファイルを選択してください。';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'サポートされていないアイコン形式';

  @override
  String get groupDmUnsupportedIconFormatBody => 'サポートされていないファイルタイプです。';

  @override
  String get groupDmInvalidImage => '無効な画像';

  @override
  String get groupDmInvalidImageBody => 'この画像は無効です。別の画像を試してください。';

  @override
  String get groupDmAddFriends => '追加';

  @override
  String get groupDmOrSendInvite => 'または招待を友達に送信:';

  @override
  String get groupDmGenerateInviteLink => '招待リンクを生成';

  @override
  String get groupDmCreateInvite => '作成';

  @override
  String get groupDmInviteExpires24Hours => '招待の有効期限は24時間です';

  @override
  String get groupDmAddFriendFailed => 'グループにこの友達を追加できませんでした。もう一度お試しください。';

  @override
  String get groupDmGroupFull => 'このグループは満員です。メンバーを追加する前に、誰かを削除してください。';

  @override
  String get groupDmRateLimited => 'ペースが速すぎます。少し待ってからもう一度お試しください。';

  @override
  String get groupDmCreateInviteFailedBody => '招待リンクを生成できませんでした。もう一度お試しください。';

  @override
  String get guildNavbarCreateInviteFailed => '招待リンクを作成できませんでした。もう一度お試しください。';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'このチャンネルで招待を作成する権限がありません。';

  @override
  String get guildNavbarCreateInviteMaxInvites => 'このコミュニティは招待上限に達しました。';

  @override
  String get groupDmCopyInviteFailed => '招待リンクのコピーに失敗しました';

  @override
  String get groupDmInvitesOwnerOnly => '招待を管理できるのはグループのオーナーのみです。';

  @override
  String get groupDmNoInvitesCreated => '招待はまだありません';

  @override
  String get groupDmLoadingInvites => '招待を読み込み中…';

  @override
  String get groupDmInvitesLoadFailed => '招待の読み込みに失敗しました。もう一度お試しください。';

  @override
  String get groupDmInvitesRevokeConfirm => 'この招待を取り消しますか？元に戻すことはできません。';

  @override
  String get groupDmInviteRevoked => '招待を取り消しました';

  @override
  String get groupDmRemoveFromGroup => 'グループから削除';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userNameをグループから削除しますか？';
  }

  @override
  String get groupDmRemoveFromGroupAction => '削除';

  @override
  String get groupDmRemovedFromGroup => 'グループから削除しました';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userNameさんはまだグループに残っています。しばらくしてからもう一度お試しください。';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$nameさんが作成しました。$time後に期限切れです。';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return '$channelName の始まりです。';
  }

  @override
  String get personalNotesComposerHint => '自分にメッセージを送る';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelNameにメッセージを送信';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientNameにメッセージを送信';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupNameにメッセージを送信';
  }

  @override
  String get groupDmComposerHint => 'メッセージグループ';

  @override
  String get composerHint => 'メッセージ';

  @override
  String get composerOpenExpressionPicker => '絵文字ピッカーを開く';

  @override
  String get composerShowKeyboard => 'キーボードを表示';

  @override
  String get composerCloseAttachmentPanel => '添付ファイルピッカーを閉じる';

  @override
  String get composerSendMessage => 'メッセージを送信';

  @override
  String get chatAttachmentPanelPhotos => '写真';

  @override
  String get chatAttachmentPanelFiles => 'ファイル';

  @override
  String get chatAttachmentLibraryPermissionTitle => '写真ライブラリへのアクセスが必要です';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      '写真ライブラリへのアクセスを許可すると、最近の写真や動画を参照して添付できるようになります。';

  @override
  String get chatAttachmentLibraryPermissionSettings => '設定を開く';

  @override
  String get chatAttachmentLibraryLimitedBody => '共有を許可した写真と動画のみがここに表示されます。';

  @override
  String get chatAttachmentLibraryLimitedManage => '管理';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => '送信中';

  @override
  String get messageAccessibilityFailedSuffix => '、送信に失敗しました';

  @override
  String get messageAccessibilityAttachmentSummary => '添付ファイル';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count 件の添付ファイル';
  }

  @override
  String get messageAccessibilityImageSummary => '画像';

  @override
  String get messageAccessibilityVideoSummary => '動画';

  @override
  String get messageAccessibilityAudioSummary => '音声ファイル';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '$nameさんのスタンプ';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'ファイル $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'ネタバレの添付ファイル';

  @override
  String get messageAccessibilityEmbedSummary => '埋め込み';

  @override
  String get messageAccessibilityEmptySummary => 'メッセージ';

  @override
  String get personalNotesPrivateSpace => 'あなたのプライベートスペース';

  @override
  String get purgePersonalNotes => '個人メモをすべて削除';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'これにより、個人メモ内のすべてのメッセージと添付ファイルが完全に削除されます。元に戻すことはできません。';

  @override
  String get purgePersonalNotesConfirmButton => '削除';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count件のメッセージを個人メモから削除しました';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => '個人メモはすでに空です';

  @override
  String get purgePersonalNotesFailed => '個人メモをクリアできませんでした';

  @override
  String get userSettingsGroupYourAccount => 'アカウント';

  @override
  String get userSettingsGroupBilling => '支払い';

  @override
  String get userSettingsGroupApplication => 'アプリ';

  @override
  String get userSettingsGroupDeveloper => '開発者向け';

  @override
  String get userSettingsGroupStaffOnly => 'スタッフ専用';

  @override
  String get userSettingsSearchPlaceholder => '設定を検索...';

  @override
  String get userSettingsSearchClear => '検索をクリア';

  @override
  String get userSettingsSearchNoResults => '設定が見つかりませんでした';

  @override
  String get userSettingsCopyLinkToSection => 'セクションへのリンクをコピー';

  @override
  String get userSettingsCopyLinkToPage => 'ページへのリンクをコピー';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName のページ';
  }

  @override
  String get userSettingsNavProfile => 'プロフィール';

  @override
  String get userSettingsNavSecurityLogin => 'セキュリティとログイン';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'ギフト';

  @override
  String get giftSettingsClaimAccountTitle => 'アカウントを登録';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutoniumギフトコードの引き換えや管理のためにアカウントを請求してください。';

  @override
  String get giftSettingsRedeemTitle => 'ギフトを引き換える';

  @override
  String get giftSettingsRedeemDescription =>
      'アカウントにPlutoniumを適用するには、ギフトコードを入力してください。';

  @override
  String get giftSettingsRedeemPlaceholder => 'ギフトコードを入力…';

  @override
  String get giftSettingsRedeemButton => '引き換える';

  @override
  String get giftSettingsRedeemSuccess => 'Plutoniumの引き換えに成功しました。お楽しみください。';

  @override
  String get giftSettingsPurchasedTitle => '購入済みギフト';

  @override
  String get giftSettingsPurchasedDescription =>
      '購入したPlutoniumギフトコードを管理します。ギフトURLを特別な人に共有するか、自分で引き換えてください！';

  @override
  String get giftSettingsEmptyTitle => 'まだギフトがありません';

  @override
  String get giftSettingsEmptyDescription =>
      'PlutoniumタブからPlutoniumギフトを購入して、友達と共有しましょう。';

  @override
  String get giftSettingsGoToPlutonium => 'Plutoniumに移動';

  @override
  String get giftSettingsLoadFailedTitle => 'ギフトインベントリの読み込みに失敗しました';

  @override
  String get giftSettingsLoadFailedDescription => '後でもう一度お試しください。';

  @override
  String get giftSettingsTryAgain => '再試行';

  @override
  String get giftSettingsGiftUrl => 'ギフトURL';

  @override
  String get giftSettingsCopy => 'コピー';

  @override
  String get giftSettingsCopied => 'コピーしました';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$dateに購入';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$dateに引き換えられました';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$nameさんが受け取りました';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'このギフトは使用済みです';

  @override
  String get giftSettingsRedeemForYourself => '自分で引き換える';

  @override
  String get giftSettingsShareWithFriend => '友達に共有';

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
  String get premiumMonthly => '月額';

  @override
  String get premiumYearly => '年額';

  @override
  String get premiumBuyGift => 'ギフトを購入';

  @override
  String get premiumScrollPrompt => 'Plutoniumに含まれる特典をすべて表示するには、下にスクロールしてください';

  @override
  String get premiumFreeVsPlutonium => '無料版とPlutonium版';

  @override
  String get premiumFreeColumn => '無料';

  @override
  String get premiumGiftBannerOne => 'ギフトコードが届いています！';

  @override
  String premiumGiftBannerMany(int count) {
    return '$count件の新しいギフトコードが届いています！';
  }

  @override
  String get premiumViewGifts => 'ギフトを見る';

  @override
  String get premiumReadyToUpgrade => 'アップグレードしますか？';

  @override
  String get premiumReadyToBuyGift => 'ギフトを購入しますか？';

  @override
  String get premiumManageSubscription => 'サブスクリプションを管理';

  @override
  String get premiumRedeemGiftCode => 'ギフトコードを引き換える';

  @override
  String get premiumGiftBadge => 'ギフト';

  @override
  String get premiumCancelSubscriptionTitle => 'サブスクリプションをキャンセルしますか？';

  @override
  String get premiumCancelSubscriptionBody =>
      '特典は次回の更新日まで保持され、その後3日間の猶予期間中に再登録すると、サブスクリプション履歴を引き継ぐことができます。';

  @override
  String get premiumCancelSubscriptionConfirm => 'サブスクリプションをキャンセル';

  @override
  String get premiumPurchaseHistoryTitle => '購入履歴';

  @override
  String get premiumPurchaseHistoryDescription =>
      'サブスクリプションの支払い方法を変更するには、請求ポータルで支払い方法を追加または選択し、デフォルトに設定してください。';

  @override
  String get premiumManagePaymentMethods => '支払い方法を管理';

  @override
  String get premiumSelfServeRefundButton => '最新の購入を返金';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '購入すると、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
      'terms': '購入すると、<terms>利用規約</terms>に同意したものとみなされます。',
      'other': '購入すると、<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '購入時に、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意しています。',
      'terms': '購入時に、<terms>利用規約</terms>に同意しています。',
      'other': '購入時に、<privacy>プライバシーポリシー</privacy>に同意しています。',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>',
      'terms': '<terms>利用規約</terms>',
      'other': '<privacy>プライバシーポリシー</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$dateまで有効';
  }

  @override
  String get premiumSubscriptionCanceling => 'キャンセル中';

  @override
  String premiumCancelsOn(String date) {
    return '$dateにキャンセルされます。それまで特典は有効です。';
  }

  @override
  String get premiumReactivateSubscription => '再開する';

  @override
  String premiumGiftedUntil(String date) {
    return '$dateまでギフトとして付与されます。自動更新されません。';
  }

  @override
  String get premiumGiftGraceEnded =>
      'ギフト期間が終了しました。Plutoniumを継続するには、サブスクライブしてください。';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      '今すぐ課金されます。ギフトの残り時間は有料期間の後に加算されるため、無駄になることはありません。';

  @override
  String get premiumComparisonFeatureColumn => '機能';

  @override
  String get premiumDisclaimerRefund =>
      'お支払いから3日以内、かつ30日に1回まで、ご自身で返金手続きが可能です。サブスクリプションを返金すると、サブスクリプションはキャンセルされます。EU/EEA圏の購入者は、コンテンツにすぐにアクセスするため、チェックアウト時に14日間の撤回権を放棄します。チャージバックではなく、アプリ内の返金ボタンをご利用ください。チャージバックはアカウントの永久的な制限につながる可能性があります。Stripeが支払いを安全に処理します。お客様のカード番号全体が当社に表示されることはありません。';

  @override
  String get premiumTermsOfService => '利用規約';

  @override
  String get premiumPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get premiumCheckoutStartFailedTitle => 'チェックアウトを開始できませんでした';

  @override
  String get premiumCheckoutStartFailedBody =>
      'チェックアウトの開始中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumPlanUnavailable => 'このプランはご利用いただけません。サポートにお問い合わせください。';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'このプランはご利用いただけません。このインスタンスの管理者にお問い合わせください。';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'このバージョンのアプリでは、各支払いの$percentが配信費用に充てられるため、価格が少し高くなっています。';
  }

  @override
  String get premiumCompletePaymentTitle => '支払いを完了';

  @override
  String get premiumCompletePaymentBody =>
      '支払いを完了するためにStripeに移動します。完了したらFluxerに戻ってください。';

  @override
  String get premiumChoosePaymentMethodTitle => '支払い方法を選択';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Pix自動払いで、ブラジル国内銀行から直接定期請求を承認します。または、カードを使用を選択して、次の画面でStripeにクレジットカード情報を入力してください。';

  @override
  String get premiumUsePix => 'Pix を使う';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'インドの銀行からRBI（インド準備銀行）に準拠したeマンデートを設定するには、UPIで支払いを行うか、カードを使用を選択して次の画面でクレジットカード情報を入力してください。';

  @override
  String get premiumUseUpi => 'UPIを使用';

  @override
  String get premiumUseCard => 'カードを使う';

  @override
  String get premiumCustomerPortalOpenFailedTitle => '請求ポータルを開けませんでした';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      '請求ポータルを開く際に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumAlreadyVisionaryTitle => 'すでにVisionaryです';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionaryには永続的なアクセス権がすでに含まれているため、定期的なサブスクリプションは不要です。他のユーザーへのギフトは引き続き購入できます。';

  @override
  String get premiumExistingSubscriptionTitle => 'すでにサブスクリプションをご利用中です';

  @override
  String get premiumExistingSubscriptionBody =>
      'このアカウントには、既存のFluxer Plutoniumサブスクリプションが見つかりました。支払い方法の更新や更新状況の確認は、安全な請求ポータルで管理してください。最近お支払いいただいた場合は、1分ほど待ってからこのページを再度開いてください。';

  @override
  String get premiumPurchasesDisabledTitle => '購入できません';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'このアカウントでは購入が無効になっています。問題があると思われる場合は、$supportEmail までお問い合わせください。';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'このアカウントでは購入が無効になっています。問題があると思われる場合は、このインスタンスの管理者までお問い合わせください。';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium を購入するためにアカウントを請求してください。';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium を購入するには、メールアドレスの認証が必要です。';

  @override
  String get premiumPerkCommunities => 'コミュニティ';

  @override
  String get premiumPerkMessageCharacterLimit => 'メッセージの文字数制限';

  @override
  String get premiumPerkFileUploadSize => 'ファイルアップロードサイズ';

  @override
  String get premiumPerkUseAnimatedEmojis => 'アニメーション絵文字を使う';

  @override
  String get premiumPerkVideoQuality => 'ビデオ品質';

  @override
  String get premiumPerkAnimatedAvatarsBanners => 'アニメーションアバターとプロフィールバナー';

  @override
  String get premiumPerkEarlyAccess => '新機能への早期アクセス';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '最大4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthlyまたは$yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'または';

  @override
  String get storePlutoniumManageHeading => 'あなたのサブスクリプション';

  @override
  String get storePlutoniumCompareProfile => 'コミュニティごとのプロフィール';

  @override
  String get storePlutoniumCompareBadge => 'プロフィールに表示される購読者バッジ';

  @override
  String get storePlutoniumCompareBackgrounds => '保存できるビデオ通話の背景';

  @override
  String get storePlutoniumCompareCommunities => '参加できるコミュニティ';

  @override
  String get storePlutoniumCompareCharacters => '1回のメッセージの文字数';

  @override
  String get storePlutoniumCompareUpload => 'アップロードできる最大のファイル';

  @override
  String get storePlutoniumCompareAnimatedEmoji => 'メッセージでアニメーション絵文字を使用する';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'どのコミュニティでもカスタム絵文字やスタンプを使用できます';

  @override
  String get storePlutoniumCompareAvatar => 'アニメーションアバターとプロフィールバナー';

  @override
  String get storePlutoniumCompareThemes => 'アプリのカスタムテーマ';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Visionaryについて詳しくはこちら。';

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
  String get storePlutoniumHighlightEmoji => 'どのチャットでもカスタム絵文字とスタンプ';

  @override
  String get storePlutoniumHighlightProfile => 'アニメーションプロフィール、バッジ、カスタム4桁の番号';

  @override
  String get storePlutoniumHighlightCommunityProfile => 'コミュニティごとのプロフィール';

  @override
  String get storePlutoniumHighlightsMore => 'その他多数';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'キャンセルするまでGoogle Playを通じて自動更新されます。';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'キャンセルしない限り、App Storeを通じて自動的に更新されます。';

  @override
  String get storePlutoniumAppleEula => 'Appleの標準利用規約（EULA）';

  @override
  String get storePlutoniumRestorePurchases => '購入を復元';

  @override
  String get storePlutoniumRestoreDone => 'Plutoniumのサブスクリプションを復元しました。';

  @override
  String get storePlutoniumRestoreNothing =>
      'このApple Accountで復元できるPlutoniumのサブスクリプションはありません。';

  @override
  String get storePlutoniumRestoreFailed =>
      '購入を復元できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'すでにFluxer Plutoniumサブスクリプションをご利用中です。';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'このデバイスのApple Accountは、すでに別のFluxerアカウントでPlutoniumの料金を支払っています。';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutoniumを追加できませんでした';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Storeで購入は確認されましたが、このアカウントにPlutoniumを追加できませんでした。「購入を復元」をタップしてもう一度お試しください。それでも解決しない場合はサポートにお問い合わせください。';

  @override
  String get storePlutoniumWaiting => '購入を受け付けました。Plutoniumは有効化されるとここに表示されます。';

  @override
  String get storePlutoniumApprovalPending =>
      '購入は承認待ちです。承認されると、Plutoniumがアカウントに追加されます。';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutoniumのプランを読み込めませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get storePlutoniumRetry => '再試行';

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
      'Visionaryには永続的なアクセス権が含まれているため、定期購入は不要です。';

  @override
  String get userSettingsNavPrivacyDashboard => 'プライバシーダッシュボード';

  @override
  String get userSettingsNavAuthorizedApps => '承認済みアプリ';

  @override
  String get userSettingsNavBlockedUsers => 'ブロックしたユーザー';

  @override
  String get userSettingsNavLinkedDevices => 'リンク済みデバイス';

  @override
  String get userSettingsNavConnections => '接続';

  @override
  String get userSettingsNavLookAndFeel => '見た目';

  @override
  String get userSettingsNavAccessibility => 'アクセシビリティ';

  @override
  String get userSettingsNavChat => 'チャット';

  @override
  String get userSettingsNavAudioAndVideo => 'オーディオとビデオ';

  @override
  String get userSettingsNavShortcuts => 'ショートカット';

  @override
  String get audioAndVideoAudioSectionTitle => 'オーディオ';

  @override
  String get audioAndVideoAudioSectionDescription => 'マイク、スピーカー、音声処理を設定します。';

  @override
  String get audioAndVideoVideoSectionTitle => 'ビデオ';

  @override
  String get audioAndVideoVideoSectionDescription => 'カメラと画面共有の品質を設定します。';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => '通話中の確認';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      '音声通話やビデオ通話中に表示する確認メッセージを設定します。';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => '入力デバイス';

  @override
  String get audioAndVideoOutputDeviceLabel => '出力デバイス';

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
  String get audioAndVideoDefaultDeviceLabel => 'デフォルト';

  @override
  String get audioAndVideoUseSpeakerLabel => 'スピーカーを使用';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'オフにすると、オーディオはイヤースピーカーまたは接続されたヘッドフォンから再生されます。';

  @override
  String get audioAndVideoInputVolumeLabel => '入力音量';

  @override
  String get audioAndVideoOutputVolumeLabel => '出力音量';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => '音声処理';

  @override
  String get audioAndVideoFocusedVoiceLabel => '音声にフォーカス';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'おすすめ。マイクの音声をクリアにして、聞き取りやすくします。';

  @override
  String get audioAndVideoDirectInputLabel => 'ダイレクト入力';

  @override
  String get audioAndVideoDirectInputDescription =>
      '音声を加工せずに送信します。外部のオーディオソフトウェアを使用している場合に最適です。';

  @override
  String get audioAndVideoCustomProfileLabel => 'カスタム';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'ノイズ抑制、エコーキャンセル、ゲインを自分で調整します。';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'ノイズ抑制';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'なし';

  @override
  String get audioAndVideoEchoCancellationLabel => 'エコーキャンセレーション';

  @override
  String get audioAndVideoAutomaticGainControlLabel => '自動音量調整';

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
  String get audioAndVideoMicTestSectionTitle => 'マイクテスト';

  @override
  String get audioAndVideoMicTestStartLabel => 'マイクテストを開始';

  @override
  String get audioAndVideoMicTestStopLabel => 'マイクテストを停止';

  @override
  String get audioAndVideoCameraLabel => 'カメラ';

  @override
  String get audioAndVideoMirrorCameraLabel => 'カメラを反転';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'カメラの品質';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => '画面共有の品質';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'フレームレート';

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
  String get audioAndVideoSkipHideOwnCameraConfirmLabel => 'カメラを非表示にする際に確認しない';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      '自分の画面共有を非表示にする際に確認しない';

  @override
  String get userSettingsNavNotifications => '通知';

  @override
  String get notificationsGeneralSectionTitle => '一般';

  @override
  String get notificationsEnableNotificationsLabel => '通知をオンにする';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'メッセージを受信したときに通知を受け取ります。デバイスの設定で$productNameの通知を許可する必要がある場合があります。チャンネルごと、コミュニティごとの設定については、コミュニティのメニューから通知設定を開いてください。';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel => 'デスクトップ通知をオンにする';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'OSの通知センターを使用します。チャンネルごと、コミュニティごとの設定は、コミュニティアイコンを右クリックして通知設定を開いてください。';

  @override
  String get notificationsPushInactiveTimeoutLabel => 'プッシュ通知までの非アクティブ時間';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productNameは、パソコンを使用中はモバイルデバイスにプッシュ通知を送信しません。デスクトップでどのくらい非アクティブな状態が続いたらプッシュ通知を受け取るかを選択してください。';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute分';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'メンション設定';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel => '返信メンション設定';

  @override
  String get notificationsMentionNoPreferenceName => '特に指定しない';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => '@メンションあり';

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
  String get notificationsMentionPreferNoMentionName => '@メンションなし';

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
  String get notificationsTtsSectionTitle => 'テキスト読み上げ通知';

  @override
  String get notificationsTtsEnableCommandLabel => '/tts 音声読み上げを有効にする';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/ttsでメッセージを読み上げます。この設定をオフにすると、コマンドは通常のテキストとして表示されます。';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => '再生速度を調整する ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'アクセシビリティ';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'メッセージ自動読み上げ';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/ttsコマンドで送信されたかどうかにかかわらず、受信したコンテンツを音声に変換します。';

  @override
  String get notificationsTtsModeAllChannelsName => 'すべてのチャンネル';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'どのチャンネルが開いていても、すべての受信メッセージを読み上げます。';

  @override
  String get notificationsTtsModeCurrentChannelName => 'アクティブなチャンネルのみ';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      '現在表示しているチャンネルのみを読み上げます。チャンネルを移動しても読み上げは継続されます。';

  @override
  String get notificationsTtsModeNeverName => '自動では読み上げない';

  @override
  String get notificationsTtsModeNeverDescription =>
      '誰かが手動で /tts を実行しない限り、読み上げません。';

  @override
  String get notificationsTtsModeAriaLabel => 'すべてのメッセージを読み上げる';

  @override
  String get notificationsSoundsSectionTitle => 'サウンド';

  @override
  String get notificationsMasterVolumeLabel => 'マスター音量';

  @override
  String get notificationsMasterVolumeDescription =>
      'すべてのサウンドエフェクトの音量を設定します。個別に設定したサウンドはこの設定を無視します。';

  @override
  String get notificationsResetToDefaultVolume => 'デフォルトの音量にリセット';

  @override
  String get notificationsDisableAllSoundsLabel => 'すべての通知音をオフにする';

  @override
  String get notificationsDisableAllSoundsDescription => '既存の通知サウンド設定は維持されます。';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'より多くのサウンドエフェクトを表示する';

  @override
  String get notificationsShowFewerSoundEffects => '表示するサウンドエフェクトを減らす';

  @override
  String get notificationsPreviewSound => 'サウンドをプレビュー';

  @override
  String get notificationsPerSoundVolumeTitle => 'サウンドごとの音量';

  @override
  String get notificationsPerSoundVolumeDescription =>
      '個別のサウンドにカスタム音量を設定できます。設定されていないサウンドはマスター音量に従います。';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return '有効なカスタム音量の上書き：$overrideCount件。';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'マスターに従う • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$labelをマスター音量にリセット';
  }

  @override
  String get notificationsResetAllOverrides => 'すべての上書きをリセット';

  @override
  String notificationsMuteSound(String label) {
    return '$labelをミュート';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$labelをミュート解除';
  }

  @override
  String get notificationsSoundMessage => 'コミュニティメッセージ通知';

  @override
  String get notificationsSoundDirectMessage => 'ダイレクトメッセージ通知';

  @override
  String get notificationsSoundSameChannelMessage => '現在のチャンネルのメッセージ通知';

  @override
  String get notificationsSoundMute => '音声ミュート';

  @override
  String get notificationsSoundUnmute => '音声ミュート解除';

  @override
  String get notificationsSoundDeaf => 'スピーカーミュート';

  @override
  String get notificationsSoundUndeaf => 'スピーカーミュート解除';

  @override
  String get notificationsSoundUserJoin => 'ユーザーがチャンネルに参加';

  @override
  String get notificationsSoundUserLeave => 'ユーザーがチャンネルを退出';

  @override
  String get notificationsSoundUserMove => 'ユーザーがチャンネルを移動しました';

  @override
  String get notificationsSoundViewerJoin => '視聴者が配信に参加';

  @override
  String get notificationsSoundViewerLeave => '視聴者が配信を退出';

  @override
  String get notificationsSoundVoiceDisconnect => '音声接続の切断';

  @override
  String get notificationsSoundIncomingRing => '着信';

  @override
  String get notificationsSoundCameraOn => 'カメラオン';

  @override
  String get notificationsSoundCameraOff => 'カメラオフ';

  @override
  String get notificationsSoundScreenShareStart => '画面共有を開始';

  @override
  String get notificationsSoundScreenShareStop => '画面共有を停止';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'プッシュ通知のタイムアウトを更新できませんでした。もう一度お試しください。';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'メンション設定の更新に失敗しました。もう一度お試しください。';

  @override
  String get notificationsPermissionDeniedTitle => '通知がブロックされています';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      '通知を有効にできませんでした。続行するには、通知の許可が必要です。';

  @override
  String get notificationsPushDeliveryProviderLabel => 'プッシュプロバイダー';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'ディストリビューター';

  @override
  String get notificationsPushDeliveryDistributorNone => '未選択';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'ディストリビューターを選択';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'プッシュディストリビューターを変更';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'ゲートウェイ';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Pushリレー';

  @override
  String get notificationsPushDeliveryRelayInUse => '使用中';

  @override
  String get notificationsPushDeliveryRelayOff => 'オフ';

  @override
  String get notificationsPushDeliveryRelayNotUsed => '未使用';

  @override
  String get notificationsPushRelaySectionTitle => 'プッシュ通知リレー';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider は自社のサービス経由でしかプッシュ通知を配信しないため、このデバイスへの通知は Fluxer のリレーを経由します。';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Fluxer のプッシュリレーを使う';

  @override
  String get notificationsPushRelayConsentDescription =>
      'これをオフにすると、このデバイスのプッシュ登録が削除され、プッシュ通知を受け取らなくなります。';

  @override
  String get pushRelayConsentTitle => 'プッシュ通知リレー';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider は自社のサービス経由でしかプッシュ通知を配信しないため、このデバイスへの通知は Fluxer のリレーを経由します。';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'このデバイスでプッシュ通知を有効にするには、';

  @override
  String get pushRelayConsentNoticeLink => 'プッシュリレーのプライバシー通知';

  @override
  String get pushRelayConsentNoticeSuffix => 'に同意してください。同意はデバイスごとに一度だけで済みます。';

  @override
  String get pushRelayConsentAgree => '同意して続ける';

  @override
  String get pushRelayConsentDecline => '今はしない';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => '言語と時刻';

  @override
  String get languageAndTimeLanguageSectionTitle => 'インターフェース言語';

  @override
  String get languageAndTimeLanguageSectionDescription => 'アプリの表示に使用する言語を選択します';

  @override
  String get languageAndTimeTimeFormatSectionTitle => '時刻表示';

  @override
  String get languageAndTimeTimeFormatSectionDescription => 'アプリ全体での時刻表示形式を選択';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => '時刻表示形式の選択';

  @override
  String get languageAndTimeTimeFormatAuto => '自動';

  @override
  String get languageAndTimeTimeFormat12Hour => '12時間制';

  @override
  String get languageAndTimeTimeFormat24Hour => '24時間制';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'アプリ言語の時刻形式: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'システムの時刻形式: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat => '時刻形式にシステムのロケールを使用';

  @override
  String get languageAndTimeTimeFormatSyncFailed => '時刻フォーマットの更新に失敗しました';

  @override
  String get userSettingsNavDefaultApps => 'デフォルトのアプリ';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'ウェブブラウザ';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'リンクをタップしたときに開くブラウザを選択します。';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'アプリがインストールされているサイトの場合、リンクはそのアプリで最初に開かれます。';

  @override
  String get defaultAppsWebBrowserInApp => 'アプリ内ブラウザ';

  @override
  String get defaultAppsWebBrowserExternal => '外部ブラウザ';

  @override
  String get userSettingsNavAppIcon => 'アプリアイコン';

  @override
  String get appIconSectionTitle => 'アプリアイコン';

  @override
  String get appIconSectionDescription => 'ホーム画面に表示されるアイコンを選択します。';

  @override
  String get appIconSectionDescriptionAndroid =>
      'ホーム画面に表示されるアイコンを選択します。アイコンを変更するとアプリが再起動します。';

  @override
  String get appIconAndroidChangeTitle => 'アプリアイコンを変更しますか？';

  @override
  String get appIconAndroidChangeDescription =>
      '新しいホーム画面アイコンを適用するため、Fluxerが再起動します。';

  @override
  String get appIconAndroidChangeConfirm => 'アイコンを変更';

  @override
  String get appIconOptionDefault => 'デフォルト';

  @override
  String get appIconOptionStarfield => 'スターフィールド';

  @override
  String get appIconOptionSweden => 'スウェーデン';

  @override
  String get appIconOptionGreyscale => 'グレースケール';

  @override
  String get appIconOptionRainbow => 'レインボー';

  @override
  String get appIconOptionWaves => 'ウェーブ';

  @override
  String get appIconOptionChromaticAberration => '色収差';

  @override
  String get appIconOptionDefaultBrutalist => 'ブルータリスト';

  @override
  String get appIconOptionGreyscaleBrutalist => 'グレースケール ブルータリスト';

  @override
  String get appIconUnsupported => 'このデバイスではアプリアイコンの変更はできません。';

  @override
  String get userSettingsNavAdvanced => '詳細設定';

  @override
  String get advancedPerformanceReportingTitle => 'パフォーマンスレポート';

  @override
  String get advancedCrashReportingSectionDescription =>
      'クラッシュとパフォーマンスのデータを共有して、Fluxerがこのアプリのバグを修正できるようにご協力ください。この設定はデフォルトでオフです。';

  @override
  String get advancedPerformanceReportingLabel => 'クラッシュおよびパフォーマンスレポートを送信する';

  @override
  String get advancedCrashReportingDescription =>
      'レポートは、別のインスタンスにサインインしている場合でも、Fluxerのエラートラッカーに送信されます。レポートはこのインストールのランダムなIDに紐づけられ、アカウントID、インスタンス名、メッセージの内容は含まれません。';

  @override
  String get observabilityReportingConsentTitle => 'クラッシュの修正にご協力ください';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxerが予期せず終了しました。クラッシュレポートを送信していただくと、問題をより早く見つけて修正できます。';

  @override
  String get observabilityReportingConsentBody =>
      'レポートには、クラッシュログ、エラー、パフォーマンスデータ、ネットワークリクエストの所要時間、問題が起きるまでに表示した画面とタップが含まれ、このインストール用のランダムなIDに紐づけられます。メッセージの内容が含まれることはなく、送信先はFluxer自身のエラートラッカーだけです。この設定はいつでもオフにできます。';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return '後で有効にするには、設定 → 詳細設定 → $reportingToggleを開いてください。';
  }

  @override
  String get observabilityReportingConsentAgree => 'クラッシュレポートを送信';

  @override
  String get observabilityReportingConsentDecline => '今後表示しない';

  @override
  String get observabilityReportingConsentNotNow => '今はしない';

  @override
  String get advancedSettingsConfigure => '設定';

  @override
  String get advancedSettingsCategoryPrivacy => 'プライバシー';

  @override
  String get advancedSettingsCategoryAppearance => '表示設定';

  @override
  String get advancedSettingsCategoryAccessibility => 'アクセシビリティ';

  @override
  String get advancedSettingsCategoryChat => 'チャット';

  @override
  String get advancedSettingsCategoryMedia => 'メディア';

  @override
  String get advancedSettingsCategoryVoice => '音声';

  @override
  String get advancedSettingsCategoryDeveloper => '開発者向け';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'テキスト選択を有効にする';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'アプリ内のテキスト選択を許可する';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel => 'ビデオシークサムネイルを有効にする';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'ビデオをスクラブする際のサムネイルまたはライブフレーム';

  @override
  String get advancedSettingHapticFeedbackLabel => '触覚フィードバック';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'タップや操作時の振動フィードバックです。デバイス間で同期されません。';

  @override
  String get advancedSettingShowNekoLabel => 'ネコを表示';

  @override
  String get advancedSettingShowNekoDescription => 'カーソルを追いかける猫';

  @override
  String get advancedSettingShowNekoDescriptionTouch => 'チャット入力欄にネコを表示';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'スプラッシュズームアニメーション';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'スプラッシュ画面を終了するときにロゴを縮小表示します';

  @override
  String get advancedSettingSplashQuotesLabel => 'スプラッシュ画面の名言';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'スプラッシュ画面にランダムな名言を表示します。デバイス間では同期されません。';

  @override
  String get advancedSettingKeyboardHintsLabel => 'キーボードのヒント';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'ツールチップに表示されるキーボードショートカットのヒント';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel => 'ボイスチャンネル参加時の動作';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'コミュニティボイスへの参加時の確認またはダブルクリック';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'ボイスチャンネルへの参加にダブルクリックを必須にする';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'ボイスチャンネル参加時に確認する';

  @override
  String get advancedSettingAutoSendGifsLabel => '選択時にGIFを自動送信';

  @override
  String get advancedSettingAutoSendGifsDescription => 'GIFピッカーから確認なしで自動送信';

  @override
  String get advancedSettingMediaButtonsLabel => 'メディアボタン';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'メディア添付ファイルと埋め込みに表示されるボタンやインジケーターをカスタマイズします';

  @override
  String get advancedSettingPreuploadAttachmentsLabel => '送信前に添付ファイルをアップロード';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'メッセージ入力欄に添付ファイルが追加され次第、アップロードを開始します';

  @override
  String get advancedSettingStripTrackingLabel => 'URLからトラッキングパラメーターを削除';

  @override
  String get advancedSettingStripTrackingDescription =>
      '送信するメッセージ内のURLからトラッキングパラメーターを自動的に削除';

  @override
  String get advancedSettingTrustAllLinksLabel => 'すべての外部リンクを信頼する';

  @override
  String get advancedSettingSearchEnginesLabel => '検索エンジン';

  @override
  String get advancedSettingSearchEnginesDescription =>
      '選択したテキストから使用する検索エンジンを設定します';

  @override
  String get advancedSettingTranslatorsLabel => '翻訳ツール';

  @override
  String get advancedSettingTranslatorsDescription =>
      '選択したテキストから使用する翻訳プロバイダーを設定します';

  @override
  String get advancedSettingReverseImageSearchLabel => '画像検索';

  @override
  String get advancedSettingReverseImageSearchDescription => '画像検索プロバイダー';

  @override
  String get advancedSettingMessageActionBarLabel => 'メッセージアクションバー';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'メッセージにカーソルを合わせたときに表示されるアクションバーをカスタマイズ';

  @override
  String get advancedSettingExpressionAutocompleteLabel => 'エクスプレッションの入力候補';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'メッセージ入力欄でコロンを入力すると、何が表示されるかを選択します';

  @override
  String get advancedSettingInputButtonsLabel => 'メッセージ入力ボタン';

  @override
  String get advancedSettingInputButtonsDescription => 'メッセージ入力欄に表示するボタンを選択します';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'メッセージ送信時に一番下までスクロールする';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'メッセージ送信後にチャットがどのように進むかを選択します';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel => '「すべて既読にする」の確認をスキップ';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      '受信箱の未読チャンネルをすべて、確認なしですぐに既読にする';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'ミュート中のチャンネルをデフォルトで非表示にする';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'ミュートしたチャンネルをコミュニティのサイドバーに表示しない';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIFインジケーターを表示';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      '添付ファイルの有効期限インジケーターを表示';

  @override
  String get advancedSettingShowMediaDeleteLabel => '削除ボタンを表示';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'ダウンロードボタンを表示';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel => '埋め込みを非表示にするボタンを表示';

  @override
  String get advancedSettingShowMessageActionBarLabel => 'メッセージアクションバーを表示';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'その他ボタンのみ表示';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'クイックリアクションを表示';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Shiftキーで展開';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'エクスプレッションの入力候補にデフォルトの絵文字を表示';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'エクスプレッションの入力候補にカスタム絵文字を表示';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'エクスプレッションの入力候補にスタンプを表示';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIFボタンを表示';

  @override
  String get advancedSettingShowStickersButtonLabel => 'スタンプボタンを表示';

  @override
  String get advancedSettingShowEmojiButtonLabel => '絵文字ボタンを表示';

  @override
  String get advancedSettingShowSendButtonLabel => '送信ボタンを表示';

  @override
  String get advancedSettingNewDeviceAlertsLabel => '新しいデバイスの通知を表示';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      '新しいオーディオデバイスの接続時に通知する';

  @override
  String get advancedSettingConnectionVolumeControlsLabel => '接続音量コントロール';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'デバイスごとの参加者の音量スライダーを音声メニューに表示';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel => '画面共有プレビューの動作';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'プレビュー、ポップアウト、ストリームサムネイルの動作';

  @override
  String get advancedSettingScreenShareCodecLabel => '画面共有コーデック';

  @override
  String get advancedSettingScreenShareCodecDescription => '画面共有のビデオコーデック';

  @override
  String get advancedSettingScreenShareCodecAuto => '自動（推奨）';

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
      'バックグラウンドで画面共有プレビューを一時停止する';

  @override
  String get advancedSettingHideStreamPreviewLabel => 'ストリームプレビューのサムネイルを非表示にする';

  @override
  String get advancedSettingDeveloperModeLabel => '開発者モードを有効にする';

  @override
  String get advancedSettingDeveloperModeDescription => '開発者モードを有効にする';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'デフォルトの検索エンジン';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      '選択したテキストを検索する際に、デフォルトで使用する検索エンジンを選択します。';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => '内蔵検索エンジン';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      '内蔵の検索エンジンを有効または無効にします。有効にしたエンジンは、テキストを選択したときにメッセージのコンテキストメニューに表示されます。';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'カスタム検索エンジン';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'カスタムURLパターンで独自の検索エンジンを追加します。検索テキストのプレースホルダーとして「$query」を使用してください。';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => '検索エンジンを追加';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      '以下の検索エンジンを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveSearchEngineLabel => '検索エンジンを削除';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'デフォルトの翻訳ツール';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      '選択したテキストを翻訳する際に、デフォルトで使用する翻訳ツールを選択します。';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => '内蔵翻訳ツール';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      '内蔵の翻訳ツールを有効または無効にします。有効にした翻訳ツールは、テキストを選択したときにメッセージのコンテキストメニューに表示されます。';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'カスタム翻訳ツール';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'カスタムURLパターンで独自の翻訳者を追加します。「$query」を翻訳対象のプレースホルダーとして使用します。';
  }

  @override
  String get advancedSettingAddTranslatorLabel => '翻訳ツールを追加';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      '以下の翻訳ツールを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveTranslatorLabel => '翻訳ツールを削除';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel => 'デフォルトの画像検索';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      '画像を検索する際に、どの画像検索サービスをデフォルトで使用するかを選択します。';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel => '内蔵の画像検索';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      '内蔵の画像逆検索プロバイダーを有効または無効にします。有効にしたプロバイダーは画像のオプションに表示されます。';

  @override
  String get advancedSettingCustomReverseImageSearchLabel => 'カスタム画像検索';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'カスタムURLパターンで独自の画像検索プロバイダーを追加します。画像URLのプレースホルダーとして「$url」を使用してください。';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel => '画像検索を追加';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engineで検索';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engineで翻訳';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      '以下の画像検索プロバイダーを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel => '画像検索を削除';

  @override
  String get advancedSettingAddSearchEngineTitle => '検索エンジンを追加';

  @override
  String get advancedSettingEditSearchEngineTitle => '検索エンジンを編集';

  @override
  String get advancedSettingAddTranslatorTitle => '翻訳プロバイダーを追加';

  @override
  String get advancedSettingEditTranslatorTitle => '翻訳プロバイダーを編集';

  @override
  String get advancedSettingAddReverseImageSearchTitle => '画像検索エンジンを追加';

  @override
  String get advancedSettingEditReverseImageSearchTitle => '画像検索エンジンを編集';

  @override
  String get advancedSettingSearchProviderNameLabel => '名前';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URLパターン';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder => 'マイ検索エンジン';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder => 'マイ翻訳ツール';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder => 'マイ画像検索';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '\'$query を検索テキストとして使用します。\'';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '「$query」と入力して検索';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return '画像のURLは「$url」を入力してください。';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => '名前は必須です。';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URLパターンは必須です。';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URLパターンには「$query」を含める必要があります。';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URLパターンには「$url」を含める必要があります。';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URLパターンは有効なURLである必要があります。';

  @override
  String get advancedSettingAddSearchProviderAction => '追加';

  @override
  String get advancedSettingEditSearchProviderAction => '編集';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => '削除';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName を削除してもよろしいですか？';
  }

  @override
  String get userSettingsNavApplications => 'アプリ';

  @override
  String get userSettingsNavAppLogs => 'アプリログ';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy => 'Fluxerアプリのプライバシーポリシー';

  @override
  String get userSettingsTitle => '設定';

  @override
  String get userSettingsCopyAppInfo => 'アプリ情報をコピー';

  @override
  String get userSettingsNavDeveloperTools => '開発者ツール';

  @override
  String get userSettingsNavLimitsConfig => '制限設定';

  @override
  String get userSettingsNavFeatureFlags => '機能フラグ';

  @override
  String get userSettingsNavHelp => 'ヘルプとサポート';

  @override
  String get userSettingsNavWhatsNew => '新機能';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labsに参加する';

  @override
  String get userSettingsGiveFeedback => 'フィードバックを送る';

  @override
  String get userSettingsNavAppLicenses => 'アプリのライセンス';

  @override
  String get userSettingsAppLicensesDescription =>
      'このアプリではオープンソースソフトウェアを使用しています。このアプリはFlutterで構築されています。';

  @override
  String get userSettingsAppLicensesLoadError => 'アプリのライセンスを読み込めませんでした。';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countライセンス',
      one: '1ライセンス',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'ログアウト';

  @override
  String get userSettingsLogOutConfirmTitle => 'サインアウトしますか？';

  @override
  String get userSettingsLogOutConfirmDescription => 'いつでもサインインし直せます。';

  @override
  String get quickSwitcherTabSearch => '検索';

  @override
  String get quickSwitcherTabFriends => '友達';

  @override
  String get quickSwitcherSearchPlaceholder => 'チャンネル、ユーザー、コミュニティを検索';

  @override
  String get quickSwitcherSearchFriends => '友達を検索';

  @override
  String get quickSwitcherNoMatchesFound => '一致する項目はありません';

  @override
  String get quickSwitcherEmptyHint =>
      '別の名前を試すか、@ / # / ! / * のプレフィックスを使って結果を絞り込んでください。';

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
  String get quickSwitcherSectionPeople => 'ユーザー';

  @override
  String get quickSwitcherSectionTextChannels => 'テキストチャンネル';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ボイスチャンネル';

  @override
  String get quickSwitcherSectionCommunities => 'コミュニティ';

  @override
  String get quickSwitcherHomeLabel => 'ホーム';

  @override
  String get quickSwitcherDirectMessagesLabel => 'ダイレクトメッセージ';

  @override
  String get quickSwitcherUserSettingsLabel => 'ユーザー設定';

  @override
  String get quickSwitcherNotificationsLabel => '通知';

  @override
  String get quickSwitcherBookmarksLabel => 'ブックマーク';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'ブックマークを削除';

  @override
  String get savedMessagesAddedToast => 'ブックマークに追加しました';

  @override
  String get savedMessagesRemovedToast => 'ブックマークから削除しました';

  @override
  String get quickSwitcherMentionsLabel => 'メンション';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'まだ友達がいません';

  @override
  String get quickSwitcherFriendsEmptyHint => '友達を追加して始めましょう。';

  @override
  String get quickSwitcherFriendsNoMatchTitle => '検索条件に一致する友達はいません';

  @override
  String get quickSwitcherFriendsNoMatchHint => '別の名前を試してください。';

  @override
  String get uiClose => '閉じる';

  @override
  String get chatJumpToBottom => '一番下へ移動';

  @override
  String get chatUnreadDividerNew => '新着';

  @override
  String get uiConfirm => '確認';

  @override
  String get uiUnderstood => '了解';

  @override
  String get uiLoading => '読み込み中';

  @override
  String get uiSearch => '検索';

  @override
  String get uiStartCall => '通話を開始';

  @override
  String get uiStartVideoCall => 'ビデオ通話を開始';

  @override
  String get uiPlay => '再生';

  @override
  String get uiPause => '一時停止';

  @override
  String get uiDownload => 'ダウンロード';

  @override
  String get uiMoreActions => 'その他の操作';

  @override
  String get uiUnsavedChanges => '未保存の変更';

  @override
  String get uiReset => 'リセット';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'カラーピッカーを開く';

  @override
  String get uiSelectPlaceholder => '選択';

  @override
  String get uiSearchPlaceholder => '検索';

  @override
  String get uiNoOptionsFound => 'オプションが見つかりません';

  @override
  String get uiDismissNotification => '通知を閉じる';

  @override
  String get uiColorPickerTitle => 'カラーピッカー';

  @override
  String get mentionConfirmTitle => '全員にメンションしますか？';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count人のメンバーに通知されます。続行しますか？';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count人のオンラインメンバーに通知されます。続行しますか？';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return '$count人のメンバーに$roleNameロールを通知します。続行しますか？';
  }

  @override
  String get mentionConfirmButton => 'メンション';

  @override
  String get composerEmojiUnavailable => 'この絵文字はここでは使用できません。';

  @override
  String get instanceUrlLabel => 'インスタンスURL';

  @override
  String get instanceUrlPlaceholder => 'インスタンスURLを入力 (例: fluxer.com)';

  @override
  String get instanceUrlHelper =>
      '公式インスタンスにはfluxer.comを、セルフホスト型インスタンスには正確なURLを使用してください。';

  @override
  String get resetToDefaultInstance => 'Fluxerにリセット';

  @override
  String get instanceConnect => '接続';

  @override
  String get instanceConnecting => '接続中…';

  @override
  String get instanceConnectFailed => 'インスタンスに接続できませんでした';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain に接続できませんでした。もう一度お試しください。';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'このインスタンスの設定を読み取れませんでした。アドレスを確認して、もう一度お試しください。';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'このインスタンスはこのアプリに対して古いバージョンです。$domainの運営者にFluxerの更新を依頼してください。';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domainはこのアプリより新しいバージョンのFluxerを使用しています。アプリを更新してから、もう一度お試しください。';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domainは安全な接続（https）を使用していません。Fluxerがhttpで接続するのは、ローカルネットワーク上のインスタンスだけです。';
  }

  @override
  String get instanceCompatibilityTitle => 'このインスタンスは使用できません';

  @override
  String get instanceCompatibilityRetry => '再試行';

  @override
  String get instanceCompatibilityUpdateApp => 'アプリを更新';

  @override
  String get instanceCompatibilityStatusPagePrompt => '最新情報はステータスページをご確認ください。';

  @override
  String get instanceCompatibilityStatusPageLink => 'ステータスページ';

  @override
  String get recentInstances => '最近使ったインスタンス';

  @override
  String removeRecentInstance(String domain) {
    return '$domain を最近使ったインスタンスから削除';
  }

  @override
  String get instanceSheetTitle => 'インスタンスに接続';

  @override
  String get changeInstance => '変更';

  @override
  String get instanceConnectionRequired => 'サインインするにはインスタンスに接続してください';

  @override
  String get guildNavbarDirectMessages => 'ダイレクトメッセージ';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'コミュニティを探す';

  @override
  String get discoveryExplore => '探索';

  @override
  String get discoveryExplorePublicCommunities => '公開コミュニティを探す';

  @override
  String get discoveryListingSubheading =>
      'ここにコミュニティを掲載したいですか？ コミュニティの設定 > 探索で要件を確認し、申請してください。';

  @override
  String get discoverySearchCommunities => 'コミュニティを検索';

  @override
  String get discoveryFilterByLanguage => '言語で絞り込む';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'すべての言語';

  @override
  String get discoveryAllCategories => 'すべて';

  @override
  String get discoveryCategoryGaming => 'ゲーム';

  @override
  String get discoveryCategoryMusic => '音楽';

  @override
  String get discoveryCategoryEntertainment => 'エンターテインメント';

  @override
  String get discoveryCategoryEducation => '教育';

  @override
  String get discoveryCategoryScienceAndTechnology => '科学・テクノロジー';

  @override
  String get discoveryCategoryContentCreator => 'コンテンツクリエイター';

  @override
  String get discoveryCategoryAnimeAndManga => 'アニメ・漫画';

  @override
  String get discoveryCategoryMoviesAndTv => '映画・テレビ';

  @override
  String get discoveryCategoryOther => 'その他';

  @override
  String get discoveryNoCommunitiesMatch => '一致するコミュニティはありません。';

  @override
  String get discoveryJoinCommunity => 'コミュニティに参加';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => '参加済み';

  @override
  String discoveryOnlineCount(String count) {
    return '$count 人オンライン';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メンバー $countString 人',
      one: 'メンバー 1 人',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => '説明はありません。';

  @override
  String get discoveryCommunities => 'コミュニティ';

  @override
  String get discoveryJoinErrorGenericTitle => 'このコミュニティに参加できませんでした';

  @override
  String get discoveryJoinErrorGenericMessage =>
      '問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get discoveryJoinErrorFullTitle => 'このコミュニティは満員です';

  @override
  String get discoveryJoinErrorFullMessage =>
      'このコミュニティはメンバー数の上限に達しているため、現在参加できません。';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'コミュニティ数の上限に達しました';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      '参加できるコミュニティ数の上限に達しました。いずれかのコミュニティを抜けてから、もう一度お試しください。';

  @override
  String get discoveryJoinErrorBannedTitle => 'このコミュニティには参加できません';

  @override
  String get discoveryJoinErrorBannedMessage => 'このコミュニティからBANされました。';

  @override
  String get discoveryJoinErrorNotAvailableTitle => 'このコミュニティは利用できません';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'このコミュニティは「探索」の掲載から外れたか、新規参加を停止した可能性があります。ページを更新すると、表示されなくなります。';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'ペースが速すぎます';

  @override
  String get discoveryJoinErrorRateLimitMessage => 'しばらく待ってからもう一度お試しください。';

  @override
  String get guildNavbarAddCommunity => 'コミュニティを追加';

  @override
  String get guildNavbarHelp => 'ヘルプ';

  @override
  String get scrollIndicatorNew => '新規';

  @override
  String get scrollIndicatorNewMessages => '新着メッセージ';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderNameを折りたたむ';
  }

  @override
  String get guildNavbarGuildSelected => '選択中';

  @override
  String get guildNavbarGuildUnread => '未読';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメンション',
      one: 'メンション1件',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'ミュート中';

  @override
  String get authShowPassword => 'パスワードを表示';

  @override
  String get authHidePassword => 'パスワードを非表示';

  @override
  String get authCheckStillWorking => '確認中です…';

  @override
  String get authVerificationFailed => '認証を完了できませんでした。もう一度お試しください。';

  @override
  String get chatLoadingMessages => 'メッセージを読み込み中';

  @override
  String get friendsMessageFriend => 'メッセージ';

  @override
  String get friendsFriendActions => '友達のアクション';

  @override
  String get friendsAcceptRequest => '友達リクエストを承認';

  @override
  String get friendsDeclineRequest => '友達リクエストを拒否';

  @override
  String get friendsCancelRequest => '友達リクエストをキャンセル';

  @override
  String get friendsOpenInbox => '受信箱';

  @override
  String get friendsPageTitle => '友達';

  @override
  String get friendsActiveNowTitle => 'オンライン中';

  @override
  String get friendsActiveNowEmptyTitle => '今は静かです…';

  @override
  String get friendsActiveNowEmptyBody => '友達がボイスチャンネルでアクティブになると、ここに表示されます。';

  @override
  String get friendsTabOnline => 'オンライン';

  @override
  String get friendsTabAll => 'すべて';

  @override
  String get friendsTabPending => '保留中';

  @override
  String get friendsTabBlocked => 'ブロック中';

  @override
  String get friendsSearchOnline => 'オンラインの友達を検索';

  @override
  String get friendsSearchAll => '友達を検索';

  @override
  String get friendsSearchPending => '保留中のリクエストを検索';

  @override
  String get friendsSearchBlocked => 'ブロックしたユーザーを検索';

  @override
  String get friendsEmptySearchTitle => '検索条件に一致する友達はいません';

  @override
  String get friendsEmptySearchBody => '別の名前を試すか、スペルを確認してください。';

  @override
  String get friendsEmptyOnlineTitle => 'オンラインの友達はいません';

  @override
  String get friendsEmptyOnlineBody => 'オンラインになるとここに表示されます。';

  @override
  String get friendsEmptyAllTitle => 'まだ友達がいません';

  @override
  String get friendsEmptyAllBody => 'もっと友達を増やしましょう。';

  @override
  String get friendsEmptyPendingTitle => '保留中のリクエストはありません';

  @override
  String get friendsEmptyPendingBody => '保留中の友達リクエストがここに表示されます。';

  @override
  String get friendsEmptyBlockedBody => 'まだ誰もブロックしていません。';

  @override
  String get friendsOutgoingStatus => '送信済みの友達リクエスト';

  @override
  String get friendsBlockedStatus => 'ブロック中';

  @override
  String get profileRemoveFriend => '友達から削除';

  @override
  String get profileUnblockUser => 'ブロック解除';

  @override
  String get profileAcceptFriendRequest => '友達リクエストを承認';

  @override
  String get profileCancelFriendRequest => '友達リクエストをキャンセル';

  @override
  String get profileSendFriendRequest => '友達に追加';

  @override
  String get accountOverflowMenu => 'アカウントオプション';

  @override
  String get navHome => 'ホーム';

  @override
  String get navNotifications => '通知';

  @override
  String get navYou => '自分';

  @override
  String get guildFolderSettingsTitle => 'フォルダー設定';

  @override
  String get guildFolderNameLabel => 'フォルダー名';

  @override
  String get guildFolderColorLabel => 'フォルダーの色';

  @override
  String get guildFolderShowIconWhenCollapsed => '折りたたみ時にアイコンを表示';

  @override
  String get guildFolderIconLabel => 'フォルダーアイコン';

  @override
  String get guildFolderDelete => 'フォルダーを削除';

  @override
  String get guildFolderIconFolder => 'フォルダー';

  @override
  String get guildFolderIconStar => 'スター';

  @override
  String get guildFolderIconHeart => 'ハート';

  @override
  String get guildFolderIconBookmark => 'ブックマーク';

  @override
  String get guildFolderIconGameController => 'ゲームコントローラー';

  @override
  String get guildFolderIconShield => 'シールド';

  @override
  String get guildFolderIconMusicNote => '音符';

  @override
  String get guildFolderMarkAsRead => 'フォルダーを既読にする';

  @override
  String get guildBulkMuteCommunities => 'コミュニティをミュート';

  @override
  String get guildBulkUnmuteCommunities => 'コミュニティのミュートを解除';

  @override
  String get guildBulkCommunityNotificationSettings => 'コミュニティの通知設定';

  @override
  String get guildBulkCommunityPrivacySettings => 'コミュニティのプライバシー設定';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone と @here を許可する';

  @override
  String get guildBulkAllowRoleMentions => 'ロールメンションを許可';

  @override
  String get guildBulkEnableMobilePush => 'モバイルプッシュ通知をオンにする';

  @override
  String get guildBulkDisableMobilePush => 'モバイルプッシュ通知をオフにする';

  @override
  String get guildBulkAllowDirectMessages => 'ダイレクトメッセージを許可';

  @override
  String get guildBulkBlockDirectMessages => 'ダイレクトメッセージをブロック';

  @override
  String get guildBulkAllowBotDirectMessages => 'ボットからのダイレクトメッセージを許可';

  @override
  String get guildBulkBlockBotDirectMessages => 'ボットからのダイレクトメッセージをブロック';

  @override
  String get guildNavbarGroupDm => 'グループDM';

  @override
  String get guildNavbarCreateChannel => 'チャンネルを作成';

  @override
  String get guildNavbarChannelType => 'チャンネルの種類';

  @override
  String get guildNavbarTextChannel => 'テキストチャンネル';

  @override
  String get guildNavbarTextChannelDescription => 'メッセージ、画像、GIF、絵文字を送信';

  @override
  String get guildNavbarVoiceChannel => 'ボイスチャンネル';

  @override
  String get guildNavbarVoiceChannelDescription => 'ボイス、ビデオ、画面共有で一緒に過ごす';

  @override
  String get guildNavbarLinkChannel => 'リンクチャンネル';

  @override
  String get guildNavbarLinkChannelDescription => '外部ウェブサイトやリソースへのクイックアクセス';

  @override
  String get guildNavbarNameLabel => '名前';

  @override
  String get guildNavbarNewChannelHint => '新しいチャンネル';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'チャンネルの種類を選択';

  @override
  String get guildNavbarPrivateChannel => 'プライベートチャンネル';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'このチャンネルは、選択されたメンバーとロールのみが閲覧できます。';

  @override
  String get guildNavbarAddMembersOrRoles => 'メンバーまたはロールを追加';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'メンバーまたはロールを検索';

  @override
  String get guildNavbarCreateCategory => 'カテゴリを作成';

  @override
  String get guildNavbarNewCategoryHint => '新しいカテゴリ';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityNameに友達を招待';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return '招待された受信者は#$channelNameに移動します';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => '友達を検索';

  @override
  String get guildNavbarNoFriendsYet => 'まだ友達がいません';

  @override
  String get guildNavbarNoResults => '結果なし';

  @override
  String get guildNavbarInviteLinkPrompt => 'または、友達に招待リンクを送信してください:';

  @override
  String get guildNavbarInviteLink => '招待リンク';

  @override
  String get guildNavbarCopy => 'コピー';

  @override
  String get guildNavbarCopied => 'コピーしました！';

  @override
  String get guildNavbarInviteExpiresSevenDays => '招待リンクは7日で期限切れになります。';

  @override
  String get guildNavbarInviteNeverExpires => 'この招待リンクには有効期限がありません。';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return '招待リンクは$durationで期限切れになります。';
  }

  @override
  String get guildNavbarEditInviteLink => '招待リンクを編集';

  @override
  String get guildNavbarInviteLinkSettings => '招待リンク設定';

  @override
  String get guildNavbarExpireAfter => '有効期限';

  @override
  String get guildNavbarMaxUses => '利用上限回数';

  @override
  String get guildNavbarGrantTemporaryMembership => '一時的なメンバーシップを付与';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'ロールが割り当てられていない限り、メンバーはオフラインになると削除されます';

  @override
  String get guildNavbarCreateNewLink => '新しいリンクを作成';

  @override
  String get guildNavbarSent => '送信済み';

  @override
  String get guildNavbarInvite => '招待';

  @override
  String get guildNavbarLeaveCommunityTitle => 'コミュニティを脱退';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'このコミュニティを退会してもよろしいですか？メッセージは一切表示されなくなります。';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'コミュニティを脱退';

  @override
  String get guildNavbarDeleteMyMessagesTitle => 'このコミュニティの自分のメッセージを削除しますか？';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'すべてのチャンネルで、あなたがここに送信したすべてのメッセージを完全に削除します。元に戻すことはできません。';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => '自分のメッセージを削除';

  @override
  String get guildNavbarDeletedYourMessages => 'あなたのメッセージを削除しました';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'メッセージを削除できませんでした';

  @override
  String get guildNavbarRemoveOverride => '上書きを削除';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDateまでミュート中';
  }

  @override
  String get channelMutedHint => 'ミュート中';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return '$productNameスタッフのみアクセス可能';
  }

  @override
  String get guildNavbarInvitesPaused => 'このコミュニティでは現在、招待が一時停止されています';

  @override
  String get guildNavbarInvitesPausedRaid => 'レイドの疑いがあるため、招待が一時停止されています';

  @override
  String get guildNavbarDurationNever => '無期限';

  @override
  String get guildNavbarDuration30Minutes => '30分';

  @override
  String get guildNavbarDuration1Hour => '1時間';

  @override
  String get guildNavbarDuration6Hours => '6時間';

  @override
  String get guildNavbarDuration12Hours => '12時間';

  @override
  String get guildNavbarDuration1Day => '1日';

  @override
  String get guildNavbarDuration7Days => '7日間';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count秒';
  }

  @override
  String get guildNavbarNever => 'しない';

  @override
  String get guildNavbarNoLimit => '制限なし';

  @override
  String get guildNavbarOneUse => '1回使用';

  @override
  String guildNavbarUses(int count) {
    return '$count回';
  }

  @override
  String get guildMenuMarkAsRead => '既読にする';

  @override
  String get guildMenuInviteMembers => 'メンバーを招待';

  @override
  String get guildMenuCommunitySettings => 'コミュニティ設定';

  @override
  String get guildMenuEditCommunityProfile => 'コミュニティプロフィールを編集';

  @override
  String get guildMenuUnmuteCommunity => 'コミュニティのミュートを解除';

  @override
  String get guildMenuMuteCommunity => 'コミュニティをミュート';

  @override
  String get guildMenuHideMutedChannels => 'ミュート中のチャンネルを非表示';

  @override
  String get guildMenuDebugCommunity => 'コミュニティをデバッグ';

  @override
  String get guildMenuCopyCommunityId => 'コミュニティIDをコピー';

  @override
  String get guildMenuReportCommunity => 'コミュニティを報告';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTimeまで';
  }

  @override
  String get guildMenuSettingsGeneral => '一般';

  @override
  String get guildMenuSettingsRoles => 'ロールと権限';

  @override
  String get guildMenuSettingsEmoji => '絵文字';

  @override
  String get guildMenuSettingsStickers => 'スタンプ';

  @override
  String get guildMenuSettingsSafetyModeration => '安全性とモデレーション';

  @override
  String get guildMenuSettingsActivityLog => 'アクティビティログ';

  @override
  String get guildMenuSettingsWebhooks => 'ウェブフック';

  @override
  String get guildMenuSettingsDiscovery => '探索';

  @override
  String get guildMenuSettingsMembers => 'メンバー';

  @override
  String get guildMenuSettingsInviteLinks => '招待';

  @override
  String get guildMenuSettingsBans => 'BAN';

  @override
  String get guildMenuSettingsChannels => 'チャンネル';

  @override
  String get guildSettingsNoPermission => 'この設定タブを表示する権限がありません。';

  @override
  String get guildSettingsOverviewIconTitle => 'アイコン';

  @override
  String get guildSettingsOverviewBannerTitle => 'バナー';

  @override
  String get guildSettingsOverviewNameTitle => '名前';

  @override
  String get guildSettingsOverviewNameHint => '私の素敵なコミュニティ';

  @override
  String get guildSettingsCreateRole => 'ロールを作成';

  @override
  String get guildSettingsRolesListTitle => 'ロール';

  @override
  String get guildSettingsRolesNewRole => '新しいロール';

  @override
  String get guildSettingsRolesDeleteRole => 'ロールを削除';

  @override
  String get guildSettingsRolesBackToRoles => 'ロールに戻る';

  @override
  String get guildSettingsBackToSettings => '設定に戻る';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '「$name」を編集';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'ロールの設定と権限を編集';

  @override
  String get guildSettingsRolesDisplaySection => '表示';

  @override
  String get guildSettingsRolesRoleName => 'ロール名';

  @override
  String get guildSettingsRolesRoleColor => 'ロールの色';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      '色（16進数、rgb()、hsl()、または名前）を入力するか、ピッカーを使用してください。';

  @override
  String get guildSettingsRolesShowSeparately => 'このロールを個別に表示';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'このロールを持つメンバーは、メンバーリスト内で専用のセクションに表示されます。';

  @override
  String get guildSettingsRolesAllowMentions => 'このロールへのメンションを許可';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return '「$permission」権限を持つメンバーは、この設定に関わらず、常にロールをメンションできます。';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'ロールアイコン';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      '画像をアップロードするか絵文字を選んでください。メンバーには、アイコンのあるロールのうち最上位のもののアイコンが表示されます。';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats。$minimumSize 以上、$maxSize まで。';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility => 'ロールアイコンをアップロード';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return '現在のロールアイコン、$emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      '現在のロールアイコン、アップロードした画像';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => '絵文字を選択';

  @override
  String get guildSettingsRolesRoleIconUploadImage => '画像をアップロード';

  @override
  String get guildSettingsRolesRoleIconRemove => 'アイコンを削除';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'アニメーションアイコンはサポートされていません。静止画像を使用してください。';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'このファイル形式はサポートされていません。対応している形式は$formatsです。';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'この画像を読み込めませんでした。別の画像を試してください。';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage => 'メッセージの表示例';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'ロールアイコン、$roleName';
  }

  @override
  String get roleIconCropTitle => 'ロールアイコンを切り抜き';

  @override
  String get roleIconCropSave => 'アイコンを保存';

  @override
  String get roleIconCropSkip => 'トリミングをスキップ';

  @override
  String get roleIconCropFailed => 'アイコンの切り抜きに失敗しました。もう一度お試しください。';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'ロールアイコンをドラッグして位置を調整し、スクロールホイールまたはピンチでズームします。推奨される最小サイズは$minimumWidth×$minimumHeightピクセルです。';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'このボタンで、すべての権限を素早くクリアできます。';

  @override
  String get guildSettingsRolesClearPermissions => '権限をクリア';

  @override
  String get guildSettingsRolesPermissionsSection => '権限';

  @override
  String get guildSettingsRolesSearchPermissions => '権限を検索';

  @override
  String get guildSettingsRolesDenseLayout => 'コンパクト表示';

  @override
  String get guildSettingsRolesComfyLayout => 'ゆったりレイアウト';

  @override
  String get guildSettingsRolesSingleColumn => '1列';

  @override
  String get guildSettingsRolesTwoColumns => '2列';

  @override
  String get guildSettingsRolesNoPermissionsFound => '権限が見つかりませんでした';

  @override
  String get guildSettingsRolesHoistOrder => '表示順';

  @override
  String get guildSettingsRolesResetHoistOrder => 'デフォルトにリセット';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'ロールをドラッグして、メンバーリストでの表示順をカスタマイズできます。';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      '個別に表示されるロールはありません。ロールで「このロールを個別に表示」を有効にすると、ここに表示されます。';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'これらの権限を編集するには、「$permission」権限が必要です';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole => '自分の最高ロール以上のロールは編集できません';

  @override
  String get guildSettingsRolesCannotGrantPermission => '自分が持っていない権限は付与できません';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'この権限を削除すると、あなた自身から権限が削除されるため、削除できません';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'ロールを更新しました';

  @override
  String get guildSettingsRolesCreatedSuccess => 'ロールを作成しました';

  @override
  String get guildSettingsRolesDeletedSuccess => 'ロールを削除しました';

  @override
  String get guildSettingsRolesHoistResetSuccess => '表示順をデフォルトにリセットしました';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'ロール名は必須です';

  @override
  String get guildSettingsRolesNameRequiredBody => '保存する前に、ロールに名前を付けてください。';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'ロールを作成できませんでした';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'ロールを更新できませんでした';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'ロールを削除できませんでした';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '「$name」を削除できませんでした。もう一度お試しください。';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle => '表示順をリセットできませんでした';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'しばらくしてからもう一度お試しください。';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '「$name」ロールを削除してもよろしいですか？このロールを持つメンバーは、ロールを失います。';
  }

  @override
  String get permissionCategoryCommunityWide => 'コミュニティ全体';

  @override
  String get permissionCategoryMessagesMedia => 'メッセージとメディア';

  @override
  String get permissionCategoryModeration => 'モデレーション';

  @override
  String get permissionCategoryChannelAccess => 'チャンネルアクセス';

  @override
  String get permissionCategoryChannelManagement => 'チャンネル管理';

  @override
  String get permissionCategoryAudioVideo => 'オーディオとビデオ';

  @override
  String get permissionAdministrator => '管理者';

  @override
  String get permissionAdministratorDescription =>
      'すべての権限を付与し、チャンネルごとの制限を無視します。非常に強力な権限です。';

  @override
  String get permissionViewActivityLog => 'アクティビティログを表示';

  @override
  String get permissionViewActivityLogDescription =>
      'コミュニティの変更履歴やモデレーション操作のログを閲覧できます。';

  @override
  String get permissionManageCommunity => 'コミュニティを管理';

  @override
  String get permissionManageCommunityDescription =>
      '名前、説明、アイコンなどのコミュニティ全体の設定を編集できます。';

  @override
  String get permissionManageRoles => 'ロールを管理';

  @override
  String get permissionManageRolesDescription =>
      '自分の最高ロールより下位のロールを作成、編集、または削除できます。チャンネルの権限オーバーライドの編集も許可します。';

  @override
  String get permissionManageChannels => 'チャンネルを管理';

  @override
  String get permissionManageChannel => 'チャンネルを管理';

  @override
  String get permissionManageChannelDescription => 'このチャンネルの名前を変更し、設定を編集できます。';

  @override
  String get permissionManagePermissions => '権限を管理';

  @override
  String get permissionManagePermissionsDescription =>
      'このチャンネルでのロールとメンバーの上書き設定を編集できます。';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'このチャンネルのウェブフックを作成、編集、または削除します。';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'このチャンネルのメンバーリストを表示できます。';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'このチャンネルの招待リンクを管理します。';

  @override
  String get permissionOverwriteDeny => '拒否';

  @override
  String get permissionOverwriteInherit => '未設定（継承）';

  @override
  String get permissionOverwriteAllow => '許可';

  @override
  String get permissionOverwriteSetAllHelp => 'これらのボタンですべての権限を素早く設定できます。';

  @override
  String get permissionManageChannelsDescription => 'チャンネルやカテゴリを作成、編集、削除できます。';

  @override
  String get permissionKickMembers => 'メンバーをキック';

  @override
  String get permissionBanMembers => 'メンバーをBANする';

  @override
  String get permissionCreateInviteLinks => '招待リンクを作成';

  @override
  String get permissionChangeOwnNickname => '自分のニックネームを変更';

  @override
  String get permissionChangeOwnNicknameDescription => '自分のニックネームを更新します。';

  @override
  String get permissionManageNicknames => 'ニックネームを管理';

  @override
  String get permissionManageNicknamesDescription => '他のメンバーのニックネームを変更します。';

  @override
  String get permissionCreateEmojiStickers => '絵文字とスタンプを作成';

  @override
  String get permissionCreateEmojiStickersDescription =>
      '新しい絵文字やスタンプをアップロードしたり、自分で作成したものを管理できます。';

  @override
  String get permissionManageEmojiStickers => '絵文字とスタンプを管理';

  @override
  String get permissionManageEmojiStickersDescription =>
      '他のメンバーが作成した絵文字やスタンプを編集または削除できます。';

  @override
  String get permissionManageWebhooks => 'ウェブフックを管理';

  @override
  String get permissionManageWebhooksDescription => 'ウェブフックを作成、編集、または削除できます。';

  @override
  String get permissionSendMessages => 'メッセージを送信';

  @override
  String get permissionSendTtsMessages => 'TTSメッセージを送信';

  @override
  String get permissionSendTtsMessagesDescription => '読み上げメッセージを送信';

  @override
  String get permissionManageMessages => 'メッセージを管理';

  @override
  String get permissionManageMessagesDescription =>
      '他のメンバーのメッセージを削除します。ピン留めは別途管理されます。';

  @override
  String get permissionPinMessages => 'メッセージをピン留めする';

  @override
  String get permissionEmbedLinks => 'リンクを埋め込む';

  @override
  String get permissionAttachFiles => 'ファイルを添付';

  @override
  String get permissionMentionEveryone => '@everyone/@here および @ロールを使用';

  @override
  String get permissionMentionEveryoneDescription =>
      '全員または任意のロールにメンションできます（メンション不可に設定されているロールも含む）。';

  @override
  String get permissionUseExternalEmoji => '外部の絵文字を使用';

  @override
  String get permissionUseExternalEmojiDescription => '他のコミュニティの絵文字を使用できます。';

  @override
  String get permissionUseExternalStickers => '外部スタンプを使用';

  @override
  String get permissionAddReactions => 'リアクションを追加';

  @override
  String get permissionAddReactionsDescription => 'メッセージに新しいリアクションを追加します。';

  @override
  String get permissionBypassSlowmode => 'スローモードをバイパス';

  @override
  String get permissionBypassSlowmodeDescription => 'チャンネルごとのメッセージ送信制限を無視します。';

  @override
  String get permissionTimeOutMembers => 'メンバーをタイムアウトにする';

  @override
  String get permissionTimeOutMembersDescription =>
      'メンバーのメッセージ送信、リアクション、ボイスチャンネルへの参加を一定期間禁止します。';

  @override
  String get permissionViewChannel => 'チャンネルを表示';

  @override
  String get permissionViewChannelMembers => 'チャンネルメンバーを表示';

  @override
  String get permissionViewChannelMembersDescription =>
      'このコミュニティのチャンネルのメンバーリストを表示できます。';

  @override
  String get permissionConnect => '接続';

  @override
  String get permissionSpeak => '発言';

  @override
  String get permissionStreamVideo => '動画を配信';

  @override
  String get permissionUseVoiceActivity => '音声検出を使用';

  @override
  String get permissionUseVoiceActivityDescription =>
      'この権限がない場合、プッシュトゥトークが必要です。';

  @override
  String get permissionPrioritySpeaker => '優先スピーカー';

  @override
  String get permissionMuteMembers => 'メンバーをミュート';

  @override
  String get permissionDeafenMembers => 'メンバーをスピーカーミュートにする';

  @override
  String get permissionMoveMembers => 'メンバーを移動';

  @override
  String get permissionMoveMembersDescription =>
      'アクセス可能なチャンネル間でメンバーをドラッグ＆ドロップします。';

  @override
  String get permissionSetVoiceRegion => 'ボイスリージョンを設定';

  @override
  String get permissionManageThreads => 'スレッドの管理';

  @override
  String get permissionManageThreadsDescription =>
      'スレッドの名前変更、アーカイブ、ロック、削除、スローモードの設定、プライベートスレッドの閲覧ができます。';

  @override
  String get permissionCreatePublicThreads => '公開スレッドを作成';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'チャンネルを閲覧できる全員が見られるスレッドを作成できます。';

  @override
  String get permissionCreatePrivateThreads => 'プライベートスレッドを作成';

  @override
  String get permissionCreatePrivateThreadsDescription => '招待制のスレッドを作成できます。';

  @override
  String get permissionSendMessagesInThreads => 'スレッドでメッセージを送信';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'スレッドとフォーラムの投稿でメッセージを送信できます。';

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
  String get threadErrorArchived => 'このスレッドはアーカイブされています。';

  @override
  String get threadErrorLocked => 'このスレッドはロックされています。投稿や再開ができるのはモデレーターのみです。';

  @override
  String get threadErrorAlreadyCreated => 'このメッセージにはすでにスレッドがあります。';

  @override
  String get threadErrorMaxActiveThreads => 'このコミュニティはアクティブなスレッドの上限に達しています。';

  @override
  String get threadErrorMaxMembers => 'このスレッドはメンバー数の上限に達しています。';

  @override
  String get threadErrorMaxPinnedPosts => 'このフォーラムでピン留めできる投稿は1件のみです。';

  @override
  String get threadErrorMaxForumTags => 'フォーラムに設定できるタグは最大20個です。';

  @override
  String get threadErrorTagNamesUnique => 'タグ名は重複できません。';

  @override
  String get threadErrorNoTagsForEveryone => 'タグを必須にする前に、全員が使えるタグを追加してください。';

  @override
  String get threadErrorTagRequired => 'この投稿には少なくとも1つのタグを選択してください。';

  @override
  String get threadErrorUnknownTag => '選択したタグの一部はすでに存在しません。';

  @override
  String get threadErrorInvalidNotificationSettings => 'その通知設定はスレッドには使用できません。';

  @override
  String get threadErrorSearchIndexNotReady =>
      '投稿のインデックスを作成中です。しばらくしてからもう一度お試しください。';

  @override
  String get threadErrorInvalidChannelType => 'この操作はこのチャンネルでは利用できません。';

  @override
  String get threadCreate => 'スレッドを作成';

  @override
  String get threadName => 'スレッド名';

  @override
  String get threadNameRequired => 'スレッドに名前を付けてください。';

  @override
  String get threadNewThreadPlaceholder => '新しいスレッド';

  @override
  String get threadPrivate => 'プライベートスレッド';

  @override
  String get threadPrivateDescription => '招待したユーザーとモデレーターのみがこのスレッドを表示できます。';

  @override
  String get threadStarterMessage => 'メッセージ';

  @override
  String get threadStarterMessagePlaceholder => 'メッセージを入力して会話を始めましょう！';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'あと$seconds秒で次のスレッドを作成できます。',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'スレッドを開始できませんでした: $detail';
  }

  @override
  String get threadBrowserTitle => 'スレッド';

  @override
  String get threadBrowserActive => 'アクティブ';

  @override
  String get threadBrowserArchived => 'クローズ済み';

  @override
  String get threadBrowserJoined => '参加中';

  @override
  String get threadBrowserOtherActive => 'その他のアクティブなスレッド';

  @override
  String get threadBrowserPublic => '公開スレッド';

  @override
  String get threadBrowserPrivate => 'プライベートスレッド';

  @override
  String get threadBrowserEmpty =>
      'スレッドはありません。スレッドは一時的なテキストチャンネルで、会話に集中するのに役立ちます。';

  @override
  String get threadBrowserArchivedEmpty => 'クローズ済みのスレッドはありません。';

  @override
  String get threadBrowserLoadMore => 'さらに読み込む';

  @override
  String get threadBrowserSearch => 'スレッドを検索';

  @override
  String get threadBrowserSearchEmpty => 'スレッドが見つかりません';

  @override
  String get threadBrowserSearchEmptyHint => '別の名前を試すか、他のタブを確認してください。';

  @override
  String get threadBrowserSearchFailed => 'スレッドを検索できませんでした。後でもう一度お試しください。';

  @override
  String get threadBrowserSearchIndexing => 'このコミュニティの検索を準備しています。まもなく再試行します…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメッセージ',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'メンションされたロールの一部は、このスレッドに追加されませんでした。';

  @override
  String get threadMembers => 'スレッドのメンバー';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人のメンバー',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'このスレッドにはまだ誰も参加していません。';

  @override
  String threadRemoveMember(String name) {
    return '$nameさんをスレッドから削除';
  }

  @override
  String get threadJoin => 'スレッドに参加';

  @override
  String get threadLeave => 'スレッドを退出';

  @override
  String get threadJoinNotice =>
      'このスレッドに参加すると、チャンネルリストでフォローしたり、通知を受け取ったりできるようになります。';

  @override
  String get threadArchivedNotice => 'このスレッドは閉じられています。メッセージを送信すると、再度開かれます。';

  @override
  String get threadLockedNotice => 'このスレッドはロックされています。モデレーターのみメッセージを送信できます。';

  @override
  String get threadArchive => 'スレッドを閉じる';

  @override
  String get threadUnarchive => 'スレッドを再度開く';

  @override
  String get threadLock => 'スレッドをロック';

  @override
  String get threadUnlock => 'スレッドのロックを解除';

  @override
  String get threadDelete => 'スレッドを削除';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadNameを削除してもよろしいですか？この操作は取り消せません。';
  }

  @override
  String get threadDeleted => 'スレッドを削除しました';

  @override
  String get threadMarkAsRead => '既読にする';

  @override
  String get threadMute => 'スレッドをミュート';

  @override
  String get threadUnmute => 'スレッドのミュートを解除';

  @override
  String get threadMuted => 'スレッドをミュートしました';

  @override
  String get threadUnmuted => 'スレッドのミュートを解除しました';

  @override
  String get threadNotificationSettings => '通知設定';

  @override
  String get threadNotificationParentDefault => 'チャンネルのデフォルトを使用';

  @override
  String get threadCopyLink => 'リンクをコピー';

  @override
  String get threadCopyId => 'スレッドIDをコピー';

  @override
  String get threadMoreOptions => 'その他のオプション';

  @override
  String get threadSettings => 'スレッド設定';

  @override
  String get threadSettingsSaved => 'スレッドの設定を保存しました';

  @override
  String get threadAutoArchive => '非アクティブ時に非表示';

  @override
  String get threadAutoArchiveDescription =>
      'この期間アクティビティがないと、スレッドはチャンネルリストに表示されなくなります。';

  @override
  String get threadDefaultAutoArchive => '非アクティブ時のデフォルト非表示期間';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'この期間アクティビティがないと、新しいスレッドはチャンネルリストに表示されなくなります。';

  @override
  String get threadDefaultSlowmode => 'スレッドのデフォルトのスローモード';

  @override
  String get threadAutoArchiveOneHour => '1時間';

  @override
  String get threadAutoArchiveOneDay => '24時間';

  @override
  String get threadAutoArchiveThreeDays => '3日';

  @override
  String get threadAutoArchiveOneWeek => '1週間';

  @override
  String get threadInvitable => '全員が招待できるようにする';

  @override
  String get threadInvitableDescription => 'このプライベートスレッドのメンバーが他の人を追加できます。';

  @override
  String threadStartedBy(String name) {
    return '$nameさんが開始しました';
  }

  @override
  String get threadStarterDeleted => '元のメッセージは削除されました。';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$usernameさんがスレッドを開始しました：$threadLink。$allThreadsLinkを見る。';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'すべてのスレッド';

  @override
  String get systemThreadCreatedThreadFallback => 'スレッド';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$usernameさんがスレッドを開始しました。';
  }

  @override
  String get guildSettingsEmojiEmpty => 'カスタム絵文字はまだありません。';

  @override
  String get guildSettingsStickersEmpty => 'カスタムステッカーはまだありません。';

  @override
  String get guildSettingsModerationVerificationTitle => 'メンバー認証';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'メンバーが投稿やコミュニティメンバーへのDMを行うために必要な条件を選択してください。';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'ロールを持つメンバーはこれらのチェックをバイパスできます。公開スペースでは、認証を有効にすることをおすすめします。';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      '「探索」に掲載されているコミュニティには、少なくともメールアドレスの認証が必要です。コミュニティが「探索」に掲載されている間は「なし」を選択できません。';

  @override
  String get guildSettingsModerationMatureTitle => '成人向けコンテンツとコンテンツ警告';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'メンバー向けの不適切コンテンツのラベリングとオプションのコンテンツ警告を設定します。';

  @override
  String get guildSettingsModerationMatureToggle => '成人向けコンテンツ';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'このコミュニティを不適切コンテンツを含むものとしてマークします。';

  @override
  String get guildSettingsVerificationNone => 'なし';

  @override
  String get guildSettingsVerificationNoneDescription => '認証は不要です。';

  @override
  String get guildSettingsVerificationLow => '低';

  @override
  String get guildSettingsVerificationLowDescription => 'メールアドレスの認証が必要です。';

  @override
  String get guildSettingsVerificationMedium => '中';

  @override
  String get guildSettingsVerificationMediumDescription =>
      '認証済みメールアドレスと、5分以上経過したアカウントが必要です。';

  @override
  String get guildSettingsVerificationHigh => '高';

  @override
  String get guildSettingsVerificationHighDescription =>
      '「中」のすべての条件に加えて、コミュニティのメンバーになってから10分以上経過していること。';

  @override
  String get guildSettingsAuditLogDescription => 'コミュニティ全体のモデレーターアクションを追跡します。';

  @override
  String get guildSettingsAuditLogEmpty => 'まだログがありません';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'モデレーション操作やコミュニティの変更がここに表示されます。';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'すべてのユーザー';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'すべてのアクション';

  @override
  String get guildSettingsAuditLogNoReason => '理由が提供されませんでした。';

  @override
  String get guildSettingsAuditLogUnknownUser => '不明なユーザー';

  @override
  String get guildSettingsAuditLogReason => '理由';

  @override
  String get guildSettingsAuditLogSomeone => '誰か';

  @override
  String get guildSettingsAuditLogSomething => '何か';

  @override
  String get guildSettingsAuditLogUnknownEntity => '不明なエンティティ';

  @override
  String get guildSettingsAuditLogNothing => 'なし';

  @override
  String get guildSettingsAuditLogUnknownTarget => '不明なターゲット';

  @override
  String get auditLogActionGuildUpdate => 'コミュニティを更新しました';

  @override
  String get auditLogActionChannelCreate => 'チャンネルを作成しました';

  @override
  String get auditLogActionChannelUpdate => 'チャンネルを更新しました';

  @override
  String get auditLogActionChannelDelete => 'チャンネルを削除しました';

  @override
  String get auditLogActionThreadCreate => 'スレッドを作成しました';

  @override
  String get auditLogActionThreadUpdate => 'スレッドを更新しました';

  @override
  String get auditLogActionThreadDelete => 'スレッドを削除しました';

  @override
  String get auditLogActionChannelOverwriteCreate => 'チャンネルのオーバーライトが追加されました';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'チャンネルのオーバーライトが更新されました';

  @override
  String get auditLogActionChannelOverwriteDelete => 'チャンネルのオーバーライトが削除されました';

  @override
  String get auditLogActionMemberKick => 'メンバーをキックしました';

  @override
  String get auditLogActionMemberPrune => 'メンバーが削除されました';

  @override
  String get auditLogActionMemberBanAdd => 'メンバーをBANしました';

  @override
  String get auditLogActionMemberBanRemove => 'メンバーのBANを解除しました';

  @override
  String get auditLogActionMemberUpdate => 'メンバーを更新しました';

  @override
  String get auditLogActionMemberRoleUpdate => 'メンバーのロールを更新しました';

  @override
  String get auditLogActionMemberMove => 'メンバーを移動しました';

  @override
  String get auditLogActionMemberDisconnect => 'メンバーを切断しました';

  @override
  String get auditLogActionBotAdd => 'ボットを追加';

  @override
  String get auditLogActionRoleCreate => 'ロールを作成しました';

  @override
  String get auditLogActionRoleUpdate => 'ロールを更新しました';

  @override
  String get auditLogActionRoleDelete => 'ロールを削除しました';

  @override
  String get auditLogActionInviteCreate => '招待を作成しました';

  @override
  String get auditLogActionInviteUpdate => '招待を更新しました';

  @override
  String get auditLogActionInviteDelete => '招待を削除しました';

  @override
  String get auditLogActionWebhookCreate => 'ウェブフックを作成しました';

  @override
  String get auditLogActionWebhookUpdate => 'ウェブフックを更新しました';

  @override
  String get auditLogActionWebhookDelete => 'ウェブフックを削除しました';

  @override
  String get auditLogActionEmojiCreate => '絵文字を作成しました';

  @override
  String get auditLogActionEmojiUpdate => '絵文字を更新しました';

  @override
  String get auditLogActionEmojiDelete => '絵文字を削除しました';

  @override
  String get auditLogActionStickerCreate => 'スタンプを作成しました';

  @override
  String get auditLogActionStickerUpdate => 'スタンプを更新しました';

  @override
  String get auditLogActionStickerDelete => 'スタンプを削除しました';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'メッセージを削除しました';

  @override
  String get auditLogActionMessageBulkDelete => 'メッセージを削除しました';

  @override
  String get auditLogActionMessagePin => 'メッセージをピン留めしました';

  @override
  String get auditLogActionMessageUnpin => 'メッセージのピン留めを解除しました';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actorがコミュニティ設定を更新しました。';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actorがチャンネル$targetを作成しました。';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actorがチャンネル$targetを更新しました。';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actorがチャンネル$targetを削除しました。';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor がスレッド $target を開始しました。';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor がスレッド $target を更新しました。';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor がスレッド $target を削除しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actorが$targetのチャンネル権限を追加しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を追加しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actorが$targetのチャンネル権限を更新しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を更新しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actorが$targetのチャンネル権限を削除しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を削除しました。';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actorが$targetをキックしました。';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actorが$targetをBANしました。';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actorが$targetのBANを解除しました。';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actorが$targetを更新しました。';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actorが$targetのロールを更新しました。';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actorが非アクティブなメンバーを削除しました。';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actorが$days日間非アクティブなメンバーを削除しました。';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actorが$targetを別のボイスチャンネルに移動しました。';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$targetを$channelに移動しました。';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actorが$targetをボイスから切断しました。';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actorがボット$targetを追加しました。';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actorがロール$targetを作成しました。';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actorがロール$targetを更新しました。';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actorがロール$targetを削除しました。';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actorが招待$targetを作成しました。';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを作成しました。';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actorが招待$targetを更新しました。';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを更新しました。';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actorが招待$targetを削除しました。';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを削除しました。';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actorがWebhook$targetを作成しました。';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actorがWebhook$targetを更新しました。';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actorがWebhook$targetを削除しました。';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor が絵文字 $target を追加しました。';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor が絵文字 $target を更新しました。';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor が絵文字 $target を削除しました。';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor がステッカー $target を追加しました。';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor がステッカー $target を更新しました。';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor がステッカー $target を削除しました。';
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
    return '$actor がメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor が複数のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor が $count 件のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor が $channel で複数のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor が $channel で $count 件のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor がメッセージをピン留めしました。';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージをピン留めしました。';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor がメッセージのピン留めを解除しました。';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージのピン留めを解除しました。';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor が $target に対して監査アクションを実行しました。';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field を $oldValue から $newValue に更新しました。';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field を $newValue に設定しました。';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field をクリアしました（以前は $oldValue でした）。';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field を更新しました。';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'コミュニティ名を $name に変更しました。';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'コミュニティアイコンを更新しました。';

  @override
  String get auditLogChangePausedInvites => '招待を一時停止しました。';

  @override
  String get auditLogChangeResumedInvites => '招待を再開しました。';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'バナーの分離表示をオンにしました。';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'バナーの分離表示をオフにしました。';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'テキストチャンネル名の自由な設定を許可しました。';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'テキストチャンネル名の自由な設定の許可を取り消しました。';

  @override
  String get auditLogChangeHidOwnerCrown => 'コミュニティオーナーの王冠を非表示にしました。';

  @override
  String get auditLogChangeShowedOwnerCrown => 'コミュニティオーナーの王冠の非表示をやめました。';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      '他のコミュニティがこのコミュニティの絵文字を複製できるようにしました。';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      '他のコミュニティによるこのコミュニティの絵文字の複製を許可しないようにしました。';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      '他のコミュニティがこのコミュニティのスタンプを複製できるようにしました。';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      '他のコミュニティによるこのコミュニティのスタンプの複製を許可しないようにしました。';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'チャンネル名を $name に変更しました。';
  }

  @override
  String get auditLogChangeClearedTopic => 'トピックをクリアしました。';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return '$topic にトピックを変更しました。';
  }

  @override
  String get auditLogChangeEnabledMatureContent => '成人向けコンテンツを有効にしました。';

  @override
  String get auditLogChangeDisabledMatureContent => '成人向けコンテンツを無効にしました。';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '$nickname にニックネームを設定しました。';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname のニックネームを削除しました。';
  }

  @override
  String get auditLogChangeMutedMember => 'メンバーをミュートしました。';

  @override
  String get auditLogChangeUnmutedMember => 'メンバーのミュートを解除しました。';

  @override
  String get auditLogChangeDeafenedMember => 'メンバーのボイスをミュートしました。';

  @override
  String get auditLogChangeUndeafenedMember => 'メンバーのボイスミュートを解除しました。';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles を追加しました。';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles を削除しました。';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'ロールアイコンを$emojiに設定しました';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'ロールアイコンを $oldEmoji から $newEmoji に変更しました';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'ロールアイコンを削除しました';

  @override
  String get auditLogChangeRoleIconSet => 'カスタムロールアイコンを設定しました';

  @override
  String get auditLogChangeRoleIconChanged => 'カスタムロールアイコンを変更しました';

  @override
  String get auditLogChangeRoleIconRemoved => 'カスタムロールアイコンを削除しました';

  @override
  String auditLogOptionChannel(String value) {
    return 'チャンネル: $value。';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'メッセージ: $value。';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$valueさんが招待しました。';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメッセージを削除しました。',
      one: '$count 件のメッセージを削除しました。',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人のメンバーを削除しました。',
      one: '$count 人のメンバーを削除しました。',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'この招待は期限がありません。';

  @override
  String get auditLogOptionTemporaryMembership => '一時的なメンバーシップを付与します。';

  @override
  String get auditLogOptionPermanentMembership => '永続的なメンバーシップを付与します。';

  @override
  String get guildSettingsWebhooksDescription =>
      'コミュニティに設定されているすべてのウェブフックを表示・管理できます。';

  @override
  String get guildSettingsWebhooksEmpty => 'ウェブフックなし';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'このコミュニティには、まだウェブフックがありません。作成するには $channelSettingsPath にアクセスしてください。';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'このコミュニティのウェブフックを表示および編集するには、「$permission」権限が必要です。';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'ウェブフックの読み込みに失敗しました';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'ウェブフックの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsWebhooksUpdated => 'ウェブフックを更新しました';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'ウェブフックの更新に失敗しました';

  @override
  String get guildSettingsUnknownChannel => '不明なチャンネル';

  @override
  String get guildSettingsCopiedUrl => 'URLをクリップボードにコピーしました';

  @override
  String get guildSettingsDiscoveryDescription =>
      'コミュニティを「探索」に掲載して、他のユーザーに見つけてもらい、参加してもらいましょう。';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'メンバーが足りません';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
      one: '$count人',
    );
    return 'コミュニティを「探索」に掲載するには、メンバーが$_temp0以上必要です。';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'ステータス:';

  @override
  String get guildSettingsDiscoveryStatusPending => '保留中';

  @override
  String get guildSettingsDiscoveryStatusApproved => '承認済み';

  @override
  String get guildSettingsDiscoveryStatusRejected => '拒否されました';

  @override
  String get guildSettingsDiscoveryStatusRemoved => '削除済み';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return '理由: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'コミュニティは「探索」に掲載されています。下で掲載内容を編集するか、掲載を取り下げて削除できます。';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      '現在、申請内容を審査中です。引き続き掲載内容を更新したり、申請を取り下げたりすることができます。';

  @override
  String get guildSettingsDiscoveryCategory => 'カテゴリ';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'あなたのコミュニティに最も合うカテゴリを選択してください。カテゴリはいつでも変更できます。';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => '主な使用言語';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'コミュニティで最も話されている言語です。「探索」の検索結果の絞り込みに使用されます。';

  @override
  String get guildSettingsDiscoveryDescriptionField => '説明';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'コミュニティの内容を説明してください';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => '説明は必須です。';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return '説明は$minLength文字以上である必要があります。';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return '説明は$maxLength文字以内で入力してください。';
  }

  @override
  String get guildSettingsDiscoveryTags => 'カスタムタグ';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return '最大$maxTags個のタグで、コミュニティを見つけてもらいやすくなります。タグは「探索」で検索したときに表示されます。';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'タグを追加してEnterを押してください';

  @override
  String get guildSettingsDiscoveryAddTag => '追加';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'タグ「$tag」を削除';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'タグを追加できませんでした';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'タグは2～$maxLength文字の半角英数字で入力してください。';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return '追加できるタグは$maxTags個までです。';
  }

  @override
  String get guildSettingsDiscoveryApply => '適用';

  @override
  String get guildSettingsDiscoverySave => '保存';

  @override
  String get guildSettingsDiscoveryWithdraw => '取り下げ';

  @override
  String get guildSettingsDiscoveryApplicationSent => '「探索」への掲載申請を送信しました';

  @override
  String get guildSettingsDiscoveryListingUpdated => '「探索」の掲載情報を更新しました';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn => '「探索」への掲載申請を取り下げました';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => '申請を取り下げられませんでした';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'しばらくしてからもう一度お試しください。';

  @override
  String get guildSettingsMembersSearchHint => 'ユーザー名またはIDで検索';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count 人のメンバー';
  }

  @override
  String get guildMembersRecentTitle => '最近のメンバー';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '$totalCount人のメンバー中$displayedCount人を表示';
  }

  @override
  String get guildMembersSort => '並べ替え';

  @override
  String get guildSettingsMembersSortNewest => '新しい順';

  @override
  String get guildMembersSortOldest => '古い順';

  @override
  String get guildMembersColumnName => '名前';

  @override
  String get guildMembersColumnMemberSince => '参加日';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productNameへの参加日';
  }

  @override
  String get guildMembersColumnJoinMethod => '参加方法';

  @override
  String get guildMembersColumnRoles => 'ロール';

  @override
  String get guildMembersFilterMemberSince => 'メンバー参加日で絞り込む';

  @override
  String get guildMembersFilterJoinedProduct => 'アカウント作成日で絞り込む';

  @override
  String get guildMembersFilterJoinMethod => '参加方法で絞り込む';

  @override
  String get guildMembersFilterRoles => 'ロールで絞り込む';

  @override
  String get guildMembersFilterAll => 'すべて';

  @override
  String get guildMembersFilterPast1Hour => '過去1時間';

  @override
  String get guildMembersFilterPast24Hours => '過去24時間';

  @override
  String get guildMembersFilterPast7Days => '過去7日間';

  @override
  String get guildMembersFilterPast2Weeks => '過去2週間';

  @override
  String get guildMembersFilterPast3Weeks => '過去3週間';

  @override
  String get guildMembersFilterPast4Weeks => '過去4週間';

  @override
  String get guildMembersFilterPast3Months => '過去3ヶ月';

  @override
  String get guildMembersFilterCustomRange => '期間を指定...';

  @override
  String get guildMembersDateRangeTitle => '期間を指定';

  @override
  String get guildMembersDateAfter => '以降';

  @override
  String get guildMembersDateBefore => '以前';

  @override
  String get guildMembersClearAll => 'すべてクリア';

  @override
  String get guildMembersRowsPerPage => 'ページあたりの行数';

  @override
  String get guildMembersEmptySearch => '検索条件に一致するメンバーはいません。';

  @override
  String get guildMembersLoadError => 'メンバーの読み込み中に問題が発生しました。後でもう一度お試しください。';

  @override
  String get guildMembersIndexing => 'メンバーをインデックス化しています…';

  @override
  String get guildMembersJoinSourceCreator => 'コミュニティ作成者';

  @override
  String get guildMembersJoinSourceInvite => '招待';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return '招待 ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$nameさんが招待しました';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'カスタムURL';

  @override
  String get guildMembersJoinSourceBotInvite => 'ボットの招待';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'プラットフォーム管理者';

  @override
  String get guildMembersJoinSourceDiscovery => '探索';

  @override
  String get guildMembersJoinMethodUnknown => '不明';

  @override
  String get guildMembersCommunityOwner => 'コミュニティのオーナー';

  @override
  String get guildMembersViewAllRoles => 'すべてのロールを表示';

  @override
  String get guildMembersJoinedJustNow => 'たった今';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '1分前',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '1時間前',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'メンバー';

  @override
  String get guildSettingsInvitesTitle => '招待';

  @override
  String get guildSettingsInvitesDescription =>
      'このコミュニティの招待をすべて表示します。新しい招待を作成するには、チャンネルに移動して招待ボタンを使用してください。';

  @override
  String get guildSettingsInvitesEmpty => '招待リンクがありません';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'このコミュニティにはまだ招待リンクがありません。チャンネルに移動して、招待を作成し、メンバーを招待しましょう。';

  @override
  String get guildSettingsInvitesLoadFailedTitle => '招待の読み込みに失敗しました';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      '招待の読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsInvitesTryAgain => '再試行';

  @override
  String get guildSettingsInvitesShowCreatedDate => '有効期限ではなく作成日を表示';

  @override
  String get guildSettingsInvitesPauseInvites => '招待を一時停止';

  @override
  String get guildSettingsInvitesEnableInvites => '招待を有効にする';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle => 'このコミュニティへの招待を一時停止';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'このコミュニティへの招待を有効にする';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      '招待を一時停止しますか？再開するまで、新しいユーザーは招待リンクから参加できなくなります。既存のメンバーには影響しません。';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      '招待を有効にしますか？招待リンクからこのコミュニティに参加できるようになります。';

  @override
  String get guildSettingsInvitesPause => '一時停止';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'このコミュニティへの招待は一時停止されています。';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productNameが潜在的なレイドを検出したため、招待は一時停止されています。現在、新しいユーザーは参加できません。';
  }

  @override
  String get guildSettingsInvitesLabelInviter => '招待者:';

  @override
  String get guildSettingsInvitesLabelChannel => 'チャンネル:';

  @override
  String get guildSettingsInvitesLabelCode => 'コード:';

  @override
  String get guildSettingsInvitesLabelUses => '使用回数:';

  @override
  String get guildSettingsInvitesLabelCreated => '作成日:';

  @override
  String get guildSettingsInvitesLabelExpires => '有効期限:';

  @override
  String get guildSettingsInvitesUnknown => '不明';

  @override
  String get guildSettingsInvitesNoCategory => 'カテゴリなし';

  @override
  String get guildSettingsInvitesExpired => '期限切れ';

  @override
  String get guildSettingsInvitesNever => 'しない';

  @override
  String get guildSettingsInvitesCopyLink => '招待リンクをコピー';

  @override
  String get guildSettingsInvitesRevoke => '招待を取り消し';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => '招待を取り消せませんでした';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'リンクがまだ有効な可能性があります。しばらくしてからもう一度お試しください。';

  @override
  String get guildSettingsBansDescription => 'BANしたユーザーを表示・管理できます。';

  @override
  String get guildSettingsBansSearchHint => 'BANを検索';

  @override
  String get guildSettingsBansEmpty => '禁止されているユーザーはいません。';

  @override
  String get guildSettingsBanExpiresLabel => '有効期限';

  @override
  String get guildSettingsBansNoSearchResults => '検索条件に一致するBANユーザーはいません。';

  @override
  String get guildSettingsBanDetailsTitle => 'BANの詳細';

  @override
  String get guildSettingsBanViewDetails => '詳細を見る';

  @override
  String get guildSettingsBannedOn => 'BAN日';

  @override
  String get guildSettingsBannedBy => 'BAN実行者';

  @override
  String get guildSettingsRevokeBanTitle => 'BAN解除';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return '$displayName の禁止を解除しますか？ コミュニティに再参加できるようになります。';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName の禁止を解除しました';
  }

  @override
  String get guildSettingsCommunitySettings => 'コミュニティ設定';

  @override
  String get guildSettingsDeleteCommunity => 'コミュニティを削除';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'このコミュニティを削除しますか？この操作は元に戻せません。すべてのチャンネル、メッセージ、設定は完全に削除されます。';

  @override
  String get guildSettingsCommunityDeleted => 'コミュニティを削除しました';

  @override
  String get guildSettingsDeleteCommunityFailed => 'このコミュニティを削除できませんでした';

  @override
  String get guildSettingsCategoryExpressions => 'エクスプレッション';

  @override
  String get guildSettingsCategoryCommunity => 'コミュニティ';

  @override
  String get guildSettingsCategoryIntegrations => '連携サービス';

  @override
  String get guildSettingsCategoryPeople => 'ユーザー';

  @override
  String get guildSettingsOverviewBrandingTitle => 'ブランディング';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'アイコン、名前、バナー、招待背景を更新します';

  @override
  String get guildSettingsOverviewBannerUpload => 'バナーをアップロード';

  @override
  String get guildSettingsOverviewIdleTitle => 'アイドル設定';

  @override
  String get guildSettingsOverviewIdleDescription => 'AFKチャンネルとタイムアウトを設定します';

  @override
  String get guildSettingsOverviewSystemTitle => 'システムとウェルカムメッセージ';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'システムメッセージとウェルカムメッセージの送信先を選択します';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'デフォルトの通知';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250人を超えるコミュニティでは、通知設定が「メンションのみ」に強制されます。コミュニティのメンバーが250人を下回ると、元の設定に戻ります。';

  @override
  String get guildSettingsOverviewFlexibleNames => 'テキストチャンネル名を自由に設定';

  @override
  String get guildSettingsOverviewHideOwnerCrown => 'コミュニティオーナーの王冠を非表示';

  @override
  String get guildSettingsOverviewDetachedBanner => 'バナーを分離表示';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'コミュニティヘッダーの下にある専用セクションにバナーを表示します。';

  @override
  String get guildSettingsOverviewUploadIcon => 'アイコンをアップロード';

  @override
  String get guildSettingsOverviewRemoveImage => '削除';

  @override
  String get guildSettingsOverviewSplashTitle => '招待背景';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'チャット埋め込みの背景';

  @override
  String get guildSettingsOverviewUploadBackground => '背景をアップロード';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'コミュニティバナーなし';

  @override
  String get guildSettingsOverviewNoInviteBackground => '招待背景なし';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'プレビュー';

  @override
  String get guildSettingsOverviewInvitePreviewHint => '招待が訪問者にどう見えるかを確認できます。';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'テキストチャンネル名';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'コミュニティオーナーの王冠';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'コミュニティオーナーの横に王冠アイコンが表示されるかどうかを設定します';

  @override
  String get guildSettingsSplashCardAlignment => 'カードの配置';

  @override
  String get guildSettingsSplashAlignmentCenter => '中央揃え';

  @override
  String get guildSettingsSplashAlignmentLeft => '左';

  @override
  String get guildSettingsSplashAlignmentRight => '右';

  @override
  String get guildSettingsSplashAlignmentHint => 'ワイド画面にのみ適用されます。';

  @override
  String get permissionReadMessageHistory => 'メッセージ履歴を読む';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '「$permission」権限を持たないユーザーが見れるものを変更';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return '「$permission」権限を持たないメンバーのために、メッセージ履歴のしきい値の日付を設定するには、専用のモーダルを使用します。';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen => 'メッセージ履歴のしきい値を開く';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'メッセージ履歴のしきい値';

  @override
  String get guildSettingsMessageHistoryThresholdEnable => 'メッセージ履歴のしきい値を有効にする';

  @override
  String get guildSettingsMessageHistoryThresholdDate => '基準日';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'メッセージ履歴を読む権限を持たないメンバーは、この日付以降に送信されたメッセージを表示できます。';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'メッセージ履歴のしきい値を更新しました';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'テキストチャンネル名に大文字とスペースの使用を許可します。オフにすると、名前に小文字、ハイフン、アンダースコアのみが使用されます。';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'すべての画面でコミュニティオーナーの横にある王冠アイコンを非表示にします。';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'アニメーションアイコンには、アニメーションアイコンのコミュニティ機能が必要です。';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'アニメーションバナーには、アニメーションバナーのコミュニティ機能が必要です。';

  @override
  String get guildSettingsAfkChannel => 'AFK / アイドル状態のチャンネル';

  @override
  String get guildSettingsAfkChannelHint => 'AFK中のメンバーをこのチャンネルに移動します。';

  @override
  String get guildSettingsNoAfkChannel => 'AFKチャンネルなし';

  @override
  String get guildSettingsAfkTimeout => 'AFKタイムアウト';

  @override
  String get guildSettingsAfkTimeout1Min => '1分';

  @override
  String get guildSettingsAfkTimeout5Min => '5分';

  @override
  String get guildSettingsAfkTimeout15Min => '15分';

  @override
  String get guildSettingsAfkTimeout30Min => '30分';

  @override
  String get guildSettingsAfkTimeout1Hour => '1時間';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get guildSettingsSystemChannel => '送信先チャンネル';

  @override
  String get guildSettingsSystemChannelHint => 'ようこそメッセージとシステムメッセージがここに表示されます。';

  @override
  String get guildSettingsNoSystemChannel => 'システムチャンネルがありません';

  @override
  String get guildSettingsHideJoinMessages => '参加メッセージを非表示';

  @override
  String get guildSettingsHideJoinMessagesHint => '参加メッセージを対象チャンネルで非表示にします。';

  @override
  String get guildSettingsDefaultNotifications => 'デフォルトの通知設定';

  @override
  String get guildSettingsNotificationsAll => 'すべてのメッセージ';

  @override
  String get guildSettingsNotificationsAllDescription => 'すべてのメッセージで通知する';

  @override
  String get guildSettingsNotificationsMentions => 'メンションのみ';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'メンションがあった場合のみ通知する';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG、PNG、WebP、AVIF。最大10MB。最小: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG、PNG、WebP、AVIF。最大10MB。最小: 960×540px (16:9)。チャットの招待リンクに表示されます。';

  @override
  String get guildSettingsModerationContentFilterTitle => 'コンテンツフィルター';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      '成人向けコンテンツとして指定されていないチャンネルで、不適切なコンテンツのメッセージを自動的に検出します。';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      '「探索」に掲載されているコミュニティは、すべてのメンバーのメッセージをスキャンする必要があります。コミュニティが「探索」に掲載されている間は、この設定を変更できません。';

  @override
  String get guildSettingsContentFilterOff => 'オフ';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'コミュニティに自主的なモデレーションを許可する';

  @override
  String get guildSettingsContentFilterNoRole => 'ロールがないメンバーをフィルター';

  @override
  String get guildSettingsContentFilterNoRoleDescription => 'ほとんどのコミュニティにおすすめ';

  @override
  String get guildSettingsContentFilterAll => '全員をフィルター';

  @override
  String get guildSettingsContentFilterAllDescription => 'ファミリー向けスペースを最大限保護';

  @override
  String get guildSettingsContentWarningToggle => 'コンテンツ警告を表示';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'どのチャンネルに入る前にも同意プロンプトを表示します。';

  @override
  String get guildSettingsContentWarningText => 'カスタム警告文';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'センシティブなコンテンツが含まれています。';

  @override
  String get guildSettingsModeration2faTitle => '2段階認証の必須化';

  @override
  String get guildSettingsModeration2faDescription =>
      'モデレーターが禁止、キック、タイムアウト、またはメッセージを削除する前に、2段階認証を要求します。';

  @override
  String get guildSettingsModeration2faSwitchLabel => 'モデレーション操作に2段階認証を必須にする';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'この設定を変更するには、アカウントで2段階認証を有効にしてください';

  @override
  String get guildSettingsEmojiSearchHint => '絵文字を検索';

  @override
  String get guildSettingsEmojiUploadTitle => '絵文字をアップロード';

  @override
  String get guildSettingsEmojiSlotsTitle => '絵文字スロット';

  @override
  String get guildSettingsEmojiDropZone => '絵文字ファイルをここにドラッグ＆ドロップ';

  @override
  String get guildSettingsEmojiLoadFailed => '絵文字の読み込みに失敗しました。後でもう一度お試しください。';

  @override
  String get guildSettingsEmojiSearchEmpty => '検索条件に一致する絵文字は見つかりませんでした。';

  @override
  String get guildSettingsEmojiSlotsFull =>
      '絵文字の上限に達しました。既存の絵文字をいくつか削除して空きを作ってください。';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return '絵文字の名前は2文字以上で、文字、数字、アンダースコアを使用できます。絵文字のサイズは$maxSize未満である必要があります。静止画像は自動的に128x128ピクセルにリサイズされ、圧縮されます。アニメーション絵文字とSVGは、あらかじめ制限内のサイズである必要があります。';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => '一部の絵文字を追加できませんでした';

  @override
  String get guildSettingsEmojiRenameTitle => '絵文字の名前を変更';

  @override
  String get guildSettingsEmojiRenameHint => '2～32文字（半角英数字、アンダースコア）.';

  @override
  String get guildSettingsEmojiColumnName => '名前';

  @override
  String get guildSettingsEmojiColumnUploader => 'アップロード者';

  @override
  String get guildSettingsEmojiDeleteTitle => '絵文字を削除';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return '「$name」を削除しますか？元に戻すことはできません。';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => 'この絵文字をストレージとCDNから完全に削除';

  @override
  String get guildSettingsEmojiNameTooShort => '絵文字の名前は2文字以上である必要があります';

  @override
  String get guildSettingsEmojiNameTooLong => '絵文字の名前は32文字以内である必要があります';

  @override
  String get guildSettingsEmojiInvalidNameTitle => '無効な絵文字名';

  @override
  String get guildSettingsEmojiRenameFailedTitle => 'この絵文字の名前を変更できませんでした';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'この絵文字を削除できませんでした';

  @override
  String get guildSettingsCloneEmojiTitle => '他のユーザーによる絵文字のクローン作成を許可する';

  @override
  String get guildSettingsCloneEmojiDescription =>
      '有効にすると、他のコミュニティのメンバーがアプリ内のワンクリック「クローン」ショートカットを使って、あなたのカスタム絵文字を利用できるようになります。これは、メンバーが画像を保存して自分でアップロードするのを防ぐものではありません。';

  @override
  String get guildSettingsCloneStickerTitle => '他のユーザーによるスタンプのクローン作成を許可する';

  @override
  String get guildSettingsCloneStickerDescription =>
      '有効にすると、他のコミュニティのメンバーがアプリ内のワンクリック「クローン」ショートカットを使って、あなたのカスタムスタンプを利用できるようになります。ただし、これによりメンバーが画像を保存して自分でアップロードすることを防ぐことはできません。';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return '「$permission」権限を持つメンバーのみがこれを変更できます。';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => '絵文字の複製設定を更新できませんでした';

  @override
  String get guildSettingsCloneStickerUpdateFailed => 'スタンプの複製設定を更新できませんでした';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return '静止絵文字 ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'アニメーション絵文字 ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'スタンプを検索';

  @override
  String get guildSettingsStickerSlotsTitle => 'スタンプスロット';

  @override
  String get guildSettingsStickerUploadTitle => 'スタンプをアップロード';

  @override
  String get guildSettingsStickerDropZone =>
      'ここにスタンプファイルをドラッグ＆ドロップしてください（一度に1つ）';

  @override
  String get guildSettingsStickerDensity => 'スタンプの表示密度';

  @override
  String get guildSettingsStickerDensityCozy => 'ゆったり';

  @override
  String get guildSettingsStickerDensityCompact => 'コンパクト';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'スタンプの読み込みに失敗しました';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'スタンプの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsStickersSearchEmpty => '検索条件に一致するスタンプは見つかりませんでした。';

  @override
  String get guildSettingsStickerSlotsFull =>
      'スタンプの上限に達しました。既存のスタンプをいくつか削除して空きを作ってください。';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'スタンプは320x320ピクセルで保存され、$maxSize未満である必要があります。静止画像は自動的にリサイズおよび圧縮されます。アニメーションスタンプとSVGは、あらかじめ制限内に収まっている必要があります。';
  }

  @override
  String get guildSettingsStickerAddTitle => 'スタンプを追加';

  @override
  String get guildSettingsStickerEditTitle => 'スタンプを編集';

  @override
  String get guildSettingsStickerNameLabel => '名前';

  @override
  String get guildSettingsStickerNameHint => '私の素敵なスタンプ';

  @override
  String get guildSettingsStickerDescriptionLabel => '説明';

  @override
  String get guildSettingsStickerDescriptionHint => 'スタンプの説明';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'タグ ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'タグを追加';

  @override
  String get guildSettingsStickerTagAdd => '追加';

  @override
  String get guildSettingsStickerNameRequired => '名前は必須です';

  @override
  String get guildSettingsStickerNameTooShort => '名前は2文字以上で入力してください';

  @override
  String get guildSettingsStickerNameTooLong => '名前は30文字以内で入力してください';

  @override
  String get guildSettingsStickerDescriptionTooLong => '説明は500文字以内で入力してください';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'スタンプを作成できませんでした';

  @override
  String get guildSettingsStickerDeleteTitle => 'スタンプを削除';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '「$name」を削除しますか？元に戻すことはできません。';
  }

  @override
  String get guildSettingsStickerPurgeLabel => 'このスタンプをストレージとCDNから完全に削除';

  @override
  String get guildSettingsStickerDeleteFailedTitle => 'このスタンプを削除できませんでした';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Webhookを作成するには、$channelSettingsPathを開いてください。既存のすべてのWebhookは、ここで編集および整理できます。';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'BANしたユーザー';

  @override
  String get guildSettingsInvitesTableInviter => '招待者';

  @override
  String get guildSettingsInvitesTableChannel => 'チャンネル';

  @override
  String get guildSettingsInvitesTableCode => 'コード';

  @override
  String get guildSettingsInvitesTableUses => '使用回数';

  @override
  String get guildSettingsInvitesTableCreated => '作成日';

  @override
  String get guildSettingsInvitesTableExpires => '有効期限';

  @override
  String get guildSettingsAuditLogFilterUser => 'ユーザーで絞り込む';

  @override
  String get guildSettingsAuditLogFilterAction => 'アクションで絞り込む';

  @override
  String get createDm => 'DMを作成';

  @override
  String get createGroupDm => 'グループDMを作成';

  @override
  String get createDmNewMessage => '新着メッセージ';

  @override
  String get createDmSelectFriends => '友達を選択';

  @override
  String get createDmChooseFriendsSubtitle => 'メッセージを送る友達を選択してください。';

  @override
  String get createDmSearchFriends => '友達を検索';

  @override
  String get createDmNoFriendsFound => '友達が見つかりませんでした';

  @override
  String get createDmNoFriendsYet => 'まだ友達がいません';

  @override
  String get createDmClaimToStartDms => 'DMを開始するにはアカウントを登録してください。';

  @override
  String get createDmVerifyToStartDms => 'DMを開始するにはメールアドレスを確認してください。';

  @override
  String get createDmVerifyYourEmail => 'メールアドレスを確認';

  @override
  String get createDmNewGroup => '新しいグループ';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userNameとの新しいグループを作成';
  }

  @override
  String get createDmConfirmNewGroup => '新しいグループの確認';

  @override
  String get createDmCreateNewGroup => '新しいグループを作成';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayNameを削除';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'これらのユーザーを含むグループがすでに存在します。新しいグループを作成してもよろしいですか？もちろん、それでも問題ありません！';

  @override
  String get createDmNoActivityYet => 'まだアクティビティがありません';

  @override
  String get createDmSomeUsersCantBeAdded => '追加できないユーザーがいます';

  @override
  String get createDmCreateWithoutThem => 'このまま作成';

  @override
  String get createDmUnaddableIntro => '以下のメンバーはこのグループDMに追加できません:';

  @override
  String createDmUnaddableProceed(int count) {
    return '残りの$count人の受信者でグループDMを作成し、他はスキップしますか？';
  }

  @override
  String get createDmUnaddableNoneRemaining => 'グループDMを作成できる相手が残っていません。';

  @override
  String get createDmUnaddableUserNotFound => 'ユーザーが見つかりません';

  @override
  String get createDmUnaddableBlocked => 'このユーザーにはメッセージを送信できません';

  @override
  String get createDmUnaddableNotFriends => '友達リストにいません';

  @override
  String get createDmUnaddableGroupDisabled => 'グループDMへの追加を許可していません';

  @override
  String get dmListMessagesTitle => 'メッセージ';

  @override
  String get dmListDirectMessagesTitle => 'ダイレクトメッセージ';

  @override
  String get dmListFriendsButton => '友達';

  @override
  String get keybindsSearchShortcuts => 'ショートカットを検索';

  @override
  String get keybindSectionDefaults => 'デフォルト';

  @override
  String get keybindSectionMessages => 'メッセージ';

  @override
  String get keybindSectionNavigation => 'ナビゲーション';

  @override
  String get keybindSectionDragAndDrop => 'ドラッグ＆ドロップ';

  @override
  String get keybindSectionChat => 'チャット';

  @override
  String get keybindSectionVoiceAndVideo => '音声とビデオ';

  @override
  String get keybindSectionMisc => 'その他';

  @override
  String get keybindActionShowShortcutsList => 'キーボードショートカット一覧を表示';

  @override
  String get keybindActionCopyText => 'テキストをコピー';

  @override
  String get keybindActionMarkUnread => '未読にする';

  @override
  String get keybindActionFocusTextarea => 'テキスト入力欄にフォーカス';

  @override
  String get keybindActionSwitchCommunities => 'コミュニティを切り替える';

  @override
  String get keybindActionSwitchChannels => 'チャンネルを切り替える';

  @override
  String get keybindActionHistoryBack => '閲覧したチャンネル履歴を戻る';

  @override
  String get keybindActionHistoryForward => '閲覧したチャンネル履歴を進む';

  @override
  String get keybindActionJumpUnreadChannels => '未読チャンネル間を移動';

  @override
  String get keybindActionJumpMentionChannels => 'メンションがある未読チャンネル間を移動';

  @override
  String get keybindActionJumpCurrentCall => '通話に移動';

  @override
  String get keybindActionToggleLastGuildDms => '前回のコミュニティとDMを切り替え';

  @override
  String get keybindActionPreviousCommunityOrDms => '前のコミュニティまたはDMに切り替える';

  @override
  String get keybindActionNextCommunityOrDms => '次のコミュニティまたはDMに切り替える';

  @override
  String get keybindActionGoToDms => 'ダイレクトメッセージに移動';

  @override
  String get keybindActionGoToFirstCommunity => '1番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSecondCommunity => '2番目のコミュニティへ移動';

  @override
  String get keybindActionGoToThirdCommunity => '3番目のコミュニティへ移動';

  @override
  String get keybindActionGoToFourthCommunity => '4番目のコミュニティへ移動';

  @override
  String get keybindActionGoToFifthCommunity => '5番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSixthCommunity => '6番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSeventhCommunity => '7番目のコミュニティへ移動';

  @override
  String get keybindActionGoToEighthCommunity => '8番目のコミュニティへ移動';

  @override
  String get keybindActionToggleQuickSwitcher => 'クイックスイッチャーを切り替え';

  @override
  String get keybindActionCreateOrJoinCommunity => 'コミュニティの作成または参加';

  @override
  String get keybindActionStartDragAndDrop => 'ドラッグ＆ドロップを開始';

  @override
  String get keybindActionMove => '移動';

  @override
  String get keybindActionDropItem => 'アイテムをドロップ';

  @override
  String get keybindActionCancel => 'キャンセル';

  @override
  String get keybindActionMarkCommunityRead => 'コミュニティを既読にする';

  @override
  String get keybindActionMarkChannelRead => 'チャンネルを既読にする';

  @override
  String get keybindActionStartGroupDm => 'グループDMを開始';

  @override
  String get keybindActionTogglePinnedMessages => 'ピン留めメッセージを切り替え';

  @override
  String get keybindActionToggleInbox => '受信箱の表示を切り替え';

  @override
  String get keybindActionMarkTopInboxRead => '受信箱の一番上のチャンネルを既読にする';

  @override
  String get keybindActionMarkAllInboxRead => '受信箱のすべてのチャンネルを既読にする';

  @override
  String get keybindActionToggleMemberList => 'メンバーリストまたはボイスチャットを切り替え';

  @override
  String get keybindActionToggleEmojiPicker => '絵文字ピッカーを切り替え';

  @override
  String get keybindActionToggleGifPicker => 'GIFピッカーを切り替え';

  @override
  String get keybindActionToggleStickerPicker => 'スタンプピッカーを切り替え';

  @override
  String get keybindActionScrollChatUp => 'チャットを上にスクロール';

  @override
  String get keybindActionScrollChatDown => 'チャットを下にスクロール';

  @override
  String get keybindActionJumpOldestUnread => '最も古い未読メッセージに移動';

  @override
  String get keybindActionFocusComposer => 'テキスト入力欄にフォーカスする';

  @override
  String get keybindActionUploadFile => 'ファイルをアップロード';

  @override
  String get keybindActionCopyChannelLink => 'チャンネルリンクをコピー';

  @override
  String get keybindActionSendVoiceMessage => 'ボイスメッセージを送信';

  @override
  String get keybindActionAnswerCall => '着信に応答';

  @override
  String get keybindActionDeclineCall => '着信を拒否';

  @override
  String get keybindActionStartDmCall => 'DMやグループで通話を開始';

  @override
  String get keybindActionToggleSoundboard => 'サウンドボードを切り替え';

  @override
  String get keybindActionToggleCompactCallView => 'コンパクトな通話表示を展開または折りたたむ';

  @override
  String get keybindActionPushToTalkPriority => 'プッシュトゥトーク（優先）';

  @override
  String get keybindActionVoiceActivityPriority => '音声検出の優先';

  @override
  String get keybindActionOpenHelp => 'ヘルプを開く';

  @override
  String get keybindActionSearchMessages => 'メッセージを検索';

  @override
  String get keybindActionOpenContextMenu => 'コンテキストメニューを開く';

  @override
  String get keybindActionOpenSettings => '設定を開く';

  @override
  String get keybindActionOpenThemeStudio => 'テーマスタジオのポップアウトを開く';

  @override
  String get keybindActionZoomIn => '拡大';

  @override
  String get keybindActionZoomOut => '縮小';

  @override
  String get keybindActionZoomReset => 'ズームをリセット';

  @override
  String get clipboardPasteFailed =>
      '貼り付けられませんでした。クリップボードが空か、このアプリでの貼り付けがブロックされています。';

  @override
  String get homeQuickActionDms => 'ダイレクトメッセージ';

  @override
  String get assistantNeedsLogin => 'まずFluxerを開いてサインインしてください。';

  @override
  String get assistantNotInVoice => '通話に参加していません。';

  @override
  String get assistantNotFound => 'Fluxerでそれを見つけられませんでした。';

  @override
  String get assistantDmsDisabled => 'このインスタンスではダイレクトメッセージが無効になっています。';

  @override
  String get assistantFailed => 'Fluxerがその操作を完了できませんでした。';

  @override
  String get assistantOkMuted => 'マイクをミュートしました。';

  @override
  String get assistantOkUnmuted => 'マイクのミュートを解除しました。';

  @override
  String get assistantOkLeftVoice => 'ボイスチャンネルを退出しました。';

  @override
  String get assistantOkJoinedVoice => 'ボイスチャンネルに参加しています。';

  @override
  String get assistantOkStartedCall => '通話を開始します。';

  @override
  String assistantOkStatusSet(String status) {
    return 'ステータスを$statusに設定しました。';
  }

  @override
  String get assistantOkOpened => 'Fluxerを開いています。';

  @override
  String get assistantOkMessageSent => 'メッセージを送信しました。';

  @override
  String get assistantOkCustomStatusSet => 'カスタムステータスを更新しました。';

  @override
  String get assistantOkCustomStatusCleared => 'カスタムステータスをクリアしました。';

  @override
  String get guildNavbarAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      '他のコミュニティが自分のチャンネルでフォローできる更新を投稿します';

  @override
  String get channelDetailsAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get channelSettingsAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      '他のコミュニティがこのチャンネルをフォローし、あなたが公開したメッセージのコピーを受け取れるようにします。';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle => 'お知らせチャンネルを停止しますか？';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のチャンネルがこのチャンネルをフォローしています。テキストチャンネルに変換すると、それらのフォローは解除されます。',
      one: '1つのチャンネルがこのチャンネルをフォローしています。テキストチャンネルに変換すると、そのフォローは解除されます。',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'このチャンネルをテキストチャンネルに変換すると、フォローしているすべてのチャンネルのフォローが解除されます。';

  @override
  String get channelSettingsConvertChannel => '変換';

  @override
  String get channelSettingsConvertFailed => 'このチャンネルを変換できませんでした';

  @override
  String get channelSettingsChannelHasFollowers =>
      'このチャンネルはまだ他のチャンネルにフォローされています。変換する前にそれらのフォローを解除してください。';

  @override
  String get channelMenuFollow => 'チャンネルをフォロー';

  @override
  String get channelFollowTitle => 'このチャンネルをフォローする';

  @override
  String get channelFollowBody =>
      '公開されたメッセージの送信先を選択してください。コミュニティ設定 → ウェブフックでいつでもフォローをやめることができます。';

  @override
  String get channelFollowCommunity => 'コミュニティ';

  @override
  String get channelFollowChannel => 'チャンネル';

  @override
  String get channelFollowAgeWarning =>
      'このチャンネルは年齢制限付きです。年齢制限付きチャンネルにのみアップデートを送信できます。';

  @override
  String get channelFollowContentWarning =>
      'このチャンネルにはコンテンツ警告があります。コンテンツ警告または年齢制限のあるチャンネルにのみ、アップデートを送信できます。';

  @override
  String get channelFollowHiddenHint => 'ウェブフックを管理できないコミュニティとチャンネルは非表示になります。';

  @override
  String get channelFollowEmpty =>
      'いずれのコミュニティでもウェブフックを管理できません。管理者にこのチャンネルをフォローするよう依頼してください。';

  @override
  String get channelFollowSubmit => 'フォロー';

  @override
  String get channelFollowFailed => 'このチャンネルをフォローできませんでした。';

  @override
  String get channelFollowSuccessTitle => '更新情報が届いています！';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceNameで公開されたメッセージは#$targetNameに表示されます。';
  }

  @override
  String get channelFollowSuccessDismiss => '了解しました！';

  @override
  String get channelFollowBarrier =>
      'このチャンネルをフォローすると、選択したチャンネルでこれらのお知らせを受け取れます。';

  @override
  String get channelHeaderFollow => 'チャンネルをフォロー';

  @override
  String get chatMessagePublish => '公開';

  @override
  String get chatMessagePublished => '公開済み';

  @override
  String get chatMessagePublishConfirmTitle => 'メッセージを公開しますか？';

  @override
  String get chatMessagePublishConfirmBody =>
      'これは、このチャンネルをフォローしているすべてのチャンネルにコピーを送信します。';

  @override
  String get chatMessagePublishedToast => 'メッセージを公開しました';

  @override
  String get chatMessageAlreadyPublished => 'このメッセージはすでに公開されています。';

  @override
  String get chatMessagePublishFailedTitle => 'このメッセージを公開できませんでした';

  @override
  String get chatMessagePublishFailedBody => '問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessagePublishLimitTitle => 'ペースが速すぎます';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration後に再度公開できます。';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      '投稿頻度が速すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageDeletePublished =>
      'このチャンネルをフォローしているチャンネルに送信されたコピーも削除されます。';

  @override
  String get chatMessageEditPublishedTitle => '投稿メッセージを編集しますか？';

  @override
  String get chatMessageEditPublishedBody =>
      'このチャンネルをフォローしているチャンネルに送信されたコピーも更新されます。';

  @override
  String get chatMessageEditPublishedSave => '保存';

  @override
  String get chatMessageEditLimitTitle => 'ペースが速すぎます';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'この公開済みメッセージは、$duration後に再度編集できます。';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      '公開済みのメッセージを編集する頻度が高すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageOriginalDeleted => '[元のメッセージは削除されました]';

  @override
  String get userTagCommunity => 'コミュニティ';

  @override
  String systemFollowAdd(String username, String source) {
    return '$usernameがこのチャンネルで$sourceをフォローするよう設定しました。そちらで公開されたメッセージがここに表示されます。';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$usernameがこのチャンネルで$sourceをフォローするよう設定しました。';
  }

  @override
  String get publishNudgeNotSent => 'まだフォロワーに送信されていません。';

  @override
  String get publishNudgeHideForever => '今後表示しない';

  @override
  String get publishNudgeDismiss => '閉じる';

  @override
  String get channelSettingsFollowedChannels => 'フォロー中のチャンネル';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'このチャンネルがフォローしているお知らせチャンネルです。コピーの受信を停止するには、フォローをやめてください。';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'このコミュニティのチャンネルがフォローしているお知らせチャンネル。';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return '$guildNameの#$channelNameから';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'ソースチャンネルが利用できなくなったため、更新は一時停止されています。';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$nameのフォローをやめますか？';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'このチャンネルは、そのお知らせチャンネルからのコピーを受信しなくなります。';

  @override
  String get channelSettingsUnfollow => 'フォローをやめる';

  @override
  String get crosspostCommunityTitle => 'コミュニティ';

  @override
  String get crosspostGoToCommunity => 'コミュニティへ';

  @override
  String get crosspostJoinCommunity => 'コミュニティに参加';

  @override
  String get crosspostSourceFailed => 'コミュニティを読み込めませんでした。しばらくしてからもう一度お試しください。';

  @override
  String crosspostMembers(int count) {
    return '$count人のメンバー';
  }

  @override
  String crosspostOnline(int count) {
    return '$count人がオンライン';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '1分',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒',
      one: '1秒',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'サポートされていないチャンネルタイプ';

  @override
  String get channelUnsupportedBody => 'このバージョンのアプリは、このチャンネルタイプに対応していません。';

  @override
  String get channelDetailsUnsupportedChannel => 'サポートされていないチャンネル';

  @override
  String get forumChannelTypeForum => 'フォーラム';

  @override
  String get forumChannelTypeForumDescription => 'トピックとタグで整理された投稿';

  @override
  String get forumChannelTypeMedia => 'メディア';

  @override
  String get forumChannelTypeMediaDescription => '画像や動画を中心とした投稿';

  @override
  String get forumNewPost => '新しい投稿';

  @override
  String get forumNewMediaPost => '新しいメディア投稿';

  @override
  String get forumSearchPosts => '投稿を検索';

  @override
  String get forumViewOptions => '並べ替えと表示';

  @override
  String get forumSearchIndexing =>
      'このコミュニティの検索はまだ準備中です。準備が完了すると、ここに投稿が表示されます。';

  @override
  String get forumNoPosts => 'まだ投稿がありません';

  @override
  String get forumNoPostsHint => 'ここに最初に投稿しましょう。';

  @override
  String get forumNoSearchResults => '投稿が見つかりませんでした';

  @override
  String get forumNoSearchResultsHint => '別の言葉を試すか、タグフィルターをクリアしてください。';

  @override
  String get forumCreateFirstPost => '最初の投稿を作成';

  @override
  String get forumOlderPosts => '過去の投稿';

  @override
  String get forumPostsLoadFailed => '投稿を読み込めませんでした。';

  @override
  String get forumRetry => '再試行';

  @override
  String get forumPostPinned => 'ピン留め';

  @override
  String get forumPostLocked => 'ロック中';

  @override
  String get forumPostArchived => 'アーカイブ済み';

  @override
  String get forumPostNewBadge => '新着';

  @override
  String get forumPostStarterDeleted => '元のメッセージは削除されました。';

  @override
  String get forumPostBlockedAuthor => 'ブロックしたユーザーの投稿';

  @override
  String get threadBlockedAuthor => 'ブロックしたユーザーのスレッド';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author：$content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の新着メッセージ',
      one: '$count 件の新着メッセージ',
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
  String get forumPostReact => 'デフォルトのリアクションを追加';

  @override
  String get forumOpenPost => '投稿を開く';

  @override
  String get forumEditTags => 'タグを編集';

  @override
  String get forumSaveTags => 'タグを保存';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'タグは$count個まで選択できます。',
      one: 'タグは1個まで選択できます。',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => '投稿をピン留め';

  @override
  String get forumUnpinPost => '投稿のピン留めを解除';

  @override
  String get forumMarkPostRead => '既読にする';

  @override
  String get forumReportPost => '投稿を報告';

  @override
  String get forumCopyPostLink => 'リンクをコピー';

  @override
  String get forumPostGuidelines => '投稿ガイドライン';

  @override
  String get forumGuidelinesPlaceholder => 'ここに何をどのように投稿すればよいかを説明しましょう。';

  @override
  String get forumPostTitle => 'タイトル';

  @override
  String get forumPostMessage => 'メッセージ';

  @override
  String get forumPostMessagePlaceholder => '投稿の最初のメッセージを入力';

  @override
  String get forumPostMediaPlaceholder => 'キャプションを追加';

  @override
  String get forumPostTags => 'タグ';

  @override
  String get forumPostTagsRequired => 'タグ（必須）';

  @override
  String get forumPostAddMedia => 'メディアを追加';

  @override
  String get forumPostAddFile => 'ファイルを追加';

  @override
  String get forumPostRemoveAttachment => '添付ファイルを削除';

  @override
  String get forumPostSubmit => '投稿';

  @override
  String get forumPostTitleRequired => '投稿にタイトルを付けてください。';

  @override
  String get forumPostMediaRequired => 'ここに投稿するには、画像または動画を1つ以上追加してください。';

  @override
  String get forumPostContentRequired => 'メッセージを入力するか、ファイルを追加してください。';

  @override
  String get forumSortLatestActivity => '最近のアクティビティ';

  @override
  String get forumSortCreationTime => '投稿日時';

  @override
  String get forumLayoutList => 'リスト表示';

  @override
  String get forumLayoutGallery => 'ギャラリー表示';

  @override
  String get forumNewPostsUnread => '新しい投稿を未読として表示';

  @override
  String get forumNewPostsUnreadDescription => '誰かが投稿を作成したときに、このチャンネルを未読にします。';

  @override
  String get forumPostSlowmode => '投稿のスローモード';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return '投稿を作成する間隔を空ける必要があります。「$bypassSlowmodePermissionLabel」権限があれば対象外になります。';
  }

  @override
  String get forumMessageSlowmode => '投稿内メッセージのスローモード';

  @override
  String get forumMessageSlowmodeDescription => '新しい投稿内のメッセージに適用されるスローモードです。';

  @override
  String get forumDefaultAutoArchive => '非アクティブ時に非表示';

  @override
  String get forumDefaultAutoArchiveDescription =>
      '新しい投稿は、この期間アクティビティがないとアーカイブされます。';

  @override
  String get forumDefaultReaction => 'デフォルトのリアクション';

  @override
  String get forumSetDefaultReaction => '絵文字を選択';

  @override
  String get forumChangeDefaultReaction => '変更';

  @override
  String get forumRemoveDefaultReaction => '削除';

  @override
  String get forumDefaultSortOrder => 'デフォルトの並べ替え順';

  @override
  String get forumDefaultLayout => 'デフォルトのレイアウト';

  @override
  String get forumTagMatchSetting => 'タグフィルター';

  @override
  String get forumTagMatchSome => '選択したタグのいずれかに一致';

  @override
  String get forumTagMatchAll => '選択したタグのすべてに一致';

  @override
  String get forumRequireTag => 'タグを必須にする';

  @override
  String get forumRequireTagDescription => '投稿を作成するときに、タグを1つ以上選択する必要があります。';

  @override
  String get forumHideMediaDownloads => 'メディアのダウンロードオプションを非表示にする';

  @override
  String get forumHideMediaDownloadsDescription =>
      '投稿内の画像と動画で、ダウンロード、ブラウザで開く、リンクをコピーを非表示にします。';

  @override
  String forumTagsTitle(int count, int max) {
    return 'タグ（$count/$max）';
  }

  @override
  String get forumTagsDescription =>
      'タグを使うと投稿を見つけたり絞り込んだりしやすくなります。管理タグを付けられるのはモデレーターのみです。';

  @override
  String get forumCreateTag => 'タグを作成';

  @override
  String get forumEditTag => 'タグを編集';

  @override
  String get forumSaveTag => 'タグを保存';

  @override
  String get forumDeleteTag => 'タグを削除';

  @override
  String get forumTagName => 'タグ名';

  @override
  String get forumTagEmoji => '絵文字';

  @override
  String get forumTagRemoveEmoji => '絵文字を削除';

  @override
  String get forumTagModerated => 'モデレーターのみ付与可能';

  @override
  String get forumTagModeratedDescription =>
      'スレッドを管理できるメンバーのみがこのタグを付けたり外したりできます。';

  @override
  String get forumTagModeratedBadge => '管理タグ';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒後に再び投稿できます。',
      one: '1秒後に再び投稿できます。',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2Pモードで開始しますか？';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return '音声と映像が参加者間で直接やり取りされるため、遅延が少なくなります。他の参加者からあなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない人は、誰かが通常の通話に切り替えるまで参加できません。';
  }

  @override
  String get voiceP2pStartConfirm => 'P2Pモードで開始';

  @override
  String get voiceP2pStartStandard => '通常の通話を開始';

  @override
  String get voiceP2pJoinTitle => 'P2P通話に参加しますか？';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'この通話では参加者同士が直接接続します。他の参加者からあなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない場合は、誰かが通常の通話に切り替えるまで参加できません。';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'このチャンネルではP2P通話のみ利用できます。参加者同士が直接接続し、あなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない場合は参加できません。';
  }

  @override
  String get voiceP2pJoinConfirm => '参加';

  @override
  String get voiceP2pAlwaysAgreeLabel => '今後は確認せず、常に同意する';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P通話への参加に常に同意する';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      '確認なしでP2P通話に参加します。他の参加者からあなたのIPアドレスが見えます。';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription => '直接接続。メディアは参加者間で暗号化されます。';

  @override
  String get voiceP2pSwitchToStandard => '通常の通話に切り替える';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      '通話の参加者全員が、サーバー経由の通常の通話に移動します。';

  @override
  String get voiceP2pPeerFailedDescription =>
      '直接接続できませんでした。通話から退出するか、全員を通常の通話に切り替えてください。';

  @override
  String get voiceP2pUnavailableError => '現在、P2P通話は利用できません。';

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
  String get voiceP2pConsentRequiredError => 'この通話はP2Pのため、参加するにはあなたの同意が必要です。';

  @override
  String get voiceChannelFullError => 'この通話は満員です。';

  @override
  String get voiceP2pScreenShareUnavailable => 'P2P通話では、このデバイスから画面共有できません。';

  @override
  String get channelMenuJoinP2p => 'P2P通話を開始';

  @override
  String get channelSettingsRtcP2pLabel => 'P2P通話のみ';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return '参加者同士が直接接続し、お互いのIPアドレスが見えます。参加する前に全員の同意が必要です。参加できるのは最大$maxParticipants人です。';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name に直接接続できません';
  }

  @override
  String get favoritesRenameCategory => 'カテゴリ名を変更';

  @override
  String get friendAcceptFailedTitle => '友達リクエストを承認できませんでした';

  @override
  String get friendAcceptUnavailable =>
      'この友達リクエストは利用できなくなりました。画面を更新してもう一度お試しください。';

  @override
  String get friendAcceptClaimToAccept => '友達リクエストを承認するには、アカウント登録を完了してください。';

  @override
  String get friendAcceptFailedMessage => '友達リクエストを承認できませんでした。もう一度お試しください。';

  @override
  String get friendCancelFailedTitle => '友達リクエストをキャンセルできませんでした';

  @override
  String get friendIgnoreFailedTitle => '友達リクエストを無視できませんでした';

  @override
  String get friendIgnoreFailedMessage => '友達リクエストを無視できませんでした。もう一度お試しください。';

  @override
  String get friendRemoveFailedTitle => '友達を削除できませんでした';

  @override
  String get friendRemoveFailedMessage => '友達を削除できませんでした。もう一度お試しください。';

  @override
  String get userBlockFailedTitle => 'ユーザーをブロックできませんでした';

  @override
  String get userBlockSystemAccount => 'このアカウントをブロックすることはできません。';

  @override
  String get userBlockFailedMessage => 'このユーザーをブロックできませんでした。もう一度お試しください。';

  @override
  String get userUnblockFailedTitle => 'ユーザーのブロックを解除できませんでした';

  @override
  String get userUnblockFailedMessage => 'このユーザーのブロックを解除できませんでした。もう一度お試しください。';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userNameへの友達リクエストをキャンセルしますか？';
  }

  @override
  String get errorSomethingWentWrongTitle => '問題が発生しました';

  @override
  String get errorUnexpectedTryAgain => '予期せぬエラーが発生しました。もう一度お試しください。';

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
  String get errorMessagingPausedTitle => 'メッセージ機能は一時停止中です';

  @override
  String get errorMessagingPausedMessage =>
      'アカウントのメッセージ機能は一時停止中です。メールでご案内しているかんたんな手続きを済ませると、再開できます。';

  @override
  String get errorFeatureDisabledTitle => 'この機能は一時的に利用できません';

  @override
  String get errorFeatureDisabledMessage => 'この機能は一時停止されています。後でもう一度お試しください。';

  @override
  String get dmErrorStartConversationTitle => '会話を開始できませんでした';

  @override
  String get dmErrorCannotMessageMessage =>
      '相手があなたからのメッセージを受け付けていないか、共通のコミュニティがない可能性があります。';

  @override
  String get dmErrorUnknownUserMessage => 'このユーザーは存在しません。画面を更新してもう一度お試しください。';

  @override
  String get dmErrorClaimMessage => 'ダイレクトメッセージを開始する前に、アカウントを登録する必要があります。';

  @override
  String get dmErrorVerifyEmailMessage => 'ダイレクトメッセージを開始する前に、メールアドレスの確認が必要です。';

  @override
  String get dmErrorTooManyRecipientsTitle => 'このグループは人数が多すぎます';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'グループDMの参加人数上限を超えています。数人を削除してから、もう一度お試しください。';

  @override
  String get dmErrorMaxGroupDmsTitle => 'グループDMの上限に達しました';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'あなた、または追加しようとしているメンバーの誰かが、グループDMを最大数まで開いています。いずれかのグループDMから退出してから、もう一度お試しください。';

  @override
  String get groupDmAddFailedTitle => 'グループに追加できませんでした';

  @override
  String get groupDmInviteFailedTitle => '招待リンクを作成できませんでした';

  @override
  String get dmCloseFailedTitle => 'DMを閉じられませんでした';

  @override
  String get groupDmLeaveFailedTitle => 'グループを退出できませんでした';

  @override
  String get inviteJoinFailedTitle => 'コミュニティに参加できませんでした';

  @override
  String get inviteErrorPausedMessage => '管理者が招待を一時停止しました。現在参加することはできません。';

  @override
  String get inviteErrorAtCapacityTitle => 'コミュニティの定員に達しました';

  @override
  String get inviteErrorAtCapacityMessage =>
      'このコミュニティはメンバーの上限に達したため、現在、新しいメンバーを受け付けていません。';

  @override
  String get inviteErrorPresenceTitle => 'ゲートウェイ接続が必要です';

  @override
  String get inviteErrorPresenceMessage =>
      '一時的な招待を使うにはリアルタイム接続が必要です。接続を確認して、もう一度お試しください。';

  @override
  String get inviteErrorBannedTitle => 'BANされています';

  @override
  String get inviteErrorBannedMessage => 'このコミュニティからBANされているため、参加できません。';

  @override
  String get inviteErrorIpBannedTitle => 'IPアドレスがBANされています';

  @override
  String get inviteErrorIpBannedMessage =>
      'このコミュニティからIPアドレスがBANされているため、参加できません。';

  @override
  String get inviteErrorClaimTitle => 'アカウント認証が必要です';

  @override
  String get inviteErrorClaimMessage => 'まずアカウントにメールアドレスとパスワードを追加してください。';

  @override
  String get leaveCommunityFailedTitle => 'コミュニティを退出できませんでした';

  @override
  String get leaveCommunityFailedMessage =>
      '今はコミュニティを退出できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get chatSendFailedTitle => 'メッセージを送信できませんでした';

  @override
  String get chatSendFailedMessage => 'もう一度メッセージを送信してください。';

  @override
  String get chatSendTooQuickTitle => 'メッセージの送信ペースが速すぎます';

  @override
  String get chatRateLimitedMessage => 'ペースが速すぎます。少し時間をおいてからもう一度お試しください。';

  @override
  String get chatMatureContentTitle => '成人向けコンテンツは許可されていません';

  @override
  String get chatMatureContentGuildMessage =>
      'このチャンネルは成人向けコンテンツとして指定されていません。成人向けコンテンツは、成人向けコンテンツとして指定されたチャンネルでのみ送信できます。必要に応じて、モデレーターにこのチャンネルの更新を依頼してください。';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'あなたまたはメッセージの相手が、ダイレクトメッセージでセンシティブなメディアをブロックする設定にしています。どちらも $settingsPath で変更できます。';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'このグループは成人向けコンテンツの対象ではありません。グループの全員が18歳以上であれば、グループオーナーがグループ設定で成人向けコンテンツをオンにできます。';

  @override
  String get chatFileTooLargeTitle => 'ファイルサイズが大きすぎます';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'アップロードしようとしているファイルの中に、1ファイルあたりの最大サイズ$maxSizeを超過しているものがあります。';
  }

  @override
  String get chatHeavyTitle => 'ちょっと多すぎます';

  @override
  String get chatReactionsHeavyMessage =>
      'リアクションが多すぎます。これ以上追加するには、いくつかのリアクションを削除してください。';

  @override
  String get chatReactionTimedOut => 'タイムアウト中は新しいリアクションを追加できません。';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイル',
      one: '$count個のファイル',
    );
    return '一度にアップロードできるのは$_temp0までです。ファイルを減らしてもう一度お試しください。';
  }

  @override
  String get chatEditTooQuickTitle => 'メッセージの編集ペースが速すぎます';

  @override
  String get chatEditFailedMessage => 'もう一度メッセージを編集してください。';

  @override
  String get chatDeleteTooQuickTitle => 'メッセージの削除ペースが速すぎます';

  @override
  String get chatDeleteTooQuickMessage => '続けてメッセージを削除する前に、少し時間をおいてください。';

  @override
  String get chatDeleteFailedTitle => 'メッセージを削除できませんでした';

  @override
  String get chatDeleteFailedMessage => 'もう一度メッセージの削除をお試しください。';

  @override
  String get chatAttachmentDeleteFailedTitle => '添付ファイルを削除できませんでした';

  @override
  String get chatAttachmentDeleteFailedMessage => 'その添付ファイルをもう一度削除してみてください。';

  @override
  String get chatAltTextFailedTitle => '代替テキストを更新できませんでした';

  @override
  String get chatAltTextUnknownMessage => 'このメッセージはもう存在しません。';

  @override
  String get chatAltTextNoPermission => 'このメッセージは編集できません。';

  @override
  String get chatAltTextUnavailable => '編集は一時的に利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get chatAltTextFailedMessage => '代替テキストを更新できませんでした。もう一度お試しください。';

  @override
  String get chatPinFailedTitle => 'メッセージのピン留めに失敗しました';

  @override
  String get chatUnpinFailedTitle => 'メッセージのピン留めを解除できませんでした';

  @override
  String get chatPinFailedMessage => '問題が発生しました。後でもう一度お試しください。';

  @override
  String get chatPinBlockedMessage => '現在、このユーザーとやり取りすることはできません。';

  @override
  String get bookmarkLimitTitle => 'ブックマークの上限に達しました';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '$count件',
    );
    return 'ブックマークが$_temp0に達しています。追加するには1件削除してください。';
  }

  @override
  String get errorContentBlockedTitle => 'コンテンツがブロックされました';

  @override
  String get errorContentBlockedMessage =>
      '安全システムによって不適切な操作と判断されたため、処理を完了できませんでした。誤りだと思われる場合は、サポートにお問い合わせください。';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      '安全システムによって不適切な操作と判断されたため、処理を完了できませんでした。誤りだと思われる場合は、このインスタンスの管理者にお問い合わせください。';

  @override
  String get channelDeletedToast => 'チャンネルを削除しました';

  @override
  String get categoryDeletedToast => 'カテゴリを削除しました';

  @override
  String get channelDeleteNoPermissionTitle => 'これを削除できません';

  @override
  String get channelDeleteNoPermissionChannel => 'このチャンネルを削除する権限がありません。';

  @override
  String get channelDeleteNoPermissionCategory => 'このカテゴリを削除する権限がありません。';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'すでに削除されています';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'このチャンネルは存在しません。すでに削除された可能性があります。';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'このカテゴリは存在しません。すでに削除された可能性があります。';

  @override
  String get channelDeleteFailedChannelTitle => 'このチャンネルを削除できませんでした';

  @override
  String get channelDeleteFailedCategoryTitle => 'このカテゴリを削除できませんでした';

  @override
  String get channelPermissionsUpdateFailedTitle => 'チャンネル権限を更新できませんでした';

  @override
  String get channelSettingsSaveFailedTitle => 'チャンネル設定を保存できませんでした';

  @override
  String get emojiSlotsFullTitle => '利用可能な絵文字スロットがありません';

  @override
  String get stickerSlotsFullTitle => '利用可能なスタンプスロットがありません';

  @override
  String get emojiSomeFailedMessage =>
      'これらのファイルを確認し、より小さい画像またはシンプルな画像でもう一度お試しください。';

  @override
  String get emojiNameInvalidCharacters => '絵文字名に使用できるのは、英字、数字、アンダースコアのみです。';

  @override
  String get emojiErrorGoneTitle => 'この絵文字はすでに削除されています';

  @override
  String get emojiRenameGoneMessage => '削除された可能性があります。名前は以前のものに戻されました。';

  @override
  String get emojiRenameNoPermissionTitle => 'この絵文字の名前は変更できません';

  @override
  String get emojiRenameNoPermissionMessage =>
      'この絵文字の名前を変更する権限がありません。名前は以前のものに戻されました。';

  @override
  String get emojiRenameRateLimitedMessage => 'しばらく待ってから、もう一度名前の変更をお試しください。';

  @override
  String get emojiRenameFailedMessage => '名前は以前のものに戻されました。しばらくしてからもう一度お試しください。';

  @override
  String get emojiDeleteGoneMessage => 'すでに削除されているようです。';

  @override
  String get emojiDeleteNoPermissionTitle => 'この絵文字は削除できません';

  @override
  String get emojiDeleteNoPermissionMessage => 'この絵文字を削除する権限がありません。';

  @override
  String get emojiDeleteRateLimitedMessage => 'しばらく待ってから、もう一度削除をお試しください。';

  @override
  String get stickerTooLargeTitle => 'スタンプが大きすぎます';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'アップロードサービスにより、このスタンプは$maxSizeより大きいと判断されました。より小さいファイル、よりシンプルな画像、またはより短いアニメーションをお試しください。';
  }

  @override
  String get stickerCreateFailedMessage =>
      'このスタンプの準備中に問題が発生しました。別のファイルをお試しいただくか、しばらくしてからもう一度お試しください。';

  @override
  String get stickerUpdateFailedTitle => 'このスタンプを更新できませんでした';

  @override
  String get moderationTimeoutFailed => 'メンバーのタイムアウトに失敗しました。もう一度お試しください。';

  @override
  String get moderationRemoveTimeoutFailed => 'タイムアウトの解除に失敗しました。もう一度お試しください。';

  @override
  String get moderationKickFailed => 'メンバーをキックできませんでした。もう一度お試しください。';

  @override
  String get moderationBanFailed => 'メンバーをBANできませんでした。もう一度お試しください。';

  @override
  String get transferOwnershipFailedTitle => '所有権を移行できませんでした';

  @override
  String transferOwnershipFailedMessage(String username) {
    return '現在、$username に所有権を移行できません。';
  }

  @override
  String get revokeBanFailedTitle => 'BANを解除できませんでした';

  @override
  String get voiceModerationNoPermissionTitle => '実行できません';

  @override
  String get voiceModerationNoPermissionMessage => 'このメンバーに対してこの操作を行う権限がありません。';

  @override
  String get voiceModerationLeftTitle => 'このメンバーは通話から退出しました';

  @override
  String get voiceModerationLeftMessage => 'このメンバーはすでにボイスチャンネルに接続していません。';

  @override
  String get voiceModerationUnknownMemberTitle => 'メンバーが見つかりません';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'このメンバーはコミュニティにいません。画面を更新して、もう一度お試しください。';

  @override
  String get voiceJoinTimedOut => 'タイムアウト中は参加できません。';

  @override
  String get voiceJoinClaimAccount => 'このボイスチャンネルに参加するには、アカウントを登録してください。';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      '1対1の通話を開始、または参加するにはアカウントを登録してください。';

  @override
  String get voiceJoinUserLimit =>
      'このボイスチャンネルはユーザー数の上限に達しました。しばらくしてからもう一度お試しいただくか、別のチャンネルに参加してください。';

  @override
  String get voiceJoinConnectionLimit => 'このボイスチャンネルの接続上限に達しました。';

  @override
  String get voiceJoinChannelUnavailable => 'このボイスチャンネルは利用できなくなりました。';

  @override
  String get avatarUploadFailedTitle => 'アバターをアップロードできませんでした';

  @override
  String get bannerUploadFailedTitle => 'バナーをアップロードできませんでした';

  @override
  String get animatedImageUseStatic => '代わりに静止画像をアップロードしてください。';

  @override
  String get passkeyDeleteFailedTitle => 'パスキーを削除できませんでした';

  @override
  String get premiumPaymentsUnavailableTitle => 'お支払いを利用できません';

  @override
  String get premiumPaymentsUnavailableMessage =>
      '現在、お支払いはご利用いただけません。しばらくしてからもう一度お試しください。';

  @override
  String get premiumNoSubscriptionTitle => '有効なサブスクリプションがありません';

  @override
  String get premiumNoSubscriptionMessage =>
      'このアカウントで有効なサブスクリプションが見つかりませんでした。画面を更新してもう一度お試しください。';

  @override
  String get premiumAlreadyCancelingTitle => 'キャンセル設定済み';

  @override
  String get premiumAlreadyCancelingMessage =>
      'サブスクリプションはすでに、請求期間の終了時にキャンセルされる設定になっています。';

  @override
  String get premiumNotCancelingTitle => 'サブスクリプションはキャンセル予定になっていません';

  @override
  String get premiumNotCancelingMessage =>
      'サブスクリプションはキャンセル予定になっていないため、再開できるものはありません。';

  @override
  String get premiumCancelFailedTitle => 'サブスクリプションをキャンセルできませんでした';

  @override
  String get premiumCancelFailedMessage =>
      'サブスクリプションのキャンセル中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumReactivateFailedTitle => 'サブスクリプションを再開できませんでした';

  @override
  String get premiumReactivateFailedMessage =>
      'サブスクリプションの再開中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumRefundConfirmTitle => '最新の購入を返金しますか？';

  @override
  String get premiumRefundConfirmBody =>
      '最新の請求書が返金され、関連するサブスクリプションはすべてキャンセルされます。今後30日間は、ご自身で再度返金することはできません。';

  @override
  String get premiumRefundConfirm => '購入を返金';

  @override
  String get premiumRefundIssuedToast => '返金しました。反映されるまで数営業日かかる場合があります。';

  @override
  String get premiumRefundOutsideWindowTitle => '返金期間外です';

  @override
  String get premiumRefundOutsideWindowMessage =>
      '最新のご購入は返金期間を過ぎています。請求に関する問題については、サポートにお問い合わせください。';

  @override
  String get premiumRefundCooldownTitle => '最近返金を受けたばかりです';

  @override
  String get premiumRefundCooldownMessage =>
      '最近、セルフサービスによる返金をご利用になりました。クールダウン期間が終了すると、再度返金できます。';

  @override
  String get premiumRefundNothingTitle => '返金できるものはありません';

  @override
  String get premiumRefundNothingMessage => 'このアカウントには、返金できる最近の購入が見つかりませんでした。';

  @override
  String get premiumRefundFailedTitle => 'この購入を返金できませんでした';

  @override
  String get premiumRefundFailedMessage =>
      '返金処理中に問題が発生しました。繰り返し発生する場合は、サポートにお問い合わせください。';

  @override
  String get premiumVerifyEmailTitle => 'まずメールアドレスを確認してください';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productNameを購入する前に、メールアドレスの確認が必要です。';
  }

  @override
  String get premiumCheckoutBlockedTitle => '購入手続きを利用できません';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'このアカウントでは購入手続きがブロックされています。サポートが必要な場合は、$supportEmailまでお問い合わせください。';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'このアカウントでは購入手続きがブロックされています。';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain に接続できません。インターネット接続を確認して、もう一度お試しください。';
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
