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
    return '$domain sunucusuna ulaşılamıyor';
  }

  @override
  String get instanceUnavailableBody =>
      'Fluxer yeniden bağlanmayı denemeye devam ediyor. Bu sırada başka bir sunucudaki hesaba geçebilirsin.';

  @override
  String get instanceMaintenanceTitle => 'Bakım nedeniyle hizmet dışı';

  @override
  String instanceMaintenanceBody(String domain) {
    return '$domain sunucusunda bakım yapılıyor. Sunucu tekrar erişilebilir olduğunda Fluxer kendiliğinden yeniden bağlanacaktır.';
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
  String get retry => 'Tekrar Dene';

  @override
  String get splashConnectionLost => 'Bağlantı kesildi';

  @override
  String get splashViewOnStatusPage => 'Durum sayfasında görüntüle';

  @override
  String get splashConnectionIssuesPrompt =>
      'Bağlantı sorunları mı yaşıyorsunuz?';

  @override
  String get splashStatusPageLink => 'Durum sayfası';

  @override
  String get splashReadIncident => 'Olayı oku';

  @override
  String get splashIncidentHistory => 'Olay geçmişi';

  @override
  String get nagbarLearnMore => 'Daha fazla bilgi edinin';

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
    return '• Aboneliğin yenilenemedi ancak $productName ayrıcalıklarından $graceDate tarihine kadar yararlanmaya devam edeceksin. Şimdi harekete geç, yoksa tüm ayrıcalıkları kaybedersin.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName aboneliğin yenilenemedi. $productName ayrıcalıkların $graceDate tarihine kadar devam eder.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Aboneliğin $productName için sona erdi. Ayrıcalıklarını korumak için şimdi yenile.';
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
    return '$productFullName\'e hoş geldin. $productName avantajlarını keşfet ve aboneliğini yönet.';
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
    return 'Envanterinde $count yeni hediye kodu seni bekliyor.';
  }

  @override
  String get nagbarViewGiftInventory => 'Hediye envanterini görüntüle';

  @override
  String get nagbarVisionaryMfa =>
      'Visionary hesabını korumak için iki aşamalı kimlik doğrulamayı etkinleştir.';

  @override
  String get nagbarEnableMfa => '2FA\'yı etkinleştir';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return '$communityName topluluğundaki moderasyon işlemleri iki aşamalı doğrulama gerektirir. Burada üyeleri topluluktan atmak, yasaklamak, zaman aşımı uygulamak veya mesajları silmek için 2FA\'yı etkinleştir.';
  }

  @override
  String get nagbarPushNotification =>
      'Mesajları ve bahsetmeleri kaçırmamak için bildirimleri etkinleştirin.';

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
  String get logIn => 'Giriş Yap';

  @override
  String get logInWithPasskey => 'Geçiş anahtarı (passkey) ile giriş yap';

  @override
  String get signInWithBrowser => 'Tarayıcı ile giriş yap';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Bu sunucuda bir geçiş anahtarı kullanmak için tarayıcınla giriş yap.';

  @override
  String get browserSignInFailed => 'Tarayıcınla oturum açlamadı. Tekrar dene.';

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
          'Oturum açarak <terms>Hizmet Şartları\'nı</terms> ve <privacy>Gizlilik Politikası\'nı</privacy> kabul etmiş olursun.',
      'terms':
          'Oturum açarak <terms>Hizmet Şartları\'nı</terms> kabul etmiş olursun.',
      'other':
          'Oturum açarak <privacy>Gizlilik Politikası\'nı</privacy> kabul etmiş olursun.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return '$provider ile devam et';
  }

  @override
  String get organizationSsoProvider =>
      'Kuruluşunun tek oturum açma (SSO) sağlayıcısıyla oturum aç.';

  @override
  String get failedToStartSso => 'SSO başlatılamadı';

  @override
  String get ssoCancelled => 'SSO oturumu iptal edildi';

  @override
  String preferSso(String provider) {
    return '$provider ile devam ederek SSO\'yu mu tercih ediyorsunuz?';
  }

  @override
  String get needAccountPrompt => 'Hesabın yok mu? ';

  @override
  String get register => 'Kaydol';

  @override
  String loginHeading(String productName) {
    return '$productName hesabında oturum aç';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return '$productName\'da yeni misin? ';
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
    return 'Bu oturum açmayı yetkilendirmek için bir bağlantı e-postası gönderdik. Gelen kutunu $email aç.';
  }

  @override
  String get ipAuthConnectionLost => 'Bağlantı kesildi';

  @override
  String get ipAuthConnectionLostDescription =>
      'Yetkilendirme beklenirken bağlantıyı kaybettik. Lütfen tekrar dene.';

  @override
  String get ipAuthLinkExpired => 'Oturum açma bağlantısı süresi doldu';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Bu yetkilendirme bağlantısının süresi doldu. Lütfen tekrar giriş yap.';

  @override
  String get ipAuthResendEmail => 'E-postayı tekrar gönder';

  @override
  String get ipAuthResent => 'Tekrar gönderildi';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}sn';
  }

  @override
  String get back => 'Geri';

  @override
  String get next => 'İleri';

  @override
  String get create => 'Oluştur';

  @override
  String get mfaTitle => 'İki aşamalı kimlik doğrulama';

  @override
  String get mfaChooseMethod => 'Bir doğrulama yöntemi seç';

  @override
  String get mfaMethodTotp => 'Kimlik doğrulama Uygulaması';

  @override
  String get mfaMethodWebauthn => 'Güvenlik anahtarı/geçiş anahtarı';

  @override
  String get mfaTotpDescription =>
      'Kimlik doğrulama uygulamanızdan 6 haneli kodu veya yedek kodlarınızdan birini girin.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Başka bir yöntemi dene';

  @override
  String get mfaPasskeyUnavailable =>
      'Bu sunucudaki (instance) geçiş anahtarları bu uygulamada çalışmıyor ve hesabında başka bir doğrulama yöntemi bulunmuyor. Bunun yerine tarayıcınla oturum aç.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Bu uygulama Linux\'ta geçiş anahtarlarını (passkey) kullanamıyor ve hesabında başka bir doğrulama yöntemi bulunmuyor. Başka bir cihazda hesabına bir kimlik doğrulama uygulaması ekle, ardından o uygulamanın koduyla buradan oturum aç.';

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
      'Devam etmek için bir hesap seçin veya farklı bir hesap ekle.';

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
    return '$name için oturumunuzun süresi doldu. Tekrar giriş yapın.';
  }

  @override
  String get accountManageTitle => 'Hesapları yönet';

  @override
  String get accountSwitchFailed => 'Hesaplar değiştirilemedi. Tekrar deneyin.';

  @override
  String get profileTabMenuSwitchAccounts => 'Hesap değiştir';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Durum ayarla';

  @override
  String get statusOnlineStatusSection => 'Çevrimiçi durumu';

  @override
  String get statusOnline => 'Çevrimiçi';

  @override
  String get statusIdle => 'Boşta';

  @override
  String get statusDnd => 'Rahatsız etmeyin';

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
  String get statusDndDescription => 'Masaüstünde bildirim almazsınız';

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
  String get suspendedTemporaryTitle => 'Hesap Askıya Alındı';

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
    return 'Bir hata yaptığımızı düşünüyorsan $email adresine e-posta gönder ve kullanıcı adınızı ekleyin.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsan $deadline tarihine kadar $email adresine e-posta gönderin. Karar kimliğini ve kullanıcı adınızı ekleyin. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsan $deadline tarihine kadar $email adresine e-posta gönder. Mümkünse hesabındaki e-posta adresinden yaz ve karar kimliğini ekleyin. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Hesabının ve verilerinin silinmesini istemek için hesabındaki adresten $email adresine e-posta gönderin.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Hesabının ve verilerininin silinmesini istemek için $email adresine e-posta gönderin ve kullanıcı adını ekle.';
  }

  @override
  String get suspendedBackToLogin => 'Girişe Dön';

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
      'Kurtarma kiti yok mu? Şifre sıfırlama bağlantısı için bu sunucunun yöneticisinden yardım iste.';

  @override
  String get recoveryKitTitle => 'Kurtarma kitin';

  @override
  String get recoveryKitCreatedDescription =>
      'Şifreni unutursan hesabına tekrar erişmenin tek yolu bu kurtarma kitidir. Bunu şifre yöneticisi veya basılı bir kopya gibi güvenli bir yerde sakla.';

  @override
  String get recoveryKitReplacedDescription =>
      'Eski kurtarma kitin artık çalışmıyor. Bu yeni kiti güvenli bir yere sakla.';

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
      'Bu sayfayı güvenli bir yerde sakla. Şifreni unutursan hesabına tekrar erişmek için bunu kullanabilirsin. Bu kurtarma anahtarına sahip olan herkes şifreni sıfırlayabilir, bu yüzden kimseyle paylaşma.';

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
    return '$recoverUrl adresine gidin veya QR kodu tarayın.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Kullanıcı adını ve bu kurtarma anaharını gir.';

  @override
  String get recoveryKitStepPassword =>
      'Yeni bir şifre seç. Yeni bir kurtarma kiti alacaksın ve mevcut kitin çalışmayı durduracak.';

  @override
  String get recoveryKitBackupCodesTitle => 'İki aşamalı yedek kodları';

  @override
  String get recoveryKitBackupCodesNote =>
      'Her kod, kimlik doğrulama uygulamanızın yerine tek seferlik kullanılabilir.';

  @override
  String get recoveryKitBackupCodesFailed => 'Yedek kodların yüklenemedi.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'İki aşamalı kimlik doğrulama yedek kodlarımı kaydedilen görsele ekle';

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
      'Kurtarma kitin oluşturulamadı. Daha sonra hesap ayarlarınızdan bir tane oluşturabilirsin.';

  @override
  String get recoveryKitSectionTitle => 'Kurtarma kiti';

  @override
  String get recoveryKitSectionDescription =>
      'Şifreni unuttuğun takdirde sıfırlamana olanak tanır.';

  @override
  String get recoveryKitNone => 'Henüz bir kurtarma kitin yok';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time tarihinde oluşturuldu';
  }

  @override
  String get recoveryKitCreate => 'Kurtarma kiti oluştur';

  @override
  String get recoveryKitCreateNew => 'Yeni bir kit oluştur';

  @override
  String get recoveryKitReplaceTitle => 'Yeni bir kurtarma kiti oluştursun mu?';

  @override
  String get recoveryKitReplaceDescription =>
      'Yeni kit oluşturulduğunda mevcut kit\'in artık çalışmayacak.';

  @override
  String get recoveryKitReminderTitle => 'Kurtarma kiti kaydet';

  @override
  String get recoveryKitReminderBody =>
      'Hesabında e-posta adresi yok. Şifreni unutursan kurtarma kiti hesabına geri dönmenin tek yoludur. Oluşturmak bir dakika sürer.';

  @override
  String get registerUsernameSignInHint =>
      'Bu kullanıcı adıyla oturum açarsın. Hatırlayacağın bir tane seç.';

  @override
  String get registerUsernameTaken => 'Bu kullanıcı adı zaten alınmış';

  @override
  String get registerUsernameAvailable => 'Bu kullanıcı adı kullanılabilir';

  @override
  String get claimAccountUsernameDescription =>
      'Kullanıcı adı ve şifre seçerek hesabını talep et. Bunlarla oturum açacaksın, bu yüzden hatırlayacağın bir şeyler seç.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Hesabın henüz alınmamış. Kullanıcı adı ve şifre olmadan başka cihazlardan giriş yapamazsın ve hesabına erişimi kaybedebilirsin. Hesabını güvence altına almak için şimdi al.';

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
          '<terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul ediyorum',
      'terms': '<terms>Hizmet Şartları</terms>\'nı kabul ediyorum',
      'other': '<privacy>Gizlilik Politikası</privacy>\'nı kabul ediyorum',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Bu sunucunun uygunsuz içeriğe ve kötü niyetli kullanıcılara hiç tolerans göstermediğini ve yöneticilerinin bu kuralları ihlal eden içerikleri ve hesapları kaldırabileceğini kabul ediyorum.';

  @override
  String get registerConfirmPassword => 'Şifreyi onayla';

  @override
  String get registerSubmit => 'Hesap oluştur';

  @override
  String get registerHaveAccount => 'Zaten bir hesabın var mı? ';

  @override
  String get registerPendingApproval =>
      'Hesap isteğin onay bekliyor. Bir yönetici onayladıktan sonra oturum açabilirsin.';

  @override
  String get registerClosed =>
      'Kayıt şu anda kapalı. Hesap oluşturmak için bir yöneticiden aldığın kayıt bağlantısını kullanın.';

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
      'Geçersiz kullanıcı adı veya şifre.';

  @override
  String get errorUnableToSendResetLink =>
      'Sıfırlama bağlantısı gönderilemedi. Lütfen tekrar deneyin.';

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
  String get embedInviteUnknownSubtitle => 'Yeni bir davet istemeyi deneyin.';

  @override
  String get embedInviteUnavailable => 'Davet kullanılamıyor';

  @override
  String get embedInviteJoinGroup => 'Gruba katıl';

  @override
  String get embedInviteAlreadyJoined => 'Zaten katıldınız';

  @override
  String get embedInviteDisabled => 'Davetler devre dışı bırakıldı';

  @override
  String get embedInvitePaused => 'Bu topluluk için davetler duraklatıldı.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName olası bir baskın tespit ettiğinden, yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Bu topluluk davetleri duraklattı. Daha sonra tekrar deneyebilirsiniz.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName, bu toplulukta olası bir baskın algıladı. Davetler duraklatıldı, bu nedenle yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptTitle => 'Katılmaya davet edildiniz';

  @override
  String get inviteAcceptJoinButton => 'Topluluğa katıl';

  @override
  String get inviteAcceptGoToButton => 'Topluluğa git';

  @override
  String get inviteAcceptInvitesPaused => 'Davetler duraklatıldı';

  @override
  String get inviteAcceptNotFoundTitle => 'Davetiye bulunamadı';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Bu davetiye süresi dolmuş veya geçersiz olabilir.';

  @override
  String get invalidDeepLinkTitle => 'Bağlantı açılamadı';

  @override
  String get invalidDeepLinkDescription =>
      'Bu bağlantı bozuk olabilir, yalnızca web\'de kullanılabilir veya erişiminiz olmayabilir. Bağlantıyı kontrol edin ve tekrar deneyin.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ana sayfaya git';

  @override
  String get inviteAcceptJoinGroupButton => 'Gruba katıl';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName tarafından bir grup DM\'sine katılmaya davet edildiniz';
  }

  @override
  String get inviteAcceptSomeone => 'biri';

  @override
  String get mentionUnknownChannel => 'bilinmeyen-kanal';

  @override
  String get channelAccessDeniedTitle => 'Kanala erişim reddedildi';

  @override
  String get channelAccessDeniedDescription =>
      'Bu mesajın gönderildiği kanala erişiminiz yok.';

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
    return 'Vizyoner (ömür boyu $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName için $count gün',
      one: '$productName için 1 gün',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta $productName',
      one: '1 hafta $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay $productName',
      one: '1 ay $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl $productName',
      one: '1 yıl $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Kimden: $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Hediyenizi almak için tıklayın!';

  @override
  String get embedGiftAlreadyRedeemed => 'Zaten kullanıldı';

  @override
  String get embedGiftClaimAccountHelp =>
      'Bu hediyeyi kullanmak için hesabınızı sahiplenin.';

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
    return '$productName aboneliğini etkinleştirmek için hediyeni talep et!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Bu hediye zaten alınmış.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Bu hediye iOS uygulamasında talep edilemez. Masaüstü uygulamasında talep edebilirsiniz.';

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
  String get giftRedeemFailedMessage =>
      'Bu hediye kullanılamadı. Tekrar deneyin.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Bu hediyeyi kullanamazsın';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary hesapları Plutonium hediyelerini kullanamaz. Bunun yerine bağlantıyı kopyalayıp bir arkadaşınızla paylaşın.';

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
      'Topluluk yöneticileri, bu toplulukta yalnızca karşılıklı üyelerden direkt mesaj alma özelliğini devre dışı bıraktı.';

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
      'Bir topluluğu susturmak, siz etiketlenmediğiniz sürece okunmamış göstergelerin ve bildirimlerin görünmesini engeller';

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
  String get notificationSuppressRoles => 'Tüm Rol @bahsetmelerini Engelle';

  @override
  String get notificationMobilePush => 'Mobil anlık bildirimler';

  @override
  String get notificationOverrides => 'Bildirim geçersiz kılmaları';

  @override
  String get notificationSelectChannel => 'Bir kanal veya kategori seçin';

  @override
  String get notificationOnlyAtMentions => 'Yalnızca @bahsetmeler';

  @override
  String get notificationMuteChannel => 'Kanalı sessize al';

  @override
  String get notificationUnmuteChannel => 'Kanalı sessizden çıkar';

  @override
  String get notificationUseCategoryDefault => 'Kategori varsayılanını kullan';

  @override
  String get notificationUseCommunityDefault => 'Topluluk Varsayılanını Kullan';

  @override
  String get notificationNoCategory => 'Kategori yok';

  @override
  String get dmMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get dmMuteConversation => 'DM\'i sessize al';

  @override
  String get dmUnmuteConversation => 'DM\'i sessizden çıkar';

  @override
  String get dmPinDm => 'DM\'i sabitle';

  @override
  String get dmUnpinDm => 'DM\'in sabitlemesini kaldır';

  @override
  String get dmAlwaysShowInSidebar => 'Her Zaman Kenar Çubuğunda Göster';

  @override
  String get dmRemoveFromAlwaysShown => 'Her Zaman Gösterilenden Kaldır';

  @override
  String get dmCloseDm => 'DM\'i kapat';

  @override
  String get dmCloseDmConfirmTitle => 'DM\'i kapat';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$username ile DM\'nizi kapatmak istediğinizden emin misiniz? Daha sonra her zaman yeniden açabilirsiniz.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Bu sohbetteki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Bu işlem, bu sohbette gönderdiğiniz tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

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
  String get incomingVoiceCallAccept => 'Kabul Et';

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
      'Bu arama şu anda başlatılamıyor. Bir süre sonra tekrar deneyin.';

  @override
  String get voiceJoinCallFailed =>
      'Bu aramaya bağlanamadık. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Bu aramaya katılamadık. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Bu arama sunucuda güncellenemedi. Bağlantınızı kontrol edin ve tekrar deneyin.';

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
  String get dmInviteSendFailed => 'Davet gönderilemedi. Tekrar deneyin.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count Üye';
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
  String get dmPinGroupDm => 'Grup DM\'ini sabitle';

  @override
  String get dmUnpinGroupDm => 'Grup DM\'inin sabitlemesini kaldır';

  @override
  String get dmUnnamedGroup => 'Adsız grup';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName grubu';
  }

  @override
  String get dmFavoriteDm => 'DM\'i favorilere ekle';

  @override
  String get dmUnfavoriteDm => 'DM\'i favorilerden kaldır';

  @override
  String get dmFavoriteGroupDm => 'Grup DM\'ini favorilere ekle';

  @override
  String get dmUnfavoriteGroupDm => 'Grup DM\'ini favorilerden kaldır';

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
  String get dmDebugCategory => 'Ayıklama Kategorisi';

  @override
  String get dmPinned => 'DM sabitlendi';

  @override
  String get dmUnpinned => 'DM\'in sabitlemesi kaldırıldı';

  @override
  String get dmMuted => 'Sessize Alınmış DM';

  @override
  String get dmUnmuted => 'Sessizliği Kaldırılmış DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$username adlı arkadaşını kaldırmak istediğinden emin misin?';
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
  String get addFriendUsernameLabel => 'Arkadaşınızın kullanıcı adı';

  @override
  String get addFriendSendRequest => 'İstek gönder';

  @override
  String get addFriendNoUserFound =>
      'Bu kullanıcı adıyla bir kullanıcı bulunamadı.';

  @override
  String get addFriendInvalidUsername =>
      'Geçerli bir kullanıcı adı girin (KullanıcıAdı#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Arkadaşlık isteği gönderildi';

  @override
  String get addFriendClaimTitle => 'Hesabınızı sahiplenin';

  @override
  String get addFriendClaimDescription =>
      'Arkadaşlık isteği göndermek için hesabınızı sahiplenin.';

  @override
  String get addFriendVerifyTitle => 'E-postanızı doğrulayın';

  @override
  String get addFriendVerifyDescription =>
      'Arkadaşlık isteği göndermeden önce e-posta adresinizi doğrulamanız gerekiyor.';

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
  String get addFriendAccept => 'Kabul Et';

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
      'Arkadaşlık isteği iptal edilemedi. Tekrar deneyin.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Şu anda arkadaşlık isteği kabul etmiyor.';

  @override
  String get addFriendUnblockFirst =>
      'Arkadaşlık isteği göndermek için önce engeli kaldırın.';

  @override
  String get addFriendCannotSendToSelf =>
      'Kendinize arkadaşlık isteği gönderemezsiniz.';

  @override
  String get addFriendAlreadyFriends => 'Bu kullanıcıyla zaten arkadaşsınız.';

  @override
  String get addFriendClaimToSend =>
      'Arkadaşlık isteği göndermek için kaydolma işlemini tamamla.';

  @override
  String get addFriendVerifyToSend =>
      'Arkadaşlık isteği göndermeden önce e-postanızı doğrulayın.';

  @override
  String get addFriendFriendsListFull =>
      'Arkadaş listeniz veya karşı tarafın arkadaş listesi dolu. Birini çıkarıp tekrar deneyin.';

  @override
  String get addFriendSendFailedTitle => 'Arkadaşlık isteği gönderilemedi';

  @override
  String get addFriendSendFailedMessage =>
      'Arkadaşlık isteği gönderilemedi. Tekrar deneyin.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'Yazar';

  @override
  String get emojiSearchPlaceholder => 'Hayallerindeki emojiyi bul';

  @override
  String get emojiSearchEmpty => 'Aradığınız emojiler bulunamadı';

  @override
  String get emojiAutocompleteDefaultLabel => 'Varsayılan emoji';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Bu, $productName uygulamasında varsayılan bir emojidir.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Bu emoji bu topluluktan. Her yerde kullanabilirsin.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Bu, bir topluluktan özel bir emojidir.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Bu, bir topluluktan özel bir emojidir. Bu emojiyi kullanmak için yazardan davetiye isteyin.';

  @override
  String get emojiInfoFromHeader => 'Bu emoji şuradan';

  @override
  String get emojiInfoDiscoverableCommunity => 'Keşfet\'te listeleniyor';

  @override
  String get emojiInfoPrivateCommunity => 'Özel topluluk';

  @override
  String get emojiInfoVerifiedCommunity => 'Onaylı topluluk';

  @override
  String get emojiInfoAddToFavorites => 'Favorilere ekle';

  @override
  String get emojiInfoRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get emojiFrequentlyUsed => 'Sık kullanılanlar';

  @override
  String get emojiTabGifs => 'GIF\'ler';

  @override
  String get emojiTabMedia => 'Medya';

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
      'Bir GIF\'i sabitleyerek burada görmesini sağla.';

  @override
  String get gifPickerTrending => 'Popüler GIF\'ler';

  @override
  String get gifPickerNoResultsTitle => 'Arama sonucu bulunamadı';

  @override
  String get gifPickerNoResultsDescription => 'Başka bir arama terimi deneyin';

  @override
  String get gifPickerLoadFailedTitle => 'GIF\'ler Yüklenemedi';

  @override
  String get gifPickerLoadFailedBody =>
      'Bağlantınızı kontrol edin ve tekrar deneyin.';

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
    return 'Plutonium ile $communityCount adet topluluktan $emojiCount adet kilidini açın.';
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
      'Çıkartmaları burada kullanmak için çıkartması olan bir topluluğa katılın.';

  @override
  String get stickerPickerEmptyHereTitle => 'Kullanılabilir çıkartma yok';

  @override
  String get stickerPickerEmptyHereBody =>
      'Bu sohbette kullanılabilir çıkartma yok.';

  @override
  String get stickerPickerNoResultsTitle => 'Çıkartma bulunamadı';

  @override
  String get stickerPickerNoResultsBody => 'Farklı bir arama terimi deneyin.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium ile $communityCount içinden $stickerCount kullanın.';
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
    return '$productName uygulamasından ayrılmak üzeresiniz';
  }

  @override
  String get externalLinkWarningDescription =>
      'Harici bağlantılar tehlikeli olabilir. Lütfen dikkatli olun.';

  @override
  String get externalLinkWarningDestinationUrl => 'Hedef URL:';

  @override
  String get externalLinksSectionTitle => 'Harici Bağlantılar';

  @override
  String get externalLinksSectionDescription =>
      'Harici bağlantı uyarılarının nasıl ele alınacağını yapılandırın.';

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
      'Gönderdiğiniz mesajlardaki URL\'lerden izleme parametrelerini (utm_source, fbclid, gclid gibi) otomatik olarak kaldırın. Bağlantıyı başkalarına ulaşmadan önce temizler.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Tüm harici bağlantılara güvenilsin mi?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Bu işlem, tüm harici bağlantılara güvenecek ve her alan adı için uyarıyı atlayacaktır. Mevcut güvenilir alan adlarınız değiştirilecektir. Bu daha az güvenlidir.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Tümüne güven';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Tüm bağlantılara artık güvenilmesin mi?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Harici bağlantı uyarıları tekrar gösterilecek. Güvenilen alan adlarını tek tek eklemeniz gerekecek.';

  @override
  String get externalLinkStopTrustingAllAction => 'Tümüne güvenmeyi kapat';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tüm harici bağlantılar güvenilir kabul edilir. Uyarı gösterilmez.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count güvenilen alan adınız var. Harici bağlantıları ziyaret ederken kutuyu işaretleyerek daha fazlasını ekleyin.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Etkinleştirildiğinde, harici bağlantı uyarısı gösterilmeyecektir. Bu daha az güvenlidir.';

  @override
  String get imageFileTooLarge =>
      'Görüntü dosyası çok büyük. Lütfen 10 MB\'tan küçük bir dosya seçin.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animasyonlu avatarlar Plutonium gerektirir';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animasyonlu bannerlar Plutonium gerektirir';

  @override
  String get animatedAvifNotSupported => 'Animasyonlu AVIF Desteklenmiyor';

  @override
  String get animatedAvifNotSupportedBody =>
      'Animasyonlu AVIF dosyalarını kırpma ve döndürme henüz desteklenmiyor. Devam ederseniz, orijinal biçiminde yüklenecektir.';

  @override
  String get uploadAsIs => 'Olduğu Gibi Yükle';

  @override
  String get croppingAnimatedNotSupported =>
      'Animasyonlu görüntüleri kırpma henüz desteklenmiyor. Orijinal yükleme kullanılacaktır.';

  @override
  String get cropAvatar => 'Avatarı kırp';

  @override
  String get cropBanner => 'Banner\'ı kırp';

  @override
  String get skip => 'Atla';

  @override
  String get crop => 'Kırp';

  @override
  String get cropTouchHint =>
      'Yakınlaştırmak için iki parmakla sıkıştırın, konumlandırmak için sürükleyin';

  @override
  String get cropMouseHint =>
      'Boyutlandırmak için köşeleri, taşımak için içini sürükleyin';

  @override
  String get changeYourFluxerTag => 'Kullanıcı adınızı değiştirin';

  @override
  String get fluxerTagDescriptionBase =>
      'Kullanıcı adları yalnızca harf (a-z, A-Z), rakam (0-9) ve alt çizgi içerebilir. Kullanıcı adlarında büyük/küçük harf duyarlılığı yoktur.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Kullanıcı adları yalnızca harfleri (a-z, A-Z), sayıları (0-9) ve alt çizgileri içerebilir. Kullanıcı adları büyük/küçük harfe duyarlı değildir. #0000 ile #9999 arasında istediğiniz 4 haneli bir etiket seçebilirsiniz.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Kullanıcı adları yalnızca harfleri (a-z, A-Z), sayıları (0-9) ve alt çizgileri içerebilir. Kullanıcı adları büyük/küçük harfe duyarlı değildir. #0001 ile #9999 arasında istediğiniz 4 haneli bir etiket seçebilirsiniz.';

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
    return 'Kullanıcı Adı $username#$discriminator zaten alınmış. Devam etmek, ayırt edicinizi otomatik olarak yeniden oluşturacaktır.';
  }

  @override
  String get customTagIsTemporary => 'Özel Etiket Geçicidir';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Özel 4 haneli etiketin yalnızca Plutonium aboneliğin aktif olduğu sürece kullanılabilir. Aboneliğinin süresi $date tarihinde dolduğunda, 3 günlük ek sürenin ardından etiketin rastgele atanan bir numaraya geri döner.';
  }

  @override
  String get customTagTemporaryBody =>
      'Özel 4 haneli etiketin yalnızca Plutonium aboneliğin aktif olduğu sürece kullanılabilir. Aboneliğinin süresi dolduğunda, 3 günlük ek sürenin ardından etiketin rastgele atanan bir numaraya geri döner.';

  @override
  String get iUnderstandContinue => 'Anladım, Devam Et';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Bu Kullanıcı Adı\'i kaydederseniz, Plutonium aboneliğiniz sona erdiğinde özel 4 haneli etiketiniz rastgele bir sayıya geri dönecektir. Aboneliğiniz yenilenmezse, etiketin değişmesinden önce 3 günlük bir ek süreniz olacaktır.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Özel 4 haneli etiketiniz (#$discriminator) Plutonium aboneliğiniz aktifken aktiftir. Aboneliğiniz sona ererse veya 3 günlük bir ek süreden sonra yenilenmezse, etiketiniz rastgele bir sayıya geri dönecektir.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '4 haneli etiketini özelleştir veya kullanıcı adını değiştirirken onu koru';

  @override
  String get fluxerTagUpdated => 'Kullanıcı adı güncellendi';

  @override
  String get fluxerTagUpdateFailed =>
      'Kullanıcı Adı güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get continueAction => 'Devam et';

  @override
  String get profileCustomizationTitle => 'Profil özelleştirme';

  @override
  String get profileCustomizationDescription =>
      'Profil görünümünüzü düzenleyin ve canlı önizlemesini görün';

  @override
  String get usernameLabel => 'Kullanıcı adı';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Kullanıcı adınızı değiştirmek için hesabınızı sahiplenin';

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
    return 'Özel etiketiniz (#$discriminator), Plutonium aboneliğinize bağlıdır ve süresi dolarsa rastgele bir etikete geri dönecektir.';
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
  String get removeAvatar => 'Profil fotoğrafını kaldır';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Önerilen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner\'ı değiştir';

  @override
  String get removeBanner => 'Banner\'ı kaldır';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Vurgu rengi';

  @override
  String get accentColorDescription =>
      'Profilinizdeki kenarlık ve banner rengini özelleştirir';

  @override
  String get aboutMeLabel => 'Hakkımda';

  @override
  String get aboutMeHelperText =>
      'Bağlantı, emoji ve Markdown kullanabilirsiniz.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Rozetler';

  @override
  String get profileBadgesSettingsDescription =>
      'Profilinizde başkalarının hangi rozetleri göreceğini seçin.';

  @override
  String get profileBadgesSettingsEmpty => 'Henüz hiç rozetiniz yok.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Rozetleriniz yüklenemedi.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Profilinizde $badgeLabel göster';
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
      'Yalnızca Visionary rozetiniz görünür olduğunda ve abonelik olarak maskelenmediğinde gösterilir.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium Rozeti Gizliliği';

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
      'Visionary rozetini normal abonelik olarak göster';

  @override
  String get hideVisionaryIdBadge => 'Visionary kimlik rozetini gizle';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary Kimlik Rozetini Gizle (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Visionary kimlik rozetinizi kaldırın';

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
      'JPEG, PNG, WebP. Maksimum 10MB. Önerilen: 512×512px. Animasyonlu avatarlar (GIF) Plutonium gerektirir.';

  @override
  String get bannerPlutoniumUpsell =>
      'Profilini öne çıkarmak için statik veya animasyonlu bir banner görseliyle özelleştir.';

  @override
  String get getPlutonium => 'Plutonium Al';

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
    return '$productName üyeliği başlangıcı';
  }

  @override
  String get unclaimedAccountTitle => 'Sahiplenilmemiş hesap';

  @override
  String get unclaimedAccountDescription =>
      'Hesabın henüz talep edilmedi. E-posta ve şifre olmadan erişimi kaybedebilirsin. Hesabını güvence altına almak için hemen talep et.';

  @override
  String get claimAccount => 'Hesabı sahiplen';

  @override
  String get profileTypeLabel => 'Profil türü';

  @override
  String get profileTypeGlobal => 'Genel profil';

  @override
  String get profileTypeGuildDescription =>
      'Topluluğa özel profilinizi düzenliyorsunuz. Bu profil yalnızca bu toplulukta görünür olacak ve genel profilinizin yerine geçecektir.';

  @override
  String get communityNicknameLabel => 'Topluluk takma adı';

  @override
  String get perGuildPremiumUpsellText =>
      'Toplulukları özelleştirmek için Plutonium gerekir. Topluluk takma adı ve zamirleri herkes için ücretsizdir.';

  @override
  String get avatarModeInherit => 'Genel profili kullan';

  @override
  String get avatarModeCustom => 'Özel görsel kullan';

  @override
  String get avatarModeUnset => 'Gösterme';

  @override
  String get profileSavedToast => 'Profil güncellendi';

  @override
  String get sudoTitle => 'Kimliğini Doğrula';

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
      'Doğrulama başarısız. Lütfen tekrar deneyin.';

  @override
  String get sudoWrongPassword => 'Şifre yanlış. Tekrar dene.';

  @override
  String get sudoEmailCodeSend => 'Bana e-postayla kod gönder';

  @override
  String get sudoEmailCodeSent =>
      'E-posta adresinize 6 haneli bir kod gönderdik.';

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
      'Farklı bir hesapta oturum açtın. Burada kullandığın hesapla oturum aç.';

  @override
  String get sudoPasskeyUnavailable =>
      'Bu sunucunun geçiş anahtarları bu uygulamada çalışmaz. Kimlik doğrulama uygulamanı veya bir yedek kodu kullan ya da web\'de onayla.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Bu uygulama Linux üzerinde geçiş anahtarlarını kullanamaz. Bu işlemi bunun yerine web üzerinden veya başka bir cihazda onaylayın.';

  @override
  String get securityAccountTitle => 'Hesap';

  @override
  String get securityAccountDescription =>
      'E-posta, şifre ve hesap ayarlarını yönet';

  @override
  String get securitySectionTitle => 'Güvenlik';

  @override
  String get securitySectionDescription =>
      'Hesabını iki aşamalı kimlik doğrulama ve geçiş anahtarlarıyla koru';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Hesabını iki aşamalı kimlik doğrulamayla koru';

  @override
  String get securityLoginEmailSectionTitle => 'E-posta Ayarları';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName\'a giriş yapmak için kullandığın e-posta adresini yönet';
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
  String get securityLoginCurrentPasswordLabel => 'Mevcut Şifre';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Son değiştirilme: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Son değiştirilme: Hiçbir zaman';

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
  String get passwordChangeSubmit => 'Şifreni değiştir';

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
      'E-posta adresinizi değiştirmeden önce kimliğinizi doğrulamak için doğrulama kodları göndereceğiz.';

  @override
  String get emailChangeStart => 'Başla';

  @override
  String get emailChangeVerifyOriginalTitle => 'Mevcut E-postayı Doğrula';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Mevcut e-posta adresinize gönderilen doğrulama kodunu girin.';

  @override
  String get emailChangeNewEmailTitle => 'Yeni e-posta adresini girin';

  @override
  String get emailChangeNewEmailDescription =>
      'Kullanmak istediğiniz yeni e-posta adresini girin.';

  @override
  String get emailChangeNewEmailLabel => 'Yeni e-posta';

  @override
  String get emailChangeNewEmailSubmit => 'Doğrulama kodu gönder';

  @override
  String get emailChangeVerifyNewTitle => 'Yeni E-postayı Doğrula';

  @override
  String get emailChangeVerifyNewDescription =>
      'Yeni e-posta adresinize gönderilen doğrulama kodunu girin.';

  @override
  String get emailChangeSuccess => 'E-posta değiştirildi';

  @override
  String get emailChangeInvalidCode => 'Geçersiz veya süresi dolmuş kod';

  @override
  String get resend => 'Tekrar gönder';

  @override
  String resendCountdown(int seconds) {
    return 'Yeniden Gönder (${seconds}s)';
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
  String get securityTfaSectionTitle => 'İki aşamalı kimlik doğrulama';

  @override
  String get securityTfaSectionDescription =>
      'Hesabınıza ek bir güvenlik katmanı ekleyin';

  @override
  String get securityTfaAuthenticatorApp => 'Kimlik Doğrulama Uygulaması';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'İki aşamalı kimlik doğrulama açık';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'İki aşamalı kimlik doğrulama kodları oluşturmak için bir kimlik doğrulayıcı uygulama kullanın';

  @override
  String get securityTfaBackupCodes => 'Yedek kodlar';

  @override
  String get securityTfaBackupCodesDescription =>
      'Hesap kurtarma yedek kodlarınızı görüntüleyin ve yönetin';

  @override
  String get securityTfaViewCodes => 'Kodları görüntüle';

  @override
  String get securityPasskeysSectionTitle => 'Geçiş anahtarları';

  @override
  String get securityPasskeysSectionDescription =>
      'Şifresiz oturum açma ve iki aşamalı kimlik doğrulama için geçiş anahtarlarını kullan';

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
    return 'Son kullanma: $date';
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
  String get securityPasskeyNameHint => 'örn. YubiKey, iPhone, iş bilgisayarı';

  @override
  String get securityClaimTitle => 'Güvenlik özellikleri';

  @override
  String get securityClaimDescription =>
      'İki aşamalı kimlik doğrulama ve geçiş anahtarları gibi güvenlik özelliklerine erişmek için hesabınızı sahiplenin.';

  @override
  String get securityVerifyEmailRequired =>
      'İki aşamalı kimlik doğrulamayı veya geçiş anahtarı ayarlamadan önce e-posta adresinizi doğrulamanız gerekir.';

  @override
  String get totpEnableTitle => 'Kimlik Doğrulama Uygulaması Kurulumu';

  @override
  String get totpEnableDescription =>
      'İki aşamalı kimlik doğrulama kodları oluşturmak için QR kodunu kimlik doğrulama uygulamanızla tarayın.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Kimlik doğrulama uygulamanızdan 6 haneli kodu girin';

  @override
  String get totpEnableSuccess =>
      'İki aşamalı kimlik doğrulama etkinleştirildi';

  @override
  String get totpDisableTitle => 'Kimlik doğrulayıcı uygulamayı kaldır';

  @override
  String get totpDisableDescription =>
      'İki aşamalı kimlik doğrulamayı devre dışı bırakmak için kimlik doğrulama uygulamanızdan 6 haneli kodu girin.';

  @override
  String get totpDisableSuccess =>
      'İki aşamalı kimlik doğrulama devre dışı bırakıldı';

  @override
  String get backupCodesTitle => 'Yedek kodlar';

  @override
  String get backupCodesWarning =>
      'Kimlik doğrulama uygulamanıza erişimi kaybederseniz ve bu kodlara sahip değilseniz, hesabınızdan kalıcı olarak engellenirsiniz. Şimdi indirin veya kopyalayın ve güvenli bir yere saklayın.';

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
      'Hesabını geçici olarak devre dışı bırak. Daha sonra tekrar oturum açarak hesabını yeniden etkinleştirebilirsin.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Hesabınızı ve kişisel verilerinizi silin. Mesajlarınızı da silebilirsiniz.';

  @override
  String get dangerZoneDeleteIntro =>
      'Hesabınız, profiliniz ve kişisel verileriniz silinir. Silmediğiniz mesajlar, adınız veya profiliniz olmadan gönderdiğiniz yerde kalır.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Mesajlarımı da sil';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'DM\'lerde, grup DM\'lerinde ve topluluklarda gönderdiğiniz tüm mesajları hesabınızla birlikte siler.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Verilerinizin bir kopyasını saklamak için önce $privacyDashboard bölümünden dışa aktarma isteyin.';
  }

  @override
  String get dangerZoneDeleteLater => '14 gün içinde sil';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Bu 14 gün içinde giriş yaparak işlemi iptal edebilirsin.';

  @override
  String get dangerZoneDeleteSchedule => 'Silmeyi planla';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Hesabın bu sunucunun bekleme süresinden sonra silinir. Bu süre bitmeden giriş yaparsan silme işlemi iptal edilir.';

  @override
  String get dangerZoneDeleteNow => 'Şimdi sil';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Hesabınız şimdi silinsin mi?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Hesabınız hemen silinir ve geri getirilemez.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Plutonium aboneliğiniz Apple tarafından faturalandırılıyor. Hesabınızı silmek aboneliği iptal etmez, bu yüzden önce App Store\'da iptal edin.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Plutonium aboneliğiniz Google Play tarafından faturalandırılıyor. Hesabınızı silmek aboneliği iptal etmez, bu yüzden önce Google Play\'de iptal edin.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Hesabınızı devre dışı bırakmak sizi tüm oturumlardan çıkaracaktır. Tekrar giriş yaparak hesabınızı istediğiniz zaman yeniden etkinleştirebilirsiniz.';

  @override
  String get dangerZoneDeleteTitle => 'Hesabı sil';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Hesap silinemiyor';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Bu toplulukların sahibisiniz. Hesabınızı silmeden önce her birini silin veya başka bir üyeye devredin.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Ayarlarını açmak için bir topluluğa dokunun. “Topluluğu sil” en alttadır. Topluluğu devretmek için “Üyeler” bölümünü açın, bir üyeye dokunun, profilindeki üç noktaya dokunun ve “Sahipliği devret” seçeneğini seçin.';

  @override
  String get claimAccountTitle => 'Hesabınızı sahiplenin';

  @override
  String get claimAccountDescription =>
      'E-posta ve şifre ekleyerek hesabını sahiplen. Bitirmeden önce e-postanı onaylamak için bir doğrulama kodu göndereceğiz.';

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
      'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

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
      other: '$count dakika içinde',
      one: '1 dakika içinde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat içinde',
      one: '1 saat içinde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün içinde',
      one: '1 gün içinde',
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
    return 'Bu uygulamalara $productName hesabınıza erişim izni verilmiştir.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Yetkili uygulama yok';

  @override
  String get authorizedAppsEmptyDescription =>
      'Hesabınıza erişmesi için henüz hiçbir uygulamaya yetki vermediniz.';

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
    return 'Bu uygulamanın erişimini iptal etmek istediğinizden emin misiniz $appName? Bu uygulama artık hesabınıza erişemeyecek.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Temel profil bilgilerinize (kullanıcı adı, avatar vb.) erişme';

  @override
  String get authorizedAppsScopeEmail => 'E-posta adresinizi görüntüleyin';

  @override
  String get authorizedAppsScopeGuilds =>
      'Üyesi olduğunuz toplulukları görüntüleyin';

  @override
  String get authorizedAppsScopeConnections =>
      'Bağlı hesaplarınızı görüntüleyin';

  @override
  String get authorizedAppsScopeBot =>
      'İstenen izinlerle bir topluluğa bot ekleme';

  @override
  String get authorizedAppsScopeAdmin => 'Yönetici uç noktalarına erişin';

  @override
  String get applicationsTitle => 'Uygulamalar';

  @override
  String get applicationsCreate => 'Uygulama oluştur';

  @override
  String get applicationsCreateSubmit => 'Oluştur';

  @override
  String get applicationsCreateClaimTooltip =>
      'Uygulama oluşturmak için hesabınızı sahiplenin.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Belgeleri oku ($domain)';
  }

  @override
  String get applicationsLoadError => 'Uygulamalar yüklenemedi';

  @override
  String get applicationsLoadErrorDescription =>
      'Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get applicationsEmptyTitle => 'Henüz uygulama yok';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName ile başlamak için ilk uygulamanızı oluşturun.';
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
      'Tekrar deneyin veya uygulamalar listesine geri dönün.';

  @override
  String get applicationsId => 'Uygulama kimliği';

  @override
  String get applicationsCopyId => 'Kimliği kopyala';

  @override
  String get applicationsSecretsTitle => 'Gizli anahtarlar ve belirteçler';

  @override
  String get applicationsSecretsDescription =>
      'Bunları güvende tutun. Yeniden oluşturmak mevcut entegrasyonları bozacaktır.';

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
      'Yeniden oluşturmak mevcut gizli anahtarı geçersiz kılar. Eski değeri kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Yeniden oluşturmak mevcut belirteci geçersiz kılar. Eski değeri kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsClientSecretRegenerated =>
      'İstemci gizli anahtarı yeniden oluşturuldu. Eski gizli anahtarı kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot belirteci yeniden oluşturuldu. Eski belirteci kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsRegenerateFailed => 'Gizli anahtar yenilenemedi';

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
      'Botunuzun avatarı, etiketi ve zengin profil detayları.';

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
      'Kapsamlar ve izinlerle bir yetkilendirme URL\'si oluşturun.';

  @override
  String get applicationsScopes => 'Kapsamlar';

  @override
  String get applicationsRedirectUri => 'Yönlendirme URI\'si';

  @override
  String get applicationsSelectRedirectUri => 'Yönlendirme URI\'si seçin';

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
      'Kapsamları seçin (ve gerekirse yönlendirme URI\'sini)';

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
    return '$name uygulamasını silmek istediğinizden emin misiniz? Bu eylem geri alınamaz. Bot kullanıcısı dahil olmak üzere ilgili tüm veriler kalıcı olarak silinecektir.';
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
      'Hesabınız için uygulama ve bot oluşturun ve yönetin';

  @override
  String get applicationsSearchInfoDescription =>
      'Uygulama temel bilgilerini ve yönlendirme URI\'lerini düzenle';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Bot avatarını, etiketini, biyografisini, banner\'ını ve arkadaşlık isteği davranışını düzenle';

  @override
  String get applicationsSearchOauthDescription =>
      'Kapsamlar, yönlendirmeler ve bot izinleriyle bir yetkilendirme URL\'si oluşturun';

  @override
  String get applicationsSearchSecretsDescription =>
      'İstemci gizli anahtarlarını ve bot belirteçlerini görüntüleyin ve yeniden oluşturun';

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
  String get blockedUsersEmptyDescription => 'Henüz kimseyi engellemediniz.';

  @override
  String get blockedUsersLoadError => 'Engellenen Kullanıcılar Yüklenemedi';

  @override
  String get blockedUsersUnblock => 'Engeli kaldır';

  @override
  String get blockedUsersUnblockTitle => 'Kullanıcının engelini kaldır';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Kullanıcının engelini kaldırmak istediğinizden emin misiniz $username?';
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
  String get userProfileRetry => 'Tekrar Dene';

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
    return '$productName Vizyoner';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Vizyoner $date tarihinden beri';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Vizyoner Kimliği #$sequence';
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
    return '$username kişisini engellediniz. Onları engelini kaldırmadığınız sürece mesaj gönderemezsiniz.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Engeli kaldır';

  @override
  String get userProfileOpenDm => 'DM aç';

  @override
  String get userProfileNoteTitle => 'Not';

  @override
  String get userProfileNoteVisibility => '(yalnızca siz görebilirsiniz)';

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
    return 'Henüz rol yok. Rolleri $rolesSettingsPath bölümünden ekleyin';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Kullanılabilir rol yok';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Şu anda bu toplulukta atayabileceğin rol bulunmuyor ancak yeni bir rolü $rolesSettingsPath adresinde oluşturabilirsin.';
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
    return 'Zaman diliminizi bir kez ayarlayın, böylece yaz saati uygulaması değiştiğinde $productName UTC ofsetinizi güncel tutabilsin. Diğer kişiler yalnızca UTC ofsetinizi görebilir, tam zaman dilimi tanımlayıcınızı değil.';
  }

  @override
  String get profileLocalTimeEditButton => 'Profil yerel saatini düzenle';

  @override
  String get profileLocalTimeTimezoneLabel => 'Saat dilimi';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Profil yerel saatiniz için UTC ofsetinizi hesaplarken $productName uygulamasının kullanacağı zaman dilimini seçin.';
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
    return 'Profil yerel saatinizi paylaşmayı seçtiğinizde diğer kişiler yalnızca mevcut UTC ofsetinizi görebilir. $timezoneIdentifierExample gibi tam zaman dilimi tanımlayıcınızı görmezler. $productName, bu tanımlayıcıyı yalnızca yaz saati değiştiğinde ofsetin otomatik olarak güncellenebilmesi için saklar.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Herkes';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Profilinizin tamamını görüntüleyebilen herkesin yerel saatinizi görmesine izin verin';

  @override
  String get profileLocalTimePrivacyFriends => 'Arkadaşlar';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Arkadaşlarınızın yerel saatinizi görmesine izin ver';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Topluluk üyeleri';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Üyesi olduğunuz topluluklardaki üyelerin yerel saatinizi görmesine izin ver';

  @override
  String get userProfileSameTimeAsYou => 'Sizinle aynı saat diliminde';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Sizden $duration ileride';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Sizden $duration geride';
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
  String get userProfileViewMainProfile => 'Ana Profili Görüntüle';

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
    return '$username kişisini engellemek istediğinizden emin misiniz?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Kullanıcının engelini kaldır';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$username kişisinin engelini kaldırmak istediğinizden emin misiniz?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$username kişisini arkadaşlıktan çıkarmak istediğinizden emin misiniz?';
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
    return '$username kişisini atmak istediğinizden emin misiniz? Yeni bir davetle tekrar katılabilir.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Sürenin kaldırılmasını onayla?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Süreyi kaldırmak, $username kullanıcısının tekrar mesaj göndermesine, tepki vermesine ve sesli kanallara katılmasına izin verecektir.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Sahipliği devret?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Bu topluluğun sahipliğini $username kullanıcısına mı devrediyorsunuz? Bu geri alınamaz ve tüm sahip ayrıcalıklarınızı kaybedersiniz.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username engelle';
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
  String get userProfileBanReasonHint => 'Yasaklama nedenini girin';

  @override
  String get userProfileBanSubmit => 'Üyeyi yasakla';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username süresi doldu';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Zaman aşımı süresi';

  @override
  String get userProfileTimeoutSubmit => 'Üyenin süresini doldur';

  @override
  String get userProfileNicknameLabel => 'Takma ad';

  @override
  String get userProfileNicknameHint => 'Takma ad girin';

  @override
  String get userProfileNicknameSave => 'Kaydet';

  @override
  String userProfileKickSuccess(String username) {
    return '$username atıldı';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username engellendi';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username süresi doldu';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username için süre kaldırıldı';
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
      other: '$count people are typing...',
      one: '$count person is typing...',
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
    return 'Merhaba, $username! Aramıza hoş geldin.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Merhaba, $username! Hazır olduğunda katılabilirsin.';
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
      other: '${count}d',
      one: '1d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}s',
      one: '1s',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}g',
      one: '1g',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}a',
      one: '1a',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}y',
      one: '1y',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Cihazlarım';

  @override
  String get linkedDevicesDescription =>
      'Hesabına giriş yapmış tüm cihazları gör. Tanımadığın oturumları kapat.';

  @override
  String get linkedDevicesCurrentDevice => 'Mevcut cihaz';

  @override
  String get linkedDevicesOtherDevices => 'Diğer cihazlar';

  @override
  String get linkedDevicesEnterSelection => 'Seçim Moduna Gir';

  @override
  String get linkedDevicesExitSelection => 'Seçim Modundan Çık';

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
          'Bu işlem, seçilen cihazların hesabından çıkış yapmasını sağlar. O cihazlarda tekrar oturum açman gerekecek.',
      one:
          'Bu işlem, seçilen cihazın hesabından çıkış yapmasını sağlar. O cihazda tekrar oturum açman gerekecek.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Bu, seçilen cihazları hesabından çıkaracaktır. O cihazlarda tekrar giriş yapman gerekecek.';

  @override
  String get linkedDevicesSignOutConfirm => 'Devam et';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Çıkış yapılan tüm cihazlarda tekrar oturum açman gerekecek';

  @override
  String get linkedDevicesLoadErrorTitle => 'Ağ hatası';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Zaman-mekan sürekliliğine bağlanmakta sorun yaşıyoruz. Lütfen bağlantını kontrol et ve tekrar dene.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cihazlar kapatıldı',
      one: 'Cihaz kapatıldı',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Çıkış yapılamadı. Tekrar dene.';

  @override
  String get linkedDevicesUnknownOs => 'Bilinmeyen İşletim Sistemi';

  @override
  String get linkedDevicesUnknownPlatform => 'Bilinmeyen Platform';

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
    return 'Yavaş mod $durationLabel olarak ayarlandı, ancak siz muafsınız.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Yavaş mod $durationLabel olarak ayarlandı. Başka bir mesaj göndermeden önce bekleyin.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Bu kanal için yavaş mod $durationLabel olarak ayarlandı.';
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
  String get channelNoSendPermissionHint => 'Bu kanalda mesaj gönderemezsiniz.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName ekibinden sistem duyuruları. Buradan yanıt veremezsiniz.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Bu toplulukta mesajlaşma geçici olarak duraklatıldı.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Zaman aşımındasınız. Zaman aşımı süresi dolana kadar mesajlaşma, tepkiler ve sesli iletişim duraklatıldı.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Bu toplulukta mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Bu toplulukta mesaj göndermek için e-postanızı doğrulamanız gerekiyor.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Bu toplulukta mesaj göndermek için hesabınız çok yeni.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Mesaj gönderebilmek için bu topluluğa yeterince uzun süredir üye değilsiniz.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-postayı doğrula';

  @override
  String get accountLimitedNotice =>
      'Hesabınızda mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postanıza göz atın, sizi tek bir kısa adım bekliyor.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS\'im gitmedi';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail adresine e-posta gönderin, ekibimizden biri hesabınızı inceleyecek. Size gönderdiğimiz e-postayı da yanıtlayabilirsiniz.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Bulunduğunuz ülke';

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
  String get chatAttachmentDropToUpload =>
      'Yüklemek için dosyaları buraya sürükle';

  @override
  String get chatAttachmentDropToSend =>
      'Şimdi göndermek için dosyaları buraya sürükle';

  @override
  String get voiceMessageTitle => 'Sesli mesaj';

  @override
  String get voiceMessageHoldHint =>
      'Kaydetmek için basılı tutun. Silmek için sürükleyin, kilitlemek için yukarı kaydırın veya göndermek için bırakın.';

  @override
  String get voiceMessageDiscard => 'Sesli mesajı sil';

  @override
  String get voiceMessageSend => 'Sesli mesaj gönder';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kayıt başlatılamıyor. Mikrofon erişimine izin verin.';

  @override
  String get voiceMessageMicInUse =>
      'Sesli mesaj kaydetmek için sesli aramadan ayrıl.';

  @override
  String get voiceMessageRecordingFailed =>
      'Kayıt başarısız oldu. Tekrar deneyin.';

  @override
  String get voiceMessageSendFailed =>
      'Sesli mesaj gönderilemedi. Tekrar deneyin.';

  @override
  String get voiceMessagePlay => 'Oynat';

  @override
  String get voiceMessagePause => 'Duraklat';

  @override
  String get voiceMessageSeekForward => 'Sesli mesajı ileri sar';

  @override
  String get voiceMessageSeekBackward => 'Geri sar';

  @override
  String get chatAttachmentEditTitle => 'Eki düzenle';

  @override
  String get chatAttachmentFilenameLabel => 'Dosya adı';

  @override
  String get chatAttachmentDescriptionLabel => 'Açıklama';

  @override
  String get chatAttachmentDescriptionHint => 'İsteğe bağlı alt metin';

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
    return 'Bu eki kaydetmek için $productName uygulamasının fotoğraf kütüphanenize erişmesi gerekiyor.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Ek sona erdi';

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
      other: '($count satır) Daralt',
      one: '($count satır) Daralt',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count satır) Göster',
      one: '($count satır) Göster',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count satır gizle)',
      one: '($count satır gizle)',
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
  String get matureMediaMinorLockedLabel =>
      'Hassas medya hesabınız için gizlidir.';

  @override
  String get matureContentTitle => 'Yetişkinlere uygun içerik';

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
      'Bu sesli kanal yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureLinkChannelBody =>
      'Bu bağlantı kanalı yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureCommunityUnavailableBody =>
      'Bu yetişkinlere özel topluluk hesabınız için kullanılamıyor.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Tarayıcında $webAddress adresinden veya masaüstü uygulamasından yaş kısıtlamalı toplulukları ve kanalları aç. Bunu yapana kadar bu topluluklar ve kanallar iOS uygulamasında gizli kalır.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Bu yetişkinlere özel kategori hesabınız için kullanılamıyor.';

  @override
  String get matureChannelUnavailableBody =>
      'Bu yetişkinlere özel kanal hesabınız için kullanılamıyor.';

  @override
  String get matureContentAppLockedBody =>
      'iPhone ve iPad\'de 18+ içerik kapalı. 18+ olarak işaretlenmiş toplulukları ve kanalları burada görüntülemek için Fluxer\'ı web\'de veya masaüstünde açın, ayarlarınızda “Gizlilik” bölümüne gidin ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini açın.';

  @override
  String get matureMessageHiddenPreview => '18+ kanalındaki mesaj';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer bu hesapta kullanılamıyor';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Account\'unuzun paylaştığı yaş aralığı 13\'ün altında. Fluxer yalnızca 13 yaş ve üzerindeki kişiler içindir.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Google Hesabının paylaştığı yaş aralığı 13\'ün altında. Fluxer yalnızca 13 yaş ve üzeri kişiler içindir.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Apple Hesabındaki yaş aralığı 18\'in altında olduğu için yetişkin içerikleri kapalı kalır. Yaş aralığı bu cihazda kalır ve Fluxer\'a gönderilmez.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Google Hesabındaki yaş aralığı 18\'in altında olduğu için yetişkin içerikleri kapalı kalır. Yaş aralığı bu cihazda kalır ve Fluxer\'a gönderilmez.';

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
      'Diğerlerinden gelen direkt mesajlar';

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
      'Burada “Göster” seçeneğini seçmek için Fluxer\'ı web\'de veya masaüstünde açın, ayarlarınızda “Gizlilik” bölümüne gidin ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini açın.';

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
    return 'Harici hesapları ve alan adlarını $productName profilinize bağlayın. Doğrulanmış bağlantılar profilinizde başkalarının görebilmesi için görüntülenecektir.';
  }

  @override
  String get connectionsEmptyTitle => 'Henüz bağlantı yok';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Bluesky hesabınızı bağlayın veya alan adı sahipliğini doğrulayın, böylece profilinizde görüntülenebilir.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Alan adı sahipliğini doğrulayın, böylece profilinizde görüntülenebilir.';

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
  String get connectionConnectBluesky => 'Bluesky ile Bağlan';

  @override
  String get connectionContinue => 'Devam et';

  @override
  String get connectionVerifyTitle => 'Bağlantıyı doğrula';

  @override
  String get connectionVerifyInstructions =>
      'Alan adı sahipliğini kanıtlamak için aşağıdaki kaydı kullanın.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT kaydı';

  @override
  String get connectionDnsHostLabel => 'Ana bilgisayar';

  @override
  String get connectionDnsValueLabel => 'Değer';

  @override
  String get connectionCopyHost => 'Sunucuyu kopyala';

  @override
  String get connectionCopyValue => 'Değeri kopyala';

  @override
  String get connectionCopied => 'Kopyalandı!';

  @override
  String get connectionTokenFileTitle => 'Belirteç dosyasını sun';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification** dosyasını indirip **.well-known** klasörünüze yerleştirin, böylece alan adını doğrulayabiliriz.';

  @override
  String get connectionTokenFileDownload =>
      'fluxer-verification dosyasını indir';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Dosya, **$dnsUrl** adresinden alacağımız doğrulama token\'ını içerir.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification\'ı kaydet';

  @override
  String get connectionVerifyButton => 'Doğrula';

  @override
  String get connectionBack => 'Geri';

  @override
  String get connectionEditTitle => 'Bağlantıyı düzenle';

  @override
  String get connectionEditDescription =>
      'Bu bağlantıyı profilinizde kimlerin görebileceğini seçin.';

  @override
  String get connectionVisibilityEveryone => 'Herkes';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Bu bağlantıyı profilinizde herkesin görmesine izin ver';

  @override
  String get connectionVisibilityFriends => 'Arkadaşlar';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Arkadaşlarınızın bu bağlantıyı görmesine izin ver';

  @override
  String get connectionVisibilityCommunityMembers => 'Topluluk üyeleri';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Üyesi olduğunuz topluluklardaki üyelerin bu bağlantıyı görmesine izin ver';

  @override
  String get connectionRemoveTitle => 'Bağlantıyı kaldır';

  @override
  String get connectionRemoveDescription =>
      'Bu bağlantıyı kaldırmak istediğinizden emin misiniz? Bu işlem geri alınamaz.';

  @override
  String get connectionRemoveConfirm => 'Kaldır';

  @override
  String get connectionsLoadError => 'Bağlantılar yüklenemedi';

  @override
  String get connectionsReorderError => 'Sıralama güncellenemedi';

  @override
  String get connectionInitiateFailed =>
      'Doğrulama başlatılamadı. Tekrar deneyin.';

  @override
  String get connectionVerifyFailed =>
      'Doğrulanamadı. DNS kaydınızı kontrol edin ve tekrar deneyin.';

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
  String get connectionEnterHandle => 'Bir Bluesky kullanıcı adı girin.';

  @override
  String get connectionEnterDomain => 'Bir alan adı girin.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Profilinizde görüntülemek için hesaplarınızı bağlayın veya alan adı sahipliğini doğrulayın.';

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
    return '$providerName tarayıcında açılır. Hesabını bağlamak için orada oturum aç.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return '$providerName yetkilendirmesi başlatılamadı.';
  }

  @override
  String get connectionUnavailable => 'Artık kullanılabilir değil';

  @override
  String get lookAndFeelThemeSectionTitle => 'Tema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Sistem, koyu, kömür veya açık görünüm arasında seçim yapın.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Yüksek dinamik aralık';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'HDR görüntülerinin HDR özellikli monitörlerde nasıl görüntüleneceğini kontrol edin.';

  @override
  String get lookAndFeelHdrFullName => 'Tam dinamik aralık';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR görüntüleri tam parlaklık ve renk aralığında gösterin.';

  @override
  String get lookAndFeelHdrStandardName => 'Standart aralık';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR görüntüleri standart aralığa ton eşleyerek en yüksek parlaklığı azaltın.';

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
      'Temayı tüm cihazlarda senkronize et';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Etkinleştirildiğinde, tema değişiklikleri tüm cihazlarınıza eşitlenir. Devre dışı bırakıldığında, bu cihaz kendi tema ayarını kullanır.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Sistem teması, bu cihazdaki sistem tercihlerinizi izlemek için eşitlemeyi otomatik olarak devre dışı bırakır.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Material You renklerini kullan';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Temayı cihazınızın sistem renkleriyle renklendirin.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Tema hesabınıza eşitlenemedi. Lütfen tekrar deneyin.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Tema renkleri';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Bu cihaz için tema renklerini tek tek özelleştirin.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode düzenleniyor';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme Studio senkronizasyonu';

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
      'Açıkken, burada değiştirdiğiniz renkler diğer cihazlarınızdaki Theme Studio ile senkronize edilir. Kapalıyken masaüstündeki Theme Studio kendi renklerini korur.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Masaüstündeki Theme Studio renk değişiklikleri bu cihazda uygulanmayacak.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Temel renkler';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ayarlı bir sohbet duvar kağıdınız varsa bu rengi görmezsiniz.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode için tüm renkleri sıfırla';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Tema renkleri sıfırlansın mı?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Bu işlem, bu cihazda $mode için özel renk ayarlarınızı kaldırır.';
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
      'Sohbet alanındaki yazı tipi boyutunu ayarlayın.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Sohbet yazı tipi boyutu';

  @override
  String get lookAndFeelAppZoomTitle => 'Uygulama yakınlaştırma düzeyi';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Uygulamanın yakınlaştırma düzeyini ayarlayın.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Sohbet Duvar Kağıdı';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Sohbet için bir arka plan seçin. Bu, bu cihazda kalır.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Bu ayar bu cihazda kalır';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Sohbet duvar kağıdı yalnızca bu cihazda kaydedilir ve diğer cihazlarla eşitlenmez.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Varsayılan';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Özel resim';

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
      'Sohbet kanallarında mesajların nasıl görüntüleneceğini seçin.';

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
      'Arayüz öğelerini ve davranışlarını özelleştirin.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Kanal listesi yazma göstergeleri';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Bir kanalda biri yazarken kanal listesinde yazma göstergelerinin nasıl görüneceğini seçin.';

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
      'Devre dışı bırakıldığında (varsayılan), yazma göstergeleri görüntülemekte olduğunuz kanalda görünmez.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'genel';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Klavye ipuçları';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Klavye kısayolu ipuçlarının araç ipuçlarında görünüp görünmeyeceğini kontrol edin.';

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
      'Direkt mesajların topluluk kenar çubuğunda nasıl görüntüleneceğini yapılandır.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count topluluk, akı kapasitörü arızası nedeniyle geçici olarak kullanılamıyor.',
      one:
          '1 topluluk, akı kapasitörü arızası nedeniyle geçici olarak kullanılamıyor.',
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
  String get guildNotFoundTitle => 'Aradığınız topluluk bu değil.';

  @override
  String get guildNotFoundDescription =>
      'Aradığınız topluluk silinmiş olabilir veya erişim izniniz olmayabilir.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName şu anda yalnızca $productName çalışanlarına açık';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'geçici olarak kullanılamıyor';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM\'leri Klasöre Daralt';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Etkinleştirildiğinde, topluluk listesindeki okunmamış DM\'ler $productName düğmesindeki bir klasöre daraltılır. Klasörü genişletmek veya daraltmak için DM\'ler sayfasındayken $productName düğmesine tıkla.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Toplulukları son kanalınızda aç';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Bir topluluğa dokunduğunuzda doğrudan orada son görüntülediğiniz kanala gidersiniz. Kanal listesini görmek için sağa kaydırın.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanal listesi';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kanal listelerindeki sessize alınmış kanallar için okunmamış gösterge davranışını kontrol edin.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Sessize alınmış kanallarda okunmamış göstergesini göster';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Etkinleştirildiğinde, sessize alınmış kanallar sol tarafta soluk bir okunmamış göstergesi gösterir. Bahsedilenler bu ayardan bağımsız olarak görünmeye devam eder.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Şu an aktif';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Şimdi Aktif\'in uygulama genelinde nasıl görüneceğini kontrol edin.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Ana ekranda şu an aktif bölümünü göster';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Sesli sohbette aktif olan arkadaşları öne çıkarmak için ana ekranda şu an aktif bölümünü gösterin. Bir önizleme, kanal bağlamı, kimlerin zaten orada olduğunu ve hızlıca katılmanın bir yolunu göreceksiniz.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favoriler';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Uygulama genelinde favorilerin görünürlüğünü kontrol edin.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favorileri etkinleştir';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Etkinleştirildiğinde, kanalları favorilerinize ekleyebilir ve bunlar Favoriler bölümünde görünür. Devre dışı bırakıldığında, favorilerle ilgili tüm kullanıcı arayüzü öğeleri (düğmeler, menü öğeleri) gizlenir. Mevcut favorileriniz korunacaktır.';

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get favoritesEmptyTitle => 'Henüz favori yok';

  @override
  String get favoritesEmptyDescription =>
      'Kanalları sohbet başlığından yıldızlayarak burada tutun.';

  @override
  String get favoritesWelcomeTitle => 'Favorilere hoş geldiniz';

  @override
  String get favoritesWelcomeDescription =>
      'Sevdiğiniz kanallara, DM\'lere ve gruplara hızlı erişim için kişisel alanınız. Buraya eklemek için herhangi bir kanaldaki yıldıza basın.';

  @override
  String get favoritesWelcomeTip =>
      'Size göre değil mi? İstediğiniz zaman kapatın.';

  @override
  String get favoritesDisableButton => 'Favorileri devre dışı bırak';

  @override
  String get favoritesAddedToast => 'Favorilere eklendi';

  @override
  String get favoritesRemovedToast => 'Favorilerden kaldırıldı';

  @override
  String get favoritesHiddenToast => 'Favoriler gizlendi';

  @override
  String get favoritesMute => 'Favorileri sessize al';

  @override
  String get favoritesUnmute => 'Favorileri sessizden çıkar';

  @override
  String get favoritesHeaderMenu => 'Favoriler menüsü';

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
  String get favoritesRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get favoritesAddToFavorites => 'Favorilere ekle';

  @override
  String get favoritesAddToSavedMedia => 'Kayıtlı medyaya ekle';

  @override
  String get favoritesRemoveFromSavedMedia => 'Kayıtlı medyadan kaldır';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Yalnızca URL\'den kaydedilen GIF favorilerine ekle';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Yalnızca URL\'den kaydedilen GIF favorilerinden kaldır';

  @override
  String get savedMediaAddTitle => 'Kayıtlı medyaya ekle';

  @override
  String get savedMediaFormNameLabel => 'Ad';

  @override
  String get savedMediaFormNameHint => 'Harika medyam';

  @override
  String get savedMediaFormAltTextLabel => 'Alternatif metin';

  @override
  String get savedMediaFormAltTextHint => 'Medyayı açıklayın';

  @override
  String get savedMediaFormTagsLabel => 'Etiketler';

  @override
  String get savedMediaFormTagsHint => 'komik, tepki, iş';

  @override
  String get savedMediaSaveError => 'Kaydedilen medya güncellenemedi.';

  @override
  String get savedMediaNameRequired => 'Ad gerekli.';

  @override
  String get savedMediaEdit => 'Düzenle';

  @override
  String get savedMediaEditTitle => 'Kayıtlı medyayı düzenle';

  @override
  String get savedMediaDeleteTitle => 'Kayıtlı medyayı sil';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '“$name” kayıtlı medyanızdan kaldırılsın mı?';
  }

  @override
  String get savedMediaDeleteFailed => 'Kayıtlı medya silinemedi.';

  @override
  String get savedMediaSearchHint => 'Kayıtlı medyada ara';

  @override
  String get savedMediaUnavailableTitle => 'Kayıtlı medya kullanılamıyor';

  @override
  String get savedMediaUnavailableBody => 'Birazdan tekrar deneyin.';

  @override
  String get savedMediaEmptyTitle => 'Kayıtlı medya yok';

  @override
  String get savedMediaEmptyBody =>
      'Burada görmek için mesajlardaki medyayı kaydedin.';

  @override
  String get savedMediaNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get savedMediaNoResultsBody =>
      'Farklı bir arama terimi veya filtre deneyin.';

  @override
  String get savedMediaFilterAll => 'Tümü';

  @override
  String get savedMediaFilterImages => 'Görseller';

  @override
  String get savedMediaFilterVideos => 'Videolar';

  @override
  String get savedMediaFilterAudio => 'Ses';

  @override
  String get savedMediaFilterGifs => 'GIF\'ler';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'GIF favorilerini nasıl kaydetmeliyiz?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Yıldızlı GIF\'leri yalnızca URL olarak favorilere kaydedebilir veya medyaya yükleyebilirsiniz. Kullanımınıza en uygun olanı seçin. Ayarlar > Gelişmiş > Medya bölümünden istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL tabanlı favoriler (varsayılan): cihazlarınız arasında eşitlenir, yükleme yapmaz, kayıtlı medyalarınızdan sayılmaz. Orijinal medya barındırıcısı tarafından kaldırılırsa kaybolabilir.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Kaydedilen medya: yüklenebilir, etiketlenebilir, aranabilir ve kalıcıdır, ancak kayıtlı medya limitinizden düşülür.';

  @override
  String get gifFavoriteFirstTimeHint => 'Yalnızca bir kez soracağız.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Yalnızca URL kullan (önerilir)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Kaydedilen medyayı kullan';

  @override
  String get favoritesHideConfirmTitle => 'Favorileri gizle';

  @override
  String get favoritesHideConfirmDescription =>
      'Bu işlem, düğmeler ve menü öğeleri dahil olmak üzere favorilerle ilgili tüm kullanıcı arayüzü öğelerini gizleyecektir. Mevcut favorileriniz korunacak ve Ayarlar > Gelişmiş > Görünüm\'den istediğiniz zaman yeniden etkinleştirilebilecektir.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direkt mesaj';

  @override
  String get messagesMediaDisplayGroupTitle => 'Görüntüleme';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Mesajların, medyaların ve diğer içeriklerin nasıl görüntüleneceğini kontrol edin.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medya';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Medya boyutu tercihlerini ve düğmelerini özelleştirin.';

  @override
  String get messagesMediaInputGroupTitle => 'Giriş';

  @override
  String get messagesMediaInputGroupDescription =>
      'Mesaj girdi ayarlarını özelleştirin.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Kenar çubuğu';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Topluluk kenar çubuğunun nasıl görüntüleneceğini yapılandırın.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sessize alınmış kanalları varsayılan olarak gizle';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Yeni topluluklara katıldığınızda kenar çubuğundaki sessize alınmış kanalları otomatik olarak gizleyin';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlensin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Katıldığınız yeni topluluklarda sessize alınmış kanallar otomatik olarak gizlenecek. Bu ayarı mevcut tüm topluluklarınıza da uygulamak ister misiniz?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlenmesin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Katıldığınız yeni topluluklarda artık sessize alınmış kanallar otomatik olarak gizlenmeyecek. Mevcut tüm topluluklarınızdaki sessize alınmış kanalları da göstermek ister misiniz?';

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
      'Resimlerin, videoların ve diğer medyaların nasıl gösterileceğini kontrol edin. Tüm medya yeniden boyutlandırılır ve dönüştürülür. Önizlemeye sıkıştırılamayan aşırı büyük dosyalar, bu ayarlardan bağımsız olarak yerleştirilmez.';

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
      'Web sitesi bağlantılarının sohbet içinde nasıl önizleneceğini kontrol edin';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Gömülü içerikleri göster ve web sitesi bağlantılarını önizle';

  @override
  String get messagesMediaReactionsSectionTitle => 'Tepkiler';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Mesajlardaki emoji tepkilerini yapılandırın';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Mesajlarda emoji tepkilerini göster';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoiler içeriği';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Gizli içeriğin nasıl görüntüleneceğini kontrol edin';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Gizli içeriği göster';

  @override
  String get messagesMediaSpoilersOnClickName => 'Tıklayınca';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Tıklandığında spoiler içeriğini göster';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'Yönettiğim kanallarda';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '\"Mesajları Yönet\" iznin olan kanallarda gizli içeriği her zaman göster';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Her zaman';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoiler içeriğini her zaman göster';

  @override
  String get messagesMediaSizeSectionTitle => 'Medya Boyutu Tercihleri';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Gömülü ve eklenmiş medyanın maksimum görüntüleme boyutunu özelleştirin. Daha küçük boyutlar daha az ekran alanı kullanırken, daha büyük boyutlar daha fazla ayrıntı gösterir.';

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
  String get messagesMediaGifsSectionTitle => 'GIF Davranışı';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Sohbete GIF\'lerin nasıl ekleneceğini kontrol edin';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kamera yüklemeleri';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Uygulama içi kamerayla çekilen fotoğraf ve videoların cihazınızda saklanıp saklanmayacağını seçin';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Cihaza kaydet';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'İfade otomatik tamamlama (iki nokta üst üste otomatik tamamlama)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'İki nokta üst üste yazdığınızda ifade otomatik tamamlama\'da neyin görüneceğini kontrol edin. Tercihlerinize uyacak şekilde hangi önerilerin görüneceğini özelleştirin.';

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
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Kayıtlı medyayı ifade otomatik tamamlamada göster';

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
      'Mevcut olduğunda resimlerin altında alternatif metin göster.';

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
    return 'Ekran okuyucularla $productName ayarlarını kontrol edin.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Yeni mesajları duyur';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Ekran okuyucuların açık kanala yeni mesajlar geldiğinde bunları duyurmasını sağlayın. Bildirim sesleri etkilenmez.';

  @override
  String get accessibilityTtsGroupTitle => 'Metin okuma';

  @override
  String get accessibilityTtsGroupDescription =>
      'Konuşulan metin için bir hız seçin.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'Konuşma oynatma hızı';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Örnek oynat';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Örneği sustur';

  @override
  String get accessibilityPreviewButtonLabel => 'Önizleme düğmesi';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Bağlantılar şu şekilde görünür: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Önizleme Kullanıcısı';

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
      'Azaltılmış hareket açık, bu nedenle içerik animasyonları varsayılan olarak duraklatıldı. Yine de oynatmaya devam etmek için bunlardan herhangi birini tekrar açabilirsiniz.';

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
      'Azaltılmış hareket nedeniyle duraklatıldı. Animasyonlu emojilerin oynatılmaya devam etmesi için açın.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Azaltılmış hareket nedeniyle duraklatıldı. GIF\'lerin oynatılmaya devam etmesi için açın.';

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
      'Çıkartmalar, üzerlerine bastığınızda hareket eder';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Çıkartmalar, üzerlerine geldiğinizde veya onlarla etkileşim kurduğunuzda hareket eder';

  @override
  String get accessibilityStickerNeverAnimateName => 'Asla canlandırma';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Çıkartmalar asla hareket etmez';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Azaltılmış harekete rağmen her zaman animasyonlu.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Azaltılmış hareket, çıkartmaların yalnızca etkileşim üzerine canlanmasını sağlar. Geçersiz kılmak için her zaman canlandır seçeneğini belirleyin.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Pil ömrünü korumak için mobil cihazlarda etkileşimde animasyon varsayılan olarak açıktır.';

  @override
  String get accessibilityMotionGroupTitle => 'Hareket';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Azaltılmış hareket ayarını sistemle senkronize et';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Bu cihazın sistem azaltılmış hareket tercihini kullanın veya aşağıdan özelleştirin.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Hareketi azalt';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Animasyonları ve geçişleri devre dışı bırakın. Şu anda sistem ayarınız tarafından kontrol ediliyor.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Uygulama genelindeki animasyonları ve geçişleri devre dışı bırakın.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Hareketli emojiler, GIF\'ler ve çıkartmalar Animasyon sekmesinde kontrolünüz altında kalır.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Arama başlatılsın mı?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Bu aramayı başlatmak istediğinizden emin misiniz?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Aramayı başlat';

  @override
  String get accessibilityTtsSampleDescription =>
      'Seçtiğiniz hızda okunan örnek satırı dinleyin.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktor, ben gelecekten geliyorum. Senin icat ettiğin bir zaman makinesiyle buraya geldim. Şimdi, 1985 yılına geri dönmek için yardımına ihtiyacım var.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Bu cihazda konuşma sentezi kullanılamıyor.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Konuşma oynatılamadı. Tekrar deneyin veya ses çıkışının çalıştığından emin olun.';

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
    return '$authorName dedi ki: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName adlı kişiye yanıt olarak, $authorName dedi ki: $formatted';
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
    return '$count ek gönderme';
  }

  @override
  String get ttsSentEmbed => 'bir yerleştirme gönderdi';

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
    return '$username adlı kişi, $duration süren bir çağrı başlattı.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$username adlı kişiden gelen ve $duration süren bir aramayı kaçırdınız.';
  }

  @override
  String systemCallMissed(String username) {
    return '$username adlı kişiden gelen çağrıyı kaçırdınız.';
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
    return 'Bu mesajı görüntülemek için $productName uygulamasını güncelleyin.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Ses bağlantısı onayı';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu sesli kanala zaten $count başka cihazdan bağlısınız. Ne yapmak istersiniz?',
      one:
          'Bu sesli kanala zaten 1 başka cihazdan bağlısınız. Ne yapmak istersiniz?',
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
      'Diğer cihazlarınızla bağlantı kurulamadı. Bir süre sonra tekrar deneyin.';

  @override
  String get voiceChannelJoin => 'Sesli kanala katıl';

  @override
  String get voiceCallJoin => 'Aramaya katıl';

  @override
  String get voiceChannelJoinConnect => 'Sese bağlan';

  @override
  String get voiceChannelNoConnectPermission =>
      'Bu sesli kanala katılma izniniz yok';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceChannelE2eeBroken =>
      'Bu sesli kanalda desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceCallE2eeBroken =>
      'Bu aramada desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Bu şifreli aramaya katılmadan önce bu istemci güncellenmelidir.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Mikrofonunuz başlatılamadı. Aramada kalmaya devam ediyorsunuz.';

  @override
  String get voiceChannelStatusConnecting => 'Bağlanıyor…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobil cihaz';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Masaüstü cihaz';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Topluluk tarafından sessize alındı';

  @override
  String get voiceParticipantTooltipMuted => 'Sessize alındı';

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
  String get voiceControlMute => 'Sesi Kapat';

  @override
  String get voiceControlUnmute => 'Sesi Aç';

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
  String get voiceScreenShareNotificationText => 'Ekranınızı paylaşıyorsunuz.';

  @override
  String get voiceControlDisconnect => 'Bağlantıyı kes';

  @override
  String get voiceInChat => 'Sesli sohbette';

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
  String get voiceAnnounceConnected => 'Sese bağlanıldı';

  @override
  String get voiceAnnounceReconnecting => 'Sese tekrar bağlanılıyor';

  @override
  String get voiceAnnounceReconnected => 'Sese tekrar bağlanıldı';

  @override
  String get voiceAnnounceDisconnected => 'Sesli sohbet bağlantısı kesildi';

  @override
  String get voiceAnnounceMoved => 'Şimdi başka bir ses kanalındasın';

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
  String get voiceAnnounceMicMuted => 'Mikrofon susturuldu';

  @override
  String get voiceAnnounceMicUnmuted => 'Mikrofon geri açıldı';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Aramaya katılanları ve ayrılanları duyur';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'İçinde bulunduğun sesli görüşmeye kimlerin katıldığını veya ayrıldığını ekran okuyucuların seslendirmesine izin ver. Bağlantı değişiklikleri ve moderatör eylemleri her zaman duyurulur.';

  @override
  String get voiceConnectionDisconnected => 'Bağlantı kesildi';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: ${currentLatency}ms';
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
  String get voiceConnectionSendLabel => 'Gönder';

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
  String get userAreaMuteMicrophone => 'Mikrofonun sesini kapat';

  @override
  String get userAreaUnmuteMicrophone => 'Mikrofonun sesini aç';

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
  String get voiceParticipantMenuCommunityMute => 'Topluluk sessize alma';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Topluluğu sağırlaştır';

  @override
  String get voiceParticipantMenuUserVolume => 'Kullanıcı sesi';

  @override
  String get voiceParticipantMenuStreamVolume => 'Yayın sesi';

  @override
  String get voiceParticipantMenuStopStreaming => 'Yayını durdur';

  @override
  String get voiceControlChat => 'Sohbet';

  @override
  String get voiceCallViewModeLabel => 'Görünüm';

  @override
  String get voiceCallViewModeGrid => 'Kare';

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
      'Bu aramada sesinizi açmak için mikrofon erişimine izin verin.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Ekran paylaşımı başlatılamadı. Lütfen tekrar deneyin.';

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
      'Mevcut akışı izlemeyi durdur';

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
      'Bir uygulama penceresi açın ve tekrar deneyin.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'Ekran bulunamadı';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Bir ekran bağla ve tekrar dene.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Paylaşılabilir kaynaklar yüklenemedi.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Yayın ayarları';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Daha akıcı görüntü';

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
    return 'Sistem Ayarları → Gizlilik ve Güvenlik → Ekran Kaydı bölümünü açın ve $productName uygulamasına izin verin.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Ekran kaydı erişimi hâlâ bekleniyor';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Sistem Ayarları\'nda Ekran Kaydı altında $productName uygulamasına izin verin. İzin zaten verilmişse macOS\'in değişikliği uygulaması için $productName uygulamasını yeniden başlatın.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail =>
      'Önizleme küçük resmini gizle';

  @override
  String get voiceScreenShareChangeStream => 'Yayını değiş';

  @override
  String get voiceScreenShareStreamQuality => 'Yayın kalitesi';

  @override
  String get voiceScreenShareResolution => 'Çözünürlük';

  @override
  String get voiceScreenShareEndTooltip => 'Ekran paylaşımını sonlandır';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Ekran paylaşımını yapılandır veya sonlandır';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Yakınlaştırma $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Yayın yapıyorsunuz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Akışınız katılımcılar için yayında.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Engellediğiniz birinin videosu';

  @override
  String get voiceLiveBadge => 'Canlı';

  @override
  String get dmVoiceViewCall => 'Aramayı görüntüle';

  @override
  String get dmVoiceCallFullScreen => 'Tam ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Görüşmeyi tam ekranda aç';

  @override
  String get dmVoiceStripStatusConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceStripStatusInCall => 'Aramada';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Sesli arama';

  @override
  String get dmVoiceCallBarConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkt görüşme';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Grup görüşmesi';

  @override
  String get dmVoiceCallBarIssueFallback => 'Ses sorunu';

  @override
  String get dmVoiceFullscreenTitle => 'Sesli';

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
  String get notificationsMentionFiltersTitle => 'Bahsedilen filtreleri';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@herkes ve @burada bahsedilenleri dahil et';

  @override
  String get notificationsMentionIncludeRoles =>
      'Rol bahsedilenlerini dahil et';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Tüm topluluk bahsetmelerini dahil et';

  @override
  String get notificationsNoUnreadTitle => 'Okunmamış mesaj yok';

  @override
  String get notificationsNoUnreadBody => 'Her şeyi gördünüz.';

  @override
  String get notificationsNoMentionsTitle => 'Yakın zamanda bahsedilmediniz';

  @override
  String get notificationsNoMentionsBody =>
      'Size yapılan tüm @bahsedilenler burada 7 gün boyunca görünecektir.';

  @override
  String get notificationsMentionsEndTitle => 'Sonuna ulaştınız';

  @override
  String get notificationsMentionsEndBody =>
      'Tüm son bahsedilenlerinizi gördünüz. Endişelenmeyin, yakında burada yenileri görünecektir.';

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
    return '$author, $place içinde sizden bahsetti:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author, $place içinde size yanıt verdi:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author sizden bahsetti:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author size yanıt verdi:';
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

    return 'Mesajlar en fazla $maxLengthString karakter olabilir. Göndermek için bu mesajı kısaltın.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter kaldı. $premiumMaxLength karaktere kadar yazmak için $productName\'ı edinin.';
  }

  @override
  String get chatMessageFailedToSend => 'Mesaj gönderilemedi';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Mesaj gönderilemedi. Seçenekler için dokunun.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Mesajın teslim edilemedi. Bunun nedeni genellikle alıcıyla bir topluluğu paylaşmaman veya alıcının yalnızca arkadaşlardan gelen direkt mesajları kabul etmesidir. Ayrıca direkt mesaj gizlilik ayarlarını $settingsPath konumunda düzenlemen gerekebilir.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Mesajınız gönderilemedi. Direkt mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Mesajınız gönderilemedi. Mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get chatSendFailureContentBlocked =>
      'Mesajınız güvenlik sistemlerimiz tarafından işaretlendiği için gönderilemedi. Bunun bir hata olduğunu düşünüyorsanız lütfen destek ekibiyle iletişime geçin.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Mesajın güvenlik sistemlerimiz tarafından işaretlendiği için gönderilemedi. Bunun bir hata olduğunu düşünüyorsan lütfen bu sunucunun yöneticileriyle iletişime geç.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Mesajınız, bu bağlamda izin verilmeyen yetişkinlere yönelik emojiler veya çıkartmalar içerdiği için teslim edilemedi.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Bu mesajı yalnızca siz görebilirsiniz.';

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
      'Profilinizin tamamını kimler görebilir';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Arkadaşlar ve tüm topluluklar';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profilinizin tamamı arkadaşlarınıza ve topluluklarınızdaki herkese görünür';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Sadece arkadaşlar ve küçük topluluklar';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profilinizin tamamı arkadaşlarınıza ve 200 veya daha az üyeli topluluklarınızın üyelerine görünür';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Sadece arkadaşlar';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profilinizin tamamı yalnızca arkadaşlarınıza görünür';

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
      'Yalnızca arkadaşlarınızın sizi arama yapmasına izin verin (önerilen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Arkadaşlara ve seçtiğiniz ek gruplara izin ver';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Herkesin, yabancıların bile sizi arayabilmesine izin verin';

  @override
  String get privacyDashboardAdditionalGroups => 'Ek Gruplar';

  @override
  String get privacyDashboardRingBehavior => 'Zil davranışı';

  @override
  String get privacyDashboardSilentCalls => 'Herkesten sessiz aramalar';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Sizi grup sohbetlerine kimler ekleyebilir';

  @override
  String get privacyDashboardAllowedInvites => 'İzin verilen davetler';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Kimsenin sizi sormadan grup sohbetlerine eklemesine izin vermeyin';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Yalnızca arkadaşların sizi sormadan eklemesine izin verin (önerilen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Arkadaşların ve ek olarak grupların sana eklenmesine izin ver';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Herkesin sizi sormadan grup sohbetlerine eklemesine izin verin';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Şu an aktif\'te ses etkinliği';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Ses etkinliğinizi arkadaşlarınızla paylaşın';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Ses etkinliğiniz tüm arkadaşlarınızla paylaşılsın mı?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Ses etkinliğini tüm arkadaşlarınızla paylaşmayı durdurmak istiyor musunuz?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Ses etkinliğinizi mevcut ve gelecekteki tüm arkadaşlarınızla paylaşmak üzeresiniz. Bu işlem tüm arkadaşlarınıza bir güncelleme gönderir ve 24 saat içinde tekrar değiştirilemez.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ses etkinliğinizi mevcut ve gelecekteki tüm arkadaşlarınızla paylaşmayı durdurmak üzeresiniz. Bu işlem tüm arkadaşlarınıza bir güncelleme gönderir ve 24 saat içinde tekrar değiştirilemez.';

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
      'Ses etkinliği paylaşımı şu anda güncellenemedi';

  @override
  String get privacyDashboardDataExportDesc =>
      'Mesajlar ve ek URL\'leri dahil olmak üzere hesap verilerinizin indirilebilir bir arşivini oluşturun. Çoğu kişi her şeyi ister ancak kapsamı aşağıdan daraltabilirsiniz.';

  @override
  String get privacyDashboardExportMyData => 'Verilerimi dışa aktar';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM\'ler, grup DM\'leri ve topluluklar genelinde gönderdiğiniz mesajları kalıcı olarak kaldırın. İşlem arka planda çalışır ve tamamlandığında bir DM alırsınız.';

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
      'Mevcut topluluklarınızdaki botları da engellemek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Topluluk bazında bu ayarı değiştirmek için topluluk adına uzun basın ve Gizlilik Ayarları\'nı seçin.';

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
      'Bunu en kısa sürede işleme alacağız. Arşiviniz hazır olduğunda bir e-posta alacaksınız.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Bunu en kısa sürede işleme alacağız. Tamamlandığında bizden bir DM alacaksınız.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Neler dahil edilsin';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Her şey';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Gönderdiğiniz tüm mesajları, hesap ayarlarınızı, üyeliklerinizi ve meta verilerinizi dışa aktarın.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Özel seçim';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Arşive hangi sohbet türlerinin, toplulukların ve zaman aralığının dahil edileceğini seçin.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Neleri dahil edeceğinizi seçin';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Hangi tür sohbetlerin temizleneceğini seçin.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Artık erişemediğim yerler';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Yalnızca ayrıldığınız veya çıkarıldığınız topluluklardaki ve grup DM\'lerindeki mesajlar silinir.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Hangi sohbetler';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Dahil edilmesini istediğiniz sohbet türlerini açıp kapatın.';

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
      'Şu anda hiçbir toplulukta değilsiniz.';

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
      'Pencerenin o ucunu sınırsız bırakmak için alanlardan birini boş bırakın.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Dahil edilecek en az bir sohbet türü seçin.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Başlangıç tarihi bitiş tarihinden önce olmalı.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'İncele ve onayla';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Gönderdiğiniz tüm mesajların indirilebilir bir arşivini oluşturacağız ve hazır olduğunda size e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Aşağıdaki filtrelere uygun indirilebilir bir arşiv oluşturacağız ve hazır olduğunda size e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Aşağıdaki filtrelerle eşleşen mesajları kalıcı olarak silin. Bu işlem geri alınamaz.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Bu işlem başladıktan sonra geri alınamaz. Tamamlandığında size DM göndereceğiz.';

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
    return 'Şu $_temp0 hariç hepsi';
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
  String get privacyDashboardRetry => 'Yeniden Dene';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Hassas içerik ayarları kaydedilemedi.';

  @override
  String get privacyDashboardDataRequestFailed => 'İstek tamamlanamadı.';

  @override
  String get chatMessageDeleteFailed => 'Başarısız mesajı sil';

  @override
  String get chatMessageAddReaction => 'Tepki ekle';

  @override
  String get chatMessageOtherReaction => 'Diğer tepki…';

  @override
  String get doubleTapReactionHint => 'Bir mesaja çift dokunarak tepki ver:';

  @override
  String get doubleTapEditHint =>
      'Düzenlemek için kendi mesajınıza çift dokunun';

  @override
  String get doubleTapReactionEdit => 'Düzenle';

  @override
  String get doubleTapReactionEditTitle => 'Varsayılanı düzenle';

  @override
  String get doubleTapReactionEditSubtitle => 'Çift dokunma emojisini seçin';

  @override
  String get messagesMediaGesturesSectionTitle => 'Hareketler';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Mesajlarda çift dokunma ve kaydırmayı yapılandırın.';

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
      'Varsayılan çift dokunma emojinizi tepki olarak ekler.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Mesajı düzenle';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Gönderdiğiniz mesajlarda düzenleyiciyi açar. Diğer mesajlar etkilenmez.';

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
      'Yanıtlamak için bir mesajı kaydırın, kendi mesajlarınızı düzenlemek için basılı tutun.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanal ayrıntılarını göster';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Kanal ayrıntılarını yan panelde açmak için bir mesajı kaydırın veya kanal başlığına dokunun.';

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
  String get notificationUnknownSender => 'Bilinmiyor';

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
  String get shareMediaMessageHint => 'İsteğe bağlı bir mesaj ekleyin…';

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
      'Buraya bağlantı ekleyemezsin';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Buraya dosya ekleyemezsin';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Bu toplulukta mesaj gönderme devre dışı bırakıldı';

  @override
  String get forwardDestinationTimedOut => 'Bu toplulukta zaman aşımındasın';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Yavaş mod - $remaining bekle';
  }

  @override
  String get chatMessageCopyText => 'Mesajı kopyala';

  @override
  String get chatMessageCopyEmbedText => 'Gömülü Metni Kopyala';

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
  String get chatMessageStopSpeaking => 'Konuşmayı durdur';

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
  String get reportFlowSummaryTitle => 'Raporunuzu kontrol edin';

  @override
  String get reportFlowSummarySubtitle =>
      'Göndermeden önce doğru göründüğünden emin olun.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Yalnızca kuralları ihlal ettiğine dürüstçe inandığınız şeyleri bildirin. Raporları kötüye kullanmak $guidelines aykırıdır.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'Topluluk Kurallarımıza';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Yalnızca kuralları ihlal ettiğine dürüstçe inandığınız şeyleri bildirin ve lütfen aynı raporu iki kez göndermeyin.';

  @override
  String get reportFlowSelectedMessage => 'Bildirdiğiniz mesaj';

  @override
  String get reportFlowSelectedPerson => 'Bildirdiğiniz kişi';

  @override
  String get reportFlowSelectedCommunity => 'Bildirdiğiniz topluluk';

  @override
  String get reportFlowReportCategory => 'Yanıtlarınız';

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
      'Bunu bildirdiğiniz için teşekkürler';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName güvenlik ekibi raporunuzu inceleyecek. Raporun sizden geldiğini belli etmeyeceğiz.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Bu sunucunun yöneticileri raporunu inceleyecek. Raporun senden geldiğini belli etmeyeceğiz.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Bize bildirdiğiniz için teşekkür ederiz. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik. Birini hedef alıyorsa veya aşağılayıcı ifadeler içeriyorsa, tekrar bildirin ve “Saldırgan veya zararlı içerik” seçeneğini seçin.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Bize bildirdiğiniz için teşekkür ederiz. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik.';

  @override
  String get reportFlowMoreYouCanDo => 'Seçenekleriniz';

  @override
  String reportFlowBlockName(String name) {
    return '$name adlı kullanıcıyı engelle';
  }

  @override
  String get reportFlowBlockDescription =>
      'Mesajlarını gizler ve size mesaj göndermesini engeller';

  @override
  String get reportFlowBlockButton => 'Engelle';

  @override
  String get reportFlowBlockedButton => 'Engellendi';

  @override
  String get reportFlowUrgentBanner =>
      'Biri acil tehlikedeyse önce yerel acil durum servisleriyle iletişime geçin.';

  @override
  String get reportFlowLoadFailed => 'Rapor formu yüklenemedi.';

  @override
  String get reportFlowTryAgain => 'Tekrar dene';

  @override
  String get reportFlowOutdated =>
      'Rapor formu değişti. Lütfen yeniden başlayın.';

  @override
  String get reportFlowAlreadyReported => 'Bu mesajı zaten bildirdiniz.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Bu profili bugün zaten bildirdiniz.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Bu topluluğu zaten bildirdiniz.';

  @override
  String get reportFlowRateLimited =>
      'Çok hızlı rapor gönderiyorsunuz. Daha sonra tekrar deneyin.';

  @override
  String get reportFlowSubmitFailed =>
      'Raporunuz gönderilemedi. Tekrar deneyin.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Hesabınızı sahiplenin ve rapor göndermek için e-postanızı doğrulayın.';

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
      'Bu eki silmek istediğinizden emin misiniz?';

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
      other: '$count engellenen ileti',
      one: '1 engellenen ileti',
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
      'Yanıtladığınız kullanıcıya bildirim göndermeyi devre dışı bırakmak için tıklayın.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Yanıtladığınız kullanıcıya bildirim göndermeyi etkinleştirmek için tıklayın.';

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
  String get chatReplyMentionAccessibilityLabel => 'Yanıtlanan kişiyi etiketle';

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
  String get chatEditFailed => 'Mesajınız güncellenemedi';

  @override
  String get chatEditFailedEditAgain => 'Yeniden düzenle';

  @override
  String get chatChannelNotReady =>
      'Bu kanal henüz hazır değil. Bir süre sonra tekrar deneyin.';

  @override
  String get chatMessageEdited => '(düzenlendi)';

  @override
  String get chatMessageSilent => 'Bu @sessiz bir mesajdı.';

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
      'Video kontrollerini değiştir';

  @override
  String get chatAttachmentVideoMute => 'Videoyu sessize al';

  @override
  String get chatAttachmentVideoUnmute => 'Videoyu sesi aç';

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
  String get composerAutocompleteMediaHeading => 'Medya';

  @override
  String get composerAutocompleteStickersHeading => 'Çıkartmalar';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojiler';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'ler';

  @override
  String get composerAutocompleteNoGifs => 'GIF bulunamadı';

  @override
  String get composerCommandShrugDescription => 'Mesajınıza ¯\\_(ツ)_/¯ ekler.';

  @override
  String get composerCommandTableflipDescription =>
      'Mesajınıza (╯°□°)╯︵ ┻━┻ ekler.';

  @override
  String get composerCommandUnflipDescription =>
      'Mesajınıza ┬─┬ ノ( ゜-゜ノ) ekler.';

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
      'Bu toplulukta takma adınızı değiştirin.';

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
  String get composerCommandQueryOption => 'Ne arayacağınız.';

  @override
  String get composerCommandNicknameOption =>
      'Yeni takma adınız veya sıfırlamak için boş bırakın.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Üyenin son mesaj geçmişinden ne kadarının silineceği.';

  @override
  String get composerCommandDeleteMessagesNone => 'Hiçbirini silme';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Önceki $count gün';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Son 24 saat';

  @override
  String get composerCommandOptionRequired =>
      'Bu seçenek gerekli. Lütfen bir değer girin.';

  @override
  String get composerCommandClear => 'Komutu temizle';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Bu topluluktaki takma adınızı **$previousNickname** yerine **$newNickname** olarak değiştirdiniz.';
  }

  @override
  String get composerCommandUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username**\'e mesaj gönderilemedi. DM\'leri devre dışı bırakmış veya sizi engellemiş olabilir.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count tane daha';
  }

  @override
  String get addGuildModalTitle => 'Topluluk ekle';

  @override
  String get addGuildModalLandingDescription =>
      'Yeni bir topluluk oluşturun veya mevcut bir topluluğa katılın.';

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
      'Bir topluluğa katılmak için davet bağlantısını girin.';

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
      'Sizin ve arkadaşlarınızın sohbet edebileceği bir topluluk oluşturun.';

  @override
  String get addGuildCreateNameLabel => 'Topluluk adı';

  @override
  String get addGuildCreateSubmit => 'Topluluk oluştur';

  @override
  String get addGuildCreateFailed =>
      'Topluluk oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get addGuildCreateClaimTitle => 'Hesabınızı sahiplenin';

  @override
  String get addGuildCreateClaimDescription =>
      'Topluluk oluşturmadan önce hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get addGuildCreateVerifyTitle => 'E-postanızı doğrulayın';

  @override
  String get addGuildCreateVerifyDescription =>
      'Bir topluluk oluşturmadan önce e-posta adresinizi doğrulamanız gerekiyor.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Yeni bir topluluk oluştururken hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Topluluk oluşturarak, şunlara uymayı ve bunları desteklemeyi kabul etmiş olursun: ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName topluluk kuralları';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Bu sunucu tek bir toplulukla sınırlıdır, bu nedenle başka topluluklar oluşturulamaz.';

  @override
  String get addGuildCreateChangeIcon => 'Simgeyi değiştir';

  @override
  String get addGuildCreateIconLabel => 'Topluluk simgesi';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10MB. Önerilen: 512×512 piksel';

  @override
  String get addGuildImportDescription =>
      'Topluluğunuza yeni bir yapı aktarmak için bir Discord şablonu URL\'si yapıştırın.';

  @override
  String get addGuildImportUrlLabel => 'Şablon URL\'si';

  @override
  String get addGuildImportUrlInvalid =>
      'Geçerli bir Discord şablonu URL\'si veya kodu girin.';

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
      'Bu mesajdaki tüm tepkileri kaldırmak istediğinizden emin misiniz?';

  @override
  String get chatMessagePinConfirm => 'Sabitle';

  @override
  String get chatMessagePinConfirmDescription =>
      'Bu mesajı herkesin görmesi için kanala sabitleyin.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Mesajın sabitlemesini kaldır';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Bu sabitlemeyi zamanda geriye gönderelim mi?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username, $messageLink mesajını bu kanala sabitledi. $allPinsLink görüntüleyin.';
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
    return '$name ile konuşmanı kapat?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name\'dan ayrıl?';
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
    return '$channelName kanalını silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '$categoryName silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';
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
  String get channelSettingsUrlPlaceholder => 'https://ornek.com';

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
      'Konuyu kısaltıp tekrar deneyin.';

  @override
  String get channelSettingsSlowmode => 'Yavaş mod';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Mesajlar arasında bekleme süresi. \"$bypassSlowmodePermissionLabel\" sahibi üyeler bunu geçersiz kılabilir.';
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
      'Bu kanal için bir ses bölgesi seçin. Otomatik, en yakın bölgeyi kullanır.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Otomatik';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Ses bölgeleri yüklenemedi';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Birazdan tekrar deneyin.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Bu kanal için $scopeLevel düzeyindeki ayarı geçersiz kıl. Olgun içerik, giriş yapmadan önce bir kapının arkasında gösterilir.';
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
      'Bu kanalı yetişkinlere yönelik içerikler için denetimsiz bırakın.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel\'dan devralındı: açık';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel\'den devralındı: kapalı';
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
      'Bu kanal için temel erişimi yapılandırın';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Bu rol için geçersiz kılmaları yapılandırın';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Bu üye için geçersiz kılmaları yapılandırın';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'İzinleri ara…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanal erişimi güncellendi';

  @override
  String get channelSettingsPermissionsTitle => 'Erişim denetimi';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Bu kanal üst kategoriyle senkronize edildi ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Bu kanal üst kategoriyle senkronize değil ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Kategoriyle senkronize et';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal üst kategoriyle senkronize edildi';

  @override
  String get channelSettingsPermissionsAddOverride => 'Geçersiz kılma ekle';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rol veya üye ara…';

  @override
  String get channelSettingsDeleteInvite => 'Daveti sil';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Bu daveti silmek istiyor musunuz? Geri alınamaz.';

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
      'Bu kanal için davet bağlantılarını yönetin.';

  @override
  String get channelSettingsInvitesCreate => 'Davet oluştur';

  @override
  String get channelSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Bu kanalın henüz davet bağlantısı yok. Bu kanala kişi davet etmek için bir tane oluşturun.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Bu kanalın davet bağlantıları yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Bu kanala mesaj gönderebilen gelen webhook\'ları yönetin.';

  @override
  String get channelSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Bu kanal için yapılandırılmış webhook yok. Harici uygulamaların mesaj göndermesine izin vermek için bir webhook oluşturun.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Bu kanal webhook\'ları desteklemiyor.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu kanalın webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olmanız gerekir.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhook\'lar yüklenemedi';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Bu kanalın webhook\'ları yüklenirken bir hata oluştu. Tekrar deneyin.';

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
      'Bu webhook\'u sil? Geri alınamaz.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Birazdan tekrar deneyin.';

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
    return 'Yeni sesli kanal, $channelName kanalının izinlerini, kullanıcı sınırını ve bit hızını kullanacak.';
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
      'Yetişkin içeriği anlaşması durumunu sıfırla';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Bu kanaldaki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Bu işlem, bu kanalda gönderdiğiniz tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get channelMenuDeletedYourMessages => 'Mesajlarını sildin';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'Mesajlarınız silinemedi';

  @override
  String get channelDetailsSystemMessage => 'Sistem mesajı';

  @override
  String get channelDetailsTextChannel => 'Metin kanalı';

  @override
  String get channelDetailsVoiceChannel => 'Sesli kanal';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Kanalı bağla';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Sohbet sessize alındı';

  @override
  String get channelDetailsUnmutedConversation => 'Sohbet sessizden çıkarıldı';

  @override
  String get channelDetailsMutedChannel => 'Kanal sessize alındı';

  @override
  String get channelDetailsUnmutedChannel => 'Kanalın sesi açıldı';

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
  String get channelDetailsActionUnmute => 'Sesi aç';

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
  String get memberListPermissionDeniedTitle => 'Üyeleri görüntüleyemezsiniz';

  @override
  String get memberListPermissionDeniedBody =>
      'Bu topluluktaki bu kanalın üyelerini görüntüleyemezsiniz';

  @override
  String get memberListUnavailableTitle => 'Üye listesi kullanılamıyor';

  @override
  String get memberListUnavailableBody =>
      'Üye listeleri bu toplulukta geçici olarak kullanılamıyor';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Sabitlenen iletiler yüklenemedi';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"Mesajları Sabitle\" iznine sahip üyeler, herkesin görebileceği mesajları sabitleyebilir.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Bu sohbetteki mesajları herkesin görebileceği şekilde sabitleyebilirsiniz.';

  @override
  String get channelDetailsPinsEndReached => 'Sonuna ulaştınız';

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
      'Bildirim ayarları, sessizde';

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
  String get channelDetailsSearchChannelsHint => 'Kanallarda ara';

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
  String get channelDetailsSearchMoreFiltersPickDate => 'Tarih seçin';

  @override
  String get channelDetailsSearchMoreFiltersLink =>
      'Bağlantı ana bilgisayar adı';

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
  String get channelDetailsSearchContentForward => 'İlet';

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
  String get channelHeaderSearchFilterDescFrom => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescMentions => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'bağlantı, yerleştirme, resim, video, ses, dosya, çıkartma, …';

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
  String get channelHeaderSearchFilterDescPinned => 'doğru veya yanlış';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'kullanıcı, bot veya webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'bir ana bilgisayar adı, örn. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'ek dosya adının bir kısmı';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'bir dosya uzantısı, örn. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'zaman damgası veya alaka düzeyi';

  @override
  String get channelHeaderSearchFilterDescOrder => 'artan veya azalan';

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
      other: '$countString Sonuç',
      one: '1 Sonuç',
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
      'Mesajları bulmak için metin, yazar veya içerik filtresi girin.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Mesajlar indeksleniyor';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Bu kapsamın aranması tamamlandıktan kısa bir süre sonra tekrar deneyin.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Farklı arama terimleri veya filtreler deneyin.';

  @override
  String get channelDetailsMembersOnline => 'Çevrimiçi';

  @override
  String get channelDetailsMembersOffline => 'Çevrimdışı';

  @override
  String get channelDetailsMemberYou => 'Sen';

  @override
  String get channelDetailsSearchUsersHint => 'Kullanıcı ara';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Üyeleri aramak için yazın';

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
  String get channelDetailsRetry => 'Yeniden dene';

  @override
  String get channelDetailsPinnedMessageTitle => 'Sabitlenmiş Mesaj';

  @override
  String get channelDetailsSearchResultTitle => 'Arama Sonucu';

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
      'Şu anda bulunduğun tüm Topluluklarda';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Yalnızca bulunduğunuz tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Bulunduğunuz tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Açık olan tüm DM\'lerinizde';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Açık olan tüm DM\'lerinde';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Tüm DM\'lerinde + şu anda bulunduğun tüm Topluluklarda';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Açık olan tüm DM\'leriniz + üye olduğunuz tüm Topluluklar';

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
      'Mesaja çıkartma eklendi';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tür';
  }

  @override
  String get personalNotesTitle => 'Kişisel notlar';

  @override
  String get personalNotesSubtitle =>
      'Düşünceleriniz ve hatırlatıcılarınız için özel alanınız';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName hoş geldin. Sohbeti başlatmak için arkadaşlarını ekle.';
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
  String get groupDmUpdateFailed =>
      'Grup güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Hareketli simgeler desteklenmiyor';

  @override
  String get groupDmIconFileTooLargeTitle => 'Simge dosyası çok büyük';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'İkon dosyası çok büyük. $maxSize boyutundan daha küçük bir dosya seçin.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Desteklenmeyen simge biçimi';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Desteklenmeyen dosya türü.';

  @override
  String get groupDmInvalidImage => 'Geçersiz görsel';

  @override
  String get groupDmInvalidImageBody =>
      'Bu görsel geçersiz. Başka bir tane deneyin.';

  @override
  String get groupDmAddFriends => 'Ekle';

  @override
  String get groupDmOrSendInvite => 'veya bir arkadaşınıza davet gönderin:';

  @override
  String get groupDmGenerateInviteLink => 'Davet bağlantısı oluştur';

  @override
  String get groupDmCreateInvite => 'Oluştur';

  @override
  String get groupDmInviteExpires24Hours =>
      'Davetiniz 24 saat içinde sona erecek';

  @override
  String get groupDmAddFriendFailed =>
      'Bu arkadaş gruba eklenemedi. Lütfen tekrar deneyin.';

  @override
  String get groupDmGroupFull =>
      'Bu grup dolu. Daha fazla kişi eklemeden önce birini çıkarın.';

  @override
  String get groupDmRateLimited =>
      'Çok hızlı gidiyorsunuz. Biraz bekleyip tekrar deneyin.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar deneyin.';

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
  String get groupDmInvitesLoadFailed =>
      'Davetler yüklenemedi. Tekrar deneyin.';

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
    return '$userName hâlâ grupta. Birazdan tekrar deneyin.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name tarafından oluşturuldu. $time sonra sona eriyor.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Bu, $channelName sohbetinin başlangıcı.';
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
  String get groupDmComposerHint => 'Mesaj grubu';

  @override
  String get composerHint => 'Mesaj';

  @override
  String get composerOpenExpressionPicker => 'İfade seçiciyi aç';

  @override
  String get composerShowKeyboard => 'Klavyeyi göster';

  @override
  String get composerCloseAttachmentPanel => 'Ekleri kapat';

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
      'Son fotoğrafları ve videoları göz atmak ve eklemek için fotoğraf kitaplığına erişime izin ver.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Ayarları aç';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Burada yalnızca paylaşmayı seçtiğiniz fotoğraf ve videolar gösterilir.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Yönet';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', gönderiliyor';

  @override
  String get messageAccessibilityFailedSuffix => 'gönderilemedi';

  @override
  String get messageAccessibilityAttachmentSummary => 'bir ek';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count ek';
  }

  @override
  String get messageAccessibilityImageSummary => 'bir resim';

  @override
  String get messageAccessibilityVideoSummary => 'bir video';

  @override
  String get messageAccessibilityAudioSummary => 'ses dosyası';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '$name çıkartması';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'dosya $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'gizlenmiş bir ek';

  @override
  String get messageAccessibilityEmbedSummary => 'gömülü içerik';

  @override
  String get messageAccessibilityEmptySummary => 'bir mesaj';

  @override
  String get personalNotesPrivateSpace => 'Özel alanınız';

  @override
  String get purgePersonalNotes => 'Kişisel notları temizle';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Bu işlem, kişisel notlarınızdaki her mesajı ve eki kalıcı olarak silecektir. Bu geri alınamaz.';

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
  String get userSettingsNavSecurityLogin => 'Güvenlik ve Giriş';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Hediyeler';

  @override
  String get giftSettingsClaimAccountTitle => 'Hesabınızı sahiplenin';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium hediye kodlarını kullanmak veya yönetmek için hesabını doğrula.';

  @override
  String get giftSettingsRedeemTitle => 'Hediye kullan';

  @override
  String get giftSettingsRedeemDescription =>
      'Hesabınız için Plutonium\'u kullanmak üzere bir hediye kodu girin.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Hediye kodunu girin…';

  @override
  String get giftSettingsRedeemButton => 'Kullan';

  @override
  String get giftSettingsRedeemSuccess =>
      'Plutonium\'unuzu keyifle kullanın. Hediye başarıyla kullanıldı.';

  @override
  String get giftSettingsPurchasedTitle => 'Satın alınan hediyeler';

  @override
  String get giftSettingsPurchasedDescription =>
      'Satın aldığınız Plutonium hediye kodlarını yönetin. Hediye URL\'sini özel biriyle paylaşın veya kendiniz kullanın!';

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
  String get giftSettingsLoadFailedDescription => 'Daha sonra tekrar deneyin.';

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
  String get giftSettingsRedeemForYourself => 'Kendiniz için kullan';

  @override
  String get giftSettingsShareWithFriend => 'Bir arkadaşınızla paylaşın';

  @override
  String get giftLinkExpiredMessage => 'Bu hediye bağlantısının süresi doldu.';

  @override
  String get giftForSomeoneElse => 'Bu hediye başkası için.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Yalnızca $communityName üyeleri bu hediyeyi alabilir.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Yalnızca bu hediyenin ait olduğu topluluğun üyeleri bunu alabilir.';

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
    return 'Yalnızca $productName olmayanlar';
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
      other: 'Bağlantının süresi $count dakika içinde doluyor',
      one: 'Bağlantının süresi 1 dakika içinde doluyor',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bağlantının süresi $count saat içinde doluyor',
      one: 'Bağlantının süresi 1 saat içinde doluyor',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bağlantının süresi $count gün içinde doluyor',
      one: 'Bağlantının süresi 1 gün içinde doluyor',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Bağlantının süresi doldu';

  @override
  String get giftNewLinkMade =>
      'Yeni bağlantı oluşturuldu. Eskisi artık çalışmıyor.';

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
  String get giftInventoryReadyTitle => 'Göndermek için hazır';

  @override
  String get giftInventoryReadyDescription =>
      'Sen gönderene kadar kimse bunları alamaz.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count adet hazır';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count adet gönderilmeye hazır';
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
  String get giftInventoryRedeemOneForYourself => 'Kendin için bir tane al';

  @override
  String get giftInventoryRedeemConfirmTitle => 'Bu hediyeyi kendin için al?';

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
      'Şu anda alınamaz. Başkasını seçmek için düzenle.';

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
    return '$duration,$count tane hazır';
  }

  @override
  String get giftSendWhoCanClaim => 'Kim alabilir';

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
  String get giftSendLinkExpires => 'Bağlantının çalışmayı durdurduğu zaman';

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
  String get giftSendBuyGift => 'Bir hediye al';

  @override
  String get giftSendNoGiftsReady => 'Göndermeye hazır hediyeniz yok.';

  @override
  String get giftSendSentTitle => 'Hediye gönderildi';

  @override
  String get giftSendLinkCopiedTitle => 'Hediye bağlantısı kopyalandı';

  @override
  String get giftSendLinkReadyTitle => 'Hediye bağlantısı hazır';

  @override
  String get giftSendNotDelivered =>
      'Hediye bağlantısı hazır ancak gönderilemedi. Bağlantıyı kopyala ve kendin gönder.';

  @override
  String get giftSendCopy => 'Kopyala';

  @override
  String get giftSendUpdated => 'Hediye güncellendi';

  @override
  String get giftSendSave => 'Kaydet';

  @override
  String get giftSendCancel => 'İptal etmek';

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
  String get giftQuantityDecrease => 'Bir hediye daha az';

  @override
  String get giftQuantityIncrease => 'Bir hediye daha fazla';

  @override
  String giftPurchaseTitle(String productName) {
    return 'Hediye $productName';
  }

  @override
  String get giftPurchaseLength => 'Hediye uzunluğu';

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
  String get giftCsvLength => 'Uzunluk';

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
      'Plutonium\'un sunduğu tüm avantajları görmek için aşağı kaydırın';

  @override
  String get premiumFreeVsPlutonium => 'Ücretsiz ve Plutonium';

  @override
  String get premiumFreeColumn => 'Ücretsiz';

  @override
  String get premiumGiftBannerOne => 'Yeni bir hediye kodun seni bekliyor!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Size özel $count yeni hediye kodu bekliyor!';
  }

  @override
  String get premiumViewGifts => 'Hediyeleri görüntüle';

  @override
  String get premiumReadyToUpgrade => 'Yükseltmeye hazır mısınız?';

  @override
  String get premiumReadyToBuyGift => 'Hediye almaya hazır mısınız?';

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
      'Avantajlarınız bir sonraki yenileme tarihinize kadar devam eder, ardından yeniden abone olup abone geçmişinizi korumak için 3 günlük ek süreniz olur.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Aboneliği iptal et';

  @override
  String get premiumPurchaseHistoryTitle => 'Satın alma geçmişi';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Son faturalarınız. Aboneliğinizin ödeme yöntemini değiştirmek için fatura portalına bir tane ekleyin veya seçin ve varsayılan yapın.';

  @override
  String get premiumManagePaymentMethods => 'Ödeme yöntemlerini yönet';

  @override
  String get premiumSelfServeRefundButton => 'Son satın almayı iade et';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alarak <terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
      'terms':
          'Satın alarak <terms>Hizmet Şartları</terms>\'nı kabul etmiş olursunuz.',
      'other':
          'Satın alarak <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alırken <terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul ettiniz.',
      'terms':
          'Satın alırken <terms>Hizmet Şartları</terms>\'nı kabul ettiniz.',
      'other':
          'Satın alırken <privacy>Gizlilik Politikası</privacy>\'nı kabul ettiniz.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Hizmet Şartları</terms> ve <privacy>Gizlilik politikası</privacy>',
      'terms': '<terms>Hizmet Şartları</terms>',
      'other': '<privacy>Gizlilik politikası</privacy>',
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
    return '$date tarihinde iptal edilir. Ayrıcalıklar o tarihe kadar aktif kalır.';
  }

  @override
  String get premiumReactivateSubscription => 'Yeniden etkinleştir';

  @override
  String premiumGiftedUntil(String date) {
    return '$date tarihine kadar hediye edildi. Otomatik olarak yenilenmez.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Hediye süreniz sona erdi. Plutonium almaya devam etmek için abone olun.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Şimdi ücretlendirileceksiniz. Hediye sürenizin kalanı, ödeme sürenizin sonuna eklenecek, böylece hiçbiri kaybolmayacak.';

  @override
  String get premiumComparisonFeatureColumn => 'Özellik';

  @override
  String get premiumDisclaimerRefund =>
      'Ödemeden sonraki 3 gün içinde, 30 günde bir olmak üzere iadeyi kendiniz başlatabilirsiniz. Aboneliği iade etmek aboneliği iptal eder. AB/AEA alıcıları, içeriğe hemen erişmek için ödeme sırasında 14 günlük cayma hakkından feragat eder. Ödeme itirazı yerine uygulama içi iade düğmesini kullanın. Ödeme itirazları hesabınızı kalıcı olarak kısıtlayabilir. Stripe ödemeyi güvenli bir şekilde işler. Tam kart numaranızı asla görmeyiz.';

  @override
  String get premiumTermsOfService => 'Hizmet Şartları';

  @override
  String get premiumPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get premiumCheckoutStartFailedTitle => 'Ödeme başlatılamadı';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Ödeme başlatılırken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumPlanUnavailable =>
      'Bu plan kullanılamıyor. Destekle iletişime geçin.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Bu plan kullanılamıyor. Bu sunucunun yöneticileriyle iletişime geç.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Uygulamanın bu sürümünde fiyatlar biraz daha yüksektir, çünkü her ödemenin $percent kadarı dağıtım maliyetine gider.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Ödemeyi tamamla';

  @override
  String get premiumCompletePaymentBody =>
      'Ödemeyi tamamlamak için şimdi Stripe\'a yönlendiriliyorsunuz. Tamamladıktan sonra Fluxer\'a geri dönün.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Ödeme yöntemi seçin';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Otomatik Pix ile Brezilya bankanızdan doğrudan yinelenen ödemeleri yetkilendirin. Veya bir sonraki ekranda Stripe\'a kredi kartı bilgilerinizi girmek için kart kullanmayı seçin.';

  @override
  String get premiumUsePix => 'Pix\'i kullan';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Hindistan bankanızdan RBI uyumlu bir e-talimat ayarlamak için UPI ile ödeme yapın. Veya bir sonraki ekranda Stripe\'a kredi kartı bilgilerinizi girmek için kartı kullanmayı seçin.';

  @override
  String get premiumUseUpi => 'UPI ile ödeme yap';

  @override
  String get premiumUseCard => 'Kart kullan';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Faturalandırma portalı açılamadı';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Fatura portalı açılırken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Zaten Visionary\'siniz';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zaten kalıcı erişim içerir, bu yüzden yinelenen bir aboneliğe gerek yok. Yine de başkalarına hediye alabilirsiniz.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonelik zaten mevcut';

  @override
  String get premiumExistingSubscriptionBody =>
      'Bu hesap için mevcut bir Fluxer Plutonium aboneliği bulduk. Ödeme ayrıntılarını güncellemek veya yenileme durumunu kontrol etmek için aboneliğini güvenli faturalandırma portalından yönetebilirsin. Ödemeni az önce yaptıysan bir dakika bekleyip bu sayfayı yeniden aç.';

  @override
  String get premiumPurchasesDisabledTitle => 'Satın alımlar kullanılamıyor';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa $supportEmail ile iletişime geçin.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa bu sunucunun yöneticileriyle iletişime geç.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium satın almak için hesabını talep et.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium satın almadan önce e-postanı doğrulaman gerekiyor.';

  @override
  String get premiumPerkCommunities => 'Topluluklar';

  @override
  String get premiumPerkMessageCharacterLimit => 'Mesaj karakter sınırı';

  @override
  String get premiumPerkBookmarkedMessages => 'Yer işaretli mesajlar';

  @override
  String get premiumPerkFileUploadSize => 'Dosya yükleme boyutu';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Hareketli emoji kullanımı';

  @override
  String get premiumPerkVideoQuality => 'Video kalitesi';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Hareketli avatarlar ve profil banner\'ları';

  @override
  String get premiumPerkEarlyAccess => 'Yeni özelliklere erken erişim';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '4K/60fps\'ye kadar';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly veya $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'veya';

  @override
  String get storePlutoniumManageHeading => 'Aboneliğiniz';

  @override
  String get storePlutoniumCompareProfile =>
      'Her topluluk için ayrı bir profil';

  @override
  String get storePlutoniumCompareBadge => 'Profilinizdeki abone rozeti';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Kaydedebileceğiniz görüntülü arama arka planları';

  @override
  String get storePlutoniumCompareCommunities =>
      'Katılabileceğiniz topluluklar';

  @override
  String get storePlutoniumCompareCharacters => 'Tek bir mesajdaki karakterler';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Yer işaretlerine ekleyebileceğiniz mesajlar';

  @override
  String get storePlutoniumCompareUpload => 'Yükleyebileceğiniz en büyük dosya';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Daha sonrası için kaydedebileceğiniz medya öğeleri';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Mesajlarda hareketli emojiler kullanın';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Herhangi bir toplulukta özel emojiler ve çıkartmalar kullanın';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animasyonlu avatar ve profil banner\'ı';

  @override
  String get storePlutoniumCompareThemes => 'Uygulama için özel temalar';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'Visionary hakkında daha fazla bilgi edinin.';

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
      'Tüm sohbetlerde özel emojiler ve çıkartmalar';

  @override
  String get storePlutoniumHighlightProfile =>
      'Hareketli profil, rozet ve özel 4 haneli numara';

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
      'Siz iptal edene kadar App Store üzerinden otomatik olarak yenilenir.';

  @override
  String get storePlutoniumAppleEula =>
      'Apple\'ın standart Kullanım Koşulları (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Satın alımları geri yükle';

  @override
  String get storePlutoniumRestoreDone =>
      'Plutonium aboneliğiniz geri yüklendi.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Bu Apple Account için geri yüklenecek bir Plutonium aboneliği yok.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Satın alımlar geri yüklenemedi. Birazdan tekrar deneyin.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Zaten bir Fluxer Plutonium aboneliğiniz var.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Bu cihazdaki Apple Account, farklı bir Fluxer hesabı için zaten Plutonium ödemesi yapıyor.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium eklenmedi';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store satın alımınızı onayladı ancak Plutonium bu hesaba eklenemedi. Tekrar denemek için “Satın alımları geri yükle” seçeneğine dokunun veya sorun devam ederse destek ekibiyle iletişime geçin.';

  @override
  String get storePlutoniumWaiting =>
      'Satın alma işlemi alındı. Plutonium etkinleştirildiğinde burada görünecektir.';

  @override
  String get storePlutoniumApprovalPending =>
      'Satın alımınız onay bekliyor. Onaylandığında Plutonium hesabınıza eklenir.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium planları yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get storePlutoniumRetry => 'Tekrar dene';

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
      'Visionary zaten kalıcı erişim içerdiği için yinelenen bir aboneliğe gerek yok.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Gizlilik Paneli';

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
  String get audioAndVideoInCallBehaviorSectionTitle => 'Arama içi davranış';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Sesli ve görüntülü aramalardaki onay uyarılarını yönet.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Giriş ve çıkış';

  @override
  String get audioAndVideoInputDeviceLabel => 'Giriş aygıtı';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Çıkış cihazı';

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
      'Önerilen. Mikrofonunuzu temizleyerek net konuşma sağlar.';

  @override
  String get audioAndVideoDirectInputLabel => 'Doğrudan giriş';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sesinizi olduğu gibi gönderir. Harici ses yazılımı kullanıyorsanız en iyisidir.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Özel';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Gürültü engelleme, yankı giderme ve kazanç ayarlarını kendiniz yapın.';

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
      'Çok kısık duyulmaman için mikrofon ses düzeyini dengeler.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Gürültü geçidi';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Tüm arka plan gürültüsünü korur.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Vantilatör gibi sabit sesleri azaltır.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Sessiz olduğunda mikrofonunun sesini kapatır. Konuşurken gürültüyü kaldırmaz.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Önerilir. Konuşurken klavye sesi ve fan uğultusu gibi gürültüleri kaldırır.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested başlatılamadı. Bunun yerine $effective kullanılıyor.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Hoparlör sesinin mikrofona geri gitmesini engeller.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Ses işleme (doğrudan ve ham giriş)';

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
    return 'Görünüşe göre $processor kullanıyorsunuz. Üzerine Fluxer\'ın ses işlemesini de eklemek sesin dalgalanmasına veya bozulmasına neden olabilir. Doğrudan giriş, sesini hiç değiştirmeden aktarır.';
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
    return '$resolution çözünürlüğe kadar akıcı $frameRate FPS';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return '$resolution çözünürlüğe kadar, $frameRate FPS hızında keskin metinler';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Kendi değerlerini belirle';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return '$preset ön ayarı tarafından belirlenir. Buradan bir değer seçmek Özel moduna geçiş yapar.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Kaydettiğin $savedResolution çözünürlük ve $savedFrameRate FPS ayarı $premiumProductName gerektiriyor; bu yüzden paylaşımlar $resolution çözünürlük ve $frameRate FPS ile yapılıyor.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Ekran paylaşımı';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return '$premiumProductName ile HD ekran paylaşımının kilidini aç';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Ekranını yüksek çözünürlükte (1080p), Quad HD (1440p) veya orijinal kaynak çözünürlüğünde, 60 FPS\'e kadar paylaşın.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Uygulamada ekranını 1080p çözünürlükte, masaüstü uygulamasında ise Quad HD (1440p) veya orijinal kaynak çözünürlüğünde 60 FPS\'e kadar paylaş.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return '$premiumProductName al';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Gelişmiş video ayarları';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Gelişmiş medya ayarlarını aç';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Daha yüksek kare hızları $premiumProductName gerektirir';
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
  String get audioAndVideoScreenShareBitrateLabel => 'Bitrate';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'Otomatik modda bitrate, çözünürlüğüne ve kare hızına göre belirlenir. Yüksek değerler hızlı sahneleri daha net gösterir ancak daha fazla yükleme hızı harcar.';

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
    return 'Mesaj aldığınızda bildirim alın. Cihaz ayarlarınızda $productName için bildirimlere izin vermeniz gerekebilir. Kanal/topluluk bazında kontroller için bir topluluğun menüsünden bildirim ayarlarını açın.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Masaüstü bildirimlerini etkinleştir';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'İşletim sistemi bildirim merkezini kullanır. Kanal/topluluk bazında denetimler için bir topluluk simgesine sağ tıklayın ve bildirim ayarlarını açın.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Anlık bildirim hareketsizlik süresi';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName, bilgisayarınızın başındayken mobil cihazlarınıza anlık bildirim göndermemeye çalışır. Anlık bildirim almadan önce masaüstünde ne kadar süre hareketsiz kalmanız gerektiğini seçin.';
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
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => '@bahsedilmeyi tercih et';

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
      '@bahsedilmemeyi tercih et';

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
  String get notificationsTtsSectionTitle => 'Metin okuma bildirimleri';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts konuşma oynatmayı etkinleştir';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts mesajınızı sesli okusun. Bu ayar kapalıyken bu komutlar normal metin olarak kalır.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Oynatma hızını şuradan ayarla ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Erişilebilirlik';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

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
      'Yalnızca görüntülediğiniz kanalı seslendirir. Seslendirme kanallar arasında sizi takip eder.';

  @override
  String get notificationsTtsModeNeverName => 'Asla otomatik değil';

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
      'Mevcut bildirim sesi ayarlarınız korunacaktır.';

  @override
  String get notificationsSoundCooldownLabel => 'Ardışık mesajların sesini kıs';

  @override
  String get notificationsSoundCooldownDescription =>
      'Yalnızca bir sohbetteki ilk mesaj ses çalar. Hemen ardından gelen mesajlar siz açana kadar ses çalmaz. Uygulama açıkken size gelen mention\'lar (bahsetmeler) her zaman ses çalar.';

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
      'Bireysel sesler için özel ses düzeyleri ayarlayın. Geçersiz kılma yapılmayan sesler ana ses düzeyini takip eder.';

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
  String get notificationsSoundDeaf => 'Sesi sağırlaştır';

  @override
  String get notificationsSoundUndeaf => 'Ses sağırlaştırmasını kaldır';

  @override
  String get notificationsSoundUserJoin => 'Kullanıcı kanala katıldı';

  @override
  String get notificationsSoundUserLeave => 'Kullanıcı kanaldan ayrıldı';

  @override
  String get notificationsSoundUserMove => 'Kullanıcı kanalı taşıdı';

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
      'Push bildirim zaman aşımı güncellenemedi. Tekrar deneyin.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Bahsetme tercihi güncellenemedi. Tekrar deneyin.';

  @override
  String get notificationsPermissionDeniedTitle => 'Bildirimler engellendi';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Bildirimler etkinleştirilemedi. Devam etmek için bildirim iznine izin verin.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Anlık bildirim sağlayıcısı';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dağıtıcı';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Seçilmedi';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'Dağıtıcı seçin';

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
  String get userSettingsNavLanguageAndTime => 'Dil ve Saat';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Arayüz dili';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Uygulama genelinde kullanılacak dili seçin';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Saat biçimi';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Uygulama genelinde saatlerin nasıl görüntüleneceğini seçin';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Saat biçimi seçimi';

  @override
  String get languageAndTimeTimeFormatAuto => 'Otomatik';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 saat';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 saat';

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
  String get userSettingsNavDefaultApps => 'Varsayılan Uygulamalar';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Web Tarayıcısı';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Bir bağlantıya dokunduğunuzda hangi tarayıcının açılacağını seçin.';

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
      'Ana ekranınızda hangi simgenin görüneceğini seçin.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Ana ekranınızda hangi simgenin görüneceğini seçin. Simgeyi değiştirmek uygulamayı yeniden başlatır.';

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
      'Çökme ve performans verilerini paylaşarak Fluxer\'ın bu uygulamadaki hataları düzeltmesine yardımcı olun. Bu ayar varsayılan olarak kapalıdır.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Çökme ve performans raporları gönder';

  @override
  String get advancedCrashReportingDescription =>
      'Raporlar, başka bir sunucuya giriş yapmış olsan bile Fluxer\'ın hata izleyicisine gider. Bu yüklemeye ait rastgele bir kimlikle ilişkilendirilir ve hesap kimliğini, sunucu adlarını veya mesaj içeriğini içermez.';

  @override
  String get observabilityReportingConsentTitle =>
      'Çökmeleri düzeltmeye yardım edin';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer beklenmedik şekilde kapandı. Çökme raporu göndermek, sorunu daha hızlı bulup düzeltmemize yardımcı olur.';

  @override
  String get observabilityReportingConsentBody =>
      'Raporlar; çökme günlüklerini, hataları, performans verilerini, ağ isteği sürelerini ve bir soruna yol açan ekranlarla dokunuşları içerir ve bu sunucu için rastgele bir kimliğe bağlanır. Raporlar hiçbir zaman mesaj içeriği içermez ve yalnızca Fluxer\'ın kendi hata izleyicisine gider. Bunu istediğin zaman kapatabilirsin.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Daha sonra etkinleştirmek için Ayarlar → Gelişmiş → $reportingToggle yolunu izleyin.';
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
  String get advancedSettingsCategoryVoice => 'Sesli';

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
      'İmlecinizi takip eden Neko kedisi';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Sohbet girişinde Neko\'yu göster';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Sıçrama yakınlaştırma animasyonu';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Splash ekranından çıkarken logoyu küçült';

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
  String get advancedSettingEnableFavoritesLabel => 'Favorileri etkinleştir';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Uygulama genelinde favorileri göster';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Sesli kanala katılma davranışı';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Topluluk sesli kanallarına katılmak için onay veya çift tıklama';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Sesli kanallara katılmak için çift tıklama gerektir';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Sesli kanallara katılmadan önce onayla';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF\'leri seçiciden onay almadan otomatik olarak gönderin';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'GIF favorilerini kayıtlı medya olarak kaydet';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Yıldızlı GIF favorilerinin nasıl depolanacağını seçin';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medya düğmeleri';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Medya eklerinde ve gömülü içeriklerde hangi düğmelerin ve göstergelerin görüneceğini özelleştirin';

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
      'Gönderdiğiniz mesajlardaki URL\'lerden izleme parametrelerini otomatik olarak kaldırın';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Tüm harici bağlantılara güven';

  @override
  String get advancedSettingSearchEnginesLabel => 'Arama motorları';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Seçili metinden kullanılacak arama motorlarını yapılandırın';

  @override
  String get advancedSettingTranslatorsLabel => 'Çevirmenler';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Seçilen metinden kullanılan çeviri sağlayıcılarını yapılandırın';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Ters görsel arama';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Ters görsel arama sağlayıcıları';

  @override
  String get advancedSettingMessageActionBarLabel => 'Mesaj işlem çubuğu';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Mesajların üzerine gelindiğinde görünen işlem çubuğunu özelleştirin';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'İfade otomatik tamamlama';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Mesaj giriş alanında iki nokta üst üste yazdığınızda neyin görünmesini istediğinizi seçin';

  @override
  String get advancedSettingInputButtonsLabel => 'Mesaj giriş düğmeleri';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Mesaj girişinde hangi düğmelerin gösterileceğini seçin';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Mesaj gönderirken en alta kaydır';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Bir mesaj gönderdikten sonra sohbetin nasıl ilerleyeceğini seçin';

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
      'Sessize aldığınız kanalları topluluk kenar çubuklarından gizleyin';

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
  String get advancedSettingShowMediaFavoriteLabel => 'Favori düğmesini göster';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Gömülü içerik gizleme düğmesini göster';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Mesaj işlem çubuğunu göster';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Sadece daha fazla göster düğmesini göster';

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
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Kayıtlı medyayı ifade otomatik tamamlamada göster';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF düğmesini göster';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Medya düğmesini göster';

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
      'Ses menülerinde cihaza özel katılımcı ses seviyesi kaydırıcılarını göster';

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
      'Seçili metni ararken varsayılan olarak hangi arama motorunun kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Yerleşik arama motorları';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Yerleşik arama motorlarını etkinleştirin veya devre dışı bırakın. Etkin motorlar, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Özel arama motorları';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Özel URL deseniyle kendi arama motorlarınızı ekleyin. Arama metni için yer tutucu olarak \'$query\' kullanın.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Arama motoru ekle';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aşağıdan en az bir arama motorunu etkinleştirin.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Arama motorunu kaldır';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Varsayılan çevirmen';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Seçili metni çevirirken varsayılan olarak hangi çevirmenin kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Yerleşik çevirmenler';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Yerleşik çevirmenleri etkinleştirin veya devre dışı bırakın. Etkinleştirilen çevirmenler, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Özel çevirmenler';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Kendi çevirmenlerinizi özel bir URL deseniyle ekleyin. Çevrilecek metin için yer tutucu olarak \'$query\' kullanın.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Çevirmen ekle';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aşağıdan en az bir çeviri sağlayıcısını etkinleştirin.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Çevirmeni kaldır';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Varsayılan ters görsel arama';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Bir görseli ararken hangi ters görsel arama hizmetinin varsayılan olarak kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Yerleşik ters görsel arama';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Yerleşik ters görsel arama sağlayıcılarını etkinleştirin veya devre dışı bırakın. Etkin sağlayıcılar görsel seçeneklerinde görünür.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Özel ters görsel arama';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Özel bir URL deseniyle kendi ters görsel arama sağlayıcılarınızı ekleyin. Görsel URL\'si için yer tutucu olarak \'$url\' kullanın.';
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
      'Aşağıdan en az bir ters görsel arama sağlayıcısını etkinleştirin.';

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
    return '\'$query\' yerine arama metnini girin.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Çevrilecek metnin eklenmesi gereken yere \'$query\' ifadesini kullan.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Görsel URL\'sinin eklenmesi gereken yere \'$url\' ifadesini kullanın.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Ad gerekli.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URL deseni gerekli.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL deseni \'$query\' içermelidir.';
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
    return '$engineName kaldırmak istediğinizden emin misiniz?';
  }

  @override
  String get userSettingsNavApplications => 'Uygulamalar';

  @override
  String get userSettingsNavAppLogs => 'Uygulama Günlükleri';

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
  String get userSettingsNavLimitsConfig => 'Limitler Yapılandırması';

  @override
  String get userSettingsNavFeatureFlags => 'Özellik Bayrakları';

  @override
  String get userSettingsNavHelp => 'Yardım ve destek';

  @override
  String get userSettingsNavWhatsNew => 'Yenilikler';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labs\'a Katıl';

  @override
  String get userSettingsGiveFeedback => 'Geri bildirim ver';

  @override
  String get userSettingsNavAppLicenses => 'Uygulama Lisansları';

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
  String get quickSwitcherSearchPlaceholder =>
      'Kanallarda, kişilerde veya topluluklarda ara';

  @override
  String get quickSwitcherSearchFriends => 'Arkadaş ara';

  @override
  String get quickSwitcherNoMatchesFound => 'Eşleşme bulunamadı';

  @override
  String get quickSwitcherEmptyHint =>
      'Farklı bir ad deneyin veya sonuçları filtrelemek için @ / # / ! / * ön eklerini kullanın.';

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
    return '$itemLabel, çok yakında';
  }

  @override
  String get quickSwitcherSectionPeople => 'Kişiler';

  @override
  String get quickSwitcherSectionTextChannels => 'Metin kanalları';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Sesli kanallar';

  @override
  String get quickSwitcherSectionCommunities => 'Topluluklar';

  @override
  String get quickSwitcherHomeLabel => 'Giriş';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direkt mesajlar';

  @override
  String get quickSwitcherFavoritesLabel => 'Favoriler';

  @override
  String get quickSwitcherUserSettingsLabel => 'Kullanıcı ayarları';

  @override
  String get quickSwitcherNotificationsLabel => 'Bildirimler';

  @override
  String get quickSwitcherBookmarksLabel => 'Yer işaretleri';

  @override
  String get savedMessagesEmptyTitle => 'Yer işareti yok';

  @override
  String get savedMessagesEmptyBody =>
      'Mesajları daha sonra görmek için yer işaretlerine ekleyin.';

  @override
  String get savedMessagesEndBody => 'Burada başka gösterilecek bir şey yok.';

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
  String get quickSwitcherFriendsEmptyHint =>
      'Başlamak için bir arkadaş ekleyin.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Bu aramaya uyan arkadaş bulunamadı';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Farklı bir ad deneyin.';

  @override
  String get uiClose => 'Kapat';

  @override
  String get chatJumpToBottom => 'Aşağıya atla';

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
  String get mentionConfirmTitle => 'Herkesi etiketle?';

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
  String get instanceUrlPlaceholder => 'Sunucu URL\'sini gir (ör. fluxer.com)';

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
    return 'Bu sunucu, bu uygulama için güncel değil. $domain yöneticisinden Fluxer\'ı güncellemesini iste.';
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
    return '$domain sunucusunu son sunuculardan kaldır';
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
      'Herkese açık toplulukları keşfedin';

  @override
  String get discoveryListingSubheading =>
      'Topluluğunuzu buraya mı listelemek istiyorsunuz? Topluluğunuzun ayarları > Keşfet bölümündeki gereksinimleri karşılıyorsanız başvurun.';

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
    return '$communityName önizlemesi';
  }

  @override
  String get discoveryJoined => 'Katılundu';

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
  String get discoveryJoinErrorGenericTitle => 'Bu topluluğa katılamadınız';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Bir şeyler ters gitti. Lütfen birazdan tekrar deneyin.';

  @override
  String get discoveryJoinErrorFullTitle => 'Bu topluluk dolu';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Bu topluluk üye sınırına ulaştı, bu yüzden şu anda katılamazsınız.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Topluluk sınırına ulaştınız';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Katılabileceğiniz en fazla topluluk sayısına ulaştınız. Birinden ayrılıp tekrar deneyin.';

  @override
  String get discoveryJoinErrorBannedTitle => 'Bu topluluğa katılamazsınız';

  @override
  String get discoveryJoinErrorBannedMessage => 'Bu topluluktan yasaklandınız.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Bu topluluk artık kullanılamıyor';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Keşfet\'ten kaldırılmış veya yeni katılımları kapatmış olabilir. Sayfayı yenilediğinizde bir daha görmezsiniz.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Çok hızlı gidiyorsunuz';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Lütfen bir süre bekleyip tekrar deneyin.';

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
  String get guildNavbarGuildUnread => 'okunmadı';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anma',
      one: '1 anma',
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
  String get authCheckStillWorking => 'Hâlâ çalışıyor…';

  @override
  String get authVerificationFailed =>
      'Doğrulama tamamlanamadı. Tekrar deneyin.';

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
  String get friendsActiveNowTitle => 'Şu an seslide';

  @override
  String get friendsActiveNowEmptyTitle => 'Ses kanalında kimse yok';

  @override
  String get friendsActiveNowEmptyBody =>
      'Arkadaşlarınız sesli kanallarda aktif olduğunda etkinlikleri burada görünür.';

  @override
  String get friendsTabOnline => 'Çevrimiçi';

  @override
  String get friendsTabAll => 'Tümü';

  @override
  String get friendsTabPending => 'Beklemede';

  @override
  String get friendsTabBlocked => 'Engellendi';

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
      'Başka bir ad deneyin veya yazımınızı kontrol edin.';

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
  String get friendsEmptyBlockedBody => 'Kimseyi engellemediniz.';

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
  String get navHome => 'Ana Sayfa';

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
      'Botlardan direkt mesajlara izin ver';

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
      'Mesaj, resim, GIF ve emoji gönderin';

  @override
  String get guildNavbarVoiceChannel => 'Ses';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Sesli, görüntülü ve ekran paylaşımıyla birlikte takılın';

  @override
  String get guildNavbarLinkChannel => 'Bağlantı';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Harici bir web sitesine veya kaynağa hızlı erişim';

  @override
  String get guildNavbarNameLabel => 'Ad';

  @override
  String get guildNavbarNewChannelHint => 'yeni-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://ornek.com';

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
    return '$communityName davet et';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Alıcılar #$channelName kanalına yönlendirilecek';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Yönetici bu toplulukta davetleri durdurdu. Bağlantı oluşturulabilir fakat davetler açılana dek kullanılamaz.';

  @override
  String get guildNavbarSearchFriends => 'Arkadaş ara';

  @override
  String get guildNavbarNoFriendsYet => 'Henüz arkadaş yok';

  @override
  String get guildNavbarNoResults => 'Sonuç bulunamadı';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Veya bir arkadaşınıza davet bağlantısı gönderin:';

  @override
  String get guildNavbarInviteLink => 'Davet bağlantısı';

  @override
  String get guildNavbarCopy => 'Kopyala';

  @override
  String get guildNavbarCopied => 'Kopyalandı!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Davet bağlantınız 7 gün içinde sona erer.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Bu davet bağlantısının süresi hiç dolmaz.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Davet bağlantınız $duration içinde sona erer.';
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
  String get guildNavbarGrantTemporaryMembership => 'Geçici Üyelik Ver';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Rol atanmadığı sürece üyeler çevrimdışı olduklarında kaldırılacaktır';

  @override
  String get guildNavbarCreateNewLink => 'Yeni bağlantı oluştur';

  @override
  String get guildNavbarSent => 'Gönderildi';

  @override
  String get guildNavbarInvite => 'Davet Et';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Topluluktan ayrıl';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Bu topluluktan ayrılmak istediğinizden emin misiniz? Artık hiçbir mesajı göremeyeceksiniz.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Topluluktan ayrıl';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Bu topluluktaki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Burada, her kanalda gönderdiğiniz her mesajı kalıcı olarak silin. Geri alınamaz.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get guildNavbarDeletedYourMessages => 'Mesajlarınız silindi';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'Mesajlarınız silinemedi';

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
    return '$formattedTime kadar';
  }

  @override
  String get guildMenuSettingsGeneral => 'Genel';

  @override
  String get guildMenuSettingsRoles => 'Roller ve İzinler';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Çıkartmalar';

  @override
  String get guildMenuSettingsSafetyModeration => 'Güvenlik ve Moderasyon';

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
  String get guildMenuSettingsBans => 'Yasaklamalar';

  @override
  String get guildMenuSettingsChannels => 'Kanallar';

  @override
  String get guildSettingsNoPermission =>
      'Bu ayarlar sekmesini görüntüleme izniniz yok.';

  @override
  String get guildSettingsOverviewIconTitle => 'Simge';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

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
    return '\"$name\" Düzenle';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rol ayarlarını ve izinlerini yapılandırın';

  @override
  String get guildSettingsRolesDisplaySection => 'Göster';

  @override
  String get guildSettingsRolesRoleName => 'Rol adı';

  @override
  String get guildSettingsRolesRoleColor => 'Rol rengi';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Bir renk yazın (hex, rgb(), hsl() veya ad) ya da seçiciyi kullanın.';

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
    return 'Bu ayardan bağımsız olarak, \"$permission\" iznine sahip üyeler rolleri her zaman belirtebilir.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rol simgesi';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Bir görsel yükleyin veya bir emoji seçin. Üyelerde, simgesi olan en yüksek rollerinin simgesi görünür.';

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
      'Hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Bu dosya türü desteklenmiyor. Desteklenen türler: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Bu görsel yüklenemedi. Başka bir tane deneyin.';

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
  String get roleIconCropFailed => 'Simge kırpılamadı. Tekrar deneyin.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Rol simgesini yeniden konumlandırmak için sürükleyin ve yakınlaştırmak için kaydırma tekerleğini veya kıstırma hareketini kullanın. Önerilen minimum boyut $minimumWidth×$minimumHeight pikseldir.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Tüm izinleri hızlıca temizlemek için bu düğmeyi kullanın.';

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
  String get guildSettingsRolesHoistOrder => 'Yükseltme sırası';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Varsayılana sıfırla';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Üye listesinde görünme sıralarını özelleştirmek için rolleri sürükleyin.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Yükseltilmiş rol yok. Bir rolü burada görmek için \"Bu rolü ayrı göster\" seçeneğini etkinleştirin.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Bu izinleri düzenlemek için \"$permission\" iznine ihtiyacın var';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'En yüksek rolünüzle aynı veya daha üst bir rolü düzenleyemezsiniz';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Sahip olmadığınız bir izni veremezsiniz';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Bu izni kaldıramazsınız çünkü kendinizden de kaldırmış olursunuz';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roller başarıyla güncellendi';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol başarıyla oluşturuldu';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol başarıyla silindi';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Yükseltme sırası varsayılana sıfırlandı';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rol adı gerekli';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Kaydetmeden önce role bir ad verin.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Rol oluşturulamadı';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Roller güncellenemedi';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Rol silinemedi';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" silinemedi. Tekrar deneyin.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Yükseltme sırası sıfırlanamadı';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Birazdan tekrar deneyin.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '`$name` rolünü silmek istediğinizden emin misiniz? Bu role sahip olan üyeler artık bu role sahip olmayacak.';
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
      'Topluluğun değişiklikleri ve moderasyon eylemlerini içeren etkinlik günlüğünü okuyun.';

  @override
  String get permissionManageCommunity => 'Topluluğu yönet';

  @override
  String get permissionManageCommunityDescription =>
      'Ad, açıklama ve simge gibi genel ayarları düzenleyin.';

  @override
  String get permissionManageRoles => 'Rolleri yönet';

  @override
  String get permissionManageRolesDescription =>
      'Kendi en yüksek rolünüzün altındaki rolleri oluşturun, düzenleyin veya silin. Ayrıca kanal izin geçersiz kılmalarını düzenlemeye de olanak tanır.';

  @override
  String get permissionManageChannels => 'Kanalları yönet';

  @override
  String get permissionManageChannel => 'Kanalı yönet';

  @override
  String get permissionManageChannelDescription =>
      'Bu kanalı yeniden adlandırın ve ayarlarını düzenleyin.';

  @override
  String get permissionManagePermissions => 'İzinleri yönet';

  @override
  String get permissionManagePermissionsDescription =>
      'Bu kanaldaki roller ve üyeler için geçersiz kılmaları düzenleyin.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Bu kanal için webhook\'lar oluşturun, düzenleyin veya silin.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Bu kanalın üye listesini görün.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Bu kanal için davet bağlantılarını yönetin.';

  @override
  String get permissionOverwriteDeny => 'Reddet';

  @override
  String get permissionOverwriteInherit => 'Tarafsız (devral)';

  @override
  String get permissionOverwriteAllow => 'İzin ver';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Tüm izinleri hızlıca ayarlamak için bu düğmeleri kullanın.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanalları ve kategorileri oluşturun, düzenleyin veya silin.';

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
      'Kendi takma adınızı güncelleyin.';

  @override
  String get permissionManageNicknames => 'Takma adları yönet';

  @override
  String get permissionManageNicknamesDescription =>
      'Diğer üyelerin takma adlarını değiştirin.';

  @override
  String get permissionCreateEmojiStickers => 'Emoji ve çıkartma oluştur';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Yeni emoji ve çıkartmalar yükleyin, kendi oluşturduklarınızı yönetin.';

  @override
  String get permissionManageEmojiStickers => 'Emoji ve çıkartmaları yönet';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Diğer üyeler tarafından oluşturulan emojileri ve çıkartmaları düzenleyin veya silin.';

  @override
  String get permissionManageWebhooks => 'Webhook\'ları yönet';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhook\'ları oluşturun, düzenleyin veya silin.';

  @override
  String get permissionSendMessages => 'Mesaj gönder';

  @override
  String get permissionSendTtsMessages => 'TTS mesajları gönder';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Metin-konuşma mesajları gönder.';

  @override
  String get permissionManageMessages => 'Mesajları yönet';

  @override
  String get permissionManageMessagesDescription =>
      'Diğer üyelerin mesajlarını silin. Sabitleme ayrı olarak yönetilir.';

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
      'Diğer topluluklardaki emojileri kullanın.';

  @override
  String get permissionUseExternalStickers => 'Harici çıkartmaları kullan';

  @override
  String get permissionAddReactions => 'Tepki ekle';

  @override
  String get permissionAddReactionsDescription =>
      'Mesajlara yeni tepkiler ekleyin.';

  @override
  String get permissionBypassSlowmode => 'Yavaş modu atla';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Kanal başına mesaj gönderme hız limitlerini yok sayın.';

  @override
  String get permissionTimeOutMembers => 'Üyelere zaman aşımı uygula';

  @override
  String get permissionTimeOutMembersDescription =>
      'Üyelerin belirli bir süre boyunca mesaj göndermesini, tepki vermesini ve sesli sohbete katılmasını engelleyin.';

  @override
  String get permissionViewChannel => 'Kanalı görüntüle';

  @override
  String get permissionViewChannelMembers => 'Kanal üyelerini görüntüle';

  @override
  String get permissionViewChannelMembersDescription =>
      'Bu topluluktaki kanalların üye listesini görün.';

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
      'Bu izin olmadan bas konuş özelliği gerekir.';

  @override
  String get permissionPrioritySpeaker => 'Öncelikli konuşmacı';

  @override
  String get permissionMuteMembers => 'Üyelerin sesini kapat';

  @override
  String get permissionDeafenMembers => 'Üyeleri sağırlaştır';

  @override
  String get permissionMoveMembers => 'Üyeleri taşı';

  @override
  String get permissionMoveMembersDescription =>
      'Erişebildikleri kanallar arasında üyeleri sürükleyip bırakın.';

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
  String get permissionSendMessagesInPosts => 'Gönderilere yanıt ver';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Üyelerin gönderilere yanıt vermesine izin verir.';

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
  String get threadErrorTagNamesUnique => 'Etiket adları benzersiz olmalıdır.';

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
  String get threadBrowserSearch => 'Alt başlıklarda ara';

  @override
  String get threadBrowserSearchEmpty => 'Eşleşen alt başlık yok';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Farklı bir ad dene veya diğer sekmeye bak.';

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
      'Bu alt başlığı kanal listende takip etmek ve bildirim almak için katıl.';

  @override
  String get threadArchivedNotice =>
      'Bu alt başlık kapatıldı. Mesaj göndermek onu yeniden açar.';

  @override
  String get threadLockedNotice =>
      'Bu alt başlık kilitli. Yalnızca moderatörler mesaj gönderebilir.';

  @override
  String get threadArchive => 'Alt başlığı kapat';

  @override
  String get threadUnarchive => 'Alt başlığı yeniden aç';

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
      'Üyelerin mesaj gönderebilmek veya topluluk üyelerine DM gönderebilmek için nelere sahip olması gerektiğini seçin.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Rolü olan üyeler bu kontrolleri atlayabilir. Herkese açık alanlar için doğrulamayı etkinleştirmenizi öneririz.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Keşfet\'te listelenen topluluklarda en az e-posta doğrulaması gerekir. Topluluğunuz Keşfet\'te listelendiği sürece \"Yok\" seçeneğini seçemezsiniz.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Yetişkinlere uygun içerik ve içerik uyarıları';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Üyeler için müstehcen içerik etiketlemesini ve isteğe bağlı içerik uyarılarını yapılandırın.';

  @override
  String get guildSettingsModerationMatureToggle => 'Yetişkinlere uygun içerik';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Bu topluluğu müstehcen içerik barındırıyor olarak işaretleyin.';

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
      'Topluluk genelindeki moderatör eylemlerini takip edin.';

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
  String get guildSettingsAuditLogSomeone => 'birisi';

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
      'Kanal geçersiz kılma eklendi';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal geçersiz kılma güncellendi';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal geçersiz kılma kaldırıldı';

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
  String get auditLogActionMemberDisconnect => 'Üye bağlantısı kesildi';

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
    return '$actor $target kanalını oluşturdu.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor $target kanalını güncelledi.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor $target kanalını sildi.';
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
    return '$actor, $target kişisini başka bir sesli kanala taşıdı.';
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
    return '$actor, $target kişisini sesten ayırdı.';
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
  String get auditLogChangePausedInvites => 'Davetleri duraklattı.';

  @override
  String get auditLogChangeResumedInvites => 'Davetleri sürdürdü.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Ayrık banner\'ı açtı.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Ayrık banner\'ı kapattı.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına izin verdi.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına izin vermeyi durdurdu.';

  @override
  String get auditLogChangeHidOwnerCrown => 'Topluluk sahibi tacını gizledi.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Topluluk sahibi tacını gizlemeyi durdurdu.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına izin verdi.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına izin vermeyi durdurdu.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına izin verdi.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına izin vermeyi durdurdu.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Kanal $name olarak yeniden adlandırıldı.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Konu temizlendi.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Konuyu $topic olarak güncelledi.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Müstehcen içeriği etkinleştirdi.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Müstehcen içeriği devre dışı bıraktı.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '$nickname olarak ayarlandı.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname takma adı kaldırıldı.';
  }

  @override
  String get auditLogChangeMutedMember => 'Üyeyi susturdu.';

  @override
  String get auditLogChangeUnmutedMember => 'Üyenin susturmasını kaldırdı.';

  @override
  String get auditLogChangeDeafenedMember => 'Üye sağırlaştırıldı.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Üyenin sağırlaştırması kaldırıldı.';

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
      'Topluluğunuzda yapılandırılmış tüm webhook\'ları görüntüleyin ve yönetin.';

  @override
  String get guildSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Bu toplulukta henüz webhook yok. Bir tane oluşturmak için $channelSettingsPath adresine gidin.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu topluluğun webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olmanız gerekir.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Webhook\'lar yüklenemedi';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Webhook\'lar yüklenirken bir hata oluştu. Tekrar deneyin.';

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
      'Topluluğunuzu Keşfet\'te listeleyin, böylece başkaları bulup katılabilsin.';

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
    return 'Topluluğunuzun Keşfet\'te listelenebilmesi için en az $_temp0 olmalı.';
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
      'Topluluğunuz Keşfet\'te listeleniyor. Aşağıdan ilan ayrıntılarınızı güncelleyebilir veya kaldırmak için geri çekebilirsiniz.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Başvurunuz incelenmeyi bekliyor. İlan ayrıntılarınızı yine de güncelleyebilir veya başvuruyu geri çekebilirsiniz.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Topluluğunuzu en iyi tanımlayan kategoriyi seçin. Bunu istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Birincil dil';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Topluluğunuzdaki çoğu kişinin konuştuğu dil. Keşfet\'teki sonuçları filtrelemek için kullanılır.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Açıklama';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Topluluğunuzun neyle ilgili olduğunu açıklayın';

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
    return 'En fazla $maxTags etiket, insanların topluluğunuzu bulmasına yardımcı olur. İnsanlar Keşfet\'te arama yaptığında görünürler.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Bir etiket ekleyip Enter\'a basın';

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
    return 'En fazla $maxTags etiket ekleyebilirsiniz.';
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
  String get guildSettingsDiscoveryListingUpdated => 'Keşfet ilanı güncellendi';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Keşfet başvurusu geri çekildi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Başvuru geri çekilemedi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Birazdan tekrar deneyin.';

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
    return '$displayedCount / $totalCount toplam üye gösteriliyor';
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
    return '$productName\'e katılma tarihi';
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
      'Üyeler yüklenirken bir sorun oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get guildMembersIndexing => 'Üyeler yükleniyor…';

  @override
  String get guildMembersJoinSourceCreator => 'Topluluk kurucusu';

  @override
  String get guildMembersJoinSourceInvite => 'Davet et';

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
  String get guildMembersJoinedJustNow => 'Şimdi';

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
      'Bu topluluğun tüm davetlerini görüntüleyin. Yeni bir davet oluşturmak için bir kanala gidin ve davet düğmesini kullanın.';

  @override
  String get guildSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Bu topluluğun henüz davet bağlantısı yok. Kişileri davet etmek için bir kanala gidip davet oluşturun.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Davetler yüklenemedi';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Davetler yüklenirken bir hata oluştu. Tekrar deneyin.';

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
  String get guildSettingsInvitesRevokeFailedTitle => 'Davet geri alınamadı';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Bağlantı hâlâ çalışıyor olabilir. Birazdan tekrar deneyin.';

  @override
  String get guildSettingsBansDescription =>
      'Yasaklı kullanıcıları görüntüle ve yönet.';

  @override
  String get guildSettingsBansSearchHint => 'Yasaklıları ara';

  @override
  String get guildSettingsBansEmpty => 'Yasaklanmış kullanıcı yok.';

  @override
  String get guildSettingsBanExpiresLabel => 'Sona eriyor';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Aramanızla eşleşen yasaklama bulunamadı.';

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
    return 'Yasaklamayı $displayName için kaldırmak istediğinizden emin misiniz? Topluluğa yeniden katılabilirler.';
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
      'Bu topluluğu silmek istediğinizden emin misiniz? Bu işlem geri alınamaz. Tüm kanallar, mesajlar ve ayarlar kalıcı olarak silinecektir.';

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
      'Simgesini, adını, banner\'ını ve davet arka planını güncelle';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner yükle';

  @override
  String get guildSettingsOverviewIdleTitle => 'Boşta kalma ayarları';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK kanalı ve zaman aşımını yapılandırın';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem ve karşılama';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Sistem ve karşılama mesajları için hedefi seçin';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Varsayılan bildirimler';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250\'den fazla kişiye sahip topluluklar \"yalnızca bahsetmeler\" ayarına zorlanır. Orijinal ayarınız korunur ve topluluk 250 üyenin altına düşerse geri yüklenir.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Esnek metin kanalı adlarına izin ver';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Topluluk sahibi tacını gizle';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Ayrılmış başlık';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Banner\'ı topluluk başlığının altındaki kendi bölümünde gösterir.';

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
      'Davetinizin ziyaretçilere nasıl göründüğünü görün.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Metin kanalı adları';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'Topluluk sahibi tacı';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Topluluk sahibinin yanındaki taç simgesinin gösterilip gösterilmeyeceğini yapılandırın';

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
    return '\"$permission\" izni olmayanların görebileceklerini değiştirin';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Sahip olmayan üyeler için bir mesaj geçmişi eşik tarihi belirlemek üzere özel bir pencere kullanın $permission izni.';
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
      'Mesaj Geçmişini Oku izni olmayan üyeler bu tarihten sonra gönderilen mesajları görüntüleyebilir.';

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
      'Animasyonlu simgeler Animasyonlu Simge topluluk özelliğini gerektirir.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animasyonlu bannerlar Animasyonlu Banner topluluk özelliğini gerektirir.';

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
      'Hoş geldin ve sistem mesajları burada görünecektir.';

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
      'JPEG, PNG, WebP, AVIF. Maksimum 10MB. Minimum: 960×540 piksel (16:9). Sohbet davet gömmelerinde gösterilir.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'İçerik filtreleme';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Yetişkinlere yönelik içerik olarak işaretlenmemiş kanallardaki mesajları müstehcen içeriğe karşı otomatik olarak tarar.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Keşfet\'te listelenen toplulukların tüm üyelerden gelen mesajları taraması gerekir. Topluluğunuz Keşfet\'te listelendiği sürece bu ayarı değiştiremezsiniz.';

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
  String get guildSettingsContentFilterAll => 'Herkese filtre uygula';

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
      'Yöneticilerin yasaklama, atma, zaman aşımına uğratma veya mesaj silme işlemlerini gerçekleştirebilmeleri için iki aşamalı kimlik doğrulama gerektir.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Moderasyon işlemleri için 2FA zorunlu kıl';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Bu ayarı değiştirmek için hesabınızda 2FA\'yı etkinleştirin';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojileri ara';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji yükle';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji yuvaları';

  @override
  String get guildSettingsEmojiDropZone =>
      'Emoji dosyalarını buraya sürükleyip bırakın';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojiler yüklenemedi. Daha sonra tekrar deneyin.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Aramanızla eşleşen emoji bulunamadı.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Maksimum emoji sayısına ulaştınız. Yer açmak için mevcut emojilerden bazılarını silin.';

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
    return '$name: silinsin mi? Geri alınamaz.';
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
      'Emojilerinizin kopyalanmasına izin ver';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel emojilerinizde uygulama içi tek tıklamayla \"Klonla\" kısayolunu kullanabilir. Bu, onların görseli kaydedip kendilerinin yüklemesini engellemez.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Çıkartmalarının kopyalanmasına izin ver';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel çıkartmalarınızda uygulama içi tek tıklamayla \"Klonla\" kısayolunu kullanabilir. Bu, onların görseli kaydetmelerini ve kendilerinin yüklemesini engellemez.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Yalnızca \"$permission\" iznine sahip üyeler bunu değiştirebilir.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emoji kopyalama güncellenemedi';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Çıkartma kopyalama güncellenemedi';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Animasyonsuz emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animasyonlu emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Çıkartma ara';

  @override
  String get guildSettingsStickerSlotsTitle => 'Çıkartma yuvaları';

  @override
  String get guildSettingsStickerUploadTitle => 'Çıkartma yükle';

  @override
  String get guildSettingsStickerDropZone =>
      'Bir çıkartma dosyasını buraya sürükleyip bırakın (tek seferde bir tane)';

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
      'Çıkartmalar yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Aramanızla eşleşen çıkartma bulunamadı.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Çıkartma sınırına ulaştınız. Yer açmak için mevcut çıkartmalardan bazılarını silin.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Çıkartmalar 320x320 piksel boyutunda kaydedilir ve $maxSize boyutundan küçük olmalıdır. Statik görseller otomatik olarak yeniden boyutlandırılır ve sıkıştırılır. Animasyonlu çıkartmaların ve SVG\'lerin zaten bu sınıra uyması gerekir.';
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
  String get guildSettingsStickerDescriptionHint => 'Çıkartmayı açıklayın';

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
    return 'Webhook oluşturmak için $channelSettingsPath bölümünü açın. Mevcut tüm webhook\'ları buradan düzenleyebilir ve organize edebilirsiniz.';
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
  String get guildSettingsInvitesTableCreated => 'Oluşturuldu';

  @override
  String get guildSettingsInvitesTableExpires => 'Sona eriyor';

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
      'Mesaj göndermek için arkadaş seçin.';

  @override
  String get createDmSearchFriends => 'Arkadaş ara';

  @override
  String get createDmNoFriendsFound => 'Hiç arkadaş bulunamadı';

  @override
  String get createDmNoFriendsYet => 'Henüz hiç arkadaşınız yok';

  @override
  String get createDmClaimToStartDms =>
      'DM başlatmak için hesabınızı sahiplenin.';

  @override
  String get createDmVerifyToStartDms =>
      'DM başlatmak için e-postanızı doğrulayın.';

  @override
  String get createDmVerifyYourEmail => 'E-postanızı doğrulayın';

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
    return '$displayName adlı kişiyi kaldır';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Bu kullanıcılarla zaten bir grubunuz var. Yeni bir tane oluşturmak istediğinizden emin misiniz? Bu da sorun değil!';

  @override
  String get createDmNoActivityYet => 'Henüz bir etkinlik yok';

  @override
  String get createDmSomeUsersCantBeAdded => 'Bazı kullanıcılar eklenemiyor';

  @override
  String get createDmCreateWithoutThem => 'Onlarsız oluştur';

  @override
  String get createDmUnaddableIntro =>
      'Aşağıdaki kişiler bu grup DM\'ine eklenemiyor:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Kalan $count kişiyi ekleyerek grup DM\'sini oluşturup diğerlerini atla?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Grup DM oluşturmak için başka alıcı kalmadı.';

  @override
  String get createDmUnaddableUserNotFound => 'Kullanıcı bulunamadı';

  @override
  String get createDmUnaddableBlocked => 'Bu kullanıcıya mesaj gönderemezsiniz';

  @override
  String get createDmUnaddableNotFriends => 'Arkadaş listenizde değil';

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
      'Bahsedildiğiniz okunmamış kanallar arasında geçiş yap';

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
  String get keybindActionStartGroupDm => 'Grup DM başlat';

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
  String get keybindActionToggleSavedMedia => 'Kayıtlı medyayı aç/kapat';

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
  String get keybindActionPushToTalkPriority => 'Bas konuş (öncelikli)';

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
      'Tema stüdyosu açılır penceresini aç';

  @override
  String get keybindActionZoomIn => 'Yakınlaştır';

  @override
  String get keybindActionZoomOut => 'Uzaklaştır';

  @override
  String get keybindActionZoomReset => 'Yakınlaştırmayı sıfırla';

  @override
  String get clipboardPasteFailed =>
      'Yapıştıramadık. Panonuz boştu veya bu uygulama için engellenmişti.';

  @override
  String get homeQuickActionDms => 'DM\'ler';

  @override
  String get assistantNeedsLogin => 'Önce Fluxer\'ı aç ve oturum açın.';

  @override
  String get assistantNotInVoice => 'Bir aramada değilsiniz.';

  @override
  String get assistantNotFound => 'Fluxer bunu bulamadı.';

  @override
  String get assistantDmsDisabled =>
      'Bu sunucuda direkt mesajlar devre dışı bırakıldı.';

  @override
  String get assistantFailed => 'Fluxer bunu tamamlayamadı.';

  @override
  String get assistantOkMuted => 'Mikrofon kapatıldı.';

  @override
  String get assistantOkUnmuted => 'Mikrofon açıldı.';

  @override
  String get assistantOkLeftVoice => 'Sesli kanaldan ayrıldınız.';

  @override
  String get assistantOkJoinedVoice => 'Sesli kanala katılınıyor.';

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
  String get guildNavbarAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Diğer toplulukların kendi kanallarında takip edebileceği güncellemeler yayınla';

  @override
  String get channelDetailsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Diğer toplulukların bu kanalı takip etmesini ve yayınladıklarınızın kopyalarını almasını sağlar.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Duyuru kanalı olmaktan çıkılsın mı?';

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
      'Bu kanalı bir metin kanalına dönüştürürseniz onu takip eden tüm kanalların takibi kaldırılır.';

  @override
  String get channelSettingsConvertChannel => 'Dönüştür';

  @override
  String get channelSettingsConvertFailed => 'Bu kanal dönüştürülemedi';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Bu kanalı hâlâ başka kanallar takip ediyor. Dönüştürmeden önce bu takipleri kaldırın.';

  @override
  String get channelMenuFollow => 'Kanalı takip et';

  @override
  String get channelFollowTitle => 'Bu kanalı takip et';

  @override
  String get channelFollowBody =>
      'Yayınlanan mesajlarının nereye gideceğini seçin. Topluluk ayarları → Webhook\'lar bölümünden istediğiniz zaman takibi bırakabilirsiniz.';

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
      'Webhook\'ları yönetemediğiniz topluluklar ve kanallar gizlenir.';

  @override
  String get channelFollowEmpty =>
      'Hiçbir toplulukta webhook\'ları yönetemiyorsunuz. Bu kanalı takip etmesi için bir yöneticiden yardım isteyin.';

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
  String get channelFollowSuccessDismiss => 'Tamamdır!';

  @override
  String get channelFollowBarrier =>
      'Bu duyuruları seçtiğiniz bir kanalda almak için bu kanalı takip edin.';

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
      'Bir sorun oluştu. Lütfen birazdan tekrar deneyin.';

  @override
  String get chatMessagePublishLimitTitle => 'Yavaşlayın';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration sonra tekrar yayınlayabilirsiniz.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Çok hızlı yayın yapıyorsunuz. Birazdan tekrar deneyin.';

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
  String get chatMessageEditLimitTitle => 'Yavaşlayın';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Bu yayınlanmış mesajı $duration içinde tekrar düzenleyebilirsiniz.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Bu yayınlanmış mesajı çok hızlı düzenliyorsunuz. Lütfen bir süre sonra tekrar deneyin.';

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
      'Bu kanalın takip ettiği duyuru kanalları. Kopya almayı durdurmak için takibi bırakın.';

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
    return '$name takibi bırakılsın mı?';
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
      'Bu topluluk yüklenemedi. Bir süre sonra tekrar deneyin.';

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
      'Görsel ve videolar etrafında oluşturulan gönderiler';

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
  String get forumNoPostsHint => 'Burada sohbeti ilk başlatan siz olun.';

  @override
  String get forumNoSearchResults => 'Aramanızla eşleşen gönderi yok';

  @override
  String get forumNoSearchResultsHint =>
      'Farklı kelimeler deneyin veya etiket filtresini temizleyin.';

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
  String get forumPostStarterDeleted => 'İlk mesaj silindi.';

  @override
  String get forumPostBlockedAuthor => 'Engellediğiniz birinin gönderisi';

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
      other: 'En fazla $count etiket seçin.',
      one: 'En fazla 1 etiket seçin.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Gönderiyi sabitle';

  @override
  String get forumUnpinPost => 'Gönderiyi sabitlemeyi kaldır';

  @override
  String get forumMarkPostRead => 'Okundu olarak işaretle';

  @override
  String get forumReportPost => 'Gönderiyi bildir';

  @override
  String get forumCopyPostLink => 'Bağlantıyı kopyala';

  @override
  String get forumPostGuidelines => 'Gönderi kuralları';

  @override
  String get forumGuidelinesPlaceholder =>
      'İnsanlara burada ne paylaşmaları gerektiğini ve nasıl paylaşacaklarını anlatın.';

  @override
  String get forumPostTitle => 'Başlık';

  @override
  String get forumPostMessage => 'Mesaj';

  @override
  String get forumPostMessagePlaceholder => 'Gönderinizin ilk mesajını yazın';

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
  String get forumPostSubmit => 'Gönder';

  @override
  String get forumPostTitleRequired => 'Gönderinize bir başlık verin.';

  @override
  String get forumPostMediaRequired =>
      'Burada paylaşmak için en az bir görsel veya video ekleyin.';

  @override
  String get forumPostContentRequired =>
      'Bir mesaj yazın veya bir dosya ekleyin.';

  @override
  String get forumSortLatestActivity => 'Son etkinlik';

  @override
  String get forumSortCreationTime => 'Yayınlanma tarihi';

  @override
  String get forumLayoutList => 'Liste görünümü';

  @override
  String get forumLayoutGallery => 'Galeri görünümü';

  @override
  String get forumNewPostsUnread => 'Yeni gönderiler için okunmadı göster';

  @override
  String get forumNewPostsUnreadDescription =>
      'Biri gönderi oluşturduğunda bu kanalı okunmadı olarak işaretle.';

  @override
  String get forumPostSlowmode => 'Gönderi yavaş modu';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Gönderi oluşturma arasındaki bekleme süresi. \"$bypassSlowmodePermissionLabel\" bunu geçersiz kılabilir.';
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
  String get forumSetDefaultReaction => 'Bir emoji seçin';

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
      other: '$seconds saniye sonra tekrar gönderi paylaşabilirsiniz.',
      one: '1 saniye sonra tekrar gönderi paylaşabilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P modunda başlatılsın mı?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Ses ve görüntü, katılımcılar arasında daha düşük gecikmeyle doğrudan iletilir. Diğer katılımcılar IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamayan kişiler, biri standart aramaya geçene kadar katılamaz.';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P modunda başlat';

  @override
  String get voiceP2pStartStandard => 'Standart aramayı başlat';

  @override
  String get voiceP2pJoinTitle => 'P2P aramasına katılmak istiyor musunuz?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Bu arama katılımcıları doğrudan birbirine bağlar. Diğer katılımcılar IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsanız, biri standart aramaya geçene kadar katılamazsınız.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Bu kanal yalnızca P2P aramalarına izin verir. Katılımcılar doğrudan bağlanır ve IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsanız katılamazsınız.';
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
      'P2P aramalarına sormadan katıl. Diğer katılımcılar IP adresinizi görebilir.';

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
      'Doğrudan bağlantı kurulamadı. Aramadan ayrılın veya herkesi standart aramaya geçirin.';

  @override
  String get voiceP2pUnavailableError => 'P2P aramalar şu anda kullanılamıyor.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Bu arama P2P ve katılmak için onayınız gerekiyor.';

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
      'Bu arkadaşlık isteği artık mevcut değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get friendAcceptClaimToAccept =>
      'Arkadaşlık isteklerini kabul etmek için kaydını tamamla.';

  @override
  String get friendAcceptFailedMessage =>
      'Arkadaşlık isteği kabul edilemedi. Tekrar deneyin.';

  @override
  String get friendCancelFailedTitle => 'Arkadaşlık isteği iptal edilemedi';

  @override
  String get friendIgnoreFailedTitle => 'Arkadaşlık isteği yok sayılamadı';

  @override
  String get friendIgnoreFailedMessage =>
      'Arkadaşlık isteği yok sayılamadı. Tekrar deneyin.';

  @override
  String get friendRemoveFailedTitle => 'Arkadaş kaldırılamadı';

  @override
  String get friendRemoveFailedMessage =>
      'Bu arkadaş kaldırılamadı. Tekrar deneyin.';

  @override
  String get userBlockFailedTitle => 'Kullanıcı engellenemedi';

  @override
  String get userBlockSystemAccount => 'Bu hesap engellenemez.';

  @override
  String get userBlockFailedMessage =>
      'Bu kullanıcı engellenemedi. Tekrar deneyin.';

  @override
  String get userUnblockFailedTitle => 'Kullanıcının engeli kaldırılamadı';

  @override
  String get userUnblockFailedMessage =>
      'Bu kullanıcının engeli kaldırılamadı. Tekrar deneyin.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userName adlı kişiye gönderdiğiniz arkadaşlık isteği iptal edilsin mi?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Bir şeyler ters gitti';

  @override
  String get errorUnexpectedTryAgain =>
      'Beklenmedik bir hata oluştu. Tekrar deneyin.';

  @override
  String get errorTwoFactorRequiredTitle => 'İki aşamalı doğrulama gerekli';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Bu topluluk, moderasyon işlemleri için iki aşamalı doğrulama gerektiriyor. Devam etmek için hesabında 2FA\'yı kur.';

  @override
  String get errorTwoFactorRequiredSetUp => '2FA\'yı kur';

  @override
  String get memberRolesUpdateFailed =>
      'Bu üyenin rolleri güncellenemedi. Tekrar dene.';

  @override
  String get errorMessagingPausedTitle => 'Mesajlaşma duraklatıldı';

  @override
  String get errorMessagingPausedMessage =>
      'Hesabınızda mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postanıza göz atın, sizi tek bir kısa adım bekliyor.';

  @override
  String get errorFeatureDisabledTitle =>
      'Özellik geçici olarak devre dışı bırakıldı';

  @override
  String get errorFeatureDisabledMessage =>
      'Bu özellik duraklatıldı. Daha sonra tekrar deneyin.';

  @override
  String get dmErrorStartConversationTitle => 'Bu sohbet başlatılamadı';

  @override
  String get dmErrorCannotMessageMessage =>
      'Sizden mesaj kabul etmiyor olabilir veya artık ortak bir topluluğunuz olmayabilir.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Bu kullanıcı artık mevcut değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get dmErrorClaimMessage =>
      'Direkt mesaj göndermeden önce hesabını sahiplenmen gerekir.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Direkt mesaj göndermeden önce e-posta adresini doğrulaman gerekiyor.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Bu grupta çok fazla kişi var';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Grup DM\'lerinin izin verdiğinden daha fazla kişi eklediniz. Birkaç kişiyi çıkarıp tekrar deneyin.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Grup DM sınırına ulaştınız';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Sizin veya eklediğiniz kişinin açık grup DM sayısı üst sınıra ulaşmış. Birinden ayrılıp tekrar deneyin.';

  @override
  String get groupDmAddFailedTitle => 'Gruba eklenemedi';

  @override
  String get groupDmInviteFailedTitle => 'Davet bağlantısı oluşturulamadı';

  @override
  String get dmCloseFailedTitle => 'DM kapatılamadı';

  @override
  String get groupDmLeaveFailedTitle => 'Gruptan çıkılamadı';

  @override
  String get inviteJoinFailedTitle => 'Topluluğa katılamadınız';

  @override
  String get inviteErrorPausedMessage =>
      'Yöneticiler davetleri duraklattı, şu anda katılamazsınız.';

  @override
  String get inviteErrorAtCapacityTitle => 'Topluluk kapasiteye ulaştı';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Bu topluluk maksimum üye sınırına ulaştı ve şu anda yeni üye kabul etmiyor.';

  @override
  String get inviteErrorPresenceTitle => 'Ağ geçidi bağlantısı gerekli';

  @override
  String get inviteErrorPresenceMessage =>
      'Geçici davetler canlı bağlantı gerektirir. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get inviteErrorBannedTitle => 'Yasaklandınız';

  @override
  String get inviteErrorBannedMessage =>
      'Bu topluluktan yasaklandınız ve katılamazsınız.';

  @override
  String get inviteErrorIpBannedTitle => 'IP adresiniz yasaklandı';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP adresiniz bu topluluktan yasaklandı ve katılamazsınız.';

  @override
  String get inviteErrorClaimTitle => 'Hesap doğrulaması gerekli';

  @override
  String get inviteErrorClaimMessage =>
      'Önce hesabına bir e-posta ve şifre ekle.';

  @override
  String get leaveCommunityFailedTitle => 'Topluluktan ayrılınamadı';

  @override
  String get leaveCommunityFailedMessage =>
      'Şu anda ayrılamadınız. Birazdan tekrar deneyin.';

  @override
  String get chatSendFailedTitle => 'Mesajınız gönderilemedi';

  @override
  String get chatSendFailedMessage => 'Mesajınızı tekrar göndermeyi deneyin.';

  @override
  String get chatSendTooQuickTitle => 'Çok hızlı mesaj gönderiyorsunuz';

  @override
  String get chatRateLimitedMessage =>
      'Yavaşlayın — tekrar denemeden önce biraz bekleyin.';

  @override
  String get chatMatureContentTitle =>
      'Yetişkinlere yönelik içeriğe izin verilmiyor';

  @override
  String get chatMatureContentGuildMessage =>
      'Bu kanal yetişkinlere yönelik içerik olarak işaretlenmemiş. Yetişkinlere yönelik içerik yalnızca yetişkinlere yönelik olarak işaretlenmiş kanallarda gönderilebilir. Uygunsa bir moderatörden bu kanalı güncellemesini isteyin.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Siz veya mesajlaştığınız kişi direkt mesajlarda hassas medyayı engellemeyi seçmiş. Her ikiniz de bunu $settingsPath ayarlarından değiştirebilirsiniz.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Bu grup, yetişkinlere yönelik içerik için işaretlenmemiş. Gruptaki herkes 18 yaş veya üzeriyse grup sahibi, grup ayarlarından Yetişkinlere yönelik içeriği açabilir.';

  @override
  String get chatFileTooLargeTitle => 'Dosya boyutu çok büyük';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Yüklemeye çalıştığınız bir veya daha fazla dosya, dosya başına $maxSize olan maksimum boyut sınırını aşıyor.';
  }

  @override
  String get chatHeavyTitle => 'Vay canına, bu biraz fazla oldu';

  @override
  String get chatReactionsHeavyMessage =>
      'Bu çok fazla tepki almış bir mesaj. Daha fazla ekleyebilmek için bazı tepkileri kaldırmanız gerekiyor.';

  @override
  String get chatReactionTimedOut =>
      'Zaman aşımındayken yeni tepkiler ekleyemezsiniz.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '$count dosya',
    );
    return 'Bir seferde yalnızca $_temp0 yükleyebilirsiniz. Daha az dosyayla tekrar deneyin.';
  }

  @override
  String get chatEditTooQuickTitle => 'Mesajları çok hızlı düzenliyorsunuz';

  @override
  String get chatEditFailedMessage => 'Mesajınızı tekrar düzenlemeyi deneyin.';

  @override
  String get chatDeleteTooQuickTitle => 'Mesajları çok hızlı siliyorsunuz';

  @override
  String get chatDeleteTooQuickMessage =>
      'Daha fazla mesaj silmeden önce biraz bekleyin.';

  @override
  String get chatDeleteFailedTitle => 'Bu mesaj silinemedi';

  @override
  String get chatDeleteFailedMessage => 'Bu mesajı tekrar silmeyi deneyin.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Ek silinemedi';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Bu eki tekrar silmeyi deneyin.';

  @override
  String get chatAltTextFailedTitle => 'Alternatif metin güncellenemedi';

  @override
  String get chatAltTextUnknownMessage => 'Bu mesaj artık mevcut değil.';

  @override
  String get chatAltTextNoPermission => 'Bu mesajı düzenleyemezsiniz.';

  @override
  String get chatAltTextUnavailable =>
      'Düzenleme geçici olarak kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get chatAltTextFailedMessage =>
      'Alternatif metin güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get chatPinFailedTitle => 'Mesaj sabitlenemedi';

  @override
  String get chatUnpinFailedTitle => 'Mesajın sabitlemesi kaldırılamadı';

  @override
  String get chatPinFailedMessage =>
      'Bir sorun oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get chatPinBlockedMessage =>
      'Şu anda bu kullanıcıyla etkileşim kuramazsınız.';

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
    return '$_temp0 sınırına ulaştınız. Yenisini eklemek için birini kaldırın.';
  }

  @override
  String get savedMediaLimitTitle => 'Kayıtlı medya sınırına ulaşıldı';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıtlı medya öğesi',
      one: '$count kayıtlı medya öğesi',
    );
    return '$_temp0 sınırına ulaştınız. Yenisini eklemek için birini kaldırın.';
  }

  @override
  String get errorContentBlockedTitle => 'İçerik engellendi';

  @override
  String get errorContentBlockedMessage =>
      'İşleminiz güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsanız lütfen destek ekibiyle iletişime geçin.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'İşlemin güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsan lütfen bu sunucunun yöneticileriyle iletişime geç.';

  @override
  String get channelDeletedToast => 'Kanal silindi';

  @override
  String get categoryDeletedToast => 'Kategori silindi';

  @override
  String get channelDeleteNoPermissionTitle => 'Bunu silemezsiniz';

  @override
  String get channelDeleteNoPermissionChannel => 'Bu kanalı silme izniniz yok.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Bu kategoriyi silme izniniz yok.';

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
  String get emojiSlotsFullTitle => 'Kullanılabilir emoji alanı yok';

  @override
  String get stickerSlotsFullTitle => 'Kullanılabilir çıkartma alanı yok';

  @override
  String get emojiSomeFailedMessage =>
      'Bu dosyaları inceleyin ve daha küçük veya daha basit görsellerle tekrar deneyin.';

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
      'Bu emojiyi yeniden adlandıramazsınız';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Bu emojiyi yeniden adlandırma izniniz yok. Ad önceki haline döndürüldü.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Lütfen bir süre bekleyip yeniden adlandırmayı tekrar deneyin.';

  @override
  String get emojiRenameFailedMessage =>
      'Ad eski haline döndürüldü. Lütfen birazdan tekrar deneyin.';

  @override
  String get emojiDeleteGoneMessage => 'Zaten silinmiş gibi görünüyor.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Bu emojiyi silemezsiniz';

  @override
  String get emojiDeleteNoPermissionMessage => 'Bu emojiyi silme izniniz yok.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Lütfen bir süre bekleyip tekrar silmeyi deneyin.';

  @override
  String get stickerTooLargeTitle => 'Çıkartma çok büyük';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Yükleme hizmeti bu çıkartmayı $maxSize boyutundan büyük olduğu için reddetti. Daha küçük bir dosya, daha basit bir görsel veya daha kısa bir animasyon deneyin.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Bu çıkartma hazırlanırken bir sorun oluştu. Başka bir dosya deneyin veya bir süre sonra tekrar deneyin.';

  @override
  String get stickerUpdateFailedTitle => 'Bu çıkartma güncellenemedi';

  @override
  String get moderationTimeoutFailed =>
      'Üyeye zaman aşımı uygulanamadı. Tekrar deneyin.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Zaman aşımı kaldırılamadı. Tekrar deneyin.';

  @override
  String get moderationKickFailed => 'Üye atılamadı. Tekrar deneyin.';

  @override
  String get moderationBanFailed => 'Üye yasaklanamadı. Tekrar deneyin.';

  @override
  String get transferOwnershipFailedTitle => 'Sahiplik aktarılamadı';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Sahiplik şu anda $username kullanıcısına devredilemedi.';
  }

  @override
  String get revokeBanFailedTitle => 'Yasak kaldırılamadı';

  @override
  String get voiceModerationNoPermissionTitle => 'Bunu yapamazsınız';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Bu üyeye bu işlemi yapmak için izniniz yok.';

  @override
  String get voiceModerationLeftTitle => 'Aramadan ayrıldı';

  @override
  String get voiceModerationLeftMessage =>
      'Bu üye artık sesli sohbete bağlı değil.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Üye bulunamadı';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Bu üye artık toplulukta değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get voiceJoinTimedOut => 'Zaman aşımındayken katılamazsınız.';

  @override
  String get voiceJoinClaimAccount =>
      'Bu sesli kanala katılmak için hesabınızı sahiplenin.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Bire bir aramalar başlatmak veya bunlara katılmak için hesabınızı sahiplenin.';

  @override
  String get voiceJoinUserLimit =>
      'Bu sesli kanal kullanıcı sınırına ulaştı. Daha sonra tekrar deneyin veya farklı bir kanala katılın.';

  @override
  String get voiceJoinConnectionLimit =>
      'Bu sesli kanalın bağlantı sınırına ulaştınız.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Bu sesli kanal artık kullanılamıyor.';

  @override
  String get avatarUploadFailedTitle => 'Avatar yüklenemedi';

  @override
  String get bannerUploadFailedTitle => 'Banner yüklenemedi';

  @override
  String get animatedImageUseStatic =>
      'Bunun yerine sabit bir görsel yükleyin.';

  @override
  String get passkeyDeleteFailedTitle => 'Geçiş anahtarı silinemedi';

  @override
  String get premiumPaymentsUnavailableTitle => 'Ödemeler kullanılamıyor';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Ödemeler geçici olarak kullanılamıyor. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumNoSubscriptionTitle => 'Aktif abonelik yok';

  @override
  String get premiumNoSubscriptionMessage =>
      'Bu hesapta etkin bir abonelik bulamadık. Yenileyip tekrar deneyin.';

  @override
  String get premiumAlreadyCancelingTitle =>
      'Zaten iptal edilecek şekilde ayarlanmış';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Aboneliğiniz, faturalandırma döneminizin sonunda zaten iptal edilecek şekilde ayarlanmış.';

  @override
  String get premiumNotCancelingTitle => 'Aboneliğin iptali planlanmamış';

  @override
  String get premiumNotCancelingMessage =>
      'Aboneliğiniz iptal edilecek şekilde ayarlanmamış, bu yüzden yeniden etkinleştirilecek bir şey yok.';

  @override
  String get premiumCancelFailedTitle => 'Aboneliğiniz iptal edilemedi';

  @override
  String get premiumCancelFailedMessage =>
      'Aboneliğiniz iptal edilirken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumReactivateFailedTitle =>
      'Aboneliğiniz yeniden etkinleştirilemedi';

  @override
  String get premiumReactivateFailedMessage =>
      'Aboneliğiniz yeniden etkinleştirilirken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumRefundConfirmTitle =>
      'En son satın alımınızı iade etmek ister misiniz?';

  @override
  String get premiumRefundConfirmBody =>
      'Bu işlem, en son faturanızı iade eder ve ilgili tüm abonelikleri iptal eder. 30 gün boyunca yeniden kendiniz iade talep edemezsiniz.';

  @override
  String get premiumRefundConfirm => 'Satın almayı iade et';

  @override
  String get premiumRefundIssuedToast =>
      'İade yapıldı. Hesabınıza yansıması birkaç iş günü sürebilir.';

  @override
  String get premiumRefundOutsideWindowTitle => 'İade süresi doldu';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Son satın alımınız artık iade süresi içinde değil. Fatura sorunları için destek ekibiyle iletişime geçin.';

  @override
  String get premiumRefundCooldownTitle => 'Yakın zamanda para iadesi aldınız';

  @override
  String get premiumRefundCooldownMessage =>
      'Yakın zamanda zaten kendi kendine iade yaptınız. Bekleme süresi sona erdiğinde tekrar iade alabilirsiniz.';

  @override
  String get premiumRefundNothingTitle => 'İade edilecek bir şey yok';

  @override
  String get premiumRefundNothingMessage =>
      'Bu hesapta iade edilecek yakın tarihli bir satın alma işlemi bulamadık.';

  @override
  String get premiumRefundFailedTitle => 'Bu satın alma iade edilemedi';

  @override
  String get premiumRefundFailedMessage =>
      'Geri ödemeniz yapılırken bir sorun oluştu. Bu durum devam ederse destek ekibiyle iletişime geçin.';

  @override
  String get premiumVerifyEmailTitle => 'Önce e-postanızı doğrulayın';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName satın almadan önce e-postanızı doğrulamanız gerekiyor.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Ödeme yapılamıyor';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Bu hesap için ödeme engellendi. Yardıma ihtiyacınız olursa $supportEmail ile iletişime geçin.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Bu hesap için ödeme engellendi.';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain adresine bağlanılamıyor. İnternet bağlantınızı kontrol edip tekrar deneyin.';
  }

  @override
  String get appLockSettingTitle => 'Uygulama kilidi';

  @override
  String get appLockConfigure => 'Yapılandır';

  @override
  String get appLockSettingDescription =>
      'Fluxer, seçtiğiniz süre boyunca arka planda kaldıktan sonra PIN kodunuzu sorar. Uygulama kilidi, bu cihazdaki her hesap için geçerlidir.';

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
  String get appLockTurnOffConfirmTitle => 'Uygulama kilidini kapat?';

  @override
  String get appLockTurnOffConfirmBody => 'Fluxer PIN sormadan açılacak.';

  @override
  String get appLockEnterCurrentPinTitle => 'PIN girin';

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
      'Çok fazla denediniz. Tekrar denemeden önce bir süre bekleyin.';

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
  String get appLockBiometricFaceUnlock => 'Yüz Kilidi';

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
    return 'Fluxer\'ı açmak için PIN veya $method gerektir';
  }

  @override
  String get appLockBiometricSwitchHint => 'PIN kodun da çalışmaya devam eder';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first veya $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Ses tanılama verilerini kopyala';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Arama sorunlarını çözmeye yardımcı olmak için geliştiricilerle paylaş';

  @override
  String get voiceDiagnosticsCopied =>
      'Ses tanılama verileri panoya kopyalandı';

  @override
  String get voiceDiagnosticsInCallHint => 'Sesli aramada';

  @override
  String get oxygenUpdateAvailable => 'Güncelleme mevcut';

  @override
  String get oxygenUpdating => 'Güncelleniyor…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Güncelleniyor... %$percent';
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
  String get desktopDownloadsFileMissing => 'Dosya taşınmış veya silinmiş.';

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
  String get desktopTrayDisconnectVoice => 'Sesten ayrıl';

  @override
  String get desktopTrayCheckForUpdates => 'Güncellemeleri kontrol et';

  @override
  String desktopTrayUpdateNow(String productName) {
    return '$productName\'ı şimdi güncelle';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Derleme bilgisini kopyala';

  @override
  String desktopTrayRestart(String productName) {
    return '$productName \'ı yeniden başlat';
  }

  @override
  String desktopTrayQuit(String productName) {
    return '$productName\'dan çık';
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
  String get desktopSettingsCloseToTray => 'Sistem tepsisine kapat';

  @override
  String get desktopSettingsCloseToMenuBar => 'Menü çubuğuna kapat';

  @override
  String get desktopSettingsLaunchAtLogin => 'Oturum açıldığında başlat';

  @override
  String get desktopSettingsStartMinimized => 'Küçültülmüş olarak başlat';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'Oturum açıldığında başlatıldığında pencereyi açmak yerine sistem tepsisinde başlat';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'Oturum açıldığında başlatıldığında pencereyi açmak yerine menü çubuğunda başlat';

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
      'Linux görev çubukları yalnızca sayı gösterebildiğinden bahsetme içermeyen okunmamış mesajlar 1 olarak görünür. Bahsetmeler her zaman kendi sayısını gösterir.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Koyu görev çubuğu rozeti kullan';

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
  String get notificationsInAppLabel => 'Show in-app notifications';

  @override
  String get notificationsInAppDescription =>
      'Show a banner at the top of the app when a new message arrives while you\'re using it.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Double tap to open. Swipe left for the next notification.';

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
      'Tuş atamalarını cihazlar arasında senkronize et';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Bu hesapta oturum açmış her cihazda aynı özel tuş atamalarını ve bas-konuş ayarlarını kullan.';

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
      'Ekran paylaşımları için pencere içinde pencere görünümünü devre dışı bırak';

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
  String get entranceSoundAppliesTo => 'Şunlar için geçerli:';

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
    return '${seconds}sn';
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
  String get streamerModeHideInviteLinksLabel =>
      'Davetiye bağlantılarını gizle';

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
  String get languageAndTimeRegionalFormatSameAsLanguage => 'Dil ile aynı';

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
      'Metin içermeyen bir düzenlemeyi kaydetmek sadece ekleri korur.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Düzenlemek veya yanıtlamak için bir mesaja çift tıkla';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Kendi mesajını düzenlemek için veya başkasının mesajını yanıtlamak için çift tıkla.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'İfadeleri emojilere dönüştür';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Mesaj gönderdiğinde :) gibi metinleri 🙂 benzeri emojilere dönüştürür.';

  @override
  String get languageAndTimeSpellcheckTitle => 'İmla denetimi';

  @override
  String get languageAndTimeSpellcheckLabel => 'İmla denetimini etkinleştir';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Mesaj yazarken yanlış yazılan sözcüklerin altını çiz.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'İkinci aşama olarak bir geçiş anahtarı iste';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Oturum açarken şifrenden sonra bir geçiş anahtarı iste.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Geçiş anahtarı iki aşamalı doğrulaması güncellenemedi.';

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
  String get guildVanityUrlHint => 'topluluğun';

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
  String get guildVanityUrlRemoved => 'Özel URL kaldırıldı.';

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
      'Özel URL en fazla 32 karakter uzunluğunda olmalıdır.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Özel URL yalnızca harf, sayı ve aralarında tire işaretleri içerebilir.';

  @override
  String get operatorPassWallTitle => 'Operatörler duvarı';

  @override
  String get operatorPassWallShowMeLabel => 'Beni duvarda göster';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Profil değişikliklerini duvara gönder';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Adımı yıllık Operatörler listesine ekle';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Yıllık listeler, bir Fluxer sürümünün notlarına ve kaynak kodundaki bir dosyaya eklenir. Önceki sürümler ve başkalarının yaptığı kopyalar geri çağrılamaz.';

  @override
  String get operatorPassLabsTitle => 'Fluxer Labs';

  @override
  String get operatorPassLabsDescription =>
      'Geçiş kartın, kendi sunucunu kurma (self-hosting), botlar ve API hakkında konuşabileceğin Fluxer Labs içindeki #operators kanalını açar.';

  @override
  String get operatorPassShowOperatorsLabel => '#operators kanalını göster';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Bunu kapatmak, tekrar açana kadar #operators kanalına erişimini kaldırır.';

  @override
  String get operatorPassGreetingLabel => '#operators kanalında beni karşıla';

  @override
  String get operatorPassGreetingDescription =>
      'Geçiş kartın teslim edildikten veya bunu açtıktan kısa bir süre sonra #operators kanalında adınla seni karşılarız.';

  @override
  String get operatorPassUpdateFailed =>
      'Operatör Kartı ayarların güncellenemedi.';

  @override
  String get macPermissionMicrophone => 'Mikrofon';

  @override
  String get macPermissionCamera => 'Kamera';

  @override
  String get macPermissionScreenRecording => 'Ekran Kaydı';

  @override
  String get macPermissionInputMonitoring => 'Giriş İzleme';

  @override
  String get macPermissionMicrophonePurpose =>
      'Aramalarda insanların seni duymasını sağlar.';

  @override
  String get macPermissionCameraPurpose =>
      'Videoda insanların seni görmesini sağlar.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Ekranını veya bir pencereyi paylaşmana olanak tanır.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Bas-konuş ve tuş atamalarının diğer uygulamalarda çalışmasını sağlar.';

  @override
  String get macPermissionAllow => 'İzin Ver';

  @override
  String get macPermissionOpenSystemSettings => 'Sistem Ayarlarını Aç';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'macOS, $productName\'ı kapatıp yeniden açmayı isterse Sonra\'yı seç.';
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
    return '$productName\'ın ses, video, ekran paylaşımı ve tuş atamaları için kullandığı izinleri gözden geçir.';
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
  String get mediaPermissionBlockedMicrophoneTitle => 'Mikrofon izni gerekiyor';

  @override
  String get mediaPermissionBlockedCameraTitle => 'Kamera izni gerekiyor';

  @override
  String get mediaPermissionBlockedScreenTitle => 'Ekran kaydı izni gerekiyor';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName mikrofonuna erişim gerektiriyor. İşletim sistemi gizlilik ayarlarından mikrofon erişimine izin ver ve uygulamayı yeniden başlat.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName kamerana erişim gerektiriyor. İşletim sistemi gizlilik ayarlarından kamera erişimine izin ver ve uygulamayı yeniden başlat.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName ekran kaydı erişimi gerektiriyor. İşletim sistemi gizlilik ayarlarından ekran kaydına izin ver ve uygulamayı yeniden başlat.';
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
  String get emojiMenuFavorite => 'Emojiyi favorilere ekle';

  @override
  String get emojiMenuUnfavorite => 'Emojiyi favorilerden çıkar';

  @override
  String get emojiMenuCopyUrl => 'Emoji URL\'sini kopyala';

  @override
  String get emojiMenuOpenInBrowser => 'Emojiyi tarayıcıda aç';

  @override
  String get emojiMenuCopyId => 'Emoji kimliğini kopyala';

  @override
  String get stickerMenuFavorite => 'Çıkartmayı favorilere ekle';

  @override
  String get stickerMenuUnfavorite => 'Çıkartmayı favorilerden çıkar';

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
    return ':$sourceName: emojisi $targetName konumuna klonlandı';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return '$stickerName çıkartması $targetName konumuna klonlandı';
  }

  @override
  String get gifPickerImportFavorites => 'GIF\'leri içe aktar';

  @override
  String get gifPickerExportFavorites => 'GIF URL\'lerini dışa aktar';

  @override
  String get gifExportFailed => 'GIF URL\'leri dışa aktarılamadı';

  @override
  String get gifImportTitle => 'Favori GIF\'leri içe aktar';

  @override
  String get gifImportUrlsLabel => 'GIF URL\'leri';

  @override
  String get gifImportInstructions =>
      'GIF URL\'lerini aşağıya her satıra bir tane gelecek şekilde yapıştır.';

  @override
  String get gifImportLimitReached => 'Favori GIF sınırına ulaştın.';

  @override
  String get gifImportStart => 'İçe aktar';

  @override
  String get gifImportCancel => 'İçe aktarmayı iptal et';

  @override
  String get gifImportClose => 'Kapat';

  @override
  String get gifImportDone => 'Tamamlandı';

  @override
  String get gifImportMore => 'Daha fazla içe aktar';

  @override
  String get gifImportBackground =>
      'Bu pencereyi kapatabilirsin. İçe aktarma arka planda devam edecek.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'İçe aktarılıyor… $processedCount / $totalCount işlendi, $importedCount eklendi.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'İçe aktarma tamamlandı. $importedCount GIF eklendi.',
      one: 'İçe aktarma tamamlandı. 1 GIF eklendi.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'İçe aktarma tamamlandı. $importedCount GIF eklendi, $skippedCount tanesi atlandı (yinelenen veya sınır aşıldı).',
      one:
          'İçe aktarma tamamlandı. 1 GIF eklendi, $skippedCount tanesi atlandı (yinelenen veya sınır aşıldı).',
    );
    return '$_temp0';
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
  String get keybindActionToggleEmbeds => 'Önizleme gizlemeyi aç/kapat';

  @override
  String get chatMediaUrlCopied => 'URL panoya kopyalandı';

  @override
  String get chatMediaMoreActions => 'Daha fazla medya eylemi';

  @override
  String get chatMediaReverseImageSearch => 'Görseli tersine ara';

  @override
  String get chatMediaCopyAttachmentId => 'Ek kimliğini kopyala';

  @override
  String get chatMessageRemoveReactions => 'Tepkileri kaldır';

  @override
  String get searchProviderDefaultHint => 'Varsayılan';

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
  String get railMenuUnmuteDms => 'DM\'lerin sesini aç';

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
      'Bu ekran genişliğinde üye listesi kullanılamıyor';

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
      'Yüklemeden önce yorum ekleyebilirsin. Doğrudan yüklemek için Shift tuşuna basılı tut.';

  @override
  String get uploadDropDirectDescription =>
      'Dosyalar önizleme olmadan hemen gönderilir.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Yüklemeden önce yorum ekleyebilirsin. Yavaş mod sırasında doğrudan yükleme devre dışıdır.';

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
  String get userMenuChangeFriendNickname => 'Arkadaşının takma adını değiştir';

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
  String get userMenuRemoveFriend => 'Arkadaşı çıkar';

  @override
  String get userMenuReportMessage => 'Mesajı bildir';

  @override
  String get userMenuReportProfile => 'Profili bildi';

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
  String get userMenuCopyUserId => 'Kullanıcı ID\'sini kopyala';

  @override
  String get confirmShiftSkipTipLabel => 'İpucu:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Bu onayı atlamak için eylemi seçerken $key tuşunu basılı tut.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Rol ID\'sini kopyala';

  @override
  String get roleMenuDuplicate => 'Rolü kopyala';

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
  String get userProfileVoiceInVoice => 'Sesli kanalda';

  @override
  String get userProfileVoiceStreaming => 'Yayın yapıyor';

  @override
  String get userProfileVoiceJoin => 'Sese katıl';

  @override
  String get userProfileVoiceOpen => 'Sesi aç';

  @override
  String get userProfileVoiceActivityCall => 'Arama';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ve $count diğer arama',
      one: 'Ve 1 diğer arama',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Avatar URL\'sini kopyala';

  @override
  String get userProfileOpenAvatar => 'Avatarı tarayıcıda aç';

  @override
  String get userProfileReverseSearchAvatar => 'Avatarı tersine görsel ara';

  @override
  String get userProfileCopyBannerUrl => 'Banner URL\'sini kopyala';

  @override
  String get userProfileOpenBanner => 'Banner\'ı tarayıcıda aç';

  @override
  String get userProfileReverseSearchBanner => 'Banner\'ı tersine görsel ara';

  @override
  String get userProfileTabOverview => 'Genel Bakış';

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
  String get userProfileVoiceWatching => 'İzleniyor';

  @override
  String get userProfileVoiceCannotJoin => 'Bu sesli kanala katılamazsın';

  @override
  String get userProfileNotePlaceholder => 'Not eklemek için tıkla';

  @override
  String get userProfileMutualPlacesTitle => 'Ortak alanlar';

  @override
  String get userProfileMutualGroupsTitle => 'Ortak gruplar';

  @override
  String get keybindCheatsheetTitle => 'Tuş Atamaları';

  @override
  String get keybindSectionAccounts => 'Hesaplar';

  @override
  String get keybindActionSwitchVoiceChannel => 'Sesli kanalı değiştir';

  @override
  String get keybindActionToggleDownloads => 'İndirmeler panelini aç/kapat';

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
    return '$slot hesabına geç';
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
      'Varsayılan tuş atamasını devre dışı bırak';

  @override
  String get keybindsReEnableBuiltin =>
      'Varsayılan tuş atamasını yeniden etkinleştir';

  @override
  String get keybindsResetToBuiltin => 'Varsayılan ayara sıfırla';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return '$label eylemini varsayılana sıfırla';
  }

  @override
  String get keybindsAddAnotherCustom => 'Başka bir özel tuş ataması ekle';

  @override
  String get keybindsGlobalKeybind => 'Genel tuş ataması';

  @override
  String get keybindsDeleteKeybind => 'Tuş atamasını sil';

  @override
  String get keybindsResetToDefaults => 'Varsayılana sıfırla';

  @override
  String get keybindsResetAllTitle =>
      'Tüm tuş atamalarını varsayılana sıfırla?';

  @override
  String get keybindsResetAllDescription =>
      'Bu işlem tüm özel tuş atamalarını kaldırır ve varsayılan tüm tuş atamalarını yeniden etkinleştirir. Bu işlem geri alınamaz.';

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
  String get accountSwitcherSearch => 'Hesaplarda ara';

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
  String get voiceNoSpeakPermission => 'Bu kanalda konuşma iznin yok';

  @override
  String get voiceMenuInputProfile => 'Giriş profili';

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
      'Kamerası kapalı katılımcıları göster';

  @override
  String voiceMenuDevices(int count) {
    return '$count cihaz';
  }

  @override
  String get voiceMenuThisDevice => 'Bu cihaz';

  @override
  String get voiceMenuDesktopDevice => 'Masaüstü';

  @override
  String get voiceMenuMobileDevice => 'Mobil';

  @override
  String get voiceMenuMuteDevice => 'Cihazın sesini kapat';

  @override
  String get voiceMenuDeafenDevice => 'Cihazı sağırlaştır';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Cihazın kamerasını kapat';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Cihazın yayınını kapat';

  @override
  String get voiceMenuDisconnectDevice => 'Cihazın bağlantısını kes';

  @override
  String get voiceMenuCopyDeviceId => 'Cihaz ID\'sini kopyala';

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
      'Yayınını izlemek için birine çift tıkla.';

  @override
  String get voicePipResize => 'Resim içinde resmi yeniden boyutlandır';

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
      'Ekran paylaşımı önizlemeleri hakkında bilgi al';

  @override
  String get voiceScreenSharePreviewsTitle => 'Ekran paylaşımı önizlemeleri';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Ekran paylaşımları için önizleme kareleri yükle.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, bu sesli kanala bağlanma izni olan kişilerin izlemeden önce küçük resim görebilmesi için ekran paylaşımından ara sıra JPEG kareleri yükler.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, bu grup DM\'sindeki diğer kişilerin izlemeden önce küçük resim görebilmesi için ekran paylaşımından ara sıra JPEG kareleri yükler.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Önizlemeler etkinleştirildiğinde $productName, bu DM\'deki diğer kişinin izlemeden önce küçük resim görebilmesi için ekran paylaşımından ara sıra JPEG kareleri yükler.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Kişilerin bağlanmak için hâlâ izne ihtiyacı vardır ancak yayınını aktif olarak izlemeleri gerekmez.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Bu grup DM\'deki kişilerin küçük resmi görebilmesi için yayınını aktif olarak izlemesi gerekmez.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Önizleme görselleri teslimat amacıyla $productName tarafından geçici olarak depolanır ve uçtan uca şifrelenmez. Küçük resimler için ekran paylaşımı karelerinin yüklenmesini istemiyorsan önizlemeleri devre dışı bırak.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Önizlemelerin devre dışı bırakılması gelecekteki önizleme yüklemelerini durdurur. Mevcut önizleme görselleri, yayın sona erene veya önizleme yenilenene kadar görünür kalabilir.';

  @override
  String get stageAudienceHeading => 'Dinleyiciler';

  @override
  String get stageNotStarted => 'Bu sahne henüz başlamadı';

  @override
  String get stageEnded => 'Bu sahne sona erdi';

  @override
  String get stageJoin => 'Sahneye katıl';

  @override
  String get stageStart => 'Sahneyi başlat';

  @override
  String get stageEnd => 'Sahneyi sonlandır';

  @override
  String get stageEndConfirmTitle => 'Sahneyi sonlandır?';

  @override
  String get stageEndConfirmBody => 'Sahnedeki herkesin bağlantısı kesilir.';

  @override
  String get stageEditTopic => 'Konuyu düzenle';

  @override
  String get stageTopicLabel => 'Sahne konusu';

  @override
  String get stageTopicPlaceholder => 'Ne hakkında konuşacaksın?';

  @override
  String get stageTopicRequired => 'Sahne için bir konu ekle.';

  @override
  String stageTopicTooLong(int max) {
    return 'Konuyu en fazla $max karakter olarak tut.';
  }

  @override
  String get stageNotifyEveryone => '@everyone\'a bildir (herkese)';

  @override
  String get stageNotifyEveryoneDescription =>
      'Bu topluluktaki herkesten bahseder.';

  @override
  String get stageSaveTopic => 'Kaydet';

  @override
  String get stageRequestToSpeak => 'Konuşma isteği gönder';

  @override
  String get stageCancelRequest => 'İsteği iptal et';

  @override
  String get stageMoveToAudience => 'Dinleyicilere taşı';

  @override
  String get stageInviteToSpeak => 'Konuşmaya davet et';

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
  String get stageNotLive => 'Bu sahne canlı değil.';

  @override
  String get stageUnavailable =>
      'Sahneler şu anda bu toplulukta kullanılamıyor.';

  @override
  String get stageNotInStage => 'Bu üye artık sahnede değil.';

  @override
  String get stageRequestClock =>
      'Cihazının saati çok ileri ayarlanmış. Tarih ve saatini kontrol et, ardından tekrar el kaldır.';

  @override
  String get stageJoinFull => 'Bu sahne şu anda dolu. Biraz sonra tekrar dene.';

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
  String get channelA11yStageLive => 'canlı';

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
    return '$username artık konuşmacı.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username konuşma isteği gönderdi.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username sahne konusunu $topic olarak değiştirdi.';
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
  String get permissionModerateStage => 'Moderate stage';

  @override
  String get permissionModerateStageDescription =>
      'Lets members invite speakers, move speakers back to the audience, change the topic and start or end the stage in stage channels. Does not let them edit or delete channels.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Lets members invite speakers, move speakers back to the audience, change the topic and start or end this stage. Does not let them edit or delete the channel.';

  @override
  String get permissionCategoryStage => 'Sahne';

  @override
  String get auditLogActionStageInstanceCreate => 'Sahne başlatıldı';

  @override
  String get auditLogActionStageInstanceUpdate => 'Sahne güncellendi';

  @override
  String get auditLogActionStageInstanceDelete => 'Sahne sonlandırıldı';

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
      other: '$countString konuşmacı',
      one: '$countString konuşmacı',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'Konuşmacılar';

  @override
  String get stageNobodySpeaking => 'Şu anda kimse konuşmuyor.';

  @override
  String get stageNobodyListening => 'Henüz kimse dinlemiyor.';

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
  String get stageSpeakOnStage => 'Sahnede konuş';

  @override
  String get stageAcceptInvite => 'Kabul et';

  @override
  String get stageDeclineInvite => 'Reddet';

  @override
  String get stageMute => 'Sahnenin sesini kapat';

  @override
  String get stageUnmute => 'Sahnenin sesini aç';

  @override
  String get stageMoreOptions => 'Daha fazla sahne seçeneği';

  @override
  String get stageRoleListening => 'Dinleniyor';

  @override
  String get stageRoleHandRaised => 'El kaldırdın';

  @override
  String get stageRoleSpeaker => 'Konuşmacısın';

  @override
  String get stageRequestsToSpeak => 'Konuşma istekleri';

  @override
  String get stageNoRequests => 'İstek yok';

  @override
  String get stageNoRequestsDescription =>
      'Konuşma istekleri burada görünecektir.';

  @override
  String get stageAllowRequests => '@everyone için isteklere izin ver';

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
      'Konuşmacılar dinleyicilere taşınır ve kimsenin bağlantısı kesilmez.';

  @override
  String get stageEndTooTitle => 'Sahneyi de sonlandırmak istiyor musun?';

  @override
  String get stageEndTooBody => 'Sahnedeki son moderatör sensin.';

  @override
  String get stageJustDisconnect => 'Hayır, sadece bağlantıyı kes';

  @override
  String get stageDisconnectAndEnd => 'Bağlantıyı kes ve sonlandır';

  @override
  String get stageInvitedNotice => 'Konuşmaya davet edildin.';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, konuşmaya davet edildi';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name el kaldırdı';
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
    return '$channel kanalında $topic hakkında konuşmaya davet edildin.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return '$channel kanalında konuşmaya davet edildin.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Bir moderatör seni dinleyicilere taşıdı.';

  @override
  String get stageStartDescription => 'Bir konu seç ve yayına geç.';

  @override
  String get stageJoinWithoutStarting => 'Başlatmadan devam et';

  @override
  String get stageJoinWithoutStartingDescription =>
      'Mikrofon kontrolü için. Hazır olduğunda başlat.';

  @override
  String get stageJoinAndWait => 'Şimdi katılıp bekleyebilirsin.';

  @override
  String get stageChat => 'Sohbet';

  @override
  String get stageFullScreen => 'Tam ekran';

  @override
  String get stageExitFullScreen => 'Tam ekrandan çık';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, konuşmacı';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, konuşmacı, sesi kapalı';
  }

  @override
  String get stageModerator => 'Sahne moderatörü';

  @override
  String get stageLiveNow => 'Şu an canlı';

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
    return '$name şu anda konuşuyor.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kişi konuşuyor.',
      one: '$countString kişi konuşuyor.',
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
  String get stageJoinConfirmBody => 'Bu sahneye dinleyici olarak katıl?';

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
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, image',
      'gif': '$name, GIF',
      'video': '$name, video',
      'audio': '$name, audio',
      'other': '$name',
    });
    return '$_temp0';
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
      'Anonymous poll. Other members and moderators can\'t see how you vote.';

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
  String get emojiMenuPinToTop => 'Pin to top';

  @override
  String get emojiMenuUnpinFromTop => 'Unpin from top';

  @override
  String get stickerMenuPinToTop => 'Pin to top';

  @override
  String get stickerMenuUnpinFromTop => 'Unpin from top';

  @override
  String get bookmarksSearchPlaceholder => 'Search bookmarks';

  @override
  String get bookmarksOnlyWithFiles => 'Only with files';

  @override
  String get bookmarksNoLongerAvailable => 'No longer available';

  @override
  String get bookmarksEditedAfterSave => 'Edited after you saved it';

  @override
  String bookmarksSavedOn(String date) {
    return 'Saved $date';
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
      'You lost access to this saved message. Remove?';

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
  String get favoriteItemsUploadFile => 'Upload file';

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
  String get favoriteItemsAddFromLink => 'Add from link';

  @override
  String get favoriteItemsLinkLabel => 'Link';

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
}
