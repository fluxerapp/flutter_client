// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class FluxerLocalizationsTr extends FluxerLocalizations {
  FluxerLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get chatJumpToPresent => 'Şimdiye atla';

  @override
  String get chatViewingOlderMessages => 'Eski mesajları görüntülüyorsun';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => 'İlk okunmamış mesaja atla';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get chatNewMessagesBarMarkRead => 'Okundu olarak işaretle';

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

    return '$compactTime itibarıyla $unreadCountString+ yeni mesaj';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount yeni mesaj',
      one: '$unreadCount yeni mesaj',
    );
    return '$compactTime itibarıyla $_temp0';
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

    return '$shortTime itibarıyla $unreadCountString+ yeni mesaj';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount yeni mesaj',
      one: '$unreadCount yeni mesaj',
    );
    return '$shortTime itibarıyla $_temp0';
  }

  @override
  String get reconnectingBody => 'Sunucuda bir sorun var.\nBirazdan düzelecek!';

  @override
  String instanceUnavailableTitle(String domain) {
    return '$domain adresine ulaşılamıyor';
  }

  @override
  String get instanceUnavailableBody =>
      'Fluxer yeniden bağlanmayı denemeye devam ediyor. Bu sırada başka bir sunucudaki hesaba geçebilirsin.';

  @override
  String get instanceMaintenanceTitle => 'Bakım nedeniyle hizmet dışı';

  @override
  String instanceMaintenanceBody(String domain) {
    return '$domain şu anda bakımda. Tekrar erişilebilir olduğunda Fluxer kendiliğinden yeniden bağlanır.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Tahmini yeniden erişim zamanı: $time.';
  }

  @override
  String get instanceMaintenanceDetails => 'Bakım ayrıntılarını görüntüle';

  @override
  String get gatewayReconnectingToast => 'Yeniden bağlanılıyor…';

  @override
  String get gatewayReconnectTryAgain => 'Tekrar dene';

  @override
  String get gatewayConnectedToast => 'Bağlandı';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Çevrimdışısın. Fluxer, tekrar çevrimiçi olduğunda yeniden bağlanır.';

  @override
  String get sessionExpiredToast =>
      'Oturum süren doldu. Lütfen tekrar giriş yap.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Hesabın $date tarihinde silinecek. Bu tarihten önce giriş yaparsan silme işlemi iptal edilir.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Hesabının silinmesi planlandı. Silme tarihinden önce giriş yaparsan silme işlemi iptal edilir.';

  @override
  String get accountDeletionImmediateNotice =>
      'Hesabını şimdi siliyoruz. Hesabında bir e-posta adresi varsa, işlem bittiğinde sana e-posta göndereceğiz.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Hesabını şimdi siliyoruz.';

  @override
  String get accountDisabledNotice =>
      'Hesabın devre dışı. Kullanmak istediğinde tekrar giriş yap.';

  @override
  String splashStartupFailed(String error) {
    return 'Başlatma başarısız: $error';
  }

  @override
  String get retry => 'Tekrar dene';

  @override
  String get splashConnectionLost => 'Bağlantı kesildi';

  @override
  String get splashViewOnStatusPage => 'Durum sayfasında görüntüle';

  @override
  String get splashConnectionIssuesPrompt => 'Bağlantı sorunu mu yaşıyorsun?';

  @override
  String get splashStatusPageLink => 'Durum sayfası';

  @override
  String get splashReadIncident => 'Olayı oku';

  @override
  String get splashIncidentHistory => 'Olay geçmişi';

  @override
  String get nagbarLearnMore => 'Daha fazla bilgi';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Bakım $localizedTime için planlanmıştır. Tahmini süre: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Bakım devam ediyor. Tahmini süre: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Bakım tamamlandı.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Merhaba $displayName, erişimini kaybetmemek için hesabını sahiplen.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Merhaba $displayName, lütfen e-posta adresini doğrula.';
  }

  @override
  String get verificationResendEmail => 'E-postayı tekrar gönder';

  @override
  String get verificationEmailSent =>
      'Doğrulama e-postası gönderildi. Gelen kutunu kontrol et.';

  @override
  String get verificationEmailRateLimited =>
      'Çok fazla doğrulama e-postası istedin. Lütfen bir süre bekleyip tekrar dene.';

  @override
  String get nagbarOpenSettings => 'Ayarları aç';

  @override
  String get systemPermissionSettingsTitle => 'İzin etkinleştir';

  @override
  String get systemPermissionSettingsOpenSettings => 'Ayarları aç';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName mikrofonuna erişemiyor. Bunu cihazının gizlilik ayarlarından etkinleştirebilirsin.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName kamerana erişemiyor. Bunu cihazının gizlilik ayarlarından etkinleştirebilirsin.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName fotoğraf kütüphanene erişemiyor. Bunu cihazının gizlilik ayarlarından etkinleştirebilirsin.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName bildirim gönderme iznine sahip değil. Bunu cihaz ayarlarından etkinleştirebilirsin.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Aboneliğin yenilenemedi ancak $productName avantajlarından $graceDate tarihine kadar yararlanmaya devam edeceksin. Şimdi harekete geç, yoksa tüm avantajları kaybedersin.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName aboneliğin yenilenemedi. $productName avantajların $graceDate tarihine kadar devam eder.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return '$productName aboneliğinin süresi doldu. Avantajlarını korumak için şimdi yenile.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName aboneliğinin süresi doldu.';
  }

  @override
  String get nagbarManageSubscription => 'Aboneliği yönet';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullName dünyasına hoş geldin. $productName avantajlarını keşfet ve aboneliğini yönet.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName özelliklerini görüntüle';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Hediye envanterinde seni bekleyen yeni bir hediye kodun var.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Hediye envanterinde seni bekleyen $count yeni hediye kodu var.';
  }

  @override
  String get nagbarViewGiftInventory => 'Hediye envanterini görüntüle';

  @override
  String get nagbarVisionaryMfa =>
      'Visionary hesabını korumak için iki aşamalı doğrulamayı etkinleştir.';

  @override
  String get nagbarEnableMfa => '2FA\'yı etkinleştir';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return '$communityName topluluğundaki moderasyon işlemleri iki aşamalı doğrulama gerektirir. Burada üye atmak, yasaklamak, zaman aşımı uygulamak veya mesaj silmek için 2FA\'yı etkinleştir.';
  }

  @override
  String get nagbarPushNotification =>
      'Mesajları ve bahsetmeleri kaçırmamak için bildirimleri etkinleştir.';

  @override
  String get nagbarEnableNotifications => 'Bildirimleri etkinleştir';

  @override
  String get email => 'E-posta';

  @override
  String get emailInvalid => 'Lütfen geçerli bir e-posta adresi gir.';

  @override
  String get password => 'Şifre';

  @override
  String get forgotPassword => 'Şifreni mi unuttun?';

  @override
  String get logIn => 'Giriş yap';

  @override
  String get logInWithPasskey => 'Geçiş anahtarı (passkey) ile giriş yap';

  @override
  String get signInWithBrowser => 'Tarayıcı ile giriş yap';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Bu sunucuda bir geçiş anahtarı kullanmak için tarayıcınla giriş yap.';

  @override
  String get browserSignInFailed =>
      'Tarayıcınla giriş yapılamadı. Tekrar dene.';

  @override
  String get signInFinishInBrowser =>
      'Tarayıcıda giriş yapma işlemini tamamla. İşin bittiğinde bu pencere kapanır.';

  @override
  String get signInBrowserOpenFailed =>
      'Tarayıcın açılamadı. Varsayılan bir tarayıcı ayarla ve tekrar dene.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Giriş yaparak <terms>Hizmet Şartlarını</terms> ve <privacy>Gizlilik Politikasını</privacy> kabul etmiş olursun.',
      'terms':
          'Giriş yaparak <terms>Hizmet Şartlarını</terms> kabul etmiş olursun.',
      'other':
          'Giriş yaparak <privacy>Gizlilik Politikasını</privacy> kabul etmiş olursun.',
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
    return '$provider ile devam et';
  }

  @override
  String get organizationSsoProvider =>
      'Kuruluşunun tek oturum açma sağlayıcısıyla giriş yap.';

  @override
  String get failedToStartSso => 'SSO başlatılamadı';

  @override
  String get ssoCancelled => 'SSO girişi iptal edildi';

  @override
  String preferSso(String provider) {
    return 'SSO\'yu mu tercih edersin? $provider ile devam et.';
  }

  @override
  String get needAccountPrompt => 'Hesabın yok mu? ';

  @override
  String get register => 'Kaydol';

  @override
  String loginHeading(String productName) {
    return '$productName hesabına giriş yap';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return '$productName platformunda yeni misin? ';
  }

  @override
  String get loginCreateAccountLink => 'Hesap oluştur';

  @override
  String get orDivider => 'VEYA';

  @override
  String get cancel => 'İptal';

  @override
  String get ipAuthCheckEmail => 'E-postanı kontrol et';

  @override
  String ipAuthDescription(String email) {
    return 'Bu girişi onaylamak için sana bir bağlantı gönderdik. Lütfen $email adresinin gelen kutusunu aç.';
  }

  @override
  String get ipAuthConnectionLost => 'Bağlantı kesildi';

  @override
  String get ipAuthConnectionLostDescription =>
      'Yetkilendirme beklenirken bağlantıyı kaybettik. Lütfen tekrar dene.';

  @override
  String get ipAuthLinkExpired => 'Giriş bağlantısının süresi doldu';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Bu yetkilendirme bağlantısının süresi doldu. Lütfen tekrar giriş yap.';

  @override
  String get ipAuthResendEmail => 'E-postayı tekrar gönder';

  @override
  String get ipAuthResent => 'Tekrar gönderildi';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds sn';
  }

  @override
  String get back => 'Geri';

  @override
  String get next => 'İleri';

  @override
  String get create => 'Oluştur';

  @override
  String get mfaTitle => 'İki aşamalı doğrulama';

  @override
  String get mfaChooseMethod => 'Bir doğrulama yöntemi seç';

  @override
  String get mfaMethodTotp => 'Kimlik doğrulama uygulaması';

  @override
  String get mfaMethodWebauthn => 'Güvenlik anahtarı/geçiş anahtarı';

  @override
  String get mfaTotpDescription =>
      'Kimlik doğrulama uygulamandaki 6 haneli kodu veya yedek kodlarından birini gir.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Başka bir yöntemi dene';

  @override
  String get mfaPasskeyUnavailable =>
      'Bu sunucudaki geçiş anahtarları bu uygulamada çalışmıyor ve hesabında başka bir doğrulama yöntemi bulunmuyor. Bunun yerine tarayıcınla giriş yap.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Bu uygulama Linux\'ta geçiş anahtarlarını (passkey) kullanamıyor ve hesabında başka bir doğrulama yöntemi bulunmuyor. Başka bir cihazda hesabına bir kimlik doğrulama uygulaması ekle, ardından o uygulamanın koduyla buradan giriş yap.';

  @override
  String get mfaUseSecurityKey =>
      'Bunun yerine güvenlik anahtarını/geçiş anahtarını dene';

  @override
  String get mfaUseBackupCode => 'Yedek kod kullan';

  @override
  String get mfaUseAuthenticatorCode =>
      'Kimlik doğrulama uygulamasından kod kullan';

  @override
  String get accountSelectorTitle => 'Bir hesap seç';

  @override
  String get accountSelectorDescription =>
      'Devam etmek için bir hesap seç veya farklı bir hesap ekle.';

  @override
  String get accountAdd => 'Hesap ekle';

  @override
  String get accountRemoveDescription =>
      'Bu işlem, bu hesap için kayıtlı oturumu kaldıracaktır.';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifier hesabından çıkış yapılsın mı?';
  }

  @override
  String get accountExpired => 'Süresi doldu';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name için oturumunun süresi doldu. Tekrar giriş yap.';
  }

  @override
  String get accountManageTitle => 'Hesapları yönet';

  @override
  String get accountSwitchFailed => 'Hesap değiştirilemedi. Tekrar dene.';

  @override
  String get profileTabMenuSwitchAccounts => 'Hesap değiştir';

  @override
  String get profileTabMenuFriends => 'Arkadaşlar';

  @override
  String get statusChangeSheetTitle => 'Durum ayarla';

  @override
  String get statusOnlineStatusSection => 'Çevrimiçi durumu';

  @override
  String get statusOnline => 'Çevrimiçi';

  @override
  String get statusIdle => 'Boşta';

  @override
  String get statusDnd => 'Rahatsız etme';

  @override
  String get statusInvisible => 'Görünmez';

  @override
  String get statusOffline => 'Çevrimdışı';

  @override
  String get statusUntilIChangeIt => 'Ben değiştirene kadar';

  @override
  String get statusDontClear => 'Hiç temizleme';

  @override
  String get statusFor10Seconds => '10 saniye boyunca';

  @override
  String get statusClearAfter10Seconds => '10 saniye';

  @override
  String get statusClearAfter15Minutes => '15 dakika';

  @override
  String get statusClearAfter30Minutes => '30 dakika';

  @override
  String get statusClearAfter1Hour => '1 saat';

  @override
  String get statusClearAfter3Hours => '3 saat';

  @override
  String get statusClearAfter4Hours => '4 saat';

  @override
  String get statusClearAfter8Hours => '8 saat';

  @override
  String get statusClearAfter24Hours => '24 saat';

  @override
  String get statusClearAfter3Days => '3 gün';

  @override
  String get statusDndDescription => 'Masaüstünde bildirim almazsın';

  @override
  String get statusInvisibleDescription => 'Çevrimdışı görünürsün';

  @override
  String get customStatusSetTitle => 'Özel durum ayarla';

  @override
  String get customStatusCurrentHint => 'Özel durum';

  @override
  String get customStatusClear => 'Özel durumu temizle';

  @override
  String get customStatusPlaceholder => 'Neler oluyor?';

  @override
  String get customStatusChooseEmoji => 'Bir emoji seç';

  @override
  String get customStatusClearAfter => 'Şu süreden sonra temizle';

  @override
  String get customStatusSave => 'Kaydet';

  @override
  String get accountActive => 'Aktif hesap';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get suspendedTemporaryTitle => 'Hesap askıya alındı';

  @override
  String get suspendedBannedTitle => 'Hesap kalıcı olarak askıya alındı';

  @override
  String get suspendedClosedTitle => 'Hesap kapatıldı';

  @override
  String get suspendedWhatHappened => 'Ne oldu';

  @override
  String get suspendedWhy => 'Neden';

  @override
  String get suspendedHowWeDecided => 'Nasıl karar verdik';

  @override
  String get suspendedHowToAppeal => 'Nasıl itiraz edebilirsin';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Ekibimizden not: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Karar kimliği: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Kural: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Bir hata yaptığımızı düşünüyorsan $email adresine e-posta gönder ve kullanıcı adını ekle.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsan $deadline tarihine kadar $email adresine e-posta gönder. Karar kimliğini ve kullanıcı adını ekle. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsan $deadline tarihine kadar $email adresine e-posta gönder. Mümkünse hesabındaki e-posta adresinden yaz ve karar kimliğini ekle. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Hesabının ve verilerinin silinmesini istemek için hesabındaki adresten $email adresine e-posta gönder.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Hesabının ve verilerinin silinmesini istemek için $email adresine e-posta gönder ve kullanıcı adını ekle.';
  }

  @override
  String get suspendedBackToLogin => 'Girişe dön';

  @override
  String get forgotPasswordTitle => 'Şifreni mi unuttun?';

  @override
  String get forgotPasswordDescription =>
      'E-posta adresini gir, şifreni sıfırlaman için sana bir bağlantı gönderelim.';

  @override
  String get forgotPasswordSubmit => 'Sıfırlama bağlantısı gönder';

  @override
  String get forgotPasswordSentTitle => 'E-postanı kontrol et';

  @override
  String get forgotPasswordSentDescription =>
      'Şifre sıfırlama talimatlarını e-posta adresine gönderdik. Lütfen gelen kutunu kontrol et ve şifreni sıfırlamak için bağlantıyı takip et.';

  @override
  String get forgotPasswordBackToLogin => 'Girişe dön';

  @override
  String get resetPasswordTitle => 'Yeni şifre belirle';

  @override
  String get resetPasswordDescription =>
      'Sıfırlama işlemini tamamlamak için yeni şifreni aşağıya gir.';

  @override
  String get resetPasswordNewPassword => 'Yeni şifre';

  @override
  String get resetPasswordConfirm => 'Yeni şifreyi onayla';

  @override
  String get resetPasswordSubmit => 'Şifreyi sıfırla';

  @override
  String get resetPasswordMismatch => 'Şifreler eşleşmiyor.';

  @override
  String get recoverAccountTitle => 'Hesabını kurtar';

  @override
  String get recoverAccountDescription =>
      'Kullanıcı adını ve kurtarma kitindeki kurtarma anahtarını gir, ardından yeni bir şifre seç.';

  @override
  String get recoverAccountNoKit =>
      'Kurtarma kitin yok mu? Şifre sıfırlama bağlantısı için bu Fluxer sunucusunun bir yöneticisine başvur.';

  @override
  String get recoveryKitTitle => 'Kurtarma kitin';

  @override
  String get recoveryKitCreatedDescription =>
      'Şifreni unutursan hesabına geri dönmenin tek yolu kurtarma kitidir. Kiti güvenli bir yerde, örneğin bir şifre yöneticisinde veya basılı bir kopya olarak sakla.';

  @override
  String get recoveryKitReplacedDescription =>
      'Eski kurtarma kitin artık çalışmıyor. Bu yeni kiti güvenli bir yerde sakla.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Şifren sıfırlandı. Eski kurtarma kitin artık çalışmıyor. Bu yeni kurtarma kitini güvenli bir yere sakla.';

  @override
  String get recoveryKitWarning =>
      'Bu anahtara sahip herkes şifreni sıfırlayabilir. Asla paylaşma.';

  @override
  String get recoveryKitKeyLabel => 'Kurtarma anahtarı';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName kurtarma kiti';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bu sayfayı güvenli bir yerde sakla. Şifreni unutursan hesabına geri dönmek için kullanabilirsin. Bu kurtarma anahtarına sahip herkes şifreni sıfırlayabilir, bu yüzden asla paylaşma.';

  @override
  String get recoveryKitInstanceLabel => 'Sunucu';

  @override
  String get recoveryKitCreatedAtLabel => 'Oluşturuldu';

  @override
  String get recoveryKitQrCaption =>
      'Ayrıntılarının doldurulduğu kurtarma sayfasını açmak için tara.';

  @override
  String get recoveryKitStepsTitle => 'Hesabını nasıl kurtarabilirsin';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl adresine git veya QR kodu tara.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Kullanıcı adını ve bu kurtarma anahtarını gir.';

  @override
  String get recoveryKitStepPassword =>
      'Yeni bir şifre seç. Yeni bir kurtarma kiti alırsın ve bu kit artık çalışmaz.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'İki aşamalı doğrulama yedek kodları';

  @override
  String get recoveryKitBackupCodesNote =>
      'Her kod, kimlik doğrulama uygulamanın yerine tek seferlik kullanılabilir.';

  @override
  String get recoveryKitBackupCodesFailed => 'Yedek kodların yüklenemedi.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'İki aşamalı doğrulama yedek kodlarımı kaydedilen görsele ekle';

  @override
  String get recoveryKitCopy => 'Kopyala';

  @override
  String get recoveryKitCopied => 'Kurtarma anahtarı kopyalandı';

  @override
  String get recoveryKitSaveImage => 'Görseli kaydet';

  @override
  String get recoveryKitSaved => 'Kurtarma kiti kaydedildi';

  @override
  String get recoveryKitSavedToPhotos =>
      'Kurtarma kiti Fotoğraflar\'a kaydedildi';

  @override
  String get recoveryKitSaveFailed =>
      'Kurtarma kiti kaydedilemedi. Tekrar dene veya bunun yerine anahtarı kopyala.';

  @override
  String get recoveryKitAcknowledge =>
      'Kurtarma kitimi güvenli bir yere sakladım';

  @override
  String get recoveryKitCreateFailed =>
      'Kurtarma kitin oluşturulamadı. Daha sonra hesap ayarlarından bir tane oluşturabilirsin.';

  @override
  String get recoveryKitSectionTitle => 'Kurtarma kiti';

  @override
  String get recoveryKitSectionDescription =>
      'Unutursan şifreni sıfırlamanı sağlar.';

  @override
  String get recoveryKitNone => 'Henüz bir kurtarma kitin yok';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time oluşturuldu';
  }

  @override
  String get recoveryKitCreate => 'Kurtarma kiti oluştur';

  @override
  String get recoveryKitCreateNew => 'Yeni bir kit oluştur';

  @override
  String get recoveryKitReplaceTitle =>
      'Yeni bir kurtarma kiti oluşturulsun mu?';

  @override
  String get recoveryKitReplaceDescription =>
      'Yeni kit oluşturulduğu anda mevcut kitin artık çalışmaz.';

  @override
  String get recoveryKitReminderTitle => 'Kurtarma kiti kaydet';

  @override
  String get recoveryKitReminderBody =>
      'Hesabında e-posta adresi yok. Şifreni unutursan kurtarma kiti hesabına geri dönmenin tek yoludur. Oluşturmak bir dakika sürer.';

  @override
  String get registerUsernameSignInHint =>
      'Bu kullanıcı adıyla giriş yaparsın. Hatırlayacağın bir tane seç.';

  @override
  String get registerUsernameTaken => 'Bu kullanıcı adı zaten alınmış';

  @override
  String get registerUsernameAvailable => 'Bu kullanıcı adı kullanılabilir';

  @override
  String get claimAccountUsernameDescription =>
      'Bir kullanıcı adı ve şifre seçerek hesabını sahiplen. Giriş yaparken bunları kullanacaksın, bu yüzden hatırlayacağın şeyler seç.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Hesabın henüz sahiplenilmemiş. Kullanıcı adı ve şifre olmadan başka cihazlardan giriş yapamazsın ve hesabına erişimi kaybedebilirsin. Hesabını güvence altına almak için şimdi sahiplen.';

  @override
  String get registerTitle => 'Hesap oluştur';

  @override
  String get registerDisplayName => 'Görünen ad (isteğe bağlı)';

  @override
  String get registerDisplayNameHint => 'Sana nasıl hitap edelim?';

  @override
  String get registerUsername => 'Kullanıcı adı (isteğe bağlı)';

  @override
  String get registerUsernameHint =>
      'Rastgele bir kullanıcı adı için boş bırak';

  @override
  String get registerUsernameTagHint =>
      'Benzersizliği sağlamak için otomatik olarak 4 haneli bir etiket eklenecek';

  @override
  String get registerDateOfBirth => 'Doğum tarihi';

  @override
  String get registerDateOfBirthDone => 'Bitti';

  @override
  String get registerDateOfBirthNotSet => 'Ayarlanmadı';

  @override
  String get registerMonth => 'Ay';

  @override
  String get registerDay => 'Gün';

  @override
  String get registerYear => 'Yıl';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Hizmet Şartlarını</terms> ve <privacy>Gizlilik Politikasını</privacy> kabul ediyorum',
      'terms': '<terms>Hizmet Şartlarını</terms> kabul ediyorum',
      'other': '<privacy>Gizlilik Politikasını</privacy> kabul ediyorum',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Bu Fluxer sunucusunun uygunsuz içeriğe ve kötü niyetli kullanıcılara hiç tolerans göstermediğini ve yöneticilerinin bu kuralları ihlal eden içerikleri ve hesapları kaldırabileceğini kabul ediyorum.';

  @override
  String get registerConfirmPassword => 'Şifreyi onayla';

  @override
  String get registerSubmit => 'Hesap oluştur';

  @override
  String get registerHaveAccount => 'Zaten bir hesabın var mı? ';

  @override
  String get registerPendingApproval =>
      'Hesap isteğin onay bekliyor. Bir yönetici onayladıktan sonra giriş yapabilirsin.';

  @override
  String get registerClosed =>
      'Kayıt şu anda kapalı. Hesap oluşturmak için bir yöneticiden aldığın kayıt bağlantısını kullan.';

  @override
  String get passkeyNoCredentials =>
      'Bu uygulama için kayıtlı geçiş anahtarı bulunamadı. Bunun yerine e-posta ve şifre ile giriş yap.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Bu cihazda bu hesap için kayıtlı bir geçiş anahtarı yok. Geçiş anahtarını kaydettiğin cihazı veya şifre yöneticisini kullan.';

  @override
  String get passkeyDeviceNotSupported =>
      'Geçiş anahtarları bu cihazda desteklenmiyor.';

  @override
  String get passkeyDomainNotAssociated =>
      'Bu uygulama için geçiş anahtarları yapılandırılmamış. Bunun yerine e-posta ve şifre ile giriş yap.';

  @override
  String get passkeyTimeout =>
      'Geçiş anahtarı kimlik doğrulaması zaman aşımına uğradı. Lütfen tekrar dene.';

  @override
  String get passkeyFailed =>
      'Geçiş anahtarı kimlik doğrulaması başarısız oldu. Lütfen tekrar dene.';

  @override
  String get errorUnableToCreateAccount =>
      'Hesap oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get errorUnableToSignIn =>
      'Şu anda giriş yapılamıyor. Lütfen tekrar dene.';

  @override
  String get errorServiceUnavailable =>
      'Bu sunucu geçici olarak kullanılamıyor. Bir süre sonra tekrar dene.';

  @override
  String get errorInvalidEmailOrPassword => 'Geçersiz e-posta veya şifre.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Kullanıcı adı veya şifre geçersiz.';

  @override
  String get errorUnableToSendResetLink =>
      'Sıfırlama bağlantısı gönderilemedi. Lütfen tekrar dene.';

  @override
  String get errorUnableToResetPassword =>
      'Şifre sıfırlanamadı. Lütfen tekrar dene.';

  @override
  String get embedInviteJoin => 'Topluluğa katıl';

  @override
  String get embedInviteGoTo => 'Topluluğa git';

  @override
  String embedInviteOnline(String count) {
    return '$count Çevrimiçi';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Üye',
      one: '$formattedCount Üye',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Bilinmeyen davet';

  @override
  String get embedInviteUnknownSubtitle => 'Yeni bir davet istemeyi dene.';

  @override
  String get embedInviteUnavailable => 'Davet kullanılamıyor';

  @override
  String get embedInviteJoinGroup => 'Gruba katıl';

  @override
  String get embedInviteAlreadyJoined => 'Zaten katıldın';

  @override
  String get embedInviteDisabled => 'Davetler devre dışı';

  @override
  String get embedInvitePaused => 'Bu topluluk için davetler duraklatıldı.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName olası bir baskın tespit ettiğinden, yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Bu topluluk davetleri duraklattı. Daha sonra tekrar deneyebilirsin.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName, bu toplulukta olası bir baskın algıladı. Davetler duraklatıldı, bu nedenle yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptTitle => 'Katılmaya davet edildin';

  @override
  String get inviteAcceptJoinButton => 'Topluluğa katıl';

  @override
  String get inviteAcceptGoToButton => 'Topluluğa git';

  @override
  String get inviteAcceptInvitesPaused => 'Davetler duraklatıldı';

  @override
  String get inviteAcceptNotFoundTitle => 'Davet bulunamadı';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Bu davetin süresi dolmuş veya silinmiş olabilir.';

  @override
  String get invalidDeepLinkTitle => 'Bağlantı açılamadı';

  @override
  String get invalidDeepLinkDescription =>
      'Bu bağlantı bozuk olabilir, yalnızca web\'de kullanılabilir veya erişimin olmayabilir. Bağlantıyı kontrol et ve tekrar dene.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ana sayfaya git';

  @override
  String get inviteAcceptJoinGroupButton => 'Gruba katıl';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName seni bir grup DM\'sine katılmaya davet etti';
  }

  @override
  String get inviteAcceptSomeone => 'biri';

  @override
  String get mentionUnknownChannel => 'bilinmeyen-kanal';

  @override
  String get channelAccessDeniedTitle => 'Kanala erişim reddedildi';

  @override
  String get channelAccessDeniedDescription =>
      'Bu mesajın gönderildiği kanala erişimin yok.';

  @override
  String get messageJumpLinkNoAccess => 'Erişim yok';

  @override
  String get okay => 'Tamam';

  @override
  String get embedThemeTitle => 'Paylaşılan tema';

  @override
  String get embedThemeWebOnly =>
      'Temaları yalnızca web veya masaüstünde içe aktarabilirsin.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (ömür boyu $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük $productName',
      one: '1 günlük $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count haftalık $productName',
      one: '1 haftalık $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aylık $productName',
      one: '1 aylık $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıllık $productName',
      one: '1 yıllık $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Kimden: $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Hediyeni almak için tıkla!';

  @override
  String get embedGiftAlreadyRedeemed => 'Zaten kullanıldı';

  @override
  String get embedGiftClaimAccountHelp =>
      'Bu hediyeyi kullanmak için hesabını sahiplen.';

  @override
  String get embedGiftClaim => 'Hediyeyi al';

  @override
  String get embedGiftClaimAccount => 'Kullanmak için hesabı sahiplen';

  @override
  String get embedGiftUnknownTitle => 'Bilinmeyen hediye';

  @override
  String get embedGiftUnknownSubtitle =>
      'Bu hediye kodu geçersiz veya zaten alınmış.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productName aboneliğini etkinleştirmek için hediyeni al!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Bu hediye zaten alınmış.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Bu hediye iOS uygulamasında alınamaz. Masaüstü uygulamasında alabilirsin.';

  @override
  String get giftAcceptMaybeLater => 'Belki daha sonra';

  @override
  String get giftRedeemedToast => 'Hediye kullanıldı!';

  @override
  String get giftRedeemInvalidTitle => 'Geçersiz hediye kodu';

  @override
  String get giftRedeemInvalidMessage =>
      'Bu kod geçersiz veya zaten kullanılmış.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Hediye zaten kullanıldı';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Bu kod zaten kullanılmış.';

  @override
  String get giftRedeemNotFoundTitle => 'Hediye bulunamadı';

  @override
  String get giftRedeemNotFoundMessage => 'Bu kod mevcut değil.';

  @override
  String get giftRedeemFailedTitle => 'Hediye kullanılamadı';

  @override
  String get giftRedeemFailedMessage => 'Bu hediye kullanılamadı. Tekrar dene.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Bu hediyeyi kullanamazsın';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary hesapları Plutonium hediyelerini kullanamaz. Bunun yerine bağlantıyı kopyalayıp bir arkadaşınla paylaş.';

  @override
  String get giftCopyLink => 'Hediye bağlantısını kopyala';

  @override
  String get privacySettings => 'Gizlilik ayarları';

  @override
  String get privacyDirectMessages => 'Direkt mesajlar';

  @override
  String get privacyDirectMessagesDescription =>
      'Bu topluluktaki diğer üyelerden direkt mesajlara izin ver';

  @override
  String get privacyBotDirectMessages => 'Bot direkt mesajları';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Bu topluluktaki botların sana direkt mesaj göndermesine izin ver';

  @override
  String get privacyMutualDmsDisabled =>
      'Topluluk yöneticileri, yalnızca bu topluluğun ortak üyesi olan kişilerden direkt mesaj alınmasını devre dışı bıraktı.';

  @override
  String get communityDebug => 'Topluluk hata ayıklaması';

  @override
  String get copiedToClipboard => 'Panoya kopyalandı';

  @override
  String get notificationSettings => 'Bildirim ayarları';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName topluluğunu sessize al';
  }

  @override
  String get notificationMuteDescription =>
      'Bir topluluğu sessize almak, okunmamış rozetini gizler ve bildirimlerin görünmesini engeller';

  @override
  String get notificationCommunitySettings => 'Topluluk bildirim ayarları';

  @override
  String get notificationAllMessages => 'Tüm mesajlar';

  @override
  String get notificationOnlyMentions => 'Yalnızca bahsetmeler';

  @override
  String get notificationNothing => 'Hiçbiri';

  @override
  String get notificationSuppressEveryone =>
      '@everyone ve @here etiketlerini bastır';

  @override
  String get notificationSuppressRoles => 'Tüm rol @bahsetmelerini bastır';

  @override
  String get notificationMobilePush => 'Mobil anlık bildirimler';

  @override
  String get notificationOverrides => 'Bildirim geçersiz kılmaları';

  @override
  String get notificationSelectChannel => 'Bir kanal veya kategori seç';

  @override
  String get notificationOnlyAtMentions => 'Yalnızca @bahsetmeler';

  @override
  String get notificationMuteChannel => 'Kanalı sessize al';

  @override
  String get notificationUnmuteChannel => 'Kanalı sessizden çıkar';

  @override
  String get notificationUseCategoryDefault => 'Kategori varsayılanını kullan';

  @override
  String get notificationUseCommunityDefault => 'Topluluk varsayılanını kullan';

  @override
  String get notificationNoCategory => 'Kategori yok';

  @override
  String get dmMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get dmMuteConversation => 'DM\'yi sessize al';

  @override
  String get dmUnmuteConversation => 'DM\'yi sessizden çıkar';

  @override
  String get dmPinDm => 'DM\'yi sabitle';

  @override
  String get dmUnpinDm => 'DM\'nin sabitlemesini kaldır';

  @override
  String get dmAlwaysShowInSidebar => 'Her zaman kenar çubuğunda göster';

  @override
  String get dmRemoveFromAlwaysShown => 'Her zaman gösterilenlerden kaldır';

  @override
  String get dmCloseDm => 'DM\'yi kapat';

  @override
  String get dmCloseDmConfirmTitle => 'DM\'yi kapat';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$username ile olan DM\'yi kapatmak istediğinden emin misin? Daha sonra istediğin zaman yeniden açabilirsin.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Bu sohbetteki mesajların silinsin mi?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Bu işlem, bu sohbette gönderdiğin tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get dmCopyChannelId => 'Kanal kimliğini kopyala';

  @override
  String get dmChannelIdCopied => 'Kanal kimliği kopyalandı';

  @override
  String get dmCopyUserId => 'Kullanıcı kimliğini kopyala';

  @override
  String get dmUserIdCopied => 'Kullanıcı kimliği kopyalandı';

  @override
  String get dmViewProfile => 'Profili görüntüle';

  @override
  String get dmVoiceCall => 'Sesli arama başlat';

  @override
  String get incomingVoiceCallTitle => 'Gelen sesli arama';

  @override
  String get incomingVoiceCallSubtitle => 'Sesli arama';

  @override
  String get incomingVoiceCallAccept => 'Kabul et';

  @override
  String get incomingVoiceCallDecline => 'Reddet';

  @override
  String get incomingVoiceCallLabel => 'Gelen arama';

  @override
  String get incomingVoiceCallNotificationChannel => 'Gelen aramalar';

  @override
  String get missedVoiceCallNotificationChannel => 'Cevapsız aramalar';

  @override
  String get incomingVoiceCallIgnore => 'Yok say';

  @override
  String get directVoiceCallNotEligible =>
      'Bu arama şu anda başlatılamıyor. Birazdan tekrar dene.';

  @override
  String get voiceJoinCallFailed =>
      'Bu aramaya bağlanılamadı. Bağlantını kontrol et ve tekrar dene.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Bu aramaya katılınamadı. Bağlantını kontrol et ve tekrar dene.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Bu arama sunucuda güncellenemedi. Bağlantını kontrol et ve tekrar dene.';

  @override
  String get dmAddNote => 'Not ekle';

  @override
  String get dmEditGroup => 'Grubu düzenle';

  @override
  String get dmInviteToCommunity => 'Topluluğa davet et';

  @override
  String get dmBlock => 'Engelle';

  @override
  String get dmLeaveGroup => 'Gruptan ayrıl';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityName için davet gönderildi';
  }

  @override
  String get dmInviteSendFailed => 'Davet gönderilemedi. Tekrar dene.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Üye',
      one: '1 Üye',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => '15 dakika boyunca';

  @override
  String get dmMuteFor30Min => '30 dakika boyunca';

  @override
  String get dmMuteFor1Hour => '1 saat boyunca';

  @override
  String get dmMuteFor3Hours => '3 saat boyunca';

  @override
  String get dmMuteFor4Hours => '4 saat boyunca';

  @override
  String get dmMuteFor8Hours => '8 saat boyunca';

  @override
  String get dmMuteFor24Hours => '24 saat boyunca';

  @override
  String get dmMuteFor3Days => '3 gün boyunca';

  @override
  String get dmMuteForever => 'Ben tekrar açana kadar';

  @override
  String get dmPinGroupDm => 'Grup DM\'sini sabitle';

  @override
  String get dmUnpinGroupDm => 'Grup DM\'sinin sabitlemesini kaldır';

  @override
  String get dmUnnamedGroup => 'Adsız grup';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName grubu';
  }

  @override
  String get dmChangeFriendNickname => 'Arkadaş takma adını değiştir';

  @override
  String get dmRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get dmAddFriend => 'Arkadaş ekle';

  @override
  String get dmAcceptFriendRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get dmIgnoreFriendRequest => 'Arkadaşlık isteğini yok say';

  @override
  String get dmFriendRequestSent => 'Arkadaşlık isteği gönderildi';

  @override
  String get dmUnblock => 'Engeli kaldır';

  @override
  String get dmDebugUser => 'Kullanıcıda hata ayıkla';

  @override
  String get dmDebugChannel => 'Kanalda hata ayıkla';

  @override
  String get dmDebugCategory => 'Kategoride hata ayıkla';

  @override
  String get dmPinned => 'DM sabitlendi';

  @override
  String get dmUnpinned => 'DM\'nin sabitlemesi kaldırıldı';

  @override
  String get dmMuted => 'DM sessize alındı';

  @override
  String get dmUnmuted => 'DM sessizden çıkarıldı';

  @override
  String get dmRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$username kişisini arkadaşlıktan çıkarmak istediğinden emin misin?';
  }

  @override
  String get dmBlockConfirmTitle => 'Kullanıcıyı engelle';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$username adlı kullanıcıyı engellemek istediğinden emin misin? Sana mesaj gönderemeyecek veya arkadaşlık isteği yollayamayacak.';
  }

  @override
  String get dmFriendRequestSentToast => 'Arkadaşlık isteği gönderildi';

  @override
  String get dmAddFriends => 'Arkadaş ekle';

  @override
  String get addFriendSheetTitle => 'Arkadaş ekle';

  @override
  String get addFriendUsernameLabel => 'Arkadaşının kullanıcı adı';

  @override
  String get addFriendSendRequest => 'İstek gönder';

  @override
  String get addFriendNoUserFound =>
      'Bu kullanıcı adıyla bir kullanıcı bulunamadı.';

  @override
  String get addFriendInvalidUsername =>
      'Kullanıcı adını, ardından # işaretini ve 4 haneli etiketi gir.';

  @override
  String get addFriendOutgoingSuccess => 'Arkadaşlık isteği gönderildi';

  @override
  String get addFriendClaimTitle => 'Hesabını sahiplen';

  @override
  String get addFriendClaimDescription =>
      'Arkadaşlık isteği göndermek için hesabını sahiplen.';

  @override
  String get addFriendVerifyTitle => 'E-postanı doğrula';

  @override
  String get addFriendVerifyDescription =>
      'Arkadaşlık isteği gönderebilmek için önce e-posta adresini doğrulaman gerekiyor.';

  @override
  String get addFriendVerifyEmail => 'E-postayı doğrula';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Gelen arkadaşlık istekleri ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Giden arkadaşlık istekleri ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Gelen arkadaşlık isteği';

  @override
  String get addFriendOutgoingStatus => 'Arkadaşlık isteği gönderildi';

  @override
  String get addFriendViewProfile => 'Profili görüntüle';

  @override
  String get addFriendAccept => 'Kabul et';

  @override
  String get addFriendIgnore => 'Yok say';

  @override
  String get addFriendAcceptTitle => 'Arkadaşlık isteğini kabul et';

  @override
  String get addFriendIgnoreTitle => 'Arkadaşlık isteğini yok say';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userName adlı kişiden gelen arkadaşlık isteği kabul edilsin mi?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayName adlı kişiden gelen arkadaşlık isteği yok sayılsın mı?';
  }

  @override
  String get addFriendCancelRequest => 'İsteği iptal et';

  @override
  String get addFriendCancelRequestFailed =>
      'Arkadaşlık isteği iptal edilemedi. Tekrar dene.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Şu anda arkadaşlık isteği kabul etmiyor.';

  @override
  String get addFriendUnblockFirst =>
      'Arkadaşlık isteği göndermek için önce engelini kaldır.';

  @override
  String get addFriendCannotSendToSelf =>
      'Kendine arkadaşlık isteği gönderemezsin.';

  @override
  String get addFriendAlreadyFriends => 'Bu kullanıcıyla zaten arkadaşsın.';

  @override
  String get addFriendClaimToSend =>
      'Arkadaşlık isteği göndermek için kaydını tamamla.';

  @override
  String get addFriendVerifyToSend =>
      'Arkadaşlık isteği göndermeden önce e-postanı doğrula.';

  @override
  String get addFriendFriendsListFull =>
      'Arkadaş listen veya karşı tarafın arkadaş listesi dolu. Birini çıkarıp tekrar dene.';

  @override
  String get addFriendSendFailedTitle => 'Arkadaşlık isteği gönderilemedi';

  @override
  String get addFriendSendFailedMessage =>
      'Arkadaşlık isteği gönderilemedi. Tekrar dene.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'Yazar';

  @override
  String get emojiSearchPlaceholder => 'Hayallerindeki emojiyi bul';

  @override
  String get emojiSearchEmpty => 'Aramanla eşleşen emoji yok';

  @override
  String get emojiAutocompleteDefaultLabel => 'Varsayılan emoji';

  @override
  String get messageEmojiTooltipHint => 'Daha fazla bilgi için tıkla';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Bu, $productName uygulamasında varsayılan bir emojidir.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Bu emoji bu topluluktan. Her yerde kullanabilirsin.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Bu, bir topluluğa ait özel bir emoji.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Bu, bir topluluğa ait özel bir emoji. Bu emojiyi kullanmak için gönderen kişiden davet iste.';

  @override
  String get emojiInfoFromHeader => 'Bu emojinin kaynağı';

  @override
  String get emojiInfoDiscoverableCommunity => 'Keşfet\'te listeleniyor';

  @override
  String get emojiInfoPrivateCommunity => 'Özel topluluk';

  @override
  String get emojiInfoVerifiedCommunity => 'Doğrulanmış topluluk';

  @override
  String get emojiFrequentlyUsed => 'Sık kullanılanlar';

  @override
  String get emojiTabGifs => 'GIF\'ler';

  @override
  String get emojiTabStickers => 'Çıkartmalar';

  @override
  String get emojiTabEmojis => 'Emojiler';

  @override
  String get gifPickerSearch => 'GIF ara';

  @override
  String get gifPickerSearchKlipy => 'Klipy\'de ara';

  @override
  String get gifPickerSearchTenor => 'Tenor\'da ara';

  @override
  String get gifPickerFavorites => 'Favoriler';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Henüz favori GIF yok';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Bir GIF\'i Favorilere eklediğinde burada görünür.';

  @override
  String get gifPickerTrending => 'Popüler GIF\'ler';

  @override
  String get gifPickerNoResultsTitle => 'Arama sonucu bulunamadı';

  @override
  String get gifPickerNoResultsDescription => 'Başka bir arama terimi dene';

  @override
  String get gifPickerLoadFailedTitle => 'GIF\'ler yüklenemedi';

  @override
  String get gifPickerLoadFailedBody => 'Bağlantını kontrol et ve tekrar dene.';

  @override
  String get emojiCategoryPeople => 'Kişiler';

  @override
  String get emojiCategoryNature => 'Doğa';

  @override
  String get emojiCategoryFood => 'Yiyecek ve içecek';

  @override
  String get emojiCategoryActivity => 'Etkinlikler';

  @override
  String get emojiCategoryTravel => 'Seyahat ve yerler';

  @override
  String get emojiCategoryObjects => 'Nesneler';

  @override
  String get emojiCategorySymbols => 'Semboller';

  @override
  String get emojiCategoryFlags => 'Bayraklar';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutonium ile $communityCount içinden $emojiCount kullanabilirsin.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Bunu bir daha gösterme';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count özel emoji',
      one: '1 özel emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topluluk',
      one: '1 topluluk',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Mükemmel çıkartmayı bul';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Kullanılabilir çıkartma yok';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Çıkartmaları burada kullanmak için çıkartması olan bir topluluğa katıl.';

  @override
  String get stickerPickerEmptyHereTitle => 'Kullanılabilir çıkartma yok';

  @override
  String get stickerPickerEmptyHereBody =>
      'Bu sohbette kullanılabilir çıkartma yok.';

  @override
  String get stickerPickerNoResultsTitle => 'Çıkartma bulunamadı';

  @override
  String get stickerPickerNoResultsBody => 'Farklı bir arama terimi dene.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium ile $communityCount içinden $stickerCount kullanabilirsin.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çıkartma',
      one: '1 çıkartma',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Harici bağlantı uyarısı';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productName uygulamasından ayrılmak üzeresin';
  }

  @override
  String get externalLinkWarningDescription =>
      'Harici bağlantılar tehlikeli olabilir. Lütfen dikkatli ol.';

  @override
  String get externalLinkWarningDestinationUrl => 'Hedef URL:';

  @override
  String get externalLinksSectionTitle => 'Harici bağlantılar';

  @override
  String get externalLinksSectionDescription =>
      'Harici bağlantı uyarılarının nasıl ele alınacağını yapılandır.';

  @override
  String get externalLinkWarningTrustPrefix => 'Her zaman güven ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — bu uyarıyı bir dahaki sefere atla';

  @override
  String get externalLinkVisitSite => 'Siteyi ziyaret et';

  @override
  String get externalLinkTrustAllLabel => 'Tüm harici bağlantılara güven';

  @override
  String get externalLinkStripTrackingLabel =>
      'URL\'lerden izleme parametrelerini kaldır';

  @override
  String get externalLinkStripTrackingDescription =>
      'Gönderdiğin mesajlardaki URL\'lerden izleme parametrelerini (utm_source, fbclid, gclid gibi) otomatik olarak kaldırır. Bağlantı, başkalarına ulaşmadan önce temizlenir.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Tüm harici bağlantılara güvenilsin mi?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Bu işlem tüm harici bağlantılara güvenir ve hiçbir alan adı için uyarı göstermez. Mevcut güvenilir alan adların değiştirilecek. Bu daha az güvenlidir.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Tümüne güven';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Tüm bağlantılara artık güvenilmesin mi?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Harici bağlantı uyarıları tekrar gösterilecek. Güvenilen alan adlarını tek tek eklemen gerekecek.';

  @override
  String get externalLinkStopTrustingAllAction => 'Tümüne güvenmeyi kapat';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tüm harici bağlantılar güvenilir kabul edilir. Uyarı gösterilmez.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count güvenilen alan adın var. Harici bağlantıları ziyaret ederken kutuyu işaretleyerek daha fazlasını ekleyebilirsin.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Etkinleştirildiğinde, harici bağlantı uyarısı gösterilmeyecektir. Bu daha az güvenlidir.';

  @override
  String get imageFileTooLarge =>
      'Görsel dosyası çok büyük. Lütfen 10 MB\'tan küçük bir dosya seç.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Hareketli avatarlar Plutonium gerektirir';

  @override
  String get animatedBannersRequirePlutonium =>
      'Hareketli afişler Plutonium gerektirir';

  @override
  String get animatedAvifNotSupported => 'Hareketli AVIF desteklenmiyor';

  @override
  String get animatedAvifNotSupportedBody =>
      'Hareketli AVIF dosyalarını kırpma ve döndürme henüz desteklenmiyor. Devam edersen dosya orijinal haliyle yüklenecek.';

  @override
  String get uploadAsIs => 'Olduğu gibi yükle';

  @override
  String get croppingAnimatedNotSupported =>
      'Hareketli görselleri kırpma henüz desteklenmiyor. Orijinal yükleme kullanılacak.';

  @override
  String get cropAvatar => 'Avatarı kırp';

  @override
  String get cropBanner => 'Afişi kırp';

  @override
  String get skip => 'Atla';

  @override
  String get crop => 'Kırp';

  @override
  String get cropTouchHint =>
      'Yakınlaştırmak için iki parmakla sıkıştır, konumlandırmak için sürükle';

  @override
  String get cropMouseHint =>
      'Boyutlandırmak için köşeleri, taşımak için içini sürükle';

  @override
  String get changeYourFluxerTag => 'Kullanıcı adını değiştir';

  @override
  String get fluxerTagDescriptionBase =>
      'Kullanıcı adları yalnızca harf (a-z, A-Z), rakam (0-9) ve alt çizgi içerebilir. Kullanıcı adlarında büyük/küçük harf duyarlılığı yoktur.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Kullanıcı adları yalnızca harf (a-z, A-Z), rakam (0-9) ve alt çizgi içerebilir. Kullanıcı adlarında büyük/küçük harf duyarlılığı yoktur. #0000 ile #9999 arasındaki müsait 4 haneli etiketlerden istediğini seçebilirsin.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Kullanıcı adları yalnızca harf (a-z, A-Z), rakam (0-9) ve alt çizgi içerebilir. Kullanıcı adlarında büyük/küçük harf duyarlılığı yoktur. #0001 ile #9999 arasındaki müsait 4 haneli etiketlerden istediğini seçebilirsin.';

  @override
  String validationLengthRange(int min, int max) {
    return '$min ile $max karakter arasında';
  }

  @override
  String get validationAllowedChars =>
      'Yalnızca harfler (a-z, A-Z), rakamlar (0-9) ve alt çizgi (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Kullanıcı adı zaten alınmış';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return '$username#$discriminator kullanıcı adı zaten alınmış. Devam edersen etiketin otomatik olarak yeniden rastgele belirlenecek.';
  }

  @override
  String get customTagIsTemporary => 'Özel etiket geçici';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Özel 4 haneli etiketin yalnızca Plutonium aboneliğin aktif olduğu sürece kullanılabilir. Aboneliğinin süresi $date tarihinde dolduğunda, 3 günlük ödemesiz dönemin ardından etiketin rastgele atanan bir numaraya geri döner.';
  }

  @override
  String get customTagTemporaryBody =>
      'Özel 4 haneli etiketin yalnızca Plutonium aboneliğin aktif olduğu sürece kullanılabilir. Aboneliğinin süresi dolduğunda, 3 günlük ödemesiz dönemin ardından etiketin rastgele atanan bir numaraya geri döner.';

  @override
  String get iUnderstandContinue => 'Anladım, devam et';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Bu kullanıcı adını kaydedersen Plutonium aboneliğin sona erdiğinde özel 4 haneli etiketin rastgele bir sayıya geri döner. Aboneliğin yenilenmezse etiket değişmeden önce 3 günlük ödemesiz dönemin olur.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Özel 4 haneli etiketin (#$discriminator) Plutonium aboneliğin aktif olduğu sürece geçerlidir. Aboneliğin sona ererse veya yenilenmezse 3 günlük ödemesiz dönemin ardından etiketin rastgele bir sayıya geri döner.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '4 haneli etiketini özelleştir veya kullanıcı adını değiştirirken onu koru';

  @override
  String get fluxerTagUpdated => 'Kullanıcı adı güncellendi';

  @override
  String get fluxerTagUpdateFailed =>
      'Kullanıcı adı güncellenemedi. Lütfen tekrar dene.';

  @override
  String get continueAction => 'Devam et';

  @override
  String get profileCustomizationTitle => 'Profil özelleştirme';

  @override
  String get profileCustomizationDescription =>
      'Profil görünümünü düzenle ve canlı önizlemesini gör';

  @override
  String get usernameLabel => 'Kullanıcı adı';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Kullanıcı adını değiştirmek için hesabını sahiplen';

  @override
  String get changeFluxerTag => 'Kullanıcı adını değiştir';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return '4 haneli etiketini (#$discriminator) Plutonium ile istediğin gibi özelleştir';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Kullanıcı adını ve 4 haneli etiketini değiştir';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Özel etiketin (#$discriminator) Plutonium aboneliğine bağlıdır ve abonelik sona ererse rastgele bir etikete geri döner.';
  }

  @override
  String get displayNameLabel => 'Görünen ad';

  @override
  String get pronounsLabel => 'Zamirler';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Avatarı değiştir';

  @override
  String get removeAvatar => 'Avatarı kaldır';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Önerilen: 512×512px';

  @override
  String get bannerLabel => 'Afiş';

  @override
  String get changeBanner => 'Afişi değiştir';

  @override
  String get removeBanner => 'Afişi kaldır';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Vurgu rengi';

  @override
  String get accentColorDescription =>
      'Profilindeki kenarlık ve afiş rengini özelleştirir';

  @override
  String get aboutMeLabel => 'Hakkımda';

  @override
  String get aboutMeHelperText =>
      'Bağlantı, emoji ve Markdown kullanabilirsin.';

  @override
  String get aboutMePlaceholder => 'Kısaca kendinden bahset...';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Rozetler';

  @override
  String get profileBadgesSettingsDescription =>
      'Profilinde başkalarının hangi rozetleri göreceğini seç.';

  @override
  String get profileBadgesSettingsEmpty => 'Henüz hiç rozetin yok.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Rozetlerin yüklenemedi.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Profilinde $badgeLabel göster';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Tüm rozetleri göster';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count rozet daha, tümünü göster',
      one: '+$count rozet daha, tümünü göster',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Yalnızca Visionary rozetin görünür olduğunda ve abonelik olarak maskelenmediğinde gösterilir.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium rozeti gizliliği';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutonium rozetinin başkalarına nasıl gösterileceğini kontrol et';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium rozetini tamamen gizle';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Plutonium rozetini diğer kullanıcılardan tamamen gizle';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium satın alma tarihini gizle';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium satın alma tarihini gizle ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Plutonium\'u ilk satın aldığın tarihi rozetinden kaldır';

  @override
  String get maskVisionaryAsSubscription =>
      'Visionary\'yi abonelik olarak maskele';

  @override
  String get maskVisionaryDescription =>
      'Bunun yerine Visionary üyeliğini normal abonelik olarak göster';

  @override
  String get hideVisionaryIdBadge => 'Visionary kimlik rozetini gizle';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary kimlik rozetini gizle (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Visionary kimlik rozetini kaldır';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return '$since tarihinden beri Operator Pass';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Rozeti profilimde göster';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassName alma tarihini gizle';
  }

  @override
  String get operatorPassHideCount => 'Operator Pass sayısını gizle';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maksimum 10MB. Önerilen: 512×512px. Hareketli avatarlar (GIF) Plutonium gerektirir.';

  @override
  String get bannerPlutoniumUpsell =>
      'Profilini öne çıkarmak için statik veya hareketli bir afiş görseliyle özelleştir.';

  @override
  String get getPlutonium => 'Plutonium al';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium, uygulamanın bu sürümünde satın alınamaz.';

  @override
  String get profilePreviewLabel => 'Önizleme';

  @override
  String get profilePreviewMessage => 'Mesaj';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName üyelik tarihi';
  }

  @override
  String get unclaimedAccountTitle => 'Sahiplenilmemiş hesap';

  @override
  String get unclaimedAccountDescription =>
      'Hesabın henüz sahiplenilmemiş. E-posta ve şifre olmadan hesabına erişimi kaybedebilirsin. Güvenceye almak için hesabını şimdi sahiplen.';

  @override
  String get claimAccount => 'Hesabı sahiplen';

  @override
  String get profileTypeLabel => 'Profil türü';

  @override
  String get profileTypeGlobal => 'Genel profil';

  @override
  String get profileTypeGuildDescription =>
      'Topluluğa özel profilini düzenliyorsun. Bu profil yalnızca bu toplulukta görünür ve genel profilinin yerine geçer.';

  @override
  String get communityNicknameLabel => 'Topluluk takma adı';

  @override
  String get perGuildPremiumUpsellText =>
      'Afişini, vurgu rengini ve biyografini topluluk bazında özelleştirmek için Plutonium gerekir. Topluluk takma adları, avatarlar ve zamirler herkes için ücretsizdir. Hareketli avatarlar için Plutonium gerekir.';

  @override
  String get avatarModeInherit => 'Genel profili kullan';

  @override
  String get avatarModeCustom => 'Özel görsel kullan';

  @override
  String get avatarModeUnset => 'Gösterme';

  @override
  String get profileSavedToast => 'Profil güncellendi';

  @override
  String get sudoTitle => 'Kimliğini doğrula';

  @override
  String get sudoDescription =>
      'Bu işlem devam etmek için doğrulama gerektirir.';

  @override
  String get sudoAuthenticatorCode => 'Kimlik doğrulayıcı kodu';

  @override
  String get sudoMethodPassword => 'Şifre';

  @override
  String get sudoMethodTotp => 'Kimlik doğrulayıcı';

  @override
  String get sudoVerificationFailed =>
      'Doğrulama başarısız. Lütfen tekrar dene.';

  @override
  String get sudoWrongPassword => 'Şifre yanlış. Tekrar dene.';

  @override
  String get sudoEmailCodeSend => 'Bana e-postayla kod gönder';

  @override
  String get sudoEmailCodeSent =>
      'E-posta adresine 6 haneli bir kod gönderdik.';

  @override
  String get sudoEmailCodeLabel => 'E-postadaki kod';

  @override
  String get sudoEmailCodeResend => 'Yeni bir kod gönder';

  @override
  String get sudoSsoReauthHint =>
      'Sen olduğunu doğrulamak için tekrar giriş yap.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Tekrar giriş yap';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$provider ile giriş yap';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Farklı bir hesaba giriş yaptın. Burada kullandığın hesapla giriş yap.';

  @override
  String get sudoPasskeyUnavailable =>
      'Bu sunucunun geçiş anahtarları bu uygulamada çalışmaz. Kimlik doğrulama uygulamanı veya bir yedek kodu kullan ya da web\'de onayla.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Bu uygulama Linux\'ta geçiş anahtarlarını kullanamaz. Bu işlemi web\'de veya başka bir cihazda onayla.';

  @override
  String get securityAccountTitle => 'Hesap';

  @override
  String get securityAccountDescription =>
      'E-posta, şifre ve hesap ayarlarını yönet';

  @override
  String get securitySectionTitle => 'Güvenlik';

  @override
  String get securitySectionDescription =>
      'Hesabını iki aşamalı doğrulama ve geçiş anahtarlarıyla koru';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Hesabını iki aşamalı doğrulamayla koru';

  @override
  String get securityLoginEmailSectionTitle => 'E-posta ayarları';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName hesabına giriş yapmak için kullandığın e-posta adresini yönet';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-posta adresi';

  @override
  String get securityLoginNoEmailSet => 'E-posta adresi ayarlanmadı';

  @override
  String get securityLoginChangeEmail => 'E-postayı değiştir';

  @override
  String get securityLoginAddEmail => 'E-posta ekle';

  @override
  String get securityLoginReveal => 'Göster';

  @override
  String get securityLoginHide => 'Gizle';

  @override
  String get securityLoginPasswordSectionTitle => 'Şifre';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Hesabını güvende tutmak için şifreni değiştir';

  @override
  String get securityLoginCurrentPasswordLabel => 'Mevcut şifre';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Son değiştirilme: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Son değiştirilme: hiçbir zaman';

  @override
  String get securityLoginNoPasswordSet => 'Şifre belirlenmedi';

  @override
  String get securityLoginChangePassword => 'Şifreyi değiştir';

  @override
  String get securityLoginSetPassword => 'Şifre belirle';

  @override
  String get passwordChangeTitle => 'Şifreyi değiştir';

  @override
  String get passwordChangeIntroDescription =>
      'Şifreni değiştirmeden önce kimliğini doğrulamak için e-posta adresine bir doğrulama kodu göndereceğiz.';

  @override
  String get passwordChangeStart => 'Başla';

  @override
  String get passwordChangeVerifyTitle => 'E-postanı doğrula';

  @override
  String get passwordChangeVerifyDescription =>
      'E-posta adresine gönderilen doğrulama kodunu gir.';

  @override
  String get passwordChangeVerificationCode => 'Doğrulama kodu';

  @override
  String get passwordChangeVerify => 'Doğrula';

  @override
  String get passwordChangeNewPasswordTitle => 'Yeni şifre belirle';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Aşağıya yeni şifreni gir.';

  @override
  String get passwordChangeNewPassword => 'Yeni şifre';

  @override
  String get passwordChangeConfirmPassword => 'Yeni şifreyi onayla';

  @override
  String get passwordChangeSubmit => 'Şifreyi değiştir';

  @override
  String get passwordChangeSuccess => 'Şifre değiştirildi';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Şifreler eşleşmiyor';

  @override
  String get passwordChangeInvalidCode => 'Geçersiz veya süresi dolmuş kod';

  @override
  String get emailChangeTitle => 'E-postayı değiştir';

  @override
  String get emailChangeIntroDescription =>
      'E-posta adresini değiştirmeden önce kimliğini doğrulamak için doğrulama kodları göndereceğiz.';

  @override
  String get emailChangeStart => 'Başla';

  @override
  String get emailChangeVerifyOriginalTitle => 'Mevcut e-postayı doğrula';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Mevcut e-posta adresine gönderilen doğrulama kodunu gir.';

  @override
  String get emailChangeNewEmailTitle => 'Yeni e-posta adresini gir';

  @override
  String get emailChangeNewEmailDescription =>
      'Kullanmak istediğin yeni e-posta adresini gir.';

  @override
  String get emailChangeNewEmailLabel => 'Yeni e-posta';

  @override
  String get emailChangeNewEmailSubmit => 'Doğrulama kodu gönder';

  @override
  String get emailChangeVerifyNewTitle => 'Yeni e-postayı doğrula';

  @override
  String get emailChangeVerifyNewDescription =>
      'Yeni e-posta adresine gönderilen doğrulama kodunu gir.';

  @override
  String get emailChangeSuccess => 'E-posta değiştirildi';

  @override
  String get emailChangeInvalidCode => 'Geçersiz veya süresi dolmuş kod';

  @override
  String get resend => 'Tekrar gönder';

  @override
  String resendCountdown(int seconds) {
    return 'Tekrar gönder ($seconds sn)';
  }

  @override
  String get verificationCode => 'Doğrulama kodu';

  @override
  String get verify => 'Doğrula';

  @override
  String get enable => 'Etkinleştir';

  @override
  String get disable => 'Devre dışı bırak';

  @override
  String get delete => 'Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get securityTfaSectionTitle => 'İki aşamalı doğrulama';

  @override
  String get securityTfaSectionDescription =>
      'Hesabına ek bir güvenlik katmanı ekle';

  @override
  String get securityTfaAuthenticatorApp => 'Kimlik doğrulama uygulaması';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'İki aşamalı doğrulama etkinleştirildi';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'İki aşamalı doğrulama kodları oluşturmak için bir kimlik doğrulama uygulaması kullan';

  @override
  String get securityTfaBackupCodes => 'Yedek kodlar';

  @override
  String get securityTfaBackupCodesDescription =>
      'Hesap kurtarma için yedek kodlarını görüntüle ve yönet';

  @override
  String get securityTfaViewCodes => 'Kodları görüntüle';

  @override
  String get securityPasskeysSectionTitle => 'Geçiş anahtarları';

  @override
  String get securityPasskeysSectionDescription =>
      'Şifresiz giriş ve iki aşamalı doğrulama için geçiş anahtarlarını kullan';

  @override
  String get securityPasskeysRegistered => 'Kayıtlı geçiş anahtarları';

  @override
  String get securityPasskeysNone => 'Hiçbir geçiş anahtarı kayıtlı değil';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'geçiş anahtarı',
      one: 'geçiş anahtarı',
    );
    return '$count $_temp0 kayıtlı (en fazla 10)';
  }

  @override
  String get securityPasskeysAdd => 'Geçiş anahtarı ekle';

  @override
  String securityPasskeysAdded(String date) {
    return 'Eklendi: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Son kullanım: $date';
  }

  @override
  String get securityPasskeysRename => 'Yeniden adlandır';

  @override
  String get securityPasskeysDeleteTitle => 'Geçiş anahtarını sil';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return '\"$name\" adlı geçiş anahtarını silmek istediğinden emin misin?';
  }

  @override
  String get securityPasskeyNameTitle => 'Geçiş anahtarını adlandır';

  @override
  String get securityPasskeyNameLabel => 'Geçiş anahtarı adı';

  @override
  String get securityPasskeyNameHint => 'ör. YubiKey, iPhone, iş bilgisayarı';

  @override
  String get securityClaimTitle => 'Güvenlik özellikleri';

  @override
  String get securityClaimDescription =>
      'İki aşamalı doğrulama ve geçiş anahtarları gibi güvenlik özelliklerine erişmek için hesabını sahiplen.';

  @override
  String get securityVerifyEmailRequired =>
      'İki aşamalı doğrulamayı veya geçiş anahtarlarını ayarlayabilmek için önce e-posta adresini doğrulaman gerekir.';

  @override
  String get totpEnableTitle => 'Kimlik doğrulama uygulamasını kur';

  @override
  String get totpEnableDescription =>
      'İki aşamalı doğrulama kodları oluşturmak için QR kodunu kimlik doğrulama uygulamanla tara.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Kimlik doğrulama uygulamandaki 6 haneli kodu gir';

  @override
  String get totpEnableSuccess => 'İki aşamalı doğrulama etkinleştirildi';

  @override
  String get totpDisableTitle => 'Kimlik doğrulama uygulamasını kaldır';

  @override
  String get totpDisableDescription =>
      'İki aşamalı doğrulamayı devre dışı bırakmak için kimlik doğrulama uygulamandaki 6 haneli kodu gir.';

  @override
  String get totpDisableSuccess => 'İki aşamalı doğrulama devre dışı bırakıldı';

  @override
  String get backupCodesTitle => 'Yedek kodlar';

  @override
  String get backupCodesWarning =>
      'Kimlik doğrulama uygulamana erişimini kaybedersen ve bu kodlar elinde değilse hesabına bir daha erişemezsin. Kodları şimdi indir veya kopyala ve güvenli bir yerde sakla.';

  @override
  String get backupCodesCopy => 'Kopyala';

  @override
  String get backupCodesCopied => 'Yedek kodlar panoya kopyalandı';

  @override
  String get backupCodesAcknowledge =>
      'Yedek kodlarımı indirdim veya kopyaladım ve güvenli bir yere sakladım.';

  @override
  String get backupCodesDone => 'Bitti';

  @override
  String get dangerZoneSectionTitle => 'Tehlike bölgesi';

  @override
  String get dangerZoneSectionDescription => 'Geri alınamaz ve yıkıcı eylemler';

  @override
  String get dangerZoneDisableTitle => 'Hesabı devre dışı bırak';

  @override
  String get dangerZoneDisableDescription =>
      'Hesabını geçici olarak devre dışı bırak. Daha sonra tekrar giriş yaparak yeniden etkinleştirebilirsin.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Hesabını ve kişisel verilerini sil. İstersen mesajlarını da silebilirsin.';

  @override
  String get dangerZoneDeleteIntro =>
      'Hesabın, profilin ve kişisel verilerin silinir. Silmediğin mesajlar, adın veya profilin olmadan gönderildikleri yerde kalır.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Mesajlarımı da sil';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'DM\'lerde, grup DM\'lerinde ve topluluklarda gönderdiğin tüm mesajları hesabınla birlikte siler.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Verilerinin bir kopyasını saklamak için önce $privacyDashboard bölümünden dışa aktarma iste.';
  }

  @override
  String get dangerZoneDeleteLater => '14 gün sonra sil';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Bu 14 gün içinde giriş yaparak işlemi iptal edebilirsin.';

  @override
  String get dangerZoneDeleteSchedule => 'Silmeyi planla';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Hesabın, bu sunucunun bekleme süresi dolduktan sonra silinir. Bu süre bitmeden giriş yaparsan silme işlemi iptal edilir.';

  @override
  String get dangerZoneDeleteNow => 'Şimdi sil';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Hesabın şimdi silinsin mi?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Hesabın hemen silinir ve geri getirilemez.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Plutonium aboneliğin Apple tarafından faturalandırılıyor. Hesabını silmek aboneliği iptal etmez, bu yüzden önce App Store\'da iptal et.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Plutonium aboneliğin Google Play tarafından faturalandırılıyor. Hesabını silmek aboneliği iptal etmez, bu yüzden önce Google Play\'de iptal et.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Hesabını devre dışı bırakırsan tüm oturumlardan çıkış yapılır. Tekrar giriş yaparak hesabını istediğin zaman yeniden etkinleştirebilirsin.';

  @override
  String get dangerZoneDeleteTitle => 'Hesabı sil';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Hesap silinemiyor';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Bu toplulukların sahibisin. Hesabını silmeden önce her birini sil veya başka bir üyeye devret.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Ayarlarını açmak için bir topluluğa dokun. “Topluluğu sil” en alttadır. Topluluğu devretmek için “Üyeler” bölümünü aç, bir üyeye dokun, profilindeki üç noktaya dokun ve “Sahipliği devret” seçeneğini seç.';

  @override
  String get claimAccountTitle => 'Hesabını sahiplen';

  @override
  String get claimAccountDescription =>
      'E-posta adresi ve şifre ekleyerek hesabını sahiplen. İşlemi bitirmeden önce e-posta adresini onaylamak için bir doğrulama kodu göndereceğiz.';

  @override
  String get claimAccountEmailLabel => 'E-posta';

  @override
  String get claimAccountPasswordLabel => 'Şifre';

  @override
  String get claimAccountSendCode => 'Kod gönder';

  @override
  String get claimAccountVerifyDescription =>
      'E-postanı doğrulamak için sana gönderdiğimiz kodu gir. Kod onaylandıktan sonra şifren ayarlanacak.';

  @override
  String get claimAccountSuccess => 'Hesap başarıyla sahiplenildi';

  @override
  String get genericError => 'Bir hata oluştu';

  @override
  String get networkErrorMessage =>
      'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get invalidCode => 'Geçersiz kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl önce',
      one: '1 yıl önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay önce',
      one: '1 ay önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '1 saat önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '1 dakika önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta önce',
      one: '1 hafta önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika sonra',
      one: '1 dakika sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat sonra',
      one: '1 saat sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün sonra',
      one: '1 gün sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta sonra',
      one: '1 hafta sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay sonra',
      one: '1 ay sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl sonra',
      one: '1 yıl sonra',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'az önce';

  @override
  String get authorizedAppsTitle => 'Yetkili uygulamalar';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Bu uygulamalara $productName hesabına erişim izni verildi.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Yetkili uygulama yok';

  @override
  String get authorizedAppsEmptyDescription =>
      'Hesabına erişmesi için henüz hiçbir uygulamaya yetki vermedin.';

  @override
  String get authorizedAppsLoadError => 'Yetkili uygulamalar yüklenemedi';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date tarihinde yetkilendirildi';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Verilen izinler';

  @override
  String get authorizedAppsRevoke => 'İptal et';

  @override
  String get authorizedAppsRevokeTitle => 'Uygulama erişimini iptal et';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return '$appName uygulamasının erişimini iptal etmek istediğinden emin misin? Bu uygulama artık hesabına erişemeyecek.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Temel profil bilgilerine (kullanıcı adı, avatar vb.) eriş';

  @override
  String get authorizedAppsScopeEmail => 'E-posta adresini görüntüle';

  @override
  String get authorizedAppsScopeGuilds =>
      'Üyesi olduğun toplulukları görüntüle';

  @override
  String get authorizedAppsScopeConnections => 'Bağlı hesaplarını görüntüle';

  @override
  String get authorizedAppsScopeBot =>
      'İstenen izinlerle bir topluluğa bot ekle';

  @override
  String get authorizedAppsScopeAdmin => 'Yönetici uç noktalarına eriş';

  @override
  String get applicationsTitle => 'Uygulamalar';

  @override
  String get applicationsCreate => 'Uygulama oluştur';

  @override
  String get applicationsCreateSubmit => 'Oluştur';

  @override
  String get applicationsCreateClaimTooltip =>
      'Uygulama oluşturmak için hesabını sahiplen.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Belgeleri oku ($domain)';
  }

  @override
  String get applicationsLoadError => 'Uygulamalar yüklenemedi';

  @override
  String get applicationsLoadErrorDescription =>
      'Bağlantını kontrol et ve tekrar dene.';

  @override
  String get applicationsEmptyTitle => 'Henüz uygulama yok';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName ile başlamak için ilk uygulamanı oluştur.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Oluşturulma tarihi: $date';
  }

  @override
  String get applicationsName => 'Uygulama adı';

  @override
  String get applicationsNameHint => 'Uygulamam';

  @override
  String get applicationsNameRequired => 'Uygulama adı gerekli';

  @override
  String get applicationsBackToList => 'Listeye geri dön';

  @override
  String get applicationsDetailLoadError => 'Bu uygulama yüklenemedi';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Tekrar dene veya uygulamalar listesine geri dön.';

  @override
  String get applicationsId => 'Uygulama kimliği';

  @override
  String get applicationsCopyId => 'Kimliği kopyala';

  @override
  String get applicationsSecretsTitle => 'Gizli anahtarlar ve belirteçler';

  @override
  String get applicationsSecretsDescription =>
      'Bunları güvende tut. Yeniden oluşturmak mevcut entegrasyonları bozar.';

  @override
  String get applicationsClientSecret => 'İstemci gizli anahtarı';

  @override
  String get applicationsBotToken => 'Bot belirteci';

  @override
  String get applicationsRegenerate => 'Yeniden oluştur';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'İstemci gizli anahtarı yeniden oluşturulsun mu?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Bot belirteci yeniden oluşturulsun mu?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Yeniden oluşturmak mevcut gizli anahtarı geçersiz kılar. Eski değeri kullanan tüm kodları güncelle.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Yeniden oluşturmak mevcut belirteci geçersiz kılar. Eski değeri kullanan tüm kodları güncelle.';

  @override
  String get applicationsClientSecretRegenerated =>
      'İstemci gizli anahtarı yeniden oluşturuldu. Eski gizli anahtarı kullanan tüm kodları güncelle.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot belirteci yeniden oluşturuldu. Eski belirteci kullanan tüm kodları güncelle.';

  @override
  String get applicationsRegenerateFailed =>
      'Gizli anahtar yeniden oluşturulamadı';

  @override
  String get applicationsInfoTitle => 'Uygulama bilgileri';

  @override
  String get applicationsInfoDescription =>
      'Temel ayarlar ve izin verilen yönlendirme URI\'leri.';

  @override
  String get applicationsPublicBot => 'Herkese açık bot';

  @override
  String get applicationsPublicBotDescription =>
      'Herkesin bu botu topluluklarına davet etmesine izin ver.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2 kod izni gerektir';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Bu botu davet ederken bir yönlendirme URI\'si ve yetkilendirme kodu gerektirir.';

  @override
  String get applicationsRedirectUris => 'Yönlendirme URI\'leri';

  @override
  String get applicationsAddRedirect => 'Yönlendirme ekle';

  @override
  String get applicationsDeleteRedirect => 'Yönlendirme URI\'sini sil';

  @override
  String get applicationsBotProfileTitle => 'Bot profili';

  @override
  String get applicationsBotProfileDescription =>
      'Botunun avatarı, etiketi ve zengin profil ayrıntıları.';

  @override
  String get applicationsBotAvatar => 'Bot avatarı';

  @override
  String get applicationsUsernameRequired => 'Kullanıcı adı gerekli';

  @override
  String get applicationsUsernameTooLong =>
      'Kullanıcı adı en fazla 32 karakter olmalı';

  @override
  String get applicationsUsernameInvalid =>
      'Kullanıcı adı yalnızca harf, rakam ve alt çizgi içerebilir';

  @override
  String get applicationsBotUsername => 'Bot kullanıcı adı';

  @override
  String get applicationsDiscriminator => 'Etiket';

  @override
  String get applicationsBotBio => 'Bot biyografisi';

  @override
  String get applicationsBotBioHint => 'Harika şeyler yapan yardımcı bir bot!';

  @override
  String get applicationsNoBotBanner => 'Bot afişi yok';

  @override
  String get applicationsFriendlyBot => 'Arkadaş canlısı bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Kullanıcıların manuel onay için bu bota arkadaşlık isteği göndermesine izin ver.';

  @override
  String get applicationsManualFriendApproval =>
      'Manuel arkadaş onayı gerektir';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Bu bota gelen arkadaşlık isteklerinin manuel olarak onaylanması gerekir.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL oluşturucu';

  @override
  String get applicationsOauthBuilderDescription =>
      'Kapsamlar ve izinlerle bir yetkilendirme URL\'si oluştur.';

  @override
  String get applicationsScopes => 'Kapsamlar';

  @override
  String get applicationsRedirectUri => 'Yönlendirme URI\'si';

  @override
  String get applicationsSelectRedirectUri => 'Yönlendirme URI\'si seç';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Bu bot OAuth2 kod izni gerektirdiğinden yönlendirme URI\'si zorunludur.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Yalnızca bot kapsamı kullanılmadığında yönlendirme URI\'si gereklidir.';

  @override
  String get applicationsBotPermissions => 'Bot izinleri';

  @override
  String get applicationsAuthorizeUrl => 'Yetkilendirme URL\'si';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Kapsamları seç (ve gerekirse yönlendirme URI\'sini)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Yetkilendirme URL\'sini kopyala';

  @override
  String get applicationsCopiedUrl => 'URL panoya kopyalandı';

  @override
  String get applicationsDangerTitle => 'Tehlike bölgesi';

  @override
  String get applicationsDangerSubtitle =>
      'Bu işlem geri alınamaz. Uygulamayı kaldırmak, botunu da siler.';

  @override
  String get applicationsDangerHelper =>
      'Uygulama ve kimlik bilgileri silindikten sonra kalıcı olarak kaldırılır.';

  @override
  String get applicationsDelete => 'Uygulamayı sil';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$name uygulamasını silmek istediğinden emin misin? Bu işlem geri alınamaz. Bot kullanıcısı dahil ilgili tüm veriler kalıcı olarak silinecek.';
  }

  @override
  String get applicationsDeleteFailed => 'Uygulama silinemedi';

  @override
  String get applicationsUpdated => 'Uygulama başarıyla güncellendi';

  @override
  String get applicationsNoChanges => 'Kaydedilecek değişiklik yok';

  @override
  String get applicationsSearchBots => 'Uygulamalar ve botlar';

  @override
  String get applicationsSearchBotsDescription =>
      'Hesabın için uygulama ve bot oluştur ve yönet';

  @override
  String get applicationsSearchInfoDescription =>
      'Uygulama temel bilgilerini ve yönlendirme URI\'lerini düzenle';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Bot avatarını, etiketini, biyografisini, afişini ve arkadaşlık isteği davranışını düzenle';

  @override
  String get applicationsSearchOauthDescription =>
      'Kapsamlar, yönlendirmeler ve bot izinleriyle bir yetkilendirme URL\'si oluştur';

  @override
  String get applicationsSearchSecretsDescription =>
      'İstemci gizli anahtarlarını ve bot belirteçlerini görüntüle ve yeniden oluştur';

  @override
  String get applicationsSearchBotsKeyword => 'Botlar';

  @override
  String get applicationsSearchDocumentation => 'Belgeler';

  @override
  String get blockedUsersTitle => 'Engellenen kullanıcılar';

  @override
  String get blockedUsersDescription =>
      'Engellenen kullanıcılar sana arkadaşlık isteği gönderemez veya direkt mesaj atamaz.';

  @override
  String get blockedUsersEmptyTitle => 'Engellenen kullanıcı yok';

  @override
  String get blockedUsersEmptyDescription => 'Henüz kimseyi engellemedin.';

  @override
  String get blockedUsersLoadError => 'Engellenen kullanıcılar yüklenemedi';

  @override
  String get blockedUsersUnblock => 'Engeli kaldır';

  @override
  String get blockedUsersUnblockTitle => 'Kullanıcının engelini kaldır';

  @override
  String blockedUsersUnblockDescription(String username) {
    return '$username kişisinin engelini kaldırmak istediğinden emin misin?';
  }

  @override
  String get blockedUsersCopyTag => 'Kullanıcı adını kopyala';

  @override
  String get blockedUsersCopyId => 'Kullanıcı kimliğini kopyala';

  @override
  String get userProfileLoadError => 'Profil yüklenemedi';

  @override
  String get userProfileLoading => 'Profil yükleniyor';

  @override
  String get userProfileRetry => 'Tekrar dene';

  @override
  String get userProfileMessage => 'Mesaj';

  @override
  String get userProfileVoiceCall => 'Sesli arama';

  @override
  String get userProfileVideoCall => 'Görüntülü arama';

  @override
  String get userProfileEditProfile => 'Profili düzenle';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName Çalışanı';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName Topluluk Ekibi';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName İş Ortağı';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName Hata Avcısı';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName abonesi (başlangıç: $date)';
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
    return '$date tarihinden beri $productName Visionary';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary kimliği #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Ortak arkadaşlar ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Ortak topluluklar ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Ortak arkadaşlar';

  @override
  String get userProfileMutualCommunitiesTitle => 'Ortak topluluklar';

  @override
  String get userProfileNoMutualFriends => 'Ortak arkadaş bulunamadı.';

  @override
  String get userProfileNoMutualCommunities => 'Ortak topluluk bulunamadı.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Takma ad: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM aç';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$username kişisini engelledin. Engelini kaldırmadığın sürece mesaj gönderemezsin.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Engeli kaldır';

  @override
  String get userProfileOpenDm => 'DM aç';

  @override
  String get userProfileNoteTitle => 'Not';

  @override
  String get userProfileNoteVisibility => '(yalnızca sen görebilirsin)';

  @override
  String get userProfileNoteSave => 'Kaydet';

  @override
  String get userProfileNoteDelete => 'Sil';

  @override
  String get userProfileMemberSince => 'Üye olma tarihi';

  @override
  String get userProfileAboutMe => 'Hakkımda';

  @override
  String get userProfileRoles => 'Roller';

  @override
  String get memberRoleAdd => 'Rol ekle';

  @override
  String memberRoleRemove(String roleName) {
    return '$roleName rolünü kaldır';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Bu kullanıcının bu toplulukta hiçbir rolü yok.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Henüz rol yok. Rolleri $rolesSettingsPath bölümünden ekle';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Kullanılabilir rol yok';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Şu anda bu toplulukta atayabileceğin rol bulunmuyor ancak yeni bir rolü $rolesSettingsPath bölümünde oluşturabilirsin.';
  }

  @override
  String get guildSettingsTitle => 'Topluluk ayarları';

  @override
  String get guildSettingsRolesTab => 'Roller';

  @override
  String get memberRolesConfirmOk => 'Tamam';

  @override
  String get userProfileLocalTime => 'Yerel saat';

  @override
  String get profileLocalTimeSettingsTitle => 'Profil yerel saati';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Saat dilimini bir kez ayarla, böylece yaz saati uygulaması değiştiğinde $productName UTC ofsetini güncel tutabilsin. Diğer kişiler yalnızca UTC ofsetini görebilir, tam saat dilimi tanımlayıcını değil.';
  }

  @override
  String get profileLocalTimeEditButton => 'Profil yerel saatini düzenle';

  @override
  String get profileLocalTimeTimezoneLabel => 'Saat dilimi';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Profil yerel saatin için UTC farkını hesaplarken $productName uygulamasının kullanacağı saat dilimini seç.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Saat dilimlerini ara';

  @override
  String get profileLocalTimeNotSet => 'Ayarlanmadı';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Diğer kişiler, yalnızca profil yerel saatini paylaşmayı seçtiğinde mevcut UTC farkını görebilir. $timezoneIdentifierExample gibi tam saat dilimi tanımlayıcını görmezler. $productName, bu tanımlayıcıyı yalnızca yaz saati değiştiğinde farkın otomatik olarak güncellenebilmesi için saklar.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Herkes';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Profilinin tamamını görüntüleyebilen herkesin yerel saatini görmesine izin ver';

  @override
  String get profileLocalTimePrivacyFriends => 'Arkadaşlar';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Arkadaşlarının yerel saatini görmesine izin ver';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Topluluk üyeleri';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Üyesi olduğun topluluklardaki üyelerin yerel saatini görmesine izin ver';

  @override
  String get userProfileSameTimeAsYou => 'Seninle aynı saat diliminde';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Senden $duration ileride';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Senden $duration geride';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '1 saat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '1 saat',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kullanıcı adını kopyala';

  @override
  String get userProfileCopyUserId => 'Kullanıcı kimliğini kopyala';

  @override
  String get userProfileViewMainProfile => 'Ana profili görüntüle';

  @override
  String get userProfileViewCommunityProfile => 'Topluluk profilini görüntüle';

  @override
  String get userProfileBlockUser => 'Kullanıcıyı engelle';

  @override
  String get userProfileUnblockUser => 'Kullanıcının engelini kaldır';

  @override
  String get userProfileRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get userProfileBlockConfirmTitle => 'Kullanıcıyı engelle';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$username kişisini engellemek istediğinden emin misin?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Kullanıcının engelini kaldır';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$username kişisinin engelini kaldırmak istediğinden emin misin?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$username kişisini arkadaşlıktan çıkarmak istediğinden emin misin?';
  }

  @override
  String get userProfileFailedSaveNote => 'Not kaydedilemedi';

  @override
  String get userProfileChangeNickname => 'Takma adı değiştir';

  @override
  String get userProfileKick => 'At';

  @override
  String get userProfileBan => 'Yasakla';

  @override
  String get userProfileTimeout => 'Zaman aşımı uygula';

  @override
  String get userProfileRemoveTimeout => 'Zaman aşımını kaldır';

  @override
  String get userProfileTransferOwnership => 'Sahipliği devret';

  @override
  String get userProfileReportMessage => 'Mesajı bildir';

  @override
  String get userProfileReportUserProfile => 'Profili bildir';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username kişisini mi atıyorsun?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$username kişisini atmak istediğinden emin misin? Yeni bir davetle tekrar katılabilir.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Zaman aşımı kaldırılsın mı?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Zaman aşımını kaldırmak, $username kişisinin tekrar mesaj göndermesine, tepki vermesine ve ses kanallarına katılmasına izin verir.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Sahiplik devredilsin mi?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Bu topluluğun sahipliği $username kişisine devredilsin mi? Bu işlem geri alınamaz ve tüm sahip ayrıcalıklarını kaybedersin.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username kişisini yasakla';
  }

  @override
  String get userProfileBanDurationLabel => 'Yasaklama süresi';

  @override
  String get userProfileBanCustomSecondsLabel => 'Özel süre (saniye)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min ile $max saniye arasında herhangi bir değer';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Mesaj geçmişini sil';

  @override
  String get userProfileBanDeleteNone => 'Hiçbirini silme';

  @override
  String get userProfileBanDelete24h => 'Son 24 saat';

  @override
  String get userProfileBanDelete7d => 'Son 7 gün';

  @override
  String get userProfileBanReasonLabel => 'Neden (isteğe bağlı)';

  @override
  String get userProfileBanReasonHint => 'Yasaklama nedenini gir';

  @override
  String get userProfileBanSubmit => 'Üyeyi yasakla';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username kişisine zaman aşımı uygula';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Zaman aşımı süresi';

  @override
  String get userProfileTimeoutSubmit => 'Üyeye zaman aşımı uygula';

  @override
  String get userProfileNicknameLabel => 'Takma ad';

  @override
  String get userProfileNicknameHint => 'Takma ad gir';

  @override
  String get userProfileNicknameSave => 'Kaydet';

  @override
  String userProfileKickSuccess(String username) {
    return '$username atıldı';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username yasaklandı';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username kişisine zaman aşımı uygulandı';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username kişisinin zaman aşımı kaldırıldı';
  }

  @override
  String get userProfileNicknameSuccess => 'Takma ad güncellendi';

  @override
  String get userProfileTransferSuccess => 'Sahiplik devredildi';

  @override
  String get durationPermanent => 'Kalıcı';

  @override
  String get duration60Seconds => '60 saniye';

  @override
  String get duration5Minutes => '5 dakika';

  @override
  String get duration10Minutes => '10 dakika';

  @override
  String get duration1Hour => '1 saat';

  @override
  String get duration12Hours => '12 saat';

  @override
  String get duration1Day => '1 gün';

  @override
  String get duration3Days => '3 gün';

  @override
  String get duration5Days => '5 gün';

  @override
  String get duration1Week => '1 hafta';

  @override
  String get duration2Weeks => '2 hafta';

  @override
  String get duration1Month => '1 ay';

  @override
  String get durationCustom => 'Özel…';

  @override
  String typingIndicatorOne(String name) {
    return '$name yazıyor...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 ve $name2 yazıyor...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 ve $name3 yazıyor...';
  }

  @override
  String get typingIndicatorMultiple => 'Birkaç kişi yazıyor...';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi yazıyor...',
      one: '$count kişi yazıyor...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Bir avuç klavye savaşçısı toplanıyor...';

  @override
  String get typingIndicatorSymphony =>
      'Bir tuş tıkırtısı senfonisi başlıyor...';

  @override
  String get typingIndicatorFiesta => 'Burada tam bir yazma şenliği var';

  @override
  String get typingIndicatorApocalypse =>
      'Vay canına, bir yazma kıyameti yaşanıyor';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Burada olmana sevindik, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Hoş geldin, $username! Kendini evinde hisset.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Merhaba, $username! İyi ki buradasın.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Merhaba, $username! Hazır olduğunda aramıza katıl.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Selam $username, seni burada görmek harika!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Selam, $username! Umarız keyifli vakit geçirirsin.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Selam $username, aramıza hoş geldin!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Geldiğine sevindik, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'İçeri buyur, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Hoş geldin, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Hoş geldin, $username! Aramıza katıldığın için mutluyuz.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Hoş geldin, $username! Burada iyi vakit geçirmeni dileriz.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Hoş geldin, $username! Bir sonraki sohbetin burada başlıyor.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Hoş geldin, $username. Seni aramızda görmek güzel.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Seni görmek ne güzel, $username! Hoş geldin.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Buradasın, $username! Aramıza katıldığına sevindik.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Aramıza katıldın, $username! Haydi başlayalım.';
  }

  @override
  String get relativeTimeShortNow => 'şimdi';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa',
      one: '1 sa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count g',
      one: '1 g',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
      one: '1 ay',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl',
      one: '1 yıl',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Cihazlarım';

  @override
  String get linkedDevicesDescription =>
      'Hesabına giriş yapılmış tüm cihazları gör. Tanımadığın oturumları kapat.';

  @override
  String get linkedDevicesCurrentDevice => 'Mevcut cihaz';

  @override
  String get linkedDevicesOtherDevices => 'Diğer cihazlar';

  @override
  String get linkedDevicesEnterSelection => 'Seçim moduna gir';

  @override
  String get linkedDevicesExitSelection => 'Seçim modundan çık';

  @override
  String get linkedDevicesSelectAll => 'Tümünü seç';

  @override
  String get linkedDevicesClearSelection => 'Seçimi temizle';

  @override
  String get linkedDevicesRevokeTooltip => 'Cihazın erişimini iptal et';

  @override
  String get linkedDevicesSignOutAll => 'Diğer tüm cihazlardan çıkış yap';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihazdan çıkış yap',
      one: '1 cihazdan çıkış yap',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihazdan çıkış yap',
      one: '1 cihazdan çıkış yap',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Diğer tüm cihazlardan çıkış yap';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu işlem, seçilen cihazlarda hesabından çıkış yapar. O cihazlarda tekrar giriş yapman gerekecek.',
      one:
          'Bu işlem, seçilen cihazda hesabından çıkış yapar. O cihazda tekrar giriş yapman gerekecek.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Bu işlem, seçilen cihazlarda hesabından çıkış yapar. O cihazlarda tekrar giriş yapman gerekecek.';

  @override
  String get linkedDevicesSignOutConfirm => 'Devam et';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Çıkış yapılan tüm cihazlarda tekrar giriş yapman gerekecek';

  @override
  String get linkedDevicesLoadErrorTitle => 'Ağ hatası';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Bağlanmakta sorun yaşıyoruz. Lütfen bağlantını kontrol et ve tekrar dene.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cihazların erişimi iptal edildi',
      one: 'Cihazın erişimi iptal edildi',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Çıkış yapılamadı. Tekrar dene.';

  @override
  String get linkedDevicesUnknownOs => 'Bilinmeyen işletim sistemi';

  @override
  String get linkedDevicesUnknownPlatform => 'Bilinmeyen platform';

  @override
  String get linkedDevicesViewDetails => 'Ayrıntıları görüntüle';

  @override
  String get linkedDevicesDetailsTitle => 'Cihaz ayrıntıları';

  @override
  String get linkedDevicesDetailsDevice => 'Cihaz';

  @override
  String get linkedDevicesDetailsClient => 'İstemci';

  @override
  String get linkedDevicesDetailsLocation => 'Konum';

  @override
  String get linkedDevicesDetailsIp => 'IP adresi';

  @override
  String get linkedDevicesDetailsLastUsed => 'Son kullanım';

  @override
  String get linkedDevicesCurrentSession => 'Mevcut oturum';

  @override
  String get linkedDevicesUnknown => 'Bilinmiyor';

  @override
  String get slowmodeStatusEnabled => 'Yavaş mod etkin';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Yavaş mod etkin ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Yavaş mod $durationLabel olarak ayarlandı, ancak muafsın.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Yavaş mod $durationLabel olarak ayarlandı. Başka bir mesaj göndermeden önce bekle.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Bu kanal için yavaş mod $durationLabel olarak ayarlandı.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count sn';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count dk';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count sa';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint => 'Bu kanalda mesaj gönderemezsin.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName ekibinden sistem duyuruları. Buradan yanıt veremezsin.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Bu toplulukta mesajlaşma geçici olarak duraklatıldı.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Zaman aşımındasın. Zaman aşımı süresi dolana kadar mesajlaşma, tepkiler ve sesli sohbet duraklatıldı.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Bu toplulukta mesaj göndermek için hesabını sahiplenmen gerekiyor.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Bu toplulukta mesaj göndermek için e-postanı doğrulaman gerekiyor.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Bu toplulukta mesaj göndermek için hesabın çok yeni.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Mesaj gönderebilmek için bu topluluğa yeterince uzun süredir üye değilsin.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-postayı doğrula';

  @override
  String get accountLimitedNotice =>
      'Hesabında mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postana göz at, seni tek bir kısa adım bekliyor.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS\'im gitmedi';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail adresine e-posta gönder, ekibimizden biri hesabını inceleyecek. Sana gönderdiğimiz e-postayı da yanıtlayabilirsin.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Bulunduğun ülke';

  @override
  String get messagingPausedHelpCopyDetails => 'Ayrıntıları kopyala';

  @override
  String get messagingPausedHelpEmailSupport => 'Desteğe e-posta gönder';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Hesap kimliği: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Kullanıcı adı: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Hesap oluşturma: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Ülke: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Bu dosyalar birlikte gönderilemeyecek kadar büyük';

  @override
  String get chatAttachmentDropToUpload => 'Yüklemek için dosyaları bırak';

  @override
  String get chatAttachmentDropToSend => 'Hemen göndermek için dosyaları bırak';

  @override
  String get voiceMessageTitle => 'Sesli mesaj';

  @override
  String get voiceMessageHoldHint =>
      'Kaydetmek için basılı tut. Silmek için çöp kutusuna sürükle, kilitlemek için yukarı kaydır veya göndermek için bırak.';

  @override
  String get voiceMessageDiscard => 'Sesli mesajı sil';

  @override
  String get voiceMessageSend => 'Sesli mesaj gönder';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kayıt başlatılamıyor. Mikrofon erişimine izin ver.';

  @override
  String get voiceMessageMicInUse =>
      'Sesli mesaj kaydetmek için sesli aramadan ayrıl.';

  @override
  String get voiceMessageRecordingFailed =>
      'Kayıt başarısız oldu. Tekrar dene.';

  @override
  String get voiceMessageSendFailed =>
      'Sesli mesaj gönderilemedi. Tekrar dene.';

  @override
  String get voiceMessagePlay => 'Oynat';

  @override
  String get voiceMessagePause => 'Duraklat';

  @override
  String get voiceMessageSeekForward => 'İleri sar';

  @override
  String get voiceMessageSeekBackward => 'Geri sar';

  @override
  String get chatAttachmentEditTitle => 'Eki düzenle';

  @override
  String get chatAttachmentFilenameLabel => 'Dosya adı';

  @override
  String get chatAttachmentDescriptionLabel => 'Açıklama';

  @override
  String get chatAttachmentDescriptionHint => 'İsteğe bağlı alternatif metin';

  @override
  String get chatAttachmentSpoilerLabel => 'Spoiler olarak işaretle';

  @override
  String get chatAttachmentRemove => 'Eki kaldır';

  @override
  String get chatAttachmentDownload => 'İndir';

  @override
  String get chatAttachmentDownloadedToast => 'Fotoğraflara kaydedildi';

  @override
  String get chatAttachmentDownloadFailedToast => 'Ek indirilemedi';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'Bu eki kaydetmek için $productName uygulamasının fotoğraf kütüphanene erişmesi gerekiyor.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Ekin süresi doldu';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Genişlet ($count satır)',
      one: 'Genişlet ($count satır)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Daralt ($count satır)',
      one: 'Daralt ($count satır)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Genişlet ($count satır)',
      one: 'Genişlet ($count satır)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Daralt ($count satır)',
      one: 'Daralt ($count satır)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count satır kaldı)',
      one: '... ($count satır kaldı)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count satır kaldı)',
      one: '... ($count satır kaldı)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Dosyanın tamamını görüntüle';

  @override
  String get chatTextualPreviewChangeLanguage => 'Dili değiştir';

  @override
  String get chatTextualPreviewSearchLanguage => 'Dil ara…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Sözdizimi vurgulama';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Sonuç bulunamadı';

  @override
  String get chatTextualPreviewMoreOptions => 'Diğer seçenekler';

  @override
  String get chatTextualPreviewWrapText => 'Metni kaydır';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Dosya satır içi önizleme için çok büyük (sınır $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Önizleme yüklenemedi.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Düz metin';

  @override
  String get chatTextualPreviewCopy => 'Kopyala';

  @override
  String get chatAttachmentSourceGallery => 'Galeri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Dosyalara göz at';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler\'ı göster';

  @override
  String get matureMediaRevealButton => 'Göster';

  @override
  String get matureMediaRevealLabel => 'Hassas medyayı göster';

  @override
  String get matureMediaAppLockedLabel =>
      'Hassas medya iPhone ve iPad\'de gizlidir.';

  @override
  String get matureMediaMinorLockedLabel => 'Hassas medya hesabın için gizli.';

  @override
  String get matureContentTitle => 'Yetişkin içerik';

  @override
  String get matureCommunityTitle => 'Yetişkinlere özel topluluk';

  @override
  String get matureCategoryTitle => 'Yetişkinlere özel kategori';

  @override
  String get matureChannelTitle => 'Yetişkinlere özel kanal';

  @override
  String get communityContentWarningTitle => 'Topluluk içeriği uyarısı';

  @override
  String get categoryContentWarningTitle => 'Kategori içeriği uyarısı';

  @override
  String get channelContentWarningTitle => 'Kanal içeriği uyarısı';

  @override
  String get defaultContentWarningBody => 'Bu hassas içerik barındırıyor.';

  @override
  String get matureCommunityBody =>
      'Bu topluluk yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureCategoryBody =>
      'Bu kategori yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureChannelBody =>
      'Bu kanal yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureVoiceChannelBody =>
      'Bu ses kanalı yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureLinkChannelBody =>
      'Bu bağlantı kanalı yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek içeriklere yönlendirebilir.';

  @override
  String get matureCommunityUnavailableBody =>
      'Bu yetişkinlere özel topluluk hesabın için kullanılamıyor.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Tarayıcında $webAddress adresinden veya masaüstü uygulamasından yaş kısıtlamalı toplulukları ve kanalları aç. Bunu yapana kadar bu topluluklar ve kanallar iOS uygulamasında gizli kalır.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Bu yetişkinlere özel kategori hesabın için kullanılamıyor.';

  @override
  String get matureChannelUnavailableBody =>
      'Bu yetişkinlere özel kanal hesabın için kullanılamıyor.';

  @override
  String get matureContentAppLockedBody =>
      'iPhone ve iPad\'de 18+ içerik kapalı. 18+ olarak işaretlenmiş toplulukları ve kanalları burada görüntülemek için Fluxer\'ı web\'de veya masaüstünde aç, ayarlarında “Gizlilik” bölümüne git ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini aç.';

  @override
  String get matureMessageHiddenPreview => '18+ kanaldaki mesaj';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer bu hesapta kullanılamıyor';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Hesabının paylaştığı yaş aralığı 13\'ün altında. Fluxer yalnızca 13 yaş ve üzerindeki kişiler içindir.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Google Hesabının paylaştığı yaş aralığı 13\'ün altında. Fluxer yalnızca 13 yaş ve üzeri kişiler içindir.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Apple Hesabındaki yaş aralığı 18\'in altında olduğu için yetişkin içerik kapalı kalır. Yaş aralığı bu cihazda kalır ve Fluxer\'a gönderilmez.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Google Hesabındaki yaş aralığı 18\'in altında olduğu için yetişkin içerik kapalı kalır. Yaş aralığı bu cihazda kalır ve Fluxer\'a gönderilmez.';

  @override
  String get matureMediaBlurSkipTitle =>
      '18+ kanallardaki görselleri ve videoları bulanıklaştırmadan göster';

  @override
  String get matureMediaBlurSkipBody =>
      'Bazı ülkelerde 18+ kanallardaki görsel ve videolar bulanık durur ve her birini göstermek için dokunman gerekir. Dokunmakla uğraşmamak için Apple Hesabındaki yaş aralığını paylaşabilirsin. Fluxer yaş aralığını yalnızca 18 veya üzeriyse alır. 18 yaş altı bir yaş aralığı bu cihazda kalır.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'Bazı ülkelerde 18+ kanallardaki görsel ve videolar bulanık durur ve her birini göstermek için dokunman gerekir. Dokunmakla uğraşmamak için Google Hesabındaki yaş aralığını paylaşabilirsin. Fluxer yaş aralığını yalnızca 18 veya üzeriyse alır. 18 yaş altı bir yaş aralığı bu cihazda kalır.';

  @override
  String get matureMediaBlurSkipHelpLink =>
      '18+ içerik hakkında daha fazla bilgi al';

  @override
  String get matureMediaBlurSkipButton => 'Yaş aralığını paylaş';

  @override
  String get matureMediaBlurSkipFailed =>
      'Fluxer yaş aralığını kullanamadı. Lütfen daha sonra tekrar dene.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google, Google Hesabındaki yaşı doğrulamadığı için Fluxer bu yaşı bulanıklığı kaldırmak için kullanamıyor. Yine de her görsele veya videoya dokunarak gösterebilirsin.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Google Hesabındaki yaş aralığını paylaşmak için Fluxer\'ın Google Play\'den yüklenmiş olması gerekir.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'Google Play\'in yaş aralığını paylaşabilmesi için bir adım daha gerekiyor. Bu adımı tamamlamak için Play Store\'u aç, sonra geri dönüp \"Yaş aralığını paylaş\" düğmesine tekrar bas.';

  @override
  String get communityAdultsOnlyMessage =>
      'Bu topluluk yalnızca yetişkinlere yöneliktir.';

  @override
  String get ageRangeUnlockDeclined =>
      'Yaş aralığı paylaşılmadığı için 18+ kanallardaki görseller ve videolar başta bulanık görünmeye devam eder. Yine de her birine dokunarak gösterebilirsin.';

  @override
  String get ageRangeUnlockUnavailableGoogle =>
      'Google Play bu cihazda yaş aralığını paylaşamadı. Play Store\'un ve Google Play hizmetlerinin güncel olduğunu kontrol et, ardından tekrar dene.';

  @override
  String get ageRangeUnlockNotNeeded =>
      'Bulunduğun yerde 18+ kanallardaki görseller ve videolar başta bulanık görünmez, bu yüzden yaş aralığını paylaşman gerekmez.';

  @override
  String get ageRangeUnlockDeviceNotTrusted =>
      'Google Play bu cihazı doğrulayamadığı için Fluxer bu cihazdan alınan yaş aralığını kullanamıyor. Bu durum, Play Protect sertifikası olmayan cihazlarda yaşanabilir.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Fluxer yaş aralığını kullanabilmeden önce hesabının bir doğum tarihine ihtiyacı var.';

  @override
  String get matureContentProceedButton => 'Devam et';

  @override
  String get matureContentUnderstandButton => 'Anladım';

  @override
  String get matureContentOpenLinkButton => 'Bağlantıyı aç';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Arkadaşlardan gelen direkt mesajlar';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Diğer kişilerden gelen direkt mesajlar';

  @override
  String get sensitiveContentGuildLabel => 'Topluluk kanallarındaki mesajlar';

  @override
  String get sensitiveContentFilterShow => 'Göster';

  @override
  String get sensitiveContentFilterBlur => 'Bulanıklaştır';

  @override
  String get sensitiveContentFilterBlock => 'Engelle';

  @override
  String get sensitiveContentResetButton => 'Sıfırla';

  @override
  String get sensitiveContentSaveButton => 'Kaydet';

  @override
  String get sensitiveContentAppLockedHint =>
      'Burada “Göster” seçeneğini seçmek için Fluxer\'ı web\'de veya masaüstünde aç, ayarlarında “Gizlilik” bölümüne git ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini aç.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya yükleniyor',
      one: '1 dosya yükleniyor',
    );
    return '$_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '$date tarihinde sona eriyor';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$start ile $end arasında sona eriyor';
  }

  @override
  String get connectionsTitle => 'Bağlantılar';

  @override
  String connectionsDescription(String productName) {
    return 'Harici hesapları ve alan adlarını $productName profiline bağla. Doğrulanmış bağlantılar profilinde başkalarına gösterilir.';
  }

  @override
  String get connectionsEmptyTitle => 'Henüz bağlantı yok';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Profilinde göstermek için Bluesky hesabını bağla veya alan adı sahipliğini doğrula.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Profilinde göstermek için alan adı sahipliğini doğrula.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Alan adı';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky bağlantısı ekle';

  @override
  String get connectionsAddDomainAriaLabel => 'Alan adı bağlantısı ekle';

  @override
  String get connectionEdit => 'Düzenle';

  @override
  String get connectionRemove => 'Kaldır';

  @override
  String get connectionVerifiedLabel => 'Bu bağlantı doğrulandı.';

  @override
  String get connectionUnverifiedLabel => 'Bu bağlantı doğrulanmadı.';

  @override
  String get connectionAddTitle => 'Bağlantı ekle';

  @override
  String get connectionTypeLabel => 'Bağlantı türü';

  @override
  String get connectionHandleLabel => 'Kullanıcı adı';

  @override
  String get connectionDomainLabel => 'Alan adı';

  @override
  String get connectionHandlePlaceholder => 'kullaniciadi.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'ornek.com';

  @override
  String get connectionAlreadyExists => 'Bu bağlantı zaten mevcut.';

  @override
  String get connectionConnectBluesky => 'Bluesky ile bağlan';

  @override
  String get connectionContinue => 'Devam et';

  @override
  String get connectionVerifyTitle => 'Bağlantıyı doğrula';

  @override
  String get connectionVerifyInstructions =>
      'Alan adı sahipliğini kanıtlamak için aşağıdaki kaydı kullan.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT kaydı';

  @override
  String get connectionDnsHostLabel => 'Ana bilgisayar';

  @override
  String get connectionDnsValueLabel => 'Değer';

  @override
  String get connectionCopyHost => 'Ana bilgisayarı kopyala';

  @override
  String get connectionCopyValue => 'Değeri kopyala';

  @override
  String get connectionCopied => 'Kopyalandı!';

  @override
  String get connectionTokenFileTitle => 'Belirteç dosyasını sun';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification** dosyasını indirip **.well-known** klasörüne yerleştir, böylece alan adını doğrulayabiliriz.';

  @override
  String get connectionTokenFileDownload =>
      'fluxer-verification dosyasını indir';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Dosya, **$dnsUrl** adresinden alacağımız doğrulama belirtecini içerir.';
  }

  @override
  String get connectionSaveTokenDialogTitle =>
      'fluxer-verification dosyasını kaydet';

  @override
  String get connectionVerifyButton => 'Doğrula';

  @override
  String get connectionBack => 'Geri';

  @override
  String get connectionEditTitle => 'Bağlantıyı düzenle';

  @override
  String get connectionEditDescription =>
      'Bu bağlantıyı profilinde kimlerin görebileceğini seç.';

  @override
  String get connectionVisibilityEveryone => 'Herkes';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Bu bağlantıyı profilinde herkesin görmesine izin ver';

  @override
  String get connectionVisibilityFriends => 'Arkadaşlar';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Arkadaşlarının bu bağlantıyı görmesine izin ver';

  @override
  String get connectionVisibilityCommunityMembers => 'Topluluk üyeleri';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Üyesi olduğun topluluklardaki üyelerin bu bağlantıyı görmesine izin ver';

  @override
  String get connectionRemoveTitle => 'Bağlantıyı kaldır';

  @override
  String get connectionRemoveDescription =>
      'Bu bağlantıyı kaldırmak istediğinden emin misin? Bu işlem geri alınamaz.';

  @override
  String get connectionRemoveConfirm => 'Kaldır';

  @override
  String get connectionsLoadError => 'Bağlantılar yüklenemedi';

  @override
  String get connectionsReorderError => 'Sıralama güncellenemedi';

  @override
  String get connectionInitiateFailed =>
      'Doğrulama başlatılamadı. Tekrar dene.';

  @override
  String get connectionVerifyFailed =>
      'Doğrulanamadı. DNS kaydını kontrol et ve tekrar dene.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Bluesky yetkilendirmesi başlatılamadı.';

  @override
  String get connectionUpdateFailed => 'Bağlantı güncellenemedi';

  @override
  String get connectionRemoveFailed => 'Bağlantı kaldırılamadı';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification kaydedildi';

  @override
  String get connectionTokenSaveFailedToast => 'Dosya kaydedilemedi';

  @override
  String get connectionEnterHandle => 'Bir Bluesky kullanıcı adı gir.';

  @override
  String get connectionEnterDomain => 'Bir alan adı gir.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Profilinde göstermek için hesaplarını bağla veya alan adı sahipliğini doğrula.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return '$providerName bağlantısı ekle';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return '$providerName ile bağlan';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName tarayıcında açılır. Hesabını bağlamak için orada giriş yap.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return '$providerName yetkilendirmesi başlatılamadı.';
  }

  @override
  String get connectionUnavailable => 'Artık kullanılamıyor';

  @override
  String get lookAndFeelThemeSectionTitle => 'Tema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Sistem, koyu, kömür veya açık görünüm arasında seçim yap.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Yüksek dinamik aralık';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'HDR görsellerin HDR özellikli monitörlerde nasıl gösterileceğini kontrol et.';

  @override
  String get lookAndFeelHdrFullName => 'Tam dinamik aralık';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR görselleri tam parlaklık ve renk aralığında göster.';

  @override
  String get lookAndFeelHdrStandardName => 'Standart aralık';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR görselleri ton eşlemesiyle standart aralığa dönüştürür ve en yüksek parlaklığı azaltır.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Yüksek dinamik aralıklı ekran modu';

  @override
  String get lookAndFeelThemeDark => 'Koyu tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Koyu (eski) tema';

  @override
  String get lookAndFeelThemeCoal => 'Kömür teması';

  @override
  String get lookAndFeelThemeLight => 'Açık tema';

  @override
  String get lookAndFeelThemeSystem => 'Sistem teması';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Temayı tüm cihazlarda eşitle';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Etkinleştirildiğinde, tema değişiklikleri tüm cihazlarına eşitlenir. Devre dışı bırakıldığında, bu cihaz kendi tema ayarını kullanır.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Sistem teması, bu cihazdaki sistem tercihini izlemek için eşitlemeyi otomatik olarak devre dışı bırakır.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Material You renklerini kullan';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Temayı cihazının sistem renkleriyle renklendir.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Tema hesabına eşitlenemedi. Lütfen tekrar dene.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Tema renkleri';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Bu cihaz için tema renklerini tek tek özelleştir.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode düzenleniyor';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme Studio eşitlemesi';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Theme Studio renklerini kullan';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Açıkken, masaüstündeki Theme Studio\'da yapılan renk değişiklikleri bu cihazda da uygulanır. Kapalıyken bu cihaz kendi renklerini korur.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Renk değişikliklerini Theme Studio\'ya gönder';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Açıkken, burada değiştirdiğin renkler diğer cihazlarındaki Theme Studio ile eşitlenir. Kapalıyken masaüstündeki Theme Studio kendi renklerini korur.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Masaüstündeki Theme Studio renk değişiklikleri bu cihazda uygulanmayacak.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Temel renkler';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ayarlı bir sohbet duvar kağıdın varsa bu rengi görmezsin.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode için tüm renkleri sıfırla';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Tema renkleri sıfırlansın mı?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Bu işlem, bu cihazda $mode için özel renk ayarlarını kaldırır.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marka ve düğmeler';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Sohbet ve mesajlar';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Kenar çubukları ve gezinme';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Metin';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Üst bilgiler';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Durum';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Gömülü içerikler ve bahsetmeler';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Vurgular ve uyarılar';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Yüzeyler ve kontroller';

  @override
  String get lookAndFeelChatFontScalingTitle =>
      'Sohbet yazı tipi ölçeklendirmesi';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Sohbet alanındaki yazı tipi boyutunu ayarla.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Sohbet yazı tipi boyutu';

  @override
  String get lookAndFeelAppZoomTitle => 'Uygulama yakınlaştırma düzeyi';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Uygulamanın yakınlaştırma düzeyini ayarla.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Sohbet duvar kağıdı';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Sohbet için bir arka plan seç. Bu ayar bu cihazda kalır.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Bu ayar bu cihazda kalır';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Sohbet duvar kağıdı yalnızca bu cihazda kaydedilir ve diğer cihazlarla eşitlenmez.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Varsayılan';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Özel görsel';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Yıldız alanı';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Renk $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradyan $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Duvar kağıdını karart';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Bu görsel duvar kağıdı olarak ayarlanamadı.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Mesajlar';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Sohbet kanallarında mesajların nasıl görüntüleneceğini seç.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Mesaj grupları arası boşluk';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value piksel';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Mesaj görüntüleme modu';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Rahat';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Mesajlar arasında net görsel ayrım sağlayan geniş düzen.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Kompakt';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Minimum boşlukla görünen mesaj sayısını en üst düzeye çıkarır.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Kullanıcı avatarlarını gizle';

  @override
  String get lookAndFeelInterfaceTitle => 'Arayüz';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Arayüz öğelerini ve davranışlarını özelleştir.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Kanal listesi yazma göstergeleri';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Bir kanalda biri yazarken kanal listesinde yazma göstergelerinin nasıl görüneceğini seç.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Yazıyor göstergesi + avatarlar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Kanal listesinde kullanıcı avatarlarıyla yazıyor göstergesini göster';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Yalnızca yazıyor göstergesi';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Yalnızca yazıyor göstergesini göster (avatarsız)';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Gizli';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Kanal listesinde yazıyor göstergesini gösterme';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Seçili kanalda yazmayı göster';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Devre dışı bırakıldığında (varsayılan), yazma göstergeleri şu anda görüntülediğin kanalda görünmez.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'genel';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Klavye ipuçları';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Klavye kısayolu ipuçlarının araç ipuçlarında görünüp görünmeyeceğini kontrol et.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Araç ipuçlarında klavye ipuçlarını gizle';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Etkinleştirildiğinde, kısayol rozetleri araç ipucu açılır pencerelerinde gizlenir.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Topluluk listesi';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Direkt mesajların ve toplulukların kenar çubuğunda nasıl davranacağını yapılandır.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count topluluğa bir bağlantı sorunu nedeniyle geçici olarak ulaşılamıyor.',
      one:
          '1 topluluğa bir bağlantı sorunu nedeniyle geçici olarak ulaşılamıyor.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Topluluk geçici olarak kullanılamıyor';

  @override
  String get guildUnavailableDescription =>
      'Bir şeyler ters gitti. Üzerinde çalışıyoruz.';

  @override
  String get guildNotFoundTitle => 'Aradığın topluluk bu değil.';

  @override
  String get guildNotFoundDescription =>
      'Aradığın topluluk silinmiş olabilir veya erişim iznin olmayabilir.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName şu anda yalnızca $productName personeline açık';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'geçici olarak kullanılamıyor';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM\'leri klasöre daralt';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Etkinleştirildiğinde, topluluk listesindeki okunmamış DM\'ler $productName düğmesindeki bir klasöre daraltılır. Klasörü genişletmek veya daraltmak için DM\'ler sayfasındayken $productName düğmesine tıkla.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Toplulukları son kanalında aç';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Bir topluluğa dokunduğunda doğrudan orada son görüntülediğin kanala gidersin. Kanal listesini görmek için sağa kaydır.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanal listesi';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kanal listelerindeki sessize alınmış kanallar için okunmamış gösterge davranışını kontrol et.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Sessize alınmış kanallarda okunmamış göstergesini göster';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Etkinleştirildiğinde, sessize alınmış kanallar sol tarafta soluk bir okunmamış göstergesi gösterir. Bahsetmeler bu ayardan bağımsız olarak görünmeye devam eder.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Şu an aktif';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Şu an aktif bölümünün uygulama genelinde nasıl görüneceğini kontrol et.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Ana ekranda şu an aktif bölümünü göster';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Sesli sohbette aktif olan arkadaşları öne çıkarmak için ana ekranda şu an aktif bölümünü göster. Bir önizleme, kanal bağlamı, kimlerin zaten orada olduğunu ve hızlıca katılmanın bir yolunu göreceksin.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favori kanallar';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Uygulama genelinde favorilerin görünürlüğünü kontrol et.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favori kanalları göster';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Etkinleştirildiğinde, kanalları favorilerine ekleyebilirsin ve bunlar favoriler bölümünde görünür. Devre dışı bırakıldığında, favorilerle ilgili tüm kullanıcı arayüzü öğeleri (düğmeler, menü öğeleri) gizlenir. Mevcut favorilerin korunur.';

  @override
  String get favoritesEmptyTitle => 'Henüz favori kanal yok';

  @override
  String get favoritesEmptyDescription =>
      'Kanalları sohbet başlığından yıldızlayarak burada tut.';

  @override
  String get favoritesWelcomeTitle => 'Favori kanallara hoş geldin';

  @override
  String get favoritesWelcomeDescription =>
      'Sevdiğin kanallara, DM\'lere ve gruplara hızlı erişim için kişisel alanın. Buraya eklemek için herhangi bir kanaldaki yıldıza bas.';

  @override
  String get favoritesWelcomeTip =>
      'Sana göre değil mi? İstediğin zaman kapat.';

  @override
  String get favoritesDisableButton => 'Favori kanalları gizle';

  @override
  String get favoritesAddedToast => 'Favori kanallara eklendi';

  @override
  String get favoritesRemovedToast => 'Favori kanallardan kaldırıldı';

  @override
  String get favoritesHiddenToast => 'Favori kanallar gizlendi';

  @override
  String get favoritesMute => 'Favori kanalları sessize al';

  @override
  String get favoritesUnmute => 'Favori kanalları sessizden çıkar';

  @override
  String get favoritesHeaderMenu => 'Favori kanallar menüsünü aç';

  @override
  String get favoritesCreateCategory => 'Kategori oluştur';

  @override
  String get favoritesCategoryNameLabel => 'Kategori adı';

  @override
  String get favoritesHideMutedChannels => 'Sessize alınmış kanalları gizle';

  @override
  String get favoritesShowMutedChannels => 'Sessize alınmış kanalları göster';

  @override
  String get favoritesSetNickname => 'Takma ad belirle';

  @override
  String get favoritesNicknameLabel => 'Takma ad';

  @override
  String get favoritesSaveNickname => 'Takma adı kaydet';

  @override
  String get favoritesMoveToCategory => 'Kategoriye taşı';

  @override
  String get favoritesUncategorized => 'Kategorisiz';

  @override
  String get favoritesOtherCategory => 'Diğer';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Favori kanalları gizle';

  @override
  String get favoritesHideConfirmDescription =>
      'Bu işlem, düğmeler ve menü öğeleri dahil olmak üzere favorilerle ilgili tüm kullanıcı arayüzü öğelerini gizler. Mevcut favorilerin korunur ve Ayarlar > Gelişmiş > Görünüm bölümünden istediğin zaman yeniden etkinleştirebilirsin.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direkt mesaj';

  @override
  String get messagesMediaDisplayGroupTitle => 'Görünüm';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Mesajların, medyaların ve diğer içeriklerin nasıl görüntüleneceğini kontrol et.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medya';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Medya boyutu tercihlerini ve düğmelerini özelleştir.';

  @override
  String get messagesMediaInputGroupTitle => 'Giriş';

  @override
  String get messagesMediaInputGroupDescription =>
      'Mesaj girdi ayarlarını özelleştir.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Kenar çubuğu';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Topluluk kenar çubuğunun nasıl görüntüleneceğini yapılandır.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sessize alınmış kanalları varsayılan olarak gizle';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Yeni topluluklara katıldığında kenar çubuğundaki sessize alınmış kanalları otomatik olarak gizle';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlensin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Katıldığın yeni topluluklarda sessize alınmış kanallar otomatik olarak gizlenecek. Bu ayarı mevcut tüm topluluklarına da uygulamak ister misin?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlenmesin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Katıldığın yeni topluluklarda artık sessize alınmış kanallar otomatik olarak gizlenmeyecek. Mevcut tüm topluluklarındaki sessize alınmış kanalları da göstermek ister misin?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Tüm topluluklara uygula';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Tüm topluluklarda göster';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Yalnızca yeni topluluklar';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medya gösterimi';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Görsellerin, videoların ve diğer medyaların nasıl gösterileceğini kontrol et. Tüm medya yeniden boyutlandırılır ve dönüştürülür. Önizlemeye sıkıştırılamayan aşırı büyük dosyalar, bu ayarlardan bağımsız olarak gömülü gösterilmez.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Sohbete bağlantı olarak gönderildiğinde';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Doğrudan $productName uygulamasına yüklendiğinde';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Bağlantı önizlemeleri';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Web sitesi bağlantılarının sohbet içinde nasıl önizleneceğini kontrol et';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Gömülü içerikleri göster ve web sitesi bağlantılarını önizle';

  @override
  String get messagesMediaReactionsSectionTitle => 'Tepkiler';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Mesajlardaki emoji tepkilerini yapılandır';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Mesajlarda emoji tepkilerini göster';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoiler içeriği';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Spoiler içeriğin nasıl görüntüleneceğini kontrol et';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Spoiler içeriği göster';

  @override
  String get messagesMediaSpoilersOnClickName => 'Tıklayınca';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Tıklandığında spoiler içeriğini göster';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'Yönettiğim kanallarda';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '\"Mesajları yönet\" iznin olan kanallarda spoiler içeriği her zaman göster';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Her zaman';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoiler içeriğini her zaman göster';

  @override
  String get messagesMediaSizeSectionTitle => 'Medya boyutu tercihleri';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Gömülü ve eklenmiş medyanın maksimum görüntüleme boyutunu özelleştir. Daha küçük boyutlar daha az ekran alanı kullanırken, daha büyük boyutlar daha fazla ayrıntı gösterir.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Bağlantılardan gelen medya (gömülü)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Yüklenen ekler';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Daha küçük medya boyutu';

  @override
  String get messagesMediaSizeComfortableName => 'Rahat (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Daha fazla ayrıntıya sahip daha büyük medya boyutu';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF davranışı';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Sohbete GIF\'lerin nasıl ekleneceğini kontrol et';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kamera yüklemeleri';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Uygulama içi kamerayla çekilen fotoğraf ve videoların cihazında saklanıp saklanmayacağını seç';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Cihaza kaydet';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'İfade otomatik tamamlama (iki nokta üst üste otomatik tamamlama)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'İki nokta üst üste yazdığında ifade otomatik tamamlamada neyin görüneceğini kontrol et. Hangi önerilerin görüneceğini tercihlerine göre özelleştir.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'İfade otomatik tamamlama özelliğinde varsayılan emojileri göster';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'İfade otomatik tamamlama özelliğinde özel emojileri göster';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'İfade otomatik tamamlama özelliğinde çıkartmaları göster';

  @override
  String get accessibilitySaturationTitle => 'Doygunluk';

  @override
  String get accessibilityVisualGroupTitle => 'Görsel';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Bağlantıların her zaman altını çiz';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Görsellerde alternatif metni göster';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Mevcut olduğunda görsellerin altında alternatif metni göster.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Üstü çizili metni soluklaştır';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM mesaj önizlemeleri';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DM mesaj önizleme modu';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tüm mesajlar';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Tüm DM sohbetleri için mesaj önizlemelerini göster';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Yalnızca okunmamış DM\'ler';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Yalnızca okunmamış mesajları olan DM\'ler için mesaj önizlemelerini göster';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Yok';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DM listesinde mesaj önizlemelerini gösterme';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Ekran okuyucu';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return '$productName uygulamasının ekran okuyucularla nasıl çalışacağını kontrol et.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Yeni mesajları duyur';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Ekran okuyucuların açık kanala yeni mesajlar geldiğinde bunları duyurmasını sağla. Bildirim sesleri etkilenmez.';

  @override
  String get accessibilityTtsGroupTitle => 'Metin okuma';

  @override
  String get accessibilityTtsGroupDescription =>
      'Konuşulan metin için bir hız seç.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'Konuşma oynatma hızı';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Örnek oynat';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Örneği durdur';

  @override
  String get accessibilityPreviewButtonLabel => 'Önizleme düğmesi';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Bağlantılar şu şekilde görünür: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Önizleme kullanıcısı';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klavye';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Sohbet metin alanında odak halkasını göster';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc tuşu klavye modundan çıkar';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Bağlam menüsü kısayollarını göster';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Aramaları başlatmadan önce onayla';

  @override
  String get accessibilityAnimationGroupTitle => 'Animasyon';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Azaltılmış hareket açık, bu nedenle içerik animasyonları varsayılan olarak duraklatıldı. Yine de oynatmaya devam etmek için bunlardan herhangi birini tekrar açabilirsin.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Hareketli emojileri oynat';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIF\'leri otomatik oynat';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productName odaklandığında GIF\'leri otomatik oynat';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Azaltılmış harekete rağmen oynatılıyor.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Azaltılmış hareket nedeniyle duraklatıldı. Hareketli emojilerin oynatılmaya devam etmesi için aç.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Azaltılmış hareket nedeniyle duraklatıldı. GIF\'lerin oynatılmaya devam etmesi için aç.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Çıkartma animasyonları';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Çıkartma animasyonu tercihi';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Her zaman canlandır';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Çıkartmalar her zaman hareketli olur';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Etkileşimde canlandır';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Çıkartmalar, üzerlerine bastığında hareket eder';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Çıkartmalar, üzerlerine geldiğinde veya onlarla etkileşim kurduğunda hareket eder';

  @override
  String get accessibilityStickerNeverAnimateName => 'Asla canlandırma';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Çıkartmalar asla hareket etmez';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Azaltılmış harekete rağmen her zaman oynatılıyor.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Azaltılmış hareket, çıkartmaların yalnızca etkileşim üzerine canlanmasını sağlar. Geçersiz kılmak için her zaman canlandır seçeneğini belirle.';

  @override
  String get accessibilityMotionGroupTitle => 'Hareket';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Azaltılmış hareket ayarını sistemle eşitle';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Bu cihazın sistem azaltılmış hareket tercihini kullan veya aşağıdan özelleştir.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Hareketi azalt';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Pencere odakta değilken bile tam etkileşimde kal';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Pencere odakta değilken bile üzerine gelme efektlerini ve mesaj eylem düğmelerini çalışır durumda tut.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Animasyonları ve geçişleri devre dışı bırak. Şu anda sistem ayarın tarafından kontrol ediliyor.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Uygulama genelindeki animasyonları ve geçişleri devre dışı bırak.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Hareketli emojiler, GIF\'ler ve çıkartmalar Animasyon sekmesinde senin kontrolünde kalır.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Arama başlatılsın mı?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Bu aramayı başlatmak istediğinden emin misin?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Aramayı başlat';

  @override
  String get accessibilityTtsSampleDescription =>
      'Seçtiğin hızda okunan örnek satırı dinle.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktor, ben gelecekten geliyorum. Senin icat ettiğin bir zaman makinesiyle buraya geldim. Şimdi, 1985 yılına geri dönmek için yardımına ihtiyacım var.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Bu cihazda konuşma sentezi kullanılamıyor.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Konuşma oynatılamadı. Tekrar dene veya ses çıkışının çalıştığından emin ol.';

  @override
  String get ttsSubstitutionUnknownUser => 'bilinmeyen kullanıcı';

  @override
  String get ttsSubstitutionUnknownRole => 'bilinmeyen rol';

  @override
  String get ttsSubstitutionUnknownChannel => 'bilinmeyen kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'kod bloğu';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '$emojiName emojisi';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '$commandName komutu';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName şunu dedi: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName kişisine yanıt olarak, $authorName şunu dedi: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'bir çıkartma gönderdi';

  @override
  String get ttsSentAttachment => 'bir ek gönderdi';

  @override
  String ttsSentAttachments(int count) {
    return '$count ek gönderdi';
  }

  @override
  String get ttsSentEmbed => 'gömülü içerik gönderdi';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author $summary gönderdi';
  }

  @override
  String get dmListSentAnAttachment => 'Bir ek gönderdi';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username bu kanala bir mesaj sabitledi.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username, $userName kişisini gruba ekledi.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username gruba birini ekledi.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username gruptan ayrıldı.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username, $userName kişisini gruptan çıkardı.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username gruptan birini çıkardı.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username kanalın adını $newName olarak değiştirdi.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username kanal adını değiştirdi.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username kanal simgesini değiştirdi.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username bir arama başlattı.';
  }

  @override
  String get systemCallJoinTheCall => 'Aramaya katıl';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username, $duration süren bir arama başlattı.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$username adlı kişiden gelen ve $duration süren bir aramayı kaçırdın.';
  }

  @override
  String systemCallMissed(String username) {
    return '$username adlı kişiden gelen bir aramayı kaçırdın.';
  }

  @override
  String get systemCallDurationFewSeconds => 'birkaç saniye';

  @override
  String get systemCallDurationMinute => 'bir dakika';

  @override
  String get systemCallDurationOneYear => '1 yıl';

  @override
  String get systemCallDurationOneMonth => '1 ay';

  @override
  String get systemCallDurationOneWeek => '1 hafta';

  @override
  String get systemCallDurationOneDay => '1 gün';

  @override
  String get systemCallDurationOneHour => '1 saat';

  @override
  String systemCallDurationYears(int count) {
    return '$count yıl';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count ay';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count hafta';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count gün';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count saat';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count dakika';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Bu mesajı görüntülemek için $productName uygulamasını güncelle.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Ses bağlantısı onayı';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu ses kanalına zaten $count başka cihazdan bağlısın. Ne yapmak istersin?',
      one:
          'Bu ses kanalına zaten 1 başka cihazdan bağlısın. Ne yapmak istersin?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Bu ses kanalında izin verilen $limit bağlantının hepsini zaten kullanıyorsun. Bu cihaza geç veya iptal et.',
      one:
          'Bu ses kanalında izin verilen tek bağlantıyı zaten kullanıyorsun. Bu cihaza geç veya iptal et.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Bu cihaza geç';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Sadece katıl (diğer bağlantıları koru)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Hiçbir şey yapma, katılmak istemiyorum';

  @override
  String get voiceJoinFailedTitle => 'Sesli sohbete katılınamadı';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Diğer cihazlarının bağlantısı kesilemedi. Birazdan tekrar dene.';

  @override
  String get voiceChannelJoin => 'Ses kanalına katıl';

  @override
  String get voiceCallJoin => 'Aramaya katıl';

  @override
  String get voiceChannelJoinConnect => 'Sesli sohbete bağlan';

  @override
  String get voiceChannelNoConnectPermission =>
      'Bu ses kanalına katılma iznin yok';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceChannelE2eeBroken =>
      'Bu ses kanalında desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceCallE2eeBroken =>
      'Bu aramada desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Bu şifreli aramaya katılmadan önce bu istemci güncellenmelidir.';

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
      'Mikrofonun başlatılamadı. Hâlâ aramadasın.';

  @override
  String get voiceChannelStatusConnecting => 'Bağlanıyor…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobil cihaz';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Masaüstü cihaz';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Topluluk tarafından susturuldu';

  @override
  String get voiceParticipantTooltipMuted => 'Mikrofon kapalı';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Topluluk tarafından sağırlaştırıldı';

  @override
  String get voiceParticipantTooltipDeafened => 'Sağırlaştırıldı';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Bağlantı: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katılımcı',
      one: '1 katılımcı',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Ayrıl';

  @override
  String get voiceControlMute => 'Mikrofonu kapat';

  @override
  String get voiceControlUnmute => 'Mikrofonu aç';

  @override
  String get voiceControlDeafen => 'Sağırlaştır';

  @override
  String get voiceControlUndeafen => 'Sağırlaştırmayı kaldır';

  @override
  String get voiceControlVideo => 'Video';

  @override
  String get voiceControlMoreOptions => 'Diğer seçenekler';

  @override
  String get voiceControlInputSettings => 'Giriş ayarları';

  @override
  String get voiceControlOutputSettings => 'Çıkış ayarları';

  @override
  String get voiceControlCameraSettings => 'Kamera ayarları';

  @override
  String get voiceControlScreenShareSettings => 'Ekran paylaşımı ayarları';

  @override
  String get voiceControlStartScreenShare => 'Ekranını paylaş';

  @override
  String get voiceControlStopScreenShare => 'Ekran paylaşımını durdur';

  @override
  String get voiceControlFlipCamera => 'Kamerayı çevir';

  @override
  String get voiceControlScreenShare => 'Ekran paylaşımı';

  @override
  String get voiceScreenShareNotificationText => 'Ekranını paylaşıyorsun.';

  @override
  String get voiceControlDisconnect => 'Bağlantıyı kes';

  @override
  String get voiceInChat => 'Sesli sohbette';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Bağlantı başarısız oldu';

  @override
  String get voiceConnectionRetry => 'Tekrar dene';

  @override
  String get voiceConnectionDismiss => 'Kapat';

  @override
  String get voiceCallControlsSheetLabel => 'Sesli arama kontrolleri';

  @override
  String get voiceCallBarOpenCallHint => 'Aramayı açar';

  @override
  String get voiceParticipantSpeaking => 'Konuşuyor';

  @override
  String get voiceParticipantOptionsAction => 'Katılımcı seçenekleri';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diğer cihazı göster',
      one: '1 diğer cihazı göster',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return '$name için katılımcı seçenekleri';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Cihazları daralt';

  @override
  String get voiceFocusShowMembers => 'Üyeleri göster';

  @override
  String get voiceFocusHideMembers => 'Üyeleri gizle';

  @override
  String get voiceFocusResizeMembersRow =>
      'Üyeler satırını yeniden boyutlandır';

  @override
  String get voicePipReturnToCallLabel => 'Aramaya dön';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name katıldı';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name ayrıldı';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi katıldı',
      one: '1 kişi katıldı',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi ayrıldı',
      one: '1 kişi ayrıldı',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Birisi';

  @override
  String get voiceAnnounceConnected => 'Ses bağlandı';

  @override
  String get voiceAnnounceReconnecting => 'Ses yeniden bağlanıyor';

  @override
  String get voiceAnnounceReconnected => 'Ses yeniden bağlandı';

  @override
  String get voiceAnnounceDisconnected => 'Ses bağlantısı kesildi';

  @override
  String get voiceAnnounceMoved => 'Artık başka bir ses kanalındasın';

  @override
  String get voiceAnnounceServerMuted => 'Bir moderatör seni susturdu';

  @override
  String get voiceAnnounceServerUnmuted => 'Bir moderatör susturmanı kaldırdı';

  @override
  String get voiceAnnounceServerDeafened => 'Bir moderatör seni sağırlaştırdı';

  @override
  String get voiceAnnounceServerUndeafened =>
      'Bir moderatör sağırlaştırmanı kaldırdı';

  @override
  String get voiceAnnounceMicMuted => 'Mikrofon kapatıldı';

  @override
  String get voiceAnnounceMicUnmuted => 'Mikrofon açıldı';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Aramaya katılanları ve ayrılanları duyur';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'İçinde bulunduğun sesli aramaya kimlerin katıldığını veya ayrıldığını ekran okuyucuların seslendirmesine izin ver. Bağlantı değişiklikleri ve moderatör eylemleri her zaman duyurulur.';

  @override
  String get voiceConnectionDisconnected => 'Bağlantı kesildi';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Gecikme ölçülüyor...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabel adlı kanala atla';
  }

  @override
  String get shellResizeSidebar => 'Kenar çubuğunu yeniden boyutlandır';

  @override
  String get voiceConnectionTitle => 'Ses bağlantısı';

  @override
  String get voiceConnectionAdvancedStats => 'Gelişmiş';

  @override
  String get voiceShowCallAvatars => 'Arama avatarlarını göster';

  @override
  String get voiceShowConnectionId => 'Bağlantı kimliğini göster';

  @override
  String get voiceAudioProcessing => 'Ses işleme';

  @override
  String get voiceConnectionSessionSection => 'Oturum';

  @override
  String get voiceConnectionDurationLabel => 'Süre';

  @override
  String get voiceConnectionParticipantsLabel => 'Katılımcılar';

  @override
  String get voiceConnectionNetworkSection => 'Ağ';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Titreşim';

  @override
  String get voiceConnectionSendLabel => 'Gönderilen';

  @override
  String get voiceConnectionReceiveLabel => 'Alınan';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes dk $seconds sn';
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
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'Mikrofonu kapat';

  @override
  String get userAreaUnmuteMicrophone => 'Mikrofonu aç';

  @override
  String get userAreaUserSettings => 'Kullanıcı ayarları';

  @override
  String get voiceParticipantMenuViewProfile => 'Profili görüntüle';

  @override
  String get voiceParticipantMenuReport => 'Bildir';

  @override
  String get voiceParticipantMenuFocus => 'Bu kişiye odaklan';

  @override
  String get voiceParticipantMenuUnfocus => 'Odağı kaldır';

  @override
  String get voiceParticipantMenuCommunityMute => 'Toplulukta sustur';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Toplulukta sağırlaştır';

  @override
  String get voiceParticipantMenuUserVolume => 'Kullanıcı ses düzeyi';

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
  String get voiceParticipantMenuStreamVolume => 'Yayın sesi';

  @override
  String get voiceParticipantMenuStopStreaming => 'Yayını durdur';

  @override
  String get voiceControlChat => 'Sohbet';

  @override
  String get voiceCallViewModeLabel => 'Görünüm';

  @override
  String get voiceCallViewModeGrid => 'Izgara';

  @override
  String get voiceCallViewModeFocus => 'Odak';

  @override
  String get voicePanelSettingsSectionTitle => 'Ses ayarları';

  @override
  String get voicePanelUseEarpieceLabel => 'Ahizeyi kullan';

  @override
  String get voiceOutputRouteSpeaker => 'Hoparlör';

  @override
  String get voiceOutputRouteEarpiece => 'Ahize';

  @override
  String get voiceOutputRouteHeadset => 'Kulaklık';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'İşitme cihazı';

  @override
  String get voiceOutputRouteUsb => 'USB kulaklık';

  @override
  String get voiceChangeAudioOutputLabel => 'Ses çıkışını değiştir';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Yalnızca videoları göster';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Yalnızca kamerası açık olan katılımcıları göster.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Kendi kameramı göster';

  @override
  String get voicePrioritizeSpeakersLabel => 'Konuşmacılara öncelik ver';

  @override
  String get voiceTextChatShow => 'Sohbeti göster';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count okunmamış mesaj',
      one: '$count okunmamış mesaj',
    );
    return '$_temp0 ile sohbeti göster';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Video için kamera izni gereklidir.';

  @override
  String get voiceMicPermissionRequired =>
      'Bu aramada mikrofonunu açmak için mikrofon erişimine izin ver.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Ekran paylaşımı başlatılamadı. Lütfen tekrar dene.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Ekran paylaşımı izni reddedildi.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Bu cihazda ekran paylaşımı mevcut değil.';

  @override
  String get voiceWatchStream => 'Yayını izle';

  @override
  String get voiceStopWatching => 'İzlemeyi durdur';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Mevcut yayını izlemeyi durdur';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Tam ekran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Tam ekrandan çık';

  @override
  String get voiceScreenSharePickerTitle => 'Paylaşılacak bir şey seç';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Yayın kaynağını değiştir';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Uygulamalar';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Tüm ekran';

  @override
  String get voiceScreenSharePickerShareAction => 'Ekranı paylaş';

  @override
  String get voiceScreenSharePickerWindowFallback => 'Uygulama penceresi';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Ekran';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'Uygulama penceresi bulunamadı';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Bir uygulama penceresi aç, sonra tekrar dene.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'Ekran bulunamadı';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Bir ekran bağla, sonra tekrar dene.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Paylaşılabilir kaynaklar yüklenemedi.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Yayın ayarları';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Daha akıcı video';

  @override
  String get voiceScreenSharePickerClearerText => 'Daha net metin';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Tüm sistem';

  @override
  String get voiceScreenShareAudioNone => 'Ses yok';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Ekran kaydı izni kontrol ediliyor...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Ekran kaydı izni gerekli';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Sistem Ayarları → Gizlilik ve Güvenlik → Ekran Kaydı bölümünü aç, ardından $productName uygulamasına izin ver.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Ekran kaydı erişimi hâlâ bekleniyor';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Sistem Ayarları\'nda Ekran Kaydı altında $productName uygulamasına izin ver. İzin zaten verilmişse macOS\'in değişikliği uygulaması için $productName uygulamasını yeniden başlat.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail =>
      'Önizleme küçük resmini gizle';

  @override
  String get voiceScreenShareChangeStream => 'Yayını değiştir';

  @override
  String get voiceScreenShareStreamQuality => 'Yayın kalitesi';

  @override
  String get voiceScreenShareResolution => 'Çözünürlük';

  @override
  String get voiceScreenShareEndTooltip => 'Ekran paylaşımını bitir';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Ekran paylaşımını yapılandır veya sonlandır';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Yakınlaştırma $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Yayın yapıyorsun';

  @override
  String get voiceOwnScreenShareSubtitle => 'Yayının katılımcılar için canlı.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Engellediğin birinin videosu';

  @override
  String get voiceLiveBadge => 'Yayında';

  @override
  String get dmVoiceViewCall => 'Aramayı görüntüle';

  @override
  String get dmVoiceCallFullScreen => 'Tam ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Aramayı tam ekranda aç';

  @override
  String get dmVoiceStripStatusConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceStripStatusInCall => 'Aramada';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Sesli arama';

  @override
  String get dmVoiceCallBarConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkt arama';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Grup araması';

  @override
  String get dmVoiceCallBarIssueFallback => 'Ses sorunu';

  @override
  String get dmVoiceFullscreenTitle => 'Sesli arama';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Ses bağlandı';

  @override
  String get notificationsPageTitle => 'Bildirimler';

  @override
  String get notificationsFilterUnreads => 'Okunmamışlar';

  @override
  String get notificationsFilterMentions => 'Bahsetmeler';

  @override
  String get notificationsBookmarksTooltip => 'Yer işaretleri';

  @override
  String get notificationsMentionFilterTooltip => 'Bahsetmeleri filtrele';

  @override
  String get notificationsMentionFiltersTitle => 'Bahsetme filtreleri';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone ve @here bahsetmelerini dahil et';

  @override
  String get notificationsMentionIncludeRoles => 'Rol bahsetmelerini dahil et';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Tüm topluluk bahsetmelerini dahil et';

  @override
  String get notificationsNoUnreadTitle => 'Okunmamış mesaj yok';

  @override
  String get notificationsNoUnreadBody => 'Her şeyi gördün.';

  @override
  String get notificationsNoMentionsTitle => 'Yakın zamanda bahsetme yok';

  @override
  String get notificationsNoMentionsBody =>
      'Sana yapılan tüm @bahsetmeler 7 gün boyunca burada görünür.';

  @override
  String get notificationsMentionsEndTitle => 'Sonuna ulaştın';

  @override
  String get notificationsMentionsEndBody =>
      'Son bahsetmelerinin hepsini gördün. Merak etme, yakında burada yenileri görünecek.';

  @override
  String get notificationsJump => 'Git';

  @override
  String get notificationsRemoveMentionTooltip => 'Bahsetmeyi kaldır';

  @override
  String get notificationsViewAllUnread => 'Tüm okunmamışları gör';

  @override
  String get notificationsMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get notificationsExpand => 'Genişlet';

  @override
  String get notificationsCollapse => 'Daralt';

  @override
  String get notificationsMessageUnavailable => 'Bu mesaj yüklenemedi.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author, $place içinde senden bahsetti:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author, $place içinde sana yanıt verdi:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author senden bahsetti:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author sana yanıt verdi:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Yanıt gönder';

  @override
  String get notificationsRecentActivity => 'Son etkinlikler';

  @override
  String get notificationsRemoveNotification => 'Bildirimi kaldır';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining karakter kaldı';
  }

  @override
  String get characterCounterTooLong => 'Mesaj çok uzun';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Mesajlar en fazla $maxLengthString karakter olabilir. Göndermek için bu mesajı kısalt.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter kaldı. $productName ile $premiumMaxLength karaktere kadar yazabilirsin.';
  }

  @override
  String get chatMessageFailedToSend => 'Mesaj gönderilemedi';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Mesaj gönderilemedi. Seçenekler için dokun.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Mesajın teslim edilemedi. Bunun nedeni genellikle alıcıyla bir topluluğu paylaşmaman veya alıcının yalnızca arkadaşlardan gelen direkt mesajları kabul etmesidir. Ayrıca direkt mesaj gizlilik ayarlarını $settingsPath konumunda düzenlemen gerekebilir.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Mesajın teslim edilemedi. Direkt mesaj göndermek için hesabını sahiplenmen gerekiyor.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Mesajın teslim edilemedi. Mesaj göndermek için hesabını sahiplenmen gerekiyor.';

  @override
  String get chatSendFailureContentBlocked =>
      'Mesajın güvenlik sistemlerimiz tarafından işaretlendiği için teslim edilemedi. Bunun bir hata olduğunu düşünüyorsan lütfen destek ekibiyle iletişime geç.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Mesajın güvenlik sistemlerimiz tarafından işaretlendiği için teslim edilemedi. Bunun bir hata olduğunu düşünüyorsan lütfen bu Fluxer sunucusunun yöneticileriyle iletişime geç.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Mesajın, bu bağlamda izin verilmeyen yetişkinlere yönelik emojiler veya çıkartmalar içerdiği için teslim edilemedi.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Bu mesajı yalnızca sen görebilirsin.';

  @override
  String get chatClientSystemDismiss => 'Kapat';

  @override
  String get privacyDashboardCommunicationSection => 'İletişim';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profil gizliliği';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Arkadaşlar ve direkt mesajlar';

  @override
  String get privacyDashboardActivitySharingSection => 'Etkinlik paylaşımı';

  @override
  String get privacyDashboardSensitiveContentSection => 'Hassas içerik';

  @override
  String get privacyDashboardDataExportSection => 'Veri dışa aktarma';

  @override
  String get privacyDashboardDataDeletionSection => 'Veri silme';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Profilinin tamamını kimler görebilir';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Arkadaşlar ve tüm topluluklar';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profilinin tamamı arkadaşlarına ve topluluklarındaki herkese görünür';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Sadece arkadaşlar ve küçük topluluklar';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profilinin tamamı arkadaşlarına ve 200 veya daha az üyeli topluluklarının üyelerine görünür';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Sadece arkadaşlar';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profilinin tamamı yalnızca arkadaşlarına görünür';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Arkadaşlık istekleri';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Herkes';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Arkadaşların arkadaşları';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Topluluk üyeleri';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Direkt mesajlar';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Topluluk üyelerinden direkt mesajlara izin ver';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Topluluk botlarından direkt mesajlara izin ver';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Gelen aramalar';

  @override
  String get privacyDashboardAllowedCallers => 'İzin verilen arayanlar';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Tüm gelen aramaları engelle';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Yalnızca arkadaşlarının seni aramasına izin ver (önerilen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Arkadaşlara ve seçtiğin ek gruplara izin ver';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Herkesin, yabancıların bile seni arayabilmesine izin ver';

  @override
  String get privacyDashboardAdditionalGroups => 'Ek gruplar';

  @override
  String get privacyDashboardRingBehavior => 'Zil davranışı';

  @override
  String get privacyDashboardSilentCalls => 'Herkesten sessiz aramalar';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Seni grup sohbetlerine kimler ekleyebilir';

  @override
  String get privacyDashboardAllowedInvites => 'İzin verilen davetler';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Kimsenin seni sormadan grup sohbetlerine eklemesine izin verme';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Yalnızca arkadaşların seni sormadan eklemesine izin ver (önerilen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Arkadaşların ve ek grupların seni eklemesine izin ver';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Herkesin seni sormadan grup sohbetlerine eklemesine izin ver';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      '\"Şu an aktif\" bölümünde ses etkinliği';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Ses etkinliğini arkadaşlarınla paylaş';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Ses etkinliğin tüm arkadaşlarınla paylaşılsın mı?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Ses etkinliğini tüm arkadaşlarınla paylaşmayı durdurmak istiyor musun?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Ses etkinliğini mevcut ve gelecekteki tüm arkadaşlarınla paylaşmak üzeresin. Bu işlem tüm arkadaşlarına bir güncelleme gönderir ve ancak 24 saat sonra tekrar değiştirilebilir.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ses etkinliğini mevcut ve gelecekteki tüm arkadaşlarınla paylaşmayı durdurmak üzeresin. Bu işlem tüm arkadaşlarına bir güncelleme gönderir ve ancak 24 saat sonra tekrar değiştirilebilir.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Evet, tüm arkadaşlarımla paylaş';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Evet, paylaşmayı durdur';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time sonra tekrar kullanılabilir';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Ses etkinliği paylaşımı güncellendi';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Sesli sohbet etkinliği paylaşımı şu anda güncellenemedi';

  @override
  String get privacyDashboardDataExportDesc =>
      'Mesajlar ve ek URL\'leri dahil olmak üzere hesap verilerinin indirilebilir bir arşivini oluştur. Çoğu kişi her şeyi ister ancak kapsamı aşağıdan daraltabilirsin.';

  @override
  String get privacyDashboardExportMyData => 'Verilerimi dışa aktar';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM\'ler, grup DM\'leri ve topluluklar genelinde gönderdiğin mesajları kalıcı olarak kaldır. İşlem arka planda çalışır ve tamamlandığında bir DM alırsın.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Mesajlarımı sil';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Topluluk üyelerinden direkt mesajlara izin verilsin mi?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Topluluk üyelerinden gelen direkt mesajları engellemek ister misin?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Botların sana direkt mesaj göndermesine izin verilsin mi?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Botların sana direkt mesaj göndermesini engellemek ister misin?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Mevcut topluluklarındaki üyelerden gelen direkt mesajlara da izin vermek ister misin?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Mevcut topluluklarındaki üyelerden gelen direkt mesajları da engellemek ister misin?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Mevcut topluluklarındaki botların sana direkt mesaj göndermesine de izin vermek ister misin?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Mevcut topluluklarındaki botları da engellemek ister misin?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Bu ayarı topluluk bazında da değiştirebilirsin: topluluk adına uzun bas ve gizlilik ayarlarını seç.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Tüm topluluklara izin ver';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Tüm topluluklar için engelle';

  @override
  String get privacyDashboardDmConfirmSkip => 'Bu adımı atla';

  @override
  String get privacyDashboardDataRequestGoBack => 'Geri dön';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Verilerimi dışa aktar';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Mesajlarımı sil';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Bunu en kısa sürede işleme alacağız. Arşivin hazır olduğunda bir e-posta alacaksın.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Bunu en kısa sürede işleme alacağız. Tamamlandığında bizden bir DM alacaksın.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Neler dahil edilsin';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Her şey';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Gönderdiğin tüm mesajları, ayrıca tüm hesap ayarlarını, üyeliklerini ve meta verilerini dışa aktar.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Özel seçim';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Arşive hangi sohbet türlerinin, toplulukların ve zaman aralığının dahil edileceğini seç.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Neleri dahil edeceğini seç';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Hangi tür sohbetlerin temizleneceğini seç.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Yalnızca artık erişemediğim yerler';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Yalnızca ayrıldığın veya çıkarıldığın topluluklardaki ve grup DM\'lerindeki mesajlar silinir.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Hangi sohbetler';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Dahil edilmesini istediğin sohbet türlerini açıp kapat.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Açık DM\'ler';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Kapatılan DM\'ler';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Grup DM\'leri';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Topluluklar';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Hangi topluluklar';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Topluluk filtresi';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Seçilenler dışındakilerin tümünü dahil et';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Yalnızca seçilenler';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Şu anda hiçbir toplulukta değilsin.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestAllTime => 'Tüm zamanlar';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Özel aralık';

  @override
  String get privacyDashboardDataRequestStartDate => 'Başlangıç tarihi';

  @override
  String get privacyDashboardDataRequestEndDate => 'Bitiş tarihi';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Aralığın o ucunu sınırsız bırakmak için ilgili alanı boş bırak.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Dahil edilecek en az bir sohbet türü seç.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Başlangıç tarihi bitiş tarihinden önce olmalı.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'İncele ve onayla';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Gönderdiğin tüm mesajların indirilebilir bir arşivini oluşturacağız ve hazır olduğunda sana e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Aşağıdaki filtrelere uygun indirilebilir bir arşiv oluşturacağız ve hazır olduğunda sana e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Aşağıdaki filtrelerle eşleşen mesajları kalıcı olarak sil. Bu işlem geri alınamaz.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Bu işlem başladıktan sonra geri alınamaz. Tamamlandığında sana DM göndereceğiz.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Dışa aktarma iste';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Mesajları sil';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Kapsam';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Sohbetler';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Topluluklar';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Yok';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Başlangıç: $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end tarihine kadar';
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
      other: '$count topluluk',
      one: '$count topluluk',
    );
    return '$_temp0 hariç tümü';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topluluk',
      one: '$count topluluk',
    );
    return 'Yalnızca $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Açık direkt mesajlar';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Kapatılan direkt mesajlar';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Direkt mesajlar (açık ve kapalı)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Grup DM\'leri';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Topluluklar';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 ve $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '$seconds saniye',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'Gizlilik ayarları yüklenemedi';

  @override
  String get privacyDashboardRetry => 'Tekrar dene';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Hassas içerik ayarları kaydedilemedi.';

  @override
  String get privacyDashboardDataRequestFailed => 'İstek tamamlanamadı.';

  @override
  String get chatMessageDeleteFailed => 'Gönderilemeyen mesajı sil';

  @override
  String get chatMessageAddReaction => 'Tepki ekle';

  @override
  String get chatMessageOtherReaction => 'Diğer tepki…';

  @override
  String get doubleTapReactionHint => 'Bir mesaja çift dokunarak tepki ver:';

  @override
  String get doubleTapEditHint => 'Düzenlemek için kendi mesajına çift dokun';

  @override
  String get doubleTapReactionEdit => 'Düzenle';

  @override
  String get doubleTapReactionEditTitle => 'Varsayılanı düzenle';

  @override
  String get doubleTapReactionEditSubtitle => 'Çift dokunma emojisini seç';

  @override
  String get messagesMediaGesturesSectionTitle => 'Hareketler';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Mesajlarda çift dokunma ve kaydırmayı yapılandır.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Tepki emojisi';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Çift dokunma tepki eklemeye ayarlıyken kullanılır.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'Çift dokunma eylemi';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Tepki ekle';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Varsayılan çift dokunma emojini tepki olarak ekler.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Mesajı düzenle';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Gönderdiğin mesajlarda düzenleyiciyi açar. Diğer mesajlar etkilenmez.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Hiçbir şey';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Çift dokunma devre dışı.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Sağdan sola kaydırma';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Kaydırarak yanıtla';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Yanıtlamak için bir mesajı kaydır, kendi mesajlarını düzenlemek için basılı tut.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanal ayrıntılarını göster';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Kanal ayrıntılarını yan panelde açmak için bir mesajı kaydır veya kanal başlığına dokun.';

  @override
  String get chatMessageEdit => 'Mesajı düzenle';

  @override
  String get chatMessageReply => 'Yanıtla';

  @override
  String get notificationReplyPlaceholder => 'Mesaj';

  @override
  String get notificationReplyFailed => 'Yanıt gönderilemedi';

  @override
  String get notificationMarkReadFailed => 'Okundu olarak işaretlenemedi';

  @override
  String get notificationChannelMessages => 'Mesajlar';

  @override
  String get notificationChannelDirectMessages => 'Direkt mesajlar';

  @override
  String get notificationChannelForumPosts => 'Yeni forum gönderileri';

  @override
  String get notificationChannelMessagesSilent => 'Sessiz mesajlar';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Sessiz direkt mesajlar';

  @override
  String get notificationChannelDescription => 'Mesajlar ve uyarılar';

  @override
  String get notificationNewMessageFallback => 'Yeni mesaj';

  @override
  String get notificationLocalUserName => 'Ben';

  @override
  String get notificationGroupDmTitle => 'Grup DM';

  @override
  String get notificationUnknownSender => 'Bilinmeyen';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Ek: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Çıkartma: $name';
  }

  @override
  String get notificationOpenAction => 'Aç';

  @override
  String get chatMessageForward => 'İlet';

  @override
  String get forwardMessageTitle => 'Mesajı ilet';

  @override
  String get forwardSearchHint => 'Kanal veya DM ara';

  @override
  String get forwardDirectMessagesSection => 'Direkt mesajlar';

  @override
  String get forwardCommentHint => 'Yorum ekle (isteğe bağlı)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Gönder ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Kanal bulunamadı';

  @override
  String get forwardSuccessToast => 'Mesaj iletildi';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Seçilen bir kanalda yavaş mod etkin olduğundan yorumlar kullanılamıyor.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Seçilen bir veya daha fazla kanalda yavaş modun süresinin dolması bekleniyor.';

  @override
  String get slowmodeRateLimitedTitle => 'Yavaş mod etkin';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Yavaş mod açık — başka bir mesaj göndermeden önce $duration bekle.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Yavaş mod sırasında direkt yükleme devre dışı bırakıldı.';

  @override
  String get shareMediaTitle => 'Şuraya gönder';

  @override
  String get shareMediaMessageHint => 'İsteğe bağlı bir mesaj ekle…';

  @override
  String get shareMediaSendButton => 'Gönder';

  @override
  String get shareMediaSuccessToast => 'Medya paylaşıldı';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count hedefe paylaşıldı';
  }

  @override
  String get shareMediaFailedToast => 'Medya paylaşılamadı';

  @override
  String get forwardDestinationNoSendPermission => 'Buraya mesaj gönderemezsin';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Buraya bağlantı önizlemesi gönderemezsin';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Buraya dosya ekleyemezsin';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Bu toplulukta mesaj gönderme devre dışı';

  @override
  String get forwardDestinationTimedOut => 'Bu toplulukta zaman aşımındasın';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Yavaş mod - $remaining bekle';
  }

  @override
  String get chatMessageCopyText => 'Mesajı kopyala';

  @override
  String get chatMessageCopyEmbedText => 'Gömülü metni kopyala';

  @override
  String get chatMessageTranslate => 'Çevir';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$language dilinden çevrildi';
  }

  @override
  String get chatMessageSeeOriginal => 'Orijinalini gör';

  @override
  String get chatMessageSeeTranslation => 'Çeviriyi gör';

  @override
  String get chatMessageTranslating => 'Çevriliyor…';

  @override
  String get chatMessageTranslateFailed => 'Bu mesaj çevrilemedi.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Bu cihazda çeviri kullanılamıyor.';

  @override
  String get chatMessageSpeak => 'Mesajı seslendir';

  @override
  String get chatMessageStopSpeaking => 'Seslendirmeyi durdur';

  @override
  String get chatMessagePin => 'Mesajı sabitle';

  @override
  String get chatMessageUnpin => 'Mesajın sabitlemesini kaldır';

  @override
  String get chatMessageUnpinIt => 'Sabitlemeyi kaldır';

  @override
  String get chatMessageBookmark => 'Mesajı yer işaretlerine ekle';

  @override
  String get chatMessageRemoveBookmark => 'Yer işaretini kaldır';

  @override
  String get chatMessageMarkAsUnread => 'Okunmadı olarak işaretle';

  @override
  String get chatMessageCopyMessageLink => 'Mesaj bağlantısını kopyala';

  @override
  String get chatMessageOpenLink => 'Bağlantıyı aç';

  @override
  String get chatMessageCopyLink => 'Bağlantıyı kopyala';

  @override
  String get chatMessageCopyMessageId => 'Mesaj kimliğini kopyala';

  @override
  String get chatMessageViewReactions => 'Tepkileri görüntüle';

  @override
  String get chatMessageRemoveAllReactions => 'Tüm tepkileri kaldır';

  @override
  String get chatMessageDebug => 'Mesajda hata ayıkla';

  @override
  String get messageAlertNote => 'Not';

  @override
  String get messageAlertTip => 'İpucu';

  @override
  String get messageAlertImportant => 'Önemli';

  @override
  String get messageAlertWarning => 'Uyarı';

  @override
  String get messageAlertCaution => 'Dikkat';

  @override
  String get chatMessageDebugSheetTitle => 'Mesajda hata ayıkla';

  @override
  String get chatMessageDebugCopyJson => 'JSON\'u kopyala';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Mesaj JSON\'u panoya kopyalandı';

  @override
  String get chatReactionsSheetTitle => 'Tepkiler';

  @override
  String get chatReactionsSheetEmpty =>
      'Henüz kimse bu ifadeyle tepki vermedi.';

  @override
  String get chatReactionAddFailed => 'Tepki eklenemedi';

  @override
  String get chatReactionRemoveFailed => 'Tepki kaldırılamadı';

  @override
  String get chatMessageReport => 'Mesajı bildir';

  @override
  String get reportFlowTitleMessage => 'Mesajı bildir';

  @override
  String get reportFlowTitleUserProfile => 'Profili bildir';

  @override
  String get reportFlowTitleCommunity => 'Topluluğu bildir';

  @override
  String get reportFlowSummaryTitle => 'Raporunu kontrol et';

  @override
  String get reportFlowSummarySubtitle =>
      'Göndermeden önce her şeyin doğru göründüğünden emin ol.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Yalnızca kuralları ihlal ettiğine gerçekten inandığın şeyleri bildir. Raporları kötüye kullanmak $guidelines kapsamında yasaktır.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'Topluluk Kuralları';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Yalnızca kuralları ihlal ettiğine dürüstçe inandığın şeyleri bildir ve lütfen aynı raporu iki kez gönderme.';

  @override
  String get reportFlowSelectedMessage => 'Bildirdiğin mesaj';

  @override
  String get reportFlowSelectedPerson => 'Bildirdiğin kişi';

  @override
  String get reportFlowSelectedCommunity => 'Bildirdiğin topluluk';

  @override
  String get reportFlowReportCategory => 'Yanıtların';

  @override
  String get reportFlowSubmit => 'Rapor gönder';

  @override
  String get reportFlowBack => 'Geri';

  @override
  String get reportFlowNext => 'İleri';

  @override
  String get reportFlowDone => 'Bitti';

  @override
  String get reportFlowThankYouTitle => 'Rapor gönderildi';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Bunu bildirdiğin için teşekkürler';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName güvenlik ekibi raporunu inceleyecek. Raporun senden geldiğini belli etmeyeceğiz.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Bu Fluxer sunucusunun yöneticileri raporunu inceleyecek. Raporun senden geldiğini belli etmeyeceğiz.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Bize bildirdiğin için teşekkürler. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik. Birini hedef alıyorsa veya aşağılayıcı ifadeler içeriyorsa tekrar bildir ve “Saldırgan veya zararlı içerik” seçeneğini seç.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Bize bildirdiğin için teşekkürler. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik.';

  @override
  String get reportFlowMoreYouCanDo => 'Seçeneklerin';

  @override
  String reportFlowBlockName(String name) {
    return '$name adlı kullanıcıyı engelle';
  }

  @override
  String get reportFlowBlockDescription =>
      'Mesajlarını gizler ve sana mesaj göndermesini engeller';

  @override
  String get reportFlowBlockButton => 'Engelle';

  @override
  String get reportFlowBlockedButton => 'Engellendi';

  @override
  String get reportFlowUrgentBanner =>
      'Biri acil tehlikedeyse önce yerel acil durum servisleriyle iletişime geç.';

  @override
  String get reportFlowLoadFailed => 'Rapor formu yüklenemedi.';

  @override
  String get reportFlowTryAgain => 'Tekrar dene';

  @override
  String get reportFlowOutdated => 'Rapor formu değişti. Lütfen yeniden başla.';

  @override
  String get reportFlowAlreadyReported => 'Bu mesajı zaten bildirdin.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Bu profili bugün zaten bildirdin.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Bu topluluğu zaten bildirdin.';

  @override
  String get reportFlowRateLimited =>
      'Çok hızlı rapor gönderiyorsun. Daha sonra tekrar dene.';

  @override
  String get reportFlowSubmitFailed => 'Raporun gönderilemedi. Tekrar dene.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Rapor gönderebilmek için hesabını sahiplen ve e-postanı doğrula.';

  @override
  String get chatMessageSuppressEmbeds => 'Gömülü içerikleri gizle';

  @override
  String get chatMessageUnsuppressEmbeds => 'Gömülü içerikleri göster';

  @override
  String get chatMessageDelete => 'Mesajı sil';

  @override
  String get chatMessageDeleteConfirmTitle => 'Mesajı sil';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Bu mesajı silmek istediğinden emin misin?';

  @override
  String get chatMessageDeleteAttachment => 'Eki sil';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Bu eki silmek istediğinden emin misin?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternatif metni düzenle';

  @override
  String get chatMessageMore => 'Daha fazla';

  @override
  String get chatEditingMessage => 'Mesaj düzenleniyor';

  @override
  String get chatReplyOriginalDeleted => 'Orijinal mesaj silindi';

  @override
  String get chatReplyOriginalFailedToLoad => 'Orijinal mesaj yüklenemedi';

  @override
  String get chatReplyAttachedMedia => 'Mesaj ekli medya içeriyor';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count engellenen mesaj',
      one: '1 engellenen mesaj',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potansiyel spam mesajı',
      one: '1 potansiyel spam mesajı',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Orijinal yazar engellendiği için yanıt gizlendi.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Orijinal yazar spam gönderen olarak işaretlendiği için yanıt gizlendi.';

  @override
  String get devMarkAsSpamLocally => 'Spam olarak işaretle (yerel)';

  @override
  String get devIgnoreSpamFlag => 'Spam işaretini yok say';

  @override
  String get chatMessagesLoadError => 'Mesajlar yüklenemedi.';

  @override
  String get dmEmptyStateTitle => 'Henüz mesaj yok';

  @override
  String get dmEmptyStateBody => 'Sohbeti başlatmak için bir mesaj gönder.';

  @override
  String get chatMessagesFailedToLoad => 'Mesajlar yüklenemedi';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Bahsetme tercihi geçersiz kılınsın mı?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsedilmeyi tercih ediyor. Yine de bahsetmeden gönderilsin mi?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsetme olmamasını tercih ediyor. Yine de bahsederek gönderilsin mi?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Tercihi yok say';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Yanıtladığın kullanıcıya bildirim göndermeyi devre dışı bırakmak için tıkla.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Yanıtladığın kullanıcıya bildirim göndermeyi etkinleştirmek için tıkla.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsedilmek istiyor.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsedilmek istemiyor.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsedilmeyi tercih ediyor ama kapatmanda sorun yok.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname, @bahsetmeden yanıtlanmayı tercih ediyor ama açmanda sorun yok.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'Kapatmadan önce onaylaman istenecek.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'Açmadan önce onaylaman istenecek.';

  @override
  String get chatReplyMentionAccessibilityLabel => 'Yanıtlanan kişiden bahset';

  @override
  String get chatReplyMentionOn => 'AÇIK';

  @override
  String get chatReplyMentionOff => 'KAPALI';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorName adlı kişiye yanıt veriliyor';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Şuradan iletildi: $source';
  }

  @override
  String get chatForwardedLabel => 'İletildi';

  @override
  String get chatForwardedFromLabel => 'Şuradan iletildi:';

  @override
  String get chatReplyCancel => 'Yanıtlamayı iptal et';

  @override
  String get chatEditMessageHint => 'Mesajı düzenle';

  @override
  String get chatEditNoChanges => 'Kaydedilecek değişiklik yok';

  @override
  String get chatEditFailed => 'Mesajın güncellenemedi';

  @override
  String get chatEditFailedEditAgain => 'Yeniden düzenle';

  @override
  String get chatChannelNotReady =>
      'Bu kanal henüz hazır değil. Birazdan tekrar dene.';

  @override
  String get chatMessageEdited => '(düzenlendi)';

  @override
  String get chatMessageSilent => 'Bu bir @silent mesajıydı.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Bugün saat $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Dün saat $time';
  }

  @override
  String get mediaViewerImagePreview => 'Görsel önizlemesi';

  @override
  String get mediaViewerClose => 'Medya görüntüleyiciyi kapat';

  @override
  String get mediaViewerOpenInBrowser => 'Tarayıcıda aç';

  @override
  String get mediaViewerOptions => 'Medya seçenekleri';

  @override
  String get mediaViewerCopyLink => 'Bağlantıyı kopyala';

  @override
  String get mediaViewerForward => 'İlet';

  @override
  String get mediaViewerZoomIn => 'Yakınlaştır';

  @override
  String get mediaViewerZoomOut => 'Uzaklaştır';

  @override
  String get mediaViewerPreviousAttachment => 'Önceki ek';

  @override
  String get mediaViewerNextAttachment => 'Sonraki ek';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Ek $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Kapat';

  @override
  String get videoPlayerPlay => 'Oynat';

  @override
  String get videoPlayerPause => 'Duraklat';

  @override
  String get videoPlayerVolume => 'Ses düzeyi';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Oynatma hızı ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Tam ekran';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Video kontrollerini göster/gizle';

  @override
  String get chatAttachmentVideoMute => 'Videonun sesini kapat';

  @override
  String get chatAttachmentVideoUnmute => 'Videonun sesini aç';

  @override
  String get chatAttachmentVideoPlay => 'Videoyu oynat';

  @override
  String get chatAttachmentVideoPause => 'Videoyu duraklat';

  @override
  String get chatAttachmentVideoProgress => 'Video ilerlemesi';

  @override
  String get chatVideoPlaybackFailed => 'Bu video oynatılamadı.';

  @override
  String get chatImageCouldNotLoad => 'Bu görsel yüklenemedi.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Bu role sahip olup bu kanalı görüntüleme izni olan kullanıcıları bilgilendir.';

  @override
  String get composerAutocompleteSuggestions => 'Öneriler';

  @override
  String get composerAutocompleteCommandsHeading => 'Komutlar';

  @override
  String get composerAutocompleteChoicesHeading => 'Seçenekler';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'İsteğe bağlı argümanlar';

  @override
  String get composerAutocompleteStickersHeading => 'Çıkartmalar';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojiler';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'ler';

  @override
  String get composerAutocompleteNoGifs => 'GIF bulunamadı';

  @override
  String get composerCommandShrugDescription => 'Mesajına ¯\\_(ツ)_/¯ ekler.';

  @override
  String get composerCommandTableflipDescription =>
      'Mesajına (╯°□°)╯︵ ┻━┻ ekler.';

  @override
  String get composerCommandUnflipDescription => 'Mesajına ┬─┬ ノ( ゜-゜ノ) ekler.';

  @override
  String get composerCommandMeDescription =>
      'Bir eylem mesajı gönder (italik olarak gösterilir).';

  @override
  String get composerCommandSpoilerDescription =>
      'Spoiler mesajı gönder (spoiler etiketleriyle sarar).';

  @override
  String get composerCommandTtsDescription => 'Metin okuma mesajı gönder.';

  @override
  String get composerCommandNickDescription =>
      'Bu toplulukta takma adını değiştir.';

  @override
  String get composerCommandKickDescription => 'Bu topluluktan bir üyeyi at.';

  @override
  String get composerCommandBanDescription =>
      'Bu topluluktan bir üyeyi yasakla.';

  @override
  String get composerCommandMsgDescription =>
      'Bir kullanıcıya direkt mesaj gönder.';

  @override
  String get composerCommandSavedDescription =>
      'Kayıtlı bir medya öğesi gönder.';

  @override
  String get composerCommandStickerDescription => 'Çıkartma gönder.';

  @override
  String get composerCommandGifDescription => 'GIF ara ve gönder.';

  @override
  String get composerCommandMemberOption => 'Hedef üye.';

  @override
  String get composerCommandReasonOption => 'Neden (isteğe bağlı).';

  @override
  String get composerCommandMessageOption => 'Gönderilecek mesaj.';

  @override
  String get composerCommandQueryOption => 'Aranacak ifade.';

  @override
  String get composerCommandNicknameOption =>
      'Yeni takma adın veya sıfırlamak için boş bırak.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Üyenin son mesaj geçmişinden ne kadarının silineceği.';

  @override
  String get composerCommandDeleteMessagesNone => 'Hiçbirini silme';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Son $count gün';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Son 24 saat';

  @override
  String get composerCommandOptionRequired =>
      'Bu seçenek gerekli. Lütfen bir değer gir.';

  @override
  String get composerCommandClear => 'Komutu temizle';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Bu topluluktaki takma adını **$previousNickname** yerine **$newNickname** olarak değiştirdin.';
  }

  @override
  String get composerCommandUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username** kullanıcısına mesaj gönderilemedi. DM\'leri kapalı olabilir veya seni engellemiş olabilir.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count tane daha';
  }

  @override
  String get addGuildModalTitle => 'Topluluk ekle';

  @override
  String get addGuildModalLandingDescription =>
      'Yeni bir topluluk oluştur veya mevcut bir topluluğa katıl.';

  @override
  String get addGuildCreateCommunity => 'Topluluk oluştur';

  @override
  String get addGuildJoinCommunity => 'Topluluğa katıl';

  @override
  String get addGuildImportDiscordTemplate => 'Discord şablonunu içe aktar';

  @override
  String get addGuildJoinTitle => 'Bir topluluğa katıl';

  @override
  String get addGuildJoinDescription =>
      'Bir topluluğa katılmak için davet bağlantısını gir.';

  @override
  String get addGuildInviteLinkLabel => 'Davet bağlantısı';

  @override
  String get addGuildJoinSubmit => 'Topluluğa katıl';

  @override
  String get addGuildInviteInvalid => 'Bu davet geçersiz veya süresi dolmuş.';

  @override
  String get addGuildCreateTitle => 'Topluluk oluştur';

  @override
  String get addGuildCreateDescription =>
      'Senin ve arkadaşlarının sohbet edebileceği bir topluluk oluştur.';

  @override
  String get addGuildCreateNameLabel => 'Topluluk adı';

  @override
  String get addGuildCreateSubmit => 'Topluluk oluştur';

  @override
  String get addGuildCreateFailed =>
      'Topluluk oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get addGuildCreateClaimTitle => 'Hesabını sahiplen';

  @override
  String get addGuildCreateClaimDescription =>
      'Topluluk oluşturmadan önce hesabını sahiplenmen gerekiyor.';

  @override
  String get addGuildCreateVerifyTitle => 'E-postanı doğrula';

  @override
  String get addGuildCreateVerifyDescription =>
      'Bir topluluk oluşturmadan önce e-posta adresini doğrulaman gerekiyor.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Yeni bir topluluk oluştururken hareketli simgeler desteklenmez. Statik bir görsel kullan.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Topluluk oluşturarak, şunlara uymayı ve bunları desteklemeyi kabul etmiş olursun: ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName topluluk kuralları';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Bu Fluxer sunucusu tek bir topluluktan oluşuyor. Bu nedenle başka topluluk oluşturulamaz.';

  @override
  String get addGuildCreateChangeIcon => 'Simgeyi değiştir';

  @override
  String get addGuildCreateIconLabel => 'Topluluk simgesi';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10MB. Önerilen: 512×512 piksel';

  @override
  String get addGuildImportDescription =>
      'Yapısını yeni bir topluluğa aktarmak için bir Discord şablonu URL\'si yapıştır.';

  @override
  String get addGuildImportUrlLabel => 'Şablon URL\'si';

  @override
  String get addGuildImportUrlInvalid =>
      'Geçerli bir Discord şablonu URL\'si veya kodu gir.';

  @override
  String get addGuildImportFetchFailed =>
      'Topluluk şablonu alınamadı. Şablon mevcut olmayabilir veya harici hizmet kullanılamıyor olabilir.';

  @override
  String get addGuildImportInvalidResponse =>
      'Bu geçerli bir şablon yanıtına benzemiyor.';

  @override
  String get addGuildImportTemplateLabel => 'Şablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount metin, $voiceChannelCount ses, $categoryCount kategori, $roleCount rol';
  }

  @override
  String get addGuildImportRemoveIcon => 'Simgeyi kaldır';

  @override
  String get addGuildImportTemplateInvalid =>
      'Topluluk şablonu verileri geçersiz veya bozuk.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Tüm tepkileri kaldır';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Bu mesajdaki tüm tepkileri kaldırmak istediğinden emin misin?';

  @override
  String get chatMessagePinConfirm => 'Sabitle';

  @override
  String get chatMessagePinConfirmDescription =>
      'Bu mesajı herkesin görmesi için kanala sabitle.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Mesajın sabitlemesini kaldır';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Bu mesajın sabitlemesi kaldırılsın mı?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username bu kanala $messageLink sabitledi. $allPinsLink görüntüle.';
  }

  @override
  String get systemPinMessageMessageLink => 'bir mesaj';

  @override
  String get systemPinMessageAllPinsLink => 'tüm sabitlenmiş mesajları';

  @override
  String get channelPinsEmptyTitle => 'Sabitlenmiş mesaj yok';

  @override
  String get channelPinsEmptyDescription =>
      'Sabitlenmiş mesajlar burada görünür.';

  @override
  String get channelDetailsFallbackTitle => 'Ayrıntılar';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grup DM · $count üye';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$name ile konuşman kapatılsın mı?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name grubundan ayrılmak istiyor musun?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanal ayarları';

  @override
  String get channelDetailsGroupSettingsTitle => 'Grup ayarları';

  @override
  String get channelDetailsDmSettingsTitle => 'DM ayarları';

  @override
  String get channelDetailsInvitePeople => 'Kişileri davet et';

  @override
  String get channelDetailsCopyLink => 'Bağlantıyı kopyala';

  @override
  String get channelMenuCopyChannelLink => 'Kanal bağlantısını kopyala';

  @override
  String get channelMenuCopyRedirectLink => 'Yönlendirme bağlantısını kopyala';

  @override
  String get channelDetailsAddFriendsToGroup => 'Gruba arkadaş ekle';

  @override
  String get channelDetailsGroupInvites => 'Grup davetleri';

  @override
  String get channelDetailsEditChannel => 'Kanalı düzenle';

  @override
  String get channelDetailsDeleteChannel => 'Kanalı sil';

  @override
  String get channelSettingsEditCategory => 'Kategoriyi düzenle';

  @override
  String get channelSettingsTabOverview => 'Genel bakış';

  @override
  String get channelSettingsTabPermissions => 'İzinler';

  @override
  String get channelSettingsTabInvites => 'Davetler';

  @override
  String get channelSettingsTabWebhooks => 'Webhook\'lar';

  @override
  String get channelSettingsDeleteChannel => 'Kanalı sil';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '$channelName kanalını silmek istediğinden emin misin? Bu işlem geri alınamaz.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '$categoryName kategorisini silmek istediğinden emin misin? Bu işlem geri alınamaz.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Kategoriyi sil';

  @override
  String get channelSettingsChannelUpdated => 'Kanal güncellendi';

  @override
  String get channelSettingsChannelName => 'Kanal adı';

  @override
  String get channelSettingsCategoryName => 'Kategori adı';

  @override
  String get channelSettingsMyCategory => 'Kategorim';

  @override
  String get categoryExpandCategory => 'Kategoriyi genişlet';

  @override
  String get categoryCollapseCategory => 'Kategoriyi daralt';

  @override
  String get categoryExpandAllCategories => 'Tüm kategorileri genişlet';

  @override
  String get categoryCollapseAllCategories => 'Tüm kategorileri daralt';

  @override
  String get categoryMuteCategory => 'Kategoriyi sessize al';

  @override
  String get categoryUnmuteCategory => 'Kategoriyi sessizden çıkar';

  @override
  String get categoryCopyCategoryId => 'Kategori kimliğini kopyala';

  @override
  String get categoryIdCopied => 'Kategori kimliği kopyalandı';

  @override
  String get channelSettingsChannelNamePlaceholder => 'genel';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Konu';

  @override
  String get channelSettingsTopicPlaceholder => 'Bu kanala bir konu ekle';

  @override
  String get channelSettingsInsertEmoji => 'Emoji ekle';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanal konusu çok uzun.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Konuyu kısaltıp tekrar dene.';

  @override
  String get channelSettingsSlowmode => 'Yavaş mod';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Mesajlar arasında bekleme süresi. \"$bypassSlowmodePermissionLabel\" iznine sahip üyeler bunu atlayabilir.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Kapalı';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds saniye';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes dakika';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours saat';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute dakika';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour saat';
  }

  @override
  String get channelSettingsVoiceQuality => 'Ses kalitesi';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Daha yüksek bit hızı = daha iyi kalite ve daha yüksek bant genişliği kullanımı.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Katılımcı sınırı';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Aynı anda katılabilecek maksimum üye sayısı. 0 sınırsız anlamına gelir.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katılımcı',
      one: '1 katılımcı',
      zero: '∞ Sınır yok',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Bağlantı sınırı';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Bu kanalda bir üyenin tutabileceği maksimum aktif bağlantı sayısı.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı',
      one: '1 bağlantı',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Ses bölgesi';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Bu kanal için bir ses bölgesi seç. Otomatik, en yakın bölgeyi kullanır.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Otomatik';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Ses bölgeleri yüklenemedi';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Birazdan tekrar dene.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Bu kanal için $scopeLevel düzeyindeki ayarı geçersiz kıl. Yetişkin içerik, kanala girmeden önce bir uyarı ekranının arkasında gösterilir.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Devral';

  @override
  String get channelSettingsMatureContentOn => 'Açık';

  @override
  String get channelSettingsMatureContentOff => 'Kapalı';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Bu kanalı yetişkinlere yönelik içerik olarak işaretler.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Bu kanalı yetişkin içerik kısıtlaması olmadan bırak.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel ayarından devralındı: açık';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel ayarından devralındı: kapalı';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Topluluk';

  @override
  String get channelSettingsContentWarningToggle =>
      'Bu kanalda içerik uyarısı göster';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Bu kanala girmeden önce bir onay istemi açar.';

  @override
  String get channelSettingsContentWarningText => 'Özel uyarı metni';

  @override
  String get channelSettingsContentWarningDefault =>
      'Bu hassas içerik barındırıyor.';

  @override
  String get channelSettingsUnknownRole => 'Bilinmeyen rol';

  @override
  String get channelSettingsUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Erişim geçersiz kılmaları';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name için erişimi düzenle';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Geçersiz kılmalara geri dön';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Bu kanal için temel erişimi yapılandır';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Bu rol için geçersiz kılmaları yapılandır';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Bu üye için geçersiz kılmaları yapılandır';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'İzinleri ara…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanal erişimi güncellendi';

  @override
  String get channelSettingsPermissionsTitle => 'Erişim denetimi';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Bu kanal şu üst kategoriyle eşitlenmiş: ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Bu kanal şu üst kategoriyle eşitlenmemiş: ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'Kategoriyle eşitle';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal üst kategoriyle eşitlendi';

  @override
  String get channelSettingsPermissionsAddOverride => 'Geçersiz kılma ekle';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rol veya üye ara…';

  @override
  String get channelSettingsDeleteInvite => 'Daveti sil';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Bu davet silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get channelSettingsCopyInviteCode => 'Davet kodunu kopyala';

  @override
  String get channelSettingsCopyInviteUrl => 'Davet URL\'sini kopyala';

  @override
  String get channelSettingsWebhookCreated => 'Webhook oluşturuldu';

  @override
  String get channelSettingsWebhookCreateFailed => 'Webhook oluşturulamadı';

  @override
  String get channelSettingsCreateWebhook => 'Webhook oluştur';

  @override
  String get channelSettingsInvitesDescription =>
      'Bu kanal için davet bağlantılarını yönet.';

  @override
  String get channelSettingsInvitesCreate => 'Davet oluştur';

  @override
  String get channelSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Bu kanalın henüz davet bağlantısı yok. Bu kanala kişi davet etmek için bir tane oluştur.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Bu kanalın davet bağlantıları yüklenirken bir hata oluştu. Tekrar dene.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Bu kanala mesaj gönderebilen gelen webhook\'ları yönet.';

  @override
  String get channelSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Bu kanal için yapılandırılmış webhook yok. Harici uygulamaların mesaj göndermesine izin vermek için bir webhook oluştur.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Bu kanal webhook\'ları desteklemiyor.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu kanalın webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olman gerekir.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhook\'lar yüklenemedi';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Bu kanalın webhook\'ları yüklenirken bir hata oluştu. Tekrar dene.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creator tarafından $date tarihinde oluşturuldu';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Görsel yükle';

  @override
  String get channelSettingsWebhooksRemove => 'Kaldır';

  @override
  String get channelSettingsWebhooksName => 'Ad';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook adı';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook URL\'si';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook URL\'sini kopyala';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook\'u sil';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'Bu webhook silinemedi';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Bu webhook silinsin mi? Geri alınamaz.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'Birazdan tekrar dene.';

  @override
  String get channelMenuOpenChat => 'Sohbeti aç';

  @override
  String get channelMenuDuplicateChannel => 'Kanalı çoğalt';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Yeni kanal, $channelName kanalının izinlerini kullanacak.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Yeni ses kanalı, $channelName kanalının izinlerini, kullanıcı sınırını ve bit hızını kullanacak.';
  }

  @override
  String get channelMenuMoveToCategory => 'Kategoriye taşı';

  @override
  String get channelMenuNoCategory => 'Kategori yok';

  @override
  String get channelMoveCategoryFullTitle => 'Kategori dolu';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Bu kategori zaten maksimum $maxChannelsPerCategory kanal içeriyor.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Yetişkin içerik onayı durumunu sıfırla';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Bu kanaldaki mesajların silinsin mi?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Bu işlem, bu kanalda bugüne kadar gönderdiğin tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get channelMenuDeletedYourMessages => 'Mesajların silindi';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'Mesajların silinemedi';

  @override
  String get channelDetailsSystemMessage => 'Sistem mesajı';

  @override
  String get channelDetailsTextChannel => 'Metin kanalı';

  @override
  String get channelDetailsVoiceChannel => 'Ses kanalı';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Bağlantı kanalı';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Sohbet sessize alındı';

  @override
  String get channelDetailsUnmutedConversation => 'Sohbet sessizden çıkarıldı';

  @override
  String get channelDetailsMutedChannel => 'Kanal sessize alındı';

  @override
  String get channelDetailsUnmutedChannel => 'Kanal sessizden çıkarıldı';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Bildirim ayarları güncellendi';

  @override
  String get channelDetailsTabMembers => 'Üyeler';

  @override
  String get channelDetailsTabPins => 'Sabitlenenler';

  @override
  String get channelDetailsActionMute => 'Sessize al';

  @override
  String get channelDetailsActionUnmute => 'Sessizden çıkar';

  @override
  String get channelDetailsActionSearch => 'Ara';

  @override
  String get channelDetailsActionMore => 'Daha fazla';

  @override
  String get channelDetailsMembersEmptyTitle => 'Gösterilecek üye yok';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Üyeler, topluluk verileri yüklendikten sonra burada görünecektir.';

  @override
  String get memberListPermissionDeniedTitle => 'Üyeleri görüntüleyemezsin';

  @override
  String get memberListPermissionDeniedBody =>
      'Bu topluluktaki bu kanalın üyelerini görüntüleyemezsin';

  @override
  String get memberListUnavailableTitle => 'Üye listesi kullanılamıyor';

  @override
  String get memberListUnavailableBody =>
      'Üye listeleri bu toplulukta geçici olarak kullanılamıyor';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Sabitlenen mesajlar yüklenemedi';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"Mesajları sabitle\" iznine sahip üyeler, herkesin görebileceği mesajları sabitleyebilir.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Bu sohbetteki mesajları herkesin görebileceği şekilde sabitleyebilirsin.';

  @override
  String get channelDetailsPinsEndReached => 'Sonuna ulaştın';

  @override
  String get channelHeaderPinnedMessages => 'Sabitlenmiş mesajlar';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Sabitlenmiş mesajlar, okunmamış';

  @override
  String get channelHeaderMemberList => 'Üye listesi';

  @override
  String get channelHeaderInbox => 'Gelen kutusu';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Bildirim ayarları, sessize alındı';

  @override
  String get channelHeaderOpenDetails => 'Kanal ayrıntılarını aç';

  @override
  String get channelDetailsSearchTitle => 'Ara';

  @override
  String get channelDetailsSearchHint => 'Mesajları ara';

  @override
  String get channelDetailsSearchFilterFrom => 'Kimden';

  @override
  String get channelDetailsSearchFilterHas => 'İçerir';

  @override
  String get channelDetailsSearchFilterIn => 'İçinde';

  @override
  String get channelDetailsSearchFilterMentions => 'Bahsetmeler';

  @override
  String get channelDetailsSearchFilterMore => 'Daha fazla';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanal';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count kullanıcı';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Kullanıcı';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Kanala göre filtrele';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanal ara';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Kanal bulunamadı';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Sabitlenmiş';

  @override
  String get channelDetailsSearchPinnedTrue => 'Yalnızca sabitlenmiş';

  @override
  String get channelDetailsSearchPinnedFalse => 'Sabitlenmişleri hariç tut';

  @override
  String get channelDetailsSearchClearFilter => 'Temizle';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Yazar türü';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Tarih';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Tarih modu';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Tarih seç';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Bağlantı alan adı';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Dosya adı şunları içeriyor';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Dosya uzantısı';

  @override
  String get channelDetailsSearchContentPoll => 'Anket';

  @override
  String get channelDetailsSearchContentPollDescription => 'Anketli mesajlar';

  @override
  String get channelDetailsSearchContentForward => 'İletilen mesaj';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'İletilen mesajlar';

  @override
  String get channelDetailsSearchFilterSort => 'Sırala';

  @override
  String get channelHeaderSearchFiltersTitle => 'Arama filtreleri';

  @override
  String get channelHeaderSearchRecentTitle => 'Son aramalar';

  @override
  String get channelHeaderSearchUsersTitle => 'Kullanıcılar';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanallar';

  @override
  String get channelHeaderSearchValuesTitle => 'Değerler';

  @override
  String get channelHeaderSearchDatesTitle => 'Tarihler';

  @override
  String get channelHeaderSearchDefaultBadge => 'Varsayılan';

  @override
  String get channelHeaderSearchClearHistory => 'Temizle';

  @override
  String get channelSearchRemoveRecent => 'Son aramalardan kaldır';

  @override
  String get channelSearchFiltersButton => 'Filtreler';

  @override
  String get channelSearchFilterMenuTitle => 'Sonuçları filtrele';

  @override
  String get channelSearchFilterFromLabel => 'Belirli bir kişiden';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Belirli bir kişiden bahsediyor';

  @override
  String get channelSearchFilterHasLabel =>
      'Bağlantı, dosya veya gömülü içerik var';

  @override
  String get channelSearchFilterInLabel => 'Belirli bir kanalda';

  @override
  String get channelSearchFilterDuringLabel => 'Belirli bir tarihte gönderildi';

  @override
  String get channelSearchFilterBeforeLabel =>
      'Belirli bir tarihten önce gönderildi';

  @override
  String get channelSearchFilterAfterLabel =>
      'Belirli bir tarihten sonra gönderildi';

  @override
  String get channelSearchFilterPinnedLabel => 'Sabitlenmiş veya sabitlenmemiş';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Yazar türüne göre';

  @override
  String get channelSearchDateToday => 'Bugün';

  @override
  String get channelSearchDateYesterday => 'Dün';

  @override
  String get channelSearchTabMessages => 'Mesajlar';

  @override
  String get channelSearchTabImages => 'Görseller';

  @override
  String get channelSearchTabPins => 'Sabitlenenler';

  @override
  String get channelSearchTabLinks => 'Bağlantılar';

  @override
  String get channelSearchTabFiles => 'Dosyalar';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle => 'Arama sonucu açılamadı';

  @override
  String get channelSearchOpenFailedBody =>
      'Bu mesaj artık yok veya sohbete erişimini kaybettin.';

  @override
  String get channelSearchErrorTitle => 'Hata';

  @override
  String get channelSearchErrorFallback => 'Arama sırasında bir hata oluştu.';

  @override
  String get channelSearchLoadMoreFailed => 'Daha fazla sonuç yüklenemedi.';

  @override
  String get channelSearchTryAgain => 'Tekrar dene';

  @override
  String get channelSearchNothingToSearchTitle => 'Aranacak bir şey yok';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return '$query ifadesinin hiçbir bölümü uygulanamadı. Altı çizili değeri düzelt veya aranacak bir şey ekle.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Sonuçların yalnızca ilk $maxPagesString sayfası gösterilebilir. Daha belirli bir arama dene.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Sayfaya git: $page';
  }

  @override
  String get uiPaginationJumpToPage => 'Sayfaya atla';

  @override
  String get uiPaginationPageInputLabel => 'Sayfaya git';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Arama kapsamı: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Sıralama modu: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescMentions => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'bağlantı, gömülü içerik, görsel, video, ses, dosya, çıkartma, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescOn => 'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescIn => 'bir kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'true or false';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'kullanıcı, bot veya webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'bir alan adı, ör. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'ek dosya adının bir kısmı';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'bir dosya uzantısı, ör. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'timestamp or relevance';

  @override
  String get channelHeaderSearchFilterDescOrder => 'asc or desc';

  @override
  String get channelHeaderSearchFilterDescExcludeUser =>
      'bir kullanıcıyı hariç tut';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return '$values hariç tut';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => 'bir kanalı hariç tut';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'bir alan adını hariç tut, ör. example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'ek dosya adının bir kısmını hariç tut';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'bir dosya uzantısını hariç tut, ör. png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Arama kapsamı: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Arama önerileri';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Ok tuşları önerilerde gezinir. Enter seçer, Esc temizler, Tab sonraki alana geçer.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öneri var',
      one: '1 öneri var',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Öneri $position / $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Adsız';

  @override
  String get channelSearchDateNow => 'Şimdi';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sonuç',
      one: '1 sonuç',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Kullanıcıya göre filtrele';

  @override
  String get channelDetailsSearchFilterByContent => 'İçeriğe göre filtrele';

  @override
  String get channelDetailsSearchSortBy => 'Sonuçları sıralama ölçütü';

  @override
  String get channelDetailsSearchIn => 'Şurada ara';

  @override
  String get channelDetailsSearchEmptyTitle => 'Bu konuşmada ara';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Mesajları bulmak için metin, yazar veya içerik filtresi gir.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Mesajlar indeksleniyor';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Arama bu kapsamı indekslemeyi bitirdikten kısa süre sonra tekrar dene.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Farklı arama terimleri veya filtreler dene.';

  @override
  String get channelDetailsMembersOnline => 'Çevrimiçi';

  @override
  String get channelDetailsMembersOffline => 'Çevrimdışı';

  @override
  String get channelDetailsMemberYou => 'Sen';

  @override
  String get channelDetailsSearchUsersHint => 'Kullanıcı ara';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'Üyeleri aramak için yaz';

  @override
  String get channelDetailsSearchUsersEmpty => 'Kullanıcı bulunamadı';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Kullanıcı yok';

  @override
  String get channelDetailsDone => 'Bitti';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Şunları içeren mesajları göster:';

  @override
  String get channelDetailsRetry => 'Tekrar dene';

  @override
  String get channelDetailsPinnedMessageTitle => 'Sabitlenmiş mesaj';

  @override
  String get channelDetailsSearchResultTitle => 'Arama sonucu';

  @override
  String get channelDetailsJumpToMessage => 'Mesaja atla';

  @override
  String get channelDetailsUnpinMessage => 'Mesajın sabitlemesini kaldır';

  @override
  String get channelDetailsCopyMessageLink => 'Mesaj bağlantısını kopyala';

  @override
  String get channelDetailsCopyMessageId => 'Mesaj kimliğini kopyala';

  @override
  String get channelDetailsMessageUnpinned => 'Mesajın sabitlemesi kaldırıldı';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Mevcut topluluk';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Mevcut DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Tüm topluluklar';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Yalnızca tüm DM\'ler';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tüm DM\'ler';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Yalnızca açık DM\'ler';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Açık DM\'ler';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tüm DM\'ler + topluluklar';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Açık DM\'ler + topluluklar';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Yalnızca mevcut toplulukta ara';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Yalnızca bu DM\'de ara';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Şu anda üyesi olduğun tüm topluluklarda';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Yalnızca bugüne kadar bulunduğun tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Bugüne kadar bulunduğun tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Yalnızca şu anda açık olan tüm DM\'lerinde';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Açık olan tüm DM\'lerinde';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Bugüne kadar bulunduğun tüm DM\'lerde + şu anda üyesi olduğun tüm topluluklarda';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Şu anda açık olan tüm DM\'lerinde + şu anda üyesi olduğun tüm topluluklarda';

  @override
  String get channelDetailsSearchSortNewest => 'Önce en yeni';

  @override
  String get channelDetailsSearchSortOldest => 'Önce en eski';

  @override
  String get channelDetailsSearchSortRelevance => 'En alakalı';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'En yeni mesajları önce göster';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'En eski mesajları önce göster';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'En alakalı mesajları önce göster';

  @override
  String get channelDetailsSearchContentImage => 'Görsel yükleme';

  @override
  String get channelDetailsSearchContentVideo => 'Video yükleme';

  @override
  String get channelDetailsSearchContentAudio => 'Ses yükleme';

  @override
  String get channelDetailsSearchContentFile => 'Dosya yükleme';

  @override
  String get channelDetailsSearchContentLink => 'Bağlantı';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Bağlantı önizlemesi veya gömülü içerik';

  @override
  String get channelDetailsSearchContentSticker => 'Çıkartma';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Yalnızca yüklenen görsel dosyaları';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Yalnızca yüklenen video dosyaları';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Yalnızca yüklenen ses dosyaları';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Yüklenen herhangi bir ek';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Mesaj metninde yazılı URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Yüklemeler değil, çözümlenmiş önizlemeler ve zengin gömülü içerikler';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Mesaja eklenmiş çıkartma';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tür';
  }

  @override
  String get personalNotesTitle => 'Kişisel notlar';

  @override
  String get personalNotesSubtitle =>
      'Düşüncelerin ve hatırlatıcıların için özel alanın';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName grubuna hoş geldin. Sohbeti başlatmak için arkadaşlarını ekle.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Grubu düzenle';

  @override
  String get groupDmWelcomeAddFriends => 'Gruba arkadaş ekle';

  @override
  String get dmGroupInvites => 'Davetler';

  @override
  String get groupDmEditTitle => 'Grubu düzenle';

  @override
  String get groupDmGroupName => 'Grup adı';

  @override
  String get groupDmMyGroup => 'Grubum';

  @override
  String get groupDmGroupNameMaxLength => 'Grup adı 100 karakteri geçmemeli';

  @override
  String get groupDmGroupIcon => 'Grup simgesi';

  @override
  String get groupDmUploadIcon => 'Simge yükle';

  @override
  String get groupDmChangeIcon => 'Simgeyi değiştir';

  @override
  String get groupDmRemoveIcon => 'Simgeyi kaldır';

  @override
  String get groupDmUpdated => 'Grup güncellendi';

  @override
  String get groupDmUpdateFailed => 'Grup güncellenemedi. Tekrar dene.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Hareketli simgeler desteklenmez. Statik bir görsel kullan.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Hareketli simgeler desteklenmiyor';

  @override
  String get groupDmIconFileTooLargeTitle => 'Simge dosyası çok büyük';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Simge dosyası çok büyük. $maxSize boyutundan daha küçük bir dosya seç.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Desteklenmeyen simge biçimi';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Desteklenmeyen dosya türü.';

  @override
  String get groupDmInvalidImage => 'Geçersiz görsel';

  @override
  String get groupDmInvalidImageBody =>
      'Bu görsel geçersiz. Başka bir tane dene.';

  @override
  String get groupDmAddFriends => 'Ekle';

  @override
  String get groupDmOrSendInvite => 'veya bir arkadaşına davet gönder:';

  @override
  String get groupDmGenerateInviteLink => 'Davet bağlantısı oluştur';

  @override
  String get groupDmCreateInvite => 'Oluştur';

  @override
  String get groupDmInviteExpires24Hours => 'Davetin 24 saat sonra sona erecek';

  @override
  String get groupDmAddFriendFailed =>
      'Bu arkadaş gruba eklenemedi. Lütfen tekrar dene.';

  @override
  String get groupDmGroupFull =>
      'Bu grup dolu. Daha fazla kişi eklemeden önce birini çıkar.';

  @override
  String get groupDmRateLimited =>
      'Çok hızlı gidiyorsun. Biraz bekleyip tekrar dene.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Bu kanalda davet oluşturma iznin yok.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Bu topluluk davet sınırına ulaştı.';

  @override
  String get groupDmCopyInviteFailed => 'Davet bağlantısı kopyalanamadı';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Yalnızca grup sahibi davetleri yönetebilir.';

  @override
  String get groupDmNoInvitesCreated => 'Henüz davet oluşturulmadı';

  @override
  String get groupDmLoadingInvites => 'Davetler yükleniyor...';

  @override
  String get groupDmInvitesLoadFailed => 'Davetler yüklenemedi. Tekrar dene.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Bu davet iptal edilsin mi? Geri alınamaz.';

  @override
  String get groupDmInviteRevoked => 'Davet iptal edildi';

  @override
  String get groupDmRemoveFromGroup => 'Gruptan çıkar';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName gruptan çıkarılsın mı?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Kaldır';

  @override
  String get groupDmRemovedFromGroup => 'Gruptan çıkarıldı';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName hâlâ grupta. Birazdan tekrar dene.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name tarafından oluşturuldu. $time sonra sona eriyor.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return '$channelName kanalında daha eski mesaj yok.';
  }

  @override
  String get personalNotesComposerHint => 'Kendine mesaj gönder';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelName kanalına mesaj gönder';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientName kişisine mesaj gönder';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupName grubuna mesaj gönder';
  }

  @override
  String get groupDmComposerHint => 'Gruba mesaj gönder';

  @override
  String get composerHint => 'Mesaj';

  @override
  String get composerOpenExpressionPicker => 'İfade seçiciyi aç';

  @override
  String get composerShowKeyboard => 'Klavyeyi göster';

  @override
  String get composerCloseAttachmentPanel => 'Ek seçiciyi kapat';

  @override
  String get composerSendMessage => 'Mesaj gönder';

  @override
  String get chatAttachmentPanelPhotos => 'Fotoğraflar';

  @override
  String get chatAttachmentPanelFiles => 'Dosyalar';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Fotoğraf kitaplığına erişim gerekiyor';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Son fotoğraflara ve videolara göz atmak ve bunları eklemek için fotoğraf kitaplığına erişime izin ver.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Ayarları aç';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Burada yalnızca paylaşmayı seçtiğin fotoğraf ve videolar gösterilir.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Yönet';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', gönderiliyor';

  @override
  String get messageAccessibilityFailedSuffix => ', gönderilemedi';

  @override
  String get messageAccessibilityAttachmentSummary => 'bir ek';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count ek';
  }

  @override
  String get messageAccessibilityImageSummary => 'bir görsel';

  @override
  String get messageAccessibilityVideoSummary => 'bir video';

  @override
  String get messageAccessibilityAudioSummary => 'bir ses dosyası';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '$name çıkartması';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return '$filename dosyası';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'spoiler olarak işaretlenmiş bir ek';

  @override
  String get messageAccessibilityEmbedSummary => 'gömülü içerik';

  @override
  String get messageAccessibilityEmptySummary => 'bir mesaj';

  @override
  String get personalNotesPrivateSpace => 'Özel alanın';

  @override
  String get purgePersonalNotes => 'Kişisel notları temizle';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Bu işlem, kişisel notlarındaki her mesajı ve eki kalıcı olarak silecek. Bu geri alınamaz.';

  @override
  String get purgePersonalNotesConfirmButton => 'Temizle';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count mesaj kişisel notlardan temizlendi';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Kişisel notlar zaten boştu';

  @override
  String get purgePersonalNotesFailed => 'Kişisel notlar temizlenemedi';

  @override
  String get userSettingsGroupYourAccount => 'Hesabın';

  @override
  String get userSettingsGroupBilling => 'Faturalandırma';

  @override
  String get userSettingsGroupApplication => 'Uygulama';

  @override
  String get userSettingsGroupDeveloper => 'Geliştirici';

  @override
  String get userSettingsGroupStaffOnly => 'Yalnızca personel';

  @override
  String get userSettingsSearchPlaceholder => 'Ayarlar arasında ara...';

  @override
  String get userSettingsSearchClear => 'Aramayı temizle';

  @override
  String get userSettingsSearchNoResults => 'Ayar bulunamadı';

  @override
  String get userSettingsCopyLinkToSection => 'Bölüm bağlantısını kopyala';

  @override
  String get userSettingsCopyLinkToPage => 'Sayfa bağlantısını kopyala';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName sayfası';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Güvenlik ve giriş';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Hediyeler';

  @override
  String get giftSettingsClaimAccountTitle => 'Hesabını sahiplen';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium hediye kodlarını kullanmak veya yönetmek için hesabını sahiplen.';

  @override
  String get giftSettingsRedeemTitle => 'Hediye kullan';

  @override
  String get giftSettingsRedeemDescription =>
      'Plutonium\'u hesabında kullanmak için bir hediye kodu gir.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Hediye kodunu gir…';

  @override
  String get giftSettingsRedeemButton => 'Kullan';

  @override
  String get giftSettingsRedeemSuccess =>
      'Hediye başarıyla kullanıldı. Plutonium\'un tadını çıkar.';

  @override
  String get giftSettingsPurchasedTitle => 'Satın alınan hediyeler';

  @override
  String get giftSettingsPurchasedDescription =>
      'Satın aldığın Plutonium hediye kodlarını yönet. Hediye URL\'sini özel biriyle paylaş veya kendin kullan!';

  @override
  String get giftSettingsEmptyTitle => 'Henüz hediye yok';

  @override
  String get giftSettingsEmptyDescription =>
      'Arkadaşlarınla paylaşmak için Plutonium sekmesinden bir Plutonium hediyesi satın al.';

  @override
  String get giftSettingsGoToPlutonium => 'Plutonium\'a git';

  @override
  String get giftSettingsLoadFailedTitle => 'Hediye envanteri yüklenemedi';

  @override
  String get giftSettingsLoadFailedDescription => 'Daha sonra tekrar dene.';

  @override
  String get giftSettingsTryAgain => 'Tekrar dene';

  @override
  String get giftSettingsGiftUrl => 'Hediye URL\'si';

  @override
  String get giftSettingsCopy => 'Kopyala';

  @override
  String get giftSettingsCopied => 'Kopyalandı';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$date tarihinde satın alındı';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$date tarihinde kullanıldı';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$name tarafından kullanıldı';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Bu hediye kullanıldı';

  @override
  String get giftSettingsRedeemForYourself => 'Kendin için kullan';

  @override
  String get giftSettingsShareWithFriend => 'Bir arkadaşınla paylaş';

  @override
  String get giftLinkExpiredMessage => 'Bu hediye bağlantısının süresi doldu.';

  @override
  String get giftForSomeoneElse => 'Bu hediye başkası için.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Bu hediyeyi yalnızca $communityName üyeleri alabilir.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Bu hediyeyi yalnızca hediyenin ait olduğu topluluğun üyeleri alabilir.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'Bu hediye henüz $productName sahibi olmayan kişiler içindir.';
  }

  @override
  String giftForUser(String name) {
    return '$name için';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return '$communityName üyeleri için';
  }

  @override
  String get giftForAnyone => 'Bağlantıya sahip herkes';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Yalnızca $productName sahibi olmayanlar';
  }

  @override
  String get giftBusy =>
      'Şu anda biri bu hediyeyi alıyor. Birazdan tekrar dene.';

  @override
  String get giftUpdateFailedTitle => 'Hediye güncellenemedi';

  @override
  String get giftUpdateFailedMessage => 'Birazdan tekrar dene.';

  @override
  String get giftManage => 'Hediyeyi yönet';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bağlantının süresi $count dakika sonra doluyor',
      one: 'Bağlantının süresi 1 dakika sonra doluyor',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bağlantının süresi $count saat sonra doluyor',
      one: 'Bağlantının süresi 1 saat sonra doluyor',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bağlantının süresi $count gün sonra doluyor',
      one: 'Bağlantının süresi 1 gün sonra doluyor',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Bağlantının süresi doldu';

  @override
  String get giftNewLinkMade =>
      'Yeni bağlantı oluşturuldu. Eski bağlantı artık çalışmıyor.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta',
      one: '1 hafta',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
      one: '1 ay',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl',
      one: '1 yıl',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Göndermeye hazır';

  @override
  String get giftInventoryReadyDescription =>
      'Sen gönderene kadar bunları kimse alamaz.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count adet hazır';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count adet hazır';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$name için $length';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$communityName üyeleri için $length';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, bağlantıya sahip herkes';
  }

  @override
  String get giftInventorySendOne => 'Bir tane gönder';

  @override
  String get giftInventorySendSeveral => 'Birkaç tane gönder';

  @override
  String get giftInventoryCopyLinks => 'Bağlantıları kopyala';

  @override
  String get giftInventoryDownloadLinks => 'Bağlantıları indir';

  @override
  String get giftInventoryLinksSaved => 'Hediye bağlantıları kaydedildi';

  @override
  String get giftInventoryMoreActions => 'Diğer işlemler';

  @override
  String get giftInventoryRedeemOneForYourself => 'Kendin için bir tane kullan';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Bu hediye kendin için kullanılsın mı?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'Hesabına $duration ekler ve sonrasında bunu kimseye gönderemezsin.';
  }

  @override
  String get giftInventorySentTitle => 'Gönderildi';

  @override
  String get giftInventoryClaimedTitle => 'Alındı';

  @override
  String get giftInventoryClaimedDescription => 'Son 7 günde alınan hediyeler.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return '$date tarihinde $name tarafından alındı';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return '$date tarihinde alındı';
  }

  @override
  String get giftInventoryCopyLink => 'Bağlantıyı kopyala';

  @override
  String get giftInventoryEdit => 'Düzenle';

  @override
  String get giftInventoryNewLink => 'Yeni bağlantı';

  @override
  String get giftInventoryStopLink => 'Bağlantıyı durdur';

  @override
  String get giftInventoryLinkStopped =>
      'Bağlantı durduruldu. Hediye tekrar gönderilmeye hazır.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Şu anda alınamıyor. Başka birini seçmek için düzenle.';

  @override
  String get giftInventoryLinkCopied => 'Hediye bağlantısı kopyalandı';

  @override
  String get giftSendTitle => 'Bir hediye gönder';

  @override
  String giftSendDurationTitle(String duration) {
    return '$duration gönder';
  }

  @override
  String get giftEditTitle => 'Hediyeyi düzenle';

  @override
  String get giftSendGiftField => 'Hediye';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, $count adet hazır';
  }

  @override
  String get giftSendWhoCanClaim => 'Kimler alabilir';

  @override
  String get giftSendSpecificPerson => 'Belirli bir kişi';

  @override
  String get giftSendCommunityMembers => 'Bir topluluğun üyeleri';

  @override
  String get giftSendPersonField => 'Kişi';

  @override
  String get giftSendChoosePerson => 'Bir kişi seç';

  @override
  String get giftSendSearchPeople => 'Kişi ara';

  @override
  String get giftSendNoPeople => 'Kişi bulunamadı';

  @override
  String get giftSendCommunityField => 'Topluluk';

  @override
  String get giftSendChooseCommunity => 'Bir topluluk seç';

  @override
  String get giftSendAnyoneNote =>
      'Bağlantıyı gören herkes bunu alabilir, bir komut dosyasıyla bile.';

  @override
  String get giftSendLinkExpires => 'Bağlantı geçerlilik sonu';

  @override
  String get giftSendKeepCurrent => 'Mevcut olanı koru';

  @override
  String get giftSendNever => 'Asla';

  @override
  String get giftSendOneHour => '1 saat';

  @override
  String get giftSendOneDay => '1 gün';

  @override
  String get giftSendSevenDays => '7 gün';

  @override
  String get giftSendThirtyDays => '30 gün';

  @override
  String giftSendPostInChannel(String channelName) {
    return '#$channelName kanalında paylaş';
  }

  @override
  String get giftSendSend => 'Gönder';

  @override
  String get giftSendAsDm => 'DM olarak gönder';

  @override
  String get giftSendAnother => 'Bir tane daha gönder';

  @override
  String get giftSendBuyMore => 'Daha fazla satın al';

  @override
  String get giftSendBuyGift => 'Bir hediye satın al';

  @override
  String get giftSendNoGiftsReady => 'Göndermeye hazır hediyen yok.';

  @override
  String get giftSendSentTitle => 'Hediye gönderildi';

  @override
  String get giftSendLinkCopiedTitle => 'Hediye bağlantısı kopyalandı';

  @override
  String get giftSendLinkReadyTitle => 'Hediye bağlantısı hazır';

  @override
  String get giftSendNotDelivered =>
      'Hediye bağlantısı hazır ancak gönderilemedi. Bağlantıyı kopyalayıp kendin gönder.';

  @override
  String get giftSendCopy => 'Kopyala';

  @override
  String get giftSendUpdated => 'Hediye güncellendi';

  @override
  String get giftSendSave => 'Kaydet';

  @override
  String get giftSendCancel => 'İptal';

  @override
  String get giftSendDone => 'Tamam';

  @override
  String get giftSendHowMany => 'Kaç tane';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı oluştur',
      one: '1 bağlantı oluştur',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı hazır',
      one: '1 bağlantı hazır',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: '$requested hediye seçtin ancak daha azı hazırdı.',
      one: '1 hediye seçtin ancak daha azı hazırdı.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'İndir';

  @override
  String get giftSendPostFailedTitle => 'Hediye paylaşılamadı';

  @override
  String get giftSendPostFailedMessage => 'Birazdan tekrar dene.';

  @override
  String get giftQuantityLabel => 'Kaç tane';

  @override
  String get giftQuantityDecrease => 'Bir hediye az';

  @override
  String get giftQuantityIncrease => 'Bir hediye daha';

  @override
  String giftPurchaseTitle(String productName) {
    return '$productName hediye et';
  }

  @override
  String get giftPurchaseLength => 'Hediye süresi';

  @override
  String get giftPurchaseOneYear => '1 yıl';

  @override
  String get giftPurchaseSixMonths => '6 ay';

  @override
  String get giftPurchaseOneMonth => '1 ay';

  @override
  String giftPurchaseSavePercent(int percent) {
    return '%$percent tasarruf et';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$total karşılığında $count hediye satın al',
      one: '$total karşılığında 1 hediye satın al',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable => 'Hediyeler şu anda mevcut değil.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hediyeni $name adlı kişiye göndermek ister misin?',
      one: '$length süreli hediyeni $name adlı kişiye göndermek ister misin?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hediyeni burada paylaşmak ister misin?',
      one: '$length süreli hediyeni burada paylaşmak ister misin?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Gönder';

  @override
  String get giftChatNotNow => 'Şimdi değil';

  @override
  String get giftCsvLength => 'Süre';

  @override
  String get giftCsvLink => 'Bağlantı';

  @override
  String get giftCsvRules => 'Kimler alabilir';

  @override
  String get giftCsvExpires => 'Bağlantı geçerlilik sonu';

  @override
  String get giftCsvStatus => 'Durum';

  @override
  String get giftCsvNotClaimed => 'Henüz alınmadı';

  @override
  String get giftCsvClaimed => 'Alındı';

  @override
  String get giftCsvReady => 'Göndermeye hazır';

  @override
  String get giftCsvNever => 'Asla';

  @override
  String get premiumMonthly => 'Aylık';

  @override
  String get premiumYearly => 'Yıllık';

  @override
  String get premiumBuyGift => 'Hediye satın al';

  @override
  String get premiumScrollPrompt =>
      'Plutonium\'un sunduğu tüm avantajları görmek için aşağı kaydır';

  @override
  String get premiumFreeVsPlutonium => 'Ücretsiz ve Plutonium';

  @override
  String get premiumFreeColumn => 'Ücretsiz';

  @override
  String get premiumGiftBannerOne => 'Yeni bir hediye kodun seni bekliyor!';

  @override
  String premiumGiftBannerMany(int count) {
    return '$count yeni hediye kodun seni bekliyor!';
  }

  @override
  String get premiumViewGifts => 'Hediyeleri görüntüle';

  @override
  String get premiumReadyToUpgrade => 'Yükseltmeye hazır mısın?';

  @override
  String get premiumReadyToBuyGift => 'Hediye satın almaya hazır mısın?';

  @override
  String get premiumManageSubscription => 'Aboneliği yönet';

  @override
  String get premiumRedeemGiftCode => 'Hediye kodunu kullan';

  @override
  String get premiumGiftBadge => 'Hediye';

  @override
  String get premiumCancelSubscriptionTitle => 'Abonelik iptal edilsin mi?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Avantajların bir sonraki yenileme tarihine kadar devam eder, ardından yeniden abone olup abone geçmişini korumak için 3 günlük ödemesiz dönemin olur.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Aboneliği iptal et';

  @override
  String get premiumPurchaseHistoryTitle => 'Satın alma geçmişi';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Son faturaların. Aboneliğinin ödeme yöntemini değiştirmek için fatura portalında bir yöntem ekle veya seç ve varsayılan yap.';

  @override
  String get premiumManagePaymentMethods => 'Ödeme yöntemlerini yönet';

  @override
  String get premiumSelfServeRefundButton => 'Son satın almayı iade et';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alarak <terms>Hizmet Şartlarını</terms> ve <privacy>Gizlilik Politikasını</privacy> kabul etmiş olursun.',
      'terms':
          'Satın alarak <terms>Hizmet Şartlarını</terms> kabul etmiş olursun.',
      'other':
          'Satın alarak <privacy>Gizlilik Politikasını</privacy> kabul etmiş olursun.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alırken <terms>Hizmet Şartlarını</terms> ve <privacy>Gizlilik Politikasını</privacy> kabul ettin.',
      'terms': 'Satın alırken <terms>Hizmet Şartlarını</terms> kabul ettin.',
      'other':
          'Satın alırken <privacy>Gizlilik Politikasını</privacy> kabul ettin.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Hizmet Şartları</terms> ve <privacy>Gizlilik Politikası</privacy>',
      'terms': '<terms>Hizmet Şartları</terms>',
      'other': '<privacy>Gizlilik Politikası</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$date tarihine kadar aktif';
  }

  @override
  String get premiumSubscriptionCanceling => 'İptal ediliyor';

  @override
  String premiumCancelsOn(String date) {
    return '$date tarihinde iptal edilir. Avantajlar o tarihe kadar aktif kalır.';
  }

  @override
  String get premiumReactivateSubscription => 'Yeniden etkinleştir';

  @override
  String premiumGiftedUntil(String date) {
    return '$date tarihine kadar hediye edildi. Otomatik olarak yenilenmez.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Hediye süren sona erdi. Plutonium\'u korumak için abone ol.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Abone olursan ücret hemen alınır. Kalan hediye süren, ücretli dönemin bitiminden sonra eklenir.';

  @override
  String get premiumComparisonFeatureColumn => 'Özellik';

  @override
  String get premiumDisclaimerRefund =>
      'Ödemeden sonraki 3 gün içinde, 30 günde bir kez olmak üzere iadeyi kendin başlatabilirsin. Aboneliği iade etmek aboneliği iptal eder. AB/AEA alıcıları, içeriğe hemen erişmek için ödeme sırasında 14 günlük cayma hakkından feragat eder. Ödeme itirazı yerine uygulama içi iade düğmesini kullan. Ödeme itirazları hesabını kalıcı olarak kısıtlayabilir. Stripe ödemeyi güvenli bir şekilde işler. Kart numaranın tamamını asla görmeyiz.';

  @override
  String get premiumTermsOfService => 'Hizmet şartları';

  @override
  String get premiumPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get premiumCheckoutStartFailedTitle => 'Ödeme başlatılamadı';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Ödeme başlatılırken bir sorun oluştu. Lütfen birazdan tekrar dene.';

  @override
  String get premiumPlanUnavailable =>
      'Bu plan kullanılamıyor. Destekle iletişime geç.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Bu plan kullanılamıyor. Bu Fluxer sunucusunun yöneticileriyle iletişime geç.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Uygulamanın bu sürümünde fiyatlar biraz daha yüksektir, çünkü her ödemenin $percent kadarı dağıtım maliyetine gider.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Ödemeyi tamamla';

  @override
  String get premiumCompletePaymentBody =>
      'Ödemeyi tamamlamak için şimdi Stripe\'a yönlendiriliyorsun. Tamamladıktan sonra Fluxer\'a geri dön.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Ödeme yöntemi seç';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Brezilya\'daki bankandan doğrudan yinelenen ödemeleri yetkilendirmek için Pix automático ile öde. Ya da Stripe\'ın bir sonraki ekranında kredi kartı girmek için Kart kullan seçeneğini seç.';

  @override
  String get premiumUsePix => 'Pix kullan';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Hindistan\'daki bankandan RBI uyumlu bir e-talimat oluşturmak için UPI ile öde. Ya da Stripe\'ın bir sonraki ekranında kredi kartı girmek için Kart kullan seçeneğini seç.';

  @override
  String get premiumUseUpi => 'UPI kullan';

  @override
  String get premiumUseCard => 'Kart kullan';

  @override
  String get premiumCustomerPortalOpenFailedTitle => 'Fatura portalı açılamadı';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Fatura portalı açılırken bir sorun oluştu. Lütfen birazdan tekrar dene.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Zaten Visionary üyesisin';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zaten kalıcı erişim içerir, bu yüzden yinelenen bir aboneliğe gerek yok. Yine de başkalarına hediye alabilirsin.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonelik zaten mevcut';

  @override
  String get premiumExistingSubscriptionBody =>
      'Bu hesap için mevcut bir Fluxer Plutonium aboneliği bulduk. Ödeme ayrıntılarını güncellemek veya yenileme durumunu kontrol etmek için aboneliğini güvenli fatura portalından yönetebilirsin. Ödemeni az önce yaptıysan bir dakika bekleyip bu sayfayı yeniden aç.';

  @override
  String get premiumPurchasesDisabledTitle => 'Satın alımlar kullanılamıyor';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa $supportEmail ile iletişime geç.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa bu Fluxer sunucusunun yöneticileriyle iletişime geç.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium satın almak için hesabını sahiplen.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium satın almadan önce e-postanı doğrulaman gerekiyor.';

  @override
  String get premiumPerkCommunities => 'Topluluklar';

  @override
  String get premiumPerkMessageCharacterLimit => 'Mesaj karakter sınırı';

  @override
  String get premiumPerkFileUploadSize => 'Dosya yükleme boyutu';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Hareketli emoji kullanımı';

  @override
  String get premiumPerkVideoQuality => 'Video kalitesi';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Hareketli avatarlar ve profil afişleri';

  @override
  String get premiumPerkEarlyAccess => 'Yeni özelliklere erken erişim';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '4K/60fps\'e kadar';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly veya $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'veya';

  @override
  String get storePlutoniumManageHeading => 'Aboneliğin';

  @override
  String get storePlutoniumCompareProfile =>
      'Her topluluk için ayrı bir profil';

  @override
  String get storePlutoniumCompareBadge => 'Profilindeki abone rozeti';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Kaydedebileceğin görüntülü arama arka planları';

  @override
  String get storePlutoniumCompareCommunities => 'Katılabileceğin topluluklar';

  @override
  String get storePlutoniumCompareCharacters => 'Tek bir mesajdaki karakterler';

  @override
  String get storePlutoniumCompareUpload => 'Yükleyebileceğin en büyük dosya';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Mesajlarda hareketli emoji kullan';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Herhangi bir toplulukta özel emoji ve çıkartma kullan';

  @override
  String get storePlutoniumCompareAvatar => 'Hareketli avatar ve profil afişi';

  @override
  String get storePlutoniumCompareThemes => 'Uygulama için özel temalar';

  @override
  String get premiumPageTagFootnoteTags =>
      'Yalnızca aynı kullanıcı adına sahip başka kimsenin kullanmadığı bir etiket seçebilirsin. Kullanıcı adlarında büyük/küçük harf ayrımı yoktur, bu nedenle Mina#4821 ve mina#4821 aynı sayılır.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return '#0000 etiketi $productName Visionary üyelerine ayrılmıştır.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'Visionary hakkında daha fazla bilgi al.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Abone olarak $productName uygulamasına destek olur ve şunların kilidini açarsın';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return '$size boyutuna kadar yükleme';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText karaktere kadar mesaj gönder',
      one: '$countText karaktere kadar mesaj gönder',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Tüm sohbetlerde özel emojiler ve çıkartmalar';

  @override
  String get storePlutoniumHighlightProfile =>
      'Hareketli profil, rozet ve özel etiket numarası';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Her topluluk için ayrı bir profil';

  @override
  String get storePlutoniumHighlightsMore => 'Ve daha fazlası';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'İptal edene kadar Google Play üzerinden otomatik olarak yenilenir.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'İptal edene kadar App Store üzerinden otomatik olarak yenilenir.';

  @override
  String get storePlutoniumAppleEula =>
      'Apple\'ın standart Kullanım Koşulları (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Satın alımları geri yükle';

  @override
  String get storePlutoniumRestoreDone => 'Plutonium aboneliğin geri yüklendi.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Bu Apple Hesabı için geri yüklenecek bir Plutonium aboneliği yok.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Satın alımlar geri yüklenemedi. Birazdan tekrar dene.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Zaten bir Fluxer Plutonium aboneliğin var.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Bu cihazdaki Apple Hesabı, farklı bir Fluxer hesabı için zaten Plutonium ödemesi yapıyor.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium eklenmedi';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store satın alımını onayladı ancak Plutonium bu hesaba eklenemedi. Tekrar denemek için “Satın alımları geri yükle” seçeneğine dokun veya sorun devam ederse destek ekibiyle iletişime geç.';

  @override
  String get storePlutoniumWaiting =>
      'Satın alma alındı. Plutonium etkinleştiğinde burada görünecek.';

  @override
  String get storePlutoniumApprovalPending =>
      'Satın alımın onay bekliyor. Onaylandığında Plutonium hesabına eklenir.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium planları yüklenemedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get storePlutoniumRetry => 'Tekrar dene';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/yıl';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/ay';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Yıllık ödeme, aylık ödemeye göre %$percent daha ucuz.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return '%$percent tasarruf et';
  }

  @override
  String get premiumPageSubscribeYearly => 'Yıllık abone ol';

  @override
  String get premiumPageSubscribeMonthly => 'Aylık abone ol';

  @override
  String get premiumPageRedeemGiftCode => 'Hediye kodu kullan';

  @override
  String premiumPageGift(String premiumProductName) {
    return '$premiumProductName hediye et';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName, insanların $productName uygulamasını desteklemesinin ana yolu. Karşılığında kendi hesabında daha yüksek sınırlar ve birkaç ekstra özellik kazanırsın.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return '$premiumProductName hakkında daha fazla bilgi';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return '$premiumProductName üyesisin. Bağımsız bir iletişim platformunu desteklediğin için teşekkürler.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return '$premiumProductName üyesisin.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Biri sana $premiumProductName hediye etti. Avantajların $date tarihine kadar etkin kalacak.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return '$premiumProductName avantajların sona erdi. Onları geri almak için yeniden abone ol.';
  }

  @override
  String get premiumPageGrace =>
      'Aboneliğini yenileyemedik. Avantajlarını korumak için ödeme yöntemini güncelle.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Hediye süren sona erdi. $premiumProductName kullanmaya devam etmek için abone ol.';
  }

  @override
  String get premiumPageAboutCompany =>
      'Fluxer, İsveç\'te küçük ve bağımsız bir şirket olan Fluxer Platform AB tarafından geliştiriliyor. Risk sermayesi almadık ve almayacağız da. Fluxer\'ın masraflarını, onu kullanan ve desteklemeyi seçen kişiler karşılıyor.';

  @override
  String get premiumPageAboutFounderRole => 'Fluxer\'ın kurucusu';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return '$productName neden $premiumProductName sunuyor';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return '$premiumProductName ile gelenler';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return '$resolution çözünürlük ve $fps fps\'e kadar ekran paylaşımı';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Masaüstü uygulamasında $resolution çözünürlük ve $fps FPS\'e kadar ekran paylaşımı';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return '$size boyutuna kadar dosya gönder';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution, $fps fps';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Kullanıcı adının sonundaki 4 haneli sayıyı seç';

  @override
  String get premiumPagePerkScreenShare => 'Ekran paylaşımı kalitesi';

  @override
  String get premiumPagePerkCamera => 'Kamera kalitesi';

  @override
  String get premiumPagePerkEntranceSound =>
      'Bir ses kanalına katıldığında çalan giriş sesi';

  @override
  String get premiumPageTagFootnoteMarker => 'Özel etiketler hakkında dipnot';

  @override
  String get premiumPageFreeTitle => 'Herkes için ücretsiz';

  @override
  String get premiumPageFreeAccountTitle => 'Hesabın';

  @override
  String get premiumPageFreeCommunityTitle => 'Her topluluk';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $countText topluluğa katıl',
      one: 'En fazla $countText topluluğa katıl',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText karaktere kadar mesajlar',
      one: '$countText karaktere kadar mesajlar',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls =>
      'Sesli ve görüntülü aramalar ile ekran paylaşımı';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText özel emoji',
      one: '$countText özel emoji',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText çıkartma',
      one: '$countText çıkartma',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Rol simgeleri';

  @override
  String get premiumPageFreeAnimatedIcon => 'Hareketli simge ve afiş';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText rol',
      one: '$countText rol',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText kanal',
      one: '$countText kanal',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'Ücretli topluluk yükseltmesi yok. $premiumProductName yalnızca senin hesabını değiştirir.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return '$productName uygulamasını desteklemenin diğer yolları';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'En çok önem verdiğin şey açık kaynak ve kendi sunucunda barındırma ise Operator Pass ve bağışlar $productName uygulamasını desteklemenin iyi yollarıdır.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'Numaralı bir sertifikayla gelen tek seferlik bir satın alma.';

  @override
  String get premiumPageDonateTitle => 'Bağış yap';

  @override
  String get premiumPageDonateBody =>
      'İstediğin tutarı bir kez, her ay veya her yıl bağışla.';

  @override
  String premiumPageClosing(String productName) {
    return '$productName uygulamasını desteklemeyi seçersen teşekkür ederiz.';
  }

  @override
  String get premiumPageClosingGift =>
      'Kalan hediye süren, ücretli döneminden sonra eklenir.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary zaten kalıcı erişim içerdiği için yinelenen bir aboneliğe gerek yok.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Gizlilik paneli';

  @override
  String get userSettingsNavAuthorizedApps => 'Yetkili uygulamalar';

  @override
  String get userSettingsNavBlockedUsers => 'Engellenen kullanıcılar';

  @override
  String get userSettingsNavLinkedDevices => 'Bağlı cihazlar';

  @override
  String get userSettingsNavConnections => 'Bağlantılar';

  @override
  String get userSettingsNavLookAndFeel => 'Görünüm';

  @override
  String get userSettingsNavAccessibility => 'Erişilebilirlik';

  @override
  String get userSettingsNavChat => 'Sohbet';

  @override
  String get userSettingsNavAudioAndVideo => 'Ses ve görüntü';

  @override
  String get userSettingsNavShortcuts => 'Kısayollar';

  @override
  String get audioAndVideoAudioSectionTitle => 'Ses';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Mikrofonunu, hoparlörlerini ve ses işleme ayarlarını yapılandır.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Kameranı ve ekran paylaşımı kaliteni yapılandır.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Arama sırasında davranış';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Sesli ve görüntülü aramalardaki onay uyarılarını yönet.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Giriş ve çıkış';

  @override
  String get audioAndVideoInputDeviceLabel => 'Giriş cihazı';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Çıkış cihazı';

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
  String get audioAndVideoDefaultDeviceLabel => 'Varsayılan';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Hoparlörü kullan';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Kapalıyken ses, ahizeden veya bağlı kulaklıktan çalınır.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Giriş sesi düzeyi';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Çıkış sesi düzeyi';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Ses işleme';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Odaklanmış ses';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Önerilen. Net konuşma için mikrofonunu temizler.';

  @override
  String get audioAndVideoDirectInputLabel => 'Doğrudan giriş';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sesini olduğu gibi gönderir. Harici ses yazılımı kullanıyorsan en iyisi budur.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Özel';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Gürültü engelleme, yankı engelleme ve kazanç ayarlarını kendin yap.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Gürültü engelleme';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Yok';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Yankı engelleme';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Otomatik kazanç kontrolü';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Mikrofon ses düzeyini dengeler, böylece sesin çok kısık çıkmaz.';

  @override
  String get audioAndVideoMutedSpeechLabel => 'Warn me if I talk while muted';

  @override
  String get audioAndVideoMutedSpeechDescription =>
      'During calls, shows a reminder with an unmute button.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Gürültü kapısı';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Tüm arka plan gürültüsünü korur.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Fan gibi sabit sesleri azaltır.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Sessiz olduğunda mikrofonunu kapatır. Konuşurken gürültüyü kaldırmaz.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Önerilen. Konuşurken klavye sesi ve fan uğultusu gibi gürültüleri kaldırır.';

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
    return '$requested başlatılamadı. Bunun yerine $effective kullanılıyor.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Hoparlörlerinin sesinin mikrofonuna geri gitmesini engeller.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Ses işleme (doğrudan giriş, ham)';

  @override
  String get voiceAudioProcessingFocusedVoice => 'Ses işleme (odaklanmış ses)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Ses işleme (özel, gelişmiş)';

  @override
  String get voiceAudioProcessingCustom => 'Ses işleme (özel)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Ses işleme (özel, gürültü engelleme yok)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Görünüşe göre $processor kullanıyorsun. Üzerine Fluxer\'ın ses işlemesini de eklemek sesin dalgalanmasına veya bozulmasına neden olabilir. Doğrudan giriş, sesini hiç değiştirmeden aktarır.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Doğrudan girişe geç';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Mikrofon testi';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mikrofon testini başlat';

  @override
  String get audioAndVideoMicTestStopLabel => 'Mikrofon testini durdur';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Kamerayı yansıt';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kamera kalitesi';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Ekran paylaşımı kalitesi';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Kare hızı';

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
  String get audioAndVideoQualitySourceLabel => 'Kaynak';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Yayın modu';

  @override
  String get audioAndVideoStreamingModeGaming => 'Oyun';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Ekran paylaşımı';

  @override
  String get audioAndVideoStreamingModeCustom => 'Özel';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'En fazla $resolution çözünürlükte akıcı $frameRate FPS';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'En fazla $resolution çözünürlükte keskin metin, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Kendi değerlerini belirle';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return '$preset ön ayarı tarafından ayarlandı. Burada bir değer seçersen Özel ön ayarına geçilir.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Kaydettiğin $savedResolution ($savedFrameRate FPS) ayarı $premiumProductName gerektiriyor, bu nedenle paylaşımlar $resolution ($frameRate FPS) kullanıyor.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Ekran paylaşımı';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return '$premiumProductName ile HD ekran paylaşımının kilidini aç';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Ekranını yüksek çözünürlükte (1080p), Quad HD (1440p) veya orijinal kaynak çözünürlüğünde, 60 FPS\'e kadar paylaş.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Uygulamada ekranını 1080p çözünürlükte, masaüstü uygulamasında ise Quad HD (1440p) veya orijinal kaynak çözünürlüğünde 60 FPS\'e kadar paylaş.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return '$premiumProductName edin';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Gelişmiş video ayarları';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Gelişmiş medya ayarlarını aç';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return '30 FPS üzerindeki kare hızları için $premiumProductName gerekir';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'Bu sunucu şu anda $resolution çözünürlükte ve $frameRate FPS\'e kadar ekran paylaşımına izin veriyor.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'iOS üzerinde ekran paylaşımı 1080p ile sınırlandırılmıştır.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Bit hızı';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'Otomatik seçildiğinde bit hızı çözünürlüğüne ve kare hızına göre ayarlanır. Daha yüksek değerler hızlı hareketleri daha keskin tutar ve daha fazla yükleme bant genişliği kullanır.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Otomatik';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Kameramı gizlerken sorma';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ekran paylaşımımı gizlerken sorma';

  @override
  String get userSettingsNavNotifications => 'Bildirimler';

  @override
  String get notificationsGeneralSectionTitle => 'Genel';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Bildirimleri etkinleştir';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Mesaj aldığında bildirim al. Cihaz ayarlarında $productName için bildirimlere izin vermen gerekebilir. Kanal/topluluk bazında ayarlar için bir topluluğun menüsünden bildirim ayarlarını aç.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Masaüstü bildirimlerini etkinleştir';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'İşletim sistemi bildirim merkezini kullanır. Kanal/topluluk bazında denetimler için bir topluluk simgesine sağ tıkla ve bildirim ayarlarını aç.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Anlık bildirim hareketsizlik süresi';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName, bilgisayarının başındayken mobil cihazlarına anlık bildirim göndermemeye çalışır. Anlık bildirim almadan önce masaüstünde ne kadar süre hareketsiz kalman gerektiğini seç.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute dakika';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes dakika';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Bahsetme tercihi';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Yanıt bahsetme tercihi';

  @override
  String get notificationsMentionNoPreferenceName => 'Tercih yok';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'Yanıt verirken senden @bahsedip bahsetmeyeceklerine kişiler karar verir.';

  @override
  String get notificationsMentionPreferMentionName => '@bahsedilmeyi tercih et';

  @override
  String get notificationsMentionPreferMentionBody =>
      'Yanıtlar varsayılan olarak senden @bahseder. Kişiler bunu uyarı görmeden kapatabilir.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      '@bahsedilmeyi tercih et, uyarıyla';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'Yanıtlar varsayılan olarak senden @bahseder. Kişiler @ düğmesinde bir kilit görür ve kapatmadan önce onaylamaları istenir.';

  @override
  String get notificationsMentionPreferNoMentionName =>
      '@bahsedilmemeyi tercih et';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'Yanıtlar varsayılan olarak senden @bahsetmez. Kişiler bunu uyarı görmeden açabilir.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      '@bahsedilmemeyi tercih et, uyarıyla';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'Yanıtlar varsayılan olarak senden @bahsetmez. Kişiler @ düğmesinde bir kilit görür ve açmadan önce onaylamaları istenir.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Uyarı';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Kilit';

  @override
  String get notificationsTtsSectionTitle => 'Metin okuma bildirimleri';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts sesli okumayı etkinleştir';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts mesajını sesli okusun. Bu ayar kapalıyken bu komutlar normal metin olarak kalır.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => 'Oynatma hızını ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Erişilebilirlik';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => 'bölümünden ayarla.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Otomatik mesaj seslendirmesi';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/tts komutuyla gelip gelmediğine bakılmaksızın gelen içeriği konuşmaya dönüştürür.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Tüm kanallar';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Hangi kanal açık olursa olsun, gelen her mesaj sesli okunsun.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Yalnızca aktif kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Yalnızca görüntülediğin kanalı seslendirir. Seslendirme kanallar arasında seni takip eder.';

  @override
  String get notificationsTtsModeNeverName => 'Asla otomatik okuma';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Birisi /tts komutunu manuel olarak çalıştırmadıkça sessiz kalır.';

  @override
  String get notificationsTtsModeAriaLabel => 'Tüm mesajları sesli oku';

  @override
  String get notificationsSoundsSectionTitle => 'Sesler';

  @override
  String get notificationsMasterVolumeLabel => 'Ana ses düzeyi';

  @override
  String get notificationsMasterVolumeDescription =>
      'Tüm ses efektlerinin düzeyini ayarlar. Sese özel geçersiz kılmalar bunu yok sayar.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Varsayılan ses düzeyine sıfırla';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Tüm bildirim seslerini kapat';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Mevcut bildirim sesi ayarların korunur.';

  @override
  String get notificationsSoundCooldownLabel => 'Ardışık mesajların sesini kıs';

  @override
  String get notificationsSoundCooldownDescription =>
      'Yalnızca bir sohbetteki ilk mesaj ses çalar. Hemen ardından gelen mesajlar sen sohbeti açana kadar sessiz gelir. Uygulama açıkken senden bahseden mesajlar her zaman ses çalar.';

  @override
  String get notificationsSoundCooldownDurationLabel =>
      'Şu kadar süre sessiz kal:';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Daha fazla ses efekti göster';

  @override
  String get notificationsShowFewerSoundEffects => 'Daha az ses efekti göster';

  @override
  String get notificationsPreviewSound => 'Sesi önizle';

  @override
  String get notificationsPerSoundVolumeTitle => 'Sese özel ses düzeyi';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Tek tek sesler için özel ses düzeyleri ayarla. Geçersiz kılma yapılmayan sesler ana ses düzeyini takip eder.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Etkin özel ses düzeyi geçersiz kılmaları: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Ana ayarı takip ediyor • %$effectiveValue';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label sesini ana ses düzeyine sıfırla';
  }

  @override
  String get notificationsResetAllOverrides => 'Tüm geçersiz kılmaları sıfırla';

  @override
  String notificationsMuteSound(String label) {
    return '$label sesini kapat';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label sesini aç';
  }

  @override
  String get notificationsSoundMessage => 'Topluluk mesajı bildirimleri';

  @override
  String get notificationsSoundDirectMessage => 'Direkt mesaj bildirimleri';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Mevcut kanal mesaj bildirimleri';

  @override
  String get notificationsSoundMute => 'Mikrofon kapatıldı';

  @override
  String get notificationsSoundUnmute => 'Mikrofon açıldı';

  @override
  String get notificationsSoundDeaf => 'Sağırlaştırıldı';

  @override
  String get notificationsSoundUndeaf => 'Sağırlaştırma kaldırıldı';

  @override
  String get notificationsSoundUserJoin => 'Kullanıcı kanala katıldı';

  @override
  String get notificationsSoundUserLeave => 'Kullanıcı kanaldan ayrıldı';

  @override
  String get notificationsSoundUserMove => 'Kullanıcı kanal değiştirdi';

  @override
  String get notificationsSoundViewerJoin => 'İzleyici yayına katıldı';

  @override
  String get notificationsSoundViewerLeave => 'İzleyici yayından ayrıldı';

  @override
  String get notificationsSoundVoiceDisconnect => 'Ses bağlantısı kesildi';

  @override
  String get notificationsSoundIncomingRing => 'Gelen arama';

  @override
  String get notificationsSoundCameraOn => 'Kamera açık';

  @override
  String get notificationsSoundCameraOff => 'Kamera kapalı';

  @override
  String get notificationsSoundScreenShareStart => 'Ekran paylaşımı başlatıldı';

  @override
  String get notificationsSoundScreenShareStop => 'Ekran paylaşımı durduruldu';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Anlık bildirim zaman aşımı güncellenemedi. Tekrar dene.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Bahsetme tercihi güncellenemedi. Tekrar dene.';

  @override
  String get notificationsPermissionDeniedTitle => 'Bildirimler engellendi';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Bildirimler etkinleştirilemedi. Devam etmek için bildirim izni ver.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Anlık bildirim sağlayıcısı';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dağıtıcı';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Seçilmedi';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'Dağıtıcı seç';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Anlık bildirim dağıtıcısını değiştir';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Ağ geçidi';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Arka plan teslimatı';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Kısıtlı';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Arka plan teslimatı kısıtlandı. Bildirimlerin zamanında gelmesi için Fluxer uygulamasının arka planda çalışmasına izin ver';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push aktarıcısı';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Kullanımda';

  @override
  String get notificationsPushDeliveryRelayOff => 'Kapalı';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Kullanılmıyor';

  @override
  String get notificationsPushRelaySectionTitle => 'Anlık bildirim aktarıcısı';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider anlık bildirimleri yalnızca kendi hizmeti üzerinden iletir, bu yüzden bu cihazın bildirimleri Fluxer aktarıcısından geçer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Fluxer anlık bildirim aktarıcısını kullan';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Bunu kapatırsan bu cihazın bildirim kaydı silinir ve cihaz anlık bildirim almayı bırakır.';

  @override
  String get pushRelayConsentTitle => 'Anlık bildirim aktarıcısı';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider anlık bildirimleri yalnızca kendi hizmeti üzerinden iletir, bu yüzden bu cihazın bildirimleri Fluxer aktarıcısından geçer.';
  }

  @override
  String get pushRelayConsentNoticePrefix =>
      'Bu cihazda anlık bildirimleri açmak için ';

  @override
  String get pushRelayConsentNoticeLink =>
      'Anlık bildirim aktarıcısı gizlilik bildirimini';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' kabul et. Cihaz başına yalnızca bir kez kabul etmen yeterli.';

  @override
  String get pushRelayConsentAgree => 'Kabul et ve devam et';

  @override
  String get pushRelayConsentDecline => 'Şimdi değil';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Cihazdaki bu hesap için anlık bildirimler kapalı kalacak. Bunları daha sonra bildirim ayarlarındaki \"$settingLabel\" seçeneğiyle açabilirsin.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Ayarları aç';

  @override
  String get userSettingsNavLanguageAndTime => 'Dil ve saat';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Arayüz dili';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Uygulama genelinde kullanılacak dili seç';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Saat biçimi';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Uygulama genelinde saatlerin nasıl görüntüleneceğini seç';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Saat biçimi seçimi';

  @override
  String get languageAndTimeTimeFormatAuto => 'Otomatik';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 saatlik';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 saatlik';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Uygulama dilinin saat biçimi: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Sistemin saat biçimi: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Saat biçimi için sistem yerel ayarını kullan';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Saat biçimi güncellenemedi';

  @override
  String get userSettingsNavDefaultApps => 'Varsayılan uygulamalar';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Web tarayıcısı';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Bir bağlantıya dokunduğunda hangi tarayıcının açılacağını seç.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Bir site için bir uygulama yüklüyse, bağlantılar önce o uygulamada açılır.';

  @override
  String get defaultAppsWebBrowserInApp => 'Uygulama içi tarayıcı';

  @override
  String get defaultAppsWebBrowserExternal => 'Harici tarayıcı';

  @override
  String get userSettingsNavAppIcon => 'Uygulama simgesi';

  @override
  String get appIconSectionTitle => 'Uygulama simgesi';

  @override
  String get appIconSectionDescription =>
      'Ana ekranında hangi simgenin görüneceğini seç.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Ana ekranında hangi simgenin görüneceğini seç. Simgeyi değiştirmek uygulamayı yeniden başlatır.';

  @override
  String get appIconAndroidChangeTitle => 'Uygulama simgesi değiştirilsin mi?';

  @override
  String get appIconAndroidChangeDescription =>
      'Yeni ana ekran simgesini uygulamak için Fluxer yeniden başlatılacak.';

  @override
  String get appIconAndroidChangeConfirm => 'Simgeyi değiştir';

  @override
  String get appIconOptionDefault => 'Varsayılan';

  @override
  String get appIconOptionStarfield => 'Yıldız alanı';

  @override
  String get appIconOptionSweden => 'İsveç';

  @override
  String get appIconOptionGreyscale => 'Gri tonlamalı';

  @override
  String get appIconOptionRainbow => 'Gökkuşağı';

  @override
  String get appIconOptionWaves => 'Dalgalar';

  @override
  String get appIconOptionChromaticAberration => 'Renk sapması';

  @override
  String get appIconOptionDefaultBrutalist => 'Brütalist';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Gri tonlamalı brütalist';

  @override
  String get appIconUnsupported =>
      'Uygulama simgesini değiştirme bu cihazda kullanılamıyor.';

  @override
  String get userSettingsNavAdvanced => 'Gelişmiş';

  @override
  String get advancedPerformanceReportingTitle => 'Performans raporlaması';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Çökme ve performans verilerini paylaşarak Fluxer\'ın bu uygulamadaki hataları düzeltmesine yardımcı ol. Bu ayar varsayılan olarak kapalıdır.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Çökme ve performans raporları gönder';

  @override
  String get advancedCrashReportingDescription =>
      'Raporlar, başka bir sunucuya giriş yapmış olsan bile Fluxer\'ın hata izleyicisine gider. Bu yüklemeye ait rastgele bir kimlikle ilişkilendirilir ve hesap kimliğini, sunucu adlarını veya mesaj içeriğini içermez.';

  @override
  String get observabilityReportingConsentTitle =>
      'Çökmeleri düzeltmeye yardım et';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer beklenmedik şekilde kapandı. Çökme raporu göndermek, sorunu daha hızlı bulup düzeltmemize yardımcı olur.';

  @override
  String get observabilityReportingConsentBody =>
      'Raporlar; çökme günlüklerini, hataları, performans verilerini, ağ isteği sürelerini ve bir soruna yol açan ekranlarla dokunuşları içerir ve bu yükleme için rastgele bir kimliğe bağlanır. Raporlar hiçbir zaman mesaj içeriği içermez ve yalnızca Fluxer\'ın kendi hata izleyicisine gider. Bunu istediğin zaman kapatabilirsin.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Daha sonra etkinleştirmek için Ayarlar → Gelişmiş → $reportingToggle yolunu izle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Çökme raporları gönder';

  @override
  String get observabilityReportingConsentDecline => 'Bir daha sorma';

  @override
  String get observabilityReportingConsentNotNow => 'Şimdi değil';

  @override
  String get advancedSettingsConfigure => 'Yapılandır';

  @override
  String get advancedSettingsCategoryPrivacy => 'Gizlilik';

  @override
  String get advancedSettingsCategoryAppearance => 'Görünüm';

  @override
  String get advancedSettingsCategoryAccessibility => 'Erişilebilirlik';

  @override
  String get advancedSettingsCategoryChat => 'Sohbet';

  @override
  String get advancedSettingsCategoryMedia => 'Medya';

  @override
  String get advancedSettingsCategoryVoice => 'Ses';

  @override
  String get advancedSettingsCategoryDeveloper => 'Geliştirici';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Metin seçimini etkinleştir';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Uygulamada metin seçimine izin ver';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Video önizleme küçük resimlerini etkinleştir';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Videoyu sararken küçük resim veya canlı kare göster';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Dokunsal geri bildirim';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Dokunma ve eylemler için titreşim geri bildirimi. Cihazlar arasında eşitlenmez.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko\'yu göster';

  @override
  String get advancedSettingShowNekoDescription =>
      'İmlecini kovalayan Neko kedisi';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Sohbet girişinde Neko\'yu göster';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Açılış ekranı yakınlaştırma animasyonu';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Açılış ekranından çıkarken logoyu küçült';

  @override
  String get advancedSettingSplashQuotesLabel => 'Açılış ekranı alıntıları';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Açılış ekranında rastgele bir alıntı gösterir. Cihazlar arasında eşitlenmez.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Klavye ipuçları';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Araç ipuçlarında klavye kısayolu ipuçları';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Favori kanalları göster';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Favori kanalları topluluk listesinde ve menülerde göster';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Ses kanalına katılma davranışı';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Topluluk sesli sohbetlerine katılmak için onay veya çift tıklama';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Ses kanallarına katılmak için çift tıklama gerektir';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Ses kanallarına katılmadan önce onayla';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF\'leri seçiciden onay almadan otomatik olarak gönder';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medya düğmeleri';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Medya eklerinde ve gömülü içeriklerde hangi düğmelerin ve göstergelerin görüneceğini özelleştir';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Göndermeden önce ekleri yükle';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Ekler, mesaj girişine eklenir eklenmez yüklenmeye başlar';

  @override
  String get advancedSettingStripTrackingLabel =>
      'URL\'lerden izleme parametrelerini kaldır';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Gönderdiğin mesajlardaki URL\'lerden izleme parametrelerini otomatik olarak kaldır';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Tüm harici bağlantılara güven';

  @override
  String get advancedSettingSearchEnginesLabel => 'Arama motorları';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Seçili metinden kullanılacak arama motorlarını yapılandır';

  @override
  String get advancedSettingTranslatorsLabel => 'Çevirmenler';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Seçili metinden kullanılacak çeviri sağlayıcılarını yapılandır';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Ters görsel arama';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Ters görsel arama sağlayıcıları';

  @override
  String get advancedSettingMessageActionBarLabel => 'Mesaj işlem çubuğu';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Mesajların üzerine gelindiğinde görünen işlem çubuğunu özelleştir';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'İfade otomatik tamamlama';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Mesaj giriş alanına iki nokta üst üste yazdığında nelerin görüneceğini seç';

  @override
  String get advancedSettingInputButtonsLabel => 'Mesaj giriş düğmeleri';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Mesaj girişinde hangi düğmelerin gösterileceğini seç';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Mesaj gönderirken en alta kaydır';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Bir mesaj gönderdikten sonra sohbetin nasıl ilerleyeceğini seç';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      '\"Tümünü okundu olarak işaretle\" onayını atla';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Tüm okunmamış gelen kutusu kanallarını onay sormadan hemen okundu olarak işaretle';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Sessize alınmış kanalları varsayılan olarak gizle';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Sessize aldığın kanalları topluluk kenar çubuklarından gizle';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF göstergesini göster';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Ek süresi dolma göstergesini göster';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Silme düğmesini göster';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'İndirme düğmesini göster';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Medyada “Favorilere ekle” düğmesini göster';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Gömülü içerik gizleme düğmesini göster';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Mesaj işlem çubuğunu göster';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Yalnızca diğer seçenekler düğmesini göster';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Hızlı tepkileri göster';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Shift ile genişletmeyi etkinleştir';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde varsayılan emojileri göster';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde özel emojileri göster';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde çıkartmaları göster';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF düğmesini göster';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Çıkartma düğmesini göster';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Emoji düğmesini göster';

  @override
  String get advancedSettingShowSendButtonLabel => 'Gönder düğmesini göster';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Yeni cihaz uyarılarını göster';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Yeni ses cihazı bağlandığında sor';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Bağlantı sesi düzeyi denetimleri';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Ses menülerinde cihaza özel katılımcı ses düzeyi kaydırıcılarını göster';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Ekran paylaşımı önizleme davranışı';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Önizleme, açılır pencere ve yayın küçük resmi davranışı';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Ekran paylaşımı kodeği';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Ekran paylaşımı için video kodeği';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Otomatik (önerilen)';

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
      'Arka planda ekran paylaşımı önizlememi duraklat';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Yayın önizleme küçük resmimi gizle';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Geliştirici modunu etkinleştir';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Geliştirici modunu etkinleştir';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Varsayılan arama motoru';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Seçili metni ararken varsayılan olarak hangi arama motorunun kullanılacağını seç.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Yerleşik arama motorları';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Yerleşik arama motorlarını etkinleştir veya devre dışı bırak. Etkin motorlar, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Özel arama motorları';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Özel bir URL deseniyle kendi arama motorlarını ekle. Arama metni için yer tutucu olarak \'$query\' kullan.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Arama motoru ekle';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aşağıdan en az bir arama motorunu etkinleştir.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Arama motorunu kaldır';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Varsayılan çevirmen';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Seçili metni çevirirken varsayılan olarak hangi çevirmenin kullanılacağını seç.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Yerleşik çevirmenler';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Yerleşik çevirmenleri etkinleştir veya devre dışı bırak. Etkinleştirilen çevirmenler, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Özel çevirmenler';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Özel bir URL deseniyle kendi çevirmenlerini ekle. Çevrilecek metin için yer tutucu olarak \'$query\' kullan.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Çevirmen ekle';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aşağıdan en az bir çeviri sağlayıcısını etkinleştir.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Çevirmeni kaldır';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Varsayılan ters görsel arama';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Bir görseli ararken hangi ters görsel arama hizmetinin varsayılan olarak kullanılacağını seç.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Yerleşik ters görsel arama';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Yerleşik ters görsel arama sağlayıcılarını etkinleştir veya devre dışı bırak. Etkin sağlayıcılar görsel seçeneklerinde görünür.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Özel ters görsel arama';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Özel bir URL deseniyle kendi ters görsel arama sağlayıcılarını ekle. Görsel URL\'si için yer tutucu olarak \'$url\' kullan.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Ters görsel arama ekle';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engine ile ara';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engine ile çevir';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aşağıdan en az bir ters görsel arama sağlayıcısını etkinleştir.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Ters görsel aramayı kaldır';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Arama motoru ekle';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Arama motorunu düzenle';

  @override
  String get advancedSettingAddTranslatorTitle => 'Çeviri sağlayıcısı ekle';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Çeviri sağlayıcısını düzenle';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Ters görsel arama motoru ekle';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Ters görsel arama motorunu düzenle';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Ad';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL deseni';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Arama motorum';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Çevirmenim';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Ters görsel aramam';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Arama metninin eklenmesi gereken yere \'$query\' ifadesini kullan.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Çevrilecek metnin eklenmesi gereken yere \'$query\' ifadesini kullan.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Görsel URL\'sinin eklenmesi gereken yere \'$url\' ifadesini kullan.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Ad gerekli.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URL deseni gerekli.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL deseni \'$query\' yer tutucusunu içermelidir.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL deseni \'$url\' yer tutucusunu içermelidir.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL deseni geçerli bir URL olmalıdır.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Ekle';

  @override
  String get advancedSettingEditSearchProviderAction => 'Düzenle';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Kaldır';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName kaldırılacak. Emin misin?';
  }

  @override
  String get userSettingsNavApplications => 'Uygulamalar';

  @override
  String get userSettingsNavAppLogs => 'Uygulama günlükleri';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fluxer uygulaması gizlilik politikası';

  @override
  String get userSettingsTitle => 'Ayarlar';

  @override
  String get userSettingsCopyAppInfo => 'Uygulama bilgilerini kopyala';

  @override
  String get userSettingsNavDeveloperTools => 'Geliştirici araçları';

  @override
  String get userSettingsNavLimitsConfig => 'Limit yapılandırması';

  @override
  String get userSettingsNavFeatureFlags => 'Özellik bayrakları';

  @override
  String get userSettingsNavHelp => 'Yardım ve destek';

  @override
  String get userSettingsNavWhatsNew => 'Yenilikler';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labs\'a katıl';

  @override
  String get userSettingsGiveFeedback => 'Geri bildirim ver';

  @override
  String get userSettingsNavAppLicenses => 'Uygulama lisansları';

  @override
  String get userSettingsAppLicensesDescription =>
      'Bu uygulamada kullanılan açık kaynaklı yazılımlar. Bu uygulama Flutter ile oluşturulmuştur.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Uygulama lisansları yüklenemedi.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisans',
      one: '1 lisans',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Çıkış yap';

  @override
  String get userSettingsLogOutConfirmTitle => 'Çıkış yapılsın mı?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'İstediğin zaman tekrar giriş yapabilirsin.';

  @override
  String get quickSwitcherTabSearch => 'Ara';

  @override
  String get quickSwitcherTabFriends => 'Arkadaşlar';

  @override
  String get quickSwitcherSearchPlaceholder => 'Kanal, kişi veya topluluk ara';

  @override
  String get quickSwitcherSearchFriends => 'Arkadaş ara';

  @override
  String get quickSwitcherNoMatchesFound => 'Eşleşme bulunamadı';

  @override
  String get quickSwitcherEmptyHint =>
      'Farklı bir ad dene veya sonuçları filtrelemek için @ / # / ! / * ön eklerini kullan.';

  @override
  String get quickSwitcherTitle => 'Hızlı geçiş';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Sonuçları daraltmak için $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix ile aramaya başla.';
  }

  @override
  String get discoverySidebarApps => 'Uygulamalar';

  @override
  String get discoverySidebarThemes => 'Temalar';

  @override
  String get discoverySidebarComingSoon => 'Çok yakında';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, yakında';
  }

  @override
  String get quickSwitcherSectionPeople => 'Kişiler';

  @override
  String get quickSwitcherSectionTextChannels => 'Metin kanalları';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Ses kanalları';

  @override
  String get quickSwitcherSectionCommunities => 'Topluluklar';

  @override
  String get quickSwitcherHomeLabel => 'Ana sayfa';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direkt mesajlar';

  @override
  String get quickSwitcherUserSettingsLabel => 'Kullanıcı ayarları';

  @override
  String get quickSwitcherNotificationsLabel => 'Bildirimler';

  @override
  String get quickSwitcherBookmarksLabel => 'Yer işaretleri';

  @override
  String get savedMessagesEmptyBody =>
      'Bir mesajı yer işaretlerine eklersen daha sonra burada bulabilirsin.';

  @override
  String get savedMessagesRemoveTooltip => 'Yer işaretini kaldır';

  @override
  String get savedMessagesAddedToast => 'Yer işaretlerine eklendi';

  @override
  String get savedMessagesRemovedToast => 'Yer işaretlerinden kaldırıldı';

  @override
  String get quickSwitcherMentionsLabel => 'Bahsetmeler';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Henüz arkadaş yok';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Başlamak için bir arkadaş ekle.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Bu aramaya uyan arkadaş bulunamadı';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Farklı bir ad dene.';

  @override
  String get uiClose => 'Kapat';

  @override
  String get chatJumpToBottom => 'En alta atla';

  @override
  String get chatUnreadDividerNew => 'Yeni';

  @override
  String get uiConfirm => 'Onayla';

  @override
  String get uiUnderstood => 'Anladım';

  @override
  String get uiLoading => 'Yükleniyor';

  @override
  String get uiSearch => 'Ara';

  @override
  String get uiStartCall => 'Aramayı başlat';

  @override
  String get uiStartVideoCall => 'Görüntülü arama başlat';

  @override
  String get uiPlay => 'Oynat';

  @override
  String get uiPause => 'Duraklat';

  @override
  String get uiDownload => 'İndir';

  @override
  String get uiMoreActions => 'Diğer işlemler';

  @override
  String get uiUnsavedChanges => 'Kaydedilmemiş değişiklikler';

  @override
  String get uiReset => 'Sıfırla';

  @override
  String get uiUnsavedChangesCareful =>
      'Dikkat — kaydedilmemiş değişikliklerin var';

  @override
  String get uiSaveChanges => 'Değişiklikleri kaydet';

  @override
  String get uiOpenColorPicker => 'Renk seçiciyi aç';

  @override
  String get uiSelectPlaceholder => 'Seç';

  @override
  String get uiSearchPlaceholder => 'Ara';

  @override
  String get uiNoOptionsFound => 'Seçenek bulunamadı';

  @override
  String get uiDismissNotification => 'Bildirimi kapat';

  @override
  String get uiColorPickerTitle => 'Renk seçici';

  @override
  String get mentionConfirmTitle => 'Herkesten bahsedilsin mi?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count üye bilgilendirilecek. Devam edilsin mi?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count çevrimiçi üye bilgilendirilecek. Devam edilsin mi?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Bu işlem, $roleName rolüne sahip $count üyeyi bilgilendirecek. Devam edilsin mi?';
  }

  @override
  String get mentionConfirmButton => 'Bahset';

  @override
  String get composerEmojiUnavailable => 'Bu emojiyi burada kullanamazsın.';

  @override
  String get instanceUrlLabel => 'Sunucu URL\'si';

  @override
  String get instanceUrlPlaceholder => 'fluxer.com';

  @override
  String get instanceUrlHelper =>
      'Resmi sunucu için fluxer.com\'u veya kendi barındırdığın bir sunucunun tam URL\'sini kullan.';

  @override
  String get resetToDefaultInstance => 'Fluxer\'a sıfırla';

  @override
  String get instanceConnect => 'Bağlan';

  @override
  String get instanceConnecting => 'Bağlanıyor…';

  @override
  String get instanceConnectFailed => 'Sunucuya bağlanılamadı';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain adresine bağlanılamadı. Tekrar dene.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Bu sunucunun yapılandırması okunamadı. Adresi kontrol edip tekrar dene.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Bu sunucudaki Fluxer sürümü bu uygulama için çok eski. $domain yöneticisinden Fluxer\'ı güncellemesini iste.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain, bu uygulamadan daha yeni bir Fluxer sürümü çalıştırıyor. Uygulamayı güncelleyip tekrar dene.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain güvenli bağlantı (https) kullanmıyor. Fluxer, yalnızca yerel ağındaki sunuculara http üzerinden bağlanır.';
  }

  @override
  String get instanceCompatibilityTitle => 'Bu sunucu kullanılamıyor';

  @override
  String get instanceCompatibilityRetry => 'Tekrar dene';

  @override
  String get instanceCompatibilityUpdateApp => 'Uygulamayı güncelle';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Güncellemeler için durum sayfasını kontrol et.';

  @override
  String get instanceCompatibilityStatusPageLink => 'durum sayfası';

  @override
  String get recentInstances => 'Son sunucular';

  @override
  String removeRecentInstance(String domain) {
    return '$domain adresini son sunuculardan kaldır';
  }

  @override
  String get instanceSheetTitle => 'Sunucuya bağlan';

  @override
  String get changeInstance => 'Değiştir';

  @override
  String get instanceConnectionRequired => 'Giriş yapmak için sunucuya bağlan';

  @override
  String get guildNavbarDirectMessages => 'Direkt mesajlar';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Toplulukları keşfet';

  @override
  String get discoveryExplore => 'Keşfet';

  @override
  String get discoveryExplorePublicCommunities =>
      'Herkese açık toplulukları keşfet';

  @override
  String get discoveryListingSubheading =>
      'Topluluğunu burada listelemek ister misin? Topluluk ayarları > Keşfet bölümündeki gereksinimleri karşılıyorsan başvur.';

  @override
  String get discoverySearchCommunities => 'Toplulukları ara';

  @override
  String get discoveryFilterByLanguage => 'Dile göre filtrele';

  @override
  String discoveryFilteringByLanguage(String language) {
    return '$language diline göre filtreleniyor';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return '“$query” için arama sonuçları';
  }

  @override
  String get discoveryAllLanguages => 'Tüm diller';

  @override
  String get discoveryAllCategories => 'Tümü';

  @override
  String get discoveryCategoryGaming => 'Oyun';

  @override
  String get discoveryCategoryMusic => 'Müzik';

  @override
  String get discoveryCategoryEntertainment => 'Eğlence';

  @override
  String get discoveryCategoryEducation => 'Eğitim';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Bilim ve teknoloji';

  @override
  String get discoveryCategoryContentCreator => 'İçerik üreticisi';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime ve manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmler ve TV';

  @override
  String get discoveryCategoryOther => 'Diğer';

  @override
  String get discoveryNoCommunitiesMatch => 'Hiçbir topluluk eşleşmiyor.';

  @override
  String get discoveryJoinCommunity => 'Topluluğa katıl';

  @override
  String get discoveryOpenCommunity => 'Topluluğu aç';

  @override
  String get discoveryPublicCommunity => 'Herkese açık topluluk';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return '$communityName topluluğunu önizle';
  }

  @override
  String get discoveryJoined => 'Katıldın';

  @override
  String discoveryOnlineCount(String count) {
    return '$count çevrimiçi';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString üye',
      one: '1 üye',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Açıklama yok.';

  @override
  String get discoveryCommunities => 'Topluluklar';

  @override
  String get discoveryJoinErrorGenericTitle => 'Bu topluluğa katılınamadı';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Bir şeyler ters gitti. Lütfen birazdan tekrar dene.';

  @override
  String get discoveryJoinErrorFullTitle => 'Bu topluluk dolu';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Bu topluluk üye sınırına ulaştı, bu yüzden şu anda katılamazsın.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Topluluk sınırına ulaştın';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Katılabileceğin en fazla topluluk sayısına ulaştın. Birinden ayrılıp tekrar dene.';

  @override
  String get discoveryJoinErrorBannedTitle => 'Bu topluluğa katılamazsın';

  @override
  String get discoveryJoinErrorBannedMessage => 'Bu topluluktan yasaklandın.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Bu topluluk artık kullanılamıyor';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Keşfet\'ten kaldırılmış veya yeni katılımları kapatmış olabilir. Sayfayı yenilediğinde bir daha görmezsin.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Çok hızlı gidiyorsun';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Lütfen biraz bekleyip tekrar dene.';

  @override
  String get guildNavbarAddCommunity => 'Topluluk ekle';

  @override
  String get guildNavbarHelp => 'Yardım';

  @override
  String get scrollIndicatorNew => 'Yeni';

  @override
  String get scrollIndicatorNewMessages => 'Yeni mesajlar';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName klasörünü daralt';
  }

  @override
  String get guildNavbarGuildSelected => 'seçildi';

  @override
  String get guildNavbarGuildUnread => 'okunmamış';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bahsetme',
      one: '1 bahsetme',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'sessize alındı';

  @override
  String get authShowPassword => 'Şifreyi göster';

  @override
  String get authHidePassword => 'Şifreyi gizle';

  @override
  String get authCheckStillWorking => 'Hâlâ üzerinde çalışılıyor…';

  @override
  String get authVerificationFailed => 'Doğrulama tamamlanamadı. Tekrar dene.';

  @override
  String get chatLoadingMessages => 'Mesajlar yükleniyor';

  @override
  String get friendsMessageFriend => 'Mesaj';

  @override
  String get friendsFriendActions => 'Arkadaş eylemleri';

  @override
  String get friendsAcceptRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get friendsDeclineRequest => 'Arkadaşlık isteğini reddet';

  @override
  String get friendsCancelRequest => 'Arkadaşlık isteğini iptal et';

  @override
  String get friendsOpenInbox => 'Gelen kutusu';

  @override
  String get friendsPageTitle => 'Arkadaşlarım';

  @override
  String get friendsActiveNowTitle => 'Şu an sesli sohbette';

  @override
  String get friendsActiveNowEmptyTitle => 'Ses kanalında kimse yok';

  @override
  String get friendsActiveNowEmptyBody =>
      'Ses kanalına katılan arkadaşların burada görünür.';

  @override
  String get friendsTabOnline => 'Çevrimiçi';

  @override
  String get friendsTabAll => 'Tümü';

  @override
  String get friendsTabPending => 'Beklemede';

  @override
  String get friendsTabBlocked => 'Engellenenler';

  @override
  String get friendsSearchOnline => 'Çevrimiçi arkadaş ara';

  @override
  String get friendsSearchAll => 'Arkadaş ara';

  @override
  String get friendsSearchPending => 'Bekleyen istekleri ara';

  @override
  String get friendsSearchBlocked => 'Engellenen kullanıcılarda ara';

  @override
  String get friendsEmptySearchTitle => 'Bu aramaya uyan arkadaş bulunamadı';

  @override
  String get friendsEmptySearchBody =>
      'Başka bir ad dene veya yazımını kontrol et.';

  @override
  String get friendsEmptyOnlineTitle => 'Çevrimiçi arkadaş yok';

  @override
  String get friendsEmptyOnlineBody =>
      'Çevrimiçi olduklarında burada görünecekler.';

  @override
  String get friendsEmptyAllTitle => 'Henüz arkadaş yok';

  @override
  String get friendsEmptyAllBody =>
      'Kullanıcı adını ve etiketini kullanarak bir arkadaş ekle.';

  @override
  String get friendsEmptyPendingTitle => 'Bekleyen istek yok';

  @override
  String get friendsEmptyPendingBody =>
      'Bekleyen arkadaşlık istekleri burada görünür.';

  @override
  String get friendsEmptyBlockedBody => 'Kimseyi engellemedin.';

  @override
  String get friendsOutgoingStatus => 'Giden arkadaşlık isteği';

  @override
  String get friendsBlockedStatus => 'Engellendi';

  @override
  String get profileRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get profileUnblockUser => 'Kullanıcının engelini kaldır';

  @override
  String get profileAcceptFriendRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get profileCancelFriendRequest => 'Arkadaşlık isteğini iptal et';

  @override
  String get profileSendFriendRequest => 'Arkadaş ekle';

  @override
  String get accountOverflowMenu => 'Hesap seçenekleri';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navNotifications => 'Bildirimler';

  @override
  String get navYou => 'Sen';

  @override
  String get guildFolderSettingsTitle => 'Klasör ayarları';

  @override
  String get guildFolderNameLabel => 'Klasör adı';

  @override
  String get guildFolderColorLabel => 'Klasör rengi';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Daraltıldığında simgeyi göster';

  @override
  String get guildFolderIconLabel => 'Klasör simgesi';

  @override
  String get guildFolderDelete => 'Klasörü sil';

  @override
  String get guildFolderIconFolder => 'Klasör';

  @override
  String get guildFolderIconStar => 'Yıldız';

  @override
  String get guildFolderIconHeart => 'Kalp';

  @override
  String get guildFolderIconBookmark => 'Yer işareti';

  @override
  String get guildFolderIconGameController => 'Oyun kumandası';

  @override
  String get guildFolderIconShield => 'Kalkan';

  @override
  String get guildFolderIconMusicNote => 'Müzik notu';

  @override
  String get guildFolderMarkAsRead => 'Klasörü okundu olarak işaretle';

  @override
  String get guildBulkMuteCommunities => 'Toplulukları sessize al';

  @override
  String get guildBulkUnmuteCommunities => 'Toplulukları sessizden çıkar';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Topluluk bildirim ayarları';

  @override
  String get guildBulkCommunityPrivacySettings => 'Topluluk gizlilik ayarları';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone ve @here\'a izin ver';

  @override
  String get guildBulkAllowRoleMentions => 'Rol bahsetmelerine izin ver';

  @override
  String get guildBulkEnableMobilePush =>
      'Mobil anlık bildirimleri etkinleştir';

  @override
  String get guildBulkDisableMobilePush => 'Mobil anlık bildirimleri kapat';

  @override
  String get guildBulkAllowDirectMessages => 'Direkt mesajlara izin ver';

  @override
  String get guildBulkBlockDirectMessages => 'Direkt mesajları engelle';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Bot direkt mesajlarına izin ver';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Bot direkt mesajlarını engelle';

  @override
  String get guildNavbarGroupDm => 'Grup DM';

  @override
  String get guildNavbarCreateChannel => 'Kanal oluştur';

  @override
  String get guildNavbarChannelType => 'Kanal türü';

  @override
  String get guildNavbarTextChannel => 'Metin';

  @override
  String get guildNavbarTextChannelDescription =>
      'Mesaj, görsel, GIF ve emoji gönder';

  @override
  String get guildNavbarVoiceChannel => 'Ses';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Sesli, görüntülü ve ekran paylaşımıyla takıl';

  @override
  String get guildNavbarLinkChannel => 'Bağlantı';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Harici bir web sitesine kısayol';

  @override
  String get guildNavbarNameLabel => 'Ad';

  @override
  String get guildNavbarNewChannelHint => 'yeni-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanal türü seçimi';

  @override
  String get guildNavbarPrivateChannel => 'Özel kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Yalnızca seçilen üyeler ve roller bu kanalı görebilecek.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Üyeler veya roller ekle';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Üyeleri veya rolleri ara';

  @override
  String get guildNavbarCreateCategory => 'Kategori oluştur';

  @override
  String get guildNavbarNewCategoryHint => 'Yeni kategori';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Arkadaşlarını $communityName topluluğuna davet et';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Alıcılar #$channelName kanalına yönlendirilecek';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Bu toplulukta davetler bir yönetici tarafından duraklatıldı. Bu davet oluşturulabilse de davetler yeniden etkinleştirilene kadar kabul edilemez.';

  @override
  String get guildNavbarSearchFriends => 'Arkadaş ara';

  @override
  String get guildNavbarNoFriendsYet => 'Henüz arkadaş yok';

  @override
  String get guildNavbarNoResults => 'Sonuç bulunamadı';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Ya da bir arkadaşına davet bağlantısı gönder:';

  @override
  String get guildNavbarInviteLink => 'Davet bağlantısı';

  @override
  String get guildNavbarCopy => 'Kopyala';

  @override
  String get guildNavbarCopied => 'Kopyalandı!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Davet bağlantının süresi 7 gün sonra dolar.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Bu davet bağlantısının süresi hiç dolmaz.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Davet bağlantının süresi $duration sonra dolar.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Davet bağlantısını düzenle';

  @override
  String get guildNavbarInviteLinkSettings => 'Davet bağlantısı ayarları';

  @override
  String get guildNavbarExpireAfter => 'Sona erme süresi';

  @override
  String get guildNavbarMaxUses => 'Maksimum kullanım sayısı';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Geçici üyelik ver';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Rol atanmadığı sürece üyeler çevrimdışı olduklarında kaldırılacaktır';

  @override
  String get guildNavbarCreateNewLink => 'Yeni bağlantı oluştur';

  @override
  String get guildNavbarSent => 'Gönderildi';

  @override
  String get guildNavbarInvite => 'Davet et';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Topluluktan ayrıl';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Bu topluluktan ayrılmak istediğinden emin misin? Artık hiçbir mesajı göremeyeceksin.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Topluluktan ayrıl';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Bu topluluktaki mesajların silinsin mi?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Burada, her kanalda gönderdiğin tüm mesajları kalıcı olarak sil. Geri alınamaz.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get guildNavbarDeletedYourMessages => 'Mesajların silindi';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'Mesajların silinemedi';

  @override
  String get guildNavbarRemoveOverride => 'Geçersiz kılmayı kaldır';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDate tarihine kadar sessize alındı';
  }

  @override
  String get channelMutedHint => 'Sessize alındı';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Yalnızca $productName personeli tarafından erişilebilir';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Bu toplulukta davetler şu anda duraklatıldı';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Davetler şüpheli bir baskından sonra duraklatıldı';

  @override
  String get guildNavbarDurationNever => 'asla';

  @override
  String get guildNavbarDuration30Minutes => '30 dakika';

  @override
  String get guildNavbarDuration1Hour => '1 saat';

  @override
  String get guildNavbarDuration6Hours => '6 saat';

  @override
  String get guildNavbarDuration12Hours => '12 saat';

  @override
  String get guildNavbarDuration1Day => '1 gün';

  @override
  String get guildNavbarDuration7Days => '7 gün';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count saniye';
  }

  @override
  String get guildNavbarNever => 'Asla';

  @override
  String get guildNavbarNoLimit => 'Sınır yok';

  @override
  String get guildNavbarOneUse => '1 kullanım';

  @override
  String guildNavbarUses(int count) {
    return '$count kullanım';
  }

  @override
  String get guildMenuMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get guildMenuInviteMembers => 'Üye davet et';

  @override
  String get guildMenuCommunitySettings => 'Topluluk ayarları';

  @override
  String get guildMenuEditCommunityProfile => 'Topluluk profilini düzenle';

  @override
  String get guildMenuUnmuteCommunity => 'Topluluğu sessizden çıkar';

  @override
  String get guildMenuMuteCommunity => 'Topluluğu sessize al';

  @override
  String get guildMenuHideMutedChannels => 'Sessize alınmış kanalları gizle';

  @override
  String get guildMenuDebugCommunity => 'Toplulukta hata ayıkla';

  @override
  String get guildMenuCopyCommunityId => 'Topluluk kimliğini kopyala';

  @override
  String get guildMenuReportCommunity => 'Topluluğu bildir';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Bitiş: $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Genel';

  @override
  String get guildMenuSettingsRoles => 'Roller ve izinler';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Çıkartmalar';

  @override
  String get guildMenuSettingsSafetyModeration => 'Güvenlik ve moderasyon';

  @override
  String get guildMenuSettingsActivityLog => 'Etkinlik günlüğü';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook\'lar';

  @override
  String get guildMenuSettingsDiscovery => 'Keşfet';

  @override
  String get guildMenuSettingsMembers => 'Üyeler';

  @override
  String get guildMenuSettingsInviteLinks => 'Davetler';

  @override
  String get guildMenuSettingsBans => 'Yasaklar';

  @override
  String get guildMenuSettingsChannels => 'Kanallar';

  @override
  String get guildSettingsNoPermission =>
      'Bu ayarlar sekmesini görüntüleme iznin yok.';

  @override
  String get guildSettingsOverviewIconTitle => 'Simge';

  @override
  String get guildSettingsOverviewBannerTitle => 'Afiş';

  @override
  String get guildSettingsOverviewNameTitle => 'Ad';

  @override
  String get guildSettingsOverviewNameHint => 'Harika topluluğum';

  @override
  String get guildSettingsCreateRole => 'Rol oluştur';

  @override
  String get guildSettingsRolesListTitle => 'Roller';

  @override
  String get guildSettingsRolesNewRole => 'Yeni rol';

  @override
  String get guildSettingsRolesDeleteRole => 'Rolü sil';

  @override
  String get guildSettingsRolesBackToRoles => 'Rollere geri dön';

  @override
  String get guildSettingsBackToSettings => 'Ayarlara geri dön';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" rolünü düzenle';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rol ayarlarını ve izinlerini yapılandır';

  @override
  String get guildSettingsRolesDisplaySection => 'Görünüm';

  @override
  String get guildSettingsRolesRoleName => 'Rol adı';

  @override
  String get guildSettingsRolesRoleColor => 'Rol rengi';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Bir renk yaz (hex, rgb(), hsl() veya ad) ya da seçiciyi kullan.';

  @override
  String get guildSettingsRolesShowSeparately => 'Bu rolü ayrı göster';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Bu role sahip üyeleri üye listesinde kendi bölümlerinde listeler.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Bu rolden bahsedilmesine izin ver';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Bu ayardan bağımsız olarak, \"$permission\" iznine sahip üyeler rollerden her zaman bahsedebilir.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rol simgesi';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Bir görsel yükle veya bir emoji seç. Üyelerde, simgesi olan en yüksek rollerinin simgesi görünür.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. En az $minimumSize, en fazla $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rol simgesi yükle';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Geçerli rol simgesi, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Geçerli rol simgesi, yüklenen görsel';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji seç';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Görsel yükle';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Simgeyi kaldır';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Hareketli simgeler desteklenmez. Statik bir görsel kullan.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Bu dosya türü desteklenmiyor. Desteklenen türler: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Bu görsel yüklenemedi. Başka bir tane dene.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Mesajlar böyle görünür';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rol simgesi, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rol simgesini kırp';

  @override
  String get roleIconCropSave => 'Simgeyi kaydet';

  @override
  String get roleIconCropSkip => 'Kırpmayı atla';

  @override
  String get roleIconCropFailed => 'Simge kırpılamadı. Tekrar dene.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Rol simgeni yeniden konumlandırmak için sürükle ve yakınlaştırmak için kaydırma tekerleğini veya kıstırma hareketini kullan. Önerilen minimum boyut $minimumWidth×$minimumHeight pikseldir.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Tüm izinleri hızlıca temizlemek için bu düğmeyi kullan.';

  @override
  String get guildSettingsRolesClearPermissions => 'İzinleri temizle';

  @override
  String get guildSettingsRolesPermissionsSection => 'İzinler';

  @override
  String get guildSettingsRolesSearchPermissions => 'İzinleri ara';

  @override
  String get guildSettingsRolesDenseLayout => 'Kompakt düzen';

  @override
  String get guildSettingsRolesComfyLayout => 'Rahat düzen';

  @override
  String get guildSettingsRolesSingleColumn => 'Tek sütun';

  @override
  String get guildSettingsRolesTwoColumns => 'İki sütun';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'İzin bulunamadı';

  @override
  String get guildSettingsRolesHoistOrder => 'Ayrı gösterme sırası';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Varsayılana sıfırla';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Üye listesinde görünme sıralarını özelleştirmek için rolleri sürükle.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Ayrı gösterilen rol yok. Bir rolü burada görmek için \"Bu rolü ayrı göster\" seçeneğini etkinleştir.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Bu izinleri düzenlemek için \"$permission\" iznine ihtiyacın var';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'En yüksek rolünle aynı veya daha üst bir rolü düzenleyemezsin';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Sahip olmadığın bir izni veremezsin';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Bu izni kaldıramazsın çünkü kendinden de kaldırmış olursun';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roller başarıyla güncellendi';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol başarıyla oluşturuldu';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol başarıyla silindi';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Ayrı gösterme sırası varsayılana sıfırlandı';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rol adı gerekli';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Kaydetmeden önce role bir ad ver.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Rol oluşturulamadı';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Roller güncellenemedi';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Rol silinemedi';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" silinemedi. Tekrar dene.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Ayrı gösterme sırası sıfırlanamadı';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Birazdan tekrar dene.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '$name rolünü silmek istediğinden emin misin? Bu role sahip olan üyeler artık bu role sahip olmayacak.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Topluluk geneli';

  @override
  String get permissionCategoryMessagesMedia => 'Mesajlar ve medya';

  @override
  String get permissionCategoryModeration => 'Moderasyon';

  @override
  String get permissionCategoryChannelAccess => 'Kanal erişimi';

  @override
  String get permissionCategoryChannelManagement => 'Kanal yönetimi';

  @override
  String get permissionCategoryAudioVideo => 'Ses ve görüntü';

  @override
  String get permissionAdministrator => 'Yönetici';

  @override
  String get permissionAdministratorDescription =>
      'Tüm izinleri verir ve kanal kısıtlamalarını atlar. Çok hassastır.';

  @override
  String get permissionViewActivityLog => 'Etkinlik günlüğünü görüntüle';

  @override
  String get permissionViewActivityLogDescription =>
      'Topluluğun değişiklikleri ve moderasyon eylemlerini içeren etkinlik günlüğünü oku.';

  @override
  String get permissionManageCommunity => 'Topluluğu yönet';

  @override
  String get permissionManageCommunityDescription =>
      'Ad, açıklama ve simge gibi genel ayarları düzenle.';

  @override
  String get permissionManageRoles => 'Rolleri yönet';

  @override
  String get permissionManageRolesDescription =>
      'En yüksek rolünün altındaki rolleri oluştur, düzenle veya sil. Ayrıca kanal izin geçersiz kılmalarını düzenlemeye de olanak tanır.';

  @override
  String get permissionManageChannels => 'Kanalları yönet';

  @override
  String get permissionManageChannel => 'Kanalı yönet';

  @override
  String get permissionManageChannelDescription =>
      'Bu kanalı yeniden adlandır ve ayarlarını düzenle.';

  @override
  String get permissionManagePermissions => 'İzinleri yönet';

  @override
  String get permissionManagePermissionsDescription =>
      'Bu kanaldaki roller ve üyeler için izin geçersiz kılmalarını düzenle.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Bu kanal için webhook\'lar oluştur, düzenle veya sil.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Bu kanalın üye listesini gör.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Bu kanal için davet bağlantılarını yönet.';

  @override
  String get permissionOverwriteDeny => 'Reddet';

  @override
  String get permissionOverwriteInherit => 'Tarafsız (devral)';

  @override
  String get permissionOverwriteAllow => 'İzin ver';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Tüm izinleri hızlıca ayarlamak için bu düğmeleri kullan.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanalları ve kategorileri oluştur, düzenle veya sil.';

  @override
  String get permissionKickMembers => 'Üyeleri at';

  @override
  String get permissionBanMembers => 'Üyeleri yasakla';

  @override
  String get permissionCreateInviteLinks => 'Davet bağlantıları oluştur';

  @override
  String get permissionChangeOwnNickname => 'Kendi takma adını değiştir';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Kendi takma adını güncelle.';

  @override
  String get permissionManageNicknames => 'Takma adları yönet';

  @override
  String get permissionManageNicknamesDescription =>
      'Diğer üyelerin takma adlarını değiştir.';

  @override
  String get permissionCreateEmojiStickers => 'Emoji ve çıkartma oluştur';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Yeni emoji ve çıkartmalar yükle, kendi oluşturduklarını yönet.';

  @override
  String get permissionManageEmojiStickers => 'Emoji ve çıkartmaları yönet';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Diğer üyeler tarafından oluşturulan emojileri ve çıkartmaları düzenle veya sil.';

  @override
  String get permissionManageWebhooks => 'Webhook\'ları yönet';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhook\'ları oluştur, düzenle veya sil.';

  @override
  String get permissionSendMessages => 'Mesaj gönder';

  @override
  String get permissionSendTtsMessages => 'TTS mesajları gönder';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Metin okuma mesajları gönder.';

  @override
  String get permissionManageMessages => 'Mesajları yönet';

  @override
  String get permissionManageMessagesDescription =>
      'Diğer üyelerin mesajlarını sil. Sabitleme ayrı olarak yönetilir.';

  @override
  String get permissionPinMessages => 'Mesajları sabitle';

  @override
  String get permissionEmbedLinks => 'Bağlantıları yerleştir';

  @override
  String get permissionAttachFiles => 'Dosya ekle';

  @override
  String get permissionMentionEveryone => '@everyone/@here ve @rol kullan';

  @override
  String get permissionMentionEveryoneDescription =>
      'Herkesten veya herhangi bir rolden bahset (rol bahsedilebilir olarak ayarlanmamış olsa bile).';

  @override
  String get permissionUseExternalEmoji => 'Harici emojileri kullan';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Diğer topluluklardaki emojileri kullan.';

  @override
  String get permissionUseExternalStickers => 'Harici çıkartmaları kullan';

  @override
  String get permissionAddReactions => 'Tepki ekle';

  @override
  String get permissionAddReactionsDescription =>
      'Mesajlara yeni tepkiler ekle.';

  @override
  String get permissionBypassSlowmode => 'Yavaş modu atla';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Kanal başına mesaj gönderme hız limitlerini yok say.';

  @override
  String get permissionTimeOutMembers => 'Üyelere zaman aşımı uygula';

  @override
  String get permissionTimeOutMembersDescription =>
      'Üyelerin belirli bir süre boyunca mesaj göndermesini, tepki vermesini ve sesli sohbete katılmasını engelle.';

  @override
  String get permissionViewChannel => 'Kanalı görüntüle';

  @override
  String get permissionViewChannelMembers => 'Kanal üyelerini görüntüle';

  @override
  String get permissionViewChannelMembersDescription =>
      'Bu topluluktaki kanalların üye listesini gör.';

  @override
  String get permissionConnect => 'Bağlan';

  @override
  String get permissionSpeak => 'Konuş';

  @override
  String get permissionStreamVideo => 'Video yayınla';

  @override
  String get permissionUseVoiceActivity => 'Ses etkinliğini kullan';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bu izin olmadan bas-konuş kullanmak zorunludur.';

  @override
  String get permissionPrioritySpeaker => 'Öncelikli konuşmacı';

  @override
  String get permissionMuteMembers => 'Üyeleri sustur';

  @override
  String get permissionDeafenMembers => 'Üyeleri sağırlaştır';

  @override
  String get permissionMoveMembers => 'Üyeleri taşı';

  @override
  String get permissionMoveMembersDescription =>
      'Üyeleri erişebildikleri kanallar arasında sürükle.';

  @override
  String get permissionSetVoiceRegion => 'Ses bölgesini ayarla';

  @override
  String get permissionManageThreads => 'Alt başlıkları yönet';

  @override
  String get permissionManageThreadsDescription =>
      'Alt başlıkları yeniden adlandır, arşivle, kilitle ve sil, yavaş modlarını ayarla ve özel alt başlıkları görüntüle.';

  @override
  String get permissionCreatePublicThreads =>
      'Herkese açık alt başlıklar oluştur';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Kanalı görüntüleyebilen herkesin görebileceği alt başlıklar başlat.';

  @override
  String get permissionCreatePrivateThreads => 'Özel alt başlıklar oluştur';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Yalnızca davetle katılınan alt başlıklar başlat.';

  @override
  String get permissionSendMessagesInThreads => 'Alt başlıklarda mesaj gönder';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Alt başlıklarda ve forum gönderilerinde mesaj gönder.';

  @override
  String get permissionCreatePosts => 'Gönderi oluştur';

  @override
  String get permissionCreatePostsDescription =>
      'Üyelerin bu kanalda gönderi oluşturmasına izin verir.';

  @override
  String get permissionSendMessagesInPosts => 'Gönderilerde mesaj gönder';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Üyelerin gönderilerde mesaj göndermesine izin verir.';

  @override
  String get permissionManagePosts => 'Gönderileri yönet';

  @override
  String get permissionManagePostsDescription =>
      'Üyelerin gönderileri yeniden adlandırmasına, kapatmasına, kilitlemesine, sabitlemesine ve silmesine, ayrıca etiketlerini düzenlemesine izin verir.';

  @override
  String get threadErrorArchived => 'Bu alt başlık arşivlendi.';

  @override
  String get threadErrorLocked =>
      'Bu alt başlık kilitli. Yalnızca moderatörler mesaj gönderebilir veya yeniden açabilir.';

  @override
  String get threadErrorAlreadyCreated =>
      'Bu mesaj için zaten bir alt başlık var.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Bu topluluk etkin alt başlık sınırına ulaştı.';

  @override
  String get threadErrorMaxMembers => 'Bu alt başlık üye sınırına ulaştı.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Bu forumda yalnızca bir gönderi sabitlenebilir.';

  @override
  String get threadErrorMaxForumTags =>
      'Bir forumda en fazla 20 etiket olabilir.';

  @override
  String get threadErrorTagNamesUnique => 'Etiket adları benzersiz olmalı.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Etiketleri zorunlu kılmadan önce herkesin kullanabileceği bir etiket ekle.';

  @override
  String get threadErrorTagRequired => 'Bu gönderi için en az bir etiket seç.';

  @override
  String get threadErrorUnknownTag =>
      'Seçilen etiketlerden biri artık mevcut değil.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Bu bildirim ayarları bir alt başlık için geçerli değil.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Gönderiler hâlâ dizinleniyor. Birazdan tekrar dene.';

  @override
  String get threadErrorInvalidChannelType =>
      'Bu işlem bu kanalda kullanılamaz.';

  @override
  String get threadCreate => 'Alt başlık oluştur';

  @override
  String get threadName => 'Alt başlık adı';

  @override
  String get threadNameRequired => 'Alt başlığa bir ad ver.';

  @override
  String get threadNewThreadPlaceholder => 'Yeni alt başlık';

  @override
  String get threadPrivate => 'Özel alt başlık';

  @override
  String get threadPrivateDescription =>
      'Bu alt başlığı yalnızca davet ettiğin kişiler ve moderatörler görebilir.';

  @override
  String get threadStarterMessage => 'Mesaj';

  @override
  String get threadStarterMessagePlaceholder =>
      'Sohbeti başlatmak için bir mesaj gir!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye sonra yeni bir alt başlık başlatabilirsin.',
      one: '1 saniye sonra yeni bir alt başlık başlatabilirsin.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Alt başlık başlatılamadı: $detail';
  }

  @override
  String get threadBrowserTitle => 'Alt başlıklar';

  @override
  String get threadBrowserActive => 'Aktif';

  @override
  String get threadBrowserArchived => 'Kapalı';

  @override
  String get threadBrowserJoined => 'Katıldıkların';

  @override
  String get threadBrowserOtherActive => 'Diğer aktif alt başlıklar';

  @override
  String get threadBrowserPublic => 'Herkese açık alt başlıklar';

  @override
  String get threadBrowserPrivate => 'Özel alt başlıklar';

  @override
  String get threadBrowserEmpty =>
      'Hiç alt başlık yok. Geçici bir metin kanalı olan alt başlıkla bir sohbete odaklan.';

  @override
  String get threadBrowserArchivedEmpty => 'Kapatılmış alt başlık yok.';

  @override
  String get threadBrowserLoadMore => 'Daha fazla yükle';

  @override
  String get threadBrowserSearch => 'Alt başlıkları ara';

  @override
  String get threadBrowserSearchEmpty => 'Eşleşen alt başlık yok';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Farklı bir ad dene veya diğer sekmeyi kontrol et.';

  @override
  String get threadBrowserSearchFailed =>
      'Alt başlıklarda arama yapılamadı. Daha sonra tekrar dene.';

  @override
  String get threadBrowserSearchIndexing =>
      'Bu topluluk için arama hazırlanıyor. Birazdan tekrar denenecek...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj',
      one: '1 mesaj',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Bahsedilen bazı roller bu alt başlığa eklenmedi.';

  @override
  String get threadMembers => 'Alt başlık üyeleri';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '1 üye',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Bu alt başlığa henüz kimse katılmadı.';

  @override
  String threadRemoveMember(String name) {
    return '$name kişisini alt başlıktan çıkar';
  }

  @override
  String get threadJoin => 'Alt başlığa katıl';

  @override
  String get threadLeave => 'Alt başlıktan ayrıl';

  @override
  String get threadJoinNotice =>
      'Kanal listende takip etmek ve bildirim almak için bu alt başlığa katıl.';

  @override
  String get threadArchivedNotice =>
      'Bu alt başlık kapatıldı. Mesaj göndermek onu yeniden açar.';

  @override
  String get threadLockedNotice =>
      'Bu alt başlık kilitli. Yalnızca moderatörler mesaj gönderebilir.';

  @override
  String get threadArchive => 'Alt başlığı kapat';

  @override
  String get threadUnarchive => 'Alt başlığı tekrar aç';

  @override
  String get threadLock => 'Alt başlığı kilitle';

  @override
  String get threadUnlock => 'Alt başlığın kilidini aç';

  @override
  String get threadDelete => 'Alt başlığı sil';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadName alt başlığını silmek istediğinden emin misin? Bu işlem geri alınamaz.';
  }

  @override
  String get threadDeleted => 'Alt başlık silindi';

  @override
  String get threadMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get threadMute => 'Alt başlığı sessize al';

  @override
  String get threadUnmute => 'Alt başlığı sessizden çıkar';

  @override
  String get threadMuted => 'Alt başlık sessize alındı';

  @override
  String get threadUnmuted => 'Alt başlık sessizden çıkarıldı';

  @override
  String get threadNotificationSettings => 'Bildirim ayarları';

  @override
  String get threadNotificationParentDefault => 'Kanal varsayılanını kullan';

  @override
  String get threadCopyLink => 'Bağlantıyı kopyala';

  @override
  String get threadCopyId => 'Alt başlık kimliğini kopyala';

  @override
  String get threadMoreOptions => 'Diğer seçenekler';

  @override
  String get threadSettings => 'Alt başlık ayarları';

  @override
  String get threadSettingsSaved => 'Alt başlık ayarları kaydedildi';

  @override
  String get threadAutoArchive => 'Etkinlik olmadığında gizle';

  @override
  String get threadAutoArchiveDescription =>
      'Bu süre boyunca etkinlik olmazsa alt başlık kanal listesinde görünmez olur.';

  @override
  String get threadDefaultAutoArchive =>
      'Etkinlik olmadığında varsayılan gizleme süresi';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Bu süre boyunca etkinlik olmazsa yeni alt başlıklar kanal listesinde görünmez olur.';

  @override
  String get threadDefaultSlowmode => 'Varsayılan alt başlık yavaş modu';

  @override
  String get threadAutoArchiveOneHour => '1 Saat';

  @override
  String get threadAutoArchiveOneDay => '24 Saat';

  @override
  String get threadAutoArchiveThreeDays => '3 Gün';

  @override
  String get threadAutoArchiveOneWeek => '1 Hafta';

  @override
  String get threadInvitable => 'Herkesin davet etmesine izin ver';

  @override
  String get threadInvitableDescription =>
      'Bu özel alt başlığın üyeleri başka kişileri ekleyebilir.';

  @override
  String threadStartedBy(String name) {
    return '$name başlattı';
  }

  @override
  String get threadStarterDeleted => 'Orijinal mesaj silindi.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username bir alt başlık başlattı: $threadLink. $allThreadsLink görüntüle.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tüm alt başlıkları';

  @override
  String get systemThreadCreatedThreadFallback => 'bir alt başlık';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username bir alt başlık başlattı.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Henüz özel emoji yok.';

  @override
  String get guildSettingsStickersEmpty => 'Henüz özel çıkartma yok.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Üye doğrulama';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Üyelerin mesaj gönderebilmek veya topluluk üyelerine DM gönderebilmek için nelere sahip olması gerektiğini seç.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Rolü olan üyeler bu kontrolleri atlayabilir. Herkese açık alanlar için doğrulamayı etkinleştirmeni öneririz.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Keşfet\'te listelenen topluluklarda en az e-posta doğrulaması gerekir. Topluluğun Keşfet\'te listelendiği sürece \"Yok\" seçeneğini seçemezsin.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Yetişkin içerik ve içerik uyarıları';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Üyeler için yetişkin içerik etiketlemesini ve isteğe bağlı içerik uyarılarını yapılandır.';

  @override
  String get guildSettingsModerationMatureToggle => 'Yetişkin içerik';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Bu topluluğu yetişkin içerik barındırıyor olarak işaretle.';

  @override
  String get guildSettingsVerificationNone => 'Yok';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Doğrulama gerekmiyor.';

  @override
  String get guildSettingsVerificationLow => 'Düşük';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Doğrulanmış bir e-posta adresi gerektirir.';

  @override
  String get guildSettingsVerificationMedium => 'Orta';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Doğrulanmış bir e-posta adresi ve en az 5 dakika önce oluşturulmuş bir hesap gerektirir.';

  @override
  String get guildSettingsVerificationHigh => 'Yüksek';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Orta seviyedeki her şeye ek olarak, topluluğun en az 10 dakikadır üyesi olmayı gerektirir.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Topluluk genelindeki moderatör eylemlerini takip et.';

  @override
  String get guildSettingsAuditLogEmpty => 'Henüz kayıt yok';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderasyon işlemleri ve topluluk değişiklikleri burada görünecektir.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tüm kullanıcılar';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Tüm eylemler';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Herhangi bir neden belirtilmedi.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String get guildSettingsAuditLogReason => 'Neden';

  @override
  String get guildSettingsAuditLogSomeone => 'biri';

  @override
  String get guildSettingsAuditLogSomething => 'bir şey';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'bilinmeyen varlık';

  @override
  String get guildSettingsAuditLogNothing => 'hiçbir şey';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Bilinmeyen hedef';

  @override
  String get auditLogActionGuildUpdate => 'Topluluk güncellendi';

  @override
  String get auditLogActionChannelCreate => 'Kanal oluşturuldu';

  @override
  String get auditLogActionChannelUpdate => 'Kanal güncellendi';

  @override
  String get auditLogActionChannelDelete => 'Kanal silindi';

  @override
  String get auditLogActionThreadCreate => 'Alt başlık oluşturuldu';

  @override
  String get auditLogActionThreadUpdate => 'Alt başlık güncellendi';

  @override
  String get auditLogActionThreadDelete => 'Alt başlık silindi';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanal izin geçersiz kılması eklendi';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal izin geçersiz kılması güncellendi';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal izin geçersiz kılması kaldırıldı';

  @override
  String get auditLogActionMemberKick => 'Üye atıldı';

  @override
  String get auditLogActionMemberPrune => 'Üyeler temizlendi';

  @override
  String get auditLogActionMemberBanAdd => 'Üye yasaklandı';

  @override
  String get auditLogActionMemberBanRemove => 'Üyenin yasağı kaldırıldı';

  @override
  String get auditLogActionMemberUpdate => 'Üye güncellendi';

  @override
  String get auditLogActionMemberRoleUpdate => 'Üye rolleri güncellendi';

  @override
  String get auditLogActionMemberMove => 'Üye taşındı';

  @override
  String get auditLogActionMemberDisconnect => 'Üyenin bağlantısı kesildi';

  @override
  String get auditLogActionBotAdd => 'Bot eklendi';

  @override
  String get auditLogActionRoleCreate => 'Rol oluşturuldu';

  @override
  String get auditLogActionRoleUpdate => 'Rol güncellendi';

  @override
  String get auditLogActionRoleDelete => 'Rol silindi';

  @override
  String get auditLogActionInviteCreate => 'Davet oluşturuldu';

  @override
  String get auditLogActionInviteUpdate => 'Davet güncellendi';

  @override
  String get auditLogActionInviteDelete => 'Davet silindi';

  @override
  String get auditLogActionWebhookCreate => 'Webhook oluşturuldu';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook güncellendi';

  @override
  String get auditLogActionWebhookDelete => 'Webhook silindi';

  @override
  String get auditLogActionEmojiCreate => 'Emoji oluşturuldu';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji güncellendi';

  @override
  String get auditLogActionEmojiDelete => 'Emoji silindi';

  @override
  String get auditLogActionStickerCreate => 'Çıkartma oluşturuldu';

  @override
  String get auditLogActionStickerUpdate => 'Çıkartma güncellendi';

  @override
  String get auditLogActionStickerDelete => 'Çıkartma silindi';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Mesaj silindi';

  @override
  String get auditLogActionMessageBulkDelete => 'Mesajlar silindi';

  @override
  String get auditLogActionMessagePin => 'Mesaj sabitlendi';

  @override
  String get auditLogActionMessageUnpin => 'Mesajın sabitlemesi kaldırıldı';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor topluluk ayarlarını güncelledi.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor, $target kanalını oluşturdu.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor, $target kanalını güncelledi.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor, $target kanalını sildi.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor, $target alt başlığını başlattı.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor, $target alt başlığını güncelledi.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor, $target alt başlığını sildi.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor, $target için kanal izinleri ekledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinleri ekledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor, $target için kanal izinlerini güncelledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinlerini güncelledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor, $target için kanal izinlerini kaldırdı.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinlerini kaldırdı.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor, $target kişisini attı.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor, $target kişisini yasakladı.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor, $target kişisinin yasağını kaldırdı.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor, $target kişisini güncelledi.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor, $target kişisinin rollerini güncelledi.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor, aktif olmayan üyeleri temizledi.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor, $days gündür aktif olmayan üyeleri temizledi.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor, $target kişisini başka bir ses kanalına taşıdı.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $target kişisini $channel kanalına taşıdı.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor, $target kişisinin ses bağlantısını kesti.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor, $target botunu ekledi.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor, $target rolünü oluşturdu.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor, $target rolünü güncelledi.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor, $target rolünü sildi.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor, $target davetini oluşturdu.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini oluşturdu.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor, $target davetini güncelledi.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini güncelledi.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor, $target davetini sildi.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini sildi.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor, $target webhook\'unu oluşturdu.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor, $target webhook\'unu güncelledi.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor, $target webhook\'unu sildi.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor, $target emojisini ekledi.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor, $target emojisini güncelledi.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor, $target emojisini sildi.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor, $target çıkartmasını ekledi.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor, $target çıkartmasını güncelledi.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor, $target çıkartmasını sildi.';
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
    return '$actor bir mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor birden fazla mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor, $count mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor, $channel kanalında birden fazla mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor, $channel kanalında $count mesaj sildi.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor bir mesajı sabitledi.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesajı sabitledi.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor bir mesajın sabitlemesini kaldırdı.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesajın sabitlemesini kaldırdı.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor, $target üzerinde bir denetim işlemi gerçekleştirdi.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field, $oldValue değerinden $newValue değerine güncellendi.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field, $newValue olarak ayarlandı.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field temizlendi (önceki değer: $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field güncellendi.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Topluluk $name olarak yeniden adlandırıldı.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Topluluk simgesi güncellendi.';

  @override
  String get auditLogChangePausedInvites => 'Davetler duraklatıldı.';

  @override
  String get auditLogChangeResumedInvites =>
      'Davetler yeniden etkinleştirildi.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Ayrık afiş açıldı.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'Ayrık afiş kapatıldı.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına izin verildi.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına verilen izin kaldırıldı.';

  @override
  String get auditLogChangeHidOwnerCrown => 'Topluluk sahibi tacı gizlendi.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Topluluk sahibi tacı yeniden gösterildi.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına izin verildi.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına verilen izin kaldırıldı.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına izin verildi.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına verilen izin kaldırıldı.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Kanal $name olarak yeniden adlandırıldı.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Konu temizlendi.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Konu $topic olarak güncellendi.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Yetişkin içerik etkinleştirildi.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Yetişkin içerik devre dışı bırakıldı.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Takma ad $nickname olarak ayarlandı.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname takma adı kaldırıldı.';
  }

  @override
  String get auditLogChangeMutedMember => 'Üye susturuldu.';

  @override
  String get auditLogChangeUnmutedMember => 'Üyenin susturulması kaldırıldı.';

  @override
  String get auditLogChangeDeafenedMember => 'Üye sağırlaştırıldı.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Üyenin sağırlaştırılması kaldırıldı.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles eklendi.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles kaldırıldı.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Rol simgesi $emoji olarak ayarlandı';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Rol simgesi $oldEmoji yerine $newEmoji olarak değiştirildi';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Rol simgesi kaldırıldı';

  @override
  String get auditLogChangeRoleIconSet => 'Özel bir rol simgesi ayarlandı';

  @override
  String get auditLogChangeRoleIconChanged => 'Özel rol simgesi değiştirildi';

  @override
  String get auditLogChangeRoleIconRemoved => 'Özel rol simgesi kaldırıldı';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Mesaj: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$value tarafından davet edildi.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj silindi.',
      one: '$count mesaj silindi.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye kaldırıldı.',
      one: '$count üye kaldırıldı.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'Bu davet asla sona ermez.';

  @override
  String get auditLogOptionTemporaryMembership => 'Geçici üyelik verir.';

  @override
  String get auditLogOptionPermanentMembership => 'Kalıcı üyelik verir.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Topluluğunda yapılandırılmış tüm webhook\'ları görüntüle ve yönet.';

  @override
  String get guildSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Bu toplulukta henüz webhook yok. Bir tane oluşturmak için $channelSettingsPath bölümüne git.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu topluluğun webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olman gerekir.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Webhook\'lar yüklenemedi';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Webhook\'lar yüklenirken bir hata oluştu. Tekrar dene.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook\'lar güncellendi';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Webhook\'lar güncellenemedi';

  @override
  String get guildSettingsUnknownChannel => 'Bilinmeyen kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL panoya kopyalandı';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Topluluğunu Keşfet\'te listele, böylece başkaları bulup katılabilsin.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Yeterli üye yok';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üyesi',
      one: '$count üyesi',
    );
    return 'Topluluğunun Keşfet\'te listelenebilmesi için en az $_temp0 olmalı.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Durum:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Beklemede';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Onaylandı';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Reddedildi';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Kaldırıldı';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Sebep: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Topluluğun Keşfet\'te listeleniyor. Aşağıdan kayıt ayrıntılarını güncelleyebilir veya kaydı kaldırmak için geri çekebilirsin.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Başvurun incelenmeyi bekliyor. Kayıt ayrıntılarını yine de güncelleyebilir veya başvuruyu geri çekebilirsin.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Topluluğunu en iyi tanımlayan kategoriyi seç. Bunu istediğin zaman değiştirebilirsin.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Birincil dil';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Topluluğundaki çoğu kişinin konuştuğu dil. Keşfet\'teki sonuçları filtrelemek için kullanılır.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Açıklama';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Topluluğunun neyle ilgili olduğunu açıkla';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Açıklama gerekli.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Açıklama en az $minLength karakter olmalıdır.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Açıklama en fazla $maxLength karakter olabilir.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Özel etiketler';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'En fazla $maxTags etiket, insanların topluluğunu bulmasına yardımcı olur. İnsanlar Keşfet\'te arama yaptığında görünürler.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Bir etiket ekleyip Enter\'a bas';

  @override
  String get guildSettingsDiscoveryAddTag => 'Ekle';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '$tag etiketini kaldır';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Etiket eklenemedi';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Etiketler 2 ila $maxLength karakter uzunluğunda ve alfanümerik olmalıdır.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'En fazla $maxTags etiket ekleyebilirsin.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Uygula';

  @override
  String get guildSettingsDiscoverySave => 'Kaydet';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Geri çek';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Keşfet başvurusu gönderildi';

  @override
  String get guildSettingsDiscoveryListingUpdated => 'Keşfet kaydı güncellendi';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Keşfet başvurusu geri çekildi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Başvuru geri çekilemedi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Birazdan tekrar dene.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Kullanıcı adına veya kimliğe göre ara';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count üye';
  }

  @override
  String get guildMembersRecentTitle => 'Son katılan üyeler';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Toplam $totalCount üyeden $displayedCount tanesi gösteriliyor';
  }

  @override
  String get guildMembersSort => 'Sırala';

  @override
  String get guildSettingsMembersSortNewest => 'Önce en yeni';

  @override
  String get guildMembersSortOldest => 'Önce en eski';

  @override
  String get guildMembersColumnName => 'Ad';

  @override
  String get guildMembersColumnMemberSince => 'Üye olma tarihi';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productName katılım tarihi';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Katılma yöntemi';

  @override
  String get guildMembersColumnRoles => 'Roller';

  @override
  String get guildMembersFilterMemberSince => 'Üyelik tarihine göre filtrele';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Hesap oluşturma tarihine göre filtrele';

  @override
  String get guildMembersFilterJoinMethod => 'Katılma yöntemine göre filtrele';

  @override
  String get guildMembersFilterRoles => 'Rollere göre filtrele';

  @override
  String get guildMembersFilterAll => 'Tümü';

  @override
  String get guildMembersFilterPast1Hour => 'Son 1 saat';

  @override
  String get guildMembersFilterPast24Hours => 'Son 24 saat';

  @override
  String get guildMembersFilterPast7Days => 'Son 7 gün';

  @override
  String get guildMembersFilterPast2Weeks => 'Son 2 hafta';

  @override
  String get guildMembersFilterPast3Weeks => 'Son 3 hafta';

  @override
  String get guildMembersFilterPast4Weeks => 'Son 4 hafta';

  @override
  String get guildMembersFilterPast3Months => 'Son 3 ay';

  @override
  String get guildMembersFilterCustomRange => 'Özel aralık...';

  @override
  String get guildMembersDateRangeTitle => 'Özel tarih aralığı';

  @override
  String get guildMembersDateAfter => 'Şu tarihten sonra';

  @override
  String get guildMembersDateBefore => 'Şu tarihten önce';

  @override
  String get guildMembersClearAll => 'Tümünü temizle';

  @override
  String get guildMembersRowsPerPage => 'Sayfa başına satır';

  @override
  String get guildMembersEmptySearch => 'Bu aramaya uyan kimse yok.';

  @override
  String get guildMembersLoadError =>
      'Üyeler yüklenirken bir sorun oluştu. Daha sonra tekrar dene.';

  @override
  String get guildMembersIndexing => 'Üyeler dizine ekleniyor…';

  @override
  String get guildMembersJoinSourceCreator => 'Topluluk kurucusu';

  @override
  String get guildMembersJoinSourceInvite => 'Davet';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Davet ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$name tarafından davet edildi';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Özel URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot daveti';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platform yöneticisi';

  @override
  String get guildMembersJoinSourceDiscovery => 'Keşfet';

  @override
  String get guildMembersJoinMethodUnknown => 'Bilinmiyor';

  @override
  String get guildMembersCommunityOwner => 'Topluluk sahibi';

  @override
  String get guildMembersViewAllRoles => 'Tüm rolleri görüntüle';

  @override
  String get guildMembersJoinedJustNow => 'Az önce';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '1 dakika önce',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '1 saat önce',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Üyeler';

  @override
  String get guildSettingsInvitesTitle => 'Davetler';

  @override
  String get guildSettingsInvitesDescription =>
      'Bu topluluğun tüm davetlerini görüntüle. Yeni bir davet oluşturmak için bir kanala gidip davet düğmesini kullan.';

  @override
  String get guildSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Bu topluluğun henüz davet bağlantısı yok. Kişileri davet etmek için bir kanala gidip davet oluştur.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Davetler yüklenemedi';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Davetler yüklenirken bir hata oluştu. Tekrar dene.';

  @override
  String get guildSettingsInvitesTryAgain => 'Tekrar dene';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Sona erme tarihi yerine oluşturulma tarihini göster';

  @override
  String get guildSettingsInvitesPauseInvites => 'Davetleri duraklat';

  @override
  String get guildSettingsInvitesEnableInvites => 'Davetleri etkinleştir';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Bu topluluk için davetleri duraklat';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Bu topluluk için davetleri etkinleştir';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Davetler duraklatılsın mı? Yeniden etkinleştirene kadar yeni kullanıcılar davet bağlantılarıyla katılamaz. Mevcut üyeler etkilenmez.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Davetler etkinleştirilsin mi? Kullanıcılar bu topluluğa davet bağlantıları aracılığıyla tekrar katılabilecek.';

  @override
  String get guildSettingsInvitesPause => 'Duraklat';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Bu topluluk için davetler duraklatıldı.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productName olası bir baskın algıladığı için davetler duraklatıldı. Yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Davet eden:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Kullanım:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Oluşturuldu:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Sona eriyor:';

  @override
  String get guildSettingsInvitesUnknown => 'Bilinmiyor';

  @override
  String get guildSettingsInvitesNoCategory => 'Kategori yok';

  @override
  String get guildSettingsInvitesExpired => 'Süresi doldu';

  @override
  String get guildSettingsInvitesNever => 'Asla';

  @override
  String get guildSettingsInvitesCopyLink => 'Davet bağlantısını kopyala';

  @override
  String get guildSettingsInvitesRevoke => 'Daveti iptal et';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'Davet iptal edilemedi';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Bağlantı hâlâ çalışıyor olabilir. Birazdan tekrar dene.';

  @override
  String get guildSettingsBansDescription =>
      'Yasaklı kullanıcıları görüntüle ve yönet.';

  @override
  String get guildSettingsBansSearchHint => 'Yasaklıları ara';

  @override
  String get guildSettingsBansEmpty => 'Yasaklanmış kullanıcı yok.';

  @override
  String get guildSettingsBanExpiresLabel => 'Sona erme';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Aramanla eşleşen yasaklama bulunamadı.';

  @override
  String get guildSettingsBanDetailsTitle => 'Yasaklama ayrıntıları';

  @override
  String get guildSettingsBanViewDetails => 'Ayrıntıları görüntüle';

  @override
  String get guildSettingsBannedOn => 'Yasaklanma tarihi';

  @override
  String get guildSettingsBannedBy => 'Yasaklayan';

  @override
  String get guildSettingsRevokeBanTitle => 'Yasağı kaldır';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return '$displayName kişisinin yasağını kaldırmak istediğinden emin misin? Topluluğa yeniden katılabilecek.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName için yasak kaldırıldı';
  }

  @override
  String get guildSettingsCommunitySettings => 'Topluluk ayarları';

  @override
  String get guildSettingsDeleteCommunity => 'Topluluğu sil';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Bu topluluğu silmek istediğinden emin misin? Bu işlem geri alınamaz. Tüm kanallar, mesajlar ve ayarlar kalıcı olarak silinecek.';

  @override
  String get guildSettingsCommunityDeleted => 'Topluluk silindi';

  @override
  String get guildSettingsDeleteCommunityFailed => 'Bu topluluk silinemedi';

  @override
  String get guildSettingsCategoryExpressions => 'İfadeler';

  @override
  String get guildSettingsCategoryCommunity => 'Topluluk';

  @override
  String get guildSettingsCategoryIntegrations => 'Entegrasyonlar';

  @override
  String get guildSettingsCategoryPeople => 'Kişiler';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Marka';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Simgesini, adını, afişini ve davet arka planını güncelle';

  @override
  String get guildSettingsOverviewBannerUpload => 'Afiş yükle';

  @override
  String get guildSettingsOverviewIdleTitle => 'Boşta kalma ayarları';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK kanalını ve zaman aşımını yapılandır';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem ve karşılama';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Sistem ve karşılama mesajları için hedefi seç';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Varsayılan bildirimler';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250\'den fazla kişinin bulunduğu topluluklarda \"yalnızca bahsetmeler\" ayarı zorunludur. Asıl ayarın saklanır ve topluluk 250 üyenin altına düşerse geri yüklenir.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Esnek metin kanalı adlarına izin ver';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Topluluk sahibi tacını gizle';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Ayrık afiş';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Afişi topluluk başlığının altında ayrı bir bölümde gösterir.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Simge yükle';

  @override
  String get guildSettingsOverviewRemoveImage => 'Kaldır';

  @override
  String get guildSettingsOverviewSplashTitle => 'Davet arka planı';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Sohbet gömülü içerik arka planı';

  @override
  String get guildSettingsOverviewUploadBackground => 'Arka plan yükle';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Topluluk afişi yok';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Davet arka planı yok';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Önizleme';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Davetinin ziyaretçilere nasıl göründüğünü gör.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Metin kanalı adları';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'Topluluk sahibi tacı';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Topluluk sahibinin yanında taç simgesinin gösterilip gösterilmeyeceğini yapılandır';

  @override
  String get guildSettingsSplashCardAlignment => 'Kart hizalaması';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Orta';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Sol';

  @override
  String get guildSettingsSplashAlignmentRight => 'Sağ';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Yalnızca geniş ekranlarda geçerlidir.';

  @override
  String get permissionReadMessageHistory => 'Mesaj geçmişini oku';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '\"$permission\" izni olmayanların görebileceklerini değiştir';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return '$permission izni olmayan üyeler için mesaj geçmişi eşik tarihini ayrı bir pencereden belirle.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Mesaj geçmişi eşiği ayarlarını aç';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'Mesaj geçmişi eşiği';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Mesaj geçmişi eşiğini etkinleştir';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Eşik tarihi';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Mesaj geçmişini oku izni olmayan üyeler bu tarihten sonra gönderilen mesajları görüntüleyebilir.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Mesaj geçmişi eşiği güncellendi';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Metin kanalı adlarında büyük harflere ve boşluklara izin ver. Kapalı olduğunda adlar küçük harflerle, kısa çizgi ve alt çizgiyle sınırlanır.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Topluluk sahibinin yanındaki taç simgesini tüm yüzeylerde gizler.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Hareketli simgeler için hareketli simge topluluk özelliği gerekir.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Hareketli afişler için hareketli afiş topluluk özelliği gerekir.';

  @override
  String get guildSettingsAfkChannel => 'AFK / boşta kanalı';

  @override
  String get guildSettingsAfkChannelHint =>
      'Üyeler AFK olduğunda bu kanala taşı.';

  @override
  String get guildSettingsNoAfkChannel => 'AFK kanalı yok';

  @override
  String get guildSettingsAfkTimeout => 'AFK zaman aşımı';

  @override
  String get guildSettingsAfkTimeout1Min => '1 dakika';

  @override
  String get guildSettingsAfkTimeout5Min => '5 dakika';

  @override
  String get guildSettingsAfkTimeout15Min => '15 dakika';

  @override
  String get guildSettingsAfkTimeout30Min => '30 dakika';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 saat';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds saniye';
  }

  @override
  String get guildSettingsSystemChannel => 'Hedef kanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Karşılama ve sistem mesajları burada görünecek.';

  @override
  String get guildSettingsNoSystemChannel => 'Sistem kanalı yok';

  @override
  String get guildSettingsHideJoinMessages => 'Katılma mesajlarını gizle';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Katılma mesajlarını hedef kanalda gizler.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Varsayılan bildirim ayarları';

  @override
  String get guildSettingsNotificationsAll => 'Tüm mesajlar';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Tüm mesajlarda bildir';

  @override
  String get guildSettingsNotificationsMentions => 'Yalnızca bahsetmeler';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Yalnızca bahsetmelerde bildir';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maksimum 10MB. Minimum: 960×540 piksel (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maksimum 10MB. Minimum: 960×540 piksel (16:9). Sohbette gömülü davetlerde gösterilir.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'İçerik filtreleme';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Yetişkinlere yönelik içerik olarak işaretlenmemiş kanallardaki mesajları müstehcen içeriğe karşı otomatik olarak tarar.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Keşfet\'te listelenen toplulukların tüm üyelerden gelen mesajları taraması gerekir. Topluluğun Keşfet\'te listelendiği sürece bu ayarı değiştiremezsin.';

  @override
  String get guildSettingsContentFilterOff => 'Kapalı';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Topluluğun kendi kendini denetlemesine izin ver';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Rolü olmayan üyeleri filtrele';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Çoğu topluluk için önerilir';

  @override
  String get guildSettingsContentFilterAll => 'Herkesi filtrele';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Aile dostu alanlar için maksimum koruma';

  @override
  String get guildSettingsContentWarningToggle => 'İçerik uyarısı göster';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Herhangi bir kanala girmeden önce bir onay istemini açıp kapatır.';

  @override
  String get guildSettingsContentWarningText => 'Özel uyarı metni';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Bu hassas içerik barındırıyor.';

  @override
  String get guildSettingsModeration2faTitle => '2FA gereksinimi';

  @override
  String get guildSettingsModeration2faDescription =>
      'Moderatörlerin yasaklama, atma, zaman aşımı uygulama veya mesaj silme işlemlerini yapabilmesi için iki aşamalı doğrulamayı zorunlu kıl.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Moderasyon işlemleri için 2FA zorunlu kıl';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Bu ayarı değiştirmek için hesabında 2FA\'yı etkinleştir';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojileri ara';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji yükle';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji yuvaları';

  @override
  String get guildSettingsEmojiDropZone =>
      'Emoji dosyalarını buraya sürükleyip bırak';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojiler yüklenemedi. Daha sonra tekrar dene.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Aramanla eşleşen emoji bulunamadı.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Maksimum emoji sayısına ulaştın. Yer açmak için mevcut emojilerden bazılarını sil.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emoji adları en az 2 karakter olmalıdır ve harf, rakam ve alt çizgi içerebilir. Emojiler $maxSize boyutunun altında olmalıdır. Statik görseller otomatik olarak 128x128 piksele yeniden boyutlandırılır ve sıkıştırılır. Hareketli emojiler ve SVG\'ler bu sınıra baştan uymalıdır.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => 'Bazı emojiler eklenemedi';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emojiyi yeniden adlandır';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 karakter, harf, sayı, alt çizgi.';

  @override
  String get guildSettingsEmojiColumnName => 'Ad';

  @override
  String get guildSettingsEmojiColumnUploader => 'Yükleyen';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emojiyi sil';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return ':$name: silinsin mi? Geri alınamaz.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Bu emojiyi depolama alanından ve CDN\'den temizle';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Emoji adı en az 2 karakter uzunluğunda olmalıdır';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Emoji adı en fazla 32 karakter uzunluğunda olmalıdır';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Geçersiz emoji adı';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Bu emojinin adı değiştirilemedi';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'Bu emoji silinemedi';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Başkalarının emojilerini kopyalamasına izin ver';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel emojilerinde uygulama içi tek tıklamalı \"Klonla\" kısayolunu kullanabilir. Bu, görseli kaydedip kendilerinin yüklemesini engellemez.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Başkalarının çıkartmalarını kopyalamasına izin ver';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel çıkartmalarında uygulama içi tek tıklamalı \"Klonla\" kısayolunu kullanabilir. Bu, görseli kaydedip kendilerinin yüklemesini engellemez.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Yalnızca \"$permission\" iznine sahip üyeler bunu değiştirebilir.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emoji klonlama ayarı güncellenemedi';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Çıkartma klonlama ayarı güncellenemedi';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Hareketsiz emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Hareketli emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Çıkartma ara';

  @override
  String get guildSettingsStickerSlotsTitle => 'Çıkartma yuvaları';

  @override
  String get guildSettingsStickerUploadTitle => 'Çıkartma yükle';

  @override
  String get guildSettingsStickerDropZone =>
      'Bir çıkartma dosyasını buraya sürükleyip bırak (tek seferde bir tane)';

  @override
  String get guildSettingsStickerDensity => 'Çıkartma yoğunluğu';

  @override
  String get guildSettingsStickerDensityCozy => 'Rahat';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Çıkartmalar yüklenemedi';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Çıkartmalar yüklenirken bir hata oluştu. Tekrar dene.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Aramanla eşleşen çıkartma bulunamadı.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Maksimum çıkartma sayısına ulaştın. Yer açmak için mevcut çıkartmalardan bazılarını sil.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Çıkartmalar 320x320 piksel boyutunda kaydedilir ve $maxSize boyutundan küçük olmalıdır. Statik görseller otomatik olarak yeniden boyutlandırılır ve sıkıştırılır. Hareketli çıkartmaların ve SVG\'lerin zaten bu sınıra uyması gerekir.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Çıkartma ekle';

  @override
  String get guildSettingsStickerEditTitle => 'Çıkartmayı düzenle';

  @override
  String get guildSettingsStickerNameLabel => 'Ad';

  @override
  String get guildSettingsStickerNameHint => 'Harika çıkartmam';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Açıklama';

  @override
  String get guildSettingsStickerDescriptionHint => 'Çıkartmayı açıkla';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Etiketler ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Etiket ekle';

  @override
  String get guildSettingsStickerTagAdd => 'Ekle';

  @override
  String get guildSettingsStickerNameRequired => 'Ad gerekli';

  @override
  String get guildSettingsStickerNameTooShort => 'Ad en az 2 karakter olmalı';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Ad 30 karakter veya daha az olmalı';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Açıklama 500 karakter veya daha az olmalı';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Bu çıkartma oluşturulamadı';

  @override
  String get guildSettingsStickerDeleteTitle => 'Çıkartmayı sil';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '\"$name\" silinsin mi? Geri alınamaz.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Bu çıkartmayı depolama alanından ve CDN\'den temizle';

  @override
  String get guildSettingsStickerDeleteFailedTitle => 'Bu çıkartma silinemedi';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Webhook oluşturmak için $channelSettingsPath bölümünü aç. Mevcut tüm webhook\'ları buradan düzenleyebilir ve organize edebilirsin.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Yasaklı kullanıcılar';

  @override
  String get guildSettingsInvitesTableInviter => 'Davet eden';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Kullanım';

  @override
  String get guildSettingsInvitesTableCreated => 'Oluşturulma';

  @override
  String get guildSettingsInvitesTableExpires => 'Sona erme';

  @override
  String get guildSettingsAuditLogFilterUser => 'Kullanıcıya göre filtrele';

  @override
  String get guildSettingsAuditLogFilterAction => 'Eyleme göre filtrele';

  @override
  String get createDm => 'DM oluştur';

  @override
  String get createGroupDm => 'Grup DM oluştur';

  @override
  String get createDmNewMessage => 'Yeni mesaj';

  @override
  String get createDmSelectFriends => 'Arkadaşları seç';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Mesaj göndermek için arkadaş seç.';

  @override
  String get createDmSearchFriends => 'Arkadaş ara';

  @override
  String get createDmNoFriendsFound => 'Hiç arkadaş bulunamadı';

  @override
  String get createDmNoFriendsYet => 'Henüz hiç arkadaşın yok';

  @override
  String get createDmClaimToStartDms => 'DM başlatmak için hesabını sahiplen.';

  @override
  String get createDmVerifyToStartDms => 'DM başlatmak için e-postanı doğrula.';

  @override
  String get createDmVerifyYourEmail => 'E-postanı doğrula';

  @override
  String get createDmNewGroup => 'Yeni grup';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userName ile yeni bir grup oluştur';
  }

  @override
  String get createDmConfirmNewGroup => 'Yeni grubu onayla';

  @override
  String get createDmCreateNewGroup => 'Yeni grup oluştur';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName kişisini kaldır';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Bu kullanıcılarla zaten bir grubun var. Gerçekten yeni bir tane oluşturmak istiyor musun? Bu da sorun değil!';

  @override
  String get createDmNoActivityYet => 'Henüz bir etkinlik yok';

  @override
  String get createDmSomeUsersCantBeAdded => 'Bazı kullanıcılar eklenemiyor';

  @override
  String get createDmCreateWithoutThem => 'Onlarsız oluştur';

  @override
  String get createDmUnaddableIntro =>
      'Aşağıdaki kişiler bu grup DM\'sine eklenemiyor:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Grup DM\'si kalan $count alıcıyla oluşturulsun ve diğerleri atlansın mı?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Grup DM oluşturmak için başka alıcı kalmadı.';

  @override
  String get createDmUnaddableUserNotFound => 'Kullanıcı bulunamadı';

  @override
  String get createDmUnaddableBlocked => 'Bu kullanıcıya mesaj gönderemezsin';

  @override
  String get createDmUnaddableNotFriends => 'Arkadaş listende değil';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Grup DM\'lerine eklenmeye izin vermiyor';

  @override
  String get dmListMessagesTitle => 'Mesajlar';

  @override
  String get dmListDirectMessagesTitle => 'Direkt mesajlar';

  @override
  String get dmListFriendsButton => 'Arkadaşlar';

  @override
  String get keybindsSearchShortcuts => 'Kısayolları ara';

  @override
  String get keybindSectionDefaults => 'Varsayılanlar';

  @override
  String get keybindSectionMessages => 'Mesajlar';

  @override
  String get keybindSectionNavigation => 'Gezinme';

  @override
  String get keybindSectionDragAndDrop => 'Sürükle ve bırak';

  @override
  String get keybindSectionChat => 'Sohbet';

  @override
  String get keybindSectionVoiceAndVideo => 'Ses ve video';

  @override
  String get keybindSectionMisc => 'Çeşitli';

  @override
  String get keybindActionShowShortcutsList =>
      'Klavye kısayolları listesini göster';

  @override
  String get keybindActionCopyText => 'Metni kopyala';

  @override
  String get keybindActionMarkUnread => 'Okunmadı olarak işaretle';

  @override
  String get keybindActionFocusTextarea => 'Metin alanına odaklan';

  @override
  String get keybindActionSwitchCommunities => 'Topluluklar arasında geçiş yap';

  @override
  String get keybindActionSwitchChannels => 'Kanallar arasında geçiş yap';

  @override
  String get keybindActionHistoryBack =>
      'Görüntülenen kanal geçmişinde geriye git';

  @override
  String get keybindActionHistoryForward =>
      'Görüntülenen kanal geçmişinde ileri git';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Okunmamış kanallar arasında geçiş yap';

  @override
  String get keybindActionJumpMentionChannels =>
      'Bahsedildiğin okunmamış kanallar arasında geçiş yap';

  @override
  String get keybindActionJumpCurrentCall => 'Mevcut aramaya atla';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Son topluluk ve DM\'ler arasında geçiş yap';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Önceki topluluğa veya DM\'lere geç';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Sonraki topluluğa veya DM\'lere geç';

  @override
  String get keybindActionGoToDms => 'Direkt mesajlara git';

  @override
  String get keybindActionGoToFirstCommunity => 'İlk topluluğa git';

  @override
  String get keybindActionGoToSecondCommunity => 'İkinci topluluğa git';

  @override
  String get keybindActionGoToThirdCommunity => 'Üçüncü topluluğa git';

  @override
  String get keybindActionGoToFourthCommunity => 'Dördüncü topluluğa git';

  @override
  String get keybindActionGoToFifthCommunity => 'Beşinci topluluğa git';

  @override
  String get keybindActionGoToSixthCommunity => 'Altıncı topluluğa git';

  @override
  String get keybindActionGoToSeventhCommunity => 'Yedinci topluluğa git';

  @override
  String get keybindActionGoToEighthCommunity => 'Sekizinci topluluğa git';

  @override
  String get keybindActionToggleQuickSwitcher => 'Hızlı geçişi aç/kapat';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Topluluk oluştur veya topluluğa katıl';

  @override
  String get keybindActionStartDragAndDrop => 'Sürükleyip bırakmayı başlat';

  @override
  String get keybindActionMove => 'Taşı';

  @override
  String get keybindActionDropItem => 'Öğeyi bırak';

  @override
  String get keybindActionCancel => 'İptal';

  @override
  String get keybindActionMarkCommunityRead =>
      'Topluluğu okundu olarak işaretle';

  @override
  String get keybindActionMarkChannelRead => 'Kanalı okundu olarak işaretle';

  @override
  String get keybindActionStartGroupDm => 'Grup DM\'si başlat';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Sabitlenmiş mesajları aç/kapat';

  @override
  String get keybindActionToggleInbox => 'Gelen kutusunu aç/kapat';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Gelen kutusundaki en üstteki kanalı okundu olarak işaretle';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Tüm gelen kutusu kanallarını okundu olarak işaretle';

  @override
  String get keybindActionToggleMemberList =>
      'Üye listesini veya sesli sohbeti aç/kapat';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji seçiciyi aç/kapat';

  @override
  String get keybindActionToggleGifPicker => 'GIF seçiciyi aç/kapat';

  @override
  String get keybindActionToggleStickerPicker => 'Çıkartma seçiciyi aç/kapat';

  @override
  String get keybindActionScrollChatUp => 'Sohbeti yukarı kaydır';

  @override
  String get keybindActionScrollChatDown => 'Sohbeti aşağı kaydır';

  @override
  String get keybindActionJumpOldestUnread => 'En eski okunmamış mesaja atla';

  @override
  String get keybindActionFocusComposer => 'Metin alanına odaklan';

  @override
  String get keybindActionUploadFile => 'Dosya yükle';

  @override
  String get keybindActionCopyChannelLink => 'Kanal bağlantısını kopyala';

  @override
  String get keybindActionSendVoiceMessage => 'Sesli mesaj gönder';

  @override
  String get keybindActionAnswerCall => 'Gelen aramayı yanıtla';

  @override
  String get keybindActionDeclineCall => 'Gelen aramayı reddet';

  @override
  String get keybindActionStartDmCall => 'DM\'de veya grupta arama başlat';

  @override
  String get keybindActionToggleSoundboard => 'Ses panosunu aç/kapat';

  @override
  String get keybindActionToggleCompactCallView =>
      'Kompakt arama görünümünü genişlet veya daralt';

  @override
  String get keybindActionPushToTalkPriority => 'Bas-konuş (öncelikli)';

  @override
  String get keybindActionVoiceActivityPriority => 'Ses etkinliği önceliği';

  @override
  String get keybindActionOpenHelp => 'Yardımı aç';

  @override
  String get keybindActionSearchMessages => 'Mesajları ara';

  @override
  String get keybindActionOpenContextMenu => 'Bağlam menüsünü aç';

  @override
  String get keybindActionOpenSettings => 'Ayarları aç';

  @override
  String get keybindActionOpenThemeStudio =>
      'Theme Studio açılır penceresini aç';

  @override
  String get keybindActionZoomIn => 'Yakınlaştır';

  @override
  String get keybindActionZoomOut => 'Uzaklaştır';

  @override
  String get keybindActionZoomReset => 'Yakınlaştırmayı sıfırla';

  @override
  String get clipboardPasteFailed =>
      'Yapıştırılamadı. Pano boştu veya bu uygulama için engellenmişti.';

  @override
  String get homeQuickActionDms => 'DM\'ler';

  @override
  String get assistantNeedsLogin => 'Önce Fluxer\'ı aç ve giriş yap.';

  @override
  String get assistantNotInVoice => 'Bir aramada değilsin.';

  @override
  String get assistantNotFound => 'Fluxer bunu bulamadı.';

  @override
  String get assistantDmsDisabled => 'Bu sunucuda direkt mesajlar devre dışı.';

  @override
  String get assistantFailed => 'Fluxer bunu tamamlayamadı.';

  @override
  String get assistantOkMuted => 'Mikrofon kapatıldı.';

  @override
  String get assistantOkUnmuted => 'Mikrofon açıldı.';

  @override
  String get assistantOkLeftVoice => 'Sesli sohbetten ayrıldın.';

  @override
  String get assistantOkJoinedVoice => 'Sesli sohbete katılınıyor.';

  @override
  String get assistantOkStartedCall => 'Arama başlatılıyor.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Durum $status olarak ayarlandı.';
  }

  @override
  String get assistantOkOpened => 'Fluxer açılıyor.';

  @override
  String get assistantOkMessageSent => 'Mesaj gönderildi.';

  @override
  String get assistantOkCustomStatusSet => 'Özel durum güncellendi.';

  @override
  String get assistantOkCustomStatusCleared => 'Özel durum temizlendi.';

  @override
  String get guildNavbarAnnouncementChannel => 'Duyuru';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Diğer toplulukların takip edebileceği güncellemeler yayınla';

  @override
  String get channelDetailsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Diğer toplulukların bu kanalı takip etmesini ve yayınladıklarının kopyalarını almasını sağlar.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderatörler anonim oyları görebilir';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      '“Anonim anketlerdeki oyları gör” iznine sahip üyeler, bu kanaldaki anonim anketlerde kimin oy verdiğini görebilir. Anketler, paylaşıldıkları andaki ayarı korur.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Duyuru kanalı olmaktan çıkarılsın mı?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanal bu kanalı takip ediyor. Bu kanalı bir metin kanalına dönüştürmek, bu takipleri kaldırır.',
      one:
          '1 kanal bu kanalı takip ediyor. Bu kanalı bir metin kanalına dönüştürmek, bu takibi kaldırır.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Bu kanalı bir metin kanalına dönüştürürsen onu takip eden tüm kanalların takibi kaldırılır.';

  @override
  String get channelSettingsConvertChannel => 'Dönüştür';

  @override
  String get channelSettingsConvertFailed => 'Bu kanal dönüştürülemedi';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Bu kanalı hâlâ başka kanallar takip ediyor. Dönüştürmeden önce bu takipleri kaldır.';

  @override
  String get channelMenuFollow => 'Kanalı takip et';

  @override
  String get channelFollowTitle => 'Bu kanalı takip et';

  @override
  String get channelFollowBody =>
      'Yayınlanan mesajlarının nereye gideceğini seç. Takibi istediğin zaman \"Topluluk ayarları → Webhook\'lar\" bölümünden bırakabilirsin.';

  @override
  String get channelFollowCommunity => 'Topluluk';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Bu, yaş kısıtlamalı bir kanaldır. Güncellemeler yalnızca yaş kısıtlamalı kanallara gidebilir.';

  @override
  String get channelFollowContentWarning =>
      'Bu kanalda içerik uyarısı var. Güncellemeler yalnızca içerik uyarısı veya yaş kısıtlaması olan kanallara gidebilir.';

  @override
  String get channelFollowHiddenHint =>
      'Webhook\'ları yönetemediğin topluluklar ve kanallar gizlenir.';

  @override
  String get channelFollowEmpty =>
      'Hiçbir toplulukta webhook yönetme yetkin yok. Bu kanalı takip etmesi için bir yöneticiye sor.';

  @override
  String get channelFollowSubmit => 'Takip et';

  @override
  String get channelFollowFailed => 'Bu kanal takip edilemedi.';

  @override
  String get channelFollowSuccessTitle => 'Güncellemeler yolda!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceName kanalında yayınlanan mesajlar #$targetName kanalında görünecek.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Anladım!';

  @override
  String get channelFollowBarrier =>
      'Bu duyuruları seçtiğin bir kanalda almak için bu kanalı takip et.';

  @override
  String get channelHeaderFollow => 'Kanalı takip et';

  @override
  String get chatMessagePublish => 'Yayınla';

  @override
  String get chatMessagePublished => 'Yayınlandı';

  @override
  String get chatMessagePublishConfirmTitle => 'Mesaj yayınlansın mı?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Bu, bu kanalı takip eden her kanala bir kopya gönderir.';

  @override
  String get chatMessagePublishedToast => 'Mesaj yayınlandı';

  @override
  String get chatMessageAlreadyPublished => 'Bu mesaj zaten yayınlandı.';

  @override
  String get chatMessagePublishFailedTitle => 'Bu mesaj yayınlanamadı';

  @override
  String get chatMessagePublishFailedBody =>
      'Bir sorun oluştu. Birazdan tekrar dene.';

  @override
  String get chatMessagePublishLimitTitle => 'Yavaşla';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration sonra tekrar yayınlayabilirsin.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Çok hızlı yayınlıyorsun. Birazdan tekrar dene.';

  @override
  String get chatMessageDeletePublished =>
      'Bu işlem, bu kanalı takip eden kanallara gönderilen kopyaları da kaldırır.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Yayınlanan mesaj düzenlensin mi?';

  @override
  String get chatMessageEditPublishedBody =>
      'Bu işlem, bu kanalı takip eden kanallara gönderilen kopyaları günceller.';

  @override
  String get chatMessageEditPublishedSave => 'Kaydet';

  @override
  String get chatMessageEditLimitTitle => 'Yavaşla';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Bu yayınlanmış mesajı $duration sonra tekrar düzenleyebilirsin.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Bu yayınlanmış mesajı çok hızlı düzenliyorsun. Birazdan tekrar dene.';

  @override
  String get chatMessageOriginalDeleted => '[Orijinal mesaj silindi]';

  @override
  String get userTagCommunity => 'Topluluk';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username, bu kanalı $source kanalını takip edecek şekilde ayarladı. Orada yayınlanan mesajlar burada görünecek.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username, bu kanalı $source kanalını takip edecek şekilde ayarladı.';
  }

  @override
  String get publishNudgeNotSent => 'Henüz takipçilere gönderilmedi.';

  @override
  String get publishNudgeHideForever => 'Bir daha gösterme';

  @override
  String get publishNudgeDismiss => 'Kapat';

  @override
  String get channelSettingsFollowedChannels => 'Takip edilen kanallar';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Bu kanalın takip ettiği duyuru kanalları. Kopya almayı durdurmak için takibi bırak.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Bu topluluktaki kanallar tarafından takip edilen duyuru kanalları.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Kaynak: $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Kaynak kanal artık kullanılamadığı için güncellemeler duraklatıldı.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name kanalının takibi bırakılsın mı?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Bu kanal, o duyuru kanalından kopya almayı durduracak.';

  @override
  String get channelSettingsUnfollow => 'Takibi bırak';

  @override
  String get crosspostCommunityTitle => 'Topluluk';

  @override
  String get crosspostGoToCommunity => 'Topluluğa git';

  @override
  String get crosspostJoinCommunity => 'Topluluğa katıl';

  @override
  String get crosspostSourceFailed =>
      'Bu topluluk yüklenemedi. Birazdan tekrar dene.';

  @override
  String crosspostMembers(int count) {
    return '$count üye';
  }

  @override
  String crosspostOnline(int count) {
    return '$count çevrimiçi';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saniye',
      one: '1 saniye',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Desteklenmeyen kanal türü';

  @override
  String get channelUnsupportedBody =>
      'Uygulamanın bu sürümü bu kanal türünü desteklemiyor.';

  @override
  String get channelDetailsUnsupportedChannel => 'Desteklenmeyen kanal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Konulara ve etiketlere göre düzenlenmiş gönderiler';

  @override
  String get forumChannelTypeMedia => 'Medya';

  @override
  String get forumChannelTypeMediaDescription =>
      'Görsel ve video odaklı gönderiler';

  @override
  String get forumNewPost => 'Yeni gönderi';

  @override
  String get forumNewMediaPost => 'Yeni medya gönderisi';

  @override
  String get forumSearchPosts => 'Gönderilerde ara';

  @override
  String get forumViewOptions => 'Sıralama ve görünüm';

  @override
  String get forumSearchIndexing =>
      'Bu topluluk için arama hâlâ hazırlanıyor. Hazır olduğunda gönderiler burada görünecek.';

  @override
  String get forumNoPosts => 'Henüz gönderi yok';

  @override
  String get forumNoPostsHint => 'Burada sohbeti ilk başlatan sen ol.';

  @override
  String get forumNoSearchResults => 'Aramanla eşleşen gönderi yok';

  @override
  String get forumNoSearchResultsHint =>
      'Farklı kelimeler dene veya etiket filtresini temizle.';

  @override
  String get forumCreateFirstPost => 'İlk gönderiyi oluştur';

  @override
  String get forumOlderPosts => 'Eski gönderiler';

  @override
  String get forumPostsLoadFailed => 'Gönderiler yüklenemedi.';

  @override
  String get forumRetry => 'Tekrar dene';

  @override
  String get forumPostPinned => 'Sabitlenmiş';

  @override
  String get forumPostLocked => 'Kilitli';

  @override
  String get forumPostArchived => 'Arşivlendi';

  @override
  String get forumPostNewBadge => 'Yeni';

  @override
  String get forumPostStarterDeleted => 'Orijinal mesaj silindi.';

  @override
  String get forumPostBlockedAuthor => 'Engellediğin birinin gönderisi';

  @override
  String get threadBlockedAuthor => 'Engellediğin birinin alt başlığı';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni mesaj',
      one: '$count yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni',
      one: '1 yeni',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Yeni';

  @override
  String get forumPostHasNewMessages => 'Yeni mesajlar';

  @override
  String get forumPostReact => 'Varsayılan tepkiyi ekle';

  @override
  String get forumOpenPost => 'Gönderiyi aç';

  @override
  String get forumEditTags => 'Etiketleri düzenle';

  @override
  String get forumSaveTags => 'Etiketleri kaydet';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $count etiket seç.',
      one: 'En fazla 1 etiket seç.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Gönderiyi sabitle';

  @override
  String get forumUnpinPost => 'Gönderinin sabitlemesini kaldır';

  @override
  String get forumMarkPostRead => 'Okundu olarak işaretle';

  @override
  String get forumReportPost => 'Gönderiyi bildir';

  @override
  String get forumCopyPostLink => 'Bağlantıyı kopyala';

  @override
  String get forumPostGuidelines => 'Gönderi yönergeleri';

  @override
  String get forumGuidelinesPlaceholder =>
      'İnsanlara burada ne paylaşmaları gerektiğini ve nasıl paylaşacaklarını anlat.';

  @override
  String get forumPostTitle => 'Başlık';

  @override
  String get forumPostMessage => 'Mesaj';

  @override
  String get forumPostMessagePlaceholder => 'Gönderinin ilk mesajını yaz';

  @override
  String get forumPostMediaPlaceholder => 'Açıklama ekle';

  @override
  String get forumPostTags => 'Etiketler';

  @override
  String get forumPostTagsRequired => 'Etiketler (zorunlu)';

  @override
  String get forumPostAddMedia => 'Medya ekle';

  @override
  String get forumPostAddFile => 'Dosya ekle';

  @override
  String get forumPostRemoveAttachment => 'Eki kaldır';

  @override
  String get forumPostSubmit => 'Paylaş';

  @override
  String get forumPostTitleRequired => 'Gönderine bir başlık ver.';

  @override
  String get forumPostMediaRequired =>
      'Burada paylaşmak için en az bir görsel veya video ekle.';

  @override
  String get forumPostContentRequired => 'Bir mesaj yaz veya bir dosya ekle.';

  @override
  String get forumSortLatestActivity => 'Son etkinlik';

  @override
  String get forumSortCreationTime => 'Yayınlanma tarihi';

  @override
  String get forumLayoutList => 'Liste görünümü';

  @override
  String get forumLayoutGallery => 'Galeri görünümü';

  @override
  String get forumNewPostsUnread =>
      'Yeni gönderiler için okunmadı işareti göster';

  @override
  String get forumNewPostsUnreadDescription =>
      'Biri gönderi oluşturduğunda bu kanalı okunmadı olarak işaretle.';

  @override
  String get forumPostSlowmode => 'Gönderi yavaş modu';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Gönderi oluşturma arasındaki bekleme süresi. \"$bypassSlowmodePermissionLabel\" iznine sahip olanlar bunu atlayabilir.';
  }

  @override
  String get forumMessageSlowmode => 'Gönderilerde mesaj yavaş modu';

  @override
  String get forumMessageSlowmodeDescription =>
      'Yeni gönderilerdeki mesajlara uygulanan yavaş mod.';

  @override
  String get forumDefaultAutoArchive => 'Etkinlik olmadığında gizle';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Yeni gönderiler bu süre boyunca etkinlik olmazsa arşivlenir.';

  @override
  String get forumDefaultReaction => 'Varsayılan tepki';

  @override
  String get forumSetDefaultReaction => 'Bir emoji seç';

  @override
  String get forumChangeDefaultReaction => 'Değiştir';

  @override
  String get forumRemoveDefaultReaction => 'Kaldır';

  @override
  String get forumDefaultSortOrder => 'Varsayılan sıralama düzeni';

  @override
  String get forumDefaultLayout => 'Varsayılan düzen';

  @override
  String get forumTagMatchSetting => 'Etiket filtresi';

  @override
  String get forumTagMatchSome => 'Seçili etiketlerden herhangi biriyle eşleş';

  @override
  String get forumTagMatchAll => 'Seçili tüm etiketlerle eşleş';

  @override
  String get forumRequireTag => 'Etiket zorunlu olsun';

  @override
  String get forumRequireTagDescription =>
      'Kullanıcılar gönderi oluştururken en az bir etiket seçmek zorundadır.';

  @override
  String get forumHideMediaDownloads => 'Medya indirme seçeneklerini gizle';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Gönderilerdeki görsel ve videolar için indirme, tarayıcıda açma ve bağlantıyı kopyalama seçeneklerini gizle.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Etiketler ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Etiketler, kullanıcıların gönderileri bulmasına ve filtrelemesine yardımcı olur. Moderasyonlu etiketleri yalnızca moderatörler uygulayabilir.';

  @override
  String get forumCreateTag => 'Etiket oluştur';

  @override
  String get forumEditTag => 'Etiketi düzenle';

  @override
  String get forumSaveTag => 'Etiketi kaydet';

  @override
  String get forumDeleteTag => 'Etiketi sil';

  @override
  String get forumTagName => 'Etiket adı';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emojiyi kaldır';

  @override
  String get forumTagModerated => 'Yalnızca moderatörler uygulayabilir';

  @override
  String get forumTagModeratedDescription =>
      'Bu etiketi yalnızca alt başlıkları yönetebilen üyeler uygulayabilir veya kaldırabilir.';

  @override
  String get forumTagModeratedBadge => 'Moderasyonlu';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye sonra tekrar gönderi paylaşabilirsin.',
      one: '1 saniye sonra tekrar gönderi paylaşabilirsin.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P modunda başlatılsın mı?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Ses ve görüntü, katılımcılar arasında daha düşük gecikmeyle doğrudan iletilir. Diğer katılımcılar IP adresini görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamayan kişiler, biri standart aramaya geçene kadar katılamaz.';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P modunda başlat';

  @override
  String get voiceP2pStartStandard => 'Standart aramayı başlat';

  @override
  String get voiceP2pJoinTitle => 'P2P aramasına katılmak istiyor musun?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Bu arama katılımcıları doğrudan birbirine bağlar. Diğer katılımcılar IP adresini görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsan, biri standart aramaya geçene kadar katılamazsın.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Bu kanal yalnızca P2P aramalarına izin verir. Katılımcılar doğrudan bağlanır ve IP adresini görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsan katılamazsın.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Katıl';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Bir daha sorma, her zaman kabul et';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'P2P aramalarına katılmayı her zaman kabul et';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'P2P aramalarına sormadan katıl. Diğer katılımcılar IP adresini görebilir.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Doğrudan bağlantı. Medya katılımcılar arasında şifrelenir.';

  @override
  String get voiceP2pSwitchToStandard => 'Standart aramaya geç';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Aramadaki herkes, sunucu üzerinden yapılan standart bir aramaya geçer.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Doğrudan bağlantı kurulamadı. Aramadan ayrıl veya herkesi standart aramaya geçir.';

  @override
  String get voiceP2pUnavailableError => 'P2P aramalar şu anda kullanılamıyor.';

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
      'Bu arama P2P ve katılmak için onayın gerekiyor.';

  @override
  String get voiceChannelFullError => 'Bu arama dolu.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P aramalarında bu cihazdan ekran paylaşımı kullanılamaz.';

  @override
  String get channelMenuJoinP2p => 'P2P araması başlat';

  @override
  String get channelSettingsRtcP2pLabel => 'Yalnızca P2P aramalar';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Katılımcılar doğrudan bağlanır ve birbirlerinin IP adreslerini görebilir. Herkesin katılmadan önce onay vermesi gerekir. En fazla $maxParticipants kişi katılabilir.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name ile doğrudan bağlantı kurulamıyor';
  }

  @override
  String get favoritesRenameCategory => 'Kategoriyi yeniden adlandır';

  @override
  String get friendAcceptFailedTitle => 'Arkadaşlık isteği kabul edilemedi';

  @override
  String get friendAcceptUnavailable =>
      'Bu arkadaşlık isteği artık mevcut değil. Sayfayı yenileyip tekrar dene.';

  @override
  String get friendAcceptClaimToAccept =>
      'Arkadaşlık isteklerini kabul etmek için kaydını tamamla.';

  @override
  String get friendAcceptFailedMessage =>
      'Arkadaşlık isteği kabul edilemedi. Tekrar dene.';

  @override
  String get friendCancelFailedTitle => 'Arkadaşlık isteği iptal edilemedi';

  @override
  String get friendIgnoreFailedTitle => 'Arkadaşlık isteği yok sayılamadı';

  @override
  String get friendIgnoreFailedMessage =>
      'Arkadaşlık isteği yok sayılamadı. Tekrar dene.';

  @override
  String get friendRemoveFailedTitle => 'Arkadaş kaldırılamadı';

  @override
  String get friendRemoveFailedMessage =>
      'Bu arkadaş kaldırılamadı. Tekrar dene.';

  @override
  String get userBlockFailedTitle => 'Kullanıcı engellenemedi';

  @override
  String get userBlockSystemAccount => 'Bu hesap engellenemez.';

  @override
  String get userBlockFailedMessage =>
      'Bu kullanıcı engellenemedi. Tekrar dene.';

  @override
  String get userUnblockFailedTitle => 'Kullanıcının engeli kaldırılamadı';

  @override
  String get userUnblockFailedMessage =>
      'Bu kullanıcının engeli kaldırılamadı. Tekrar dene.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userName adlı kişiye gönderdiğin arkadaşlık isteği iptal edilsin mi?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Bir şeyler ters gitti';

  @override
  String get errorUnexpectedTryAgain =>
      'Beklenmedik bir hata oluştu. Tekrar dene.';

  @override
  String get errorTwoFactorRequiredTitle => 'İki aşamalı doğrulama gerekli';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Bu topluluk, moderasyon işlemleri için iki aşamalı doğrulama gerektiriyor. Devam etmek için hesabında 2FA\'yı ayarla.';

  @override
  String get errorTwoFactorRequiredSetUp => '2FA\'yı kur';

  @override
  String get memberRolesUpdateFailed =>
      'Bu üyenin rolleri güncellenemedi. Tekrar dene.';

  @override
  String get errorMessagingPausedTitle => 'Mesajlaşma duraklatıldı';

  @override
  String get errorMessagingPausedMessage =>
      'Hesabında mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postana göz at, seni tek bir kısa adım bekliyor.';

  @override
  String get errorFeatureDisabledTitle => 'Özellik geçici olarak devre dışı';

  @override
  String get errorFeatureDisabledMessage =>
      'Bu özellik duraklatıldı. Daha sonra tekrar dene.';

  @override
  String get dmErrorStartConversationTitle => 'Bu sohbet başlatılamadı';

  @override
  String get dmErrorCannotMessageMessage =>
      'Senden mesaj kabul etmiyor olabilir veya artık ortak bir topluluğunuz olmayabilir.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Bu kullanıcı artık mevcut değil. Sayfayı yenileyip tekrar dene.';

  @override
  String get dmErrorClaimMessage =>
      'Direkt mesaj başlatmadan önce hesabını sahiplenmen gerekir.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Direkt mesaj göndermeden önce e-posta adresini doğrulaman gerekiyor.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Bu grupta çok fazla kişi var';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Bir grup DM\'sinin izin verdiğinden daha fazla kişi ekledin. Birkaç kişiyi çıkarıp tekrar dene.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Grup DM sınırına ulaştın';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Senin veya eklediğin kişinin açık grup DM sayısı üst sınıra ulaşmış. Birinden ayrılıp tekrar dene.';

  @override
  String get groupDmAddFailedTitle => 'Gruba eklenemedi';

  @override
  String get groupDmInviteFailedTitle => 'Davet bağlantısı oluşturulamadı';

  @override
  String get dmCloseFailedTitle => 'DM kapatılamadı';

  @override
  String get groupDmLeaveFailedTitle => 'Gruptan çıkılamadı';

  @override
  String get inviteJoinFailedTitle => 'Topluluğa katılınamadı';

  @override
  String get inviteErrorPausedMessage =>
      'Yöneticiler davetleri duraklattı, şu anda katılamazsın.';

  @override
  String get inviteErrorAtCapacityTitle => 'Topluluk kapasiteye ulaştı';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Bu topluluk maksimum üye sınırına ulaştı ve şu anda yeni üye kabul etmiyor.';

  @override
  String get inviteErrorPresenceTitle => 'Ağ geçidi bağlantısı gerekli';

  @override
  String get inviteErrorPresenceMessage =>
      'Geçici davetler canlı bağlantı gerektirir. Bağlantını kontrol edip tekrar dene.';

  @override
  String get inviteErrorBannedTitle => 'Yasaklandın';

  @override
  String get inviteErrorBannedMessage =>
      'Bu topluluktan yasaklandın ve katılamazsın.';

  @override
  String get inviteErrorIpBannedTitle => 'IP adresin yasaklandı';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP adresin bu topluluktan yasaklandı ve katılamazsın.';

  @override
  String get inviteErrorClaimTitle => 'Hesap doğrulaması gerekli';

  @override
  String get inviteErrorClaimMessage =>
      'Önce hesabına bir e-posta ve şifre ekle.';

  @override
  String get leaveCommunityFailedTitle => 'Topluluktan ayrılınamadı';

  @override
  String get leaveCommunityFailedMessage =>
      'Şu anda ayrılınamadı. Birazdan tekrar dene.';

  @override
  String get chatSendFailedTitle => 'Mesajın gönderilemedi';

  @override
  String get chatSendFailedMessage => 'Mesajını tekrar göndermeyi dene.';

  @override
  String get chatSendTooQuickTitle => 'Çok hızlı mesaj gönderiyorsun';

  @override
  String get chatRateLimitedMessage =>
      'Yavaşla — tekrar denemeden önce biraz bekle.';

  @override
  String get chatMatureContentTitle =>
      'Yetişkinlere yönelik içeriğe izin verilmiyor';

  @override
  String get chatMatureContentGuildMessage =>
      'Bu kanal yetişkinlere yönelik içerik olarak işaretlenmemiş. Yetişkinlere yönelik içerik yalnızca bu şekilde işaretlenmiş kanallarda gönderilebilir. Uygunsa bir moderatörden bu kanalı güncellemesini iste.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Sen veya mesajlaştığın kişi direkt mesajlarda hassas medyayı engellemeyi seçmiş. Her biriniz bunu $settingsPath bölümünden değiştirebilir.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Bu grup, yetişkinlere yönelik içerik için işaretlenmemiş. Gruptaki herkes 18 yaş veya üzeriyse grup sahibi, grup ayarlarından Yetişkinlere yönelik içeriği açabilir.';

  @override
  String get chatFileTooLargeTitle => 'Dosya boyutu çok büyük';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Yüklemeye çalıştığın bir veya daha fazla dosya, dosya başına $maxSize olan maksimum boyut sınırını aşıyor.';
  }

  @override
  String get chatHeavyTitle => 'Vay canına, bu biraz fazla oldu';

  @override
  String get chatReactionsHeavyMessage =>
      'Bu mesajda çok fazla tepki var. Yeni tepki ekleyebilmek için önce bazı tepkilerin kaldırılması gerekiyor.';

  @override
  String get chatReactionTimedOut =>
      'Zaman aşımındayken yeni tepki ekleyemezsin.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '$count dosya',
    );
    return 'Bir seferde yalnızca $_temp0 yükleyebilirsin. Daha az dosyayla tekrar dene.';
  }

  @override
  String get chatEditTooQuickTitle => 'Mesajları çok hızlı düzenliyorsun';

  @override
  String get chatEditFailedMessage => 'Mesajını tekrar düzenlemeyi dene.';

  @override
  String get chatDeleteTooQuickTitle => 'Mesajları çok hızlı siliyorsun';

  @override
  String get chatDeleteTooQuickMessage =>
      'Daha fazla mesaj silmeden önce biraz bekle.';

  @override
  String get chatDeleteFailedTitle => 'Bu mesaj silinemedi';

  @override
  String get chatDeleteFailedMessage => 'Bu mesajı tekrar silmeyi dene.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Ek silinemedi';

  @override
  String get chatAttachmentDeleteFailedMessage => 'Bu eki tekrar silmeyi dene.';

  @override
  String get chatAltTextFailedTitle => 'Alternatif metin güncellenemedi';

  @override
  String get chatAltTextUnknownMessage => 'Bu mesaj artık mevcut değil.';

  @override
  String get chatAltTextNoPermission => 'Bu mesajı düzenleyemezsin.';

  @override
  String get chatAltTextUnavailable =>
      'Düzenleme geçici olarak kullanılamıyor. Lütfen daha sonra tekrar dene.';

  @override
  String get chatAltTextFailedMessage =>
      'Alternatif metin güncellenemedi. Lütfen tekrar dene.';

  @override
  String get chatPinFailedTitle => 'Mesaj sabitlenemedi';

  @override
  String get chatUnpinFailedTitle => 'Mesajın sabitlemesi kaldırılamadı';

  @override
  String get chatPinFailedMessage =>
      'Bir sorun oluştu. Daha sonra tekrar dene.';

  @override
  String get chatPinBlockedMessage =>
      'Şu anda bu kullanıcıyla etkileşim kuramazsın.';

  @override
  String get bookmarkLimitTitle => 'Yer işareti sınırına ulaşıldı';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yer işareti',
      one: '$count yer işareti',
    );
    return '$_temp0 sınırına ulaştın. Yenisini eklemek için birini kaldır.';
  }

  @override
  String get errorContentBlockedTitle => 'İçerik engellendi';

  @override
  String get errorContentBlockedMessage =>
      'İşlemin güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsan lütfen destek ekibiyle iletişime geç.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'İşlemin güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsan lütfen bu Fluxer sunucusunun yöneticileriyle iletişime geç.';

  @override
  String get channelDeletedToast => 'Kanal silindi';

  @override
  String get categoryDeletedToast => 'Kategori silindi';

  @override
  String get channelDeleteNoPermissionTitle => 'Bunu silemezsin';

  @override
  String get channelDeleteNoPermissionChannel => 'Bu kanalı silme iznin yok.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Bu kategoriyi silme iznin yok.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Zaten silindi';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Bu kanal artık mevcut değil. Zaten silinmiş olabilir.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Bu kategori artık mevcut değil. Zaten silinmiş olabilir.';

  @override
  String get channelDeleteFailedChannelTitle => 'Bu kanal silinemedi';

  @override
  String get channelDeleteFailedCategoryTitle => 'Bu kategori silinemedi';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanal izinleri güncellenemedi';

  @override
  String get channelSettingsSaveFailedTitle => 'Kanal ayarları kaydedilemedi';

  @override
  String get emojiSlotsFullTitle => 'Kullanılabilir emoji yuvası yok';

  @override
  String get stickerSlotsFullTitle => 'Kullanılabilir çıkartma yuvası yok';

  @override
  String get emojiSomeFailedMessage =>
      'Bu dosyaları incele ve daha küçük veya daha basit görsellerle tekrar dene.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emoji adları yalnızca harf, rakam ve alt çizgi içerebilir.';

  @override
  String get emojiErrorGoneTitle => 'Bu emoji artık mevcut değil';

  @override
  String get emojiRenameGoneMessage =>
      'Silinmiş olabilir. Adı önceki haline döndürüldü.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Bu emojiyi yeniden adlandıramazsın';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Bu emojiyi yeniden adlandırma iznin yok. Ad önceki haline döndürüldü.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Lütfen biraz bekleyip yeniden adlandırmayı tekrar dene.';

  @override
  String get emojiRenameFailedMessage =>
      'Ad eski haline döndürüldü. Lütfen birazdan tekrar dene.';

  @override
  String get emojiDeleteGoneMessage => 'Zaten silinmiş gibi görünüyor.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Bu emojiyi silemezsin';

  @override
  String get emojiDeleteNoPermissionMessage => 'Bu emojiyi silme iznin yok.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Lütfen biraz bekleyip silmeyi tekrar dene.';

  @override
  String get stickerTooLargeTitle => 'Çıkartma çok büyük';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Yükleme hizmeti bu çıkartmayı $maxSize boyutundan büyük olduğu için reddetti. Daha küçük bir dosya, daha basit bir görsel veya daha kısa bir animasyon dene.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Bu çıkartma hazırlanırken bir sorun oluştu. Başka bir dosya dene veya birazdan tekrar dene.';

  @override
  String get stickerUpdateFailedTitle => 'Bu çıkartma güncellenemedi';

  @override
  String get moderationTimeoutFailed =>
      'Üyeye zaman aşımı uygulanamadı. Tekrar dene.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Zaman aşımı kaldırılamadı. Tekrar dene.';

  @override
  String get moderationKickFailed => 'Üye atılamadı. Tekrar dene.';

  @override
  String get moderationBanFailed => 'Üye yasaklanamadı. Tekrar dene.';

  @override
  String get transferOwnershipFailedTitle => 'Sahiplik aktarılamadı';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Sahiplik şu anda $username kişisine devredilemedi.';
  }

  @override
  String get revokeBanFailedTitle => 'Yasak kaldırılamadı';

  @override
  String get voiceModerationNoPermissionTitle => 'Bunu yapamazsın';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Bu üyeye bu işlemi yapma iznin yok.';

  @override
  String get voiceModerationLeftTitle => 'Aramadan ayrıldı';

  @override
  String get voiceModerationLeftMessage =>
      'Bu üye artık sesli sohbete bağlı değil.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Üye bulunamadı';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Bu üye artık toplulukta değil. Sayfayı yenileyip tekrar dene.';

  @override
  String get voiceJoinTimedOut => 'Zaman aşımındayken katılamazsın.';

  @override
  String get voiceJoinClaimAccount =>
      'Bu ses kanalına katılmak için hesabını sahiplen.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Bire bir arama başlatmak veya bunlara katılmak için hesabını sahiplen.';

  @override
  String get voiceJoinUserLimit =>
      'Bu ses kanalı kullanıcı sınırına ulaştı. Daha sonra tekrar dene veya farklı bir kanala katıl.';

  @override
  String get voiceJoinConnectionLimit =>
      'Bu ses kanalının bağlantı sınırına ulaştın.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Bu ses kanalı artık kullanılamıyor.';

  @override
  String get avatarUploadFailedTitle => 'Avatar yüklenemedi';

  @override
  String get bannerUploadFailedTitle => 'Afiş yüklenemedi';

  @override
  String get animatedImageUseStatic => 'Bunun yerine sabit bir görsel yükle.';

  @override
  String get passkeyDeleteFailedTitle => 'Geçiş anahtarı silinemedi';

  @override
  String get premiumPaymentsUnavailableTitle => 'Ödemeler kullanılamıyor';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Ödemeler geçici olarak kullanılamıyor. Lütfen birazdan tekrar dene.';

  @override
  String get premiumNoSubscriptionTitle => 'Aktif abonelik yok';

  @override
  String get premiumNoSubscriptionMessage =>
      'Bu hesapta etkin bir abonelik bulamadık. Yenileyip tekrar dene.';

  @override
  String get premiumAlreadyCancelingTitle =>
      'Zaten iptal edilecek şekilde ayarlanmış';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Aboneliğin, faturalandırma döneminin sonunda zaten iptal edilecek şekilde ayarlanmış.';

  @override
  String get premiumNotCancelingTitle => 'Aboneliğin iptali planlanmamış';

  @override
  String get premiumNotCancelingMessage =>
      'Aboneliğin iptal edilecek şekilde ayarlanmamış, bu yüzden yeniden etkinleştirilecek bir şey yok.';

  @override
  String get premiumCancelFailedTitle => 'Aboneliğin iptal edilemedi';

  @override
  String get premiumCancelFailedMessage =>
      'Aboneliğin iptal edilirken bir sorun oluştu. Lütfen birazdan tekrar dene.';

  @override
  String get premiumReactivateFailedTitle =>
      'Aboneliğin yeniden etkinleştirilemedi';

  @override
  String get premiumReactivateFailedMessage =>
      'Aboneliğin yeniden etkinleştirilirken bir sorun oluştu. Lütfen birazdan tekrar dene.';

  @override
  String get premiumRefundConfirmTitle =>
      'En son satın alımın iade edilsin mi?';

  @override
  String get premiumRefundConfirmBody =>
      'Bu işlem, en son faturanı iade eder ve ilişkili aboneliği iptal eder. 30 gün boyunca yeniden kendin iade alamazsın.';

  @override
  String get premiumRefundConfirm => 'Satın almayı iade et';

  @override
  String get premiumRefundIssuedToast =>
      'İade yapıldı. Hesabına yansıması birkaç iş günü sürebilir.';

  @override
  String get premiumRefundOutsideWindowTitle => 'İade süresi doldu';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Son satın alımın artık iade süresi içinde değil. Fatura sorunları için destek ekibiyle iletişime geç.';

  @override
  String get premiumRefundCooldownTitle => 'Yakın zamanda iade aldın';

  @override
  String get premiumRefundCooldownMessage =>
      'Yakın zamanda zaten kendin iade aldın. Bekleme süresi sona erdiğinde tekrar iade alabilirsin.';

  @override
  String get premiumRefundNothingTitle => 'İade edilecek bir şey yok';

  @override
  String get premiumRefundNothingMessage =>
      'Bu hesapta iade edilecek yakın tarihli bir satın alma işlemi bulamadık.';

  @override
  String get premiumRefundFailedTitle => 'Bu satın alma iade edilemedi';

  @override
  String get premiumRefundFailedMessage =>
      'İaden yapılırken bir sorun oluştu. Bu durum devam ederse destek ekibiyle iletişime geç.';

  @override
  String get premiumVerifyEmailTitle => 'Önce e-postanı doğrula';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName satın almadan önce e-postanı doğrulaman gerekiyor.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Ödeme yapılamıyor';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Bu hesap için ödeme engellendi. Yardıma ihtiyacın olursa $supportEmail ile iletişime geç.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Bu hesap için ödeme engellendi.';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain adresine bağlanılamıyor. İnternet bağlantını kontrol edip tekrar dene.';
  }

  @override
  String get appLockSettingTitle => 'Uygulama kilidi';

  @override
  String get appLockConfigure => 'Yapılandır';

  @override
  String get appLockSettingDescription =>
      'Fluxer, seçtiğin süre boyunca arka planda kaldıktan sonra PIN kodunu sorar. Uygulama kilidi, bu cihazdaki her hesap için geçerlidir.';

  @override
  String get appLockTimeoutLabel => 'Şu süre sonra kilitle';

  @override
  String get appLockTimeoutImmediately => 'Hemen';

  @override
  String get appLockTimeoutThirtySeconds => '30 saniye';

  @override
  String get appLockTimeoutOneMinute => '1 dakika';

  @override
  String get appLockTimeoutFiveMinutes => '5 dakika';

  @override
  String get appLockTimeoutFifteenMinutes => '15 dakika';

  @override
  String get appLockTimeoutOneHour => '1 saat';

  @override
  String get appLockTurnOff => 'Uygulama kilidini kapat';

  @override
  String get appLockTurnOffConfirmTitle => 'Uygulama kilidi kapatılsın mı?';

  @override
  String get appLockTurnOffConfirmBody => 'Fluxer PIN sormadan açılacak.';

  @override
  String get appLockEnterCurrentPinTitle => 'PIN kodunu gir';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Devam etmek için mevcut $digits haneli PIN\'ini gir.';
  }

  @override
  String get appLockSetPinTitle => 'PIN belirle';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return '$digits haneli bir PIN seç.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Onaylamak için PIN kodunu tekrar gir';

  @override
  String get appLockPinMismatch => 'PIN\'ler eşleşmiyor. Tekrar dene.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Çok fazla deneme yapıldı. Tekrar denemeden önce biraz bekle.';

  @override
  String get appLockUnlockTitle => 'Fluxer\'ın kilidini aç';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return '$digits haneli PIN kodunu gir';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Çok fazla deneme yapıldı. $time sonra tekrar dene.';
  }

  @override
  String get appLockWrongPin => 'Hatalı PIN';

  @override
  String get appLockForgotPin => 'PIN kodunu mu unuttun? Çıkış yap';

  @override
  String get appLockSignOutConfirmTitle =>
      'Çıkış yapılıp uygulama kilidi kapatılsın mı?';

  @override
  String get appLockSignOutConfirmBody =>
      'Bu cihazdaki her hesaptan çıkış yapılacak ve uygulama kilidi kapatılacak.';

  @override
  String get appLockBiometricReason => 'Fluxer\'ın kilidini aç';

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed => 'Eşleşmedi. Tekrar dene.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'yüz kilidi';

  @override
  String get appLockBiometricFingerprint => 'parmak izi';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'biyometri';

  @override
  String appLockUseBiometric(String method) {
    return '$method kullan';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return '$method kullan veya PIN kodunu gir';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return '$method ile kilit aç';
  }

  @override
  String get appLockSetPinButton => 'PIN ayarla';

  @override
  String get appLockChangePinButton => 'PIN değiştir';

  @override
  String get appLockRowDescription => 'Fluxer\'ı açmak için PIN iste';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'Açık. Arka planda $duration sonra kilitlenir.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'Açık. Fluxer\'dan ayrılır ayrılmaz uygulama kilitlenir.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Fluxer\'ı açmak için PIN veya $method iste';
  }

  @override
  String get appLockBiometricSwitchHint => 'PIN kodun da çalışmaya devam eder';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first veya $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Ses tanılama bilgilerini kopyala';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Arama sorunlarını çözmeye yardımcı olmak için geliştiricilerle paylaş';

  @override
  String get voiceDiagnosticsCopied =>
      'Ses tanılama verileri panoya kopyalandı';

  @override
  String get voiceDiagnosticsInCallHint => 'Aramada';

  @override
  String get oxygenUpdateAvailable => 'Güncelleme mevcut';

  @override
  String get oxygenUpdating => 'Güncelleniyor…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Güncelleniyor… %$percent';
  }

  @override
  String get desktopDownloadsView => 'İndirilenleri görüntüle';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString indirme devam ediyor',
      one: '$countString indirme devam ediyor',
    );
    return 'İndirilenleri görüntüle. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'İndirilenler';

  @override
  String get desktopDownloadsClear => 'Listeyi temizle';

  @override
  String get desktopDownloadsShowInFolder => 'Klasörde göster';

  @override
  String get desktopDownloadsCancel => 'İndirmeyi iptal et';

  @override
  String get desktopDownloadsRemove => 'Listeden kaldır';

  @override
  String get desktopDownloadsCompleted => 'Tamamlandı';

  @override
  String get desktopDownloadsCancelled =>
      'İptal edildi. Yarım kalan dosya silindi.';

  @override
  String get desktopDownloadsFileMissing => 'Dosya taşındı veya silindi.';

  @override
  String get desktopDownloadsFailed => 'Başarısız';

  @override
  String get desktopDownloadsStarting => 'Başlıyor';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress / $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'İndirme tamamlandı';

  @override
  String desktopTrayShow(String productName) {
    return '$productName uygulamasını göster';
  }

  @override
  String desktopTrayHide(String productName) {
    return '$productName uygulamasını gizle';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Okunmamış mesajlar: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Ayarları aç';

  @override
  String get desktopTrayStatus => 'Durum';

  @override
  String get desktopTrayAccounts => 'Hesaplar';

  @override
  String get desktopTrayMuteMic => 'Mikrofonu kapat';

  @override
  String get desktopTrayUnmuteMic => 'Mikrofonu aç';

  @override
  String get desktopTrayDeafen => 'Sağırlaştır';

  @override
  String get desktopTrayUndeafen => 'Sağırlaştırmayı kaldır';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return '$channel kanalından ayrıl';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Sesli sohbetten ayrıl';

  @override
  String get desktopTrayCheckForUpdates => 'Güncellemeleri kontrol et';

  @override
  String desktopTrayUpdateNow(String productName) {
    return '$productName uygulamasını şimdi güncelle';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Derleme bilgilerini kopyala';

  @override
  String desktopTrayRestart(String productName) {
    return '$productName uygulamasını yeniden başlat';
  }

  @override
  String desktopTrayQuit(String productName) {
    return '$productName uygulamasından çık';
  }

  @override
  String get userSettingsNavDesktop => 'Masaüstü';

  @override
  String get desktopSettingsWindowSectionTitle => 'Masaüstü penceresi';

  @override
  String get desktopSettingsShowTrayIcon => 'Sistem tepsisi simgesini göster';

  @override
  String get desktopSettingsShowMenuBarIcon => 'Menü çubuğu simgesini göster';

  @override
  String get desktopSettingsMinimizeToTray => 'Sistem tepsisine küçült';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Menü çubuğuna küçült';

  @override
  String get desktopSettingsCloseToTray => 'Kapatınca tepsiye küçült';

  @override
  String get desktopSettingsCloseToMenuBar => 'Kapatınca menü çubuğuna küçült';

  @override
  String get desktopSettingsLaunchAtLogin => 'Bilgisayar açıldığında başlat';

  @override
  String get desktopSettingsStartMinimized => 'Küçültülmüş olarak başlat';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'Bilgisayar açıldığında başlatılınca, pencereyi açmak yerine sistem tepsisinde başlat';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'Bilgisayar açıldığında başlatılınca, pencereyi açmak yerine menü çubuğunda başlat';

  @override
  String get desktopSettingsRememberWindowState =>
      'Pencere boyutunu ve konumunu hatırla';

  @override
  String get desktopSettingsColoredTrayIcon =>
      'Renkli sistem tepsisi simgesi kullan';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Görev çubuğunla eşleşen tek renkli simge yerine tam renkli simgeyi göster.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Okunmamış mesajlar için uygulama simgesinde rozet göster';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Linux görev çubukları yalnızca sayı gösterebilir, bu yüzden bahsetme içermeyen okunmamış mesajlar 1 olarak görünür. Bahsetmeler her zaman kendi sayılarını gösterir.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Koyu görev çubuğu rozetini kullan';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Görev çubuğu düğmesindeki okunmamış rozetini kırmızı yerine koyu gri olarak göster.';

  @override
  String get desktopSettingsUseNativeTitleBar => 'Yerel başlık çubuğunu kullan';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Uygulamayı yeniden başlattıktan sonra geçerli olur.';

  @override
  String get desktopSettingsTrayIconColorTitle =>
      'Sistem tepsisi simgesi rengi';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Buradan bir renk seçmek için renkli sistem tepsisi simgesini kapat.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Görev çubuğuyla eşleştir';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Görev çubuğunun veya panelinin rengine göre beyaz ya da siyah seç.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'Beyaz';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Siyah';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Okunmamış mesajlar';

  @override
  String get notificationsInAppLabel => 'Uygulama içi bildirimleri göster';

  @override
  String get notificationsInAppDescription =>
      'Uygulamayı kullanırken yeni bir mesaj geldiğinde ekranın üst kısmında bir bildirim bandı gösterir.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Açmak için çift dokun. Sonraki bildirim için sola kaydır.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Okunmamış mesaj rozetini etkinleştir';

  @override
  String get keybindActionPushToTalk => 'Bas-konuş';

  @override
  String get keybindActionPushToMute => 'Bas-sustur';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Ses etkinliği / bas-konuş arasında geçiş yap';

  @override
  String get keybindRecorderSemanticLabel => 'Tuş ataması kaydet';

  @override
  String get keybindRecorderRecording =>
      'Bir tuş kombinasyonuna veya fare düğmesine bas…';

  @override
  String get keybindRecorderUnassigned => 'Atanmamış';

  @override
  String get keybindMouseButtonLeft => 'Sol fare düğmesi';

  @override
  String get keybindMouseButtonMiddle => 'Orta fare düğmesi';

  @override
  String get keybindMouseButtonRight => 'Sağ fare düğmesi';

  @override
  String get keybindMouseButtonBack => 'Fare geri düğmesi';

  @override
  String get keybindMouseButtonForward => 'Fare ileri düğmesi';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Fare düğmesi $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Özel tuş atamaları';

  @override
  String get keybindsCustomSectionDescription =>
      'Kendi tuş atamalarını ekle. Özel bir tuş ataması, aynı eylem için yerleşik kısayolun yerini alır.';

  @override
  String get keybindsAddKeybind => 'Tuş ataması ekle';

  @override
  String get keybindsRemoveKeybind => 'Tuş atamasını kaldır';

  @override
  String get keybindsChooseAction => 'Bir eylem seç';

  @override
  String get keybindsDisableBuiltinLabel =>
      'Yerleşik kısayolları devre dışı bırak';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Yalnızca senin özel tuş atamaların çalışır.';

  @override
  String get keybindsSyncAcrossDevicesLabel =>
      'Tuş atamalarını cihazlar arasında eşitle';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Bu hesapla giriş yapılan her cihazda aynı özel tuş atamalarını ve bas-konuş ayarlarını kullan.';

  @override
  String get audioAndVideoInputModeTitle => 'Giriş modu';

  @override
  String get audioAndVideoPushToTalkLabel => 'Bas-konuş';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Mikrofonun yalnızca bas-konuş tuşunu basılı tuttuğunda ve uygulama odaktayken ses iletir.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => 'Bas-konuş tuş ataması';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Bırakma gecikmesi';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'Tuşu bıraktıktan sonra mikrofonunun ne kadar süre açık kalacağı.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds sn';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel =>
      'Etkinlik eşiğini otomatik ayarla';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Mikrofonunun ses iletmesi için ne kadar yüksek sesle konuşman gerektiğini kendin seçmek istiyorsan bunu kapat.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Etkinlik eşiği';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Girdin bu seviyenin üzerindeyse mikrofonun ses iletir. Seviyelerini kontrol etmek için mikrofon testini kullan.';

  @override
  String get audioAndVideoShowConnectionIdsLabel =>
      'Bağlantı kimliklerini göster';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Arama sorunlarını bildirirken faydalı olan bağlantı kimliğini ses bağlantısı panelinde göster.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Ekran paylaşımları için resim içinde resim açılır penceresini devre dışı bırak';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'AV1 ekran paylaşımına izin ver';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'H.265 (HEVC) ekran paylaşımına izin ver';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'İzleyiciler için uyumluluk sorunlarına yol açabileceğinden varsayılan olarak kapalıdır.';

  @override
  String get entranceSoundSectionTitle => 'Giriş sesi';

  @override
  String get entranceSoundSectionDescription =>
      'Bir ses kanalına katıldığında herkes için kısa bir ses çal.';

  @override
  String get entranceSoundUnavailable =>
      'Özel giriş sesleri hesabında kullanılamıyor.';

  @override
  String get entranceSoundLoadFailed => 'Giriş seslerin yüklenemedi.';

  @override
  String get entranceSoundUploadFailed =>
      'Bu ses yüklenemedi. 5,2 saniyeye kadar MP3, OGG, M4A veya WAV klibi kullan.';

  @override
  String get entranceSoundUpdateFailed => 'Giriş sesin güncellenemedi.';

  @override
  String get entranceSoundTooLarge => 'Bu dosya 1 MB\'tan büyük.';

  @override
  String get entranceSoundAppliesTo => 'Şunlara uygulanır';

  @override
  String get entranceSoundScopeGlobal => 'Tüm topluluklar ve DM\'ler';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Bir topluluk veya DM sesi bunu geçersiz kılmadığı sürece varsayılan olarak kullanılır.';

  @override
  String get entranceSoundScopeGuilds => 'Tüm topluluklar';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Kendi sesi olmayan topluluklarda kullanılır.';

  @override
  String get entranceSoundScopeDms => 'Direkt mesajlar';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Tüm direkt mesaj aramaları için kullanılır.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Yalnızca bu toplulukta kullanılır.';

  @override
  String get entranceSoundNone => 'Ses yok';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds sn';
  }

  @override
  String get entranceSoundPreview => 'Sesi çal';

  @override
  String get entranceSoundDelete => 'Kitaplıktan sil';

  @override
  String get entranceSoundUpload => 'Yeni yükle';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Kitaplık: $count / $max';
  }

  @override
  String get streamerModeSectionTitle => 'Yayıncı modu';

  @override
  String get streamerModeSectionDescription =>
      'Yayın yaparken veya ekranını paylaşırken kişisel bilgileri gizle ve uygulamayı sessize al.';

  @override
  String get streamerModeEnableLabel => 'Yayıncı modunu etkinleştir';

  @override
  String get streamerModeAutoEnableLabel =>
      'Yayıncı modunu otomatik olarak etkinleştir';

  @override
  String get streamerModeAutoEnableDescription =>
      'OBS veya XSplit çalışırken açılır.';

  @override
  String get streamerModeHidePersonalLabel => 'Kişisel bilgileri gizle';

  @override
  String get streamerModeHidePersonalDescription =>
      'E-postanı, profil bağlantılarını ve notlarını gizler.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Davet bağlantılarını gizle';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Davet bağlantıları gizlenir ancak yine de kopyalanabilir.';

  @override
  String get streamerModeDisableSoundsLabel =>
      'Tüm ses efektlerini devre dışı bırak';

  @override
  String get streamerModeDisableNotificationsLabel =>
      'Bildirimleri devre dışı bırak';

  @override
  String get streamerModeNagbarMessage =>
      'Yayıncı modu açık. Kişisel bilgiler gizlendi.';

  @override
  String get streamerModeNagbarDisable => 'Kapat';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Bölgesel biçim';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Tarihler, saatler ve sayılar bu biçimi izler. Fiyatlar fatura adresindeki ülkenin para biriminde kalır.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Biçimleri ara…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage => 'Dille aynı';

  @override
  String get languageAndTimeRegionalFormatSystem => 'Sistem biçimi';

  @override
  String get languageAndTimeDateFormatTitle => 'Tarih biçimi';

  @override
  String get languageAndTimeDateFormatAuto => 'Otomatik';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Önce gün';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Önce ay';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Biçimin kaydedilemedi. Tekrar dene.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Dosya mesajlarını sırayla gönder';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Dosyalı mesajların gönderdiğin sırayla ulaşması için önceki yüklemelerin bitmesini bekle.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Düzenlemeyi temizlerken ekleri koru';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Metinsiz bir düzenlemeyi kaydetmek, hiçbir şey yapmamak yerine ekleri korur.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Bir mesajı düzenlemek veya yanıtlamak için çift tıkla';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Kendi mesajını düzenlemek için veya başkasının mesajını yanıtlamak için çift tıkla.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'İfade simgelerini emojiye dönüştür';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Mesaj gönderdiğinde :) gibi metinleri 🙂 benzeri emojilere dönüştürür.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Yazım denetimi';

  @override
  String get languageAndTimeSpellcheckLabel => 'Yazım denetimini etkinleştir';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Mesaj yazarken yanlış yazılan sözcüklerin altını çiz.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'İkinci aşama olarak geçiş anahtarı gerektir';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Giriş yaparken şifrenden sonra bir geçiş anahtarı iste.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Geçiş anahtarıyla iki aşamalı doğrulama güncellenemedi.';

  @override
  String get advancedSettingShowHelpButtonLabel =>
      'Yardım merkezi düğmesini göster';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Topluluk listesinin altındaki soru işareti düğmesini göster.';

  @override
  String get advancedSettingsCategoryExperimental => 'Deneysel';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Engellenen kullanıcıların mesajlarını gizle';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Engellenen mesajlar, daraltılmış bir satır göstermek yerine sohbetten kaldırılır.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'GIF seçicide GIF\'leri oynat';

  @override
  String get guildVanityUrlTitle => 'Özel URL';

  @override
  String get guildVanityUrlDescription =>
      'Topluluğuna özel bir davet bağlantısı ver. Kaldırmak için boş bırak.';

  @override
  String get guildVanityUrlHint => 'toplulugun';

  @override
  String get guildVanityUrlSave => 'Kaydet';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kullanım',
      one: '1 kullanım',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Özel URL kaydedildi.';

  @override
  String get guildVanityUrlRemoved => 'Özel URL\'in kaldırıldı.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Özel URL kaydedilemedi. Zaten alınmış olabilir.';

  @override
  String get guildVanityUrlLoadFailed => 'Özel URL yüklenemedi. Tekrar dene.';

  @override
  String get guildVanityUrlTooShort =>
      'Özel URL en az 2 karakter uzunluğunda olmalı.';

  @override
  String get guildVanityUrlTooLong =>
      'Özel URL en fazla 32 karakter uzunluğunda olmalı.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Özel URL yalnızca harf, sayı ve aralarında tire işaretleri içerebilir.';

  @override
  String get operatorPassWallTitle => 'Operator\'ler duvarı';

  @override
  String get operatorPassWallShowMeLabel => 'Beni duvarda göster';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Profil değişikliklerini duvara gönder';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Adımı yıllık Operator\'ler listesine ekle';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Yıllık listeler, bir Fluxer sürümünün notlarına ve kaynak kodundaki bir dosyaya eklenir. Önceki sürümler ve başkalarının yaptığı kopyalar geri alınamaz.';

  @override
  String get operatorPassLabsTitle => 'Fluxer Labs';

  @override
  String get operatorPassLabsDescription =>
      'Operator Pass\'in, kendi sunucunda barındırma, botlar ve API hakkında konuşabileceğin Fluxer Labs içindeki #operators kanalını açar.';

  @override
  String get operatorPassShowOperatorsLabel => '#operators kanalını göster';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Bunu kapatmak, tekrar açana kadar #operators kanalına erişimini kaldırır.';

  @override
  String get operatorPassGreetingLabel => 'Beni #operators kanalında karşıla';

  @override
  String get operatorPassGreetingDescription =>
      'Operator Pass\'in teslim edildikten veya bunu açtıktan kısa bir süre sonra #operators kanalında seni bir kez adınla karşılarız.';

  @override
  String get operatorPassUpdateFailed =>
      'Operator Pass ayarların güncellenemedi.';

  @override
  String get macPermissionMicrophone => 'Mikrofon';

  @override
  String get macPermissionCamera => 'Kamera';

  @override
  String get macPermissionScreenRecording => 'Ekran Kaydı';

  @override
  String get macPermissionInputMonitoring => 'Girdi İzleme';

  @override
  String get macPermissionMicrophonePurpose =>
      'İnsanların seni aramalarda duymasını sağlar.';

  @override
  String get macPermissionCameraPurpose =>
      'Başkalarının seni videoda görmesini sağlar.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Ekranını veya bir pencereyi paylaşmanı sağlar.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Bas-konuş ve tuş atamalarının diğer uygulamalarda çalışmasını sağlar.';

  @override
  String get macPermissionAllow => 'İzin ver';

  @override
  String get macPermissionOpenSystemSettings => 'Sistem Ayarları\'nı aç';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'macOS $productName uygulamasını kapatıp yeniden açmanı isterse \"Daha Sonra\" seçeneğini seç.';
  }

  @override
  String get macPermissionAllowed => 'İzin verildi';

  @override
  String get macPermissionNotAllowed => 'İzin verilmedi';

  @override
  String get macPermissionNotNow => 'Şimdi değil';

  @override
  String get macPermissionRelaunchToApply => 'Uygulamak için yeniden başlat';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Adım $current / $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'macOS izinleri';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return '$productName uygulamasının ses, video, ekran paylaşımı ve tuş atamaları için kullandığı izinleri gözden geçir.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return '$permissionName iznini etkinleştir';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return '$permissionName etkinleştirilene kadar bas-konuş yalnızca $productName odaklıyken çalışır.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Mikrofonun yalnızca bas-konuş tuşunu basılı tuttuğunda ses iletir.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle => 'Mikrofon izni gerekli';

  @override
  String get mediaPermissionBlockedCameraTitle => 'Kamera izni gerekli';

  @override
  String get mediaPermissionBlockedScreenTitle => 'Ekran kaydı izni gerekli';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName uygulamasının mikrofonuna erişmesi gerekiyor. İşletim sisteminin gizlilik ayarlarından mikrofon erişimine izin ver ve uygulamayı yeniden başlat.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName uygulamasının kamerana erişmesi gerekiyor. İşletim sisteminin gizlilik ayarlarından kamera erişimine izin ver ve uygulamayı yeniden başlat.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName uygulamasının ekran kaydı erişimine ihtiyacı var. İşletim sisteminin gizlilik ayarlarından ekran kaydına izin ver ve uygulamayı yeniden başlat.';
  }

  @override
  String get messageAuthorMenuMention => 'Bahset';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Webhook kimliğini kopyala';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$reactors, $emojiName tepkisini verdi';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diğer kişi',
      one: '1 diğer kişi',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first ve $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items ve $last';
  }

  @override
  String get reactionTooltipViewAll => 'Tüm tepkileri görmek için tıkla';

  @override
  String get emojiMenuCopyUrl => 'Emoji URL\'sini kopyala';

  @override
  String get emojiMenuOpenInBrowser => 'Emojiyi tarayıcıda aç';

  @override
  String get emojiMenuCopyId => 'Emoji kimliğini kopyala';

  @override
  String get stickerMenuCopyId => 'Çıkartma kimliğini kopyala';

  @override
  String get stickerMenuCopyUrl => 'Çıkartma URL\'sini kopyala';

  @override
  String get stickerMenuOpenInBrowser => 'Çıkartmayı tarayıcıda aç';

  @override
  String get emojiMenuCloneTo => 'Emojiyi şuraya klonla…';

  @override
  String get stickerMenuCloneTo => 'Çıkartmayı şuraya klonla…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Emoji yuvaları dolu';

  @override
  String get expressionMenuStickerSlotsFull => 'Çıkartma yuvaları dolu';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return ':$sourceName: emojisi $targetName topluluğuna klonlandı';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return '$stickerName çıkartması $targetName topluluğuna klonlandı';
  }

  @override
  String get mediaViewerDownload => 'Medyayı indir';

  @override
  String get mediaViewerRotateClockwise => 'Saat yönünde döndür';

  @override
  String get mediaViewerRotateCounterclockwise => 'Saat yönünün tersine döndür';

  @override
  String get mediaViewerResetPosition => 'Medya konumunu sıfırla';

  @override
  String get keybindActionReplyAdjacent =>
      'Yukarıdaki veya aşağıdaki mesajları yanıtla';

  @override
  String get keybindActionEditAdjacent =>
      'Yukarıdaki veya aşağıdaki mesajlarını düzenle';

  @override
  String get keybindActionToggleEmbeds => 'Gömülü içerikleri göster/gizle';

  @override
  String get chatMediaUrlCopied => 'URL panoya kopyalandı';

  @override
  String get chatMediaMoreActions => 'Diğer medya işlemleri';

  @override
  String get chatMediaReverseImageSearch => 'Ters görsel arama';

  @override
  String get chatMediaCopyAttachmentId => 'Ek kimliğini kopyala';

  @override
  String get chatMessageRemoveReactions => 'Tepkileri kaldır';

  @override
  String get searchProviderDefaultHint => 'Varsayılan';

  @override
  String get searchProviderPickerWebSearchTitle => 'Web arama sağlayıcısı seç';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Ters görsel arama sağlayıcısı seç';

  @override
  String get searchProviderPickerTranslationTitle => 'Çeviri sağlayıcısı seç';

  @override
  String get searchProviderPickerWebSearchLabel => 'Web arama sağlayıcısı';

  @override
  String get searchProviderPickerReverseImageLabel =>
      'Ters görsel arama sağlayıcısı';

  @override
  String get searchProviderPickerTranslationLabel => 'Çeviri sağlayıcısı';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName uygulamasının seçtiğin metni nerede arayacağını seç. Seçimini hatırlayacağız. Bunu daha sonra $settingsPath bölümünden değiştirebilir veya kendi sağlayıcını ekleyebilirsin.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName uygulamasının ters görsel arama için görselleri nereye göndereceğini seç. Seçimini hatırlayacağız. Bunu daha sonra $settingsPath bölümünden değiştirebilir veya kendi sağlayıcını ekleyebilirsin.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName uygulamasının seçtiğin metni çeviri için nereye göndereceğini seç. Seçimini hatırlayacağız. Bunu daha sonra $settingsPath bölümünden değiştirebilir veya kendi sağlayıcını ekleyebilirsin.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Ara';

  @override
  String get chatMessageCopySelection => 'Kopyala';

  @override
  String get chatMessageSearchWeb => 'Web\'de ara';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Görseli kopyala',
      'gif': 'GIF\'i kopyala',
      'gifv': 'GIF\'i kopyala',
      'video': 'Videoyu kopyala',
      'audio': 'Sesi kopyala',
      'file': 'Bağlantıyı kopyala',
      'other': 'Medyayı kopyala',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Görsel bağlantısını kopyala',
      'gif': 'GIF bağlantısını kopyala',
      'gifv': 'GIF bağlantısını kopyala',
      'video': 'Video bağlantısını kopyala',
      'audio': 'Ses bağlantısını kopyala',
      'file': 'Dosya bağlantısını kopyala',
      'other': 'Bağlantıyı kopyala',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Görsel bağlantısını tarayıcıda aç',
      'gif': 'GIF bağlantısını tarayıcıda aç',
      'gifv': 'GIF bağlantısını tarayıcıda aç',
      'video': 'Video bağlantısını tarayıcıda aç',
      'audio': 'Ses bağlantısını tarayıcıda aç',
      'file': 'Dosya bağlantısını tarayıcıda aç',
      'other': 'Bağlantıyı tarayıcıda aç',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Görseli indir',
      'gif': 'GIF\'i indir',
      'gifv': 'GIF\'i indir',
      'video': 'Videoyu indir',
      'audio': 'Sesi indir',
      'file': 'Dosyayı indir',
      'other': 'Medyayı indir',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Tepki vermek için $shortcut tuşuna bas';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Tüm DM\'leri okundu olarak işaretle';

  @override
  String get railMenuShowInlineDmList => 'Satır içi DM listesini göster';

  @override
  String get railMenuCollapseInlineDmList => 'Satır içi DM listesini daralt';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Daraltıldığında okunmamış DM sayısını göster';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Gelen arkadaşlık isteği sayısını göster';

  @override
  String get railMenuMarkAllCommunitiesRead =>
      'Tüm toplulukları okundu olarak işaretle';

  @override
  String get railMenuMuteDms => 'DM\'leri sessize al';

  @override
  String get railMenuUnmuteDms => 'DM\'leri sessizden çıkar';

  @override
  String get railMenuDmNotificationSettings => 'DM bildirim ayarları';

  @override
  String get railMenuDmPrivacySettings => 'DM gizlilik ayarları';

  @override
  String get railMenuIncomingCallsNobody => 'Gelen aramalar: hiç kimse';

  @override
  String get railMenuIncomingCallsFriendsOnly =>
      'Gelen aramalar: yalnızca arkadaşlar';

  @override
  String get railMenuIncomingCallsEveryone => 'Gelen aramalar: herkes';

  @override
  String get railMenuGroupChatAddsNobody => 'Grup sohbetine ekleme: hiç kimse';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Grup sohbetine ekleme: yalnızca arkadaşlar';

  @override
  String get railMenuGroupChatAddsEveryone => 'Grup sohbetine ekleme: herkes';

  @override
  String get railMenuHideHelpButton => 'Yardım merkezi düğmesini gizle';

  @override
  String get channelHeaderShowMembers => 'Üyeleri göster';

  @override
  String get channelHeaderHideMembers => 'Üyeleri gizle';

  @override
  String get channelHeaderMembersUnavailable =>
      'Üye listesi bu ekran genişliğinde kullanılamıyor';

  @override
  String chatInlineEditEscapeHint(String action) {
    return '$action için Esc tuşuna bas';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return '$action için Enter tuşuna bas';
  }

  @override
  String get chatInlineEditCancelAction => 'iptal';

  @override
  String get chatInlineEditSaveAction => 'kaydet';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return '$authorName adlı kişinin mesajına git';
  }

  @override
  String get composerPlusMenuOpen => 'Menüyü aç';

  @override
  String get composerPlusUploadFile => 'Dosya yükle';

  @override
  String get composerPlusUploadAsFile => 'Mesajını dosya olarak yükle';

  @override
  String get composerPlusSendGift => 'Hediye gönder';

  @override
  String get composerPlusSendVoiceMessage => 'Sesli mesaj gönder';

  @override
  String get composerPlusCustomize => 'Özelleştir';

  @override
  String get composerPlusCannotUploadFiles => 'Bu kanalda dosya yükleyemezsin.';

  @override
  String get composerPendingStickerRemove => 'Çıkartmayı kaldır';

  @override
  String uploadDropTitle(String destination) {
    return '$destination konumuna yükle';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Doğrudan $destination konumuna yükle';
  }

  @override
  String get uploadDropDescription =>
      'Yüklemeden önce yorum ekleyebilirsin. Doğrudan yüklemek için Shift tuşunu basılı tut.';

  @override
  String get uploadDropDirectDescription =>
      'Dosyalar önizleme olmadan hemen gönderilir.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Yüklemeden önce yorum ekleyebilirsin. Yavaş moddayken doğrudan yükleme devre dışıdır.';

  @override
  String get uploadDropDirectActive => 'Doğrudan yükleme etkin';

  @override
  String get uploadDropHoldHint => 'Anında yüklemek için basılı tut';

  @override
  String get userMenuViewProfile => 'Profili görüntüle';

  @override
  String get userMenuMention => 'Bahset';

  @override
  String get userMenuMessage => 'Mesaj gönder';

  @override
  String get userMenuStartVoiceCall => 'Sesli arama başlat';

  @override
  String get userMenuAddNote => 'Not ekle';

  @override
  String get userMenuChangeFriendNickname => 'Arkadaş takma adını değiştir';

  @override
  String get userMenuInviteToCommunity => 'Topluluğa davet et';

  @override
  String get userMenuAddFriend => 'Arkadaş ekle';

  @override
  String get userMenuFriendRequestSent => 'Arkadaşlık isteği gönderildi';

  @override
  String get userMenuAcceptFriendRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get userMenuIgnoreFriendRequest => 'Arkadaşlık isteğini yok say';

  @override
  String get userMenuCancelFriendRequest => 'Arkadaşlık isteğini iptal et';

  @override
  String get userMenuRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get userMenuReportMessage => 'Mesajı bildir';

  @override
  String get userMenuReportProfile => 'Profili bildir';

  @override
  String get userMenuBlock => 'Engelle';

  @override
  String get userMenuUnblock => 'Engeli kaldır';

  @override
  String get userMenuRemoveFromThread => 'Alt başlıktan çıkar';

  @override
  String get userMenuDebugUser => 'Kullanıcıda hata ayıkla';

  @override
  String get userMenuDebugMember => 'Üyede hata ayıkla';

  @override
  String get userMenuCopyUserId => 'Kullanıcı kimliğini kopyala';

  @override
  String get confirmShiftSkipTipLabel => 'İpucu:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Bu onayı atlamak için eylemi seçerken $key tuşunu basılı tut.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Rol kimliğini kopyala';

  @override
  String get roleMenuDuplicate => 'Rolü çoğalt';

  @override
  String roleDuplicateName(String name) {
    return '$name kopyası';
  }

  @override
  String get userProfileEditNoteLabel => 'Notu düzenle';

  @override
  String get userProfileLimitedNotice =>
      'Bu kullanıcı profilini sınırladı. Bazı ayrıntılar arkadaşı olmayan kişilerden gizlenir.';

  @override
  String get userProfileVoiceInVoice => 'Sesli sohbette';

  @override
  String get userProfileVoiceStreaming => 'Yayın yapıyor';

  @override
  String get userProfileVoiceJoin => 'Sesli sohbete katıl';

  @override
  String get userProfileVoiceOpen => 'Sesli sohbeti aç';

  @override
  String get userProfileVoiceActivityCall => 'Arama';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ve $count arama daha',
      one: 'Ve 1 arama daha',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Avatar URL\'sini kopyala';

  @override
  String get userProfileOpenAvatar => 'Avatarı tarayıcıda aç';

  @override
  String get userProfileReverseSearchAvatar => 'Avatar için ters görsel arama';

  @override
  String get userProfileCopyBannerUrl => 'Afiş URL\'sini kopyala';

  @override
  String get userProfileOpenBanner => 'Afişi tarayıcıda aç';

  @override
  String get userProfileReverseSearchBanner => 'Afiş için ters görsel arama';

  @override
  String get userProfileTabOverview => 'Genel bakış';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Ortak gruplar ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Ortak alanlar ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '1 üye',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'Henüz önizleme yok';

  @override
  String get userProfileVoiceWatching => 'İzliyorsun';

  @override
  String get userProfileVoiceCannotJoin => 'Bu ses kanalına katılamazsın';

  @override
  String get userProfileNotePlaceholder => 'Not eklemek için tıkla';

  @override
  String get userProfileMutualPlacesTitle => 'Ortak alanlar';

  @override
  String get userProfileMutualGroupsTitle => 'Ortak gruplar';

  @override
  String get keybindCheatsheetSearch => 'Tuş atamalarını ara';

  @override
  String get keybindCheatsheetEmpty => 'Tuş ataması bulunamadı';

  @override
  String get keybindCheatsheetTitle => 'Tuş atamaları';

  @override
  String get keybindSectionAccounts => 'Hesaplar';

  @override
  String get keybindActionSwitchVoiceChannel => 'Ses kanalını değiştir';

  @override
  String get keybindActionToggleDownloads => 'İndirilenler panelini aç/kapat';

  @override
  String get keybindActionOpenAccountSwitcher => 'Hesap değiştiriciyi aç';

  @override
  String get keybindActionSwitchAccountNext => 'Sonraki hesaba geç';

  @override
  String get keybindActionSwitchAccountPrevious => 'Önceki hesaba geç';

  @override
  String get keybindActionSwitchAccountRecent => 'Son hesaba geri dön';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Başka bir hesaptaki en yeni bahsetmeye atla';

  @override
  String get keybindActionSearchOtherAccounts => 'Diğer hesaplarda ara';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return '$slot. hesaba geç';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'Diğer hesaplarında yeni bahsetme yok.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Diğer hesaplar';

  @override
  String get quickSwitcherSearchingAllUsers => 'Tüm kullanıcılar aranıyor';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return '$communityName içindeki kullanıcılar aranıyor';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$host üzerindeki $accountName';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Oturum süresi doldu';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Önceki kanallar';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Okunmamış kanallar';

  @override
  String get quickSwitcherSearchingTextChannels => 'Metin kanalları aranıyor';

  @override
  String get quickSwitcherSearchingVoiceChannels => 'Ses kanalları aranıyor';

  @override
  String get quickSwitcherSearchingCommunities => 'Topluluklar aranıyor';

  @override
  String get quickSwitcherGoToMessage => 'Mesaja git';

  @override
  String get quickSwitcherOpenLink => 'Bağlantıyı aç';

  @override
  String get quickSwitcherSearchingPeople => 'Kişiler aranıyor...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return '$query için otomatik tamamlama önerisi: $label, $position / $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Otomatik tamamlama önerisi: $label, $position / $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position / $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Son kanalların burada görünür';

  @override
  String get quickSwitcherNoOtherAccounts => 'Giriş yapılmış başka hesap yok';

  @override
  String get keybindsMoreOptions => 'Daha fazla tuş ataması seçeneği';

  @override
  String get keybindsCustomOptions => 'Özel tuş ataması seçenekleri';

  @override
  String get keybindsSetCustom => 'Özel tuş ataması ayarla';

  @override
  String keybindsSetCustomFor(String label) {
    return '\"$label\" için özel tuş ataması ayarla';
  }

  @override
  String get keybindsDisableBuiltin =>
      'Yerleşik tuş atamasını devre dışı bırak';

  @override
  String get keybindsReEnableBuiltin =>
      'Yerleşik tuş atamasını yeniden etkinleştir';

  @override
  String get keybindsResetToBuiltin => 'Yerleşik ayarlara sıfırla';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return '\"$label\" eylemini yerleşik ayara sıfırla';
  }

  @override
  String get keybindsAddAnotherCustom => 'Başka bir özel tuş ataması ekle';

  @override
  String get keybindsGlobalKeybind => 'Global tuş ataması';

  @override
  String get keybindsDeleteKeybind => 'Tuş atamasını sil';

  @override
  String get keybindsResetToDefaults => 'Varsayılanlara sıfırla';

  @override
  String get keybindsResetAllTitle => 'Tüm tuş atamaları sıfırlansın mı?';

  @override
  String get keybindsResetAllDescription =>
      'Bu işlem tüm özel tuş atamalarını kaldırır ve tüm yerleşik tuş atamalarını yeniden etkinleştirir. Bu işlem geri alınamaz.';

  @override
  String keybindsConflictsWith(String label) {
    return '$label ile çakışıyor';
  }

  @override
  String get keybindsUnassignedAction => '(atanmamış)';

  @override
  String get keybindsNoCustomYet => 'Henüz özel tuş ataması yok.';

  @override
  String get keybindsNoCustomMatch =>
      'Bu aramayla eşleşen özel tuş ataması yok.';

  @override
  String get keybindsNoDefaultsMatch => 'Bu aramayla eşleşen tuş ataması yok.';

  @override
  String get keybindsChipOverridden => 'Geçersiz kılındı';

  @override
  String get keybindsChipDisabled => 'Devre dışı';

  @override
  String get keybindsChipUnassigned => 'Atanmamış';

  @override
  String get keybindsPausedWhileRecording =>
      'Kayıt sırasında tuş atamaları duraklatılır.';

  @override
  String get keybindRecorderClear => 'Tuş atamasını temizle';

  @override
  String get keybindsChooseActionHint => 'Bir eylem seç.';

  @override
  String get accountSwitcherSlotHint =>
      'Doğrudan geçiş yapmak için 1 ile 9 arasında bir tuşa bas.';

  @override
  String get accountSwitcherOpenHint => 'Bunu istediğin zaman şu kısayolla aç:';

  @override
  String get accountSwitcherManageHint =>
      'Yönetmek için bir hesap seç veya sıralarını değiştirmek için hesapları sürükle.';

  @override
  String get accountSwitcherDone => 'Tamam';

  @override
  String get accountSwitcherCurrentAccount => 'Mevcut hesap';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return '$slot tuşuna bas';
  }

  @override
  String get accountSwitcherMoveLeft => 'Sola taşı';

  @override
  String get accountSwitcherMoveRight => 'Sağa taşı';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return '$displayName, $count hesap arasında $position. konuma taşındı';
  }

  @override
  String get accountSwitcherSearch => 'Hesapları ara';

  @override
  String accountSwitcherNoMatches(String query) {
    return '\"$query\" ile eşleşen hesap yok.';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Bas-konuş açık. Konuşmak için $pushToTalkHint tuşunu basılı tut.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Bas-konuş açık. Konuşmak için bas-konuş tuşunu basılı tut.';

  @override
  String get voiceMutedByModerators => 'Moderatörler tarafından susturuldun';

  @override
  String get voiceDeafenedByModerators =>
      'Moderatörler tarafından sağırlaştırıldın';

  @override
  String get voiceNoSpeakPermission => 'Bu kanalda konuşamazsın';

  @override
  String get voiceMenuInputProfile => 'Giriş profili';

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
  String get voiceMenuInputLevel => 'Giriş seviyesi';

  @override
  String get voiceMenuVideoSettings => 'Video ayarları';

  @override
  String get voiceMenuPreviewCamera => 'Kamerayı önizle';

  @override
  String get voiceMenuShowMyScreenShare => 'Ekran paylaşımımı göster';

  @override
  String get voiceMenuVoiceRegionFailed => 'Ses bölgesi değiştirilemedi.';

  @override
  String get voiceMenuMoveTo => 'Şuraya taşı…';

  @override
  String get voiceMenuSwitchTo => 'Şuraya geç…';

  @override
  String get voiceMenuMuteEntranceSound => 'Giriş sesini kapat';

  @override
  String get voiceMenuEntranceSoundVolume => 'Giriş sesi düzeyi';

  @override
  String get voiceMenuDisableVideoLocally =>
      'Videoyu yerel olarak devre dışı bırak';

  @override
  String get voiceMenuShowNonVideoParticipants =>
      'Videosu olmayan katılımcıları göster';

  @override
  String voiceMenuDevices(int count) {
    return 'Cihazlar ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'Bu cihaz';

  @override
  String get voiceMenuDesktopDevice => 'Masaüstü';

  @override
  String get voiceMenuMobileDevice => 'Mobil';

  @override
  String get voiceMenuMuteDevice => 'Bu cihazın mikrofonunu kapat';

  @override
  String get voiceMenuDeafenDevice => 'Cihazı sağırlaştır';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Cihazın kamerasını kapat';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Cihazın yayınını kapat';

  @override
  String get voiceMenuDisconnectDevice => 'Cihazın bağlantısını kes';

  @override
  String get voiceMenuCopyDeviceId => 'Cihaz kimliğini kopyala';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diğer $count cihazı genişlet',
      one: 'Diğer 1 cihazı genişlet',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Cihazları daralt';

  @override
  String get voiceStreamDoubleClickTip =>
      'Birinin yayınını izlemek için çift tıkla.';

  @override
  String get voicePipResize =>
      'Resim içinde resim penceresini yeniden boyutlandır';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Ekran paylaşımı resim içinde resim açılır pencerelerini devre dışı bırak';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Ekran paylaşımı resim içinde resim açılır pencereleri devre dışı bırakılsın mı?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'Bu işlem, ekran paylaşımı resim içinde resim açılır pencerelerinin otomatik açılmasını durdurur. Bunları $settingsPath üzerinden yeniden açabilirsin.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm =>
      'Açılır pencereleri devre dışı bırak';

  @override
  String get voiceScreenShareShareAudio => 'Sesi paylaş';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Ekran paylaşımı önizlemeleri etkin.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Ekran paylaşımı önizlemeleri devre dışı.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Devre dışı bırak';

  @override
  String get voiceScreenSharePreviewsEnable => 'Etkinleştir';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'Ekran paylaşımı önizlemeleri hakkında bilgi edin';

  @override
  String get voiceScreenSharePreviewsTitle => 'Ekran paylaşımı önizlemeleri';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Ekran paylaşımları için önizleme kareleri yükle.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, ekran paylaşımından ara sıra JPEG kareleri yükler. Böylece bu ses kanalına bağlanma izni olan kişiler izlemeye başlamadan önce küçük resmi görebilir.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, ekran paylaşımından ara sıra JPEG kareleri yükler. Böylece bu grup DM\'sindeki diğer kişiler izlemeye başlamadan önce küçük resmi görebilir.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, ekran paylaşımından ara sıra JPEG kareleri yükler. Böylece bu DM\'deki diğer kişi izlemeye başlamadan önce küçük resmi görebilir.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Kişilerin bağlanmak için hâlâ izne ihtiyacı vardır ancak yayınını aktif olarak izlemeleri gerekmez.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Bu grup DM\'sindeki kişilerin küçük resmi görebilmesi için yayınını aktif olarak izlemesi gerekmez.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Küçük resimler için ekran paylaşımı karelerinin yüklenmesini istemiyorsan önizlemeleri devre dışı bırak.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Önizlemeleri devre dışı bırakmak, gelecekteki önizleme yüklemelerini durdurur. Mevcut önizleme görselleri, yayın sona erene veya önizleme yenilenene kadar görünür kalabilir.';

  @override
  String get stageAudienceHeading => 'Dinleyiciler';

  @override
  String get stageNotStarted => 'Bu sahne henüz başlamadı';

  @override
  String get stageEnded => 'Bu sahne sona erdi';

  @override
  String get stageJoin => 'Sahneye katıl';

  @override
  String get stageStart => 'Yayına geç';

  @override
  String get stageEnd => 'Sahneyi sonlandır';

  @override
  String get stageEndConfirmTitle => 'Sahne sonlandırılsın mı?';

  @override
  String get stageEndConfirmBody => 'Sahnedeki herkesin bağlantısı kesilir.';

  @override
  String get stageEditTopic => 'Konuyu değiştir';

  @override
  String get stageTopicLabel => 'Sahne konusu';

  @override
  String get stageTopicPlaceholder =>
      'Bir sonraki güncelleme hakkında bana her şeyi sor';

  @override
  String get stageTopicRequired => 'Konu boş olamaz.';

  @override
  String stageTopicTooLong(int max) {
    return 'Konuyu en fazla $max karakterle sınırla.';
  }

  @override
  String get stageNotifyEveryone => 'Bu topluluktaki herkesten bahset';

  @override
  String get stageNotifyEveryoneDescription =>
      'Yayına geçtiğinde bildirim alırlar.';

  @override
  String get stageSaveTopic => 'Kaydet';

  @override
  String get stageRequestToSpeak => 'El kaldır';

  @override
  String get stageCancelRequest => 'Eli indir';

  @override
  String get stageMoveToAudience => 'Dinleyicilere taşı';

  @override
  String get stageInviteToSpeak => 'Sahneye davet et';

  @override
  String get stageCancelInvite => 'Daveti iptal et';

  @override
  String get stageDismissRequest => 'Yok say';

  @override
  String get stageInvitedStatus => 'Konuşmaya davet edildi';

  @override
  String get stageSpeakersFull => 'Sahne dolu.';

  @override
  String get stageRequestQueueFull =>
      'Şu anda çok fazla kişi konuşma isteği gönderiyor.';

  @override
  String get stageNotLive => 'Bu sahne yayında değil.';

  @override
  String get stageUnavailable =>
      'Bu toplulukta şu anda sahneler kullanılamıyor.';

  @override
  String get stageNotInStage => 'Bu üye artık sahnede değil.';

  @override
  String get stageRequestClock =>
      'Cihazının saati çok ileri ayarlanmış. Tarih ve saatini kontrol et, ardından tekrar el kaldır.';

  @override
  String get stageJoinFull => 'Bu sahne şu anda dolu. Birazdan tekrar dene.';

  @override
  String get stageJoinClientUnsupported =>
      'Bu bağlantıdan henüz bu sahneye katılınamıyor. Fluxer\'ı yeniden başlat ve tekrar dene.';

  @override
  String get channelTypeStage => 'Sahne';

  @override
  String get stageChannelLabel => 'Sahne kanalı';

  @override
  String get createChannelTypeStageDescription =>
      'Büyük bir dinleyici kitlesi için konuşmalar ve etkinlikler düzenle';

  @override
  String get channelA11yStageKind => 'sahne kanalı';

  @override
  String get channelA11yStageLive => 'yayında';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'Yeni sahne kanalı $channel kanalındaki izinleri, katılımcı sınırını ve bit hızını yeniden kullanacaktır.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username, $topic sahnesini başlattı.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username sahneyi başlattı.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username sahneyi sonlandırdı.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username, $topic sahnesini sonlandırdı.';
  }

  @override
  String get systemStageEndedAutomatically => 'Sahne sona erdi.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return '$topic sahnesi sona erdi.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username artık sahnede.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username el kaldırdı.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username, sahne konusunu $topic olarak değiştirdi.';
  }

  @override
  String get permissionRequestToSpeak => 'Konuşma isteği gönder';

  @override
  String get permissionRequestToSpeakDescription =>
      'Sahne kanallarında konuşma isteği gönder. Kimin konuşmacı olacağına sahne moderatörleri karar verir.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Bu sahnede konuşma isteği gönder. Kimin konuşmacı olacağına sahne moderatörleri karar verir.';

  @override
  String get permissionModerateStage => 'Sahneyi yönet';

  @override
  String get permissionModerateStageDescription =>
      'Üyelerin konuşmacıları sahneye davet etmesine, konuşmacıları yeniden dinleyicilere almasına, konuyu değiştirmesine ve sahne kanallarında sahneyi başlatıp sonlandırmasına izin verir. Kanalları düzenlemesine veya silmesine izin vermez.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Üyelerin konuşmacıları bu sahneye davet etmesine, konuşmacıları yeniden dinleyicilere almasına, konuyu değiştirmesine ve bu sahneyi başlatıp sonlandırmasına izin verir. Kanalı düzenlemesine veya silmesine izin vermez.';

  @override
  String get permissionCategoryStage => 'Sahne';

  @override
  String get auditLogActionStageInstanceCreate => 'Sahne başlatıldı';

  @override
  String get auditLogActionStageInstanceUpdate => 'Sahne güncellendi';

  @override
  String get auditLogActionStageInstanceDelete => 'Sahne sona erdi';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor, $channel kanalında sahneyi başlattı.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor, $channel kanalındaki sahneyi güncelledi.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor, $channel kanalındaki sahneyi sonlandırdı.';
  }

  @override
  String get stageJoinAsSpeaker => 'Konuşmacı olarak katıl';

  @override
  String get stageJoinAsAudience => 'Dinleyici olarak katıl';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dinleyici',
      one: '$countString dinleyici',
      zero: 'Henüz kimse dinlemiyor',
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
      other: '$countString kişi sahnede',
      one: '$countString kişi sahnede',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'Sahnede';

  @override
  String get stageNobodySpeaking => 'Sahnede kimse yok.';

  @override
  String get stageNobodyListening => 'Henüz dinleyen yok';

  @override
  String get stageWaitingToStart => 'Sahnenin başlaması bekleniyor.';

  @override
  String get stageEndedEmpty => 'Bu sahne sona erdi.';

  @override
  String stageOneSpeaking(String name) {
    return '$name konuşuyor';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first ve $second konuşuyor';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi daha',
      one: '$countString kişi daha',
    );
    return '$first, $second ve $_temp0 konuşuyor';
  }

  @override
  String get stageSpeakOnStage => 'Sahneye çık';

  @override
  String get stageAcceptInvite => 'Sahneye çık';

  @override
  String get stageDeclineInvite => 'Dinlemeye devam et';

  @override
  String get stageMute => 'Sahnenin sesini kapat';

  @override
  String get stageUnmute => 'Sahnenin sesini aç';

  @override
  String get stageMoreOptions => 'Daha fazla sahne seçeneği';

  @override
  String get stageRoleListening => 'Dinliyorsun';

  @override
  String get stageRoleHandRaised => 'El kaldırdın';

  @override
  String get stageRoleSpeaker => 'Konuşmacısın';

  @override
  String get stageRequestsToSpeak => 'El kaldıranlar';

  @override
  String get stageNoRequests => 'Henüz istek yok';

  @override
  String get stageNoRequestsDescription =>
      'Bir dinleyici el kaldırdığında burada görünür.';

  @override
  String get stageAllowRequests => 'Herkesin el kaldırmasına izin ver';

  @override
  String get stageShowRequests => 'İstekleri göster';

  @override
  String get stageHideRequests => 'İstekleri gizle';

  @override
  String get stageInviteSent => 'Davet gönderildi';

  @override
  String get stageRaiseHandDisabled => 'El kaldırma kapalı';

  @override
  String get stageLeaveTheStage => 'Sahneden ayrıl';

  @override
  String get stageEndForEveryone => 'Sahneyi herkes için sonlandır';

  @override
  String get stageEndConfirmStayBody =>
      'Sahnedeki herkes yeniden dinleyici olur ve kimsenin bağlantısı kesilmez.';

  @override
  String get stageEndTooTitle => 'Sahneyi de sonlandırmak istiyor musun?';

  @override
  String get stageEndTooBody => 'Sahnedeki son moderatör sensin.';

  @override
  String get stageJustDisconnect => 'Hayır, sadece bağlantıyı kes';

  @override
  String get stageDisconnectAndEnd => 'Bağlantıyı kes ve sonlandır';

  @override
  String get stageInvitedNotice => 'Bir moderatör seni sahneye davet ediyor';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, sahneye davet edildi';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, el kaldırdı';
  }

  @override
  String get stageModeratorsOnlyLine =>
      'Bunu yalnızca sahne moderatörleri görebilir.';

  @override
  String get stageDismissMessage => 'Mesajı gizle';

  @override
  String stageCollapseSection(String section) {
    return '$section bölümünü daralt';
  }

  @override
  String stageExpandSection(String section) {
    return '$section bölümünü genişlet';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'Bir moderatör seni $channel kanalında $topic hakkında konuşmak için sahneye davet ediyor.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'Bir moderatör seni $channel kanalında sahneye davet ediyor.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Bir moderatör seni yeniden dinleyicilere aldı.';

  @override
  String get stageStartDescription => 'Yayına geçince herkes dinleyebilir.';

  @override
  String get stageJoinWithoutStarting => 'Önce mikrofon testi';

  @override
  String get stageJoinWithoutStartingDescription => 'Yayına geçmeden katıl.';

  @override
  String get stageJoinAndWait => 'Şimdi katılıp bekleyebilirsin.';

  @override
  String get stageResizeChat => 'Resize chat';

  @override
  String get stageChat => 'Sohbet';

  @override
  String get stageFullScreen => 'Tam ekran';

  @override
  String get stageExitFullScreen => 'Tam ekrandan çık';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, sahnede';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, sahnede, mikrofonu kapalı';
  }

  @override
  String get stageModerator => 'Sahne moderatörü';

  @override
  String get stageLiveNow => 'Bu sahne yayında';

  @override
  String get stageListenIn => 'Dinle';

  @override
  String get stageLiveCardDismiss => 'Bu sahneyi gizle';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi daha',
      one: '$countString kişi daha',
    );
    return '$name ve $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name sahnede.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi sahnede.',
      one: '$countString kişi sahnede.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Davet et';

  @override
  String get stageInAStage => 'Bir sahnede';

  @override
  String get stageOpen => 'Sahneyi aç';

  @override
  String get stageCantJoin => 'Bu sahneye katılamazsın';

  @override
  String get stageJoinConfirmBody =>
      'Bu sahneye dinleyici olarak katılmak istiyor musun?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu sahnede zaten $countString diğer cihazda bulunuyorsun. Ne yapmak istersin?',
      one:
          'Bu sahnede zaten $countString diğer cihazda bulunuyorsun. Ne yapmak istersin?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Bu sahnede izin verilen $limit bağlantının hepsini zaten kullanıyorsun. Bu cihaza geç veya iptal et.',
      one:
          'Bu sahnede zaten başka bir cihazda bulunuyorsun. Bu cihaza geç veya iptal et.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'kaydediliyor';

  @override
  String a11yMoreOptionsFor(String name) {
    return '$name için daha fazla seçenek';
  }

  @override
  String get a11yMoreOptions => 'Diğer seçenekler';

  @override
  String get a11yOpensMenu => 'Bir menü açar';

  @override
  String get channelA11yTextKind => 'metin kanalı';

  @override
  String get channelA11yVoiceKind => 'ses kanalı';

  @override
  String get channelA11yAnnouncementKind => 'duyuru kanalı';

  @override
  String get channelA11yForumKind => 'forum';

  @override
  String get channelA11yMediaKind => 'medya kanalı';

  @override
  String get channelA11yLinkKind => 'bağlantı';

  @override
  String get channelA11yThreadKind => 'alt başlık';

  @override
  String get channelA11yPrivateThreadKind => 'özel alt başlık';

  @override
  String get channelA11yAgeRestricted => 'yaş kısıtlamalı';

  @override
  String get channelA11yPrivate => 'özel';

  @override
  String get channelA11yCannotConnect => 'bağlanamazsın';

  @override
  String get channelA11yEncrypted => 'uçtan uca şifreli';

  @override
  String get channelA11yTyping => 'biri yazıyor';

  @override
  String get channelA11yConnected => 'bağlısın';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sesli sohbette $countString kişi',
      one: 'sesli sohbette 1 kişi',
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

    return 'sesli sohbette $limitString kişiden $countString kişi';
  }

  @override
  String get a11yPopup => 'Açılır pencere';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sahnede $countString kişi',
      one: 'sahnede 1 kişi',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'kamera açık';

  @override
  String get messageA11yEdited => 'düzenlendi';

  @override
  String get messageA11yPinned => 'sabitlenmiş';

  @override
  String get messageA11ySilent => 'sessiz';

  @override
  String messageA11yReactions(String list) {
    return 'tepkiler: $list';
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
    return 'Bağlantıyı aç: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return '$name kişisinin profilini görüntüle';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mesaj daha yüklendi',
      one: '1 mesaj daha yüklendi',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return '$date tarihli mesajlar';
  }

  @override
  String get settingsA11yColorHue => 'Renk tonu';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString derece';
  }

  @override
  String get settingsA11yColorArea => 'Doygunluk ve parlaklık';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Doygunluk %$saturationString, parlaklık %$brightnessString';
  }

  @override
  String get settingsA11yColorBrighter => 'Parlaklığı artır';

  @override
  String get settingsA11yColorDarker => 'Parlaklığı azalt';

  @override
  String get pickerA11ySkinToneDefault => 'Varsayılan cilt tonu';

  @override
  String get pickerA11ySkinToneLight => 'Açık ten rengi';

  @override
  String get pickerA11ySkinToneMediumLight => 'Orta-açık ten rengi';

  @override
  String get pickerA11ySkinToneMedium => 'Orta ten rengi';

  @override
  String get pickerA11ySkinToneMediumDark => 'Orta-koyu ten rengi';

  @override
  String get pickerA11ySkinToneDark => 'Koyu ten rengi';

  @override
  String get pickerA11ySkinTone => 'Ten rengi';

  @override
  String get pickerA11yEmojiPicker => 'Emoji seçici';

  @override
  String pickerA11yReactWith(String emoji) {
    return '$emoji ile tepki ver';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return '$name çıkartmasını kaldır';
  }

  @override
  String get pickerA11yExpand => 'Genişlet';

  @override
  String get pickerA11yCollapse => 'Daralt';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, favorilerde';
  }

  @override
  String pickerA11yGalleryPhoto(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Fotoğraf, $totalString içinden $positionString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Video, $totalString içinden $positionString';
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

    return 'Video, $duration, $totalString içinden $positionString';
  }

  @override
  String get navA11yCommunityOptionsHint => 'Topluluk seçeneklerini açar';

  @override
  String composerA11yUploading(String filename) {
    return '$filename yükleniyor';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return '$filename yüklendi';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Yükleme başarısız: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return '$name kişisine yanıt veriliyor';
  }

  @override
  String get composerA11yEditingMessage => 'Mesaj düzenleniyor';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString öneri',
      one: '1 öneri',
      zero: 'Öneri yok',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Sesli mesaj kaydet';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Eller serbest kaydı başlatır';

  @override
  String get voiceA11yAnnounceConnecting => 'Sesli sohbete bağlanılıyor';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Bağlantı zayıf';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Bağlantı iyileşti';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name kamerasını açtı';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name kamerasını kapattı';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name ekran paylaşmaya başladı';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name ekran paylaşmayı durdurdu';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Sağırlaştırıldı';

  @override
  String get voiceA11yAnnounceUndeafened => 'Sağırlaştırma kaldırıldı';

  @override
  String get stageA11yNowSpeaker => 'Artık konuşmacısın';

  @override
  String get stageA11yNowAudience => 'Artık dinleyiciler arasındasın';

  @override
  String get stageA11yHandLowered => 'El indirildi';

  @override
  String get stageA11yRequestDeclined => 'Konuşma isteğin reddedildi';

  @override
  String get stageA11yInviteDeclined => 'Davet reddedildi';

  @override
  String get stageA11yInviteWithdrawn => 'Konuşma davetin geri çekildi';

  @override
  String stageA11yLive(String topic) {
    return 'Sahne yayında: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Sahne konusu $topic olarak değiştirildi';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name el kaldırdı';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi el kaldırdı',
      one: '$countString kişi el kaldırdı',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return '$name adlı kişiye davet gönderildi';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name dinleyicilerin arasına alındı';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return '$name adlı kişiyi konuşmaya davet et';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return '$name adlı kişiyi dinleyicilerin arasına al';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return '$name adlı kişinin davetini iptal et';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return '$name adlı kişinin isteğini reddet';
  }

  @override
  String get stageA11yYou => 'sen';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, yayında';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, yayındaki sahne';
  }

  @override
  String get stageA11yLoadingListeners => 'Dinleyiciler yükleniyor';

  @override
  String get stageA11yDismissInvite => 'Daveti kapat';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'Bu sahne yayında, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'Sahne yayında';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Yukarı taşı';

  @override
  String get settingsA11yMoveDown => 'Aşağı taşı';

  @override
  String get messageA11yReadSpoilers => 'Spoiler\'ları oku';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bekleyen arkadaşlık isteği',
      one: '1 bekleyen arkadaşlık isteği',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'sabitlenmiş';

  @override
  String get navA11yBotTag => 'bot';

  @override
  String get navA11yKindUser => 'kullanıcı';

  @override
  String get navA11yKindGroupDm => 'grup mesajı';

  @override
  String get navA11yKindCommunity => 'topluluk';

  @override
  String get navA11yKindAccount => 'hesap';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sonuç',
      one: '1 sonuç',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Kilitli';

  @override
  String get settingsA11yShowPresets => 'Ön ayarları göster';

  @override
  String get settingsA11yLevelSilent => 'Sessiz';

  @override
  String get settingsA11yLevelLow => 'Düşük';

  @override
  String get settingsA11yLevelMedium => 'Orta';

  @override
  String get settingsA11yLevelHigh => 'Yüksek';

  @override
  String get voiceA11yConnectionGood => 'iyi';

  @override
  String get voiceA11yConnectionFair => 'orta';

  @override
  String get voiceA11yConnectionPoor => 'zayıf';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Bağlantı: $quality, $latencyString ms';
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

    return 'Sayfa $pageString / $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked => 'Şu anda bu sahnede kullanılamıyor';

  @override
  String get voiceControlVideoNoPermission => 'Bu kanalda kameranı açamazsın';

  @override
  String get voiceControlScreenShareNoPermission =>
      'Bu kanalda ekranını paylaşamazsın';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return '$action için tuş ataması kaydet';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return '$action için tuş atamasını temizle';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Tuş ataması etkin';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return '$action tuş ataması etkin';
  }

  @override
  String get settingsA11yExpressionName => 'Ad';

  @override
  String settingsA11yRename(String name) {
    return '$name öğesini yeniden adlandır';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Sol üste taşı';

  @override
  String get voiceA11yPipMoveTopRight => 'Sağ üste taşı';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Sol alta taşı';

  @override
  String get voiceA11yPipMoveBottomRight => 'Sağ alta taşı';

  @override
  String voiceA11yScreenOf(String name) {
    return '$name kişisinin ekranı';
  }

  @override
  String settingsA11yPercent(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '%$valueString';
  }

  @override
  String settingsA11ySoundVolume(String sound) {
    return '$sound ses düzeyi';
  }

  @override
  String get voiceA11yYou => 'sen';

  @override
  String get voiceA11yCameraOn => 'kamera açık';

  @override
  String get voiceA11ySharingScreen => 'ekran paylaşıyor';

  @override
  String get voiceA11yFocused => 'odakta';

  @override
  String get voiceA11yMuteStream => 'Yayının sesini kapat';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return '$name kişisinin yayınının sesini kapat';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Koyu gri';

  @override
  String get settingsWallpaperPresetNavy => 'Lacivert';

  @override
  String get settingsWallpaperPresetForest => 'Orman yeşili';

  @override
  String get settingsWallpaperPresetBurgundy => 'Bordo';

  @override
  String get settingsWallpaperPresetPlum => 'Mürdüm';

  @override
  String get settingsWallpaperPresetTeal => 'Turkuaz';

  @override
  String get settingsWallpaperPresetCharcoal => 'Kömür grisi';

  @override
  String get settingsWallpaperPresetIndigo => 'İndigo';

  @override
  String get settingsWallpaperPresetDusk => 'Alacakaranlık';

  @override
  String get settingsWallpaperPresetOcean => 'Okyanus';

  @override
  String get settingsWallpaperPresetEmber => 'Kor';

  @override
  String get settingsWallpaperPresetAurora => 'Kutup ışıkları';

  @override
  String get settingsWallpaperPresetMidnight => 'Gece yarısı';

  @override
  String get settingsWallpaperPresetGrape => 'Üzüm';

  @override
  String get navA11yMoveUp => 'Yukarı taşı';

  @override
  String get navA11yMoveDown => 'Aşağı taşı';

  @override
  String get navA11yAddToFolder => 'Klasöre ekle…';

  @override
  String get navA11yChooseFolder => 'Bir klasör seç';

  @override
  String get navA11yRemoveFromFolder => 'Klasörden çıkar';

  @override
  String get navA11yFolder => 'klasör';

  @override
  String get navA11yFolderContainsCurrent => 'mevcut topluluğu içeriyor';

  @override
  String get navA11yInvitesPaused => 'davetler duraklatıldı';

  @override
  String get navA11yGuildVoiceActive => 'sesli sohbette birileri var';

  @override
  String get navA11yGuildStreaming => 'biri yayın yapıyor';

  @override
  String get navA11yGuildVideoActive => 'video açık';

  @override
  String get navA11yGuildStageLive => 'sahne yayında';

  @override
  String get navA11yUnreadMentions => 'bahsetmeler';

  @override
  String get navA11yJumpToUnreadAbove => 'Yukarıdaki okunmamış öğeye atlar';

  @override
  String get navA11yJumpToUnreadBelow => 'Aşağıdaki okunmamış öğeye atlar';

  @override
  String get navA11yShowChat => 'Sohbeti göster';

  @override
  String get navA11yWindowMinimize => 'Küçült';

  @override
  String get navA11yWindowMaximize => 'Ekranı kapla';

  @override
  String get navA11yWindowRestore => 'Önceki boyut';

  @override
  String get navA11yFilterActive => 'filtrelendi';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Sayfa $pageString';
  }

  @override
  String get navA11yMorePages => 'Daha fazla sayfa';

  @override
  String get navA11yViewFullProfile => 'Tam profili açar';

  @override
  String get navA11yProfileBanner => 'Profil afişi';

  @override
  String get navA11ySignInPage => 'Giriş sayfası';

  @override
  String get navA11yAllPermissions => 'Tüm izinler';

  @override
  String get uiA11yEightCharacterCodeHint => '8 karakterli kod';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saat',
      one: '1 saat',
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
      other: '$countString dakika',
      one: '1 dakika',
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
      other: '$countString saniye',
      one: '1 saniye',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Oynatma konumu';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Videoyu oynat: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, $totalString görselden $positionString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, $totalString videodan $positionString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tepki',
      one: '1 tepki',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Tepki verenleri göster';

  @override
  String get chatA11ySpoilerRevealed => 'Spoiler gösterildi';

  @override
  String get chatA11ySpoilerHidden => 'Spoiler, gizli';

  @override
  String get mediaA11yEmbedImage => 'Görsel';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Görsel: $title';
  }

  @override
  String get uiA11yShowDetails => 'Ayrıntıları göster';

  @override
  String uiA11yEmojiNamed(String name) {
    return '$name emojisi';
  }

  @override
  String get uiA11yRecoveryKeyHint => '4\'erli 8 grup halinde 32 karakter';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tepki',
      one: '1 tepki',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'Tepki verdin';

  @override
  String get forumA11yRemoveReaction => 'Varsayılan tepkiyi kaldır';

  @override
  String get uiColorHexHelper => 'Bir hex rengi yaz veya seçiciyi kullan.';

  @override
  String get uiColorInvalid =>
      'Geçersiz renk. #FF5733 gibi bir hex değeri dene.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Ses kapalı, %$valueString';
  }

  @override
  String get voiceA11yPages => 'Sayfalar';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '$widthString piksel genişliğinde';
  }

  @override
  String get navA11yConnectionVerified => 'doğrulanmış';

  @override
  String get navA11yConnectionUnverified => 'doğrulanmamış';

  @override
  String get stageDeclineInviteToSpeak => 'Konuşma davetini reddet';

  @override
  String stageJoinChannelLabel(String channel) {
    return '$channel kanalına katıl';
  }

  @override
  String get stageStartTitle => 'Yayına geçmeye hazır mısın?';

  @override
  String get stageStartSubtitle =>
      'Kişiler konuyu kanal listesinde ve sahnede görür.';

  @override
  String stageInvitedDialogBody(String channel) {
    return '$channel kanalındaki herkes seni duyabilecek.';
  }

  @override
  String get stageMusicTurnOff => 'Müziği kapat';

  @override
  String get stageMusicTurnOn => 'Müziği aç';

  @override
  String get stageMusicLive => 'Sahne yayındayken müzik kapalı';

  @override
  String get stageMusicDeafened => 'Sağırlaştırılmışken müzik kapalı';

  @override
  String get stageMusicMicOn => 'Mikrofonun açıkken müzik kapalı';

  @override
  String get stageMusicStreamer => 'Yayıncı modunda müzik kapalı';

  @override
  String get stageMusicMenu => 'Arka plan müziği';

  @override
  String get stageShowMyOwnCamera => 'Kendi kameramı göster';

  @override
  String get stageNobodyOnStageLine => 'Sahnede kimse yok';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first ve $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Sahneyi aç';

  @override
  String get stageLiveCardViewing => 'Bu sahneyi görüntülüyorsun';

  @override
  String get stageLiveCardListening => 'Dinliyorsun';

  @override
  String get stageLiveCardOnStage => 'Sahnedesin';

  @override
  String get stageLiveCardShowAgain => 'Yeniden göster';

  @override
  String stageLiveCardEndedAt(String time) {
    return '$time saatinde sona erdi';
  }

  @override
  String get stageLiveCardHidden => 'Listeden gizlendi';

  @override
  String get stageLiveCardNoTopic => 'Henüz konu yok';

  @override
  String get stageLiveCardJoining => 'Katılınıyor…';

  @override
  String get stageWelcomeTitle => 'Dinleyici olarak katıldın';

  @override
  String get stageWelcomeBody =>
      'Şimdilik dinlemek için buradasın. Bir şey söylemek istersen elini kaldır, bir moderatör seni sahneye alabilir.';

  @override
  String get stageWelcomeConfirm => 'Dinlemeye başla';

  @override
  String get stageInStageStatus => 'Sahnedesin';

  @override
  String get stagePanelVideo => 'Video';

  @override
  String get stagePanelScreen => 'Ekran';

  @override
  String get stageCameraSpeakersOnly =>
      'Yalnızca sahnedekiler kamerayı açabilir';

  @override
  String get stageScreenSpeakersOnly =>
      'Yalnızca sahnedekiler ekran paylaşabilir';

  @override
  String get stageWaitingTitle => 'Sahnenin başlaması bekleniyor';

  @override
  String get stageWaitingModerator => 'Hazır olduğunda yayına geç.';

  @override
  String get stageWaitingListener => 'Bir moderatör birazdan başlatacak.';

  @override
  String stageWaitingOne(String name) {
    return '$name bekliyor';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first ve $second bekliyor';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi daha',
      one: '$countString kişi daha',
    );
    return '$name ve $_temp0 bekliyor';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel =>
      'Arama kontrollerini her zaman göster';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Boşta bekliyorken gizlemek yerine arama kontrollerini ve kart düğmelerini aramalar sırasında ekranda tut.';

  @override
  String get navA11yTyping => 'yazıyor';

  @override
  String get composerPlusCreatePoll => 'Anket oluştur';

  @override
  String get pollCreateTitle => 'Anket oluştur';

  @override
  String get pollCreatePost => 'Paylaş';

  @override
  String get pollCreateQuestionLabel => 'Soru';

  @override
  String get pollCreateQuestionHint => 'Ne sormak istiyorsun?';

  @override
  String get pollCreateQuestionRequired => 'Bir soru gir.';

  @override
  String get pollCreateAnswersLabel => 'Cevaplar';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Cevap $numberString';
  }

  @override
  String get pollCreateAnswerRequired => 'En az bir cevap ekle.';

  @override
  String get pollCreateAddAnswer => 'Cevap ekle';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$numberString. cevabı kaldır';
  }

  @override
  String get pollCreateAddEmoji => 'Emoji ekle';

  @override
  String get pollCreateAddEmojiToQuestion => 'Soruya emoji ekle';

  @override
  String get pollCreateChangeEmoji => 'Emojiyi değiştir';

  @override
  String get pollCreateRemoveEmoji => 'Emojiyi kaldır';

  @override
  String get pollCreateDurationLabel => 'Süre';

  @override
  String get pollCreateAllowMultiple => 'Birden fazla cevaba izin ver';

  @override
  String get pollCreateVotesLabel => 'Oylar';

  @override
  String get pollCreateVotesPublic => 'Herkese açık';

  @override
  String get pollCreateVotesAnonymous => 'Anonim';

  @override
  String get pollCreateMoreOptions => 'Diğer seçenekler';

  @override
  String get pollCreateShowResultsLabel => 'Sonuçları göster';

  @override
  String get pollCreateResultsAlways => 'Her zaman';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Anket açıkken herkes oy sayılarını görür.';

  @override
  String get pollCreateResultsAfterVoting => 'Oy verdikten sonra';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'Herkes kendi oyunu verdikten sonra oy sayılarını görür.';

  @override
  String get pollCreateResultsAfterEnd => 'Anket bittiğinde';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Oy sayıları anket bitene kadar gizli kalır.';

  @override
  String get pollCreateResultsSummaryAlways => 'Sonuçlar her zaman görünür';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Sonuçlar oy verdikten sonra görünür';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Sonuçlar anket bittiğinde görünür';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, birden fazla cevap seçilebilir';
  }

  @override
  String get pollCreateSettingsFixed =>
      'Paylaştıktan sonra bunları değiştiremezsin.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saat',
      one: '$countString saat',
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
      other: '$countString gün',
      one: '$countString gün',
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
      other: '$countString hafta',
      one: '$countString hafta',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Bir cevap seç';

  @override
  String get pollSelectMultipleAnswers => 'Bir veya daha fazla cevap seç';

  @override
  String get pollPrivacyPublic =>
      'Herkese açık anket. Bu kanaldaki herkes nasıl oy verdiğini görebilir.';

  @override
  String get pollPrivacyModerators =>
      'Anonim anket. Moderatörler nasıl oy verdiğini görebilir, diğer üyeler göremez.';

  @override
  String get pollPrivacyAnonymous =>
      'Anonim anket. Başka hiç kimse nasıl oy verdiğini göremez.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Anonim anket. Bu gruptaki diğer kişiler nasıl oy verdiğini göremez.';

  @override
  String get pollPrivacySmallGroup =>
      'Küçük bir grupta oy sayısının değişmesi oyunu ele verebilir.';

  @override
  String get pollResultsAfterVoting => 'Sonuçlar oy verdikten sonra görünür.';

  @override
  String get pollResultsAfterEnd => 'Sonuçlar anket bittiğinde görünür.';

  @override
  String get pollClosed => 'Anket sona erdi';

  @override
  String get pollVote => 'Oy ver';

  @override
  String get pollRemoveVote => 'Oyu geri al';

  @override
  String get pollShowResults => 'Sonuçları göster';

  @override
  String get pollGoBack => 'Geri dön';

  @override
  String pollShowVoters(String answer) {
    return '$answer için oy verenleri göster';
  }

  @override
  String get pollYourVote => 'Verdiğin oy';

  @override
  String get pollWinningAnswer => 'Kazanan cevap';

  @override
  String get pollTiedForMostVotes => 'En çok oyu paylaşan cevap';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oy',
      one: '$countString oy',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'Henüz oy yok';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Bir dakikadan az kaldı';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dakika kaldı',
      one: '$countString dakika kaldı',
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
      other: '$countString saat kaldı',
      one: '$countString saat kaldı',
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
      other: '$countString gün kaldı',
      one: '$countString gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'Anketi şimdi bitir';

  @override
  String get pollEndTitle => 'Anket şimdi bitirilsin mi?';

  @override
  String get pollEndBody => 'Oylama hemen durur ve herkes son sonuçları görür.';

  @override
  String get pollEndConfirm => 'Anketi bitir';

  @override
  String get pollEndFailed => 'Anket bitirilemedi. Tekrar dene.';

  @override
  String get pollVoteTimedOut => 'Zaman aşımındayken anketlerde oy veremezsin.';

  @override
  String get pollVoteEnded => 'Bu anket sona erdi.';

  @override
  String get pollVoteUnknownAnswer => 'Bu cevap bu ankete ait değil.';

  @override
  String get pollVoteSingleAnswer =>
      'Bu ankette yalnızca bir cevap seçilebilir.';

  @override
  String get pollVoteLimitReached => 'Bu cevap anketin oy sınırına ulaştı.';

  @override
  String get pollVoteFailed => 'Oy verilemedi. Tekrar dene.';

  @override
  String get pollVoteAddEmail =>
      'Anketlerde oy vermek için bir e-posta adresi ekle.';

  @override
  String get pollVoteConfirmEmail =>
      'Anketlerde oy vermek için e-posta adresini onayla.';

  @override
  String get pollsUnavailable => 'Anketler hesabın için kullanılamıyor.';

  @override
  String get pollResultTied => 'Sonuç berabere bitti';

  @override
  String get pollResultTiedAnswers => 'Berabere kalan cevaplar';

  @override
  String pollResultTiedPercent(String percent) {
    return 'her biri $percent';
  }

  @override
  String get pollResultNoVotes => 'Hiç oy verilmedi';

  @override
  String get pollResultViewPoll => 'Anketi görüntüle';

  @override
  String systemPollClosed(String username, String question) {
    return '$username adlı kişinin $question anketi sona erdi.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Anket: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Anket sona erdi: $question';
  }

  @override
  String get permissionCreatePolls => 'Anket oluştur';

  @override
  String get permissionCreatePollsDescription =>
      'Üyelerin oy verebileceği anketler paylaş.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Bu kanalda anket paylaş.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'Anonim anketlerdeki oyları gör';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      '“Moderatörler anonim oyları görebilir” ayarının açık olduğu kanallarda, anonim anketlerde hangi cevaba kimin oy verdiğini gör.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      '“Moderatörler anonim oyları görebilir” ayarı açıksa bu kanaldaki anonim anketlerde hangi cevaba kimin oy verdiğini gör.';

  @override
  String get selfAssignableRolesPageTitle => 'Roller';

  @override
  String get selfAssignableRolesNotAvailableTitle =>
      'Burada seçilecek bir şey yok';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'Bu toplulukta seçebileceğin bir rol yok.';

  @override
  String get selfAssignableRolesIntro =>
      'Kendine roller seç. İstediğin zaman değiştirebilirsin.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Bu bölümde bir rol olana kadar üyeler bölümü göremez.';

  @override
  String get selfAssignableRolesPickOne => 'Bir tane seç';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'En fazla $count tane seç';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Bu bölümü yalnızca gerekli rollerden birine sahip üyeler görebilir.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Metin ve rollerden oluşan bir bölüm ekle, üyeler de bu rolleri burada seçebilsin.';

  @override
  String get selfAssignableRolesNoRolesToPick => 'Şu anda seçilecek rol yok.';

  @override
  String get selfAssignableRolesAddSection => 'Bölüm ekle';

  @override
  String get selfAssignableRolesEditSections => 'Bölümleri düzenle';

  @override
  String get selfAssignableRolesCantPickYetTitle => 'Henüz rol seçemezsin';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Hesabın bu toplulukta rol seçmek için çok yeni.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'Rol seçebilmek için bu toplulukta yeterince uzun süredir üye değilsin.';

  @override
  String get selfAssignableRolesTimedOut =>
      'Zaman aşımındayken rol seçemezsin.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Bu toplulukta rol seçmek için hesabının kurulumunu tamamla.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Moderasyon veya yönetici izinlerine sahip roller seçilebilir rol olamaz.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Seçilebilir roller, moderasyon izinlerine sahip her rolün altında olmalı.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Bölüm $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return '$sectionNumber. bölümü yukarı taşı';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return '$sectionNumber. bölümü aşağı taşı';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return '$sectionNumber. bölümü sil';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return '$sectionNumber. bölüme rol ekle';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return '$sectionNumber. bölümün gerekli rollerine rol ekle';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Bu bölümdeki bazı roller en yüksek rolünün üstünde. Bölümü daha fazla üyeye açamazsın.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Üyelere bu rollerin ne için olduğunu anlat';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return '$roleName rolünü bu bölümden kaldır';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return '$roleName rolünü taşı';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return '$roleName rolünün açıklaması';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Açıklama (isteğe bağlı)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole => 'En az bir rol ekle.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Üyelerin seçebileceği';

  @override
  String get selfAssignableRolesRoleLimitAny => 'İstediği kadar rol';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Yalnızca bir rol';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rol',
      one: '$count rol',
    );
    return 'En fazla $_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Yalnızca şu rollerden birine sahip üyelere göster';

  @override
  String get selfAssignableRolesEveryoneCanSee => 'Bu bölümü herkes görebilir.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return '$roleName rolünü artık gerektirme';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'Henüz bölüm yok. Üyelerin kendi rollerini seçebilmesi için bir bölüm ekle.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'Eklenecek rol yok';

  @override
  String get selfAssignableRolesSwitchLabel => 'Seçilebilir roller';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Üyeler Roller sayfasında kendilerine rol seçebilir.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Üyeler bu rolü Roller sayfasında seçebilir.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'Bu rol Roller sayfasında, ancak moderasyon izinleri olduğu sürece üyeler onu seçemez.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'Bu rol Roller sayfasında, ancak moderasyon izinlerine sahip her rolün altına inene kadar üyeler onu seçemez.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Roller sayfasını açar';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'Seçilebilir roller açıldı';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'Seçilebilir roller kapatıldı';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'Seçilebilir rol bölümleri değiştirildi';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Açıklama';

  @override
  String get selfAssignableRolesAddRole => 'Rol ekle';

  @override
  String get selfAssignableRolesRolesLabel => 'Roller';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor, kendi rollerini güncelledi.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor, kendi seçtiği rolleri güncelledi.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return '$sectionNumber. bölüm seçenekleri';
  }

  @override
  String get selfAssignableRolesEditRoleHint =>
      'Açıklamayı düzenle veya kaldır';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return '$name kişisinden görsel';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return '$name kişisinden GIF';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return '$name kişisinden video';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return '$name kişisinden ses';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return '$name kişisinden çıkartma';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return '$name kişisinden bağlantı';
  }

  @override
  String get favoriteItemsKindImage => 'Görsel';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Video';

  @override
  String get favoriteItemsKindAudio => 'Ses';

  @override
  String get favoriteItemsKindSticker => 'Çıkartma';

  @override
  String get favoriteItemsKindLink => 'Bağlantı';

  @override
  String get favoriteItemsAddedToast => 'Favorilere eklendi';

  @override
  String get favoriteItemsOpenAction => 'Aç';

  @override
  String get favoriteItemsRemovedToast => 'Favorilerden kaldırıldı';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori kaldırıldı',
      one: '$count favori kaldırıldı',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Geri al';

  @override
  String get favoriteItemsCouldNotAdd => 'Favorilere eklenemedi. Tekrar dene.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Favorilerden kaldırılamadı. Tekrar dene.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori kaldırılamadı. Tekrar dene.',
      one: '$count favori kaldırılamadı. Tekrar dene.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Değişikliklerin kaydedilemedi. Tekrar dene.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return '$name geri yüklendi';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return '$name geri yüklenemedi. Bu bilgisayardaki kopya farklı bir dosya.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return '$name geri yüklenemeyecek kadar büyük. Sınır: $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return '$name geri yüklenemedi. Tekrar dene.';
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
    return '$filename dosyasını aç';
  }

  @override
  String get favoriteLinkRole => 'favori bağlantısı';

  @override
  String favoriteItemsShowProviderGifs(String gifProviderName) {
    return '$gifProviderName GIF\'lerini göster';
  }

  @override
  String favoriteItemsProviderGifsHidden(String gifProviderName) {
    return '$gifProviderName GIF\'leri gizli';
  }

  @override
  String favoriteItemsAllProviderGifs(String gifProviderName) {
    return 'Tüm favorilerin $gifProviderName GIF\'leri.';
  }

  @override
  String gifPickerFavoriteProviderGifs(String gifProviderName) {
    return 'Favori $gifProviderName GIF\'leri';
  }

  @override
  String get gifPickerFavoriteGifOptions => 'Favori GIF seçenekleri';

  @override
  String gifPickerProviderGifsOnly(String gifProviderName) {
    return 'Yalnızca $gifProviderName GIF\'leri';
  }

  @override
  String gifPickerNoFavoriteProviderGifs(String gifProviderName) {
    return 'Favori $gifProviderName GIF\'i yok';
  }

  @override
  String gifPickerTurnOffProviderGifsOnly(String gifProviderName) {
    return 'Tüm favori GIF\'lerini görmek için menüden “Yalnızca $gifProviderName GIF\'leri” seçeneğini kapat.';
  }

  @override
  String get favoriteItemsLinksPlaceholder =>
      'Bir veya daha fazla bağlantı yapıştır';

  @override
  String favoriteItemsLinkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı',
      one: '$count bağlantı',
      zero: 'Bağlantı bulunamadı',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsTooManyLinks(int max) {
    return 'Aynı anda en fazla $max bağlantı ekleyebilirsin. Birkaçını kaldırıp tekrar dene.';
  }

  @override
  String favoriteItemsLinksFailedIntro(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu bağlantılar eklenemedi. Düzelt veya kaldır, ardından tekrar dene.',
      one: 'Bu bağlantı eklenemedi. Düzelt veya kaldır, ardından tekrar dene.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsLinksFailedList => 'Eklenemeyen bağlantılar';

  @override
  String get favoriteItemsLinkReasonInvalid => 'Bu geçerli bir bağlantı değil.';

  @override
  String favoriteItemsLinkReasonUnsupported(String productName) {
    return '$productName bu bağlantıyı açamadı.';
  }

  @override
  String get favoriteItemsLinkReasonBlocked =>
      'Güvenlik sistemlerimiz tarafından engellendi.';

  @override
  String get favoriteItemsLinkReasonFailed =>
      'Bir şeyler ters gitti. Tekrar dene.';

  @override
  String favoriteItemsAddingLink(int done, int total) {
    return '$done/$total bağlantı ekleniyor';
  }

  @override
  String get favoriteItemsAddingLinksSpoken =>
      'Bağlantılar Favorilere ekleniyor';

  @override
  String favoriteItemsLinksAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı Favorilere eklendi',
      one: '$count bağlantı Favorilere eklendi',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsLinksAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı zaten Favorilerdeydi',
      one: '$count bağlantı zaten Favorilerdeydi',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsLinksCancelled => 'Bağlantı ekleme durduruldu';

  @override
  String get favoriteItemsAddToFavorites => 'Favorilere ekle';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get favoritesChannelsTitle => 'Favori kanallar';

  @override
  String get favoritesAddToFavoriteChannels => 'Favori kanallara ekle';

  @override
  String get favoritesRemoveFromFavoriteChannels => 'Favori kanallardan kaldır';

  @override
  String get emojiMenuPinToPicker => 'Emoji seçiciye sabitle';

  @override
  String get emojiMenuUnpinFromPicker => 'Emoji seçiciden sabitlemeyi kaldır';

  @override
  String get stickerMenuPinToPicker => 'Çıkartma seçiciye sabitle';

  @override
  String get stickerMenuUnpinFromPicker =>
      'Çıkartma seçiciden sabitlemeyi kaldır';

  @override
  String get bookmarksSearchPlaceholder => 'Yer işaretlerinde ara';

  @override
  String get bookmarksOnlyWithFiles => 'Yalnızca dosyalı';

  @override
  String get bookmarksNoLongerAvailable => 'Artık kullanılamıyor';

  @override
  String get bookmarksEditedAfterSave =>
      'Yer işaretlerine ekledikten sonra düzenlendi';

  @override
  String bookmarksSavedOn(String date) {
    return '$date tarihinde yer işaretlerine eklendi';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Kopya $date tarihinde alındı';
  }

  @override
  String get bookmarksPoll => 'Anket';

  @override
  String get bookmarksFromAdultChannel => '18+ bir kanaldan';

  @override
  String get bookmarksEditLabel => 'Etiketi düzenle';

  @override
  String get bookmarksAddALabel => 'Etiket ekle';

  @override
  String get bookmarksPartialSearch =>
      'Yalnızca en yeni yer işaretlerinde arandı.';

  @override
  String get bookmarksLoadFailed => 'Yer işaretleri yüklenemedi';

  @override
  String get bookmarksCouldNotChange =>
      'Yer işareti değiştirilemedi. Tekrar dene.';

  @override
  String get bookmarksEmptyTitle => 'Henüz yer işareti yok';

  @override
  String get bookmarksEndTitle => 'Sona ulaştın';

  @override
  String get bookmarksEndText => 'Hepsi bu kadar.';

  @override
  String get bookmarksCopyText => 'Metni kopyala';

  @override
  String get bookmarksLostAccess =>
      'Yer işaretlerine eklediğin bu mesaja artık erişimin yok. Yer işareti kaldırılsın mı?';

  @override
  String get bookmarksRemove => 'Kaldır';

  @override
  String bookmarksJumpTo(String name) {
    return 'Şuraya git: $name';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '$count üye',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Direkt mesaj';

  @override
  String bookmarksLabel(String label) {
    return 'Etiket: $label';
  }

  @override
  String get favoriteItemsTab => 'Favoriler';

  @override
  String get favoriteItemsSearchPlaceholder => 'Favorilerde ara';

  @override
  String get favoriteItemsOptions => 'Favori seçenekleri';

  @override
  String get favoriteItemsSend => 'Gönder';

  @override
  String get favoriteItemsRename => 'Yeniden adlandır';

  @override
  String get favoriteItemsEditTags => 'Etiketleri düzenle';

  @override
  String get favoriteItemsCopyLink => 'Bağlantıyı kopyala';

  @override
  String get favoriteItemsJumpToMessage => 'Mesaja atla';

  @override
  String get favoriteItemsShowInFolder => 'Klasörde göster';

  @override
  String get favoriteItemsDownload => 'İndir';

  @override
  String get favoriteItemsDownloadFailed => 'İndirilemedi. Tekrar dene.';

  @override
  String get favoriteItemsRestore => 'Geri yükle';

  @override
  String get favoriteItemsUploadAgain => 'Tekrar yükle';

  @override
  String get favoriteItemsFileMissing => 'Dosya eksik';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, dosya eksik';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return '$date tarihinde eklendi';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return '$name öğesini geri yükle';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return '$name öğesini gönder';
  }

  @override
  String get favoriteItemsName => 'Ad';

  @override
  String get favoriteItemsTags => 'Etiketler';

  @override
  String get favoriteItemsAltText => 'Alternatif metin';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Ekran okuyucu kullananlar için açıkla';

  @override
  String get favoriteItemsTagsPlaceholder => 'Etiketleri virgülle ayır';

  @override
  String get favoriteItemsSortBy => 'Şuna göre sırala';

  @override
  String get favoriteItemsType => 'Tür';

  @override
  String get favoriteItemsExport => 'Favorileri dışa aktar';

  @override
  String get favoriteItemsImport => 'Favorileri içe aktar';

  @override
  String get favoriteItemsSettings => 'Favori ayarları';

  @override
  String get favoriteItemsOpenFavorites => 'Favorileri aç';

  @override
  String get favoriteItemsEmptyTitle => 'Henüz favori yok';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Herhangi bir medyanın üzerine gel ve yıldızı seç veya medyaya sağ tıkla';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Herhangi bir medyaya basılı tut, ardından \"Favorilere ekle\" seçeneğine dokun';

  @override
  String get favoriteItemsNoResults => 'Sonuç bulunamadı';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Başka bir kelime dene veya tüm türleri göster.';

  @override
  String get favoriteItemsTryAnotherWord => 'Başka bir kelime dene.';

  @override
  String get favoriteItemsCheckConnection =>
      'Bağlantını kontrol et ve tekrar dene.';

  @override
  String get favoriteItemsLoadFailed => 'Favoriler yüklenemedi';

  @override
  String get favoriteItemsLoadStale =>
      'Favoriler yenilenemedi. Gördüklerin güncel olmayabilir.';

  @override
  String get favoriteItemsTryAgain => 'Tekrar dene';

  @override
  String get favoriteItemsDone => 'Bitti';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adlarda ve etiketlerde \"$query\" için $count sonuç',
      one: 'Adlarda ve etiketlerde \"$query\" için $count sonuç',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => 'İlk favorin burada';

  @override
  String get favoriteItemsFirstText =>
      'Eklediğin her şey bu sekmede görünür. Göndermek için birini seç veya menüsünden yeniden adlandırıp etiketle.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Eklediğin her şey bu sekmede görünür. Göndermek için birine dokun ya da yeniden adlandırmak veya etiketlemek için basılı tut.';

  @override
  String get favoriteItemsUploadFiles => 'Dosya yükle';

  @override
  String get favoriteItemsDropToAdd =>
      'Favorilere eklemek için dosyaları bırak';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$name yükleniyor ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$done/$total yükleniyor ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken => 'Dosyalar Favorilere yükleniyor';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya Favorilere eklendi',
      one: '$count dosya Favorilere eklendi',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya zaten Favorilerdeydi',
      one: '$count dosya zaten Favorilerdeydi',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return '$name Favorilere eklemek için çok büyük. Sınır: $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return '$name Favorilere eklenemez. Bir görsel, GIF, video veya ses dosyası seç.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return '$name Favorilere eklenemedi. Tekrar dene.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Yükleme iptal edildi';

  @override
  String get favoriteItemsAddFromLinks => 'Bağlantılardan ekle';

  @override
  String get favoriteItemsLinksLabel => 'Bağlantılar';

  @override
  String get favoriteItemsLinkAdd => 'Ekle';

  @override
  String get favoriteItemsLinkInvalid =>
      'http:// veya https:// ile başlayan bir bağlantı gir.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return '$title öğesini aç';
  }

  @override
  String get favoriteItemsGotIt => 'Anladım';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'En yeni $countString favorinden sonuçlar gösteriliyor';
  }

  @override
  String get favoriteItemsFilterAll => 'Tüm favoriler';

  @override
  String get favoriteItemsFilterImages => 'Görseller';

  @override
  String get favoriteItemsFilterGifs => 'GIF\'ler';

  @override
  String get favoriteItemsFilterVideos => 'Videolar';

  @override
  String get favoriteItemsFilterStickers => 'Çıkartmalar';

  @override
  String get favoriteItemsFilterLinks => 'Bağlantılar';

  @override
  String get favoriteItemsFilterAudio => 'Ses';

  @override
  String get favoriteItemsRecentlyUsed => 'Son kullanılanlar';

  @override
  String get favoriteItemsSortAdded => 'Son eklenenler';

  @override
  String get favoriteItemsSortName => 'Ad';

  @override
  String get favoriteItemsSortSize => 'Boyut';

  @override
  String get favoriteItemsToggleShortcut => 'Favorileri aç/kapat';

  @override
  String get favoriteItemsShowButton => 'Favoriler düğmesini göster';

  @override
  String get favoriteItemsPinned => 'Sabitlenenler';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Bu bilgisayardaki kopyalar';

  @override
  String get favoriteItemsCopiesOffTitle => 'Bu bilgisayardaki kopyalar kapalı';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Her favorinin bir kopyasını seçtiğin bir klasörde tut.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Kopyalanıyor: $doneString/$totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Bu bilgisayardaki kopyalar güncel';

  @override
  String get favoriteItemsCopiesUpToDate => 'Güncel';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya, $size',
      one: '$count dosya, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'Güncel, son kopyalama: $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Kopyalama duraklatıldı';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'Favori ayarlarından devam ettir';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'Bağlantı bekleniyor';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'Tekrar çevrimiçi olduğunda kopyalama devam eder';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Diskin dolu. Biraz yer açıp tekrar dene.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'Fluxer klasörü bulamıyor. Sürücüyü yeniden bağla veya başka bir klasör seç.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'Fluxer\'ın bu klasöre yazma izni yok. Başka bir klasör seç veya izinlerini değiştir.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'Bu klasörde başka bir hesabın favorileri var. Başka bir klasör seç.';

  @override
  String get favoriteItemsOpenFolder => 'Klasörü aç';

  @override
  String get favoriteItemsChooseFolder => 'Klasör seç';

  @override
  String get favoriteItemsCopiesPause => 'Duraklat';

  @override
  String get favoriteItemsCopiesResume => 'Devam ettir';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Bu telefondaki kopyalar';

  @override
  String get favoriteItemsCopiesOffTitlePhone =>
      'Bu telefondaki kopyalar kapalı';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Her favorinin bir kopyasını bu telefonda tut.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Bu telefondaki kopyalar güncel';

  @override
  String get favoriteItemsKeepCopiesPhone => 'Kopyaları bu telefonda tut';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'Fluxer her favoriyi bu telefona dosya olarak kaydeder ve favori ekleyip kaldırdığında kopyaları günceller. Bir favorinin orijinal dosyası artık mevcut değilse onu bu kopyadan geri yükleyebilirsin.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'Kopyalama kapalı. Bu telefondaki mevcut kopyalar yerinde duruyor.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'Bir favoriyi kaldırdığında bu telefondaki kopyası 30 gün saklanır, sonra silinir.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'Bu telefonun depolama alanı doldu. Biraz yer açıp tekrar dene.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'Fluxer, kopyaları bu telefona kaydedemedi. Tekrar dene.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return '$name geri yüklenemedi. Bu telefondaki kopya farklı bir dosya.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count favorinin orijinal dosyaları artık mevcut değil. Bu telefondaki kopyalardan geri yükleyebilirsin.',
      one:
          '$count favorinin orijinal dosyası artık mevcut değil. Bu telefondaki kopyadan geri yükleyebilirsin.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Kullanılan depolama alanı';

  @override
  String get favoriteItemsKeepCopies => 'Kopyaları bu bilgisayarda tut';

  @override
  String get favoriteItemsKeepCopiesText =>
      'Fluxer her favoriyi seçtiğin bir klasöre dosya olarak kaydeder ve favori ekleyip kaldırdığında klasörü günceller. Bir favorinin orijinal dosyası artık kullanılamıyorsa onu bu kopyadan geri yükleyebilirsin.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'Kopyalama kapalı. Klasörün ve içindeki dosyalar yerinde duruyor.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'Bir favoriyi kaldırdığında kopyası bu klasördeki \"Kaldırılanlar\" klasörüne taşınır ve 30 gün sonra silinir.';

  @override
  String get favoriteItemsCopiesStatus => 'Durum';

  @override
  String get favoriteItemsCopiesFiles => 'Dosyalar';

  @override
  String get favoriteItemsCopiesOnDisk => 'Diskte';

  @override
  String get favoriteItemsCopiesLastCopied => 'Son kopyalama';

  @override
  String get favoriteItemsCopiesNever => 'Henüz yok';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Eksik dosyalar';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count favorinin orijinal dosyaları artık mevcut değil. Bu bilgisayardaki kopyalardan geri yükleyebilirsin.',
      one:
          '$count favorinin orijinal dosyası artık mevcut değil. Bu bilgisayardaki kopyadan geri yükleyebilirsin.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Tümünü geri yükle';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Geri yükleniyor: $done/$total';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya geri yüklendi',
      one: '$count dosya geri yüklendi',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya geri yüklendi.',
      one: '$count dosya geri yüklendi.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Dışa ve içe aktarma';

  @override
  String get favoriteItemsTransferText =>
      'Dışa aktarılan dosya, tüm dosyaları ve her birinin adını, etiketlerini ve nereden geldiğini gösteren bir listeyi içeren tek bir .zip dosyasıdır. İçe aktarmak için orijinal mesajlar veya bağlantılar gerekmez ve zaten sahip olduğun her şey atlanır.';

  @override
  String get favoriteItemsShowInSuggestions => 'Favorileri önerilerde göster';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'Mesaj kutusuna iki nokta üst üste ve bir kelime yazdığında eşleşen favoriler emojilerin yanında görünür.';

  @override
  String get favoriteItemsShowButtonText =>
      'Mesaj kutusunun yanında bir yıldız düğmesi gösterir. Favorileri açmak için onu seç.';

  @override
  String get favoriteItemsHowItWorks => 'Favoriler nasıl çalışır';

  @override
  String get favoriteItemsLearnMore => 'Daha fazla bilgi';

  @override
  String get favoriteItemsYourFavorites => 'Favorilerin';

  @override
  String get favoriteItemsExportPreparing => 'Favorilerin hazırlanıyor';

  @override
  String get favoriteItemsImportPreparing => 'Dosya okunuyor';

  @override
  String get favoriteItemsExportRunning => 'Favoriler dışa aktarılıyor';

  @override
  String get favoriteItemsImportRunning => 'Favoriler içe aktarılıyor';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Dışa aktarılıyor: $done/$total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'İçe aktarılıyor: $done/$total';
  }

  @override
  String get favoriteItemsAllTypes => 'Tüm türler';

  @override
  String get favoriteItemsSelect => 'Seç';

  @override
  String get favoriteItemsListView => 'Liste';

  @override
  String get favoriteItemsGridView => 'Izgara';

  @override
  String get favoriteItemsLayout => 'Yerleşim';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seçildi',
      one: '$count seçildi',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Dışa aktar';

  @override
  String get favoriteItemsMore => 'Daha fazla';

  @override
  String get favoriteItemsSelectAll => 'Tümünü seç';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori dışa aktarıldı',
      one: '$count favori dışa aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori dışa aktarıldı.',
      one: '$count favori dışa aktarıldı.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya artık mevcut değildi.',
      one: '$count dosya artık mevcut değildi.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Favorilerin dışa aktarılamadı. Tekrar dene.';

  @override
  String get favoriteItemsNothingToExport =>
      'Henüz dışa aktarılacak favori yok';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori içe aktarıldı',
      one: '$count favori içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favori içe aktarıldı.',
      one: '$count favori içe aktarıldı.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tanesi zaten favorilerindeydi.',
      one: '$count tanesi zaten favorilerindeydi.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'İçe aktarılacak yeni bir şey yok. $count öğenin tamamı zaten favorilerinde.',
      one: 'İçe aktarılacak yeni bir şey yok. Zaten favorilerinde.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe eklenemedi',
      one: '$count öğe eklenemedi',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'Bu dosya okunamıyor. Bir Fluxer favori arşivi (.zip) veya bağlantı listesi (.txt) seç.';

  @override
  String get favoriteItemsImportNewer =>
      'Bu arşiv Fluxer\'ın daha yeni bir sürümüyle oluşturuldu. Uygulamayı güncelleyip tekrar dene.';

  @override
  String get favoriteItemsExportCancelled => 'Dışa aktarma iptal edildi';

  @override
  String get favoriteItemsImportCancelled => 'İçe aktarma iptal edildi';

  @override
  String get favoriteItemsImportCancelledSentence =>
      'İçe aktarma iptal edildi.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'Bir dışa veya içe aktarma hâlâ sürüyor. Bittiğinde tekrar dene.';

  @override
  String get favoriteItemsKeywordExport => 'Dışa aktar';

  @override
  String get favoriteItemsKeywordImport => 'İçe aktar';

  @override
  String get favoriteItemsKeywordFolder => 'Klasör';

  @override
  String get favoriteItemsKeywordRestore => 'Geri yükle';

  @override
  String get accountsRailLabel => 'Hesaplar';

  @override
  String get accountsRailNotLoaded => 'Yüklü değil';

  @override
  String get accountsRailStopped => 'Çalışmayı durdurdu';

  @override
  String get accountsRailInCall => 'Aramada';

  @override
  String accountsRailInCallFor(String duration) {
    return 'Aramada: $duration';
  }

  @override
  String get accountsRailUnread => 'Okunmamış mesajlar';

  @override
  String accountsRailMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bahsetme',
      one: '1 bahsetme',
    );
    return '$_temp0';
  }

  @override
  String accountsRailNameOnHost(String name, String host) {
    return '$name ($host)';
  }

  @override
  String get accountsRailOpen => 'Aç';

  @override
  String notificationAccountContext(String context, String accountName) {
    return '$context · $accountName';
  }

  @override
  String get accountsRailMarkAllRead => 'Tümünü okundu olarak işaretle';

  @override
  String get accountsRailMoveUp => 'Yukarı taşı';

  @override
  String get accountsRailMoveDown => 'Aşağı taşı';

  @override
  String get accountsRailUnload => 'Bellekten kaldır';

  @override
  String get accountsRailCancelSignIn => 'Girişi iptal et';

  @override
  String accountSwitchedTo(String name) {
    return '$name hesabına geçildi';
  }

  @override
  String get accountSwitchNext => 'Sonraki hesap';

  @override
  String get accountSwitchPrevious => 'Önceki hesap';

  @override
  String get accountIdInUse =>
      'Bu hesap, başka bir sunucuda kullandığın bir hesapla aynı kimliğe sahip. Önce o hesaptan çıkış yap.';

  @override
  String accountOtherActivity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diğer hesaplarda $count bahsetme',
      one: 'Diğer hesaplarda 1 bahsetme',
      zero: 'Diğer hesaplarda etkinlik var',
    );
    return '$_temp0';
  }

  @override
  String get accountConnecting => 'Bağlanıyor…';

  @override
  String get callSwitchTitle => 'Arama değiştirilsin mi?';

  @override
  String callSwitchBody(String channel, String username, String host) {
    return '$channel kanalında $username ($host) olarak bir aramadasın. Buna katılırsan o aramadan ayrılırsın.';
  }

  @override
  String callSwitchBodyNoChannel(String username, String host) {
    return '$username ($host) olarak bir aramadasın. Buna katılırsan o aramadan ayrılırsın.';
  }

  @override
  String get callSwitchConfirm => 'Aramayı değiştir';

  @override
  String get callLeaveTitle => 'Aramadan ayrıl?';

  @override
  String callLeaveBody(String username, String channel) {
    return '$username, $channel kanalında bir aramada.';
  }

  @override
  String callLeaveBodyNoChannel(String username) {
    return '$username bir aramada.';
  }

  @override
  String get callLeaveConfirm => 'Aramadan ayrıl';

  @override
  String callOtherAccount(String username) {
    return '$username olarak aramadasın';
  }

  @override
  String get callOtherAccountReturn => 'Aramaya dön';

  @override
  String get tabsLabel => 'Sekmeler';

  @override
  String get tabsNew => 'Yeni sekme';

  @override
  String get tabsBack => 'Geri';

  @override
  String get tabsForward => 'İleri';

  @override
  String get tabsClose => 'Sekmeyi kapat';

  @override
  String get tabsOptions => 'Sekme seçenekleri';

  @override
  String get tabsLimitTooltip => 'En fazla 9 sekme açık olabilir';

  @override
  String get tabsLimitToast =>
      'En fazla 9 sekme açık olabilir. Başka bir sekme açmak için birini kapat.';

  @override
  String get tabsPin => 'Sekmeyi sabitle';

  @override
  String get tabsUnpin => 'Sekmenin sabitlemesini kaldır';

  @override
  String get tabsCloseOthers => 'Diğer sekmeleri kapat';

  @override
  String get tabsCloseRight => 'Sağdaki sekmeleri kapat';

  @override
  String get tabsOpenInNew => 'Yeni sekmede aç';

  @override
  String get tabsGroupUnnamed => 'Adsız grup';

  @override
  String tabsGroupLabel(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekme',
      one: '1 sekme',
    );
    return '$name, $_temp0';
  }

  @override
  String get tabsGroupAddNew => 'Yeni gruba ekle';

  @override
  String get tabsGroupAdd => 'Gruba ekle';

  @override
  String get tabsGroupRemove => 'Gruptan çıkar';

  @override
  String get tabsGroupEdit => 'Grubu düzenle';

  @override
  String get tabsGroupCollapse => 'Grubu daralt';

  @override
  String get tabsGroupExpand => 'Grubu genişlet';

  @override
  String get tabsGroupUngroup => 'Grubu dağıt';

  @override
  String get tabsGroupClose => 'Grubu kapat';

  @override
  String get tabsGroupName => 'Grup adı';

  @override
  String get tabsGroupColor => 'Renk';

  @override
  String get tabsGroupColorGrey => 'Gri';

  @override
  String get tabsGroupColorBlue => 'Mavi';

  @override
  String get tabsGroupColorTeal => 'Turkuaz';

  @override
  String get tabsGroupColorGreen => 'Yeşil';

  @override
  String get tabsGroupColorYellow => 'Sarı';

  @override
  String get tabsGroupColorOrange => 'Turuncu';

  @override
  String get tabsGroupColorRed => 'Kırmızı';

  @override
  String get tabsGroupColorPink => 'Pembe';

  @override
  String get tabsGroupColorPurple => 'Mor';

  @override
  String tabsInCall(String label) {
    return '$label, aramada';
  }

  @override
  String tabsWithMentions(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bahsetme',
      one: '1 bahsetme',
    );
    return '$label, $_temp0';
  }

  @override
  String tabsWithUnread(String label) {
    return '$label, okunmamış mesajlar';
  }

  @override
  String get tabsShortcutOpen => 'Yeni sekme aç';

  @override
  String get tabsShortcutNext => 'Sonraki sekme';

  @override
  String get tabsShortcutPrevious => 'Önceki sekme';

  @override
  String tabsShortcutGoTo(int number) {
    return '$number. sekmeye git';
  }

  @override
  String get tabsShortcutPin => 'Sekmeyi sabitle veya sabitlemeyi kaldır';

  @override
  String get tabsShortcutSplit => 'Bölünmüş görünümü aç veya kapat';

  @override
  String get tabsSplitOpen => 'Bölünmüş görünümde aç';

  @override
  String get tabsSplitReverse => 'Görünümlerin yerini değiştir';

  @override
  String get tabsSplitExit => 'Bölünmüş görünümden çık';

  @override
  String get tabsSplitOpenAsMain => 'Ana görünüm olarak aç';

  @override
  String get tabsSplitOptions => 'Bölünmüş görünüm seçenekleri';

  @override
  String get tabsSplitMainView => 'Ana görünüm';

  @override
  String tabsSplitPane(String name) {
    return '$name, bölünmüş görünümde';
  }

  @override
  String get tabsSplitResize => 'Bölünmüş görünümü yeniden boyutlandır';

  @override
  String get tabsShortcutMoveLeft => 'Sekmeyi sola taşı';

  @override
  String get tabsShortcutMoveRight => 'Sekmeyi sağa taşı';

  @override
  String get accountsRailToggleShortcut => 'Hesap çubuğunu göster veya gizle';

  @override
  String get accountsRailShow => 'Hesap çubuğunu göster';

  @override
  String get accountsRailHide => 'Hesap çubuğunu gizle';

  @override
  String get tabsSettingLabel => 'Sekmeler';

  @override
  String get tabsSettingLabelPhone => 'Hızlı hesap değiştirme';

  @override
  String get tabsSettingTitleBarDescription =>
      'Kanalları ve DM\'leri başlık çubuğundaki sekmelerde aç.';

  @override
  String get tabsSettingScreenDescription =>
      'Kanalları ve DM\'leri ekranın üst kısmındaki sekmelerde aç.';

  @override
  String get accountsSettingLabel => 'Birden fazla hesap';

  @override
  String get accountsSettingDescription =>
      'Fluxer\'da ve diğer sunucularda aynı anda birden fazla hesapla giriş yapmış olarak kalırsın. Hepsi için bir hesap çubuğu, bir hesap değiştirici ve ortak bir gelen kutusu bulunur.';

  @override
  String get accountBarSettingLabel => 'Hesap çubuğunda gösterilen';

  @override
  String get accountBarSettingDescription =>
      'Hesap çubuğunda her hesabın profil fotoğrafını veya bulunduğu sunucunun simgesini göster. Aynı sunucudaki hesapların profil fotoğrafı küçük olarak görünmeye devam eder.';

  @override
  String get accountBarSettingPictures => 'Profil fotoğrafları';

  @override
  String get accountBarSettingInstances => 'Sunucu simgeleri';

  @override
  String get newTabSettingLabel => 'Yeni sekmede açılan';

  @override
  String get newTabSettingDescription =>
      'Yeni sekme düğmesinin ve kısayolunun ne açacağını seç.';

  @override
  String get newTabSettingDuplicate => 'Geçerli sekmenin kopyası';

  @override
  String get navigationButtonsSettingLabel => 'Geri ve ileri düğmeleri';

  @override
  String get navigationButtonsSettingTitleBarDescription =>
      'Başlık çubuğunda, ziyaret ettiğin yerler arasında geçiş yapmanı sağlayan geri ve ileri düğmelerini göster.';

  @override
  String get navigationButtonsSettingScreenDescription =>
      'Ekranın üst kısmında, ziyaret ettiğin yerler arasında geçiş yapmanı sağlayan geri ve ileri düğmelerini göster.';

  @override
  String get tabsSettingDescriptionPhone =>
      'Son kullandığın hesabı hazır tutar, böylece anında geri geçebilirsin. Geçiş yapmak için “Sen” sekmesini yana kaydır.';

  @override
  String accountOptionsFor(String name) {
    return '$name için seçenekler';
  }

  @override
  String get inboxOtherAccounts => 'Diğer hesaplar';

  @override
  String inboxOtherAccountsMentions(int mentionCount, int accountCount) {
    String _temp0 = intl.Intl.pluralLogic(
      accountCount,
      locale: localeName,
      other: 'Diğer $accountCount hesapta',
      one: 'Diğer 1 hesapta',
    );
    String _temp1 = intl.Intl.pluralLogic(
      mentionCount,
      locale: localeName,
      other: '$mentionCount bahsetme',
      one: '1 bahsetme',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String inboxOtherAccountsUnread(int accountCount) {
    String _temp0 = intl.Intl.pluralLogic(
      accountCount,
      locale: localeName,
      other: 'Diğer $accountCount hesapta',
      one: 'Diğer 1 hesapta',
    );
    return '$_temp0 okunmamış mesajlar var';
  }

  @override
  String get inboxOtherAccountsShow => 'Diğer hesaplardaki etkinliği göster';

  @override
  String get inboxOtherAccountsHide => 'Diğer hesaplardaki etkinliği gizle';

  @override
  String get inboxOtherAccountsEmpty => 'Diğer hesaplarında yeni bir şey yok.';

  @override
  String get inboxSwitch => 'Geçiş yap';

  @override
  String inboxSwitchTo(String accountName) {
    return '$accountName hesabına geç';
  }

  @override
  String inboxMarkChannelRead(String channelName, String accountName) {
    return '$channelName kanalını $accountName hesabında okunmuş olarak işaretle';
  }

  @override
  String inboxChannelOnAccount(
    String channelName,
    String communityName,
    String accountName,
  ) {
    return '$accountName hesabında $communityName topluluğundaki $channelName';
  }

  @override
  String inboxConversationOnAccount(String channelName, String accountName) {
    return '$accountName hesabında $channelName';
  }

  @override
  String get inboxRecentMentions => 'Son bahsetmeler';

  @override
  String inboxMentionFrom(
    String authorName,
    String channelName,
    String accountName,
  ) {
    return '$accountName hesabında, $channelName kanalında $authorName kullanıcısından gelen bahsetme';
  }

  @override
  String inboxMentionPlace(String channelName, String communityName) {
    return '$channelName · $communityName';
  }

  @override
  String get inboxDirectMessage => 'Direkt mesaj';

  @override
  String get inboxMentionsFailed => 'Bu hesabın bahsetmeleri yüklenemedi.';

  @override
  String get inboxMentionsTryAgain => 'Tekrar dene';

  @override
  String get inboxMentionsHidden =>
      'Bu hesabın kendi bahsetme filtreleri burada bazı bahsetmeleri gizliyor.';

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
