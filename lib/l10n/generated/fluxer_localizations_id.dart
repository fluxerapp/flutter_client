// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class FluxerLocalizationsId extends FluxerLocalizations {
  FluxerLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get chatJumpToPresent => 'Lompat ke pesan terbaru';

  @override
  String get chatViewingOlderMessages => 'Kamu sedang melihat pesan lama';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Lompat ke pesan pertama yang belum dibaca';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get chatNewMessagesBarMarkRead => 'Tandai sudah dibaca';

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

    return '$unreadCountString+ pesan baru sejak $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount pesan baru',
      one: '$unreadCount pesan baru',
    );
    return '$_temp0 sejak $compactTime';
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

    return '$unreadCountString+ baru sejak $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount baru',
    );
    return '$_temp0 sejak $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Ada yang salah dengan instance ini.\nSeharusnya segera diperbaiki!';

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
  String get gatewayReconnectingToast => 'Menyambungkan ulang…';

  @override
  String get gatewayReconnectTryAgain => 'Coba lagi';

  @override
  String get gatewayConnectedToast => 'Terhubung';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Kamu sedang offline. Fluxer akan terhubung kembali saat kamu online lagi.';

  @override
  String get sessionExpiredToast =>
      'Sesi Anda telah kedaluwarsa. Silakan masuk lagi.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Akunmu akan dihapus pada $date. Masuk sebelum tanggal itu akan membatalkan penghapusan.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Akunmu dijadwalkan untuk dihapus. Masuk sebelum tanggal penghapusan akan membatalkannya.';

  @override
  String get accountDeletionImmediateNotice =>
      'Kami sedang menghapus akunmu sekarang. Jika akunmu punya alamat email, kami akan mengirim email kepadamu setelah selesai.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Kami sedang menghapus akunmu sekarang.';

  @override
  String get accountDisabledNotice =>
      'Akunmu dinonaktifkan. Masuk lagi kapan pun kamu ingin menggunakannya.';

  @override
  String splashStartupFailed(String error) {
    return 'Gagal memulai: $error';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get splashConnectionLost => 'Koneksi terputus';

  @override
  String get splashViewOnStatusPage => 'Lihat di halaman status';

  @override
  String get splashConnectionIssuesPrompt => 'Ada masalah koneksi?';

  @override
  String get splashStatusPageLink => 'Halaman status';

  @override
  String get splashReadIncident => 'Baca insiden';

  @override
  String get splashIncidentHistory => 'Riwayat insiden';

  @override
  String get nagbarLearnMore => 'Pelajari selengkapnya';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Pemeliharaan terjadwal pada $localizedTime. Perkiraan durasi: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Pemeliharaan sedang berlangsung. Perkiraan durasi: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Pemeliharaan selesai.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hai $displayName, klaim akunmu agar tidak kehilangan akses.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hai $displayName, mohon verifikasi alamat emailmu.';
  }

  @override
  String get verificationResendEmail => 'Kirim ulang email';

  @override
  String get verificationEmailSent =>
      'Email verifikasi telah dikirim. Periksa kotak masukmu.';

  @override
  String get verificationEmailRateLimited =>
      'Kamu sudah terlalu banyak meminta email verifikasi. Tunggu sebentar lalu coba lagi.';

  @override
  String get nagbarOpenSettings => 'Buka pengaturan';

  @override
  String get systemPermissionSettingsTitle => 'Aktifkan izin';

  @override
  String get systemPermissionSettingsOpenSettings => 'Buka pengaturan';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName tidak memiliki akses ke mikrofon Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName tidak memiliki akses ke kamera Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName tidak memiliki akses ke pustaka foto Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName tidak punya izin untuk mengirim notifikasi. Anda bisa mengaktifkannya di pengaturan perangkat Anda.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Langganan Anda gagal diperpanjang, tetapi Anda masih memiliki akses ke keuntungan $productName hingga $graceDate. Ambil tindakan sekarang atau Anda akan kehilangan semua keuntungan.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Langganan $productName-mu gagal diperpanjang. Kamu tetap mendapatkan keuntungan $productName hingga $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Langganan $productName Anda telah kedaluwarsa. Perbarui sekarang untuk mempertahankan keuntungan Anda.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Langganan $productName-mu telah kedaluwarsa.';
  }

  @override
  String get nagbarManageSubscription => 'Kelola langganan';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Selamat datang di $productFullName. Jelajahi keuntungan $productName Anda dan kelola langganan Anda.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Lihat fitur $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Anda punya kode hadiah baru yang menunggu di inventaris hadiah Anda.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Anda punya $count kode hadiah baru yang menunggu di inventaris hadiah Anda.';
  }

  @override
  String get nagbarViewGiftInventory => 'Lihat inventaris hadiah';

  @override
  String get nagbarVisionaryMfa =>
      'Aktifkan autentikasi dua faktor untuk melindungi akun Visionary Anda.';

  @override
  String get nagbarEnableMfa => 'Aktifkan 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Aktifkan notifikasi agar Anda tidak melewatkan pesan dan sebutan.';

  @override
  String get nagbarEnableNotifications => 'Aktifkan notifikasi';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Masukkan alamat email yang valid.';

  @override
  String get password => 'Kata sandi';

  @override
  String get forgotPassword => 'Lupa kata sandimu?';

  @override
  String get logIn => 'Masuk';

  @override
  String get logInWithPasskey => 'Masuk dengan passkey';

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
          'Dengan masuk, Anda menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan masuk, Anda menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan masuk, Anda menyetujui <privacy>Kebijakan privasi</privacy>.',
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
    return 'Lanjutkan dengan $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Masuk dengan penyedia single sign-on organisasimu.';

  @override
  String get failedToStartSso => 'Gagal memulai SSO';

  @override
  String get ssoCancelled => 'Login SSO dibatalkan';

  @override
  String preferSso(String provider) {
    return 'Lebih suka pakai SSO? Lanjutkan dengan $provider.';
  }

  @override
  String get needAccountPrompt => 'Butuh akun? ';

  @override
  String get register => 'Daftar';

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
  String get orDivider => 'ATAU';

  @override
  String get cancel => 'Batal';

  @override
  String get ipAuthCheckEmail => 'Cek emailmu';

  @override
  String ipAuthDescription(String email) {
    return 'Kami mengirimkan tautan ke email Anda untuk mengotorisasi login ini. Silakan buka kotak masuk Anda di $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Koneksi terputus';

  @override
  String get ipAuthConnectionLostDescription =>
      'Kami kehilangan koneksi saat menunggu otorisasi. Coba lagi.';

  @override
  String get ipAuthLinkExpired => 'Tautan masuk kedaluwarsa';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Tautan otorisasi ini telah kedaluwarsa. Silakan masuk lagi.';

  @override
  String get ipAuthResendEmail => 'Kirim ulang email';

  @override
  String get ipAuthResent => 'Dikirim ulang';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}d';
  }

  @override
  String get back => 'Kembali';

  @override
  String get next => 'Berikutnya';

  @override
  String get create => 'Buat';

  @override
  String get mfaTitle => 'Autentikasi dua faktor';

  @override
  String get mfaChooseMethod => 'Pilih metode verifikasi';

  @override
  String get mfaMethodTotp => 'Aplikasi Authenticator';

  @override
  String get mfaMethodWebauthn => 'Kunci keamanan / passkey';

  @override
  String get mfaTotpDescription =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda atau salah satu kode cadangan Anda.';

  @override
  String get mfaCodeLabel => 'Kode';

  @override
  String get mfaTryAnotherMethod => 'Coba metode lain';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkey dari instance ini tidak berfungsi di aplikasi ini, dan akunmu tidak punya metode verifikasi lain. Masuklah melalui web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Coba kunci keamanan/passkey saja';

  @override
  String get mfaUseBackupCode => 'Gunakan kode cadangan';

  @override
  String get mfaUseAuthenticatorCode =>
      'Gunakan kode dari aplikasi autentikator';

  @override
  String get accountSelectorTitle => 'Pilih akun';

  @override
  String get accountSelectorDescription =>
      'Pilih akun untuk melanjutkan, atau tambahkan akun lain.';

  @override
  String get accountAdd => 'Tambah akun';

  @override
  String get accountRemoveDescription =>
      'Ini akan menghapus sesi tersimpan untuk akun ini.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Keluar dari $identifier?';
  }

  @override
  String get accountExpired => 'Kedaluwarsa';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Sesi Anda untuk $name telah kedaluwarsa. Silakan masuk lagi.';
  }

  @override
  String get accountManageTitle => 'Kelola akun';

  @override
  String get accountSwitchFailed => 'Tidak dapat beralih akun. Coba lagi.';

  @override
  String get profileTabMenuSwitchAccounts => 'Ganti akun';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Atur status';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Tidak aktif';

  @override
  String get statusDnd => 'Jangan ganggu';

  @override
  String get statusInvisible => 'Tidak terlihat';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Sampai saya mengubahnya';

  @override
  String get statusDontClear => 'Jangan hapus';

  @override
  String get statusFor10Seconds => 'Selama 10 detik';

  @override
  String get statusClearAfter10Seconds => '10 detik';

  @override
  String get statusClearAfter15Minutes => '15 menit';

  @override
  String get statusClearAfter30Minutes => '30 menit';

  @override
  String get statusClearAfter1Hour => '1 jam';

  @override
  String get statusClearAfter3Hours => '3 jam';

  @override
  String get statusClearAfter4Hours => '4 jam';

  @override
  String get statusClearAfter8Hours => '8 jam';

  @override
  String get statusClearAfter24Hours => '24 jam';

  @override
  String get statusClearAfter3Days => '3 hari';

  @override
  String get statusDndDescription =>
      'Kamu tidak akan menerima notifikasi di desktop';

  @override
  String get statusInvisibleDescription => 'Kamu akan terlihat offline';

  @override
  String get customStatusSetTitle => 'Atur status kustom';

  @override
  String get customStatusCurrentHint => 'Status kustom';

  @override
  String get customStatusClear => 'Hapus status kustom';

  @override
  String get customStatusPlaceholder => 'Ada apa?';

  @override
  String get customStatusChooseEmoji => 'Pilih emoji';

  @override
  String get customStatusClearAfter => 'Hapus setelah';

  @override
  String get customStatusSave => 'Simpan';

  @override
  String get accountActive => 'Akun aktif';

  @override
  String get signOut => 'Keluar';

  @override
  String get suspendedTemporaryTitle => 'Akun Ditangguhkan';

  @override
  String get suspendedBannedTitle => 'Akun diblokir';

  @override
  String get suspendedClosedTitle => 'Akun ditutup';

  @override
  String get suspendedWhatHappened => 'Apa yang terjadi';

  @override
  String get suspendedWhy => 'Alasan';

  @override
  String get suspendedHowWeDecided => 'Cara kami memutuskan';

  @override
  String get suspendedHowToAppeal => 'Cara mengajukan banding';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Catatan dari tim kami: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID keputusan: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Aturan: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email dan sertakan nama penggunamu.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email paling lambat $deadline. Sertakan ID keputusan dan nama penggunamu. Banding tidak dipungut biaya, dan setiap banding ditinjau oleh seorang manusia.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email paling lambat $deadline. Jika bisa, kirim dari alamat email yang terdaftar di akunmu, dan sertakan ID keputusan. Banding tidak dipungut biaya, dan setiap banding ditinjau oleh seorang manusia.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Untuk meminta kami menghapus akun dan datamu, kirim email ke $email dari alamat yang terdaftar di akunmu.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Untuk meminta kami menghapus akun dan datamu, kirim email ke $email dan sertakan nama penggunamu.';
  }

  @override
  String get suspendedBackToLogin => 'Kembali ke Login';

  @override
  String get forgotPasswordTitle => 'Lupa kata sandimu?';

  @override
  String get forgotPasswordDescription =>
      'Masukkan alamat emailmu dan kami akan mengirimkan tautan untuk mengatur ulang kata sandimu.';

  @override
  String get forgotPasswordSubmit => 'Kirim tautan reset';

  @override
  String get forgotPasswordSentTitle => 'Cek emailmu';

  @override
  String get forgotPasswordSentDescription =>
      'Kami telah mengirimkan instruksi pengaturan ulang kata sandi ke alamat email Anda. Silakan periksa kotak masuk Anda dan ikuti tautan untuk mengatur ulang kata sandi Anda.';

  @override
  String get forgotPasswordBackToLogin => 'Kembali ke login';

  @override
  String get resetPasswordTitle => 'Atur kata sandi baru';

  @override
  String get resetPasswordDescription =>
      'Masukkan kata sandi baru Anda di bawah ini untuk menyelesaikan proses pengaturan ulang.';

  @override
  String get resetPasswordNewPassword => 'Kata sandi baru';

  @override
  String get resetPasswordConfirm => 'Konfirmasi kata sandi baru';

  @override
  String get resetPasswordSubmit => 'Setel ulang kata sandi';

  @override
  String get resetPasswordMismatch => 'Kata sandi tidak cocok.';

  @override
  String get recoverAccountTitle => 'Pulihkan akun Anda';

  @override
  String get recoverAccountDescription =>
      'Masukkan nama pengguna dan kunci pemulihan Anda dari kit pemulihan, lalu pilih kata sandi baru.';

  @override
  String get recoverAccountNoKit =>
      'Tidak punya kit pemulihan? Minta tautan pengaturan ulang kata sandi dari admin instance ini.';

  @override
  String get recoveryKitTitle => 'Kit pemulihan Anda';

  @override
  String get recoveryKitCreatedDescription =>
      'Jika Anda lupa kata sandi, kit ini adalah satu-satunya cara untuk kembali ke akun Anda. Simpan di tempat yang aman, seperti pengelola kata sandi atau salinan cetak.';

  @override
  String get recoveryKitReplacedDescription =>
      'Kit pemulihan lama Anda tidak berfungsi lagi. Simpan kit baru ini di tempat yang aman.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Kata sandi Anda telah direset. Kit pemulihan lama Anda tidak lagi berfungsi. Simpan kit baru ini di tempat yang aman.';

  @override
  String get recoveryKitWarning =>
      'Siapa pun yang memiliki kunci ini dapat mengatur ulang sandi Anda. Jangan pernah membagikannya.';

  @override
  String get recoveryKitKeyLabel => 'Kunci pemulihan';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit pemulihan $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Simpan halaman ini di tempat yang aman. Jika Anda lupa kata sandi, Anda dapat menggunakannya untuk kembali ke akun Anda. Siapa pun yang memiliki kunci pemulihan ini dapat mengatur ulang kata sandi Anda, jadi jangan pernah membagikannya.';

  @override
  String get recoveryKitInstanceLabel => 'Instance';

  @override
  String get recoveryKitCreatedAtLabel => 'Dibuat';

  @override
  String get recoveryKitQrCaption =>
      'Pindai untuk membuka halaman pemulihan dengan detail Anda terisi.';

  @override
  String get recoveryKitStepsTitle => 'Cara memulihkan akun Anda';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Buka $recoverUrl atau pindai kode QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Masukkan nama pengguna Anda dan kunci pemulihan ini.';

  @override
  String get recoveryKitStepPassword =>
      'Pilih kata sandi baru. Anda akan mendapatkan kit pemulihan baru dan yang ini tidak akan berfungsi lagi.';

  @override
  String get recoveryKitBackupCodesTitle => 'Kode cadangan dua faktor';

  @override
  String get recoveryKitBackupCodesNote =>
      'Setiap kode berfungsi sekali sebagai pengganti aplikasi autentikator Anda.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Tidak dapat memuat kode cadangan Anda.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Sertakan kode cadangan autentikasi dua faktor saya di gambar yang disimpan';

  @override
  String get recoveryKitCopy => 'Salin';

  @override
  String get recoveryKitCopied => 'Kunci pemulihan disalin';

  @override
  String get recoveryKitSaveImage => 'Simpan gambar';

  @override
  String get recoveryKitSaved => 'Kit pemulihan disimpan';

  @override
  String get recoveryKitSavedToPhotos => 'Kit pemulihan disimpan ke Foto';

  @override
  String get recoveryKitSaveFailed =>
      'Tidak dapat menyimpan kit pemulihan. Coba lagi atau salin kuncinya saja.';

  @override
  String get recoveryKitAcknowledge =>
      'Saya telah menyimpan kit pemulihan saya di tempat yang aman';

  @override
  String get recoveryKitCreateFailed =>
      'Tidak dapat membuat kit pemulihan Anda. Anda dapat membuatnya nanti di pengaturan akun Anda.';

  @override
  String get recoveryKitSectionTitle => 'Kit pemulihan';

  @override
  String get recoveryKitSectionDescription =>
      'Memungkinkan Anda mengatur ulang sandi jika lupa.';

  @override
  String get recoveryKitNone => 'Anda belum memiliki kit pemulihan';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Dibuat $time';
  }

  @override
  String get recoveryKitCreate => 'Buat kit pemulihan';

  @override
  String get recoveryKitCreateNew => 'Buat kit baru';

  @override
  String get recoveryKitReplaceTitle => 'Buat kit pemulihan baru?';

  @override
  String get recoveryKitReplaceDescription =>
      'Kit Anda saat ini berhenti berfungsi segera setelah kit baru dibuat.';

  @override
  String get recoveryKitReminderTitle => 'Simpan kit pemulihan';

  @override
  String get recoveryKitReminderBody =>
      'Akun Anda tidak memiliki alamat email. Jika Anda lupa kata sandi, kit pemulihan adalah satu-satunya cara untuk masuk kembali. Hanya perlu semenit.';

  @override
  String get registerUsernameSignInHint =>
      'Anda masuk dengan nama pengguna ini. Pilih salah satu yang akan Anda ingat.';

  @override
  String get registerUsernameTaken => 'Nama pengguna ini sudah digunakan';

  @override
  String get registerUsernameAvailable => 'Nama pengguna ini tersedia';

  @override
  String get claimAccountUsernameDescription =>
      'Klaim akun Anda dengan memilih nama pengguna dan kata sandi. Anda masuk menggunakan keduanya, jadi pilihlah yang akan Anda ingat.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Akun Anda belum diklaim. Tanpa nama pengguna dan kata sandi, Anda tidak akan dapat masuk dari perangkat lain dan Anda bisa kehilangan akses ke akun Anda. Klaim akun Anda sekarang untuk mengamankannya.';

  @override
  String get registerTitle => 'Buat akun';

  @override
  String get registerDisplayName => 'Nama tampilan (opsional)';

  @override
  String get registerDisplayNameHint => 'Siapa nama panggilanmu?';

  @override
  String get registerUsername => 'Nama pengguna (opsional)';

  @override
  String get registerUsernameHint => 'Biarkan kosong untuk nama pengguna acak';

  @override
  String get registerUsernameTagHint =>
      'Tag 4 digit akan ditambahkan secara otomatis untuk memastikan keunikan';

  @override
  String get registerDateOfBirth => 'Tanggal lahir';

  @override
  String get registerDateOfBirthDone => 'Selesai';

  @override
  String get registerDateOfBirthNotSet => 'Belum diatur';

  @override
  String get registerMonth => 'Bulan';

  @override
  String get registerDay => 'Hari';

  @override
  String get registerYear => 'Tahun';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Saya menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>',
      'terms': 'Saya menyetujui <terms>Ketentuan layanan</terms>',
      'other': 'Saya menyetujui <privacy>Kebijakan privasi</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Saya setuju bahwa instance ini tidak menoleransi konten yang tidak pantas atau pengguna yang kasar, dan bahwa administratornya dapat menghapus konten dan akun yang melanggar aturan ini.';

  @override
  String get registerConfirmPassword => 'Konfirmasi kata sandi';

  @override
  String get registerSubmit => 'Buat akun';

  @override
  String get registerHaveAccount => 'Sudah punya akun? ';

  @override
  String get registerPendingApproval =>
      'Permintaan akunmu menunggu persetujuan. Kamu dapat masuk setelah admin menyetujuinya.';

  @override
  String get registerClosed =>
      'Pendaftaran saat ini ditutup. Gunakan tautan pendaftaran dari admin untuk membuat akun.';

  @override
  String get passkeyNoCredentials =>
      'Tidak ada passkey yang ditemukan untuk aplikasi ini. Masuk dengan email dan sandi saja.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Perangkat ini tidak memiliki passkey untuk akun ini. Gunakan perangkat atau pengelola kata sandi tempat Anda menyimpannya.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkey tidak didukung di perangkat ini.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkey belum dikonfigurasi untuk aplikasi ini. Masuk dengan email dan sandi saja.';

  @override
  String get passkeyTimeout =>
      'Autentikasi kunci sandi telah habis waktunya. Silakan coba lagi.';

  @override
  String get passkeyFailed => 'Autentikasi kunci sandi gagal. Coba lagi.';

  @override
  String get errorUnableToCreateAccount =>
      'Tidak dapat membuat akun. Silakan coba lagi.';

  @override
  String get errorUnableToSignIn => 'Tidak dapat masuk saat ini. Coba lagi.';

  @override
  String get errorServiceUnavailable =>
      'Instance ini sementara tidak tersedia. Coba lagi sebentar lagi.';

  @override
  String get errorInvalidEmailOrPassword => 'Email atau kata sandi salah.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nama pengguna atau kata sandi tidak valid.';

  @override
  String get errorUnableToSendResetLink =>
      'Tidak dapat mengirim tautan pengaturan ulang. Silakan coba lagi.';

  @override
  String get errorUnableToResetPassword =>
      'Tidak dapat mengatur ulang kata sandi. Silakan coba lagi.';

  @override
  String get embedInviteJoin => 'Gabung komunitas';

  @override
  String get embedInviteGoTo => 'Buka komunitas';

  @override
  String embedInviteOnline(String count) {
    return '$count Online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount Anggota';
  }

  @override
  String get embedInviteUnknownTitle => 'Undangan tidak dikenal';

  @override
  String get embedInviteUnknownSubtitle => 'Coba minta undangan baru.';

  @override
  String get embedInviteUnavailable => 'Undangan tidak tersedia';

  @override
  String get embedInviteJoinGroup => 'Gabung grup';

  @override
  String get embedInviteAlreadyJoined => 'Sudah bergabung';

  @override
  String get embedInviteDisabled => 'Undangan dinonaktifkan';

  @override
  String get embedInvitePaused => 'Undangan dijeda untuk komunitas ini.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName mendeteksi potensi serangan, jadi pengguna baru tidak bisa bergabung sekarang.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Komunitas ini telah menjeda undangan. Kamu bisa coba lagi nanti.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName mendeteksi potensi serangan di komunitas ini. Undangan dijeda, jadi pengguna baru tidak dapat bergabung sekarang.';
  }

  @override
  String get inviteAcceptTitle => 'Kamu diundang untuk bergabung';

  @override
  String get inviteAcceptJoinButton => 'Gabung komunitas';

  @override
  String get inviteAcceptGoToButton => 'Buka komunitas';

  @override
  String get inviteAcceptInvitesPaused => 'Undangan dijeda';

  @override
  String get inviteAcceptNotFoundTitle => 'Undangan Tidak Valid';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Undangan ini mungkin sudah kedaluwarsa atau tidak valid.';

  @override
  String get invalidDeepLinkTitle => 'Tautan tidak dapat dibuka';

  @override
  String get invalidDeepLinkDescription =>
      'Tautan ini mungkin rusak, hanya tersedia di web, atau Anda mungkin tidak memiliki akses. Periksa tautan dan coba lagi.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ke beranda';

  @override
  String get inviteAcceptJoinGroupButton => 'Gabung grup';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Anda diundang untuk bergabung dengan DM grup oleh $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'seseorang';

  @override
  String get mentionUnknownChannel => 'saluran-tidak-dikenal';

  @override
  String get channelAccessDeniedTitle => 'Akses saluran ditolak';

  @override
  String get channelAccessDeniedDescription =>
      'Kamu tidak memiliki akses ke saluran tempat pesan ini dikirim.';

  @override
  String get messageJumpLinkNoAccess => 'Tidak ada akses';

  @override
  String get okay => 'Oke';

  @override
  String get embedThemeTitle => 'Tema dibagikan';

  @override
  String get embedThemeWebOnly =>
      'Kamu hanya bisa mengimpor tema di web atau desktop.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (seumur hidup $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari $productName',
      one: '1 hari $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu $productName',
      one: '1 minggu $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan $productName',
      one: '1 bulan $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun $productName',
      one: '1 tahun $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Dari $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Klik untuk mengklaim hadiahmu!';

  @override
  String get embedGiftAlreadyRedeemed => 'Sudah ditukarkan';

  @override
  String get embedGiftClaimAccountHelp =>
      'Klaim akunmu untuk menukarkan hadiah ini.';

  @override
  String get embedGiftClaim => 'Klaim hadiah';

  @override
  String get embedGiftClaimAccount => 'Klaim akun untuk menukarkan';

  @override
  String get embedGiftUnknownTitle => 'Hadiah tidak dikenal';

  @override
  String get embedGiftUnknownSubtitle =>
      'Kode hadiah ini tidak valid atau sudah diklaim.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Klaim hadiah Anda untuk mengaktifkan langganan $productName Anda!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Hadiah ini sudah diklaim.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Hadiah ini tidak dapat diklaim di aplikasi iOS. Anda dapat mengklaimnya di aplikasi desktop.';

  @override
  String get giftAcceptMaybeLater => 'Mungkin nanti';

  @override
  String get giftRedeemedToast => 'Hadiah berhasil ditukarkan!';

  @override
  String get giftRedeemInvalidTitle => 'Kode hadiah tidak valid';

  @override
  String get giftRedeemInvalidMessage =>
      'Kode ini tidak valid atau sudah digunakan.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Hadiah sudah ditukarkan';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Kode ini sudah ditukarkan.';

  @override
  String get giftRedeemNotFoundTitle => 'Hadiah tidak ditemukan';

  @override
  String get giftRedeemNotFoundMessage => 'Kode ini tidak ada.';

  @override
  String get giftRedeemFailedTitle => 'Gagal menukarkan hadiah';

  @override
  String get giftRedeemFailedMessage =>
      'Tidak dapat menukarkan hadiah ini. Coba lagi.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Tidak dapat menukarkan hadiah ini';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Akun Visionary tidak dapat menukarkan hadiah Plutonium. Salin tautannya untuk membagikannya dengan teman saja.';

  @override
  String get giftCopyLink => 'Salin tautan hadiah';

  @override
  String get privacySettings => 'Pengaturan privasi';

  @override
  String get privacyDirectMessages => 'Pesan langsung';

  @override
  String get privacyDirectMessagesDescription =>
      'Izinkan pesan langsung dari anggota lain di komunitas ini';

  @override
  String get privacyBotDirectMessages => 'Pesan langsung bot';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Izinkan bot dari komunitas ini mengirimkan pesan langsung kepada Anda';

  @override
  String get privacyMutualDmsDisabled =>
      'Admin komunitas telah menonaktifkan penerimaan pesan langsung hanya dari anggota bersama di komunitas ini.';

  @override
  String get communityDebug => 'Debug komunitas';

  @override
  String get copiedToClipboard => 'Disalin ke papan klip';

  @override
  String get notificationSettings => 'Pengaturan notifikasi';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Bisukan $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Meredam komunitas akan mencegah indikator belum dibaca dan notifikasi muncul kecuali Anda disebutkan';

  @override
  String get notificationCommunitySettings => 'Pengaturan notifikasi komunitas';

  @override
  String get notificationAllMessages => 'Semua pesan';

  @override
  String get notificationOnlyMentions => 'Hanya sebutan';

  @override
  String get notificationNothing => 'Tidak ada';

  @override
  String get notificationSuppressEveryone => 'Sembunyikan @everyone dan @here';

  @override
  String get notificationSuppressRoles => 'Sembunyikan Semua @penyebutan peran';

  @override
  String get notificationMobilePush => 'Notifikasi push seluler';

  @override
  String get notificationOverrides => 'Penggantian notifikasi';

  @override
  String get notificationSelectChannel => 'Pilih saluran atau kategori';

  @override
  String get notificationOnlyAtMentions => 'Hanya @sebutan';

  @override
  String get notificationMuteChannel => 'Bisukan saluran';

  @override
  String get notificationUnmuteChannel => 'Bunyikan saluran';

  @override
  String get notificationUseCategoryDefault => 'Gunakan default kategori';

  @override
  String get notificationUseCommunityDefault => 'Gunakan Default Komunitas';

  @override
  String get notificationNoCategory => 'Tanpa kategori';

  @override
  String get dmMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get dmMuteConversation => 'Bisukan DM';

  @override
  String get dmUnmuteConversation => 'Bunyikan DM';

  @override
  String get dmPinDm => 'Sematkan DM';

  @override
  String get dmUnpinDm => 'Lepas sematan DM';

  @override
  String get dmAlwaysShowInSidebar => 'Selalu Tampilkan di Bilah Samping';

  @override
  String get dmRemoveFromAlwaysShown => 'Hapus dari Selalu Ditampilkan';

  @override
  String get dmCloseDm => 'Tutup DM';

  @override
  String get dmCloseDmConfirmTitle => 'Tutup DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Yakin Anda ingin menutup DM Anda dengan $username? Anda selalu dapat membukanya kembali nanti.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Hapus pesanmu di percakapan ini?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Ini akan menghapus secara permanen semua pesan yang pernah kamu kirim di percakapan ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get dmCopyChannelId => 'Salin ID saluran';

  @override
  String get dmChannelIdCopied => 'ID saluran disalin';

  @override
  String get dmCopyUserId => 'Salin ID pengguna';

  @override
  String get dmUserIdCopied => 'ID pengguna disalin';

  @override
  String get dmViewProfile => 'Lihat profil';

  @override
  String get dmVoiceCall => 'Mulai panggilan suara';

  @override
  String get incomingVoiceCallTitle => 'Panggilan suara masuk';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Terima';

  @override
  String get incomingVoiceCallDecline => 'Tolak';

  @override
  String get incomingVoiceCallLabel => 'Panggilan masuk';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Abaikan';

  @override
  String get directVoiceCallNotEligible =>
      'Panggilan ini tidak dapat dimulai sekarang. Coba lagi sebentar lagi.';

  @override
  String get voiceJoinCallFailed =>
      'Tidak dapat terhubung ke panggilan ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Tidak dapat bergabung ke panggilan ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Tidak dapat memperbarui panggilan ini di server. Periksa koneksi Anda dan coba lagi.';

  @override
  String get dmAddNote => 'Tambah catatan';

  @override
  String get dmEditGroup => 'Edit grup';

  @override
  String get dmInviteToCommunity => 'Undang ke komunitas';

  @override
  String get dmBlock => 'Blokir';

  @override
  String get dmLeaveGroup => 'Keluar dari grup';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Undangan untuk $communityName telah terkirim';
  }

  @override
  String get dmInviteSendFailed => 'Tidak dapat mengirim undangan. Coba lagi.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count Anggota';
  }

  @override
  String get dmMuteFor15Min => 'Selama 15 menit';

  @override
  String get dmMuteFor30Min => 'Selama 30 menit';

  @override
  String get dmMuteFor1Hour => 'Selama 1 jam';

  @override
  String get dmMuteFor3Hours => 'Selama 3 jam';

  @override
  String get dmMuteFor4Hours => 'Selama 4 jam';

  @override
  String get dmMuteFor8Hours => 'Selama 8 jam';

  @override
  String get dmMuteFor24Hours => 'Selama 24 jam';

  @override
  String get dmMuteFor3Days => 'Selama 3 hari';

  @override
  String get dmMuteForever => 'Sampai saya mengaktifkannya lagi';

  @override
  String get dmPinGroupDm => 'Sematkan DM grup';

  @override
  String get dmUnpinGroupDm => 'Lepas sematan DM grup';

  @override
  String get dmUnnamedGroup => 'Grup tanpa nama';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grup $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Ubah nama panggilan teman';

  @override
  String get dmRemoveFriend => 'Hapus teman';

  @override
  String get dmAddFriend => 'Tambah teman';

  @override
  String get dmAcceptFriendRequest => 'Terima permintaan pertemanan';

  @override
  String get dmIgnoreFriendRequest => 'Abaikan permintaan pertemanan';

  @override
  String get dmFriendRequestSent => 'Permintaan pertemanan terkirim';

  @override
  String get dmUnblock => 'Buka blokir';

  @override
  String get dmDebugUser => 'Debug pengguna';

  @override
  String get dmDebugChannel => 'Saluran debug';

  @override
  String get dmDebugCategory => 'Debug Kategori';

  @override
  String get dmPinned => 'DM tersemat';

  @override
  String get dmUnpinned => 'Sematan DM dilepas';

  @override
  String get dmMuted => 'DM dibisukan';

  @override
  String get dmUnmuted => 'Pesan DM dibuka';

  @override
  String get dmRemoveFriendConfirmTitle => 'Hapus teman';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin menghapus $username dari daftar teman?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokir pengguna';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Yakin Anda ingin memblokir $username? Mereka tidak akan dapat mengirim pesan atau permintaan pertemanan kepada Anda.';
  }

  @override
  String get dmFriendRequestSentToast => 'Permintaan pertemanan terkirim';

  @override
  String get dmAddFriends => 'Tambah teman';

  @override
  String get addFriendSheetTitle => 'Tambah teman';

  @override
  String get addFriendUsernameLabel => 'Nama pengguna teman';

  @override
  String get addFriendSendRequest => 'Kirim permintaan';

  @override
  String get addFriendNoUserFound =>
      'Tidak ada pengguna yang ditemukan dengan nama pengguna tersebut.';

  @override
  String get addFriendInvalidUsername =>
      'Masukkan nama pengguna yang valid (NamaPengguna#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Permintaan pertemanan terkirim';

  @override
  String get addFriendClaimTitle => 'Klaim akunmu';

  @override
  String get addFriendClaimDescription =>
      'Klaim akunmu untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyTitle => 'Verifikasi emailmu';

  @override
  String get addFriendVerifyDescription =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyEmail => 'Verifikasi email';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Permintaan pertemanan masuk ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Permintaan pertemanan keluar ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Permintaan pertemanan masuk';

  @override
  String get addFriendOutgoingStatus => 'Permintaan pertemanan terkirim';

  @override
  String get addFriendViewProfile => 'Lihat profil';

  @override
  String get addFriendAccept => 'Terima';

  @override
  String get addFriendIgnore => 'Abaikan';

  @override
  String get addFriendAcceptTitle => 'Terima permintaan pertemanan';

  @override
  String get addFriendIgnoreTitle => 'Abaikan permintaan pertemanan';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Terima permintaan pertemanan dari $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Abaikan permintaan pertemanan dari $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Batalkan permintaan';

  @override
  String get addFriendCancelRequestFailed =>
      'Tidak dapat membatalkan permintaan pertemanan. Coba lagi.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Mereka sedang tidak menerima permintaan pertemanan.';

  @override
  String get addFriendUnblockFirst =>
      'Buka blokir mereka terlebih dahulu untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendCannotSendToSelf =>
      'Kamu tidak bisa mengirim permintaan pertemanan ke diri sendiri.';

  @override
  String get addFriendAlreadyFriends =>
      'Kamu sudah berteman dengan pengguna ini.';

  @override
  String get addFriendClaimToSend =>
      'Selesaikan pendaftaran untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyToSend =>
      'Verifikasi emailmu sebelum mengirim permintaan pertemanan.';

  @override
  String get addFriendFriendsListFull =>
      'Daftar temanmu atau daftar teman mereka sudah penuh. Hapus seseorang lalu coba lagi.';

  @override
  String get addFriendSendFailedTitle =>
      'Tidak dapat mengirim permintaan pertemanan';

  @override
  String get addFriendSendFailedMessage =>
      'Tidak dapat mengirim permintaan pertemanan. Coba lagi.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Temukan emoji impianmu';

  @override
  String get emojiSearchEmpty =>
      'Tidak ada emoji yang cocok dengan pencarian Anda';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji default';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ini adalah emoji default di $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Emoji ini berasal dari komunitas ini. Anda bisa menggunakannya di mana saja.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ini adalah emoji kustom dari komunitas.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Ini adalah emoji khusus dari komunitas. Minta penulis untuk mengundang Anda agar bisa menggunakan emoji ini.';

  @override
  String get emojiInfoFromHeader => 'Emoji ini berasal dari';

  @override
  String get emojiInfoDiscoverableCommunity => 'Terdaftar di Jelajahi';

  @override
  String get emojiInfoPrivateCommunity => 'Komunitas pribadi';

  @override
  String get emojiInfoVerifiedCommunity => 'Komunitas terverifikasi';

  @override
  String get emojiFrequentlyUsed => 'Sering digunakan';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'Stiker';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Cari GIF';

  @override
  String get gifPickerSearchKlipy => 'Cari Klipy';

  @override
  String get gifPickerSearchTenor => 'Cari di Tenor';

  @override
  String get gifPickerFavorites => 'Favorit';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Belum ada GIF favorit';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF populer';

  @override
  String get gifPickerNoResultsTitle => 'Tidak ada hasil pencarian';

  @override
  String get gifPickerNoResultsDescription => 'Coba istilah pencarian lain';

  @override
  String get gifPickerLoadFailedTitle => 'Gagal memuat GIF';

  @override
  String get gifPickerLoadFailedBody => 'Periksa koneksimu dan coba lagi.';

  @override
  String get emojiCategoryPeople => 'Orang';

  @override
  String get emojiCategoryNature => 'Alam';

  @override
  String get emojiCategoryFood => 'Makanan & minuman';

  @override
  String get emojiCategoryActivity => 'Aktivitas';

  @override
  String get emojiCategoryTravel => 'Perjalanan & tempat';

  @override
  String get emojiCategoryObjects => 'Objek';

  @override
  String get emojiCategorySymbols => 'Simbol';

  @override
  String get emojiCategoryFlags => 'Bendera';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Buka $emojiCount dari $communityCount dengan Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Jangan tampilkan ini lagi';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emoji kustom',
      one: '1 emoji kustom',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunitas',
      one: '1 komunitas',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Cari stiker yang pas';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Tidak ada stiker';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Gabung ke komunitas yang punya stiker untuk menggunakannya di sini.';

  @override
  String get stickerPickerEmptyHereTitle => 'Tidak ada stiker';

  @override
  String get stickerPickerEmptyHereBody =>
      'Tidak ada stiker yang tersedia di percakapan ini.';

  @override
  String get stickerPickerNoResultsTitle => 'Tidak ada stiker yang ditemukan';

  @override
  String get stickerPickerNoResultsBody => 'Coba kata pencarian lain.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Buka $stickerCount dari $communityCount dengan Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stiker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Peringatan tautan eksternal';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Kamu akan meninggalkan $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Tautan eksternal bisa berbahaya. Harap berhati-hati.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL tujuan:';

  @override
  String get externalLinksSectionTitle => 'Tautan Eksternal';

  @override
  String get externalLinksSectionDescription =>
      'Atur cara peringatan tautan eksternal ditangani.';

  @override
  String get externalLinkWarningTrustPrefix => 'Selalu percaya ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — lewati peringatan ini lain kali';

  @override
  String get externalLinkVisitSite => 'Kunjungi situs';

  @override
  String get externalLinkTrustAllLabel => 'Percayai semua tautan eksternal';

  @override
  String get externalLinkStripTrackingLabel =>
      'Hapus parameter pelacakan dari URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Hapus parameter pelacakan (seperti utm_source, fbclid, gclid) secara otomatis dari URL di pesan yang kamu kirim. Membersihkan tautan sebelum sampai ke orang lain.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Percayai semua tautan eksternal?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Ini akan memercayai semua tautan eksternal dan melewati peringatan untuk setiap domain. Domain tepercayamu yang sudah ada akan diganti. Ini kurang aman.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Percayai semua';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Berhenti memercayai semua tautan?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Peringatan tautan eksternal akan ditampilkan lagi. Kamu perlu menambahkan domain tepercaya satu per satu.';

  @override
  String get externalLinkStopTrustingAllAction => 'Nonaktifkan percaya semua';

  @override
  String get externalLinkTrustedAllDescription =>
      'Semua tautan eksternal tepercaya. Peringatan tidak akan ditampilkan.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Anda memiliki $count domain tepercaya. Tambahkan lebih banyak dengan mencentang kotak saat mengunjungi tautan eksternal.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Saat diaktifkan, tidak ada peringatan tautan eksternal yang akan ditampilkan. Ini kurang aman.';

  @override
  String get imageFileTooLarge =>
      'File gambar terlalu besar. Pilih file yang ukurannya kurang dari 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Avatar animasi memerlukan Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Banner animasi memerlukan Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF Animasi Tidak Didukung';

  @override
  String get animatedAvifNotSupportedBody =>
      'Memotong dan memutar file AVIF animasi belum didukung. Jika Anda melanjutkan, file akan diunggah dalam bentuk aslinya.';

  @override
  String get uploadAsIs => 'Unggah Apa Adanya';

  @override
  String get croppingAnimatedNotSupported =>
      'Memotong gambar animasi belum didukung. Unggahan asli akan digunakan.';

  @override
  String get cropAvatar => 'Pangkas avatar';

  @override
  String get cropBanner => 'Pangkas banner';

  @override
  String get skip => 'Lewati';

  @override
  String get crop => 'Pangkas';

  @override
  String get cropTouchHint =>
      'Cubitz untuk memperbesar, seret untuk memposisikan ulang';

  @override
  String get cropMouseHint =>
      'Seret sudut untuk mengubah ukuran, seret bagian dalam untuk memindahkan';

  @override
  String get changeYourFluxerTag => 'Ubah nama penggunamu';

  @override
  String get fluxerTagDescriptionBase =>
      'Nama pengguna hanya bisa berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Nama pengguna hanya boleh berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil. Anda dapat memilih tag 4 digit yang tersedia dari #0000 hingga #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Nama pengguna hanya boleh berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil. Anda dapat memilih tag 4 digit yang tersedia dari #0001 hingga #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Antara $min dan $max karakter';
  }

  @override
  String get validationAllowedChars =>
      'Hanya huruf (a-z, A-Z), angka (0-9), dan garis bawah (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nama pengguna sudah dipakai';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Nama pengguna $username#$discriminator sudah digunakan. Melanjutkan akan mengganti diskriminator Anda secara otomatis.';
  }

  @override
  String get customTagIsTemporary => 'Tag Kustom Bersifat Sementara';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Tag 4 digit kustom Anda hanya tersedia selama langganan Plutonium Anda aktif. Saat langganan Anda berakhir pada $date, tag Anda akan kembali ke nomor yang ditetapkan secara acak setelah masa tenggang 3 hari.';
  }

  @override
  String get customTagTemporaryBody =>
      'Tag 4 digit kustom Anda hanya tersedia selama langganan Plutonium Anda aktif. Saat langganan Anda berakhir, tag Anda akan kembali ke nomor yang ditetapkan secara acak setelah masa tenggang 3 hari.';

  @override
  String get iUnderstandContinue => 'Saya Mengerti, Lanjutkan';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jika Anda menyimpan nama pengguna ini, tag 4 digit kustom Anda akan kembali menjadi nomor acak saat langganan Plutonium Anda berakhir. Jika langganan Anda gagal diperpanjang, Anda akan memiliki masa tenggang 3 hari sebelum tag berubah.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Tag 4 digit kustom Anda (#$discriminator) aktif selama langganan Plutonium Anda aktif. Jika langganan Anda berakhir atau gagal diperpanjang setelah masa tenggang 3 hari, tag Anda akan kembali menjadi nomor acak.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Sesuaikan tag 4 digit Anda atau simpan saat mengganti nama pengguna Anda';

  @override
  String get fluxerTagUpdated => 'Nama pengguna diperbarui';

  @override
  String get fluxerTagUpdateFailed =>
      'Gagal memperbarui nama pengguna. Coba lagi.';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String get profileCustomizationTitle => 'Kustomisasi profil';

  @override
  String get profileCustomizationDescription =>
      'Edit tampilan profilmu dan lihat pratinjau langsung';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Klaim akunmu untuk mengubah nama penggunamu';

  @override
  String get changeFluxerTag => 'Ubah nama pengguna';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Sesuaikan tag 4 digit Anda (#$discriminator) sesuka hati dengan Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Ubah nama pengguna dan tag 4 digit Anda';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Tag kustom Anda (#$discriminator) terikat pada langganan Plutonium Anda dan akan kembali menjadi tag acak jika kedaluwarsa.';
  }

  @override
  String get displayNameLabel => 'Nama tampilan';

  @override
  String get pronounsLabel => 'Kata ganti';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Ganti avatar';

  @override
  String get removeAvatar => 'Hapus avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10MB. Rekomendasi: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Ganti banner';

  @override
  String get removeBanner => 'Hapus banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Warna aksen';

  @override
  String get accentColorDescription =>
      'Menyesuaikan warna bingkai dan banner di profilmu';

  @override
  String get aboutMeLabel => 'Tentang saya';

  @override
  String get aboutMeHelperText =>
      'Kamu bisa pakai tautan, emoji, dan Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Lencana';

  @override
  String get profileBadgesSettingsDescription =>
      'Pilih lencana mana yang dilihat orang lain di profilmu.';

  @override
  String get profileBadgesSettingsEmpty => 'Kamu belum punya lencana.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Lencanamu tidak dapat dimuat.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Tampilkan $badgeLabel di profilmu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Tampilkan semua lencana';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count lencana lagi, tampilkan semua',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Hanya ditampilkan saat lencana Visionary-mu terlihat dan tidak disamarkan sebagai langganan.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Privasi Lencana Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Atur cara lencana Plutonium Anda ditampilkan kepada orang lain';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Sembunyikan lencana Plutonium sepenuhnya';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Sembunyikan lencana Plutonium Anda sepenuhnya dari pengguna lain';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Sembunyikan tanggal pembelian Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Sembunyikan tanggal pembelian Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Hapus saat Anda pertama kali membeli Plutonium dari lencana Anda';

  @override
  String get maskVisionaryAsSubscription =>
      'Samarkan Visionary sebagai langganan';

  @override
  String get maskVisionaryDescription =>
      'Tampilkan Visionary-mu sebagai langganan biasa saja';

  @override
  String get hideVisionaryIdBadge => 'Sembunyikan badge ID Visionary';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Sembunyikan lencana ID Visioner (nomor #$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Hapus lencana ID Visionary milikmu';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass sejak $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Tampilkan lencana di profil saya';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Sembunyikan kapan kamu mendapatkan $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Sembunyikan jumlah Operator Pass yang kamu punya';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks 10MB. Rekomendasi: 512×512px. Avatar animasi (GIF) memerlukan Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Sesuaikan profil Anda dengan gambar banner statis atau animasi agar profil Anda menonjol.';

  @override
  String get getPlutonium => 'Dapatkan Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium tidak dapat dibeli di versi aplikasi ini.';

  @override
  String get profilePreviewLabel => 'Pratinjau';

  @override
  String get profilePreviewMessage => 'Pesan';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Anggota $productName sejak';
  }

  @override
  String get unclaimedAccountTitle => 'Akun belum diklaim';

  @override
  String get unclaimedAccountDescription =>
      'Akun Anda belum diklaim. Tanpa email dan sandi, Anda bisa kehilangan akses. Klaim akun Anda sekarang untuk mengamankannya.';

  @override
  String get claimAccount => 'Klaim akun';

  @override
  String get profileTypeLabel => 'Jenis profil';

  @override
  String get profileTypeGlobal => 'Profil global';

  @override
  String get profileTypeGuildDescription =>
      'Kamu sedang mengedit profil per-komunitasmu. Profil ini hanya akan terlihat di komunitas ini dan akan menimpa profil globalmu.';

  @override
  String get communityNicknameLabel => 'Nama panggilan komunitas';

  @override
  String get perGuildPremiumUpsellText =>
      'Menyesuaikan banner, warna aksen, dan bio untuk masing-masing komunitas memerlukan Plutonium. Nama panggilan, avatar, dan kata ganti komunitas gratis untuk semua orang. Avatar animasi memerlukan Plutonium.';

  @override
  String get avatarModeInherit => 'Gunakan profil global';

  @override
  String get avatarModeCustom => 'Gunakan gambar khusus';

  @override
  String get avatarModeUnset => 'Jangan tampilkan';

  @override
  String get profileSavedToast => 'Profil diperbarui';

  @override
  String get sudoTitle => 'Verifikasi Identitas Anda';

  @override
  String get sudoDescription =>
      'Tindakan ini memerlukan verifikasi untuk melanjutkan.';

  @override
  String get sudoAuthenticatorCode => 'Kode autentikator';

  @override
  String get sudoMethodPassword => 'Kata sandi';

  @override
  String get sudoMethodTotp => 'Autentikator';

  @override
  String get sudoVerificationFailed => 'Verifikasi gagal. Coba lagi.';

  @override
  String get sudoWrongPassword => 'Kata sandi salah. Coba lagi.';

  @override
  String get sudoEmailCodeSend => 'Kirim kode ke email saya';

  @override
  String get sudoEmailCodeSent =>
      'Kami telah mengirim kode 6 digit ke alamat emailmu.';

  @override
  String get sudoEmailCodeLabel => 'Kode dari email';

  @override
  String get sudoEmailCodeResend => 'Kirim kode baru';

  @override
  String get sudoSsoReauthHint =>
      'Masuk lagi untuk mengonfirmasi bahwa ini memang kamu.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Masuk lagi';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Masuk dengan $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Kamu masuk ke akun lain. Masuk dengan akun yang kamu gunakan di sini.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkey dari instance ini tidak berfungsi di aplikasi ini. Gunakan aplikasi autentikator atau kode cadangan, atau konfirmasi melalui web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Akun';

  @override
  String get securityAccountDescription =>
      'Kelola email, sandi, dan setelan akun Anda';

  @override
  String get securitySectionTitle => 'Keamanan';

  @override
  String get securitySectionDescription =>
      'Lindungi akun Anda dengan autentikasi dua faktor dan passkey';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Lindungi akun Anda dengan autentikasi dua faktor';

  @override
  String get securityLoginEmailSectionTitle => 'Pengaturan Email';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Kelola alamat email yang Anda gunakan untuk masuk ke $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Alamat email';

  @override
  String get securityLoginNoEmailSet => 'Tidak ada alamat email yang diatur';

  @override
  String get securityLoginChangeEmail => 'Ubah email';

  @override
  String get securityLoginAddEmail => 'Tambah email';

  @override
  String get securityLoginReveal => 'Tampilkan';

  @override
  String get securityLoginHide => 'Sembunyikan';

  @override
  String get securityLoginPasswordSectionTitle => 'Kata sandi';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Ubah sandi Anda untuk menjaga keamanan akun';

  @override
  String get securityLoginCurrentPasswordLabel => 'Kata Sandi Saat Ini';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Terakhir diubah: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Terakhir diubah: Tidak pernah';

  @override
  String get securityLoginNoPasswordSet => 'Belum ada kata sandi yang diatur';

  @override
  String get securityLoginChangePassword => 'Ubah kata sandi';

  @override
  String get securityLoginSetPassword => 'Atur kata sandi';

  @override
  String get passwordChangeTitle => 'Ubah kata sandi';

  @override
  String get passwordChangeIntroDescription =>
      'Kami akan mengirimkan kode verifikasi ke alamat email Anda untuk mengonfirmasi identitas Anda sebelum mengubah sandi.';

  @override
  String get passwordChangeStart => 'Mulai';

  @override
  String get passwordChangeVerifyTitle => 'Verifikasi emailmu';

  @override
  String get passwordChangeVerifyDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email Anda.';

  @override
  String get passwordChangeVerificationCode => 'Kode verifikasi';

  @override
  String get passwordChangeVerify => 'Verifikasi';

  @override
  String get passwordChangeNewPasswordTitle => 'Atur kata sandi baru';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Masukkan kata sandi baru Anda di bawah ini.';

  @override
  String get passwordChangeNewPassword => 'Kata sandi baru';

  @override
  String get passwordChangeConfirmPassword => 'Konfirmasi kata sandi baru';

  @override
  String get passwordChangeSubmit => 'Ubah kata sandi';

  @override
  String get passwordChangeSuccess => 'Kata sandi diubah';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Kata sandi tidak cocok';

  @override
  String get passwordChangeInvalidCode => 'Kode tidak valid atau kedaluwarsa';

  @override
  String get emailChangeTitle => 'Ubah email';

  @override
  String get emailChangeIntroDescription =>
      'Kami akan mengirimkan kode verifikasi untuk memverifikasi identitas Anda sebelum mengubah alamat email Anda.';

  @override
  String get emailChangeStart => 'Mulai';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifikasi Email Saat Ini';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email Anda saat ini.';

  @override
  String get emailChangeNewEmailTitle => 'Masukkan email baru';

  @override
  String get emailChangeNewEmailDescription =>
      'Masukkan alamat email baru yang ingin Anda gunakan.';

  @override
  String get emailChangeNewEmailLabel => 'Email baru';

  @override
  String get emailChangeNewEmailSubmit => 'Kirim kode verifikasi';

  @override
  String get emailChangeVerifyNewTitle => 'Verifikasi Email Baru';

  @override
  String get emailChangeVerifyNewDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email baru Anda.';

  @override
  String get emailChangeSuccess => 'Email berhasil diubah';

  @override
  String get emailChangeInvalidCode => 'Kode tidak valid atau kedaluwarsa';

  @override
  String get resend => 'Kirim ulang';

  @override
  String resendCountdown(int seconds) {
    return 'Kirim ulang (${seconds}d)';
  }

  @override
  String get verificationCode => 'Kode verifikasi';

  @override
  String get verify => 'Verifikasi';

  @override
  String get enable => 'Aktifkan';

  @override
  String get disable => 'Nonaktifkan';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get securityTfaSectionTitle => 'Autentikasi dua faktor';

  @override
  String get securityTfaSectionDescription =>
      'Tambahkan lapisan keamanan ekstra ke akunmu';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikasi Autentikator';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Autentikasi dua faktor diaktifkan';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Gunakan aplikasi autentikator untuk membuat kode autentikasi dua faktor';

  @override
  String get securityTfaBackupCodes => 'Kode cadangan';

  @override
  String get securityTfaBackupCodesDescription =>
      'Lihat dan kelola kode cadanganmu untuk pemulihan akun';

  @override
  String get securityTfaViewCodes => 'Lihat kode';

  @override
  String get securityPasskeysSectionTitle => 'Passkey';

  @override
  String get securityPasskeysSectionDescription =>
      'Gunakan kunci sandi untuk masuk tanpa sandi dan autentikasi dua faktor';

  @override
  String get securityPasskeysRegistered => 'Passkey terdaftar';

  @override
  String get securityPasskeysNone => 'Tidak ada passkey yang terdaftar';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkeys',
      one: 'passkey',
    );
    return '$count $_temp0 terdaftar (maks 10)';
  }

  @override
  String get securityPasskeysAdd => 'Tambahkan passkey';

  @override
  String securityPasskeysAdded(String date) {
    return 'Ditambahkan: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Terakhir digunakan: $date';
  }

  @override
  String get securityPasskeysRename => 'Ganti nama';

  @override
  String get securityPasskeysDeleteTitle => 'Hapus passkey';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Apakah Anda yakin ingin menghapus passkey \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Beri nama passkey';

  @override
  String get securityPasskeyNameLabel => 'Nama passkey';

  @override
  String get securityPasskeyNameHint =>
      'misalnya, YubiKey, iPhone, komputer kantor';

  @override
  String get securityClaimTitle => 'Fitur keamanan';

  @override
  String get securityClaimDescription =>
      'Klaim akunmu untuk mengakses fitur keamanan seperti autentikasi dua faktor dan passkey.';

  @override
  String get securityVerifyEmailRequired =>
      'Anda harus memverifikasi alamat email Anda sebelum dapat menyiapkan otentikasi dua faktor atau kunci sandi.';

  @override
  String get totpEnableTitle => 'Siapkan Aplikasi Authenticator';

  @override
  String get totpEnableDescription =>
      'Pindai kode QR dengan aplikasi autentikator Anda untuk menghasilkan kode autentikasi dua faktor.';

  @override
  String get totpEnableCodeLabel => 'Kode';

  @override
  String get totpEnableCodeHint =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda';

  @override
  String get totpEnableSuccess => 'Autentikasi dua faktor telah diaktifkan';

  @override
  String get totpDisableTitle => 'Hapus aplikasi autentikator';

  @override
  String get totpDisableDescription =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda untuk menonaktifkan autentikasi dua faktor.';

  @override
  String get totpDisableSuccess => 'Autentikasi dua faktor dinonaktifkan';

  @override
  String get backupCodesTitle => 'Kode cadangan';

  @override
  String get backupCodesWarning =>
      'Jika Anda kehilangan akses ke aplikasi autentikator dan tidak memiliki kode-kode ini, Anda akan terkunci permanen dari akun Anda. Unduh atau salin sekarang dan simpan di tempat yang aman.';

  @override
  String get backupCodesCopy => 'Salin';

  @override
  String get backupCodesCopied => 'Kode cadangan disalin ke papan klip';

  @override
  String get backupCodesAcknowledge =>
      'Saya telah mengunduh atau menyalin kode cadangan saya dan menyimpannya di tempat yang aman.';

  @override
  String get backupCodesDone => 'Selesai';

  @override
  String get dangerZoneSectionTitle => 'Zona bahaya';

  @override
  String get dangerZoneSectionDescription =>
      'Tindakan yang tidak dapat diubah dan merusak';

  @override
  String get dangerZoneDisableTitle => 'Nonaktifkan akun';

  @override
  String get dangerZoneDisableDescription =>
      'Nonaktifkan akunmu untuk sementara. Kamu bisa mengaktifkannya lagi nanti dengan masuk kembali.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Hapus akun dan data pribadimu. Kamu juga bisa menghapus pesan-pesanmu.';

  @override
  String get dangerZoneDeleteIntro =>
      'Akun, profil, dan data pribadimu akan dihapus. Pesan yang tidak kamu hapus tetap berada di tempat kamu mengirimnya, tanpa nama atau profilmu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Hapus juga pesan saya';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Menghapus setiap pesan yang kamu kirim di DM, DM grup, dan komunitas, bersama dengan akunmu.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Untuk menyimpan salinan datamu, minta ekspor di $privacyDashboard terlebih dahulu.';
  }

  @override
  String get dangerZoneDeleteLater => 'Hapus dalam 14 hari';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Kamu bisa membatalkannya dengan masuk selama 14 hari itu.';

  @override
  String get dangerZoneDeleteSchedule => 'Jadwalkan penghapusan';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Akunmu akan dihapus setelah masa tunggu instance ini. Masuk sebelum itu akan membatalkannya.';

  @override
  String get dangerZoneDeleteNow => 'Hapus sekarang';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Hapus akunmu sekarang?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Akunmu akan langsung dihapus dan tidak dapat dipulihkan.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Langganan Plutonium-mu ditagih oleh Apple. Menghapus akun tidak membatalkannya, jadi batalkan dulu di App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Langganan Plutonium-mu ditagih oleh Google Play. Menghapus akun tidak membatalkannya, jadi batalkan dulu di Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Menonaktifkan akun Anda akan mengeluarkan Anda dari semua sesi. Anda dapat mengaktifkan kembali akun Anda kapan saja dengan masuk lagi.';

  @override
  String get dangerZoneDeleteTitle => 'Hapus akun';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Tidak bisa menghapus akun';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Kamu memiliki komunitas-komunitas ini. Hapus masing-masing, atau serahkan ke anggota lain, sebelum kamu menghapus akunmu.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Ketuk komunitas untuk membuka pengaturannya. \"Hapus komunitas\" ada di bagian bawah. Untuk menyerahkannya, buka \"Anggota\", ketuk seorang anggota, ketuk tiga titik di profilnya, lalu pilih \"Transfer kepemilikan\".';

  @override
  String get claimAccountTitle => 'Klaim akunmu';

  @override
  String get claimAccountDescription =>
      'Klaim akunmu dengan menambahkan email dan kata sandi. Kami akan mengirimkan kode verifikasi untuk mengonfirmasi emailmu sebelum selesai.';

  @override
  String get claimAccountEmailLabel => 'Email';

  @override
  String get claimAccountPasswordLabel => 'Kata sandi';

  @override
  String get claimAccountSendCode => 'Kirim kode';

  @override
  String get claimAccountVerifyDescription =>
      'Masukkan kode yang kami kirim ke emailmu untuk memverifikasinya. Kata sandimu akan diatur setelah kode dikonfirmasi.';

  @override
  String get claimAccountSuccess => 'Akun berhasil diklaim';

  @override
  String get genericError => 'Terjadi kesalahan';

  @override
  String get networkErrorMessage => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get invalidCode => 'Kode tidak valid';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun lalu',
      one: '1 tahun lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan lalu',
      one: '1 bulan lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari yang lalu',
      one: '1 hari yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '1 jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit yang lalu',
      one: '1 menit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu lalu',
      one: '1 minggu lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count menit',
      one: 'dalam 1 menit',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count jam',
      one: 'dalam 1 jam',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count hari',
      one: 'dalam 1 hari',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count minggu',
      one: 'dalam 1 minggu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count bulan',
      one: 'dalam 1 bulan',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count tahun',
      one: 'dalam 1 tahun',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'baru saja';

  @override
  String get authorizedAppsTitle => 'Aplikasi yang diotorisasi';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Aplikasi-aplikasi ini telah diberikan akses ke akun $productName Anda.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Tidak ada aplikasi yang diotorisasi';

  @override
  String get authorizedAppsEmptyDescription =>
      'Kamu belum mengizinkan aplikasi apa pun untuk mengakses akunmu.';

  @override
  String get authorizedAppsLoadError =>
      'Gagal memuat aplikasi yang diotorisasi';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Diizinkan pada $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Izin yang diberikan';

  @override
  String get authorizedAppsRevoke => 'Cabut';

  @override
  String get authorizedAppsRevokeTitle => 'Cabut akses aplikasi';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Apakah Anda yakin ingin mencabut akses untuk $appName? Aplikasi ini tidak akan lagi memiliki akses ke akun Anda.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Akses informasi profil dasarmu (nama pengguna, avatar, dll.)';

  @override
  String get authorizedAppsScopeEmail => 'Lihat alamat emailmu';

  @override
  String get authorizedAppsScopeGuilds =>
      'Lihat komunitas tempat kamu menjadi anggota';

  @override
  String get authorizedAppsScopeConnections => 'Lihat akun terhubungmu';

  @override
  String get authorizedAppsScopeBot =>
      'Tambahkan bot ke komunitas dengan izin yang diminta';

  @override
  String get authorizedAppsScopeAdmin => 'Akses endpoint administratif';

  @override
  String get applicationsTitle => 'Aplikasi';

  @override
  String get applicationsCreate => 'Buat aplikasi';

  @override
  String get applicationsCreateSubmit => 'Buat';

  @override
  String get applicationsCreateClaimTooltip =>
      'Klaim akunmu untuk membuat aplikasi.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Baca dokumentasi ($domain)';
  }

  @override
  String get applicationsLoadError => 'Tidak dapat memuat aplikasi';

  @override
  String get applicationsLoadErrorDescription =>
      'Periksa koneksimu dan coba lagi.';

  @override
  String get applicationsEmptyTitle => 'Belum ada aplikasi';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Buat aplikasi pertamamu untuk memulai dengan $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Dibuat $date';
  }

  @override
  String get applicationsName => 'Nama aplikasi';

  @override
  String get applicationsNameHint => 'Aplikasi saya';

  @override
  String get applicationsNameRequired => 'Nama aplikasi wajib diisi';

  @override
  String get applicationsBackToList => 'Kembali ke daftar';

  @override
  String get applicationsDetailLoadError => 'Tidak dapat memuat aplikasi ini';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Coba lagi atau kembali ke daftar aplikasi.';

  @override
  String get applicationsId => 'ID aplikasi';

  @override
  String get applicationsCopyId => 'Salin ID';

  @override
  String get applicationsSecretsTitle => 'Rahasia & token';

  @override
  String get applicationsSecretsDescription =>
      'Jaga kerahasiaan ini. Membuat ulang akan merusak integrasi yang ada.';

  @override
  String get applicationsClientSecret => 'Rahasia klien';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Buat ulang';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Buat ulang rahasia klien?';

  @override
  String get applicationsRegenerateBotTokenTitle => 'Buat ulang token bot?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Membuat ulang akan membatalkan rahasia saat ini. Perbarui kode apa pun yang menggunakan nilai lama.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Membuat ulang akan membatalkan token saat ini. Perbarui kode apa pun yang menggunakan nilai lama.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Rahasia klien dibuat ulang. Perbarui kode apa pun yang menggunakan rahasia lama.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bot berhasil dibuat ulang. Perbarui kode apa pun yang menggunakan token lama.';

  @override
  String get applicationsRegenerateFailed =>
      'Tidak dapat membuat ulang rahasia';

  @override
  String get applicationsInfoTitle => 'Informasi aplikasi';

  @override
  String get applicationsInfoDescription =>
      'Pengaturan dasar dan URI pengalihan yang diizinkan.';

  @override
  String get applicationsPublicBot => 'Bot publik';

  @override
  String get applicationsPublicBotDescription =>
      'Izinkan siapa pun mengundang bot ini ke komunitas mereka.';

  @override
  String get applicationsRequireCodeGrant => 'Wajibkan pemberian kode OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Memerlukan URI pengalihan dan kode otorisasi saat mengundang bot ini.';

  @override
  String get applicationsRedirectUris => 'URI pengalihan';

  @override
  String get applicationsAddRedirect => 'Tambahkan pengalihan';

  @override
  String get applicationsDeleteRedirect => 'Hapus URI pengalihan';

  @override
  String get applicationsBotProfileTitle => 'Profil bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag, dan detail profil lengkap untuk botmu.';

  @override
  String get applicationsBotAvatar => 'Avatar bot';

  @override
  String get applicationsUsernameRequired => 'Nama pengguna wajib diisi';

  @override
  String get applicationsUsernameTooLong =>
      'Nama pengguna maksimal 32 karakter';

  @override
  String get applicationsUsernameInvalid =>
      'Nama pengguna hanya bisa berisi huruf, angka, dan garis bawah';

  @override
  String get applicationsBotUsername => 'Nama pengguna bot';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Bio bot';

  @override
  String get applicationsBotBioHint =>
      'Bot penolong yang bisa melakukan hal-hal menakjubkan!';

  @override
  String get applicationsNoBotBanner => 'Tidak ada banner bot';

  @override
  String get applicationsFriendlyBot => 'Bot ramah';

  @override
  String get applicationsFriendlyBotDescription =>
      'Izinkan pengguna mengirim permintaan pertemanan ke bot ini untuk persetujuan manual.';

  @override
  String get applicationsManualFriendApproval =>
      'Wajibkan persetujuan teman secara manual';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Permintaan pertemanan ke bot ini memerlukan persetujuan manual.';

  @override
  String get applicationsOauthBuilderTitle => 'Pembuat URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Buat URL otorisasi dengan cakupan dan izin.';

  @override
  String get applicationsScopes => 'Cakupan';

  @override
  String get applicationsRedirectUri => 'URI pengalihan';

  @override
  String get applicationsSelectRedirectUri => 'Pilih URI pengalihan';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI pengalihan diperlukan karena bot ini membutuhkan pemberian kode OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI pengalihan wajib diisi jika tidak hanya menggunakan cakupan bot.';

  @override
  String get applicationsBotPermissions => 'Izin bot';

  @override
  String get applicationsAuthorizeUrl => 'URL otorisasi';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Pilih cakupan (dan URI pengalihan jika diperlukan)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Salin URL otorisasi';

  @override
  String get applicationsCopiedUrl => 'URL disalin ke papan klip';

  @override
  String get applicationsDangerTitle => 'Zona bahaya';

  @override
  String get applicationsDangerSubtitle =>
      'Tindakan ini tidak dapat dibatalkan. Menghapus aplikasi juga akan menghapus botnya.';

  @override
  String get applicationsDangerHelper =>
      'Setelah dihapus, aplikasi dan kredensialnya akan terhapus secara permanen.';

  @override
  String get applicationsDelete => 'Hapus aplikasi';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Apakah Anda yakin ingin menghapus $name? Tindakan ini tidak dapat dibatalkan. Semua data terkait, termasuk pengguna bot, akan dihapus secara permanen.';
  }

  @override
  String get applicationsDeleteFailed => 'Tidak dapat menghapus aplikasi';

  @override
  String get applicationsUpdated => 'Aplikasi berhasil diperbarui';

  @override
  String get applicationsNoChanges => 'Tidak ada perubahan untuk disimpan';

  @override
  String get applicationsSearchBots => 'Aplikasi & bot';

  @override
  String get applicationsSearchBotsDescription =>
      'Buat dan kelola aplikasi serta bot untuk akunmu';

  @override
  String get applicationsSearchInfoDescription =>
      'Edit pengaturan dasar aplikasi dan URI pengalihan';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Edit avatar, tag, bio, banner, dan perilaku permintaan pertemanan bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Buat URL otorisasi dengan cakupan, pengalihan, dan izin bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Lihat dan buat ulang rahasia klien serta token bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bot';

  @override
  String get applicationsSearchDocumentation => 'Dokumentasi';

  @override
  String get blockedUsersTitle => 'Pengguna yang diblokir';

  @override
  String get blockedUsersDescription =>
      'Pengguna yang diblokir tidak bisa mengirim permintaan pertemanan atau mengirimi kamu pesan langsung.';

  @override
  String get blockedUsersEmptyTitle => 'Tidak ada pengguna yang diblokir';

  @override
  String get blockedUsersEmptyDescription => 'Kamu belum memblokir siapa pun.';

  @override
  String get blockedUsersLoadError => 'Gagal Memuat Pengguna yang Diblokir';

  @override
  String get blockedUsersUnblock => 'Buka blokir';

  @override
  String get blockedUsersUnblockTitle => 'Buka blokir pengguna';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Apakah Anda yakin ingin membuka blokir $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Salin nama pengguna';

  @override
  String get blockedUsersCopyId => 'Salin ID pengguna';

  @override
  String get userProfileLoadError => 'Profil tidak dapat dimuat';

  @override
  String get userProfileLoading => 'Memuat profil';

  @override
  String get userProfileRetry => 'Coba lagi';

  @override
  String get userProfileMessage => 'Pesan';

  @override
  String get userProfileVoiceCall => 'Panggilan suara';

  @override
  String get userProfileVideoCall => 'Panggilan video';

  @override
  String get userProfileEditProfile => 'Edit profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Staf $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Tim Komunitas $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Mitra $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Pemburu Bug $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Pelanggan $premiumProductFullName sejak $date';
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
    return '$productName Visioner sejak $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visioner #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Teman bersama ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Komunitas bersama ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Teman bersama';

  @override
  String get userProfileMutualCommunitiesTitle => 'Komunitas bersama';

  @override
  String get userProfileNoMutualFriends =>
      'Tidak ada teman bersama yang ditemukan.';

  @override
  String get userProfileNoMutualCommunities =>
      'Tidak ada komunitas bersama yang ditemukan.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Nama panggilan: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Buka DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Anda memblokir $username. Anda tidak akan dapat mengirim pesan kecuali Anda membuka blokirnya.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Buka blokir';

  @override
  String get userProfileOpenDm => 'Buka DM';

  @override
  String get userProfileNoteTitle => 'Catatan';

  @override
  String get userProfileNoteVisibility => '(hanya terlihat olehmu)';

  @override
  String get userProfileNoteSave => 'Simpan';

  @override
  String get userProfileNoteDelete => 'Hapus';

  @override
  String get userProfileMemberSince => 'Anggota sejak';

  @override
  String get userProfileAboutMe => 'Tentang saya';

  @override
  String get userProfileRoles => 'Peran';

  @override
  String get memberRoleAdd => 'Tambah peran';

  @override
  String memberRoleRemove(String roleName) {
    return 'Hapus peran $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Pengguna ini tidak memiliki peran di komunitas ini.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Belum ada peran. Tambahkan peran di $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Tidak ada peran yang tersedia';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Saat ini tidak ada peran yang dapat ditetapkan di komunitas ini, tetapi Anda dapat membuat peran baru di $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Pengaturan komunitas';

  @override
  String get guildSettingsRolesTab => 'Peran';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Waktu setempat';

  @override
  String get profileLocalTimeSettingsTitle => 'Waktu lokal profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Atur zona waktumu sekali agar $productName dapat menjaga selisih UTC kamu tetap akurat saat waktu musim panas berubah. Orang lain hanya dapat melihat selisih UTC kamu, bukan pengenal zona waktu kamu yang persis.';
  }

  @override
  String get profileLocalTimeEditButton => 'Edit waktu lokal profil';

  @override
  String get profileLocalTimeTimezoneLabel => 'Zona waktu';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Pilih zona waktu yang digunakan $productName untuk menghitung selisih UTC-mu guna menampilkan waktu lokal di profilmu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Cari zona waktu';

  @override
  String get profileLocalTimeNotSet => 'Belum diatur';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Orang lain hanya bisa melihat selisih UTC-mu saat ini ketika kamu memilih untuk membagikan waktu lokal profil. Mereka tidak melihat pengidentifikasi zona waktu yang tepat, seperti $timezoneIdentifierExample. $productName menyimpan pengidentifikasi itu hanya agar selisihnya bisa diperbarui otomatis ketika waktu musim panas berubah.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Semua orang';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Izinkan siapa pun yang dapat melihat profil lengkapmu untuk melihat waktu lokalmu';

  @override
  String get profileLocalTimePrivacyFriends => 'Teman';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Izinkan temanmu melihat waktu lokalmu';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Anggota komunitas';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Izinkan anggota dari komunitas yang kamu ikuti melihat waktu lokalmu';

  @override
  String get userProfileSameTimeAsYou => 'Sama dengan zona waktumu';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration lebih cepat darimu';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration lebih lambat darimu';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '1 jam',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '1 menit',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '1 jam',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Salin nama pengguna';

  @override
  String get userProfileCopyUserId => 'Salin ID pengguna';

  @override
  String get userProfileViewMainProfile => 'Lihat Profil Utama';

  @override
  String get userProfileViewCommunityProfile => 'Lihat profil komunitas';

  @override
  String get userProfileBlockUser => 'Blokir pengguna';

  @override
  String get userProfileUnblockUser => 'Buka blokir pengguna';

  @override
  String get userProfileRemoveFriend => 'Hapus teman';

  @override
  String get userProfileBlockConfirmTitle => 'Blokir pengguna';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin memblokir $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Buka blokir pengguna';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Yakin Anda ingin membuka blokir $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Hapus teman';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin menghapus $username sebagai teman?';
  }

  @override
  String get userProfileFailedSaveNote => 'Gagal menyimpan catatan';

  @override
  String get userProfileChangeNickname => 'Ubah nama panggilan';

  @override
  String get userProfileKick => 'Keluarkan';

  @override
  String get userProfileBan => 'Blokir';

  @override
  String get userProfileTimeout => 'Beri batas waktu';

  @override
  String get userProfileRemoveTimeout => 'Hapus batas waktu';

  @override
  String get userProfileTransferOwnership => 'Transfer kepemilikan';

  @override
  String get userProfileReportMessage => 'Laporkan pesan';

  @override
  String get userProfileReportUserProfile => 'Laporkan profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Keluarkan $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Yakin Anda ingin mengeluarkan $username? Mereka dapat bergabung kembali dengan undangan baru.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Hapus batas waktu?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Menghapus batas waktu akan mengizinkan $username untuk mengirim pesan, bereaksi, dan bergabung kembali ke saluran suara.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Transfer kepemilikan?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Pindahkan kepemilikan komunitas ini ke $username? Tindakan ini tidak dapat diubah dan Anda akan kehilangan semua hak pemilik.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Blokir $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durasi pemblokiran';

  @override
  String get userProfileBanCustomSecondsLabel => 'Durasi kustom (detik)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Nilai apa pun dari $min hingga $max detik';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Hapus riwayat pesan';

  @override
  String get userProfileBanDeleteNone => 'Jangan hapus apa pun';

  @override
  String get userProfileBanDelete24h => '24 jam terakhir';

  @override
  String get userProfileBanDelete7d => '7 hari terakhir';

  @override
  String get userProfileBanReasonLabel => 'Alasan (opsional)';

  @override
  String get userProfileBanReasonHint => 'Masukkan alasan pemblokiran';

  @override
  String get userProfileBanSubmit => 'Blokir anggota';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Beri batas waktu $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Durasi batas waktu';

  @override
  String get userProfileTimeoutSubmit => 'Keluarkan anggota';

  @override
  String get userProfileNicknameLabel => 'Nama panggilan';

  @override
  String get userProfileNicknameHint => 'Masukkan nama panggilan';

  @override
  String get userProfileNicknameSave => 'Simpan';

  @override
  String userProfileKickSuccess(String username) {
    return 'Dikeluarkan $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Diblokir $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Berhasil mengeluarkan $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Menghapus batas waktu untuk $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Nama panggilan diperbarui';

  @override
  String get userProfileTransferSuccess => 'Kepemilikan dialihkan';

  @override
  String get durationPermanent => 'Permanen';

  @override
  String get duration60Seconds => '60 detik';

  @override
  String get duration5Minutes => '5 menit';

  @override
  String get duration10Minutes => '10 menit';

  @override
  String get duration1Hour => '1 jam';

  @override
  String get duration12Hours => '12 jam';

  @override
  String get duration1Day => '1 hari';

  @override
  String get duration3Days => '3 hari';

  @override
  String get duration5Days => '5 hari';

  @override
  String get duration1Week => '1 minggu';

  @override
  String get duration2Weeks => '2 minggu';

  @override
  String get duration1Month => '1 bulan';

  @override
  String get durationCustom => 'Kustom…';

  @override
  String typingIndicatorOne(String name) {
    return '$name sedang mengetik...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 dan $name2 sedang mengetik...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2, dan $name3 sedang mengetik...';
  }

  @override
  String get typingIndicatorMultiple => 'Beberapa orang sedang mengetik...';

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
  String get typingIndicatorHandful => 'Beberapa orang sedang mengetik...';

  @override
  String get typingIndicatorSymphony => 'Seseorang sedang mengetik...';

  @override
  String get typingIndicatorFiesta =>
      'Ramai sekali yang sedang mengetik di sini';

  @override
  String get typingIndicatorApocalypse => 'Wah, banyak banget yang ngetik';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Senang kamu ada di sini, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Selamat datang, $username! Anggap saja rumah sendiri.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Halo, $username! Senang kamu ada di sini.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Halo, $username! Gabung kapan pun kamu siap.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hai $username, senang melihatmu di sini!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hai, $username! Semoga betah ya di sini.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hai, $username, selamat datang!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Senang kamu berhasil bergabung, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Selamat bergabung, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Selamat datang, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Selamat datang, $username! Kami senang kamu ada di sini.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Selamat datang, $username! Semoga betah di sini.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Selamat datang, $username! Obrolan berikutnya dimulai di sini.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Selamat datang, $username. Senang kamu bergabung di sini.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Senang bertemu denganmu, $username! Selamat datang.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Kamu di sini, $username! Senang kamu bergabung.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Kamu sudah tiba, $username! Ayo mulai.';
  }

  @override
  String get relativeTimeShortNow => 'baru';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
      one: '1 jam',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '1h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bln',
      one: '1 bln',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thn',
      one: '1 thn',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Perangkat saya';

  @override
  String get linkedDevicesDescription =>
      'Lihat semua perangkat yang saat ini masuk ke akun Anda. Cabut sesi apa pun yang tidak Anda kenali.';

  @override
  String get linkedDevicesCurrentDevice => 'Perangkat saat ini';

  @override
  String get linkedDevicesOtherDevices => 'Perangkat lain';

  @override
  String get linkedDevicesEnterSelection => 'Masuk Mode Pilihan';

  @override
  String get linkedDevicesExitSelection => 'Keluar dari Mode Pilihan';

  @override
  String get linkedDevicesSelectAll => 'Pilih semua';

  @override
  String get linkedDevicesClearSelection => 'Hapus pilihan';

  @override
  String get linkedDevicesRevokeTooltip => 'Cabut akses perangkat';

  @override
  String get linkedDevicesSignOutAll => 'Keluar dari semua perangkat lain';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keluar dari $count perangkat',
      one: 'Keluar dari 1 perangkat',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keluar dari $count perangkat',
      one: 'Keluar dari 1 perangkat',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Keluar dari semua perangkat lain';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.',
      one:
          'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.';

  @override
  String get linkedDevicesSignOutConfirm => 'Lanjutkan';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Anda harus masuk kembali di semua perangkat yang keluar';

  @override
  String get linkedDevicesLoadErrorTitle => 'Kesalahan jaringan';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Kami mengalami masalah saat terhubung ke ruang-waktu. Periksa koneksi Anda dan coba lagi.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Perangkat dicabut',
      one: 'Perangkat dicabut',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Tidak dapat keluar. Coba lagi.';

  @override
  String get linkedDevicesUnknownOs => 'OS Tidak Diketahui';

  @override
  String get linkedDevicesUnknownPlatform => 'Platform Tidak Diketahui';

  @override
  String get linkedDevicesViewDetails => 'Lihat detail';

  @override
  String get linkedDevicesDetailsTitle => 'Detail perangkat';

  @override
  String get linkedDevicesDetailsDevice => 'Perangkat';

  @override
  String get linkedDevicesDetailsClient => 'Klien';

  @override
  String get linkedDevicesDetailsLocation => 'Lokasi';

  @override
  String get linkedDevicesDetailsIp => 'Alamat IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Terakhir digunakan';

  @override
  String get linkedDevicesCurrentSession => 'Sesi saat ini';

  @override
  String get linkedDevicesUnknown => 'Tidak diketahui';

  @override
  String get slowmodeStatusEnabled => 'Mode lambat diaktifkan';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Mode lambat aktif ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel, tetapi kamu dikecualikan.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel. Tunggu sebelum mengirim pesan lagi.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel untuk saluran ini.';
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
      'Kamu tidak dapat mengirim pesan di saluran ini.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Pengumuman sistem dari staf $productName. Kamu tidak bisa membalas di sini.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Pengiriman pesan di komunitas ini dijeda sementara.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Kamu sedang diberi batas waktu. Pesan, reaksi, dan suara dijeda sampai batas waktunya berakhir.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Kamu perlu mengklaim akunmu untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Kamu perlu memverifikasi email untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Akunmu terlalu baru untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Kamu belum cukup lama menjadi anggota komunitas ini untuk bisa mengirim pesan.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Verifikasi email';

  @override
  String get accountLimitedNotice =>
      'Fitur pesan di akunmu sedang dijeda. Cek emailmu untuk satu langkah singkat agar bisa lanjut.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS saya tidak sampai';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Kirim email ke $supportEmail dan seseorang dari tim kami akan memeriksa akunmu. Kamu juga bisa membalas email yang kami kirimkan.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Negara tempat kamu berada';

  @override
  String get messagingPausedHelpCopyDetails => 'Salin detail';

  @override
  String get messagingPausedHelpEmailSupport => 'Kirim email ke dukungan';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID akun: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nama pengguna: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Akun dibuat: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Negara: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'File-file tersebut terlalu besar untuk dikirim bersamaan';

  @override
  String get chatAttachmentDropToUpload => 'Jatuhkan file untuk mengunggah';

  @override
  String get chatAttachmentDropToSend => 'Jatuhkan file untuk dikirim sekarang';

  @override
  String get voiceMessageTitle => 'Pesan suara';

  @override
  String get voiceMessageHoldHint =>
      'Tahan untuk merekam. Seret ke tempat sampah untuk menghapus, geser ke atas untuk mengunci, atau lepas untuk mengirim.';

  @override
  String get voiceMessageDiscard => 'Buang pesan suara';

  @override
  String get voiceMessageSend => 'Kirim pesan suara';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Tidak dapat memulai perekaman. Izinkan akses mikrofon.';

  @override
  String get voiceMessageMicInUse =>
      'Tinggalkan panggilan suara untuk merekam pesan suara.';

  @override
  String get voiceMessageRecordingFailed => 'Perekaman gagal. Coba lagi.';

  @override
  String get voiceMessageSendFailed =>
      'Tidak dapat mengirim pesan suara. Coba lagi.';

  @override
  String get voiceMessagePlay => 'Putar';

  @override
  String get voiceMessagePause => 'Jeda';

  @override
  String get voiceMessageSeekForward => 'Maju';

  @override
  String get voiceMessageSeekBackward => 'Putar mundur';

  @override
  String get chatAttachmentEditTitle => 'Edit lampiran';

  @override
  String get chatAttachmentFilenameLabel => 'Nama file';

  @override
  String get chatAttachmentDescriptionLabel => 'Deskripsi';

  @override
  String get chatAttachmentDescriptionHint => 'Teks alternatif opsional';

  @override
  String get chatAttachmentSpoilerLabel => 'Tandai sebagai spoiler';

  @override
  String get chatAttachmentRemove => 'Hapus lampiran';

  @override
  String get chatAttachmentDownload => 'Unduh';

  @override
  String get chatAttachmentDownloadedToast => 'Tersimpan ke foto';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Tidak dapat mengunduh lampiran';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName memerlukan akses ke pustaka foto kamu untuk menyimpan lampiran ini.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Lampiran kedaluwarsa';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka ($count baris)',
      one: 'Buka ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutup ($count baris)',
      one: 'Tutup ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka ($count baris)',
      one: 'Buka ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ciutkan ($count baris)',
      one: 'Ciutkan ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count baris tersisa)',
      one: '... ($count baris tersisa)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count baris tersisa)',
      one: '... ($count baris tersisa)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Lihat seluruh file';

  @override
  String get chatTextualPreviewChangeLanguage => 'Ganti bahasa';

  @override
  String get chatTextualPreviewSearchLanguage => 'Cari bahasa…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Penyorotan sintaks';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Tidak ada hasil';

  @override
  String get chatTextualPreviewMoreOptions => 'Opsi lainnya';

  @override
  String get chatTextualPreviewWrapText => 'Bungkus teks';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Ukuran file terlalu besar untuk pratinjau sebaris (batas $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Tidak dapat memuat pratinjau.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Teks biasa';

  @override
  String get chatTextualPreviewCopy => 'Salin';

  @override
  String get chatAttachmentSourceGallery => 'Galeri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Jelajahi file';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Tampilkan spoiler';

  @override
  String get matureMediaRevealButton => 'Tampilkan';

  @override
  String get matureMediaRevealLabel => 'Tampilkan media sensitif';

  @override
  String get matureMediaAppLockedLabel =>
      'Media sensitif disembunyikan di iPhone dan iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Media sensitif disembunyikan untuk akunmu.';

  @override
  String get matureContentTitle => 'Konten dewasa';

  @override
  String get matureCommunityTitle => 'Komunitas dewasa';

  @override
  String get matureCategoryTitle => 'Kategori dewasa';

  @override
  String get matureChannelTitle => 'Saluran dewasa';

  @override
  String get communityContentWarningTitle => 'Peringatan konten komunitas';

  @override
  String get categoryContentWarningTitle => 'Peringatan konten kategori';

  @override
  String get channelContentWarningTitle => 'Peringatan konten saluran';

  @override
  String get defaultContentWarningBody => 'Ini berisi konten sensitif.';

  @override
  String get matureCommunityBody =>
      'Komunitas ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureCategoryBody =>
      'Kategori ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureChannelBody =>
      'Saluran ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureVoiceChannelBody =>
      'Saluran suara ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureLinkChannelBody =>
      'Saluran tautan ini ditandai untuk konten dewasa dan mungkin membuka materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureCommunityUnavailableBody =>
      'Komunitas dewasa ini tidak tersedia untuk akunmu.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Kategori dewasa ini tidak tersedia untuk akunmu.';

  @override
  String get matureChannelUnavailableBody =>
      'Saluran dewasa ini tidak tersedia untuk akunmu.';

  @override
  String get matureContentAppLockedBody =>
      'Konten 18+ nonaktif di iPhone dan iPad. Untuk melihat komunitas dan saluran bertanda 18+ di sini, buka Fluxer di web atau desktop, buka \"Privasi\" di pengaturanmu, lalu aktifkan \"Izinkan konten 18+ di iPhone dan iPad\".';

  @override
  String get matureMessageHiddenPreview => 'Pesan di saluran 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer tidak tersedia untuk akun ini';

  @override
  String get ageRangeUnderMinimumBody =>
      'Rentang usia yang dibagikan oleh Apple Account-mu di bawah 13 tahun. Fluxer hanya untuk orang berusia 13 tahun ke atas.';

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
  String get matureContentProceedButton => 'Lanjutkan';

  @override
  String get matureContentUnderstandButton => 'Saya mengerti';

  @override
  String get matureContentOpenLinkButton => 'Buka tautan';

  @override
  String get sensitiveContentFriendDmLabel => 'Pesan langsung dari teman';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Pesan langsung dari orang lain';

  @override
  String get sensitiveContentGuildLabel => 'Pesan di saluran komunitas';

  @override
  String get sensitiveContentFilterShow => 'Tampilkan';

  @override
  String get sensitiveContentFilterBlur => 'Buramkan';

  @override
  String get sensitiveContentFilterBlock => 'Blokir';

  @override
  String get sensitiveContentResetButton => 'Setel ulang';

  @override
  String get sensitiveContentSaveButton => 'Simpan';

  @override
  String get sensitiveContentAppLockedHint =>
      'Untuk memilih \"Tampilkan\" di sini, buka Fluxer di web atau desktop, buka \"Privasi\" di pengaturanmu, lalu aktifkan \"Izinkan konten 18+ di iPhone dan iPad\".';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return 'Mengunggah $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Kedaluwarsa pada $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Kedaluwarsa antara $start dan $end';
  }

  @override
  String get connectionsTitle => 'Koneksi';

  @override
  String connectionsDescription(String productName) {
    return 'Tautkan akun dan domain eksternal ke profil $productName Anda. Koneksi yang terverifikasi akan ditampilkan di profil Anda agar orang lain dapat melihatnya.';
  }

  @override
  String get connectionsEmptyTitle => 'Belum ada koneksi';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Tautkan akun Bluesky Anda atau verifikasi kepemilikan domain untuk menampilkannya di profil Anda.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifikasi kepemilikan domain untuk menampilkannya di profil Anda.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domain';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Tambahkan koneksi Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Tambahkan koneksi domain';

  @override
  String get connectionEdit => 'Edit';

  @override
  String get connectionRemove => 'Hapus';

  @override
  String get connectionVerifiedLabel => 'Koneksi ini sudah diverifikasi.';

  @override
  String get connectionUnverifiedLabel => 'Koneksi ini belum diverifikasi.';

  @override
  String get connectionAddTitle => 'Tambah koneksi';

  @override
  String get connectionTypeLabel => 'Jenis koneksi';

  @override
  String get connectionHandleLabel => 'Nama pengguna';

  @override
  String get connectionDomainLabel => 'Domain';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Kamu sudah punya koneksi ini.';

  @override
  String get connectionConnectBluesky => 'Hubungkan dengan Bluesky';

  @override
  String get connectionContinue => 'Lanjutkan';

  @override
  String get connectionVerifyTitle => 'Verifikasi koneksi';

  @override
  String get connectionVerifyInstructions =>
      'Gunakan catatan di bawah ini untuk membuktikan kepemilikan domain.';

  @override
  String get connectionDnsRecordTitle => 'Catatan DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Nilai';

  @override
  String get connectionCopyHost => 'Salin host';

  @override
  String get connectionCopyValue => 'Salin nilai';

  @override
  String get connectionCopied => 'Tersalin!';

  @override
  String get connectionTokenFileTitle => 'Sajikan file token';

  @override
  String get connectionTokenFileDescription =>
      'Unduh **fluxer-verification** dan letakkan di folder **.well-known** Anda agar kami dapat memvalidasi domain.';

  @override
  String get connectionTokenFileDownload => 'Unduh fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'File ini berisi token verifikasi yang akan kami ambil dari **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Simpan verifikasi fluxer';

  @override
  String get connectionVerifyButton => 'Verifikasi';

  @override
  String get connectionBack => 'Kembali';

  @override
  String get connectionEditTitle => 'Edit koneksi';

  @override
  String get connectionEditDescription =>
      'Pilih siapa yang bisa melihat koneksi ini di profilmu.';

  @override
  String get connectionVisibilityEveryone => 'Semua orang';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Izinkan siapa pun melihat koneksi ini di profilmu';

  @override
  String get connectionVisibilityFriends => 'Teman';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Izinkan temanmu melihat koneksi ini';

  @override
  String get connectionVisibilityCommunityMembers => 'Anggota komunitas';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Izinkan anggota dari komunitas yang kamu ikuti melihat koneksi ini';

  @override
  String get connectionRemoveTitle => 'Hapus koneksi';

  @override
  String get connectionRemoveDescription =>
      'Yakin Anda ingin menghapus koneksi ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get connectionRemoveConfirm => 'Hapus';

  @override
  String get connectionsLoadError => 'Gagal memuat koneksi';

  @override
  String get connectionsReorderError => 'Gagal memperbarui urutan';

  @override
  String get connectionInitiateFailed =>
      'Tidak dapat memulai verifikasi. Coba lagi.';

  @override
  String get connectionVerifyFailed =>
      'Tidak dapat memverifikasi. Periksa catatan DNS Anda dan coba lagi.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Otorisasi Bluesky tidak dapat dimulai.';

  @override
  String get connectionUpdateFailed => 'Tidak dapat memperbarui koneksi';

  @override
  String get connectionRemoveFailed => 'Tidak dapat menghapus koneksi';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verifikasi tersimpan';

  @override
  String get connectionTokenSaveFailedToast => 'Gagal menyimpan file';

  @override
  String get connectionEnterHandle => 'Masukkan handle Bluesky.';

  @override
  String get connectionEnterDomain => 'Masukkan domain.';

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
  String get lookAndFeelThemeSectionTitle => 'Tema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Pilih antara tampilan sistem, gelap, batu bara, atau terang.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Rentang dinamis tinggi';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontrol cara gambar HDR ditampilkan di monitor yang mendukung HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Rentang dinamis penuh';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Tampilkan gambar HDR dengan kecerahan dan rentang warna penuh.';

  @override
  String get lookAndFeelHdrStandardName => 'Rentang standar';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Petakan nada gambar HDR ke rentang standar untuk mengurangi kecerahan puncak.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Mode tampilan rentang dinamis tinggi';

  @override
  String get lookAndFeelThemeDark => 'Tema gelap';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tema gelap (lama)';

  @override
  String get lookAndFeelThemeCoal => 'Tema batu bara';

  @override
  String get lookAndFeelThemeLight => 'Tema terang';

  @override
  String get lookAndFeelThemeSystem => 'Tema sistem';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sinkronkan tema di semua perangkat';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Saat diaktifkan, perubahan tema akan disinkronkan ke semua perangkat Anda. Saat dinonaktifkan, perangkat ini akan menggunakan pengaturan tema sendiri.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Tema sistem secara otomatis menonaktifkan sinkronisasi untuk melacak preferensi sistem Anda di perangkat ini.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Tema tidak dapat disinkronkan ke akun Anda. Coba lagi.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Warna tema';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Sesuaikan warna tema satu per satu untuk perangkat ini.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Mengedit $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sinkronisasi Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Gunakan warna dari Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Saat diaktifkan, perubahan warna dari Theme Studio di desktop diterapkan di perangkat ini. Saat dinonaktifkan, perangkat ini tetap memakai warnanya sendiri.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Kirim perubahan warna ke Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Saat diaktifkan, warna yang Anda ubah di sini disinkronkan ke Theme Studio di perangkat Anda yang lain. Saat dinonaktifkan, Theme Studio di desktop tetap memakai warnanya sendiri.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Perubahan warna dari Theme Studio di desktop tidak akan diterapkan di perangkat ini.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Warna utama';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jika Anda memasang wallpaper obrolan, warna ini tidak akan terlihat.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Atur ulang semua warna untuk $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Atur ulang warna tema?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ini menghapus penyesuaian warna kustom Anda untuk $mode di perangkat ini.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Merek & tombol';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Obrolan & pesan';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Bilah sisi & navigasi';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Teks';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Header';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'Sematan & sebutan';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Aksen & peringatan';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Permukaan & kontrol';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skala font obrolan';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Sesuaikan ukuran font di area obrolan.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Ukuran font obrolan';

  @override
  String get lookAndFeelAppZoomTitle => 'Tingkat zoom aplikasi';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Sesuaikan tingkat zoom aplikasi.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Wallpaper Obrolan';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Pilih latar belakang untuk chat. Ini akan tersimpan di perangkat ini.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Pengaturan ini tetap di perangkat ini';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Wallpaper chat disimpan hanya di perangkat ini dan tidak disinkronkan ke perangkat lain.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Default';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Gambar kustom';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Bidang bintang';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Warna $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradien $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Redupkan wallpaper';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Tidak dapat mengatur gambar itu sebagai wallpaper Anda.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Pesan';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Pilih cara pesan ditampilkan di saluran obrolan.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'Jarak antargrup pesan';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Mode tampilan pesan';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Nyaman';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Tata letak lapang dengan pemisahan visual yang jelas antarpesan.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Rapat';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Memaksimalkan pesan yang terlihat dengan spasi minimal.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Sembunyikan avatar pengguna';

  @override
  String get lookAndFeelInterfaceTitle => 'Antarmuka';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Sesuaikan elemen dan perilaku antarmuka.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indikator mengetik di daftar saluran';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Pilih cara indikator pengetikan muncul di daftar saluran saat seseorang sedang mengetik di saluran.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indikator mengetik + avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Tampilkan indikator mengetik dengan avatar pengguna di daftar saluran';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Hanya indikator mengetik';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Tampilkan hanya indikator mengetik tanpa avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Tersembunyi';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Jangan tampilkan indikator mengetik di daftar saluran';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Tampilkan pengetikan di saluran yang dipilih';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Saat dinonaktifkan (default), indikator pengetikan tidak akan muncul di saluran yang sedang Anda lihat.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'umum';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Petunjuk keyboard';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Atur apakah petunjuk pintasan keyboard muncul di dalam tooltip.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Sembunyikan petunjuk keyboard di tooltip';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Saat diaktifkan, lencana pintasan disembunyikan di popup tooltip.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Sidebar guild';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Atur cara bilah sisi guild menampilkan pesan langsung.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count komunitas tidak tersedia sementara karena malfungsi kapasitor fluks.',
      one:
          '1 komunitas tidak tersedia sementara karena malfungsi kapasitor fluks.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Komunitas sementara tidak tersedia';

  @override
  String get guildUnavailableDescription =>
      'Terjadi kesalahan. Kami sedang mengatasinya.';

  @override
  String get guildNotFoundTitle => 'Ini bukan komunitas yang kamu cari.';

  @override
  String get guildNotFoundDescription =>
      'Komunitas yang kamu cari mungkin sudah dihapus atau kamu tidak punya akses ke sana.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName saat ini hanya dapat diakses oleh staf $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'sementara tidak tersedia';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Ringkas DM ke Folder';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Jika diaktifkan, DM yang belum dibaca di bilah sisi guild akan diciutkan ke dalam folder pada tombol $productName. Klik tombol $productName saat berada di halaman DM untuk memperluas atau menciutkan folder.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Buka komunitas di saluran terakhir Anda';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Mengetuk komunitas langsung membawa Anda ke saluran terakhir yang Anda lihat di sana. Geser ke kanan untuk melihat daftar salurannya.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Daftar saluran';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontrol perilaku indikator belum dibaca untuk saluran yang dibisukan di daftar saluran.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Tampilkan indikator belum dibaca di saluran yang dibisukan';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Saat diaktifkan, saluran yang dibisukan akan menampilkan indikator belum dibaca yang memudar di sisi kiri. Sebutan tetap muncul terlepas dari pengaturan ini.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktif sekarang';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Atur cara \"Sedang Aktif\" ditampilkan di seluruh aplikasi.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Tampilkan status aktif sekarang di layar utama';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Tampilkan status aktif sekarang di layar utama untuk memunculkan teman yang sedang aktif di saluran suara. Kamu akan melihat pratinjau, konteks saluran, siapa saja yang sudah ada di sana, dan cara cepat untuk bergabung.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Atur visibilitas favorit di seluruh aplikasi.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Saat diaktifkan, Anda dapat menandai saluran favorit dan saluran tersebut akan muncul di bagian Favorit. Saat dinonaktifkan, semua elemen UI terkait favorit (tombol, item menu) akan disembunyikan. Favorit Anda yang sudah ada akan tetap disimpan.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Tandai saluran dari header chat agar tetap ada di sini.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Ruang pribadimu untuk akses cepat ke saluran, DM, dan grup favoritmu. Tekan bintang di saluran mana pun untuk menambahkannya ke sini.';

  @override
  String get favoritesWelcomeTip => 'Bukan untukmu? Nonaktifkan kapan saja.';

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
  String get favoritesCreateCategory => 'Buat kategori';

  @override
  String get favoritesCategoryNameLabel => 'Nama kategori';

  @override
  String get favoritesHideMutedChannels => 'Sembunyikan saluran yang dibisukan';

  @override
  String get favoritesShowMutedChannels => 'Tampilkan saluran yang dibisukan';

  @override
  String get favoritesSetNickname => 'Atur nama panggilan';

  @override
  String get favoritesNicknameLabel => 'Nama panggilan';

  @override
  String get favoritesSaveNickname => 'Simpan nama panggilan';

  @override
  String get favoritesMoveToCategory => 'Pindahkan ke kategori';

  @override
  String get favoritesUncategorized => 'Tanpa kategori';

  @override
  String get favoritesOtherCategory => 'Lainnya';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Ini akan menyembunyikan semua elemen UI terkait favorit, termasuk tombol dan item menu. Favorit Anda yang sudah ada akan tetap tersimpan dan dapat diaktifkan kembali kapan saja dari Pengaturan > Lanjutan > Tampilan.';

  @override
  String get favoritesDirectMessageSubtitle => 'Pesan langsung';

  @override
  String get messagesMediaDisplayGroupTitle => 'Tampilan';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Atur cara pesan, media, dan konten lainnya ditampilkan.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Sesuaikan preferensi ukuran media dan tombol.';

  @override
  String get messagesMediaInputGroupTitle => 'Input';

  @override
  String get messagesMediaInputGroupDescription =>
      'Sesuaikan pengaturan input pesan.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Bilah sisi';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Atur tampilan bilah sisi komunitas.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sembunyikan saluran yang dibisukan secara default';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Sembunyikan saluran yang dibisukan secara otomatis di bilah sisi saat Anda bergabung dengan komunitas baru';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sembunyikan saluran yang dibisukan secara default?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Komunitas baru yang kamu ikuti akan otomatis menyembunyikan saluran yang dibisukan. Terapkan juga ke semua komunitas yang sudah kamu ikuti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Berhenti menyembunyikan saluran yang dibisukan secara default?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Komunitas baru yang kamu ikuti tidak akan lagi otomatis menyembunyikan saluran yang dibisukan. Tampilkan juga saluran yang dibisukan di semua komunitas yang sudah kamu ikuti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Terapkan ke semua komunitas';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Tampilkan di semua komunitas';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Hanya komunitas baru';

  @override
  String get messagesMediaDisplaySectionTitle => 'Tampilan media';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Atur cara gambar, video, dan media lainnya ditampilkan. Semua media akan diubah ukurannya dan dikonversi. File yang sangat besar yang tidak dapat dikompres menjadi pratinjau tidak akan disematkan terlepas dari pengaturan ini.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Saat diposting sebagai tautan ke chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Saat diunggah langsung ke $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Pratinjau tautan';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Atur pratinjau tautan situs web di chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Tampilkan sematan dan pratinjau tautan situs web';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaksi';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Atur reaksi emoji pada pesan';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Tampilkan reaksi emoji di pesan';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Konten spoiler';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Atur cara konten spoiler ditampilkan';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Tampilkan konten spoiler';

  @override
  String get messagesMediaSpoilersOnClickName => 'Saat diklik';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Tampilkan konten spoiler saat diklik';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Di saluran yang saya moderasi';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Selalu tampilkan konten spoiler di channel tempat Anda memiliki izin \"Kelola Pesan\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Selalu';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Selalu tampilkan konten spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Preferensi Ukuran Media';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Sesuaikan ukuran tampilan maksimum untuk media yang disematkan dan dilampirkan. Ukuran yang lebih kecil menggunakan lebih sedikit ruang layar, sementara ukuran yang lebih besar menampilkan lebih banyak detail.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media dari tautan (sematan)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Lampiran yang diunggah';

  @override
  String get messagesMediaSizeCompactName => 'Ringkas (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Ukuran media lebih kecil';

  @override
  String get messagesMediaSizeComfortableName => 'Nyaman (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Ukuran media lebih besar dengan lebih banyak detail';

  @override
  String get messagesMediaGifsSectionTitle => 'Perilaku GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Atur cara GIF dimasukkan ke dalam chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Kirim GIF secara otomatis saat dipilih';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Unggahan kamera';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Pilih apakah foto dan video yang diambil dengan kamera dalam aplikasi disimpan di perangkat Anda';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Simpan ke perangkat';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Otomatisasi ekspresi (otomatisasi titik dua)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Atur apa yang muncul di pelengkapan otomatis ekspresi saat Anda mengetik titik dua. Sesuaikan saran yang muncul agar sesuai dengan preferensi Anda.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Tampilkan emoji default di pelengkapan otomatis ekspresi';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Tampilkan emoji kustom di pelengkapan otomatis ekspresi';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Tampilkan stiker di pelengkapan otomatis ekspresi';

  @override
  String get accessibilitySaturationTitle => 'Saturasi';

  @override
  String get accessibilityVisualGroupTitle => 'Visual';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Selalu garis bawahi tautan';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Tampilkan teks alternatif pada gambar';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Tampilkan teks alternatif di bawah gambar jika tersedia.';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'Redupkan teks coret';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Pratinjau pesan DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Mode pratinjau pesan DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Semua pesan';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Tampilkan pratinjau pesan untuk semua percakapan DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Hanya DM belum dibaca';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Hanya tampilkan pratinjau pesan untuk DM dengan pesan yang belum dibaca';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Tidak ada';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Jangan tampilkan pratinjau pesan di daftar DM';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Pembaca layar';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Atur cara $productName bekerja dengan pembaca layar.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Umumkan pesan baru';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Biarkan pembaca layar mengumumkan pesan baru yang masuk di saluran yang sedang dibuka. Suara notifikasi tidak terpengaruh.';

  @override
  String get accessibilityTtsGroupTitle => 'Teks ke suara';

  @override
  String get accessibilityTtsGroupDescription =>
      'Pilih kecepatan untuk teks yang dibacakan.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Kecepatan putar ucapan';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Putar contoh';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Senyapkan contoh';

  @override
  String get accessibilityPreviewButtonLabel => 'Tombol pratinjau';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Begini tampilan tautan: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Pratinjau Pengguna';

  @override
  String get accessibilityKeyboardGroupTitle => 'Papan ketik';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Tampilkan cincin fokus di area teks chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Tombol Escape keluar dari mode keyboard';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Tampilkan pintasan menu konteks';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Konfirmasi sebelum memulai panggilan';

  @override
  String get accessibilityAnimationGroupTitle => 'Animasi';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Gerakan yang dikurangi aktif, jadi animasi konten dijeda secara default. Anda masih dapat mengaktifkan kembali salah satu animasi ini agar tetap diputar.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Putar emoji animasi';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Putar GIF secara otomatis';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Putar GIF secara otomatis saat $productName dalam fokus';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Diputar meskipun gerakan dikurangi.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Dijeda karena gerakan dikurangi. Aktifkan untuk tetap memutar emoji animasi.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Dijeda karena gerakan dikurangi. Aktifkan untuk tetap memutar GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animasi stiker';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferensi animasi stiker';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Selalu animasikan';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Stiker akan selalu bergerak';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animasikan saat interaksi';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Stiker akan beranimasi saat kamu menekannya';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Stiker akan beranimasi saat kamu mengarahkan kursor atau berinteraksi dengannya';

  @override
  String get accessibilityStickerNeverAnimateName => 'Jangan animasikan';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Stiker tidak akan pernah beranimasi';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Selalu dianimasikan meskipun gerakan dikurangi.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Gerakan yang dikurangi membatasi stiker untuk menganimasikan interaksi. Pilih selalu menganimasikan untuk menimpa.';

  @override
  String get accessibilityMotionGroupTitle => 'Gerakan';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sinkronkan pengaturan kurangi gerakan dengan sistem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Gunakan preferensi gerakan yang dikurangi dari sistem perangkat ini, atau sesuaikan di bawah.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Kurangi gerakan';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Nonaktifkan animasi dan transisi. Saat ini mengikuti pengaturan sistemmu.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Nonaktifkan animasi dan transisi di seluruh aplikasi.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Emoji animasi, GIF, dan stiker tetap dalam kendalimu di tab Animasi.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Mulai panggilan?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Yakin ingin memulai panggilan ini?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Mulai panggilan';

  @override
  String get accessibilityTtsSampleDescription =>
      'Dengarkan contoh baris yang diucapkan dengan kecepatan pilihan Anda.';

  @override
  String get accessibilityTtsSampleText =>
      'Dok, saya dari masa depan. Saya datang ke sini dengan mesin waktu yang kamu ciptakan. Sekarang, saya butuh bantuanmu untuk kembali ke tahun 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sintesis ucapan tidak tersedia di perangkat ini.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Pemutaran ucapan gagal. Coba lagi, atau periksa apakah output audio berfungsi.';

  @override
  String get ttsSubstitutionUnknownUser => 'pengguna tidak dikenal';

  @override
  String get ttsSubstitutionUnknownRole => 'peran tidak diketahui';

  @override
  String get ttsSubstitutionUnknownChannel => 'saluran tidak dikenal';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kode';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'garis miring $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName berkata: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Membalas $replyAuthorName, $authorName berkata: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName oleh $description';
  }

  @override
  String get ttsSentSticker => 'mengirim stiker';

  @override
  String get ttsSentAttachment => 'mengirim lampiran';

  @override
  String ttsSentAttachments(int count) {
    return 'terkirim $count lampiran';
  }

  @override
  String get ttsSentEmbed => 'mengirimkan sematan';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author mengirim $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Mengirim lampiran';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username menyematkan pesan ke saluran ini.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username menambahkan $userName ke grup.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username menambahkan seseorang ke grup.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username telah keluar dari grup.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username mengeluarkan $userName dari grup.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username mengeluarkan seseorang dari grup.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username mengubah nama saluran menjadi $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username mengubah nama saluran.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username mengubah ikon saluran.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username memulai panggilan.';
  }

  @override
  String get systemCallJoinTheCall => 'Gabung panggilan';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username memulai panggilan yang berlangsung selama $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Anda melewatkan panggilan dari $username yang berlangsung selama $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Anda melewatkan panggilan dari $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'beberapa detik';

  @override
  String get systemCallDurationMinute => 'satu menit';

  @override
  String get systemCallDurationOneYear => '1 tahun';

  @override
  String get systemCallDurationOneMonth => '1 bulan';

  @override
  String get systemCallDurationOneWeek => '1 minggu';

  @override
  String get systemCallDurationOneDay => '1 hari';

  @override
  String get systemCallDurationOneHour => '1 jam';

  @override
  String systemCallDurationYears(int count) {
    return '$count tahun';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count bulan';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count minggu';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count hari';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count jam';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count menit';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Perbarui $productName untuk melihat pesan ini.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Konfirmasi koneksi suara';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Anda sudah terhubung ke saluran suara ini dari $count perangkat lain. Apa yang ingin Anda lakukan?',
      one:
          'Anda sudah terhubung ke saluran suara ini dari 1 perangkat lain. Apa yang ingin Anda lakukan?',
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
  String get voiceConnectionConfirmSwitch => 'Beralih ke perangkat ini';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Gabung saja (pertahankan koneksi lain)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Jangan lakukan apa pun, saya tidak ingin bergabung';

  @override
  String get voiceJoinFailedTitle => 'Tidak dapat Bergabung ke Suara';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Tidak dapat memutuskan sambungan perangkat Anda yang lain. Coba lagi sebentar lagi.';

  @override
  String get voiceChannelJoin => 'Gabung ke saluran suara';

  @override
  String get voiceCallJoin => 'Gabung panggilan';

  @override
  String get voiceChannelJoinConnect => 'Sambungkan ke suara';

  @override
  String get voiceChannelNoConnectPermission =>
      'Kamu tidak memiliki izin untuk bergabung ke saluran suara ini';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera, dan konten berbagi layar dienkripsi ujung ke ujung.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera, dan konten berbagi layar dienkripsi ujung ke ujung.';

  @override
  String get voiceChannelE2eeBroken =>
      'Enkripsi end-to-end tidak tersedia karena ada peserta yang tidak didukung di saluran suara ini.';

  @override
  String get voiceCallE2eeBroken =>
      'Enkripsi end-to-end tidak tersedia karena ada peserta yang tidak didukung dalam panggilan ini.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Klien ini harus diperbarui sebelum bergabung ke panggilan terenkripsi ini.';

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
      'Mikrofon Anda tidak dapat dimulai. Anda masih dalam panggilan.';

  @override
  String get voiceChannelStatusConnecting => 'Menyambungkan…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Perangkat seluler';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Perangkat desktop';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Komunitas dibisukan';

  @override
  String get voiceParticipantTooltipMuted => 'Dibisukan';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Diredam oleh komunitas';

  @override
  String get voiceParticipantTooltipDeafened => 'Suara masuk dibisukan';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Koneksi: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peserta',
      one: '1 peserta',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Keluar';

  @override
  String get voiceControlMute => 'Bisukan';

  @override
  String get voiceControlUnmute => 'Buka suara';

  @override
  String get voiceControlDeafen => 'Bisukan suara masuk';

  @override
  String get voiceControlUndeafen => 'Aktifkan suara masuk';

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
  String get voiceControlFlipCamera => 'Balik kamera';

  @override
  String get voiceControlScreenShare => 'Berbagi layar';

  @override
  String get voiceScreenShareNotificationText => 'Membagikan layar Anda.';

  @override
  String get voiceControlDisconnect => 'Putuskan sambungan';

  @override
  String get voiceInChat => 'Dalam obrolan suara';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Koneksi gagal';

  @override
  String get voiceConnectionRetry => 'Coba lagi';

  @override
  String get voiceConnectionDismiss => 'Tutup';

  @override
  String get voiceCallControlsSheetLabel => 'Kontrol panggilan suara';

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
  String get voiceConnectionDisconnected => 'Terputus';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mengukur latensi...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Lompat ke $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Ubah ukuran bilah sisi';

  @override
  String get voiceConnectionTitle => 'Koneksi suara';

  @override
  String get voiceConnectionAdvancedStats => 'Lanjutan';

  @override
  String get voiceShowCallAvatars => 'Tampilkan avatar panggilan';

  @override
  String get voiceShowConnectionId => 'Tampilkan ID koneksi';

  @override
  String get voiceAudioProcessing => 'Pemrosesan audio';

  @override
  String get voiceConnectionSessionSection => 'Sesi';

  @override
  String get voiceConnectionDurationLabel => 'Durasi';

  @override
  String get voiceConnectionParticipantsLabel => 'Peserta';

  @override
  String get voiceConnectionNetworkSection => 'Jaringan';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Kirim';

  @override
  String get voiceConnectionReceiveLabel => 'Terima';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes m $seconds d';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency md';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter md';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'Bisukan mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Aktifkan mikrofon';

  @override
  String get userAreaUserSettings => 'Pengaturan pengguna';

  @override
  String get voiceParticipantMenuViewProfile => 'Lihat profil';

  @override
  String get voiceParticipantMenuReport => 'Laporkan';

  @override
  String get voiceParticipantMenuFocus => 'Fokuskan orang ini';

  @override
  String get voiceParticipantMenuUnfocus => 'Batalkan fokus';

  @override
  String get voiceParticipantMenuCommunityMute => 'Bisukan di komunitas';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Bisukan suara masuk di komunitas';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume pengguna';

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
  String get voiceParticipantMenuStreamVolume => 'Volume streaming';

  @override
  String get voiceParticipantMenuStopStreaming => 'Hentikan streaming';

  @override
  String get voiceControlChat => 'Obrolan';

  @override
  String get voiceCallViewModeLabel => 'Lihat';

  @override
  String get voiceCallViewModeGrid => 'Kisi';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Pengaturan suara';

  @override
  String get voicePanelUseEarpieceLabel => 'Gunakan gagang telepon';

  @override
  String get voiceOutputRouteSpeaker => 'Pengeras suara';

  @override
  String get voiceOutputRouteEarpiece => 'Gagang telepon';

  @override
  String get voiceOutputRouteHeadset => 'Headphone';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Ubah output audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Tampilkan video saja';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Tampilkan hanya peserta yang menyalakan kamera.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Tampilkan kamera saya';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioritaskan pembicara';

  @override
  String get voiceTextChatShow => 'Tampilkan obrolan';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan belum dibaca',
      one: '$count pesan belum dibaca',
    );
    return 'Tampilkan obrolan dengan $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Izin kamera diperlukan untuk video.';

  @override
  String get voiceMicPermissionRequired =>
      'Izinkan akses mikrofon untuk membuka suara di panggilan ini.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Tidak dapat memulai berbagi layar. Coba lagi.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Izin berbagi layar ditolak.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Berbagi layar tidak tersedia di perangkat ini.';

  @override
  String get voiceWatchStream => 'Tonton siaran';

  @override
  String get voiceStopWatching => 'Berhenti menonton';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Berhenti menonton stream saat ini';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Layar penuh';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Keluar dari layar penuh';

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
    return 'Zoom $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Anda sedang siaran';

  @override
  String get voiceOwnScreenShareSubtitle => 'Siaran Anda tayang untuk peserta.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video dari seseorang yang kamu blokir';

  @override
  String get voiceLiveBadge => 'Langsung';

  @override
  String get dmVoiceViewCall => 'Lihat panggilan';

  @override
  String get dmVoiceCallFullScreen => 'Layar penuh';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Buka panggilan layar penuh';

  @override
  String get dmVoiceStripStatusConnecting => 'Menyambungkan…';

  @override
  String get dmVoiceStripStatusInCall => 'Dalam panggilan';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Panggilan suara';

  @override
  String get dmVoiceCallBarConnecting => 'Menyambungkan…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Panggilan langsung';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Panggilan grup';

  @override
  String get dmVoiceCallBarIssueFallback => 'Masalah suara';

  @override
  String get dmVoiceFullscreenTitle => 'Suara';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Terhubung ke suara';

  @override
  String get notificationsPageTitle => 'Notifikasi';

  @override
  String get notificationsFilterUnreads => 'Belum dibaca';

  @override
  String get notificationsFilterMentions => 'Sebutan';

  @override
  String get notificationsBookmarksTooltip => 'Bookmark';

  @override
  String get notificationsMentionFilterTooltip => 'Filter sebutan';

  @override
  String get notificationsMentionFiltersTitle => 'Filter sebutan';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Sertakan sebutan @everyone dan @here';

  @override
  String get notificationsMentionIncludeRoles => 'Sertakan sebutan peran';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Sertakan semua sebutan komunitas';

  @override
  String get notificationsNoUnreadTitle => 'Tidak ada pesan yang belum dibaca';

  @override
  String get notificationsNoUnreadBody => 'Kamu sudah membaca semuanya.';

  @override
  String get notificationsNoMentionsTitle => 'Tidak ada sebutan terbaru';

  @override
  String get notificationsNoMentionsBody =>
      'Semua @mention Anda akan muncul di sini selama 7 hari.';

  @override
  String get notificationsMentionsEndTitle => 'Kamu sudah mencapai akhir';

  @override
  String get notificationsMentionsEndBody =>
      'Anda telah melihat semua sebutan terbaru Anda. Jangan khawatir, lebih banyak yang akan segera muncul di sini.';

  @override
  String get notificationsJump => 'Lompat';

  @override
  String get notificationsRemoveMentionTooltip => 'Hapus sebutan';

  @override
  String get notificationsViewAllUnread => 'Lihat semua yang belum dibaca';

  @override
  String get notificationsMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get notificationsExpand => 'Perluas';

  @override
  String get notificationsCollapse => 'Ciutkan';

  @override
  String get notificationsMessageUnavailable => 'Pesan ini tidak dapat dimuat.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author menyebut Anda di $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author membalas Anda di $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author menyebut Anda:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author membalas Anda:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Kirim balasan';

  @override
  String get notificationsRecentActivity => 'Aktivitas terbaru';

  @override
  String get notificationsRemoveNotification => 'Hapus notifikasi';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Sisa $remaining karakter';
  }

  @override
  String get characterCounterTooLong => 'Pesan terlalu panjang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Pesan dapat berisi hingga $maxLengthString karakter. Persingkat pesan ini untuk mengirimnya.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter tersisa. Dapatkan $productName untuk menulis hingga $premiumMaxLength karakter.';
  }

  @override
  String get chatMessageFailedToSend => 'Gagal mengirim pesan';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Gagal mengirim pesan. Ketuk untuk opsi.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Pesan Anda tidak dapat terkirim. Ini biasanya karena Anda tidak berbagi komunitas dengan penerima atau penerima hanya menerima pesan langsung dari teman. Anda mungkin juga perlu menyesuaikan pengaturan privasi pesan langsung Anda sendiri di $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Pesanmu tidak dapat dikirim. Kamu perlu mengklaim akunmu untuk mengirim pesan langsung.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Pesanmu tidak dapat dikirim. Kamu perlu mengklaim akunmu untuk mengirim pesan.';

  @override
  String get chatSendFailureContentBlocked =>
      'Pesanmu tidak dapat dikirim karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi dukungan.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Pesanmu tidak dapat dikirim karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi administrator instance ini.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Pesan Anda tidak dapat terkirim karena berisi emoji atau stiker dewasa yang tidak diizinkan dalam konteks ini.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Hanya Anda yang dapat melihat pesan ini.';

  @override
  String get chatClientSystemDismiss => 'Tutup';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikasi';

  @override
  String get privacyDashboardProfilePrivacySection => 'Privasi profil';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Teman & pesan langsung';

  @override
  String get privacyDashboardActivitySharingSection => 'Berbagi aktivitas';

  @override
  String get privacyDashboardSensitiveContentSection => 'Konten sensitif';

  @override
  String get privacyDashboardDataExportSection => 'Ekspor data';

  @override
  String get privacyDashboardDataDeletionSection => 'Penghapusan data';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Siapa yang dapat melihat profil lengkapmu';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Teman dan semua komunitas';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profil lengkapmu bisa dilihat oleh teman dan siapa pun di komunitasmu';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Hanya teman dan komunitas kecil';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profil lengkapmu bisa dilihat oleh teman dan anggota komunitasmu yang punya 200 anggota atau kurang';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Hanya teman';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profil lengkapmu hanya bisa dilihat oleh temanmu';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Permintaan pertemanan';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Semua orang';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Teman dari teman';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Anggota komunitas';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Pesan langsung';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Izinkan pesan langsung dari anggota komunitas';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Izinkan pesan langsung dari bot komunitas';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Panggilan masuk';

  @override
  String get privacyDashboardAllowedCallers => 'Penelepon yang diizinkan';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokir semua panggilan masuk';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Izinkan hanya teman yang menelepon Anda (disarankan)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Izinkan teman dan grup tambahan yang Anda pilih';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Izinkan siapa saja menelepon Anda, bahkan orang asing';

  @override
  String get privacyDashboardAdditionalGroups => 'Grup Tambahan';

  @override
  String get privacyDashboardRingBehavior => 'Perilaku dering';

  @override
  String get privacyDashboardSilentCalls => 'Panggilan senyap dari semua orang';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Siapa yang bisa menambahkanmu ke obrolan grup';

  @override
  String get privacyDashboardAllowedInvites => 'Undangan yang diizinkan';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Jangan biarkan siapa pun menambahkan Anda ke obrolan grup tanpa bertanya';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Izinkan hanya teman untuk menambahkan Anda tanpa meminta (disarankan)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Izinkan teman plus grup tambahan untuk menambahkan Anda';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Izinkan siapa saja menambahkan Anda ke chat grup tanpa bertanya';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Aktivitas suara di Aktif sekarang';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Bagikan aktivitas suaramu dengan teman';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Bagikan aktivitas suara dengan semua teman?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Berhenti membagikan aktivitas suara dengan semua teman?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Kamu akan mulai membagikan aktivitas suaramu dengan semua temanmu, termasuk teman baru nanti. Ini mengirim pembaruan ke mereka semua dan baru bisa diubah lagi setelah 24 jam.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Kamu akan berhenti membagikan aktivitas suaramu dengan semua temanmu, termasuk teman baru nanti. Ini mengirim pembaruan ke mereka semua dan baru bisa diubah lagi setelah 24 jam.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ya, bagikan dengan semua teman';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ya, berhenti berbagi';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Tersedia lagi dalam $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Berbagi aktivitas suara telah diperbarui';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Tidak dapat memperbarui berbagi aktivitas suara sekarang';

  @override
  String get privacyDashboardDataExportDesc =>
      'Buat arsip data akunmu yang dapat diunduh, termasuk pesan dan URL lampiran. Kebanyakan orang memilih semuanya, tetapi kamu bisa mempersempit cakupannya di bawah.';

  @override
  String get privacyDashboardExportMyData => 'Ekspor data saya';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Hapus permanen pesan yang kamu kirim di DM, DM grup, dan komunitas. Proses ini berjalan di latar belakang, dan kamu akan menerima DM setelah selesai.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Hapus pesan saya';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Izinkan pesan langsung dari anggota komunitas?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokir pesan langsung dari anggota komunitas?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Izinkan bot mengirimimu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokir bot agar tidak mengirimi kamu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Apakah kamu juga ingin mengizinkan pesan langsung dari anggota komunitas yang sudah kamu ikuti?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Apakah kamu juga ingin memblokir pesan langsung dari anggota komunitas yang sudah kamu ikuti?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Apakah kamu juga ingin mengizinkan bot dari komunitas yang sudah kamu ikuti mengirimimu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Apakah Anda juga ingin memblokir bot dari komunitas yang ada?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Anda juga dapat mengubah setelan ini per komunitas dengan menekan lama nama komunitas dan memilih Setelan Privasi.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Izinkan untuk semua komunitas';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokir untuk semua komunitas';

  @override
  String get privacyDashboardDmConfirmSkip => 'Lewati langkah ini';

  @override
  String get privacyDashboardDataRequestGoBack => 'Kembali';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Ekspor data saya';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Hapus pesan saya';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Kami akan memproses ini sesegera mungkin. Kamu akan menerima email saat arsipmu siap.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Kami akan memproses ini sesegera mungkin. Kamu akan menerima DM dari kami setelah selesai.';

  @override
  String get privacyDashboardDataRequestScopeTitle =>
      'Apa yang akan disertakan';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Semua';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Ekspor semua pesan yang pernah kamu kirim, ditambah semua pengaturan akun, keanggotaan, dan metadatamu.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Pilihan khusus';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Pilih jenis percakapan, komunitas, dan rentang waktu yang akan disertakan dalam arsip.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Pilih apa yang akan disertakan';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Pilih jenis percakapan yang ingin dibersihkan.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Hanya tempat yang tidak bisa saya akses lagi';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Hanya hapus pesan dari komunitas dan DM grup tempat kamu sudah keluar atau dikeluarkan.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Percakapan mana';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Pilih jenis percakapan yang ingin kamu sertakan.';

  @override
  String get privacyDashboardDataRequestKindDms => 'DM terbuka';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'DM yang ditutup';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'DM grup';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Komunitas';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Komunitas mana';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filter komunitas';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Sertakan semua kecuali yang dipilih';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Hanya yang dipilih';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Kamu belum bergabung dengan komunitas mana pun.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestDateMode => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestAllTime => 'Sepanjang waktu';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Rentang khusus';

  @override
  String get privacyDashboardDataRequestStartDate => 'Tanggal mulai';

  @override
  String get privacyDashboardDataRequestEndDate => 'Tanggal akhir';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Biarkan salah satu kolom kosong agar ujung rentang itu tidak dibatasi.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Pilih setidaknya satu jenis percakapan untuk disertakan.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Tanggal mulai harus sebelum tanggal berakhir.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Tinjau dan konfirmasi';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Kami akan membuat arsip yang dapat diunduh berisi semua pesan yang pernah kamu kirim dan mengirimimu email setelah siap. Tautan unduhan di email tersebut akan kedaluwarsa setelah 7 hari.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Kami akan membuat arsip yang dapat diunduh sesuai filter di bawah dan mengirimimu email setelah siap. Tautan unduhan di email tersebut akan kedaluwarsa setelah 7 hari.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Hapus permanen pesan yang cocok dengan filter di bawah. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Setelah ini dimulai, tidak ada cara untuk memulihkannya. Kami akan mengirimi kamu DM setelah selesai.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Minta ekspor';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Hapus pesan';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Cakupan';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Percakapan';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Komunitas';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Tidak ada';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Mulai $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Sampai $end';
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
      other: '$count komunitas',
      one: '$count komunitas',
    );
    return 'Semua kecuali $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunitas',
      one: '$count komunitas',
    );
    return 'Hanya $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Pesan langsung yang terbuka';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Pesan langsung yang ditutup';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Pesan langsung (terbuka dan tertutup)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'DM grup';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Komunitas';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0 dan $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
      one: '$seconds detik',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'Gagal memuat setelan privasi';

  @override
  String get privacyDashboardRetry => 'Coba lagi';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Gagal menyimpan setelan konten sensitif.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Gagal menyelesaikan permintaan.';

  @override
  String get chatMessageDeleteFailed => 'Hapus Pesan Gagal';

  @override
  String get chatMessageAddReaction => 'Tambahkan reaksi';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint =>
      'Ketuk dua kali pesan untuk bereaksi dengan';

  @override
  String get doubleTapEditHint =>
      'Ketuk dua kali pesan Anda sendiri untuk mengeditnya';

  @override
  String get doubleTapReactionEdit => 'Edit';

  @override
  String get doubleTapReactionEditTitle => 'Ubah default';

  @override
  String get doubleTapReactionEditSubtitle => 'Pilih emoji ketuk dua kali';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gestur';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Atur ketuk dua kali dan geser pada pesan.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji reaksi';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Digunakan saat ketuk dua kali diatur untuk menambahkan reaksi.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Tindakan ketuk dua kali';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Tambahkan reaksi';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Menambahkan emoji ketuk dua kali default Anda sebagai reaksi.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Edit pesan';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Membuka editor pada pesan yang Anda kirim. Pesan lain tidak terpengaruh.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Tidak ada';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Ketuk dua kali dinonaktifkan.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Geser dari kanan ke kiri';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Geser untuk membalas';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Geser pesan untuk membalas, dan tahan untuk mengedit pesan Anda sendiri.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Tampilkan detail saluran';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Geser pesan atau ketuk header saluran untuk membuka detail saluran di panel samping.';

  @override
  String get chatMessageEdit => 'Edit pesan';

  @override
  String get chatMessageReply => 'Balas';

  @override
  String get notificationReplyPlaceholder => 'Pesan';

  @override
  String get notificationReplyFailed => 'Tidak dapat mengirim balasan';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Pesan';

  @override
  String get notificationChannelDirectMessages => 'Pesan langsung';

  @override
  String get notificationChannelForumPosts => 'Postingan forum baru';

  @override
  String get notificationChannelMessagesSilent => 'Pesan tanpa suara';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Pesan langsung tanpa suara';

  @override
  String get notificationChannelDescription => 'Pesan dan peringatan';

  @override
  String get notificationNewMessageFallback => 'Pesan baru';

  @override
  String get notificationLocalUserName => 'Saya';

  @override
  String get notificationGroupDmTitle => 'DM grup';

  @override
  String get notificationUnknownSender => 'Tidak diketahui';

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
  String get chatMessageForward => 'Teruskan';

  @override
  String get forwardMessageTitle => 'Teruskan pesan';

  @override
  String get forwardSearchHint => 'Cari channel atau DM';

  @override
  String get forwardDirectMessagesSection => 'Pesan langsung';

  @override
  String get forwardCommentHint => 'Tambah komentar (opsional)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Kirim ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Tidak ada saluran yang ditemukan';

  @override
  String get forwardSuccessToast => 'Pesan diteruskan';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentar tidak tersedia karena saluran yang dipilih mengaktifkan mode lambat.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Menunggu mode lambat di satu atau beberapa saluran yang dipilih berakhir.';

  @override
  String get slowmodeRateLimitedTitle => 'Mode lambat aktif';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Mode lambat aktif — tunggu $duration sebelum mengirim pesan lagi.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Unggah langsung dinonaktifkan selama mode lambat.';

  @override
  String get shareMediaTitle => 'Bagikan ke';

  @override
  String get shareMediaMessageHint => 'Tambahkan pesan opsional…';

  @override
  String get shareMediaSendButton => 'Kirim';

  @override
  String get shareMediaSuccessToast => 'Media dibagikan';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Dibagikan ke $count tujuan';
  }

  @override
  String get shareMediaFailedToast => 'Gagal membagikan media';

  @override
  String get forwardDestinationNoSendPermission =>
      'Anda tidak dapat mengirim pesan di sini';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Anda tidak dapat menyematkan tautan di sini';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Anda tidak dapat melampirkan file di sini';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Pengiriman pesan dinonaktifkan di komunitas ini';

  @override
  String get forwardDestinationTimedOut =>
      'Anda sedang dibisukan di komunitas ini';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - tunggu $remaining';
  }

  @override
  String get chatMessageCopyText => 'Salin pesan';

  @override
  String get chatMessageCopyEmbedText => 'Salin Teks Sematan';

  @override
  String get chatMessageTranslate => 'Terjemahkan';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Diterjemahkan dari $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Lihat aslinya';

  @override
  String get chatMessageSeeTranslation => 'Lihat terjemahan';

  @override
  String get chatMessageTranslating => 'Menerjemahkan…';

  @override
  String get chatMessageTranslateFailed =>
      'Tidak dapat menerjemahkan pesan ini.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Terjemahan tidak tersedia di perangkat ini.';

  @override
  String get chatMessageSpeak => 'Ucapkan pesan';

  @override
  String get chatMessageStopSpeaking => 'Hentikan pembacaan';

  @override
  String get chatMessagePin => 'Sematkan pesan';

  @override
  String get chatMessageUnpin => 'Lepas sematan pesan';

  @override
  String get chatMessageUnpinIt => 'Lepas sematan';

  @override
  String get chatMessageBookmark => 'Simpan pesan ke bookmark';

  @override
  String get chatMessageRemoveBookmark => 'Hapus bookmark';

  @override
  String get chatMessageMarkAsUnread => 'Tandai sebagai belum dibaca';

  @override
  String get chatMessageCopyMessageLink => 'Salin tautan pesan';

  @override
  String get chatMessageOpenLink => 'Buka tautan';

  @override
  String get chatMessageCopyLink => 'Salin tautan';

  @override
  String get chatMessageCopyMessageId => 'Salin ID pesan';

  @override
  String get chatMessageViewReactions => 'Lihat reaksi';

  @override
  String get chatMessageRemoveAllReactions => 'Hapus semua reaksi';

  @override
  String get chatMessageDebug => 'Pesan debug';

  @override
  String get messageAlertNote => 'Catatan';

  @override
  String get messageAlertTip => 'Tips';

  @override
  String get messageAlertImportant => 'Penting';

  @override
  String get messageAlertWarning => 'Peringatan';

  @override
  String get messageAlertCaution => 'Perhatian';

  @override
  String get chatMessageDebugSheetTitle => 'Pesan debug';

  @override
  String get chatMessageDebugCopyJson => 'Salin JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON pesan disalin ke papan klip';

  @override
  String get chatReactionsSheetTitle => 'Reaksi';

  @override
  String get chatReactionsSheetEmpty => 'Belum ada yang bereaksi dengan ini.';

  @override
  String get chatReactionAddFailed => 'Gagal menambahkan reaksi';

  @override
  String get chatReactionRemoveFailed => 'Gagal menghapus reaksi';

  @override
  String get chatMessageReport => 'Laporkan pesan';

  @override
  String get reportFlowTitleMessage => 'Laporkan pesan';

  @override
  String get reportFlowTitleUserProfile => 'Laporkan profil';

  @override
  String get reportFlowTitleCommunity => 'Laporkan komunitas';

  @override
  String get reportFlowSummaryTitle => 'Periksa laporanmu';

  @override
  String get reportFlowSummarySubtitle =>
      'Pastikan ini sudah benar sebelum kamu mengirimnya.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Laporkan hanya hal yang kamu yakini dengan jujur melanggar aturan. Penyalahgunaan laporan bertentangan dengan $guidelines kami.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'panduan komunitas';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Laporkan hanya hal yang kamu yakini dengan jujur melanggar aturan, dan mohon jangan mengirim laporan yang sama dua kali.';

  @override
  String get reportFlowSelectedMessage => 'Pesan yang kamu laporkan';

  @override
  String get reportFlowSelectedPerson => 'Orang yang kamu laporkan';

  @override
  String get reportFlowSelectedCommunity => 'Komunitas yang kamu laporkan';

  @override
  String get reportFlowReportCategory => 'Jawabanmu';

  @override
  String get reportFlowSubmit => 'Kirim laporan';

  @override
  String get reportFlowBack => 'Kembali';

  @override
  String get reportFlowNext => 'Berikutnya';

  @override
  String get reportFlowDone => 'Selesai';

  @override
  String get reportFlowThankYouTitle => 'Laporan terkirim';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Terima kasih telah menandainya';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Tim Keamanan $productName akan meninjau laporanmu. Kami tidak akan mengungkapkan bahwa laporan itu berasal darimu.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administrator instance ini akan meninjau laporanmu. Kami tidak akan mengungkapkan bahwa laporan itu berasal darimu.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Terima kasih sudah memberi tahu kami. Hal ini saja tidak melanggar aturan kami, jadi kami tidak mengirim laporan. Jika ini menargetkan seseorang atau menggunakan hinaan, laporkan lagi dan pilih “Konten yang kasar atau berbahaya”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Terima kasih sudah memberi tahu kami. Hal ini saja tidak melanggar aturan kami, jadi kami tidak mengirim laporan.';

  @override
  String get reportFlowMoreYouCanDo => 'Pilihanmu';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokir $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Menyembunyikan pesan mereka dan mencegah mereka mengirim pesan kepadamu';

  @override
  String get reportFlowBlockButton => 'Blokir';

  @override
  String get reportFlowBlockedButton => 'Diblokir';

  @override
  String get reportFlowUrgentBanner =>
      'Jika seseorang berada dalam bahaya mendesak, hubungi layanan darurat setempat terlebih dahulu.';

  @override
  String get reportFlowLoadFailed => 'Tidak dapat memuat formulir laporan.';

  @override
  String get reportFlowTryAgain => 'Coba lagi';

  @override
  String get reportFlowOutdated => 'Formulir laporan berubah. Mulai lagi.';

  @override
  String get reportFlowAlreadyReported => 'Kamu sudah melaporkan pesan ini.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Kamu sudah melaporkan profil ini hari ini.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Kamu sudah melaporkan komunitas ini.';

  @override
  String get reportFlowRateLimited =>
      'Kamu mengirim laporan terlalu cepat. Coba lagi nanti.';

  @override
  String get reportFlowSubmitFailed => 'Laporanmu tidak terkirim. Coba lagi.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Klaim akunmu dan verifikasi emailmu untuk mengirim laporan.';

  @override
  String get chatMessageSuppressEmbeds => 'Sembunyikan sematan';

  @override
  String get chatMessageUnsuppressEmbeds => 'Tampilkan sematan';

  @override
  String get chatMessageDelete => 'Hapus pesan';

  @override
  String get chatMessageDeleteConfirmTitle => 'Hapus pesan';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Apakah Anda yakin ingin menghapus pesan ini?';

  @override
  String get chatMessageDeleteAttachment => 'Hapus lampiran';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Apakah Anda yakin ingin menghapus lampiran ini?';

  @override
  String get chatMessageEditAttachmentAltText => 'Edit teks alternatif';

  @override
  String get chatMessageMore => 'Lainnya';

  @override
  String get chatEditingMessage => 'Mengedit pesan';

  @override
  String get chatReplyOriginalDeleted => 'Pesan asli telah dihapus';

  @override
  String get chatReplyOriginalFailedToLoad => 'Pesan asli gagal dimuat';

  @override
  String get chatReplyAttachedMedia => 'Pesan berisi media terlampir';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan diblokir',
      one: '1 pesan diblokir',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan spam potensial',
      one: '1 pesan spam potensial',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Balasan disembunyikan karena penulis asli diblokir.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Balasan disembunyikan karena penulis asli ditandai sebagai spammer.';

  @override
  String get devMarkAsSpamLocally => 'Tandai sebagai spam secara lokal';

  @override
  String get devIgnoreSpamFlag => 'Abaikan tanda spam';

  @override
  String get chatMessagesLoadError => 'Tidak dapat memuat pesan.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Pesan gagal dimuat';

  @override
  String get chatReplyMentionOverrideTitle => 'Timpa preferensi sebutan?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname lebih suka disebut dengan @sebutan saat dibalas. Tetap kirim tanpa sebutan?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname lebih suka balasan tanpa @sebutan. Tetap kirim dengan sebutan?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Abaikan preferensi';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klik untuk menonaktifkan notifikasi ke pengguna yang kamu balas.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klik untuk mengaktifkan notifikasi ke pengguna yang kamu balas.';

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
      'Sebut pengguna yang dibalas';

  @override
  String get chatReplyMentionOn => 'AKTIF';

  @override
  String get chatReplyMentionOff => 'NONAKTIF';

  @override
  String chatReplyingTo(String authorName) {
    return 'Membalas $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Diteruskan dari $source';
  }

  @override
  String get chatForwardedLabel => 'Diteruskan';

  @override
  String get chatForwardedFromLabel => 'Diteruskan dari';

  @override
  String get chatReplyCancel => 'Batalkan balasan';

  @override
  String get chatEditMessageHint => 'Edit pesan';

  @override
  String get chatEditNoChanges => 'Tidak ada perubahan untuk disimpan';

  @override
  String get chatEditFailed => 'Pesanmu gagal diperbarui';

  @override
  String get chatEditFailedEditAgain => 'Edit lagi';

  @override
  String get chatChannelNotReady =>
      'Saluran ini belum siap. Coba lagi sebentar lagi.';

  @override
  String get chatMessageEdited => '(diedit)';

  @override
  String get chatMessageSilent => 'Ini adalah pesan @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Hari ini pukul $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Kemarin pukul $time';
  }

  @override
  String get mediaViewerImagePreview => 'Pratinjau gambar';

  @override
  String get mediaViewerClose => 'Tutup penampil media';

  @override
  String get mediaViewerOpenInBrowser => 'Buka di browser';

  @override
  String get mediaViewerOptions => 'Opsi media';

  @override
  String get mediaViewerCopyLink => 'Salin tautan';

  @override
  String get mediaViewerForward => 'Teruskan';

  @override
  String get mediaViewerZoomIn => 'Perbesar';

  @override
  String get mediaViewerZoomOut => 'Perkecil';

  @override
  String get mediaViewerPreviousAttachment => 'Lampiran sebelumnya';

  @override
  String get mediaViewerNextAttachment => 'Lampiran berikutnya';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Lampiran $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Tutup';

  @override
  String get videoPlayerPlay => 'Putar';

  @override
  String get videoPlayerPause => 'Jeda';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Kecepatan putar ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Layar penuh';

  @override
  String get chatAttachmentVideoToggleControls => 'Beralih kontrol video';

  @override
  String get chatAttachmentVideoMute => 'Bisukan video';

  @override
  String get chatAttachmentVideoUnmute => 'Buka suara video';

  @override
  String get chatAttachmentVideoPlay => 'Putar video';

  @override
  String get chatAttachmentVideoPause => 'Jeda video';

  @override
  String get chatAttachmentVideoProgress => 'Progres video';

  @override
  String get chatVideoPlaybackFailed => 'Tidak dapat memutar video ini.';

  @override
  String get chatImageCouldNotLoad => 'Tidak dapat memuat gambar ini.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Beri tahu pengguna dengan peran ini yang memiliki izin untuk melihat saluran ini.';

  @override
  String get composerAutocompleteSuggestions => 'Saran';

  @override
  String get composerAutocompleteCommandsHeading => 'Perintah';

  @override
  String get composerAutocompleteChoicesHeading => 'Pilihan';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => 'Argumen opsional';

  @override
  String get composerAutocompleteStickersHeading => 'Stiker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Tidak ada GIF yang ditemukan';

  @override
  String get composerCommandShrugDescription =>
      'Menambahkan ¯\\_(ツ)_/¯ ke pesanmu.';

  @override
  String get composerCommandTableflipDescription =>
      'Menambahkan (╯°□°)╯︵ ┻━┻ ke pesanmu.';

  @override
  String get composerCommandUnflipDescription =>
      'Menambahkan ┬─┬ ノ( ゜-゜ノ) ke pesanmu.';

  @override
  String get composerCommandMeDescription =>
      'Kirim pesan tindakan (ditulis miring).';

  @override
  String get composerCommandSpoilerDescription =>
      'Kirim pesan spoiler (dibungkus dalam tag spoiler).';

  @override
  String get composerCommandTtsDescription => 'Kirim pesan text-to-speech.';

  @override
  String get composerCommandNickDescription =>
      'Ubah nama panggilanmu di komunitas ini.';

  @override
  String get composerCommandKickDescription =>
      'Keluarkan anggota dari komunitas ini.';

  @override
  String get composerCommandBanDescription =>
      'Blokir anggota dari komunitas ini.';

  @override
  String get composerCommandMsgDescription =>
      'Kirim pesan langsung ke pengguna.';

  @override
  String get composerCommandSavedDescription => 'Kirim item media tersimpan.';

  @override
  String get composerCommandStickerDescription => 'Kirim stiker.';

  @override
  String get composerCommandGifDescription => 'Cari dan kirim GIF.';

  @override
  String get composerCommandMemberOption => 'Anggota yang dituju.';

  @override
  String get composerCommandReasonOption => 'Alasan (opsional).';

  @override
  String get composerCommandMessageOption => 'Pesan yang akan dikirim.';

  @override
  String get composerCommandQueryOption => 'Apa yang ingin kamu cari.';

  @override
  String get composerCommandNicknameOption =>
      'Nama panggilan barumu, atau kosongkan untuk mengatur ulang.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Berapa banyak riwayat pesan terbaru anggota yang akan dihapus.';

  @override
  String get composerCommandDeleteMessagesNone => 'Jangan hapus apa pun';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '$count hari sebelumnya';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 jam terakhir';

  @override
  String get composerCommandOptionRequired =>
      'Opsi ini wajib diisi. Masukkan nilainya.';

  @override
  String get composerCommandClear => 'Hapus perintah';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Kamu mengubah nama panggilanmu di komunitas ini dari **$previousNickname** menjadi **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Pengguna tidak dikenal';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Gagal mengirim pesan ke **$username**. Mungkin mereka menonaktifkan DM atau Anda diblokir.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count lainnya';
  }

  @override
  String get addGuildModalTitle => 'Tambahkan komunitas';

  @override
  String get addGuildModalLandingDescription =>
      'Buat komunitas baru atau gabung ke komunitas yang sudah ada.';

  @override
  String get addGuildCreateCommunity => 'Buat komunitas';

  @override
  String get addGuildJoinCommunity => 'Gabung komunitas';

  @override
  String get addGuildImportDiscordTemplate => 'Impor template Discord';

  @override
  String get addGuildJoinTitle => 'Gabung komunitas';

  @override
  String get addGuildJoinDescription =>
      'Masukkan tautan undangan untuk bergabung ke komunitas.';

  @override
  String get addGuildInviteLinkLabel => 'Tautan undangan';

  @override
  String get addGuildJoinSubmit => 'Gabung komunitas';

  @override
  String get addGuildInviteInvalid =>
      'Undangan ini tidak valid atau telah kedaluwarsa.';

  @override
  String get addGuildCreateTitle => 'Buat komunitas';

  @override
  String get addGuildCreateDescription =>
      'Buat komunitas tempat kamu dan teman-temanmu bisa mengobrol.';

  @override
  String get addGuildCreateNameLabel => 'Nama komunitas';

  @override
  String get addGuildCreateSubmit => 'Buat komunitas';

  @override
  String get addGuildCreateFailed =>
      'Gagal membuat komunitas. Silakan coba lagi.';

  @override
  String get addGuildCreateClaimTitle => 'Klaim akunmu';

  @override
  String get addGuildCreateClaimDescription =>
      'Kamu perlu mengklaim akunmu sebelum bisa membuat komunitas.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifikasi emailmu';

  @override
  String get addGuildCreateVerifyDescription =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa membuat komunitas.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Ikon animasi tidak didukung saat membuat komunitas baru. Gunakan gambar statis.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Dengan membuat komunitas, Anda setuju untuk mengikuti dan menjunjung ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Pedoman komunitas $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Instance ini adalah satu komunitas, jadi komunitas tambahan tidak dapat dibuat.';

  @override
  String get addGuildCreateChangeIcon => 'Ubah ikon';

  @override
  String get addGuildCreateIconLabel => 'Ikon komunitas';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks 10MB. Rekomendasi: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Tempel URL template Discord untuk mengimpor strukturnya ke komunitas baru.';

  @override
  String get addGuildImportUrlLabel => 'URL template';

  @override
  String get addGuildImportUrlInvalid =>
      'Masukkan URL atau kode template Discord yang valid.';

  @override
  String get addGuildImportFetchFailed =>
      'Gagal mengambil templat komunitas. Templat mungkin tidak ada atau layanan eksternal tidak tersedia.';

  @override
  String get addGuildImportInvalidResponse =>
      'Ini sepertinya bukan respons templat yang valid.';

  @override
  String get addGuildImportTemplateLabel => 'Templat';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount teks, $voiceChannelCount suara, $categoryCount kategori, $roleCount peran';
  }

  @override
  String get addGuildImportRemoveIcon => 'Hapus ikon';

  @override
  String get addGuildImportTemplateInvalid =>
      'Data templat komunitas tidak valid atau rusak.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Hapus semua reaksi';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Apakah Anda yakin ingin menghapus semua reaksi dari pesan ini?';

  @override
  String get chatMessagePinConfirm => 'Sematkan';

  @override
  String get chatMessagePinConfirmDescription =>
      'Sematkan pesan ini ke saluran agar semua orang bisa melihatnya.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Lepas sematan pesan';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Kirim sematan ini kembali ke masa lalu?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username menyematkan $messageLink ke saluran ini. Lihat $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'sebuah pesan';

  @override
  String get systemPinMessageAllPinsLink => 'semua pesan yang disematkan';

  @override
  String get channelPinsEmptyTitle => 'Tidak ada pesan tersemat';

  @override
  String get channelPinsEmptyDescription =>
      'Pesan tersemat akan muncul di sini.';

  @override
  String get channelDetailsFallbackTitle => 'Detail';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grup pribadi · $count anggota';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Tutup percakapan Anda dengan $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Keluar dari $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Pengaturan saluran';

  @override
  String get channelDetailsGroupSettingsTitle => 'Pengaturan grup';

  @override
  String get channelDetailsDmSettingsTitle => 'Pengaturan DM';

  @override
  String get channelDetailsInvitePeople => 'Undang orang';

  @override
  String get channelDetailsCopyLink => 'Salin tautan';

  @override
  String get channelMenuCopyChannelLink => 'Salin tautan saluran';

  @override
  String get channelMenuCopyRedirectLink => 'Salin tautan pengalihan';

  @override
  String get channelDetailsAddFriendsToGroup => 'Tambahkan teman ke grup';

  @override
  String get channelDetailsGroupInvites => 'Undangan grup';

  @override
  String get channelDetailsEditChannel => 'Edit saluran';

  @override
  String get channelDetailsDeleteChannel => 'Hapus saluran';

  @override
  String get channelSettingsEditCategory => 'Edit kategori';

  @override
  String get channelSettingsTabOverview => 'Ringkasan';

  @override
  String get channelSettingsTabPermissions => 'Izin';

  @override
  String get channelSettingsTabInvites => 'Undangan';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'Hapus saluran';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Apakah Anda yakin ingin menghapus $channelName? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Apakah Anda yakin ingin menghapus $categoryName? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Hapus kategori';

  @override
  String get channelSettingsChannelUpdated => 'Saluran diperbarui';

  @override
  String get channelSettingsChannelName => 'Nama saluran';

  @override
  String get channelSettingsCategoryName => 'Nama kategori';

  @override
  String get channelSettingsMyCategory => 'Kategori saya';

  @override
  String get categoryExpandCategory => 'Perluas kategori';

  @override
  String get categoryCollapseCategory => 'Ciutkan kategori';

  @override
  String get categoryExpandAllCategories => 'Perluas semua kategori';

  @override
  String get categoryCollapseAllCategories => 'Ciutkan semua kategori';

  @override
  String get categoryMuteCategory => 'Bisukan kategori';

  @override
  String get categoryUnmuteCategory => 'Bunyikan kategori';

  @override
  String get categoryCopyCategoryId => 'Salin ID kategori';

  @override
  String get categoryIdCopied => 'ID kategori disalin';

  @override
  String get channelSettingsChannelNamePlaceholder => 'umum';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Topik';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Tambahkan topik ke saluran ini';

  @override
  String get channelSettingsInsertEmoji => 'Sisipkan emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Topik saluran terlalu panjang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Persingkat topik dan coba lagi.';

  @override
  String get channelSettingsSlowmode => 'Mode lambat';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Jeda antar pesan. \"$bypassSlowmodePermissionLabel\" dapat melewati ini.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Nonaktif';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours jam';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute menit';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour jam';
  }

  @override
  String get channelSettingsVoiceQuality => 'Kualitas suara';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Bitrate lebih tinggi = kualitas lebih baik dan penggunaan bandwidth lebih tinggi.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Batas peserta';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Jumlah maksimum anggota yang dapat bergabung sekaligus. 0 berarti tidak terbatas.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peserta',
      one: '1 peserta',
      zero: '∞ Tanpa batas',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Batas koneksi';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Koneksi aktif maksimum yang dapat dimiliki satu anggota di saluran ini.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koneksi',
      one: '1 koneksi',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Wilayah suara';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Pilih wilayah suara untuk saluran ini. Otomatis menggunakan wilayah terdekat.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Otomatis';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Tidak dapat memuat wilayah suara';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Coba lagi sebentar lagi.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Timpa pengaturan tingkat $scopeLevel untuk saluran ini. Konten dewasa akan ditampilkan di balik gerbang sebelum masuk.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Ikuti pengaturan';

  @override
  String get channelSettingsMatureContentOn => 'Aktif';

  @override
  String get channelSettingsMatureContentOff => 'Nonaktif';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Tandai saluran ini untuk konten dewasa.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Biarkan saluran ini tidak dibatasi untuk konten dewasa.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Diwariskan dari $inheritedSourceLabel: aktif';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Diwariskan dari $inheritedSourceLabel: nonaktif';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Komunitas';

  @override
  String get channelSettingsContentWarningToggle =>
      'Tampilkan peringatan konten di saluran ini';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Menyalakan permintaan persetujuan sebelum memasuki saluran ini.';

  @override
  String get channelSettingsContentWarningText => 'Teks peringatan khusus';

  @override
  String get channelSettingsContentWarningDefault =>
      'Ini berisi konten sensitif.';

  @override
  String get channelSettingsUnknownRole => 'Peran tidak diketahui';

  @override
  String get channelSettingsUnknownUser => 'Pengguna tidak dikenal';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'Penggantian akses';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Edit akses untuk $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Kembali ke penggantian';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigurasi akses dasar untuk saluran ini';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigurasi penggantian untuk peran ini';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigurasi penggantian untuk anggota ini';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Cari izin…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Akses saluran diperbarui';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrol akses';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Saluran ini disinkronkan dengan kategori induk ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Saluran ini tidak disinkronkan dengan kategori induk ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sinkronkan dengan kategori';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Saluran disinkronkan dengan kategori induk';

  @override
  String get channelSettingsPermissionsAddOverride => 'Tambah penggantian';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Cari peran atau anggota…';

  @override
  String get channelSettingsDeleteInvite => 'Hapus undangan';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Hapus undangan ini? Tidak dapat dibatalkan.';

  @override
  String get channelSettingsCopyInviteCode => 'Salin kode undangan';

  @override
  String get channelSettingsCopyInviteUrl => 'Salin URL undangan';

  @override
  String get channelSettingsWebhookCreated => 'Webhook dibuat';

  @override
  String get channelSettingsWebhookCreateFailed => 'Gagal membuat webhook';

  @override
  String get channelSettingsCreateWebhook => 'Buat webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Kelola tautan undangan untuk saluran ini.';

  @override
  String get channelSettingsInvitesCreate => 'Buat undangan';

  @override
  String get channelSettingsInvitesEmpty => 'Tidak ada tautan undangan';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Saluran ini belum memiliki tautan undangan. Buat tautan untuk mengundang orang ke saluran ini.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Terjadi error saat memuat tautan undangan untuk saluran ini. Coba lagi.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Kelola webhook masuk yang dapat mengirim pesan ke saluran ini.';

  @override
  String get channelSettingsWebhooksEmpty => 'Tidak ada webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Tidak ada webhook yang dikonfigurasi untuk saluran ini. Buat webhook agar aplikasi eksternal dapat mengirim pesan.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Saluran ini tidak mendukung webhook.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk melihat dan mengedit webhook untuk saluran ini.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'Gagal memuat webhook';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Terjadi error saat memuat webhook untuk saluran ini. Coba lagi.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Dibuat oleh $creator pada $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Unggah gambar';

  @override
  String get channelSettingsWebhooksRemove => 'Hapus';

  @override
  String get channelSettingsWebhooksName => 'Nama';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nama webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Saluran';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Salin URL webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Hapus webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Tidak dapat menghapus webhook ini';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Hapus webhook ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Coba lagi sebentar lagi.';

  @override
  String get channelMenuOpenChat => 'Buka obrolan';

  @override
  String get channelMenuDuplicateChannel => 'Duplikat saluran';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Saluran baru akan memakai izin yang sama dengan $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Saluran suara baru akan memakai izin, batas pengguna, dan bitrate yang sama dengan $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Pindahkan ke kategori';

  @override
  String get channelMenuNoCategory => 'Tanpa kategori';

  @override
  String get channelMoveCategoryFullTitle => 'Kategori penuh';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Kategori ini sudah berisi jumlah maksimum $maxChannelsPerCategory saluran.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Setel ulang status persetujuan konten dewasa';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Hapus pesanmu di saluran ini?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Ini akan menghapus secara permanen semua pesan yang pernah kamu kirim di saluran ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Hapus pesan saya';

  @override
  String get channelMenuDeletedYourMessages => 'Pesan Anda telah dihapus';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Tidak dapat menghapus pesanmu';

  @override
  String get channelDetailsSystemMessage => 'Pesan sistem';

  @override
  String get channelDetailsTextChannel => 'Saluran teks';

  @override
  String get channelDetailsVoiceChannel => 'Saluran suara';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Tautkan saluran';

  @override
  String get channelDetailsGenericChannel => 'Saluran';

  @override
  String get channelDetailsMutedConversation => 'Percakapan dibisukan';

  @override
  String get channelDetailsUnmutedConversation =>
      'Percakapan dibuka dari senyap';

  @override
  String get channelDetailsMutedChannel => 'Saluran dibisukan';

  @override
  String get channelDetailsUnmutedChannel => 'Saluran dibuka</div>';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Pengaturan notifikasi diperbarui';

  @override
  String get channelDetailsTabMembers => 'Anggota';

  @override
  String get channelDetailsTabPins => 'Sematan';

  @override
  String get channelDetailsActionMute => 'Bisukan';

  @override
  String get channelDetailsActionUnmute => 'Buka suara';

  @override
  String get channelDetailsActionSearch => 'Cari';

  @override
  String get channelDetailsActionMore => 'Lainnya';

  @override
  String get channelDetailsMembersEmptyTitle =>
      'Tidak ada anggota untuk ditampilkan';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Anggota akan muncul di sini setelah data komunitas dimuat.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Kamu tidak dapat melihat anggota';

  @override
  String get memberListPermissionDeniedBody =>
      'Kamu tidak dapat melihat anggota saluran ini di komunitas ini';

  @override
  String get memberListUnavailableTitle => 'Daftar anggota tidak tersedia';

  @override
  String get memberListUnavailableBody =>
      'Daftar anggota sementara tidak tersedia di komunitas ini';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Pin tidak dapat dimuat';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Anggota dengan izin \"Sematkan Pesan\" dapat menyematkan pesan agar dapat dilihat semua orang.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Anda dapat menyematkan pesan dalam percakapan ini agar dapat dilihat semua orang.';

  @override
  String get channelDetailsPinsEndReached => 'Kamu sudah mencapai akhir';

  @override
  String get channelHeaderPinnedMessages => 'Pesan tersemat';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Pesan yang disematkan, belum dibaca';

  @override
  String get channelHeaderMemberList => 'Daftar anggota';

  @override
  String get channelHeaderInbox => 'Kotak masuk';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Pengaturan notifikasi, dibisukan';

  @override
  String get channelHeaderOpenDetails => 'Buka detail saluran';

  @override
  String get channelDetailsSearchTitle => 'Cari';

  @override
  String get channelDetailsSearchHint => 'Cari pesan';

  @override
  String get channelDetailsSearchFilterFrom => 'Dari';

  @override
  String get channelDetailsSearchFilterHas => 'Berisi';

  @override
  String get channelDetailsSearchFilterIn => 'Di';

  @override
  String get channelDetailsSearchFilterMentions => 'Sebutan';

  @override
  String get channelDetailsSearchFilterMore => 'Lainnya';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count channel';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count pengguna';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Pengguna';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel =>
      'Filter berdasarkan saluran';

  @override
  String get channelDetailsSearchChannelsHint => 'Cari saluran';

  @override
  String get channelDetailsSearchChannelsEmpty =>
      'Tidak ada saluran yang ditemukan';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Disematkan';

  @override
  String get channelDetailsSearchPinnedTrue => 'Hanya disematkan';

  @override
  String get channelDetailsSearchPinnedFalse => 'Kecualikan yang disematkan';

  @override
  String get channelDetailsSearchClearFilter => 'Hapus';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Jenis penulis';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Tanggal';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Mode tanggal';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Pilih tanggal';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nama host link';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Nama file berisi';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Ekstensi file';

  @override
  String get channelDetailsSearchContentPoll => 'Polling';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Pesan dengan jajak pendapat';

  @override
  String get channelDetailsSearchContentForward => 'Teruskan';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Pesan diteruskan';

  @override
  String get channelDetailsSearchFilterSort => 'Urutkan';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filter pencarian';

  @override
  String get channelHeaderSearchRecentTitle => 'Pencarian terbaru';

  @override
  String get channelHeaderSearchUsersTitle => 'Pengguna';

  @override
  String get channelHeaderSearchChannelsTitle => 'Saluran';

  @override
  String get channelHeaderSearchValuesTitle => 'Nilai';

  @override
  String get channelHeaderSearchDatesTitle => 'Tanggal';

  @override
  String get channelHeaderSearchDefaultBadge => 'Default';

  @override
  String get channelHeaderSearchClearHistory => 'Hapus';

  @override
  String get channelSearchRemoveRecent => 'Hapus dari pencarian terbaru';

  @override
  String get channelSearchFiltersButton => 'Filter';

  @override
  String get channelSearchFilterMenuTitle => 'Filter hasil';

  @override
  String get channelSearchFilterFromLabel => 'Dari orang tertentu';

  @override
  String get channelSearchFilterMentionsLabel => 'Menyebut orang tertentu';

  @override
  String get channelSearchFilterHasLabel => 'Berisi tautan, file, atau sematan';

  @override
  String get channelSearchFilterInLabel => 'Di saluran tertentu';

  @override
  String get channelSearchFilterDuringLabel => 'Dikirim pada tanggal tertentu';

  @override
  String get channelSearchFilterBeforeLabel =>
      'Dikirim sebelum tanggal tertentu';

  @override
  String get channelSearchFilterAfterLabel =>
      'Dikirim setelah tanggal tertentu';

  @override
  String get channelSearchFilterPinnedLabel => 'Disematkan atau tidak';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Berdasarkan jenis penulis';

  @override
  String get channelSearchDateToday => 'Hari ini';

  @override
  String get channelSearchDateYesterday => 'Kemarin';

  @override
  String get channelSearchTabMessages => 'Pesan';

  @override
  String get channelSearchTabImages => 'Gambar';

  @override
  String get channelSearchTabPins => 'Sematan';

  @override
  String get channelSearchTabLinks => 'Tautan';

  @override
  String get channelSearchTabFiles => 'File';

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
  String get channelHeaderSearchFilterDescFrom => 'pengguna';

  @override
  String get channelHeaderSearchFilterDescMentions => 'pengguna';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'tautan, sematan, gambar, video, suara, file, stiker, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescOn => 'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescIn => 'saluran';

  @override
  String get channelHeaderSearchFilterDescPinned => 'benar atau salah';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'pengguna, bot, atau webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'nama host, contohnya example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'bagian dari nama file lampiran';

  @override
  String get channelHeaderSearchFilterDescFileType => 'ekstensi file, mis. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'stempel waktu atau relevansi';

  @override
  String get channelHeaderSearchFilterDescOrder => 'naik atau turun';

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
      other: '$countString hasil',
      one: '1 hasil',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filter berdasarkan pengguna';

  @override
  String get channelDetailsSearchFilterByContent => 'Filter berdasarkan konten';

  @override
  String get channelDetailsSearchSortBy => 'Urutkan hasil berdasarkan';

  @override
  String get channelDetailsSearchIn => 'Cari di';

  @override
  String get channelDetailsSearchEmptyTitle => 'Cari di percakapan ini';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Masukkan teks, penulis, atau filter konten untuk menemukan pesan.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Pesan sedang diindeks';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Coba lagi segera setelah penelusuran selesai mengindeks cakupan ini.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Tidak ada hasil';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Coba istilah atau filter pencarian yang berbeda.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Kamu';

  @override
  String get channelDetailsSearchUsersHint => 'Cari pengguna';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Ketik untuk mencari anggota';

  @override
  String get channelDetailsSearchUsersEmpty =>
      'Tidak ada pengguna yang ditemukan';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Tidak ada pengguna yang tersedia';

  @override
  String get channelDetailsDone => 'Selesai';

  @override
  String get channelDetailsHasFilterPrompt => 'Tampilkan pesan yang berisi:';

  @override
  String get channelDetailsRetry => 'Coba lagi';

  @override
  String get channelDetailsPinnedMessageTitle => 'Pesan yang disematkan';

  @override
  String get channelDetailsSearchResultTitle => 'Hasil Pencarian';

  @override
  String get channelDetailsJumpToMessage => 'Lompat ke pesan';

  @override
  String get channelDetailsUnpinMessage => 'Lepas sematan pesan';

  @override
  String get channelDetailsCopyMessageLink => 'Salin tautan pesan';

  @override
  String get channelDetailsCopyMessageId => 'Salin ID pesan';

  @override
  String get channelDetailsMessageUnpinned => 'Sematan pesan dilepas';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Komunitas saat ini';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'DM saat ini';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Semua komunitas';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Hanya semua DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Semua DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Hanya DM terbuka';

  @override
  String get channelDetailsSearchScopeOpenDms => 'DM terbuka';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Semua DM + komunitas';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'DM terbuka + komunitas';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Cari hanya di komunitas ini';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Cari hanya di DM ini';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Di semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Hanya di semua DM yang pernah kamu ikuti';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Di semua DM yang pernah kamu ikuti';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Di semua DM yang sedang Anda buka saja';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Di semua DM yang sedang Anda buka';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Di semua DM yang pernah Anda ikuti + semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Di semua DM yang sedang Anda buka + semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchSortNewest => 'Terbaru dulu';

  @override
  String get channelDetailsSearchSortOldest => 'Terlama dulu';

  @override
  String get channelDetailsSearchSortRelevance => 'Paling relevan';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Tampilkan pesan terbaru dulu';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Tampilkan pesan terlama dulu';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Tampilkan pesan paling relevan dulu';

  @override
  String get channelDetailsSearchContentImage => 'Unggah gambar';

  @override
  String get channelDetailsSearchContentVideo => 'Unggahan video';

  @override
  String get channelDetailsSearchContentAudio => 'Unggahan audio';

  @override
  String get channelDetailsSearchContentFile => 'Unggahan file';

  @override
  String get channelDetailsSearchContentLink => 'Tautan';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Pratinjau atau sematan tautan';

  @override
  String get channelDetailsSearchContentSticker => 'Stiker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Hanya file gambar yang diunggah';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Hanya file video yang diunggah';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Hanya file audio yang diunggah';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Lampiran apa pun yang diunggah';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL yang diketik di teks pesan';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Pratinjau tautan dan sematan kaya, bukan unggahan';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Stiker terlampir pada pesan';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count jenis';
  }

  @override
  String get personalNotesTitle => 'Catatan pribadi';

  @override
  String get personalNotesSubtitle =>
      'Ruang pribadimu untuk catatan dan pengingat';

  @override
  String groupDmWelcome(String displayName) {
    return 'Selamat datang di $displayName. Tambahkan teman untuk memulai grup.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Edit grup';

  @override
  String get groupDmWelcomeAddFriends => 'Tambahkan teman ke grup';

  @override
  String get dmGroupInvites => 'Undangan';

  @override
  String get groupDmEditTitle => 'Edit grup';

  @override
  String get groupDmGroupName => 'Nama grup';

  @override
  String get groupDmMyGroup => 'Grup saya';

  @override
  String get groupDmGroupNameMaxLength =>
      'Nama grup tidak boleh lebih dari 100 karakter';

  @override
  String get groupDmGroupIcon => 'Ikon grup';

  @override
  String get groupDmUploadIcon => 'Unggah ikon';

  @override
  String get groupDmChangeIcon => 'Ubah ikon';

  @override
  String get groupDmRemoveIcon => 'Hapus ikon';

  @override
  String get groupDmUpdated => 'Grup diperbarui';

  @override
  String get groupDmUpdateFailed => 'Gagal memperbarui grup. Coba lagi.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Ikon animasi tidak didukung. Gunakan gambar statis.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Ikon animasi tidak didukung';

  @override
  String get groupDmIconFileTooLargeTitle => 'Ukuran file ikon terlalu besar';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'File ikon terlalu besar. Pilih file yang ukurannya kurang dari $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Format ikon tidak didukung';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Jenis file tidak didukung.';

  @override
  String get groupDmInvalidImage => 'Gambar tidak valid';

  @override
  String get groupDmInvalidImageBody => 'Gambar tidak valid. Coba gambar lain.';

  @override
  String get groupDmAddFriends => 'Tambah';

  @override
  String get groupDmOrSendInvite => 'atau kirim undangan ke teman:';

  @override
  String get groupDmGenerateInviteLink => 'Buat tautan undangan';

  @override
  String get groupDmCreateInvite => 'Buat';

  @override
  String get groupDmInviteExpires24Hours =>
      'Undanganmu kedaluwarsa dalam 24 jam';

  @override
  String get groupDmAddFriendFailed =>
      'Tidak dapat menambahkan teman ini ke grup. Silakan coba lagi.';

  @override
  String get groupDmGroupFull =>
      'Grup ini penuh. Keluarkan seseorang sebelum menambahkan orang lain.';

  @override
  String get groupDmRateLimited =>
      'Kamu terlalu cepat. Tunggu sebentar dan coba lagi.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Tidak dapat membuat tautan undangan. Silakan coba lagi.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Gagal membuat tautan undangan. Coba lagi.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Anda tidak punya izin untuk membuat undangan di saluran ini.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Komunitas ini telah mencapai batas undangannya.';

  @override
  String get groupDmCopyInviteFailed => 'Gagal menyalin tautan undangan';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Hanya pemilik grup yang dapat mengelola undangan.';

  @override
  String get groupDmNoInvitesCreated => 'Belum ada undangan yang dibuat';

  @override
  String get groupDmLoadingInvites => 'Memuat undangan...';

  @override
  String get groupDmInvitesLoadFailed => 'Gagal memuat undangan. Coba lagi.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Cabut undangan ini? Tidak dapat dibatalkan.';

  @override
  String get groupDmInviteRevoked => 'Undangan dicabut';

  @override
  String get groupDmRemoveFromGroup => 'Keluarkan dari grup';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Keluarkan $userName dari grup?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Hapus';

  @override
  String get groupDmRemovedFromGroup => 'Dihapus dari grup';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName masih ada di grup. Coba lagi sebentar lagi.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Dibuat oleh $name. Kedaluwarsa dalam $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ini adalah awal dari $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Kirim pesan ke diri Anda sendiri';

  @override
  String channelComposerHint(String channelName) {
    return 'Kirim pesan ke #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Kirim pesan ke @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Kirim pesan ke $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grup pesan';

  @override
  String get composerHint => 'Pesan';

  @override
  String get composerOpenExpressionPicker => 'Buka pemilih ekspresi';

  @override
  String get composerShowKeyboard => 'Tampilkan keyboard';

  @override
  String get composerCloseAttachmentPanel => 'Tutup pemilih lampiran';

  @override
  String get composerSendMessage => 'Kirim pesan';

  @override
  String get chatAttachmentPanelPhotos => 'Foto';

  @override
  String get chatAttachmentPanelFiles => 'File';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Akses pustaka foto diperlukan';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Izinkan akses pustaka foto untuk menelusuri dan melampirkan foto dan video terbaru.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Buka pengaturan';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hanya foto dan video yang Anda pilih untuk dibagikan yang ditampilkan di sini.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Kelola';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', sedang mengirim';

  @override
  String get messageAccessibilityFailedSuffix => ', gagal terkirim';

  @override
  String get messageAccessibilityAttachmentSummary => 'lampiran';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count lampiran';
  }

  @override
  String get messageAccessibilityImageSummary => 'gambar';

  @override
  String get messageAccessibilityVideoSummary => 'video';

  @override
  String get messageAccessibilityAudioSummary => 'file audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'stiker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'file $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'lampiran spoiler';

  @override
  String get messageAccessibilityEmbedSummary => 'sematan';

  @override
  String get messageAccessibilityEmptySummary => 'pesan';

  @override
  String get personalNotesPrivateSpace => 'Ruang pribadimu';

  @override
  String get purgePersonalNotes => 'Hapus catatan pribadi';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Ini akan menghapus permanen setiap pesan dan lampiran di catatan pribadi Anda. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get purgePersonalNotesConfirmButton => 'Hapus';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Pesan $count dihapus dari catatan pribadi';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Catatan pribadi sudah kosong';

  @override
  String get purgePersonalNotesFailed =>
      'Tidak dapat menghapus catatan pribadi';

  @override
  String get userSettingsGroupYourAccount => 'Akun Anda';

  @override
  String get userSettingsGroupBilling => 'Penagihan';

  @override
  String get userSettingsGroupApplication => 'Aplikasi';

  @override
  String get userSettingsGroupDeveloper => 'Pengembang';

  @override
  String get userSettingsGroupStaffOnly => 'Khusus staf';

  @override
  String get userSettingsSearchPlaceholder => 'Cari setelan...';

  @override
  String get userSettingsSearchClear => 'Hapus pencarian';

  @override
  String get userSettingsSearchNoResults =>
      'Tidak ada pengaturan yang ditemukan';

  @override
  String get userSettingsCopyLinkToSection => 'Salin tautan ke bagian';

  @override
  String get userSettingsCopyLinkToPage => 'Salin tautan ke halaman';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Halaman $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Keamanan & Login';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Hadiah';

  @override
  String get giftSettingsClaimAccountTitle => 'Klaim akunmu';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Klaim akun Anda untuk menukarkan atau mengelola kode hadiah Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Tukarkan hadiah';

  @override
  String get giftSettingsRedeemDescription =>
      'Masukkan kode hadiah untuk menukarkan Plutonium ke akun Anda.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Masukkan kode hadiah…';

  @override
  String get giftSettingsRedeemButton => 'Tukarkan';

  @override
  String get giftSettingsRedeemSuccess =>
      'Hadiah berhasil ditukarkan. Nikmati Plutonium Anda.';

  @override
  String get giftSettingsPurchasedTitle => 'Hadiah yang dibeli';

  @override
  String get giftSettingsPurchasedDescription =>
      'Kelola kode hadiah Plutonium yang telah Anda beli. Bagikan URL hadiah kepada seseorang yang spesial atau tukarkan untuk diri Anda sendiri!';

  @override
  String get giftSettingsEmptyTitle => 'Belum ada hadiah';

  @override
  String get giftSettingsEmptyDescription =>
      'Beli hadiah Plutonium dari tab Plutonium untuk dibagikan kepada teman.';

  @override
  String get giftSettingsGoToPlutonium => 'Buka Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'Gagal memuat inventaris hadiah';

  @override
  String get giftSettingsLoadFailedDescription => 'Coba lagi nanti.';

  @override
  String get giftSettingsTryAgain => 'Coba lagi';

  @override
  String get giftSettingsGiftUrl => 'URL hadiah';

  @override
  String get giftSettingsCopy => 'Salin';

  @override
  String get giftSettingsCopied => 'Disalin';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Dibeli $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Ditebus $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Ditebus oleh $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Hadiah ini sudah ditukarkan';

  @override
  String get giftSettingsRedeemForYourself => 'Tukarkan untuk diri sendiri';

  @override
  String get giftSettingsShareWithFriend => 'Bagikan ke teman';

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
  String get premiumMonthly => 'Bulanan';

  @override
  String get premiumYearly => 'Tahunan';

  @override
  String get premiumBuyGift => 'Beli hadiah';

  @override
  String get premiumScrollPrompt =>
      'Gulir ke bawah untuk melihat semua keuntungan yang disertakan dengan Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratis vs Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftBannerOne =>
      'Anda punya kode hadiah baru yang menunggu!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Anda punya $count kode hadiah baru yang menunggu!';
  }

  @override
  String get premiumViewGifts => 'Lihat hadiah';

  @override
  String get premiumReadyToUpgrade => 'Siap upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Siap membeli hadiah?';

  @override
  String get premiumManageSubscription => 'Kelola langganan';

  @override
  String get premiumRedeemGiftCode => 'Tukarkan kode hadiah';

  @override
  String get premiumGiftBadge => 'Hadiah';

  @override
  String get premiumCancelSubscriptionTitle => 'Batalkan langganan?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Kamu tetap mendapat semua keuntungan hingga tanggal perpanjangan berikutnya, lalu ada masa tenggang 3 hari untuk berlangganan lagi dan mempertahankan riwayat langgananmu.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Batalkan langganan';

  @override
  String get premiumPurchaseHistoryTitle => 'Riwayat pembelian';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Tagihan terbaru Anda. Untuk mengubah metode pembayaran langganan Anda, tambahkan atau pilih salah satu di portal penagihan dan jadikan itu default.';

  @override
  String get premiumManagePaymentMethods => 'Kelola metode pembayaran';

  @override
  String get premiumSelfServeRefundButton => 'Kembalikan pembelian terakhir';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dengan membeli, Anda menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan membeli, Anda menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan membeli, Anda menyetujui <privacy>Kebijakan privasi</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dengan membeli, Anda telah menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan membeli, Anda telah menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan membeli, Anda telah menyetujui <privacy>Kebijakan privasi</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>',
      'terms': '<terms>Ketentuan layanan</terms>',
      'other': '<privacy>Kebijakan privasi</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktif hingga $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Akan dibatalkan';

  @override
  String premiumCancelsOn(String date) {
    return 'Dibatalkan pada $date. Manfaat tetap aktif hingga saat itu.';
  }

  @override
  String get premiumReactivateSubscription => 'Aktifkan lagi';

  @override
  String premiumGiftedUntil(String date) {
    return 'Hadiah hingga $date. Tidak diperpanjang secara otomatis.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Waktu gratis Anda telah berakhir. Berlangganan untuk melanjutkan Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Anda akan dikenakan biaya sekarang. Sisa waktu hadiah Anda ditambahkan setelah periode berbayar Anda, jadi tidak ada yang terbuang.';

  @override
  String get premiumComparisonFeatureColumn => 'Fitur';

  @override
  String get premiumDisclaimerRefund =>
      'Pengembalian dana mandiri tersedia dalam 3 hari setelah pembayaran, sekali setiap 30 hari. Mengembalikan dana langganan akan membatalkannya. Pembeli di UE/EEA melepaskan hak penarikan 14 hari saat checkout untuk mengakses konten segera. Gunakan tombol pengembalian dana dalam aplikasi, bukan tolak bayar. Tolak bayar dapat membatasi akunmu secara permanen. Stripe menangani pembayaran dengan aman. Kami tidak pernah melihat nomor kartu lengkapmu.';

  @override
  String get premiumTermsOfService => 'Ketentuan layanan';

  @override
  String get premiumPrivacyPolicy => 'Kebijakan privasi';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Tidak dapat memulai pembayaran';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Terjadi kesalahan saat memulai pembayaran. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumPlanUnavailable =>
      'Paket ini tidak tersedia. Hubungi dukungan.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Paket ini tidak tersedia. Hubungi administrator instance ini.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Harga di versi aplikasi ini sedikit lebih tinggi karena $percent dari setiap pembayaran digunakan untuk biaya distribusinya.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Selesaikan pembayaran';

  @override
  String get premiumCompletePaymentBody =>
      'Anda sekarang diarahkan ke Stripe untuk menyelesaikan pembayaran. Kembali ke Fluxer setelah selesai.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Pilih metode pembayaran';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Bayar dengan Pix otomatis untuk mengotorisasi tagihan berulang langsung dari bank Brasil Anda. Atau pilih gunakan kartu untuk memasukkan kartu kredit di layar Stripe berikutnya.';

  @override
  String get premiumUsePix => 'Gunakan Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Bayar dengan UPI untuk menyiapkan e-mandat yang patuh pada RBI dari bank India Anda. Atau pilih gunakan kartu untuk memasukkan kartu kredit di layar Stripe berikutnya.';

  @override
  String get premiumUseUpi => 'Gunakan UPI';

  @override
  String get premiumUseCard => 'Gunakan kartu';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Tidak dapat membuka portal penagihan';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Terjadi kesalahan saat membuka portal penagihan. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Kamu sudah menjadi Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary sudah mencakup akses permanen, jadi langganan berulang tidak diperlukan. Kamu masih bisa membeli hadiah untuk orang lain.';

  @override
  String get premiumExistingSubscriptionTitle => 'Langganan sudah ada';

  @override
  String get premiumExistingSubscriptionBody =>
      'Kami menemukan langganan Fluxer Plutonium yang sudah ada untuk akun ini. Kelola di portal penagihan aman untuk memperbarui detail pembayaran atau memeriksa status perpanjangan. Jika baru saja membayar, tunggu sebentar dan buka kembali halaman ini.';

  @override
  String get premiumPurchasesDisabledTitle => 'Pembelian tidak tersedia';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Pembelian dinonaktifkan untuk akun ini. Hubungi $supportEmail jika ini terlihat salah.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Pembelian dinonaktifkan untuk akun ini. Hubungi administrator instance ini jika ini terlihat salah.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Klaim akun Anda untuk membeli Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Anda perlu memverifikasi email Anda sebelum dapat membeli Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Komunitas';

  @override
  String get premiumPerkMessageCharacterLimit => 'Batas karakter pesan';

  @override
  String get premiumPerkFileUploadSize => 'Ukuran unggahan file';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Gunakan emoji animasi';

  @override
  String get premiumPerkVideoQuality => 'Kualitas video';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatar & banner profil animasi';

  @override
  String get premiumPerkEarlyAccess => 'Akses awal ke fitur baru';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Hingga 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly atau $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'atau';

  @override
  String get storePlutoniumManageHeading => 'Langgananmu';

  @override
  String get storePlutoniumCompareProfile =>
      'Profil terpisah untuk setiap komunitas';

  @override
  String get storePlutoniumCompareBadge => 'Lencana pelanggan di profil Anda';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Latar belakang panggilan video yang bisa Anda simpan';

  @override
  String get storePlutoniumCompareCommunities =>
      'Komunitas yang bisa Anda ikuti';

  @override
  String get storePlutoniumCompareCharacters => 'Karakter dalam satu pesan';

  @override
  String get storePlutoniumCompareUpload =>
      'File terbesar yang dapat Anda unggah';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Gunakan emoji animasi dalam pesan';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Gunakan emoji dan stiker kustom di komunitas mana pun';

  @override
  String get storePlutoniumCompareAvatar => 'Avatar dan banner profil animasi';

  @override
  String get storePlutoniumCompareThemes => 'Tema kustom untuk aplikasi';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary =>
      'Pelajari lebih lanjut tentang Visionary.';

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
      'Emoji dan stiker kustom di chat mana pun';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profil animasi, lencana, dan nomor 4 digit kustom';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Profil terpisah untuk setiap komunitas';

  @override
  String get storePlutoniumHighlightsMore => 'Dan lainnya';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Diperbarui secara otomatis melalui Google Play sampai Anda membatalkan.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Diperbarui secara otomatis melalui App Store sampai Anda membatalkan.';

  @override
  String get storePlutoniumAppleEula =>
      'Ketentuan Penggunaan standar Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Pulihkan pembelian';

  @override
  String get storePlutoniumRestoreDone =>
      'Langganan Plutonium-mu telah dipulihkan.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Tidak ada langganan Plutonium yang bisa dipulihkan untuk Apple Account ini.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Tidak dapat memulihkan pembelian. Coba lagi sebentar lagi.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Anda sudah memiliki langganan Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account di perangkat ini sudah membayar Plutonium untuk akun Fluxer lain.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium tidak ditambahkan';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store telah mengonfirmasi pembelianmu, tetapi Plutonium tidak dapat ditambahkan ke akun ini. Ketuk \"Pulihkan pembelian\" untuk mencoba lagi, atau hubungi dukungan jika masih tidak berhasil.';

  @override
  String get storePlutoniumWaiting =>
      'Pembelian diterima. Plutonium akan muncul di sini setelah aktif.';

  @override
  String get storePlutoniumApprovalPending =>
      'Pembelianmu sedang menunggu persetujuan. Plutonium akan ditambahkan ke akunmu setelah disetujui.';

  @override
  String get storePlutoniumLoadFailed =>
      'Tidak dapat memuat paket Plutonium. Periksa koneksimu dan coba lagi.';

  @override
  String get storePlutoniumRetry => 'Coba lagi';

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
      'Visionary sudah termasuk akses permanen, jadi langganan berulang tidak diperlukan.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Dasbor Privasi';

  @override
  String get userSettingsNavAuthorizedApps => 'Aplikasi yang diotorisasi';

  @override
  String get userSettingsNavBlockedUsers => 'Pengguna yang diblokir';

  @override
  String get userSettingsNavLinkedDevices => 'Perangkat tertaut';

  @override
  String get userSettingsNavConnections => 'Koneksi';

  @override
  String get userSettingsNavLookAndFeel => 'Tampilan & Nuansa';

  @override
  String get userSettingsNavAccessibility => 'Aksesibilitas';

  @override
  String get userSettingsNavChat => 'Obrolan';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio & video';

  @override
  String get userSettingsNavShortcuts => 'Pintasan';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Atur mikrofon, speaker, dan pemrosesan suara Anda.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Atur kualitas kamera dan berbagi layar Anda.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Perilaku saat panggilan';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kontrol permintaan konfirmasi selama panggilan suara dan video.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Perangkat input';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Perangkat output';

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
  String get audioAndVideoDefaultDeviceLabel => 'Default';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Gunakan speaker';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Saat nonaktif, audio akan diputar melalui earpiece atau headphone yang terhubung.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volume input';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volume output';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Pemrosesan suara';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Suara terfokus';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Direkomendasikan. Membersihkan mikrofonmu agar suara lebih jernih.';

  @override
  String get audioAndVideoDirectInputLabel => 'Input langsung';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Mengirim audiomu tanpa perubahan. Paling cocok jika kamu menggunakan perangkat lunak audio eksternal.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Kustom';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Sesuaikan sendiri setiap pengaturan: peredam bising, pembatalan gema, dan penguatan.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Peredam bising';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Tidak ada';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Pembatalan gema';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Kontrol penguatan otomatis';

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
  String get audioAndVideoMicTestSectionTitle => 'Tes mikrofon';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mulai tes mikrofon';

  @override
  String get audioAndVideoMicTestStopLabel => 'Hentikan tes mikrofon';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Cerminkan kamera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kualitas kamera';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kualitas berbagi layar';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Laju bingkai';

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
      'Jangan tanya saat menyembunyikan kamera saya';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Jangan tanya saat menyembunyikan berbagi layar saya';

  @override
  String get userSettingsNavNotifications => 'Notifikasi';

  @override
  String get notificationsGeneralSectionTitle => 'Umum';

  @override
  String get notificationsEnableNotificationsLabel => 'Aktifkan notifikasi';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Dapatkan notifikasi saat kamu menerima pesan. Kamu mungkin perlu mengizinkan notifikasi untuk $productName di pengaturan perangkatmu. Untuk kontrol per saluran/per komunitas, buka pengaturan notifikasi dari menu komunitas.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Aktifkan notifikasi desktop';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Menggunakan pusat notifikasi OS. Untuk kontrol per-saluran/per-komunitas, klik kanan ikon komunitas dan buka pengaturan notifikasi.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Batas waktu tidak aktif untuk notifikasi push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName menghindari pengiriman notifikasi push ke perangkat selulermu saat kamu sedang di depan komputer. Pilih berapa lama kamu harus tidak aktif di desktop sebelum menerima notifikasi push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute menit';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Preferensi sebutan';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferensi sebutan balasan';

  @override
  String get notificationsMentionNoPreferenceName => 'Tidak ada preferensi';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => 'Pakai @sebutan';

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
  String get notificationsMentionPreferNoMentionName => 'Tanpa @sebutan';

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
  String get notificationsTtsSectionTitle => 'Notifikasi teks ke suara';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Aktifkan pemutaran suara /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Biarkan /tts membacakan pesanmu. Menonaktifkan pengaturan ini akan membuat perintah tersebut menjadi teks biasa.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Sesuaikan kecepatan pemutaran di ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Aksesibilitas';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'Narasi pesan otomatis';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Mengubah konten masuk menjadi ucapan, terlepas dari apakah konten tersebut berasal dari /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Setiap saluran';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Biarkan setiap pesan masuk dibacakan, terlepas dari saluran mana yang sedang dibuka.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Hanya saluran aktif';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Hanya menarasikan saluran yang sedang kamu lihat. Narasi akan mengikuti kamu saat berpindah saluran.';

  @override
  String get notificationsTtsModeNeverName => 'Tidak pernah otomatis';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Tetap diam kecuali seseorang menjalankan /tts secara manual.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Ucapkan semua pesan dengan lantang';

  @override
  String get notificationsSoundsSectionTitle => 'Suara';

  @override
  String get notificationsMasterVolumeLabel => 'Volume utama';

  @override
  String get notificationsMasterVolumeDescription =>
      'Mengatur level untuk setiap efek suara. Penggantian per suara mengabaikan ini.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Setel ulang ke volume default';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Nonaktifkan semua suara notifikasi';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Pengaturan suara notifikasimu yang sudah ada akan dipertahankan.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Tampilkan lebih banyak efek suara';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Tampilkan lebih sedikit efek suara';

  @override
  String get notificationsPreviewSound => 'Pratinjau suara';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume per suara';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Atur volume khusus untuk masing-masing suara. Suara yang tidak memiliki pengaturan khusus akan mengikuti volume utama.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Jumlah pengaturan volume suara khusus yang aktif: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Mengikuti master • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Setel ulang $label ke volume utama';
  }

  @override
  String get notificationsResetAllOverrides => 'Setel ulang semua penggantian';

  @override
  String notificationsMuteSound(String label) {
    return 'Bisukan $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Bunyikan $label';
  }

  @override
  String get notificationsSoundMessage => 'Notifikasi pesan komunitas';

  @override
  String get notificationsSoundDirectMessage => 'Notifikasi pesan langsung';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifikasi pesan saluran saat ini';

  @override
  String get notificationsSoundMute => 'Bisukan mikrofon';

  @override
  String get notificationsSoundUnmute => 'Aktifkan mikrofon';

  @override
  String get notificationsSoundDeaf => 'Bisukan suara masuk';

  @override
  String get notificationsSoundUndeaf => 'Aktifkan suara masuk';

  @override
  String get notificationsSoundUserJoin => 'Pengguna bergabung ke saluran';

  @override
  String get notificationsSoundUserLeave => 'Pengguna meninggalkan saluran';

  @override
  String get notificationsSoundUserMove => 'Pengguna memindahkan saluran';

  @override
  String get notificationsSoundViewerJoin => 'Penonton bergabung ke siaran';

  @override
  String get notificationsSoundViewerLeave => 'Penonton meninggalkan siaran';

  @override
  String get notificationsSoundVoiceDisconnect => 'Panggilan suara terputus';

  @override
  String get notificationsSoundIncomingRing => 'Panggilan masuk';

  @override
  String get notificationsSoundCameraOn => 'Kamera aktif';

  @override
  String get notificationsSoundCameraOff => 'Kamera mati';

  @override
  String get notificationsSoundScreenShareStart => 'Berbagi layar dimulai';

  @override
  String get notificationsSoundScreenShareStop => 'Berbagi layar berhenti';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Tidak dapat memperbarui batas waktu notifikasi push. Coba lagi.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Tidak dapat memperbarui preferensi sebutan. Coba lagi.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifikasi diblokir';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Tidak dapat mengaktifkan notifikasi. Izinkan izin notifikasi untuk melanjutkan.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Penyedia push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Belum dipilih';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Pilih distributor';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Ubah distributor push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Gateway';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Relai Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Digunakan';

  @override
  String get notificationsPushDeliveryRelayOff => 'Nonaktif';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Tidak digunakan';

  @override
  String get notificationsPushRelaySectionTitle => 'Relai notifikasi push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider hanya mengirim notifikasi push lewat layanannya sendiri, jadi notifikasi untuk perangkat ini melewati relai Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Gunakan relai push Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Menonaktifkan ini menghapus pendaftaran push perangkat ini, sehingga perangkat berhenti menerima notifikasi push.';

  @override
  String get pushRelayConsentTitle => 'Relai notifikasi push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider hanya mengirim notifikasi push lewat layanannya sendiri, jadi notifikasi untuk perangkat ini melewati relai Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Setujui ';

  @override
  String get pushRelayConsentNoticeLink => 'pemberitahuan privasi relai push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' untuk mengaktifkan notifikasi push di perangkat ini. Kamu hanya perlu menyetujui sekali per perangkat.';

  @override
  String get pushRelayConsentAgree => 'Setujui dan lanjutkan';

  @override
  String get pushRelayConsentDecline => 'Nanti saja';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Bahasa & Waktu';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Bahasa antarmuka';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Pilih bahasa yang digunakan di seluruh aplikasi';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format waktu';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Pilih cara waktu ditampilkan di seluruh aplikasi';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Pilihan format waktu';

  @override
  String get languageAndTimeTimeFormatAuto => 'Otomatis';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 jam';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 jam';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Format waktu bahasa aplikasi: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Format waktu sistem: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Gunakan lokal sistem untuk format waktu';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Gagal memperbarui format waktu';

  @override
  String get userSettingsNavDefaultApps => 'Aplikasi Default';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Peramban Web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Pilih peramban yang terbuka saat Anda mengetuk tautan.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jika sebuah aplikasi terinstal untuk sebuah situs, tautan akan dibuka di aplikasi tersebut terlebih dahulu.';

  @override
  String get defaultAppsWebBrowserInApp => 'Peramban dalam aplikasi';

  @override
  String get defaultAppsWebBrowserExternal => 'Peramban eksternal';

  @override
  String get userSettingsNavAppIcon => 'Ikon aplikasi';

  @override
  String get appIconSectionTitle => 'Ikon aplikasi';

  @override
  String get appIconSectionDescription =>
      'Pilih ikon yang muncul di layar utama Anda.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Pilih ikon yang muncul di layar utama Anda. Mengganti ikon akan memulai ulang aplikasi.';

  @override
  String get appIconAndroidChangeTitle => 'Ganti ikon aplikasi?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer akan dimulai ulang untuk menerapkan ikon layar utama yang baru.';

  @override
  String get appIconAndroidChangeConfirm => 'Ubah ikon';

  @override
  String get appIconOptionDefault => 'Default';

  @override
  String get appIconOptionStarfield => 'Bidang bintang';

  @override
  String get appIconOptionSweden => 'Swedia';

  @override
  String get appIconOptionGreyscale => 'Abu-abu';

  @override
  String get appIconOptionRainbow => 'Pelangi';

  @override
  String get appIconOptionWaves => 'Gelombang';

  @override
  String get appIconOptionChromaticAberration => 'Aberasi kromatik';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalis';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalis abu-abu';

  @override
  String get appIconUnsupported =>
      'Mengganti ikon aplikasi tidak tersedia di perangkat ini.';

  @override
  String get userSettingsNavAdvanced => 'Lanjutan';

  @override
  String get advancedPerformanceReportingTitle => 'Pelaporan performa';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Bantu Fluxer memperbaiki bug di aplikasi ini dengan membagikan data crash dan performa. Fitur ini nonaktif secara default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Kirim laporan kerusakan dan performa';

  @override
  String get advancedCrashReportingDescription =>
      'Laporan dikirim ke pelacak error Fluxer, bahkan saat Anda masuk ke instance lain. Laporan ditautkan ke ID acak untuk instalasi ini dan tidak menyertakan ID akun Anda, nama instance, atau isi pesan.';

  @override
  String get observabilityReportingConsentTitle => 'Bantu perbaiki crash';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer tertutup secara tiba-tiba. Mengirim laporan crash membantu kami menemukan dan memperbaiki masalahnya lebih cepat.';

  @override
  String get observabilityReportingConsentBody =>
      'Laporan mencakup log crash, error, data performa, waktu permintaan jaringan, serta layar dan ketukan yang menyebabkan masalah, yang ditautkan ke ID acak untuk instalasi ini. Laporan tidak pernah menyertakan isi pesan, dan hanya dikirim ke pelacak error milik Fluxer sendiri. Kamu bisa menonaktifkan ini kapan saja.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Untuk mengaktifkannya nanti, buka Pengaturan → Lanjutan → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Kirim laporan crash';

  @override
  String get observabilityReportingConsentDecline => 'Jangan tanya lagi';

  @override
  String get observabilityReportingConsentNotNow => 'Nanti saja';

  @override
  String get advancedSettingsConfigure => 'Konfigurasi';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privasi';

  @override
  String get advancedSettingsCategoryAppearance => 'Tampilan';

  @override
  String get advancedSettingsCategoryAccessibility => 'Aksesibilitas';

  @override
  String get advancedSettingsCategoryChat => 'Obrolan';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Suara';

  @override
  String get advancedSettingsCategoryDeveloper => 'Pengembang';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Aktifkan pemilihan teks';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Izinkan memilih teks di aplikasi';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Aktifkan thumbnail saat menggeser video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Gambar mini atau bingkai langsung saat menggeser video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Umpan balik haptik';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Umpan balik getaran untuk ketukan dan tindakan. Tidak akan disinkronkan di seluruh perangkat.';

  @override
  String get advancedSettingShowNekoLabel => 'Tampilkan Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kucing Neko yang mengejar kursormu';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Tampilkan Neko di input chat Anda';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animasi zoom splash';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Perkecil logo saat keluar dari layar pembuka';

  @override
  String get advancedSettingSplashQuotesLabel => 'Kutipan layar pembuka';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Tampilkan kutipan acak di layar pembuka. Tidak disinkronkan ke perangkat lain.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Petunjuk keyboard';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Petunjuk pintasan keyboard di tooltip';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Perilaku bergabung ke saluran suara';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Konfirmasi atau klik dua kali untuk bergabung dengan saluran suara komunitas';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Wajibkan klik ganda untuk bergabung ke saluran suara';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Konfirmasi sebelum bergabung ke saluran suara';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Kirim GIF secara otomatis saat dipilih';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Kirim GIF secara otomatis dari pemilih tanpa konfirmasi';

  @override
  String get advancedSettingMediaButtonsLabel => 'Tombol media';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Sesuaikan tombol dan indikator mana yang muncul pada lampiran dan sematan';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Unggah lampiran sebelum mengirim';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Mulai unggah lampiran segera setelah ditambahkan ke kotak pesan';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Hapus parameter pelacakan dari URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Hapus parameter pelacakan secara otomatis dari URL di pesan yang kamu kirim';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Percayai semua tautan eksternal';

  @override
  String get advancedSettingSearchEnginesLabel => 'Mesin pencari';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigurasi mesin pencari yang digunakan dari teks yang dipilih';

  @override
  String get advancedSettingTranslatorsLabel => 'Penerjemah';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigurasi penyedia terjemahan yang digunakan dari teks yang dipilih';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Pencarian gambar terbalik';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Penyedia pencarian gambar terbalik';

  @override
  String get advancedSettingMessageActionBarLabel => 'Bilah tindakan pesan';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Sesuaikan bilah tindakan yang muncul saat mengarahkan kursor ke pesan';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Pilih apa yang muncul saat kamu mengetik titik dua di input pesan';

  @override
  String get advancedSettingInputButtonsLabel => 'Tombol input pesan';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Pilih tombol mana yang ditampilkan di input pesan';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Gulir ke bawah saat mengirim pesan';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Pilih cara obrolan bergulir setelah kamu mengirim pesan';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Lewati konfirmasi \"Tandai semua sudah dibaca\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Langsung tandai semua saluran kotak masuk yang belum dibaca sebagai sudah dibaca, tanpa meminta konfirmasi';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Sembunyikan saluran yang dibisukan secara default';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Sembunyikan saluran yang kamu bisukan dari bilah sisi komunitas';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Tampilkan indikator GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Tampilkan indikator kedaluwarsa lampiran';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Tampilkan tombol hapus';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Tampilkan tombol unduh';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Tampilkan tombol sembunyikan sematan';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Tampilkan bilah tindakan pesan';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Tampilkan hanya tombol lainnya';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Tampilkan reaksi cepat';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Aktifkan Shift untuk memperluas';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Tampilkan emoji default di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Tampilkan emoji kustom di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Tampilkan stiker di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Tampilkan tombol GIF';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Tampilkan tombol stiker';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Tampilkan tombol emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Tampilkan tombol kirim';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Tampilkan peringatan perangkat baru';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Tanya saat ada perangkat audio baru';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Kontrol volume koneksi';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Tampilkan penggeser volume peserta per perangkat di menu suara';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Perilaku pratinjau berbagi layar';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Pratinjau, pop-out, dan perilaku gambar mini streaming';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec berbagi layar';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec video untuk berbagi layar';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Otomatis (disarankan)';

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
      'Jeda pratinjau berbagi layar saya di latar belakang';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Sembunyikan gambar mini pratinjau streaming saya';

  @override
  String get advancedSettingDeveloperModeLabel => 'Aktifkan mode pengembang';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Aktifkan mode pengembang';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Mesin pencari default';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Pilih mesin pencari yang digunakan secara default saat mencari teks yang dipilih.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'Mesin pencari bawaan';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Aktifkan atau nonaktifkan mesin pencari bawaan. Mesin yang diaktifkan akan muncul di menu konteks pesan saat teks dipilih.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Mesin pencari khusus';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Tambahkan mesin pencari Anda sendiri dengan pola URL kustom. Gunakan \'$query\' sebagai placeholder untuk teks pencarian.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Tambah mesin pencari';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktifkan setidaknya satu mesin pencari di bawah.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Hapus mesin pencari';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Penerjemah default';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Pilih penerjemah yang digunakan secara default saat menerjemahkan teks yang dipilih.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Penerjemah bawaan';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Aktifkan atau nonaktifkan penerjemah bawaan. Penerjemah yang diaktifkan akan muncul di menu konteks pesan saat teks dipilih.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Penerjemah khusus';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Tambahkan penerjemah Anda sendiri dengan pola URL kustom. Gunakan \'$query\' sebagai placeholder untuk teks yang akan diterjemahkan.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Tambah penerjemah';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktifkan setidaknya satu penerjemah di bawah.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Hapus penerjemah';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Pencarian gambar terbalik default';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Pilih layanan pencarian gambar terbalik yang digunakan secara default saat mencari gambar.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Pencarian gambar terbalik bawaan';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Aktifkan atau nonaktifkan penyedia pencarian gambar terbalik bawaan. Penyedia yang aktif muncul di opsi gambar.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Pencarian gambar terbalik khusus';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Tambahkan penyedia pencarian gambar terbalik Anda sendiri dengan pola URL kustom. Gunakan \'$url\' sebagai placeholder untuk URL gambar.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Tambahkan pencarian gambar terbalik';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Cari dengan $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Terjemahkan dengan $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktifkan setidaknya satu penyedia pencarian gambar terbalik di bawah.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Hapus pencarian gambar terbalik';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Tambah mesin pencari';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Edit mesin pencari';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Tambahkan penyedia terjemahan';

  @override
  String get advancedSettingEditTranslatorTitle => 'Edit penyedia terjemahan';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Tambahkan mesin pencari gambar terbalik';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Edit mesin pencari gambar terbalik';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nama';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Pola URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mesin pencari saya';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Penerjemah saya';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Pencarian gambar terbalik saya';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gunakan \'$query\' tempat teks penelusuran akan disisipkan.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Gunakan \'$query\' tempat teks yang akan diterjemahkan harus disisipkan.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Gunakan \'$url\' tempat URL gambar akan disisipkan.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Nama wajib diisi.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Pola URL wajib diisi.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Pola URL harus berisi placeholder \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Pola URL harus berisi placeholder \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Pola URL harus berupa URL yang valid.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Tambah';

  @override
  String get advancedSettingEditSearchProviderAction => 'Edit';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Hapus';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Yakin Anda ingin menghapus $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikasi';

  @override
  String get userSettingsNavAppLogs => 'Log Aplikasi';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Kebijakan privasi aplikasi Fluxer';

  @override
  String get userSettingsTitle => 'Pengaturan';

  @override
  String get userSettingsCopyAppInfo => 'Salin info aplikasi';

  @override
  String get userSettingsNavDeveloperTools => 'Alat pengembang';

  @override
  String get userSettingsNavLimitsConfig => 'Konfigurasi Batas';

  @override
  String get userSettingsNavFeatureFlags => 'Fitur';

  @override
  String get userSettingsNavHelp => 'Bantuan dan dukungan';

  @override
  String get userSettingsNavWhatsNew => 'Yang baru';

  @override
  String get userSettingsJoinFluxerLabs => 'Gabung Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Beri masukan';

  @override
  String get userSettingsNavAppLicenses => 'Lisensi Aplikasi';

  @override
  String get userSettingsAppLicensesDescription =>
      'Perangkat lunak sumber terbuka yang digunakan oleh aplikasi ini. Aplikasi ini dibuat dengan Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Lisensi aplikasi tidak dapat dimuat.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisensi',
      one: '1 lisensi',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Keluar';

  @override
  String get userSettingsLogOutConfirmTitle => 'Keluar?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Kamu dapat masuk kembali kapan saja.';

  @override
  String get quickSwitcherTabSearch => 'Cari';

  @override
  String get quickSwitcherTabFriends => 'Teman';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Cari saluran, orang, atau komunitas';

  @override
  String get quickSwitcherSearchFriends => 'Cari teman';

  @override
  String get quickSwitcherNoMatchesFound => 'Tidak ada yang cocok';

  @override
  String get quickSwitcherEmptyHint =>
      'Coba nama lain atau gunakan awalan @ / # / ! / * untuk memfilter hasil.';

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
  String get quickSwitcherSectionPeople => 'Orang';

  @override
  String get quickSwitcherSectionTextChannels => 'Saluran teks';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Saluran suara';

  @override
  String get quickSwitcherSectionCommunities => 'Komunitas';

  @override
  String get quickSwitcherHomeLabel => 'Beranda';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Pesan langsung';

  @override
  String get quickSwitcherUserSettingsLabel => 'Pengaturan pengguna';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifikasi';

  @override
  String get quickSwitcherBookmarksLabel => 'Bookmark';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Hapus bookmark';

  @override
  String get savedMessagesAddedToast => 'Ditambahkan ke bookmark';

  @override
  String get savedMessagesRemovedToast => 'Dihapus dari bookmark';

  @override
  String get quickSwitcherMentionsLabel => 'Sebutan';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Belum ada teman';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Tambahkan teman untuk memulai.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Tidak ada teman yang cocok dengan pencarian itu';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Coba nama lain.';

  @override
  String get uiClose => 'Tutup';

  @override
  String get chatJumpToBottom => 'Lompat ke bawah';

  @override
  String get chatUnreadDividerNew => 'Baru';

  @override
  String get uiConfirm => 'Konfirmasi';

  @override
  String get uiUnderstood => 'Mengerti';

  @override
  String get uiLoading => 'Memuat';

  @override
  String get uiSearch => 'Cari';

  @override
  String get uiStartCall => 'Mulai panggilan';

  @override
  String get uiStartVideoCall => 'Mulai panggilan video';

  @override
  String get uiPlay => 'Putar';

  @override
  String get uiPause => 'Jeda';

  @override
  String get uiDownload => 'Unduh';

  @override
  String get uiMoreActions => 'Tindakan lainnya';

  @override
  String get uiUnsavedChanges => 'Perubahan belum disimpan';

  @override
  String get uiReset => 'Setel ulang';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Buka pemilih warna';

  @override
  String get uiSelectPlaceholder => 'Pilih';

  @override
  String get uiSearchPlaceholder => 'Cari';

  @override
  String get uiNoOptionsFound => 'Tidak ada opsi yang ditemukan';

  @override
  String get uiDismissNotification => 'Tutup notifikasi';

  @override
  String get uiColorPickerTitle => 'Pemilih warna';

  @override
  String get mentionConfirmTitle => 'Sebut semua orang?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Ini akan memberi tahu $count anggota. Lanjutkan?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Ini akan memberi tahu $count anggota yang sedang online. Lanjutkan?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Ini akan memberi tahu $count anggota dengan peran $roleName. Lanjutkan?';
  }

  @override
  String get mentionConfirmButton => 'Sebut';

  @override
  String get composerEmojiUnavailable =>
      'Anda tidak dapat menggunakan emoji itu di sini.';

  @override
  String get instanceUrlLabel => 'URL Instance';

  @override
  String get instanceUrlPlaceholder =>
      'Masukkan URL instance (contoh: fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Gunakan fluxer.com untuk instance resmi, atau URL persis dari instance yang di-host sendiri.';

  @override
  String get resetToDefaultInstance => 'Atur ulang ke Fluxer';

  @override
  String get instanceConnect => 'Sambungkan';

  @override
  String get instanceConnecting => 'Menyambungkan…';

  @override
  String get instanceConnectFailed => 'Gagal terhubung ke instance';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Tidak dapat terhubung ke $domain. Coba lagi.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Tidak dapat membaca konfigurasi instance ini. Periksa alamatnya lalu coba lagi.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Versi instance ini sudah terlalu lama untuk aplikasi ini. Minta pengelola $domain untuk memperbarui Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain menjalankan versi Fluxer yang lebih baru daripada aplikasi ini. Perbarui aplikasi, lalu coba lagi.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain tidak menggunakan koneksi aman (https). Fluxer hanya terhubung melalui http ke instance di jaringan lokalmu.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Tidak dapat menggunakan instance ini';

  @override
  String get instanceCompatibilityRetry => 'Coba lagi';

  @override
  String get instanceCompatibilityUpdateApp => 'Perbarui aplikasi';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Periksa halaman status untuk info terbaru.';

  @override
  String get instanceCompatibilityStatusPageLink => 'halaman status';

  @override
  String get recentInstances => 'Instance terbaru';

  @override
  String removeRecentInstance(String domain) {
    return 'Hapus $domain dari instance terbaru';
  }

  @override
  String get instanceSheetTitle => 'Hubungkan ke instance';

  @override
  String get changeInstance => 'Ubah';

  @override
  String get instanceConnectionRequired => 'Hubungkan ke instance untuk masuk';

  @override
  String get guildNavbarDirectMessages => 'Pesan langsung';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Jelajahi komunitas';

  @override
  String get discoveryExplore => 'Jelajahi';

  @override
  String get discoveryExplorePublicCommunities => 'Jelajahi komunitas publik';

  @override
  String get discoveryListingSubheading =>
      'Ingin mendaftarkan komunitas Anda di sini? Ajukan jika Anda memenuhi persyaratan di pengaturan komunitas Anda > Jelajahi.';

  @override
  String get discoverySearchCommunities => 'Cari komunitas';

  @override
  String get discoveryFilterByLanguage => 'Filter berdasarkan bahasa';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Semua bahasa';

  @override
  String get discoveryAllCategories => 'Semua';

  @override
  String get discoveryCategoryGaming => 'Game';

  @override
  String get discoveryCategoryMusic => 'Musik';

  @override
  String get discoveryCategoryEntertainment => 'Hiburan';

  @override
  String get discoveryCategoryEducation => 'Edukasi';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Sains & teknologi';

  @override
  String get discoveryCategoryContentCreator => 'Kreator konten';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime & manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Film & TV';

  @override
  String get discoveryCategoryOther => 'Lainnya';

  @override
  String get discoveryNoCommunitiesMatch => 'Tidak ada komunitas yang cocok.';

  @override
  String get discoveryJoinCommunity => 'Gabung komunitas';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Sudah bergabung';

  @override
  String discoveryOnlineCount(String count) {
    return '$count online';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString anggota',
      one: '1 anggota',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Tidak ada deskripsi.';

  @override
  String get discoveryCommunities => 'Komunitas';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Tidak dapat bergabung dengan komunitas ini';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Terjadi kesalahan. Silakan coba lagi sebentar lagi.';

  @override
  String get discoveryJoinErrorFullTitle => 'Komunitas ini sudah penuh';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Komunitas ini telah mencapai batas anggotanya, jadi kamu tidak bisa bergabung sekarang.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Kamu sudah mencapai batas komunitas';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Kamu sudah bergabung dengan jumlah maksimum komunitas. Keluar dari salah satunya lalu coba lagi.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Kamu tidak dapat bergabung dengan komunitas ini';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Kamu telah diblokir dari komunitas ini.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Komunitas ini tidak lagi tersedia';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Mungkin komunitas ini sudah keluar dari Jelajahi atau tidak lagi menerima anggota baru. Segarkan halaman dan kamu tidak akan melihatnya lagi.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Kamu terlalu cepat';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Harap tunggu sebentar dan coba lagi.';

  @override
  String get guildNavbarAddCommunity => 'Tambahkan komunitas';

  @override
  String get guildNavbarHelp => 'Bantuan';

  @override
  String get scrollIndicatorNew => 'Baru';

  @override
  String get scrollIndicatorNewMessages => 'Pesan baru';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Ciutkan $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'dipilih';

  @override
  String get guildNavbarGuildUnread => 'belum dibaca';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sebutan',
      one: '1 sebutan',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'dibisukan';

  @override
  String get authShowPassword => 'Tampilkan kata sandi';

  @override
  String get authHidePassword => 'Sembunyikan kata sandi';

  @override
  String get authCheckStillWorking => 'Masih dikerjakan…';

  @override
  String get authVerificationFailed =>
      'Verifikasi tidak dapat diselesaikan. Coba lagi.';

  @override
  String get chatLoadingMessages => 'Memuat pesan';

  @override
  String get friendsMessageFriend => 'Pesan';

  @override
  String get friendsFriendActions => 'Tindakan teman';

  @override
  String get friendsAcceptRequest => 'Terima permintaan pertemanan';

  @override
  String get friendsDeclineRequest => 'Tolak permintaan pertemanan';

  @override
  String get friendsCancelRequest => 'Batalkan permintaan pertemanan';

  @override
  String get friendsOpenInbox => 'Kotak masuk';

  @override
  String get friendsPageTitle => 'Teman saya';

  @override
  String get friendsActiveNowTitle => 'Aktif sekarang';

  @override
  String get friendsActiveNowEmptyTitle => 'Lagi sepi nih...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Saat teman-teman aktif di saluran suara, aktivitas mereka akan muncul di sini.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Semua';

  @override
  String get friendsTabPending => 'Tertunda';

  @override
  String get friendsTabBlocked => 'Diblokir';

  @override
  String get friendsSearchOnline => 'Cari teman online';

  @override
  String get friendsSearchAll => 'Cari teman';

  @override
  String get friendsSearchPending => 'Cari permintaan tertunda';

  @override
  String get friendsSearchBlocked => 'Cari pengguna yang diblokir';

  @override
  String get friendsEmptySearchTitle =>
      'Tidak ada teman yang cocok dengan pencarian itu';

  @override
  String get friendsEmptySearchBody => 'Coba nama lain atau periksa ejaanmu.';

  @override
  String get friendsEmptyOnlineTitle => 'Tidak ada teman yang online';

  @override
  String get friendsEmptyOnlineBody =>
      'Saat mereka online, mereka akan muncul di sini.';

  @override
  String get friendsEmptyAllTitle => 'Belum ada teman';

  @override
  String get friendsEmptyAllBody =>
      'Ke mana pun kita pergi, kita butuh lebih banyak teman.';

  @override
  String get friendsEmptyPendingTitle => 'Tidak ada permintaan tertunda';

  @override
  String get friendsEmptyPendingBody =>
      'Permintaan pertemanan tertunda akan muncul di sini.';

  @override
  String get friendsEmptyBlockedBody => 'Kamu belum memblokir siapa pun.';

  @override
  String get friendsOutgoingStatus => 'Permintaan pertemanan keluar';

  @override
  String get friendsBlockedStatus => 'Diblokir';

  @override
  String get profileRemoveFriend => 'Hapus teman';

  @override
  String get profileUnblockUser => 'Buka blokir pengguna';

  @override
  String get profileAcceptFriendRequest => 'Terima permintaan pertemanan';

  @override
  String get profileCancelFriendRequest => 'Batalkan permintaan pertemanan';

  @override
  String get profileSendFriendRequest => 'Tambah teman';

  @override
  String get accountOverflowMenu => 'Opsi akun';

  @override
  String get navHome => 'Beranda';

  @override
  String get navNotifications => 'Notifikasi';

  @override
  String get navYou => 'Kamu';

  @override
  String get guildFolderSettingsTitle => 'Pengaturan folder';

  @override
  String get guildFolderNameLabel => 'Nama folder';

  @override
  String get guildFolderColorLabel => 'Warna folder';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Tampilkan ikon saat diciutkan';

  @override
  String get guildFolderIconLabel => 'Ikon folder';

  @override
  String get guildFolderDelete => 'Hapus folder';

  @override
  String get guildFolderIconFolder => 'Folder';

  @override
  String get guildFolderIconStar => 'Bintang';

  @override
  String get guildFolderIconHeart => 'Hati';

  @override
  String get guildFolderIconBookmark => 'Penanda';

  @override
  String get guildFolderIconGameController => 'Pengontrol game';

  @override
  String get guildFolderIconShield => 'Perisai';

  @override
  String get guildFolderIconMusicNote => 'Not musik';

  @override
  String get guildFolderMarkAsRead => 'Tandai folder sebagai sudah dibaca';

  @override
  String get guildBulkMuteCommunities => 'Bisukan komunitas';

  @override
  String get guildBulkUnmuteCommunities => 'Bunyikan komunitas';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Pengaturan notifikasi komunitas';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Pengaturan privasi komunitas';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Izinkan @everyone dan @here';

  @override
  String get guildBulkAllowRoleMentions => 'Izinkan sebutan peran';

  @override
  String get guildBulkEnableMobilePush => 'Aktifkan notifikasi push seluler';

  @override
  String get guildBulkDisableMobilePush =>
      'Nonaktifkan notifikasi push seluler';

  @override
  String get guildBulkAllowDirectMessages => 'Izinkan pesan langsung';

  @override
  String get guildBulkBlockDirectMessages => 'Blokir pesan langsung';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Izinkan pesan langsung dari bot';

  @override
  String get guildBulkBlockBotDirectMessages => 'Blokir pesan langsung bot';

  @override
  String get guildNavbarGroupDm => 'DM grup';

  @override
  String get guildNavbarCreateChannel => 'Buat saluran';

  @override
  String get guildNavbarChannelType => 'Jenis saluran';

  @override
  String get guildNavbarTextChannel => 'Saluran teks';

  @override
  String get guildNavbarTextChannelDescription =>
      'Kirim pesan, gambar, GIF, dan emoji';

  @override
  String get guildNavbarVoiceChannel => 'Saluran suara';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Ngobrol bareng pakai suara, video, dan berbagi layar';

  @override
  String get guildNavbarLinkChannel => 'Tautkan Saluran';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Akses cepat ke situs web atau sumber daya eksternal';

  @override
  String get guildNavbarNameLabel => 'Nama';

  @override
  String get guildNavbarNewChannelHint => 'saluran-baru';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Pilih jenis saluran';

  @override
  String get guildNavbarPrivateChannel => 'Saluran pribadi';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Hanya anggota dan peran yang dipilih yang dapat melihat saluran ini.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Tambahkan anggota atau peran';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Cari anggota atau peran';

  @override
  String get guildNavbarCreateCategory => 'Buat kategori';

  @override
  String get guildNavbarNewCategoryHint => 'Kategori baru';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Undang teman ke $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Penerima akan dibawa ke #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Cari teman';

  @override
  String get guildNavbarNoFriendsYet => 'Belum ada teman';

  @override
  String get guildNavbarNoResults => 'Tidak ada hasil';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Atau, kirim tautan undangan ke teman:';

  @override
  String get guildNavbarInviteLink => 'Tautan undangan';

  @override
  String get guildNavbarCopy => 'Salin';

  @override
  String get guildNavbarCopied => 'Disalin!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Tautan undangan Anda kedaluwarsa dalam 7 hari.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Tautan undangan ini tidak akan kedaluwarsa.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Tautan undangan Anda kedaluwarsa dalam $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Edit tautan undangan';

  @override
  String get guildNavbarInviteLinkSettings => 'Pengaturan tautan undangan';

  @override
  String get guildNavbarExpireAfter => 'Kedaluwarsa setelah';

  @override
  String get guildNavbarMaxUses => 'Jumlah penggunaan maksimal';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Berikan Keanggotaan Sementara';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Anggota akan dihapus saat offline kecuali peran diberikan';

  @override
  String get guildNavbarCreateNewLink => 'Buat tautan baru';

  @override
  String get guildNavbarSent => 'Terkirim';

  @override
  String get guildNavbarInvite => 'Undang';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Tinggalkan komunitas';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Apakah Anda yakin ingin meninggalkan komunitas ini? Anda tidak akan dapat melihat pesan apa pun lagi.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Tinggalkan komunitas';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Hapus pesanmu di komunitas ini?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Hapus permanen semua pesan yang Anda kirim di sini, di semua saluran. Tidak dapat dibatalkan.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Hapus pesan saya';

  @override
  String get guildNavbarDeletedYourMessages => 'Pesan Anda telah dihapus';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Tidak dapat menghapus pesanmu';

  @override
  String get guildNavbarRemoveOverride => 'Hapus penggantian';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Dibisukan hingga $formattedDate';
  }

  @override
  String get channelMutedHint => 'Dibisukan';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Hanya dapat diakses oleh staf $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Undangan saat ini dijeda di komunitas ini';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Undangan dijeda setelah dugaan serangan';

  @override
  String get guildNavbarDurationNever => 'tidak pernah';

  @override
  String get guildNavbarDuration30Minutes => '30 menit';

  @override
  String get guildNavbarDuration1Hour => '1 jam';

  @override
  String get guildNavbarDuration6Hours => '6 jam';

  @override
  String get guildNavbarDuration12Hours => '12 jam';

  @override
  String get guildNavbarDuration1Day => '1 hari';

  @override
  String get guildNavbarDuration7Days => '7 hari';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count detik';
  }

  @override
  String get guildNavbarNever => 'Tidak pernah';

  @override
  String get guildNavbarNoLimit => 'Tanpa batas';

  @override
  String get guildNavbarOneUse => '1 kali pakai';

  @override
  String guildNavbarUses(int count) {
    return '$count penggunaan';
  }

  @override
  String get guildMenuMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get guildMenuInviteMembers => 'Undang anggota';

  @override
  String get guildMenuCommunitySettings => 'Pengaturan komunitas';

  @override
  String get guildMenuEditCommunityProfile => 'Edit profil komunitas';

  @override
  String get guildMenuUnmuteCommunity => 'Bunyikan komunitas';

  @override
  String get guildMenuMuteCommunity => 'Bisukan komunitas';

  @override
  String get guildMenuHideMutedChannels => 'Sembunyikan saluran yang dibisukan';

  @override
  String get guildMenuDebugCommunity => 'Debug komunitas';

  @override
  String get guildMenuCopyCommunityId => 'Salin ID komunitas';

  @override
  String get guildMenuReportCommunity => 'Laporkan komunitas';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Hingga $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Umum';

  @override
  String get guildMenuSettingsRoles => 'Peran & Izin';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stiker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Keamanan & Moderasi';

  @override
  String get guildMenuSettingsActivityLog => 'Log aktivitas';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'Jelajahi';

  @override
  String get guildMenuSettingsMembers => 'Anggota';

  @override
  String get guildMenuSettingsInviteLinks => 'Undangan';

  @override
  String get guildMenuSettingsBans => 'Pemblokiran';

  @override
  String get guildMenuSettingsChannels => 'Saluran';

  @override
  String get guildSettingsNoPermission =>
      'Anda tidak punya izin untuk melihat tab pengaturan ini.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikon';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nama';

  @override
  String get guildSettingsOverviewNameHint => 'Komunitas saya yang keren';

  @override
  String get guildSettingsCreateRole => 'Buat peran';

  @override
  String get guildSettingsRolesListTitle => 'Peran';

  @override
  String get guildSettingsRolesNewRole => 'Peran baru';

  @override
  String get guildSettingsRolesDeleteRole => 'Hapus peran';

  @override
  String get guildSettingsRolesBackToRoles => 'Kembali ke peran';

  @override
  String get guildSettingsBackToSettings => 'Kembali ke pengaturan';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Edit \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigurasi pengaturan dan izin peran';

  @override
  String get guildSettingsRolesDisplaySection => 'Tampilan';

  @override
  String get guildSettingsRolesRoleName => 'Nama peran';

  @override
  String get guildSettingsRolesRoleColor => 'Warna peran';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Ketik warna (hex, rgb(), hsl(), atau nama) atau gunakan pemilih.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Tampilkan peran ini secara terpisah';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Mencantumkan anggota dengan peran ini di bagiannya sendiri dalam daftar anggota.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Izinkan sebutan untuk peran ini';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Anggota dengan izin \"$permission\" selalu dapat menyebut peran, terlepas dari pengaturan ini.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikon peran';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Unggah gambar atau pilih emoji. Di samping nama anggota tampil ikon dari peran tertingginya yang punya ikon.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Minimal $minimumSize, maksimal $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Unggah ikon peran';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Ikon peran saat ini, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Ikon peran saat ini, gambar yang diunggah';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Pilih emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Unggah gambar';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Hapus ikon';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Ikon animasi tidak didukung. Gunakan gambar statis.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Jenis file ini tidak didukung. Jenis yang didukung: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Gambar ini tidak bisa dimuat. Coba gambar lain.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Begini tampilan pesan';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikon peran, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Pangkas ikon peran';

  @override
  String get roleIconCropSave => 'Simpan ikon';

  @override
  String get roleIconCropSkip => 'Lewati pemotongan';

  @override
  String get roleIconCropFailed => 'Gagal memotong ikon. Coba lagi.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Seret untuk mengubah posisi ikon peran dan gunakan roda gulir atau cubit untuk memperbesar. Ukuran minimum yang disarankan adalah $minimumWidth×$minimumHeight piksel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Gunakan tombol ini untuk menghapus semua izin dengan cepat.';

  @override
  String get guildSettingsRolesClearPermissions => 'Hapus izin';

  @override
  String get guildSettingsRolesPermissionsSection => 'Izin';

  @override
  String get guildSettingsRolesSearchPermissions => 'Cari izin';

  @override
  String get guildSettingsRolesDenseLayout => 'Tata letak rapat';

  @override
  String get guildSettingsRolesComfyLayout => 'Tata letak nyaman';

  @override
  String get guildSettingsRolesSingleColumn => 'Satu kolom';

  @override
  String get guildSettingsRolesTwoColumns => 'Dua kolom';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Tidak ada izin yang ditemukan';

  @override
  String get guildSettingsRolesHoistOrder => 'Urutan hoist';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Setel ulang ke default';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Seret peran untuk menyesuaikan urutan kemunculannya di daftar anggota.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Tidak ada peran yang ditampilkan terpisah. Aktifkan \"Tampilkan peran ini secara terpisah\" pada sebuah peran untuk melihatnya di sini.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk mengedit izin ini';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Kamu tidak dapat mengedit peran yang setara atau di atas peran tertinggimu';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Kamu tidak dapat memberikan izin yang tidak kamu miliki';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Anda tidak dapat menghapus izin ini karena akan menghapusnya dari diri Anda sendiri';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Peran berhasil diperbarui';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Peran berhasil dibuat';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Peran berhasil dihapus';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Urutan hoist diatur ulang ke default';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Nama peran wajib diisi';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Beri nama peran sebelum menyimpan.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Tidak dapat membuat peran';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Tidak dapat memperbarui peran';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Tidak dapat menghapus peran';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" tidak dapat dihapus. Coba lagi.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Tidak dapat mengatur ulang urutan tampilan';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Coba lagi sebentar lagi.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Yakin Anda ingin menghapus peran $name? Anggota mana pun dengan peran ini tidak akan memilikinya lagi.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Seluruh komunitas';

  @override
  String get permissionCategoryMessagesMedia => 'Pesan & media';

  @override
  String get permissionCategoryModeration => 'Moderasi';

  @override
  String get permissionCategoryChannelAccess => 'Akses saluran';

  @override
  String get permissionCategoryChannelManagement => 'Manajemen saluran';

  @override
  String get permissionCategoryAudioVideo => 'Audio & video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Memberikan semua izin dan melewati pembatasan saluran. Sangat sensitif.';

  @override
  String get permissionViewActivityLog => 'Lihat log aktivitas';

  @override
  String get permissionViewActivityLogDescription =>
      'Melihat log aktivitas komunitas tentang perubahan dan tindakan moderasi.';

  @override
  String get permissionManageCommunity => 'Kelola komunitas';

  @override
  String get permissionManageCommunityDescription =>
      'Edit pengaturan global seperti nama, deskripsi, dan ikon.';

  @override
  String get permissionManageRoles => 'Kelola peran';

  @override
  String get permissionManageRolesDescription =>
      'Buat, edit, atau hapus peran di bawah peran tertinggimu. Juga memungkinkan pengeditan penimpaan izin saluran.';

  @override
  String get permissionManageChannels => 'Kelola saluran';

  @override
  String get permissionManageChannel => 'Kelola saluran';

  @override
  String get permissionManageChannelDescription =>
      'Ganti nama dan edit pengaturan saluran ini.';

  @override
  String get permissionManagePermissions => 'Kelola izin';

  @override
  String get permissionManagePermissionsDescription =>
      'Edit penimpaan untuk peran dan anggota di saluran ini.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Buat, edit, atau hapus webhook untuk saluran ini.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Lihat daftar anggota untuk saluran ini.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Kelola tautan undangan untuk saluran ini.';

  @override
  String get permissionOverwriteDeny => 'Tolak';

  @override
  String get permissionOverwriteInherit => 'Netral (ikuti pengaturan)';

  @override
  String get permissionOverwriteAllow => 'Izinkan';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Gunakan tombol ini untuk mengatur semua izin dengan cepat.';

  @override
  String get permissionManageChannelsDescription =>
      'Buat, edit, atau hapus saluran dan kategori.';

  @override
  String get permissionKickMembers => 'Keluarkan anggota';

  @override
  String get permissionBanMembers => 'Blokir anggota';

  @override
  String get permissionCreateInviteLinks => 'Buat tautan undangan';

  @override
  String get permissionChangeOwnNickname => 'Ubah nama panggilan sendiri';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Perbarui nama panggilanmu sendiri.';

  @override
  String get permissionManageNicknames => 'Kelola nama panggilan';

  @override
  String get permissionManageNicknamesDescription =>
      'Ubah nama panggilan anggota lain.';

  @override
  String get permissionCreateEmojiStickers => 'Buat emoji & stiker';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Unggah emoji dan stiker baru, serta kelola kreasimu sendiri.';

  @override
  String get permissionManageEmojiStickers => 'Kelola emoji & stiker';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Edit atau hapus emoji dan stiker yang dibuat oleh anggota lain.';

  @override
  String get permissionManageWebhooks => 'Kelola webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'Buat, edit, atau hapus webhook.';

  @override
  String get permissionSendMessages => 'Kirim pesan';

  @override
  String get permissionSendTtsMessages => 'Kirim pesan TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Kirim pesan text-to-speech.';

  @override
  String get permissionManageMessages => 'Kelola pesan';

  @override
  String get permissionManageMessagesDescription =>
      'Hapus pesan anggota lain. Penyematan diatur secara terpisah.';

  @override
  String get permissionPinMessages => 'Sematkan pesan';

  @override
  String get permissionEmbedLinks => 'Sematkan tautan';

  @override
  String get permissionAttachFiles => 'Lampirkan file';

  @override
  String get permissionMentionEveryone => 'Gunakan @everyone/@here dan @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'Sebut semua orang atau peran apa pun (meskipun peran tersebut tidak disetel agar dapat disebut).';

  @override
  String get permissionUseExternalEmoji => 'Gunakan emoji eksternal';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Gunakan emoji dari komunitas lain.';

  @override
  String get permissionUseExternalStickers => 'Gunakan stiker eksternal';

  @override
  String get permissionAddReactions => 'Tambahkan reaksi';

  @override
  String get permissionAddReactionsDescription =>
      'Tambahkan reaksi baru ke pesan.';

  @override
  String get permissionBypassSlowmode => 'Lewati mode lambat';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Abaikan batas laju pesan per saluran.';

  @override
  String get permissionTimeOutMembers => 'Beri batas waktu anggota';

  @override
  String get permissionTimeOutMembersDescription =>
      'Mencegah anggota mengirim pesan, bereaksi, dan bergabung ke saluran suara selama durasi tertentu.';

  @override
  String get permissionViewChannel => 'Lihat saluran';

  @override
  String get permissionViewChannelMembers => 'Lihat anggota saluran';

  @override
  String get permissionViewChannelMembersDescription =>
      'Lihat daftar anggota untuk saluran di komunitas ini.';

  @override
  String get permissionConnect => 'Sambungkan';

  @override
  String get permissionSpeak => 'Bicara';

  @override
  String get permissionStreamVideo => 'Streaming video';

  @override
  String get permissionUseVoiceActivity => 'Gunakan aktivitas suara';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Tanpa izin ini, push-to-talk wajib digunakan.';

  @override
  String get permissionPrioritySpeaker => 'Pembicara prioritas';

  @override
  String get permissionMuteMembers => 'Bisukan anggota';

  @override
  String get permissionDeafenMembers => 'Bisukan suara masuk anggota';

  @override
  String get permissionMoveMembers => 'Pindahkan anggota';

  @override
  String get permissionMoveMembersDescription =>
      'Seret anggota antar saluran yang dapat mereka akses.';

  @override
  String get permissionSetVoiceRegion => 'Atur wilayah suara';

  @override
  String get permissionManageThreads => 'Kelola utas';

  @override
  String get permissionManageThreadsDescription =>
      'Ganti nama, arsipkan, kunci, dan hapus utas, atur mode lambatnya, dan lihat utas pribadi.';

  @override
  String get permissionCreatePublicThreads => 'Buat utas publik';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Memulai utas yang dapat dilihat oleh semua orang yang dapat melihat saluran.';

  @override
  String get permissionCreatePrivateThreads => 'Buat utas pribadi';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Memulai utas khusus undangan.';

  @override
  String get permissionSendMessagesInThreads => 'Kirim pesan di utas';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Mengirim pesan di utas dan postingan forum.';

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
  String get threadErrorArchived => 'Utas ini telah diarsipkan.';

  @override
  String get threadErrorLocked =>
      'Utas ini dikunci. Hanya moderator yang dapat memposting atau membukanya kembali.';

  @override
  String get threadErrorAlreadyCreated => 'Pesan ini sudah memiliki utas.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Komunitas ini telah mencapai batas utas aktif.';

  @override
  String get threadErrorMaxMembers => 'Utas ini telah mencapai batas anggota.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Hanya satu postingan yang bisa disematkan di forum ini.';

  @override
  String get threadErrorMaxForumTags =>
      'Forum bisa memiliki paling banyak 20 tag.';

  @override
  String get threadErrorTagNamesUnique => 'Nama tag harus unik.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Tambahkan tag yang bisa dipakai semua orang sebelum mewajibkan tag.';

  @override
  String get threadErrorTagRequired =>
      'Pilih setidaknya satu tag untuk postingan ini.';

  @override
  String get threadErrorUnknownTag =>
      'Salah satu tag yang dipilih sudah tidak ada.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Pengaturan notifikasi tersebut tidak valid untuk utas.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Postingan masih diindeks. Coba lagi sebentar lagi.';

  @override
  String get threadErrorInvalidChannelType =>
      'Tindakan ini tidak tersedia di saluran ini.';

  @override
  String get threadCreate => 'Buat utas';

  @override
  String get threadName => 'Nama utas';

  @override
  String get threadNameRequired => 'Beri nama untuk utas ini.';

  @override
  String get threadNewThreadPlaceholder => 'Utas baru';

  @override
  String get threadPrivate => 'Utas pribadi';

  @override
  String get threadPrivateDescription =>
      'Hanya orang yang Anda undang dan moderator yang dapat melihat utas ini.';

  @override
  String get threadStarterMessage => 'Pesan';

  @override
  String get threadStarterMessagePlaceholder =>
      'Masukkan pesan untuk memulai percakapan!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kamu bisa memulai utas lain dalam $seconds detik.',
      one: 'Kamu bisa memulai utas lain dalam 1 detik.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Gagal memulai utas: $detail';
  }

  @override
  String get threadBrowserTitle => 'Utas';

  @override
  String get threadBrowserActive => 'Aktif';

  @override
  String get threadBrowserArchived => 'Ditutup';

  @override
  String get threadBrowserJoined => 'Bergabung';

  @override
  String get threadBrowserOtherActive => 'Utas aktif lainnya';

  @override
  String get threadBrowserPublic => 'Utas publik';

  @override
  String get threadBrowserPrivate => 'Utas pribadi';

  @override
  String get threadBrowserEmpty =>
      'Tidak ada utas. Tetap fokus pada satu percakapan dengan utas, saluran teks sementara.';

  @override
  String get threadBrowserArchivedEmpty => 'Tidak ada utas yang ditutup.';

  @override
  String get threadBrowserLoadMore => 'Muat lainnya';

  @override
  String get threadBrowserSearch => 'Cari utas';

  @override
  String get threadBrowserSearchEmpty => 'Tidak ada utas yang cocok';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Coba nama lain atau periksa tab lainnya.';

  @override
  String get threadBrowserSearchFailed =>
      'Tidak dapat mencari utas. Coba lagi nanti.';

  @override
  String get threadBrowserSearchIndexing =>
      'Pencarian sedang disiapkan untuk komunitas ini. Mencoba lagi segera...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan',
      one: '1 pesan',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Beberapa peran yang disebut tidak ditambahkan ke utas ini.';

  @override
  String get threadMembers => 'Anggota utas';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
      one: '1 anggota',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Belum ada yang bergabung ke utas ini.';

  @override
  String threadRemoveMember(String name) {
    return 'Keluarkan $name dari utas';
  }

  @override
  String get threadJoin => 'Gabung ke utas';

  @override
  String get threadLeave => 'Tinggalkan utas';

  @override
  String get threadJoinNotice =>
      'Gabung ke utas ini untuk mengikutinya di daftar saluran Anda dan mendapatkan notifikasi.';

  @override
  String get threadArchivedNotice =>
      'Utas ini ditutup. Mengirim pesan akan membukanya kembali.';

  @override
  String get threadLockedNotice =>
      'Utas ini dikunci. Hanya moderator yang dapat mengirim pesan.';

  @override
  String get threadArchive => 'Tutup utas';

  @override
  String get threadUnarchive => 'Buka kembali utas';

  @override
  String get threadLock => 'Kunci utas';

  @override
  String get threadUnlock => 'Buka kunci utas';

  @override
  String get threadDelete => 'Hapus utas';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Yakin ingin menghapus $threadName? Tindakan ini tidak bisa dibatalkan.';
  }

  @override
  String get threadDeleted => 'Utas dihapus';

  @override
  String get threadMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get threadMute => 'Bisukan utas';

  @override
  String get threadUnmute => 'Bunyikan utas';

  @override
  String get threadMuted => 'Utas dibisukan';

  @override
  String get threadUnmuted => 'Utas dibunyikan';

  @override
  String get threadNotificationSettings => 'Pengaturan notifikasi';

  @override
  String get threadNotificationParentDefault => 'Gunakan default saluran';

  @override
  String get threadCopyLink => 'Salin tautan';

  @override
  String get threadCopyId => 'Salin ID utas';

  @override
  String get threadMoreOptions => 'Opsi lainnya';

  @override
  String get threadSettings => 'Pengaturan utas';

  @override
  String get threadSettingsSaved => 'Pengaturan utas disimpan';

  @override
  String get threadAutoArchive => 'Sembunyikan setelah tidak aktif';

  @override
  String get threadAutoArchiveDescription =>
      'Utas tidak lagi muncul di daftar saluran setelah tidak aktif selama periode ini.';

  @override
  String get threadDefaultAutoArchive =>
      'Sembunyikan setelah tidak aktif secara default';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Utas baru tidak lagi muncul di daftar saluran setelah tidak aktif selama periode ini.';

  @override
  String get threadDefaultSlowmode => 'Mode lambat utas default';

  @override
  String get threadAutoArchiveOneHour => '1 Jam';

  @override
  String get threadAutoArchiveOneDay => '24 Jam';

  @override
  String get threadAutoArchiveThreeDays => '3 Hari';

  @override
  String get threadAutoArchiveOneWeek => '1 Minggu';

  @override
  String get threadInvitable => 'Izinkan siapa saja untuk mengundang';

  @override
  String get threadInvitableDescription =>
      'Anggota utas pribadi ini bisa menambahkan orang lain.';

  @override
  String threadStartedBy(String name) {
    return 'Dimulai oleh $name';
  }

  @override
  String get threadStarterDeleted => 'Pesan asli telah dihapus.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username memulai utas: $threadLink. Lihat $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'semua utas';

  @override
  String get systemThreadCreatedThreadFallback => 'sebuah utas';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username memulai utas.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Belum ada emoji kustom.';

  @override
  String get guildSettingsStickersEmpty => 'Belum ada stiker kustom.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Verifikasi anggota';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Pilih apa yang harus dimiliki anggota sebelum mereka dapat memposting atau mengirim DM ke anggota komunitas.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Anggota dengan peran dapat melewati pemeriksaan ini. Untuk ruang publik, kami sarankan untuk mengaktifkan verifikasi.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Komunitas yang terdaftar di Jelajahi minimal memerlukan verifikasi email. Kamu tidak bisa memilih \"Tidak ada\" selama komunitasmu terdaftar di Jelajahi.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Konten dewasa & peringatan konten';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigurasikan pelabelan konten dewasa dan peringatan konten opsional untuk anggota.';

  @override
  String get guildSettingsModerationMatureToggle => 'Konten dewasa';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Tandai komunitas ini sebagai berisi konten dewasa.';

  @override
  String get guildSettingsVerificationNone => 'Tidak ada';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Tidak perlu verifikasi.';

  @override
  String get guildSettingsVerificationLow => 'Rendah';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Memerlukan alamat email terverifikasi.';

  @override
  String get guildSettingsVerificationMedium => 'Sedang';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Membutuhkan alamat email terverifikasi, dan akun yang berusia minimal 5 menit.';

  @override
  String get guildSettingsVerificationHigh => 'Tinggi';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Memerlukan semua yang ada di tingkat sedang, ditambah menjadi anggota komunitas setidaknya selama 10 menit.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Lacak tindakan moderator di seluruh komunitas.';

  @override
  String get guildSettingsAuditLogEmpty => 'Belum ada log';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tindakan moderasi dan perubahan komunitas akan muncul di sini.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Semua pengguna';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Semua tindakan';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Tidak ada alasan yang diberikan.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Pengguna tidak dikenal';

  @override
  String get guildSettingsAuditLogReason => 'Alasan';

  @override
  String get guildSettingsAuditLogSomeone => 'seseorang';

  @override
  String get guildSettingsAuditLogSomething => 'sesuatu';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entitas tidak dikenal';

  @override
  String get guildSettingsAuditLogNothing => 'tidak ada';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Target tidak diketahui';

  @override
  String get auditLogActionGuildUpdate => 'Komunitas diperbarui';

  @override
  String get auditLogActionChannelCreate => 'Saluran dibuat';

  @override
  String get auditLogActionChannelUpdate => 'Saluran diperbarui';

  @override
  String get auditLogActionChannelDelete => 'Saluran dihapus';

  @override
  String get auditLogActionThreadCreate => 'Utas dibuat';

  @override
  String get auditLogActionThreadUpdate => 'Utas diperbarui';

  @override
  String get auditLogActionThreadDelete => 'Utas dihapus';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Timpa saluran ditambahkan';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Timpaan saluran diperbarui';

  @override
  String get auditLogActionChannelOverwriteDelete => 'Timpaan saluran dihapus';

  @override
  String get auditLogActionMemberKick => 'Anggota dikeluarkan';

  @override
  String get auditLogActionMemberPrune => 'Anggota dihapus';

  @override
  String get auditLogActionMemberBanAdd => 'Anggota diblokir';

  @override
  String get auditLogActionMemberBanRemove => 'Pemblokiran anggota dibatalkan';

  @override
  String get auditLogActionMemberUpdate => 'Anggota diperbarui';

  @override
  String get auditLogActionMemberRoleUpdate => 'Peran anggota diperbarui';

  @override
  String get auditLogActionMemberMove => 'Anggota dipindahkan';

  @override
  String get auditLogActionMemberDisconnect => 'Anggota diputus dari suara';

  @override
  String get auditLogActionBotAdd => 'Bot ditambahkan';

  @override
  String get auditLogActionRoleCreate => 'Peran dibuat';

  @override
  String get auditLogActionRoleUpdate => 'Peran diperbarui';

  @override
  String get auditLogActionRoleDelete => 'Peran dihapus';

  @override
  String get auditLogActionInviteCreate => 'Undangan dibuat';

  @override
  String get auditLogActionInviteUpdate => 'Undangan diperbarui';

  @override
  String get auditLogActionInviteDelete => 'Undangan dihapus';

  @override
  String get auditLogActionWebhookCreate => 'Webhook dibuat';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook diperbarui';

  @override
  String get auditLogActionWebhookDelete => 'Webhook dihapus';

  @override
  String get auditLogActionEmojiCreate => 'Emoji dibuat';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji diperbarui';

  @override
  String get auditLogActionEmojiDelete => 'Emoji dihapus';

  @override
  String get auditLogActionStickerCreate => 'Stiker dibuat';

  @override
  String get auditLogActionStickerUpdate => 'Stiker diperbarui';

  @override
  String get auditLogActionStickerDelete => 'Stiker dihapus';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Pesan dihapus';

  @override
  String get auditLogActionMessageBulkDelete => 'Pesan dihapus';

  @override
  String get auditLogActionMessagePin => 'Pesan disematkan';

  @override
  String get auditLogActionMessageUnpin => 'Sematan pesan dilepas';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor memperbarui pengaturan komunitas.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor membuat saluran $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor memperbarui saluran $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor menghapus saluran $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor memulai utas $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor memperbarui utas $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor menghapus utas $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor menambahkan izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menambahkan izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor memperbarui izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memperbarui izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor menghapus izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menghapus izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor mengeluarkan $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor memblokir $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor mengeluarkan $target dari daftar blokir.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor memperbarui $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor memperbarui peran untuk $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor membersihkan anggota tidak aktif.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor menghapus anggota yang tidak aktif selama $days hari.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor memindahkan $target ke saluran suara lain.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memindahkan $target ke $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor memutuskan sambungan $target dari suara.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor menambahkan bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor membuat peran $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor memperbarui peran $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor menghapus peran $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor membuat undangan $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor membuat undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor memperbarui undangan $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memperbarui undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor menghapus undangan $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menghapus undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor membuat webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor memperbarui webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor menghapus webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor menambahkan emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor memperbarui emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor menghapus emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor menambahkan stiker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor memperbarui stiker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor menghapus stiker $target.';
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
    return '$actor menghapus pesan.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor menghapus pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor menghapus beberapa pesan.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor menghapus $count pesan.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor menghapus beberapa pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor menghapus $count pesan di $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor menyematkan pesan.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor menyematkan pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor mengeluarkan pesan dari sematan.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor menghapus sematan pesan di $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor melakukan tindakan audit pada $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Mengubah $field dari $oldValue ke $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ubah $field menjadi $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Menghapus $field (sebelumnya $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Diperbarui $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Mengganti nama komunitas menjadi $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Memperbarui ikon komunitas.';

  @override
  String get auditLogChangePausedInvites => 'Menjeda undangan.';

  @override
  String get auditLogChangeResumedInvites => 'Melanjutkan undangan.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Mengaktifkan banner terpisah.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Menonaktifkan banner terpisah.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Mengizinkan nama saluran teks yang fleksibel.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Berhenti mengizinkan nama saluran teks yang fleksibel.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Menyembunyikan mahkota pemilik komunitas.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Berhenti menyembunyikan mahkota pemilik komunitas.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Mengizinkan pihak lain menyalin emoji komunitas ini.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Berhenti mengizinkan pihak lain menyalin emoji komunitas ini.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Mengizinkan pihak lain menyalin stiker komunitas ini.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Berhenti mengizinkan pihak lain menyalin stiker komunitas ini.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Mengganti nama saluran menjadi $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Menghapus topik.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Mengubah topik menjadi $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Konten dewasa diaktifkan.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Konten dewasa dinonaktifkan.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ubah nama panggilan menjadi $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Menghapus nama panggilan $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Membisukan anggota.';

  @override
  String get auditLogChangeUnmutedMember => 'Membatalkan pembungkaman anggota.';

  @override
  String get auditLogChangeDeafenedMember => 'Meredam anggota.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Membatalkan pembungkaman anggota.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Menambahkan $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Menghapus $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Mengatur ikon peran ke $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Mengubah ikon peran dari $oldEmoji menjadi $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Menghapus ikon peran';

  @override
  String get auditLogChangeRoleIconSet => 'Mengatur ikon peran kustom';

  @override
  String get auditLogChangeRoleIconChanged => 'Mengubah ikon peran kustom';

  @override
  String get auditLogChangeRoleIconRemoved => 'Menghapus ikon peran kustom';

  @override
  String auditLogOptionChannel(String value) {
    return 'Saluran: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Pesan: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Diundang oleh $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count pesan.',
      one: 'Menghapus $count pesan.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count anggota.',
      one: 'Menghapus $count anggota.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Undangan ini tidak akan kedaluwarsa.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Memberikan keanggotaan sementara.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Memberikan keanggotaan permanen.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Lihat dan kelola setiap webhook yang dikonfigurasi di seluruh komunitasmu.';

  @override
  String get guildSettingsWebhooksEmpty => 'Tidak ada webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Komunitas ini belum memiliki webhook. Buka $channelSettingsPath untuk membuatnya.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk melihat dan mengedit webhook untuk komunitas ini.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Gagal memuat webhook';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Terjadi error saat memuat webhook. Coba lagi.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook diperbarui';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Gagal memperbarui webhook';

  @override
  String get guildSettingsUnknownChannel => 'Saluran tidak dikenal';

  @override
  String get guildSettingsCopiedUrl => 'URL disalin ke papan klip';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Daftarkan komunitasmu di Jelajahi agar orang lain dapat menemukannya dan bergabung.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Anggota tidak cukup';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
    );
    return 'Komunitasmu perlu memiliki setidaknya $_temp0 sebelum bisa terdaftar di Jelajahi.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Tertunda';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Disetujui';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Ditolak';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Dihapus';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Alasan: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Komunitasmu terdaftar di Jelajahi. Kamu bisa memperbarui detail pendaftaranmu di bawah atau menarik pengajuan untuk menghapusnya.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Pengajuanmu sedang ditinjau. Kamu masih bisa memperbarui detail pendaftaranmu atau menarik pengajuannya.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Pilih kategori yang paling sesuai dengan komunitasmu. Kamu bisa mengubahnya kapan saja.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Bahasa utama';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Bahasa yang digunakan sebagian besar anggota komunitasmu. Dipakai untuk memfilter hasil di Jelajahi.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Deskripsi';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Jelaskan tentang komunitasmu';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Deskripsi wajib diisi.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Deskripsi harus minimal $minLength karakter.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Deskripsi tidak boleh lebih dari $maxLength karakter.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Tag khusus';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Hingga $maxTags tag membantu orang menemukan komunitasmu. Tag ini muncul saat orang mencari di Jelajahi.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Tambahkan tag lalu tekan Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Tambah';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Hapus tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tidak dapat menambahkan tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tag harus terdiri dari 2 hingga $maxLength karakter dan alfanumerik.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Kamu hanya dapat menambahkan hingga $maxTags tag.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Terapkan';

  @override
  String get guildSettingsDiscoverySave => 'Simpan';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Tarik pengajuan';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Pengajuan ke Jelajahi terkirim';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Pendaftaran di Jelajahi diperbarui';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Pengajuan ke Jelajahi ditarik';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Tidak dapat menarik pengajuan';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Coba lagi sebentar lagi.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Cari berdasarkan nama pengguna atau ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count anggota';
  }

  @override
  String get guildMembersRecentTitle => 'Anggota terbaru';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Menampilkan $displayedCount dari $totalCount total anggota';
  }

  @override
  String get guildMembersSort => 'Urutkan';

  @override
  String get guildSettingsMembersSortNewest => 'Terbaru dulu';

  @override
  String get guildMembersSortOldest => 'Terlama dulu';

  @override
  String get guildMembersColumnName => 'Nama';

  @override
  String get guildMembersColumnMemberSince => 'Anggota sejak';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Bergabung dengan $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metode gabung';

  @override
  String get guildMembersColumnRoles => 'Peran';

  @override
  String get guildMembersFilterMemberSince =>
      'Filter berdasarkan tanggal bergabung';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filter berdasarkan tanggal pembuatan akun';

  @override
  String get guildMembersFilterJoinMethod => 'Filter berdasarkan metode gabung';

  @override
  String get guildMembersFilterRoles => 'Filter berdasarkan peran';

  @override
  String get guildMembersFilterAll => 'Semua';

  @override
  String get guildMembersFilterPast1Hour => '1 jam terakhir';

  @override
  String get guildMembersFilterPast24Hours => '24 jam terakhir';

  @override
  String get guildMembersFilterPast7Days => '7 hari terakhir';

  @override
  String get guildMembersFilterPast2Weeks => '2 minggu terakhir';

  @override
  String get guildMembersFilterPast3Weeks => '3 minggu terakhir';

  @override
  String get guildMembersFilterPast4Weeks => '4 minggu terakhir';

  @override
  String get guildMembersFilterPast3Months => '3 bulan terakhir';

  @override
  String get guildMembersFilterCustomRange => 'Rentang khusus...';

  @override
  String get guildMembersDateRangeTitle => 'Rentang tanggal khusus';

  @override
  String get guildMembersDateAfter => 'Setelah tanggal';

  @override
  String get guildMembersDateBefore => 'Sebelum tanggal';

  @override
  String get guildMembersClearAll => 'Hapus semua';

  @override
  String get guildMembersRowsPerPage => 'Baris per halaman';

  @override
  String get guildMembersEmptySearch =>
      'Tidak ada yang cocok dengan pencarian itu.';

  @override
  String get guildMembersLoadError =>
      'Terjadi kesalahan saat memuat anggota. Coba lagi nanti.';

  @override
  String get guildMembersIndexing => 'Mengindeks anggota…';

  @override
  String get guildMembersJoinSourceCreator => 'Pembuat komunitas';

  @override
  String get guildMembersJoinSourceInvite => 'Undang';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Undangan ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Diundang oleh $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL kustom';

  @override
  String get guildMembersJoinSourceBotInvite => 'Undangan bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Admin platform';

  @override
  String get guildMembersJoinSourceDiscovery => 'Jelajahi';

  @override
  String get guildMembersJoinMethodUnknown => 'Tidak diketahui';

  @override
  String get guildMembersCommunityOwner => 'Pemilik komunitas';

  @override
  String get guildMembersViewAllRoles => 'Lihat semua peran';

  @override
  String get guildMembersJoinedJustNow => 'Baru saja';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit yang lalu',
      one: '1 menit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '1 jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Anggota';

  @override
  String get guildSettingsInvitesTitle => 'Undangan';

  @override
  String get guildSettingsInvitesDescription =>
      'Lihat semua undangan untuk komunitas ini. Untuk membuat undangan baru, buka saluran dan gunakan tombol undang.';

  @override
  String get guildSettingsInvitesEmpty => 'Tidak ada tautan undangan';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Komunitas ini belum punya tautan undangan. Buka saluran dan buat undangan untuk mengundang orang.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Gagal memuat undangan';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Terjadi error saat memuat undangan. Coba lagi.';

  @override
  String get guildSettingsInvitesTryAgain => 'Coba lagi';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Tampilkan tanggal pembuatan, bukan tanggal kedaluwarsa';

  @override
  String get guildSettingsInvitesPauseInvites => 'Jeda undangan';

  @override
  String get guildSettingsInvitesEnableInvites => 'Aktifkan undangan';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Jeda undangan untuk komunitas ini';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Aktifkan undangan untuk komunitas ini';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Jeda undangan? Pengguna baru tidak akan bisa bergabung melalui tautan undangan sampai kamu mengaktifkannya lagi. Anggota yang sudah ada tidak akan terpengaruh.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Aktifkan undangan? Pengguna akan dapat bergabung ke komunitas ini melalui tautan undangan lagi.';

  @override
  String get guildSettingsInvitesPause => 'Jeda';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Undangan dijeda untuk komunitas ini.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Undangan dijeda karena $productName mendeteksi potensi serangan. Pengguna baru tidak dapat bergabung sekarang.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Pengundang:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Saluran:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kode:';

  @override
  String get guildSettingsInvitesLabelUses => 'Penggunaan:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Dibuat:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Kedaluwarsa:';

  @override
  String get guildSettingsInvitesUnknown => 'Tidak diketahui';

  @override
  String get guildSettingsInvitesNoCategory => 'Tanpa kategori';

  @override
  String get guildSettingsInvitesExpired => 'Kedaluwarsa';

  @override
  String get guildSettingsInvitesNever => 'Tidak pernah';

  @override
  String get guildSettingsInvitesCopyLink => 'Salin tautan undangan';

  @override
  String get guildSettingsInvitesRevoke => 'Cabut undangan';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Tidak dapat mencabut undangan';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Tautan mungkin masih berfungsi. Coba lagi sebentar lagi.';

  @override
  String get guildSettingsBansDescription =>
      'Lihat dan kelola pengguna yang diblokir.';

  @override
  String get guildSettingsBansSearchHint => 'Cari pemblokiran';

  @override
  String get guildSettingsBansEmpty => 'Tidak ada pengguna yang diblokir.';

  @override
  String get guildSettingsBanExpiresLabel => 'Kedaluwarsa';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Tidak ada pemblokiran yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsBanDetailsTitle => 'Detail pemblokiran';

  @override
  String get guildSettingsBanViewDetails => 'Lihat detail';

  @override
  String get guildSettingsBannedOn => 'Diblokir pada';

  @override
  String get guildSettingsBannedBy => 'Diblokir oleh';

  @override
  String get guildSettingsRevokeBanTitle => 'Cabut pemblokiran';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Yakin Anda ingin mencabut larangan untuk $displayName? Mereka akan dapat bergabung kembali ke komunitas.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Cabut larangan untuk $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Pengaturan komunitas';

  @override
  String get guildSettingsDeleteCommunity => 'Hapus komunitas';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Yakin ingin menghapus komunitas ini? Tindakan ini tidak bisa dibatalkan. Semua saluran, pesan, dan pengaturan akan dihapus secara permanen.';

  @override
  String get guildSettingsCommunityDeleted => 'Komunitas dihapus';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Tidak dapat menghapus komunitas ini';

  @override
  String get guildSettingsCategoryExpressions => 'Ekspresi';

  @override
  String get guildSettingsCategoryCommunity => 'Komunitas';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrasi';

  @override
  String get guildSettingsCategoryPeople => 'Orang';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Merek';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Perbarui ikon, nama, banner, dan latar belakang undangan Anda';

  @override
  String get guildSettingsOverviewBannerUpload => 'Unggah banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Pengaturan tidak aktif';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Atur saluran AFK dan batas waktu';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem & sambutan';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Pilih tujuan untuk pesan sistem dan selamat datang';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Notifikasi default';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Komunitas dengan lebih dari 250 orang akan otomatis menggunakan pengaturan \"Hanya sebutan\". Pengaturan awalmu tetap disimpan dan akan dipulihkan jika jumlah anggota komunitas turun di bawah 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Izinkan nama saluran teks fleksibel';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Sembunyikan mahkota pemilik komunitas';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Banner terpisah';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Menampilkan banner di bagiannya sendiri di bawah header komunitas.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Unggah ikon';

  @override
  String get guildSettingsOverviewRemoveImage => 'Hapus';

  @override
  String get guildSettingsOverviewSplashTitle => 'Latar belakang undangan';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Latar belakang sematan obrolan';

  @override
  String get guildSettingsOverviewUploadBackground => 'Unggah latar belakang';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Tidak ada banner komunitas';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Tanpa latar belakang undangan';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Pratinjau';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Lihat tampilan undanganmu bagi pengunjung.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Nama saluran teks';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Mahkota pemilik komunitas';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Atur apakah ikon mahkota ditampilkan di sebelah pemilik komunitas';

  @override
  String get guildSettingsSplashCardAlignment => 'Perataan kartu';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Tengah';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Kiri';

  @override
  String get guildSettingsSplashAlignmentRight => 'Kanan';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Hanya berlaku di layar lebar.';

  @override
  String get permissionReadMessageHistory => 'Baca riwayat pesan';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Ubah apa yang dapat dilihat oleh pengguna tanpa \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Gunakan modal khusus untuk menetapkan tanggal batas riwayat pesan bagi anggota yang tidak memiliki izin $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Buka batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'Batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Aktifkan batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Tanggal batas';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Anggota tanpa Riwayat Baca Pesan dapat melihat pesan yang dikirim setelah tanggal ini.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Batas riwayat pesan diperbarui';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Izinkan huruf kapital dan spasi dalam nama saluran teks. Jika dinonaktifkan, nama akan dibatasi menjadi huruf kecil dengan tanda hubung dan garis bawah.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Menyembunyikan ikon mahkota di sebelah pemilik komunitas di semua tampilan.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Ikon animasi memerlukan fitur komunitas Ikon Animasi.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Banner animasi memerlukan fitur komunitas Banner Animasi.';

  @override
  String get guildSettingsAfkChannel => 'Saluran AFK / tidak aktif';

  @override
  String get guildSettingsAfkChannelHint =>
      'Pindahkan anggota ke saluran ini saat mereka AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Tidak ada saluran AFK';

  @override
  String get guildSettingsAfkTimeout => 'Batas waktu AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 menit';

  @override
  String get guildSettingsAfkTimeout5Min => '5 menit';

  @override
  String get guildSettingsAfkTimeout15Min => '15 menit';

  @override
  String get guildSettingsAfkTimeout30Min => '30 menit';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 jam';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String get guildSettingsSystemChannel => 'Saluran tujuan';

  @override
  String get guildSettingsSystemChannelHint =>
      'Pesan selamat datang dan sistem akan muncul di sini.';

  @override
  String get guildSettingsNoSystemChannel => 'Tidak ada saluran sistem';

  @override
  String get guildSettingsHideJoinMessages => 'Sembunyikan pesan bergabung';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Menekan pesan bergabung di saluran tujuan.';

  @override
  String get guildSettingsDefaultNotifications => 'Setelan notifikasi default';

  @override
  String get guildSettingsNotificationsAll => 'Semua pesan';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Beri tahu saya tentang semua pesan';

  @override
  String get guildSettingsNotificationsMentions => 'Hanya sebutan';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Beri tahu hanya saat disebutkan';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10MB. Minimum: 960×540px (16:9). Ditampilkan di sematan undangan dalam chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filter konten';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Saring pesan secara otomatis dari konten eksplisit di saluran yang tidak ditandai sebagai konten dewasa.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Komunitas yang terdaftar di Jelajahi wajib memindai pesan dari semua anggota. Kamu tidak bisa mengubah pengaturan ini selama komunitasmu terdaftar di Jelajahi.';

  @override
  String get guildSettingsContentFilterOff => 'Nonaktif';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Biarkan komunitas memoderasi sendiri';

  @override
  String get guildSettingsContentFilterNoRole => 'Filter anggota tanpa peran';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Disarankan untuk sebagian besar komunitas';

  @override
  String get guildSettingsContentFilterAll => 'Filter semua orang';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Perlindungan maksimal untuk ruang yang ramah keluarga';

  @override
  String get guildSettingsContentWarningToggle => 'Tampilkan peringatan konten';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Mengaktifkan permintaan persetujuan sebelum memasuki saluran mana pun.';

  @override
  String get guildSettingsContentWarningText => 'Teks peringatan khusus';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ini berisi konten sensitif.';

  @override
  String get guildSettingsModeration2faTitle => 'Wajib 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Wajibkan autentikasi dua faktor untuk moderator sebelum mereka dapat memblokir, mengeluarkan, menangguhkan, atau menghapus pesan.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Wajibkan 2FA untuk tindakan moderasi';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Aktifkan 2FA di akunmu untuk mengubah pengaturan ini';

  @override
  String get guildSettingsEmojiSearchHint => 'Cari emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Unggah emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Slot emoji';

  @override
  String get guildSettingsEmojiDropZone => 'Seret dan lepas file emoji di sini';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Gagal memuat emoji. Coba lagi nanti.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Tidak ada emoji yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Kamu sudah mencapai jumlah emoji maksimum. Hapus beberapa emoji yang ada untuk memberi ruang.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nama emoji harus memiliki setidaknya 2 karakter dan dapat menggunakan huruf, angka, dan garis bawah. Emoji harus berukuran kurang dari $maxSize. Gambar statis akan diubah ukurannya menjadi 128x128 piksel dan dikompresi secara otomatis. Emoji animasi dan SVG harus sudah sesuai dengan batas ukuran.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Beberapa emoji tidak dapat ditambahkan';

  @override
  String get guildSettingsEmojiRenameTitle => 'Ganti nama emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 karakter, huruf, angka, garis bawah.';

  @override
  String get guildSettingsEmojiColumnName => 'Nama';

  @override
  String get guildSettingsEmojiColumnUploader => 'Diunggah oleh';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Hapus emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Hapus :$name:? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Hapus emoji ini dari penyimpanan dan CDN';

  @override
  String get guildSettingsEmojiNameTooShort => 'Nama emoji minimal 2 karakter';

  @override
  String get guildSettingsEmojiNameTooLong => 'Nama emoji maksimal 32 karakter';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nama emoji tidak valid';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Tidak dapat mengganti nama emoji ini';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Tidak dapat menghapus emoji ini';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Izinkan orang lain mengkloning emoji Anda';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Saat diaktifkan, anggota komunitas lain dapat menggunakan pintasan \"Kloning\" sekali klik dalam aplikasi pada emoji kustom Anda. Ini tidak mencegah mereka menyimpan gambar dan mengunggahnya sendiri.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Izinkan orang lain mengkloning stiker Anda';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Jika diaktifkan, anggota komunitas lain dapat menggunakan pintasan \"Kloning\" sekali klik dalam aplikasi pada stiker kustom Anda. Ini tidak mencegah mereka menyimpan gambar dan mengunggahnya sendiri.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Hanya anggota dengan izin \"$permission\" yang dapat mengubah ini.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Tidak dapat memperbarui kloning emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Tidak dapat memperbarui kloning stiker';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emoji non-animasi ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emoji animasi ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Cari stiker';

  @override
  String get guildSettingsStickerSlotsTitle => 'Slot stiker';

  @override
  String get guildSettingsStickerUploadTitle => 'Unggah stiker';

  @override
  String get guildSettingsStickerDropZone =>
      'Seret dan lepas file stiker di sini (satu per satu)';

  @override
  String get guildSettingsStickerDensity => 'Kepadatan stiker';

  @override
  String get guildSettingsStickerDensityCozy => 'Nyaman';

  @override
  String get guildSettingsStickerDensityCompact => 'Ringkas';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Gagal memuat stiker';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Terjadi error saat memuat stiker. Coba lagi.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Tidak ada stiker yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Kamu sudah mencapai jumlah stiker maksimum. Hapus beberapa stiker yang ada untuk memberi ruang.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Stiker disimpan pada 320x320 piksel dan harus berukuran kurang dari $maxSize. Gambar statis akan diubah ukurannya dan dikompresi secara otomatis. Stiker animasi dan SVG harus sudah sesuai dengan batas ukuran.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Tambah stiker';

  @override
  String get guildSettingsStickerEditTitle => 'Edit stiker';

  @override
  String get guildSettingsStickerNameLabel => 'Nama';

  @override
  String get guildSettingsStickerNameHint => 'Stiker saya yang keren';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Deskripsi';

  @override
  String get guildSettingsStickerDescriptionHint => 'Jelaskan stiker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tag ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tambah tag';

  @override
  String get guildSettingsStickerTagAdd => 'Tambah';

  @override
  String get guildSettingsStickerNameRequired => 'Nama wajib diisi';

  @override
  String get guildSettingsStickerNameTooShort => 'Nama minimal 2 karakter';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nama harus 30 karakter atau kurang';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Deskripsi harus 500 karakter atau kurang';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Tidak dapat membuat stiker ini';

  @override
  String get guildSettingsStickerDeleteTitle => 'Hapus stiker';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Hapus \"$name\"? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Hapus stiker ini dari penyimpanan dan CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Tidak dapat menghapus stiker ini';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Untuk membuat webhook, buka $channelSettingsPath. Anda masih dapat mengedit dan mengatur semua webhook yang ada di sini.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Pengguna yang diblokir';

  @override
  String get guildSettingsInvitesTableInviter => 'Pengundang';

  @override
  String get guildSettingsInvitesTableChannel => 'Saluran';

  @override
  String get guildSettingsInvitesTableCode => 'Kode';

  @override
  String get guildSettingsInvitesTableUses => 'Penggunaan';

  @override
  String get guildSettingsInvitesTableCreated => 'Dibuat';

  @override
  String get guildSettingsInvitesTableExpires => 'Kedaluwarsa';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filter berdasarkan pengguna';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filter berdasarkan tindakan';

  @override
  String get createDm => 'Buat DM';

  @override
  String get createGroupDm => 'Buat DM grup';

  @override
  String get createDmNewMessage => 'Pesan baru';

  @override
  String get createDmSelectFriends => 'Pilih teman';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Pilih teman untuk dikirimi pesan.';

  @override
  String get createDmSearchFriends => 'Cari teman';

  @override
  String get createDmNoFriendsFound => 'Tidak ada teman yang ditemukan';

  @override
  String get createDmNoFriendsYet => 'Kamu belum punya teman';

  @override
  String get createDmClaimToStartDms => 'Klaim akunmu untuk mulai DM.';

  @override
  String get createDmVerifyToStartDms => 'Verifikasi emailmu untuk memulai DM.';

  @override
  String get createDmVerifyYourEmail => 'Verifikasi emailmu';

  @override
  String get createDmNewGroup => 'Grup baru';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Buat grup baru dengan $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Konfirmasi grup baru';

  @override
  String get createDmCreateNewGroup => 'Buat grup baru';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Hapus $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Kamu sudah punya grup dengan pengguna ini. Kamu yakin mau buat yang baru? Boleh juga kok!';

  @override
  String get createDmNoActivityYet => 'Belum ada aktivitas';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Beberapa pengguna tidak dapat ditambahkan';

  @override
  String get createDmCreateWithoutThem => 'Buat tanpa mereka';

  @override
  String get createDmUnaddableIntro =>
      'Orang-orang berikut tidak bisa ditambahkan ke DM grup ini:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Buat DM grup dengan sisa penerima $count dan lewati yang lain?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Tidak ada penerima tersisa untuk membuat DM grup.';

  @override
  String get createDmUnaddableUserNotFound => 'Pengguna tidak ditemukan';

  @override
  String get createDmUnaddableBlocked =>
      'Kamu tidak bisa mengirim pesan ke pengguna ini';

  @override
  String get createDmUnaddableNotFriends => 'Tidak ada di daftar temanmu';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Tidak mengizinkan ditambahkan ke DM grup';

  @override
  String get dmListMessagesTitle => 'Pesan';

  @override
  String get dmListDirectMessagesTitle => 'Pesan langsung';

  @override
  String get dmListFriendsButton => 'Teman';

  @override
  String get keybindsSearchShortcuts => 'Cari pintasan';

  @override
  String get keybindSectionDefaults => 'Bawaan';

  @override
  String get keybindSectionMessages => 'Pesan';

  @override
  String get keybindSectionNavigation => 'Navigasi';

  @override
  String get keybindSectionDragAndDrop => 'Seret dan lepas';

  @override
  String get keybindSectionChat => 'Obrolan';

  @override
  String get keybindSectionVoiceAndVideo => 'Suara dan video';

  @override
  String get keybindSectionMisc => 'Lain-lain';

  @override
  String get keybindActionShowShortcutsList =>
      'Tampilkan daftar pintasan keyboard';

  @override
  String get keybindActionCopyText => 'Salin teks';

  @override
  String get keybindActionMarkUnread => 'Tandai sebagai belum dibaca';

  @override
  String get keybindActionFocusTextarea => 'Fokuskan area teks';

  @override
  String get keybindActionSwitchCommunities => 'Beralih antar komunitas';

  @override
  String get keybindActionSwitchChannels => 'Beralih antar saluran';

  @override
  String get keybindActionHistoryBack =>
      'Mundur melalui riwayat saluran yang dilihat';

  @override
  String get keybindActionHistoryForward =>
      'Maju melalui riwayat saluran yang dilihat';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Lompat antarsaluran yang belum dibaca';

  @override
  String get keybindActionJumpMentionChannels =>
      'Lompat antarsaluran yang belum dibaca dengan sebutan';

  @override
  String get keybindActionJumpCurrentCall => 'Lompat ke panggilan saat ini';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Beralih antara komunitas terakhir dan DM';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Beralih ke komunitas atau DM sebelumnya';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Beralih ke komunitas atau DM berikutnya';

  @override
  String get keybindActionGoToDms => 'Buka pesan langsung';

  @override
  String get keybindActionGoToFirstCommunity => 'Buka komunitas pertama';

  @override
  String get keybindActionGoToSecondCommunity => 'Buka komunitas kedua';

  @override
  String get keybindActionGoToThirdCommunity => 'Buka komunitas ketiga';

  @override
  String get keybindActionGoToFourthCommunity => 'Buka komunitas keempat';

  @override
  String get keybindActionGoToFifthCommunity => 'Buka komunitas kelima';

  @override
  String get keybindActionGoToSixthCommunity => 'Buka komunitas keenam';

  @override
  String get keybindActionGoToSeventhCommunity => 'Buka komunitas ketujuh';

  @override
  String get keybindActionGoToEighthCommunity => 'Buka komunitas kedelapan';

  @override
  String get keybindActionToggleQuickSwitcher => 'Alihkan pengalih cepat';

  @override
  String get keybindActionCreateOrJoinCommunity => 'Buat atau gabung komunitas';

  @override
  String get keybindActionStartDragAndDrop => 'Mulai seret dan lepas';

  @override
  String get keybindActionMove => 'Pindahkan';

  @override
  String get keybindActionDropItem => 'Lepas item';

  @override
  String get keybindActionCancel => 'Batal';

  @override
  String get keybindActionMarkCommunityRead =>
      'Tandai komunitas sebagai sudah dibaca';

  @override
  String get keybindActionMarkChannelRead =>
      'Tandai saluran sebagai sudah dibaca';

  @override
  String get keybindActionStartGroupDm => 'Mulai DM grup';

  @override
  String get keybindActionTogglePinnedMessages => 'Alihkan pesan tersemat';

  @override
  String get keybindActionToggleInbox => 'Alihkan kotak masuk';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Tandai saluran teratas di kotak masuk sebagai sudah dibaca';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Tandai semua saluran kotak masuk sebagai sudah dibaca';

  @override
  String get keybindActionToggleMemberList =>
      'Alihkan daftar anggota atau obrolan suara';

  @override
  String get keybindActionToggleEmojiPicker => 'Alihkan pemilih emoji';

  @override
  String get keybindActionToggleGifPicker => 'Alihkan pemilih GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Alihkan pemilih stiker';

  @override
  String get keybindActionScrollChatUp => 'Gulir obrolan ke atas';

  @override
  String get keybindActionScrollChatDown => 'Gulir obrolan ke bawah';

  @override
  String get keybindActionJumpOldestUnread =>
      'Lompat ke pesan terlama yang belum dibaca';

  @override
  String get keybindActionFocusComposer => 'Fokuskan area teks';

  @override
  String get keybindActionUploadFile => 'Unggah file';

  @override
  String get keybindActionCopyChannelLink => 'Salin tautan saluran';

  @override
  String get keybindActionSendVoiceMessage => 'Kirim pesan suara';

  @override
  String get keybindActionAnswerCall => 'Jawab panggilan masuk';

  @override
  String get keybindActionDeclineCall => 'Tolak panggilan masuk';

  @override
  String get keybindActionStartDmCall => 'Mulai panggilan di DM atau grup';

  @override
  String get keybindActionToggleSoundboard => 'Alihkan papan suara';

  @override
  String get keybindActionToggleCompactCallView =>
      'Perluas atau ciutkan tampilan panggilan ringkas';

  @override
  String get keybindActionPushToTalkPriority =>
      'Tekan untuk bicara (prioritas)';

  @override
  String get keybindActionVoiceActivityPriority => 'Prioritas aktivitas suara';

  @override
  String get keybindActionOpenHelp => 'Buka bantuan';

  @override
  String get keybindActionSearchMessages => 'Cari pesan';

  @override
  String get keybindActionOpenContextMenu => 'Buka menu konteks';

  @override
  String get keybindActionOpenSettings => 'Buka pengaturanmu';

  @override
  String get keybindActionOpenThemeStudio => 'Buka pop-out studio tema';

  @override
  String get keybindActionZoomIn => 'Perbesar';

  @override
  String get keybindActionZoomOut => 'Perkecil';

  @override
  String get keybindActionZoomReset => 'Setel ulang zoom';

  @override
  String get clipboardPasteFailed =>
      'Tidak dapat menempel. Papan klip kosong atau diblokir untuk aplikasi ini.';

  @override
  String get homeQuickActionDms => 'Pesan Langsung';

  @override
  String get assistantNeedsLogin => 'Buka Fluxer dan masuk terlebih dahulu.';

  @override
  String get assistantNotInVoice => 'Anda tidak sedang dalam panggilan.';

  @override
  String get assistantNotFound => 'Fluxer tidak dapat menemukan itu.';

  @override
  String get assistantDmsDisabled =>
      'Pesan langsung dinonaktifkan di instance ini.';

  @override
  String get assistantFailed => 'Fluxer tidak dapat menyelesaikan itu.';

  @override
  String get assistantOkMuted => 'Mikrofon dibisukan.';

  @override
  String get assistantOkUnmuted => 'Mikrofon diaktifkan.';

  @override
  String get assistantOkLeftVoice => 'Keluar dari saluran suara.';

  @override
  String get assistantOkJoinedVoice => 'Bergabung ke saluran suara.';

  @override
  String get assistantOkStartedCall => 'Memulai panggilan.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status diatur ke $status.';
  }

  @override
  String get assistantOkOpened => 'Membuka Fluxer.';

  @override
  String get assistantOkMessageSent => 'Pesan terkirim.';

  @override
  String get assistantOkCustomStatusSet => 'Status kustom diperbarui.';

  @override
  String get assistantOkCustomStatusCleared => 'Status kustom dihapus.';

  @override
  String get guildNavbarAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Posting pembaruan yang dapat diikuti komunitas lain ke saluran mereka sendiri';

  @override
  String get channelDetailsAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get channelSettingsAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Izinkan komunitas lain mengikuti saluran ini dan mendapatkan salinan dari apa yang Anda publikasikan.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Berhenti menjadi saluran pengumuman?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count saluran mengikuti saluran ini. Mengubahnya menjadi saluran teks akan menghapus pengikut tersebut.',
      one:
          '1 saluran mengikuti saluran ini. Mengubahnya menjadi saluran teks akan menghapus pengikut tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Mengubah saluran ini menjadi saluran teks akan membuat semua saluran yang mengikutinya berhenti mengikuti.';

  @override
  String get channelSettingsConvertChannel => 'Konversi';

  @override
  String get channelSettingsConvertFailed =>
      'Tidak dapat mengonversi saluran ini';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Saluran ini masih memiliki pengikut. Hapus pengikut tersebut sebelum mengonversinya.';

  @override
  String get channelMenuFollow => 'Ikuti saluran';

  @override
  String get channelFollowTitle => 'Ikuti saluran ini';

  @override
  String get channelFollowBody =>
      'Pilih tempat pesan yang dipublikasikan akan dikirim. Anda dapat berhenti mengikuti kapan saja di pengaturan Komunitas → Webhook.';

  @override
  String get channelFollowCommunity => 'Komunitas';

  @override
  String get channelFollowChannel => 'Saluran';

  @override
  String get channelFollowAgeWarning =>
      'Saluran ini dibatasi usia. Pembaruan hanya dapat dikirim ke saluran yang dibatasi usia.';

  @override
  String get channelFollowContentWarning =>
      'Saluran ini memiliki peringatan konten. Pembaruan hanya dapat dikirim ke saluran dengan peringatan konten atau batasan usia.';

  @override
  String get channelFollowHiddenHint =>
      'Komunitas dan saluran tempat Anda tidak dapat mengelola webhook disembunyikan.';

  @override
  String get channelFollowEmpty =>
      'Anda tidak dapat mengelola webhook di komunitas mana pun. Minta admin untuk mengikuti saluran ini.';

  @override
  String get channelFollowSubmit => 'Ikuti';

  @override
  String get channelFollowFailed => 'Tidak dapat mengikuti saluran ini.';

  @override
  String get channelFollowSuccessTitle => 'Pembaruan sedang dikirim!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Pesan yang dipublikasikan di $sourceName akan muncul di #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Oke!';

  @override
  String get channelFollowBarrier =>
      'Ikuti saluran ini untuk mendapatkan pengumuman ini di saluran pilihan Anda.';

  @override
  String get channelHeaderFollow => 'Ikuti saluran';

  @override
  String get chatMessagePublish => 'Terbitkan';

  @override
  String get chatMessagePublished => 'Dipublikasikan';

  @override
  String get chatMessagePublishConfirmTitle => 'Terbitkan pesan?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ini akan mengirimkan salinan ke setiap saluran yang mengikuti saluran ini.';

  @override
  String get chatMessagePublishedToast => 'Pesan dipublikasikan';

  @override
  String get chatMessageAlreadyPublished => 'Pesan ini sudah dipublikasikan.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Tidak dapat menerbitkan pesan ini';

  @override
  String get chatMessagePublishFailedBody =>
      'Terjadi kesalahan. Coba lagi sebentar lagi.';

  @override
  String get chatMessagePublishLimitTitle => 'Pelan-pelan';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Anda dapat menerbitkan lagi dalam $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Anda memublikasikan terlalu cepat. Coba lagi sebentar lagi.';

  @override
  String get chatMessageDeletePublished =>
      'Ini juga menghapus salinan yang dikirim ke saluran yang mengikuti saluran ini.';

  @override
  String get chatMessageEditPublishedTitle => 'Edit pesan yang dipublikasikan?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ini akan memperbarui salinan yang dikirim ke saluran-saluran yang mengikuti saluran ini.';

  @override
  String get chatMessageEditPublishedSave => 'Simpan';

  @override
  String get chatMessageEditLimitTitle => 'Pelan-pelan';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Anda dapat mengedit pesan terbitan ini lagi dalam $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Anda mengedit pesan terbitan ini terlalu cepat. Coba lagi sebentar lagi.';

  @override
  String get chatMessageOriginalDeleted => '[Pesan asli dihapus]';

  @override
  String get userTagCommunity => 'Komunitas';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username mengatur saluran ini untuk mengikuti $source. Pesan yang dipublikasikan di sana akan muncul di sini.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username mengatur saluran ini untuk mengikuti $source.';
  }

  @override
  String get publishNudgeNotSent => 'Belum dikirim ke pengikut.';

  @override
  String get publishNudgeHideForever => 'Jangan tampilkan lagi';

  @override
  String get publishNudgeDismiss => 'Tutup';

  @override
  String get channelSettingsFollowedChannels => 'Saluran yang diikuti';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Saluran pengumuman yang diikuti saluran ini. Berhenti mengikuti untuk berhenti menerima salinan.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Saluran pengumuman yang diikuti oleh saluran di komunitas ini.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Dari $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Pembaruan dijeda karena saluran sumber tidak lagi tersedia.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Berhenti mengikuti $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Saluran ini akan berhenti menerima salinan dari saluran pengumuman tersebut.';

  @override
  String get channelSettingsUnfollow => 'Berhenti mengikuti';

  @override
  String get crosspostCommunityTitle => 'Komunitas';

  @override
  String get crosspostGoToCommunity => 'Buka komunitas';

  @override
  String get crosspostJoinCommunity => 'Gabung komunitas';

  @override
  String get crosspostSourceFailed =>
      'Tidak dapat memuat komunitas ini. Coba lagi sebentar lagi.';

  @override
  String crosspostMembers(int count) {
    return '$count anggota';
  }

  @override
  String crosspostOnline(int count) {
    return '$count online';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count detik',
      one: '1 detik',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Jenis saluran tidak didukung';

  @override
  String get channelUnsupportedBody =>
      'Versi aplikasi ini tidak mendukung jenis saluran ini.';

  @override
  String get channelDetailsUnsupportedChannel => 'Saluran tidak didukung';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Postingan yang diatur berdasarkan topik dan tag';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Postingan yang berpusat pada gambar dan video';

  @override
  String get forumNewPost => 'Postingan baru';

  @override
  String get forumNewMediaPost => 'Postingan media baru';

  @override
  String get forumSearchPosts => 'Cari postingan';

  @override
  String get forumViewOptions => 'Urutan dan tampilan';

  @override
  String get forumSearchIndexing =>
      'Pencarian masih disiapkan untuk komunitas ini. Postingan akan muncul di sini segera setelah siap.';

  @override
  String get forumNoPosts => 'Belum ada postingan';

  @override
  String get forumNoPostsHint =>
      'Jadilah yang pertama memulai percakapan di sini.';

  @override
  String get forumNoSearchResults =>
      'Tidak ada postingan yang cocok dengan pencarian Anda';

  @override
  String get forumNoSearchResultsHint =>
      'Coba kata lain atau hapus filter tag.';

  @override
  String get forumCreateFirstPost => 'Buat postingan pertama';

  @override
  String get forumOlderPosts => 'Postingan lama';

  @override
  String get forumPostsLoadFailed => 'Postingan tidak dapat dimuat.';

  @override
  String get forumRetry => 'Coba lagi';

  @override
  String get forumPostPinned => 'Disematkan';

  @override
  String get forumPostLocked => 'Dikunci';

  @override
  String get forumPostArchived => 'Diarsipkan';

  @override
  String get forumPostNewBadge => 'Baru';

  @override
  String get forumPostStarterDeleted => 'Pesan aslinya telah dihapus.';

  @override
  String get forumPostBlockedAuthor =>
      'Postingan dari seseorang yang kamu blokir';

  @override
  String get threadBlockedAuthor => 'Utas dari seseorang yang kamu blokir';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan baru',
      one: '$count pesan baru',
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
  String get forumPostReact => 'Tambahkan reaksi default';

  @override
  String get forumOpenPost => 'Buka postingan';

  @override
  String get forumEditTags => 'Edit tag';

  @override
  String get forumSaveTags => 'Simpan tag';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pilih hingga $count tag.',
      one: 'Pilih hingga 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Sematkan postingan';

  @override
  String get forumUnpinPost => 'Lepas sematan postingan';

  @override
  String get forumMarkPostRead => 'Tandai sudah dibaca';

  @override
  String get forumReportPost => 'Laporkan postingan';

  @override
  String get forumCopyPostLink => 'Salin tautan';

  @override
  String get forumPostGuidelines => 'Panduan postingan';

  @override
  String get forumGuidelinesPlaceholder =>
      'Beri tahu orang apa yang boleh diposting di sini dan bagaimana caranya.';

  @override
  String get forumPostTitle => 'Judul';

  @override
  String get forumPostMessage => 'Pesan';

  @override
  String get forumPostMessagePlaceholder => 'Tulis pesan pertama postinganmu';

  @override
  String get forumPostMediaPlaceholder => 'Tambahkan keterangan';

  @override
  String get forumPostTags => 'Tag';

  @override
  String get forumPostTagsRequired => 'Tag (wajib)';

  @override
  String get forumPostAddMedia => 'Tambahkan media';

  @override
  String get forumPostAddFile => 'Tambahkan file';

  @override
  String get forumPostRemoveAttachment => 'Hapus lampiran';

  @override
  String get forumPostSubmit => 'Kirim';

  @override
  String get forumPostTitleRequired => 'Beri judul untuk postinganmu.';

  @override
  String get forumPostMediaRequired =>
      'Tambahkan setidaknya satu gambar atau video untuk memposting di sini.';

  @override
  String get forumPostContentRequired => 'Tulis pesan atau tambahkan file.';

  @override
  String get forumSortLatestActivity => 'Aktivitas terbaru';

  @override
  String get forumSortCreationTime => 'Tanggal diposting';

  @override
  String get forumLayoutList => 'Tampilan daftar';

  @override
  String get forumLayoutGallery => 'Tampilan galeri';

  @override
  String get forumNewPostsUnread =>
      'Tampilkan status belum dibaca untuk postingan baru';

  @override
  String get forumNewPostsUnreadDescription =>
      'Tandai saluran ini belum dibaca saat seseorang membuat postingan.';

  @override
  String get forumPostSlowmode => 'Mode lambat postingan';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Jeda waktu antar pembuatan postingan. \"$bypassSlowmodePermissionLabel\" dapat melewatinya.';
  }

  @override
  String get forumMessageSlowmode => 'Mode lambat pesan di postingan';

  @override
  String get forumMessageSlowmodeDescription =>
      'Mode lambat yang diterapkan pada pesan di postingan baru.';

  @override
  String get forumDefaultAutoArchive => 'Sembunyikan setelah tidak aktif';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Postingan baru diarsipkan setelah tidak ada aktivitas selama jangka waktu ini.';

  @override
  String get forumDefaultReaction => 'Reaksi default';

  @override
  String get forumSetDefaultReaction => 'Pilih emoji';

  @override
  String get forumChangeDefaultReaction => 'Ubah';

  @override
  String get forumRemoveDefaultReaction => 'Hapus';

  @override
  String get forumDefaultSortOrder => 'Urutan default';

  @override
  String get forumDefaultLayout => 'Tata letak default';

  @override
  String get forumTagMatchSetting => 'Filter tag';

  @override
  String get forumTagMatchSome => 'Cocokkan salah satu tag yang dipilih';

  @override
  String get forumTagMatchAll => 'Cocokkan semua tag yang dipilih';

  @override
  String get forumRequireTag => 'Wajibkan tag';

  @override
  String get forumRequireTagDescription =>
      'Orang harus memilih setidaknya satu tag saat membuat postingan.';

  @override
  String get forumHideMediaDownloads => 'Sembunyikan opsi unduh media';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Sembunyikan opsi unduh, buka di browser, dan salin tautan untuk gambar dan video di postingan.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tag ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tag membantu orang menemukan dan memfilter postingan. Hanya moderator yang bisa memasang tag yang dimoderasi.';

  @override
  String get forumCreateTag => 'Buat tag';

  @override
  String get forumEditTag => 'Edit tag';

  @override
  String get forumSaveTag => 'Simpan tag';

  @override
  String get forumDeleteTag => 'Hapus tag';

  @override
  String get forumTagName => 'Nama tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Hapus emoji';

  @override
  String get forumTagModerated => 'Hanya moderator yang bisa memasang';

  @override
  String get forumTagModeratedDescription =>
      'Hanya anggota yang bisa mengelola utas yang dapat memasang atau melepas tag ini.';

  @override
  String get forumTagModeratedBadge => 'Dimoderasi';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kamu bisa memposting lagi dalam $seconds detik.',
      one: 'Kamu bisa memposting lagi dalam 1 detik.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Mulai dalam mode P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio dan video langsung mengalir antarpeserta, dengan latensi lebih rendah. Peserta lain bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Siapa pun yang tidak bisa terhubung langsung tidak bisa ikut sampai seseorang beralih ke panggilan standar.';
  }

  @override
  String get voiceP2pStartConfirm => 'Mulai dalam mode P2P';

  @override
  String get voiceP2pStartStandard => 'Mulai panggilan standar';

  @override
  String get voiceP2pJoinTitle => 'Gabung ke panggilan P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Panggilan ini menghubungkan peserta secara langsung. Peserta lain bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Jika kamu tidak bisa terhubung langsung, kamu tidak bisa ikut sampai seseorang beralih ke panggilan standar.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Saluran ini hanya mengizinkan panggilan P2P. Peserta terhubung secara langsung dan bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Jika kamu tidak bisa terhubung langsung, kamu tidak bisa ikut.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Gabung';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Jangan tanya lagi, selalu setuju';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Selalu setujui bergabung ke panggilan P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Bergabung ke panggilan P2P tanpa bertanya. Peserta lain bisa melihat alamat IP-mu.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Koneksi langsung. Media terenkripsi antar peserta.';

  @override
  String get voiceP2pSwitchToStandard => 'Beralih ke panggilan standar';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Semua orang di panggilan beralih ke panggilan standar melalui server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Koneksi langsung tidak dapat dibuat. Tinggalkan panggilan atau alihkan semua orang ke panggilan standar.';

  @override
  String get voiceP2pUnavailableError =>
      'Panggilan P2P tidak tersedia saat ini.';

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
      'Panggilan ini adalah P2P dan memerlukan persetujuanmu untuk bergabung.';

  @override
  String get voiceChannelFullError => 'Panggilan ini sudah penuh.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Berbagi layar dari perangkat ini tidak tersedia di panggilan P2P.';

  @override
  String get channelMenuJoinP2p => 'Mulai panggilan P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Panggilan P2P saja';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Peserta terhubung secara langsung dan bisa melihat alamat IP satu sama lain. Semua orang harus setuju sebelum bergabung. Hingga $maxParticipants orang bisa ikut.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Tidak dapat terhubung langsung ke $name';
  }

  @override
  String get favoritesRenameCategory => 'Ganti nama kategori';

  @override
  String get friendAcceptFailedTitle =>
      'Tidak dapat menerima permintaan pertemanan';

  @override
  String get friendAcceptUnavailable =>
      'Permintaan pertemanan itu tidak lagi tersedia. Segarkan dan coba lagi.';

  @override
  String get friendAcceptClaimToAccept =>
      'Selesaikan pendaftaran untuk menerima permintaan pertemanan.';

  @override
  String get friendAcceptFailedMessage =>
      'Tidak dapat menerima permintaan pertemanan. Coba lagi.';

  @override
  String get friendCancelFailedTitle =>
      'Tidak dapat membatalkan permintaan pertemanan';

  @override
  String get friendIgnoreFailedTitle =>
      'Tidak dapat mengabaikan permintaan pertemanan';

  @override
  String get friendIgnoreFailedMessage =>
      'Tidak dapat mengabaikan permintaan pertemanan. Coba lagi.';

  @override
  String get friendRemoveFailedTitle => 'Tidak dapat menghapus teman';

  @override
  String get friendRemoveFailedMessage =>
      'Tidak dapat menghapus teman ini. Coba lagi.';

  @override
  String get userBlockFailedTitle => 'Tidak dapat memblokir pengguna';

  @override
  String get userBlockSystemAccount => 'Akun ini tidak dapat diblokir.';

  @override
  String get userBlockFailedMessage =>
      'Tidak dapat memblokir pengguna ini. Coba lagi.';

  @override
  String get userUnblockFailedTitle => 'Tidak dapat membuka blokir pengguna';

  @override
  String get userUnblockFailedMessage =>
      'Tidak dapat membuka blokir pengguna ini. Coba lagi.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Batalkan permintaan pertemananmu ke $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Terjadi kesalahan';

  @override
  String get errorUnexpectedTryAgain =>
      'Terjadi kesalahan tak terduga. Coba lagi.';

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
  String get errorMessagingPausedTitle => 'Fitur pesan sedang dijeda';

  @override
  String get errorMessagingPausedMessage =>
      'Fitur pesan di akunmu sedang dijeda. Cek emailmu untuk satu langkah singkat agar bisa lanjut.';

  @override
  String get errorFeatureDisabledTitle => 'Fitur dinonaktifkan sementara';

  @override
  String get errorFeatureDisabledMessage =>
      'Fitur ini dijeda. Coba lagi nanti.';

  @override
  String get dmErrorStartConversationTitle =>
      'Tidak dapat memulai percakapan ini';

  @override
  String get dmErrorCannotMessageMessage =>
      'Mereka mungkin tidak menerima pesan darimu, atau kalian sudah tidak berada di komunitas yang sama.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Pengguna ini sudah tidak ada. Segarkan dan coba lagi.';

  @override
  String get dmErrorClaimMessage =>
      'Kamu perlu mengklaim akunmu sebelum bisa memulai pesan langsung.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa memulai pesan langsung.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Grup ini terlalu banyak orangnya';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Kamu menambahkan lebih banyak orang daripada yang diizinkan di DM grup. Hapus beberapa lalu coba lagi.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Kamu sudah mencapai batas DM grup';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Kamu atau orang yang kamu tambahkan sudah mencapai jumlah maksimum DM grup yang terbuka. Keluar dari salah satunya lalu coba lagi.';

  @override
  String get groupDmAddFailedTitle => 'Tidak dapat menambahkan ke grup';

  @override
  String get groupDmInviteFailedTitle => 'Tidak dapat membuat tautan undangan';

  @override
  String get dmCloseFailedTitle => 'Tidak dapat menutup DM';

  @override
  String get groupDmLeaveFailedTitle => 'Tidak dapat meninggalkan grup';

  @override
  String get inviteJoinFailedTitle => 'Tidak dapat bergabung ke komunitas';

  @override
  String get inviteErrorPausedMessage =>
      'Admin menjeda undangan. Kamu tidak bisa bergabung sekarang.';

  @override
  String get inviteErrorAtCapacityTitle => 'Komunitas sudah penuh';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Komunitas ini sudah mencapai batas anggota maksimum dan tidak bisa menerima anggota baru saat ini.';

  @override
  String get inviteErrorPresenceTitle => 'Perlu koneksi gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'Undangan sementara memerlukan koneksi aktif. Periksa koneksimu dan coba lagi.';

  @override
  String get inviteErrorBannedTitle => 'Kamu diblokir';

  @override
  String get inviteErrorBannedMessage =>
      'Kamu diblokir dari komunitas ini dan tidak dapat bergabung.';

  @override
  String get inviteErrorIpBannedTitle => 'IP-mu diblokir';

  @override
  String get inviteErrorIpBannedMessage =>
      'Alamat IP-mu diblokir dari komunitas ini dan kamu tidak bisa bergabung.';

  @override
  String get inviteErrorClaimTitle => 'Verifikasi akun diperlukan';

  @override
  String get inviteErrorClaimMessage =>
      'Tambahkan email dan kata sandi ke akunmu terlebih dahulu.';

  @override
  String get leaveCommunityFailedTitle => 'Gagal meninggalkan komunitas';

  @override
  String get leaveCommunityFailedMessage =>
      'Tidak dapat keluar sekarang. Coba lagi dalam beberapa saat.';

  @override
  String get chatSendFailedTitle => 'Pesanmu gagal terkirim';

  @override
  String get chatSendFailedMessage => 'Coba kirim pesanmu lagi.';

  @override
  String get chatSendTooQuickTitle => 'Kamu mengirim pesan terlalu cepat';

  @override
  String get chatRateLimitedMessage =>
      'Pelan-pelan — tunggu sebentar sebelum mencoba lagi.';

  @override
  String get chatMatureContentTitle => 'Konten dewasa tidak diizinkan';

  @override
  String get chatMatureContentGuildMessage =>
      'Saluran ini tidak ditandai untuk konten dewasa. Konten dewasa hanya dapat dikirim di saluran yang ditandai untuk konten dewasa. Minta moderator untuk memperbarui saluran ini jika sesuai.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Anda atau orang yang Anda kirimi pesan telah memilih untuk memblokir media sensitif dalam pesan langsung. Anda masing-masing dapat mengubah ini di $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Grup ini tidak ditandai untuk konten dewasa. Pemilik grup dapat mengaktifkan Konten dewasa di pengaturan grup jika semua orang di grup berusia 18 tahun ke atas.';

  @override
  String get chatFileTooLargeTitle => 'Ukuran file terlalu besar';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Satu atau beberapa file yang kamu coba unggah melebihi batas ukuran maksimum $maxSize per file.';
  }

  @override
  String get chatHeavyTitle => 'Wah, berat banget nih';

  @override
  String get chatReactionsHeavyMessage =>
      'Pesan ini berat sekali. Beberapa reaksi perlu dihapus sebelum kamu bisa menambahkan lagi.';

  @override
  String get chatReactionTimedOut =>
      'Kamu tidak bisa menambahkan reaksi baru saat sedang diberi batas waktu.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
    );
    return 'Kamu hanya bisa mengunggah $_temp0 sekaligus. Coba lagi dengan lebih sedikit file.';
  }

  @override
  String get chatEditTooQuickTitle => 'Kamu mengedit pesan terlalu cepat';

  @override
  String get chatEditFailedMessage => 'Coba edit pesanmu lagi.';

  @override
  String get chatDeleteTooQuickTitle => 'Kamu menghapus pesan terlalu cepat';

  @override
  String get chatDeleteTooQuickMessage =>
      'Tunggu sebentar sebelum menghapus pesan lagi.';

  @override
  String get chatDeleteFailedTitle => 'Pesan itu tidak bisa dihapus';

  @override
  String get chatDeleteFailedMessage => 'Coba hapus pesan itu lagi.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Tidak dapat menghapus lampiran';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Coba hapus lampiran itu lagi.';

  @override
  String get chatAltTextFailedTitle =>
      'Tidak dapat memperbarui teks alternatif';

  @override
  String get chatAltTextUnknownMessage => 'Pesan ini sudah tidak ada.';

  @override
  String get chatAltTextNoPermission => 'Kamu tidak dapat mengedit pesan ini.';

  @override
  String get chatAltTextUnavailable =>
      'Pengeditan tidak tersedia untuk sementara. Silakan coba lagi nanti.';

  @override
  String get chatAltTextFailedMessage =>
      'Tidak dapat memperbarui teks alternatif. Silakan coba lagi.';

  @override
  String get chatPinFailedTitle => 'Gagal menyematkan pesan';

  @override
  String get chatUnpinFailedTitle => 'Gagal melepas sematan pesan';

  @override
  String get chatPinFailedMessage => 'Terjadi kesalahan. Coba lagi nanti.';

  @override
  String get chatPinBlockedMessage =>
      'Kamu tidak dapat berinteraksi dengan pengguna ini sekarang.';

  @override
  String get bookmarkLimitTitle => 'Batas bookmark tercapai';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookmark',
    );
    return 'Kamu sudah mencapai $_temp0. Hapus satu untuk menambahkan yang lain.';
  }

  @override
  String get errorContentBlockedTitle => 'Konten diblokir';

  @override
  String get errorContentBlockedMessage =>
      'Tindakanmu tidak dapat diselesaikan karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi dukungan.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Tindakanmu tidak dapat diselesaikan karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi administrator instance ini.';

  @override
  String get channelDeletedToast => 'Saluran dihapus';

  @override
  String get categoryDeletedToast => 'Kategori dihapus';

  @override
  String get channelDeleteNoPermissionTitle => 'Kamu tidak dapat menghapus ini';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Kamu tidak memiliki izin untuk menghapus saluran ini.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Kamu tidak memiliki izin untuk menghapus kategori ini.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Sudah dihapus';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Saluran ini sudah tidak ada. Mungkin sudah dihapus.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Kategori ini sudah tidak ada. Mungkin sudah dihapus.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Tidak dapat menghapus saluran ini';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Tidak dapat menghapus kategori ini';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Tidak dapat memperbarui izin saluran';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Tidak dapat menyimpan pengaturan saluran';

  @override
  String get emojiSlotsFullTitle => 'Tidak ada slot emoji yang tersedia';

  @override
  String get stickerSlotsFullTitle => 'Tidak ada slot stiker yang tersedia';

  @override
  String get emojiSomeFailedMessage =>
      'Tinjau file ini dan coba lagi dengan gambar yang lebih kecil atau lebih sederhana.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nama emoji hanya boleh berisi huruf, angka, dan garis bawah.';

  @override
  String get emojiErrorGoneTitle => 'Emoji ini sudah tidak ada';

  @override
  String get emojiRenameGoneMessage =>
      'Mungkin emoji ini sudah dihapus. Namanya dikembalikan seperti semula.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Kamu tidak dapat mengganti nama emoji ini';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk mengganti nama emoji ini. Nama dikembalikan ke nama sebelumnya.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Harap tunggu sebentar dan coba ganti nama lagi.';

  @override
  String get emojiRenameFailedMessage =>
      'Nama dikembalikan seperti semula. Silakan coba lagi sebentar lagi.';

  @override
  String get emojiDeleteGoneMessage => 'Sepertinya emoji ini sudah dihapus.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Kamu tidak dapat menghapus emoji ini';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk menghapus emoji ini.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Harap tunggu sebentar dan coba hapus lagi.';

  @override
  String get stickerTooLargeTitle => 'Stiker terlalu besar';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Layanan unggah menolak stiker ini karena ukurannya lebih besar dari $maxSize. Coba file yang lebih kecil, gambar yang lebih sederhana, atau animasi yang lebih pendek.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Terjadi kesalahan saat menyiapkan stiker ini. Coba file lain atau coba lagi sebentar lagi.';

  @override
  String get stickerUpdateFailedTitle => 'Tidak dapat memperbarui stiker ini';

  @override
  String get moderationTimeoutFailed =>
      'Gagal memberi batas waktu anggota. Coba lagi.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Gagal menghapus batas waktu. Coba lagi.';

  @override
  String get moderationKickFailed => 'Gagal mengeluarkan anggota. Coba lagi.';

  @override
  String get moderationBanFailed => 'Gagal memblokir anggota. Coba lagi.';

  @override
  String get transferOwnershipFailedTitle => 'Gagal mentransfer kepemilikan';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Kepemilikan tidak dapat dipindahkan ke $username saat ini.';
  }

  @override
  String get revokeBanFailedTitle => 'Tidak dapat mencabut pemblokiran';

  @override
  String get voiceModerationNoPermissionTitle =>
      'Kamu tidak dapat melakukan itu';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk melakukan ini pada anggota ini.';

  @override
  String get voiceModerationLeftTitle => 'Mereka meninggalkan panggilan';

  @override
  String get voiceModerationLeftMessage =>
      'Anggota ini sudah tidak terhubung ke suara.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Anggota tidak ditemukan';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Anggota ini tidak lagi berada di komunitas. Segarkan dan coba lagi.';

  @override
  String get voiceJoinTimedOut =>
      'Kamu tidak bisa bergabung saat sedang diberi batas waktu.';

  @override
  String get voiceJoinClaimAccount =>
      'Klaim akunmu untuk bergabung ke saluran suara ini.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Klaim akunmu untuk memulai atau bergabung ke panggilan 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Saluran suara ini telah mencapai batas penggunanya. Coba lagi nanti atau bergabunglah dengan saluran lain.';

  @override
  String get voiceJoinConnectionLimit =>
      'Kamu sudah mencapai batas koneksi saluran suara ini.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Saluran suara ini tidak lagi tersedia.';

  @override
  String get avatarUploadFailedTitle => 'Tidak dapat mengunggah avatar';

  @override
  String get bannerUploadFailedTitle => 'Tidak dapat mengunggah banner';

  @override
  String get animatedImageUseStatic => 'Unggah gambar statis sebagai gantinya.';

  @override
  String get passkeyDeleteFailedTitle => 'Tidak dapat menghapus passkey';

  @override
  String get premiumPaymentsUnavailableTitle => 'Pembayaran tidak tersedia';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Pembayaran tidak tersedia untuk sementara. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumNoSubscriptionTitle => 'Tidak ada langganan aktif';

  @override
  String get premiumNoSubscriptionMessage =>
      'Kami tidak dapat menemukan langganan aktif di akun ini. Muat ulang dan coba lagi.';

  @override
  String get premiumAlreadyCancelingTitle => 'Sudah diatur untuk dibatalkan';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Langgananmu sudah diatur untuk dibatalkan pada akhir periode tagihanmu.';

  @override
  String get premiumNotCancelingTitle =>
      'Langganan tidak dijadwalkan untuk dibatalkan';

  @override
  String get premiumNotCancelingMessage =>
      'Langgananmu tidak diatur untuk dibatalkan, jadi tidak ada yang bisa diaktifkan kembali.';

  @override
  String get premiumCancelFailedTitle => 'Tidak dapat membatalkan langgananmu';

  @override
  String get premiumCancelFailedMessage =>
      'Terjadi kesalahan saat membatalkan langgananmu. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumReactivateFailedTitle =>
      'Tidak dapat mengaktifkan kembali langgananmu';

  @override
  String get premiumReactivateFailedMessage =>
      'Terjadi kesalahan saat mengaktifkan kembali langgananmu. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumRefundConfirmTitle =>
      'Kembalikan dana pembelian terakhirmu?';

  @override
  String get premiumRefundConfirmBody =>
      'Ini mengembalikan dana tagihan terbarumu dan membatalkan langganan terkait. Kamu tidak akan bisa mengembalikan dana sendiri lagi selama 30 hari.';

  @override
  String get premiumRefundConfirm => 'Ajukan pengembalian dana pembelian';

  @override
  String get premiumRefundIssuedToast =>
      'Pengembalian dana berhasil. Mungkin perlu beberapa hari kerja agar dana muncul.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Di luar jangka waktu pengembalian dana';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Pembelian terbarumu tidak lagi berada dalam jangka waktu pengembalian dana. Hubungi dukungan untuk masalah penagihan.';

  @override
  String get premiumRefundCooldownTitle =>
      'Kamu baru saja melakukan pengembalian dana';

  @override
  String get premiumRefundCooldownMessage =>
      'Kamu baru saja menggunakan pengembalian dana mandiri. Kamu bisa mengajukan pengembalian dana lagi setelah masa tunggunya berakhir.';

  @override
  String get premiumRefundNothingTitle => 'Tidak ada yang bisa dikembalikan';

  @override
  String get premiumRefundNothingMessage =>
      'Kami tidak dapat menemukan pembelian terbaru yang dapat dikembalikan dananya di akun ini.';

  @override
  String get premiumRefundFailedTitle =>
      'Tidak dapat mengembalikan dana pembelian ini';

  @override
  String get premiumRefundFailedMessage =>
      'Terjadi kesalahan saat memproses pengembalian danamu. Hubungi dukungan jika masalah ini terus berlanjut.';

  @override
  String get premiumVerifyEmailTitle => 'Verifikasi emailmu terlebih dahulu';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Kamu perlu memverifikasi emailmu sebelum bisa membeli $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Pembayaran tidak tersedia';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Pembayaran diblokir untuk akun ini. Hubungi $supportEmail jika kamu butuh bantuan.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Pembayaran diblokir untuk akun ini.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Tidak dapat terhubung ke $domain. Periksa koneksi internetmu, lalu coba lagi.';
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
