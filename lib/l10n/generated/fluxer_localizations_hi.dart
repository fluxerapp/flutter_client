// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class FluxerLocalizationsHi extends FluxerLocalizations {
  FluxerLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get chatJumpToPresent => 'सबसे नए मैसेज पर जाएं';

  @override
  String get chatViewingOlderMessages => 'आप पुराने मैसेज देख रहे हैं';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => 'पहले अपठित मैसेज पर जाएं';

  @override
  String get chatNewMessagesBarMarkAsRead => 'पढ़ा गया मार्क करें';

  @override
  String get chatNewMessagesBarMarkRead => 'पढ़ा गया मार्क करें';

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

    return '$compactTime से $unreadCountString+ नए मैसेज';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount नए मैसेज',
      one: '$unreadCount नया मैसेज',
    );
    return '$compactTime से $_temp0';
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

    return '$shortTime से $unreadCountString+ नए मैसेज';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount नए मैसेज',
      one: '$unreadCount नया मैसेज',
    );
    return '$shortTime से $_temp0';
  }

  @override
  String get reconnectingBody =>
      'इंस्टेंस में कुछ समस्या है।\nएक सेकंड में ठीक हो जाएगा!';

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
  String get gatewayReconnectingToast => 'फिर से कनेक्ट हो रहा है…';

  @override
  String get gatewayReconnectTryAgain => 'फिर से कोशिश करें';

  @override
  String get gatewayConnectedToast => 'कनेक्ट हो गया';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'आप ऑफ़लाइन हैं। आपके फिर से ऑनलाइन आने पर Fluxer अपने आप कनेक्ट हो जाएगा।';

  @override
  String get sessionExpiredToast =>
      'आपका सत्र समाप्त हो गया है। कृपया पुनः साइन इन करें।';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'आपका अकाउंट $date को मिटा दिया जाएगा। उससे पहले साइन इन करने पर मिटाना रद्द हो जाता है।';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'आपका अकाउंट मिटाने के लिए शेड्यूल किया गया है। मिटाने की तारीख से पहले साइन इन करने पर यह रद्द हो जाता है।';

  @override
  String get accountDeletionImmediateNotice =>
      'हम अभी आपका अकाउंट मिटा रहे हैं। अगर आपके अकाउंट में ईमेल पता है, तो काम पूरा होने पर हम आपको ईमेल करेंगे।';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'हम अभी आपका अकाउंट मिटा रहे हैं।';

  @override
  String get accountDisabledNotice =>
      'आपका अकाउंट डिसेबल है। जब भी आप इसका इस्तेमाल करना चाहें, फिर से साइन इन करें।';

  @override
  String splashStartupFailed(String error) {
    return 'शुरू करने में विफल: $error';
  }

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get splashConnectionLost => 'कनेक्शन टूट गया';

  @override
  String get splashViewOnStatusPage => 'स्थिति पृष्ठ पर देखें';

  @override
  String get splashConnectionIssuesPrompt => 'कनेक्शन में समस्या है?';

  @override
  String get splashStatusPageLink => 'स्थिति पृष्ठ';

  @override
  String get splashReadIncident => 'घटना पढ़ें';

  @override
  String get splashIncidentHistory => 'घटना इतिहास';

  @override
  String get nagbarLearnMore => 'और जानें';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return '$localizedTime के लिए रखरखाव निर्धारित है। अनुमानित अवधि: $duration।';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'रखरखाव जारी है। अनुमानित अवधि: $duration।';
  }

  @override
  String get nagbarMaintenanceComplete => 'रखरखाव पूरा हो गया है।';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'नमस्ते $displayName, एक्सेस खोने से बचने के लिए अपना अकाउंट क्लेम करें।';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'नमस्ते $displayName, कृपया अपना ईमेल पता वेरिफ़ाई करें।';
  }

  @override
  String get verificationResendEmail => 'ईमेल फिर से भेजें';

  @override
  String get verificationEmailSent =>
      'वेरिफ़िकेशन ईमेल भेजा गया है। अपना इनबॉक्स देखें।';

  @override
  String get verificationEmailRateLimited =>
      'आपने बहुत ज़्यादा वेरिफ़िकेशन ईमेल का अनुरोध किया है। कृपया कुछ देर इंतज़ार करें और फिर से कोशिश करें।';

  @override
  String get nagbarOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get systemPermissionSettingsTitle => 'अनुमति सक्षम करें';

  @override
  String get systemPermissionSettingsOpenSettings => 'सेटिंग्स खोलें';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName को आपके माइक्रोफ़ोन तक पहुँच नहीं है। आप इसे अपनी डिवाइस गोपनीयता सेटिंग्स में सक्षम कर सकते हैं।';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName को आपके कैमरे तक पहुँच नहीं है। आप इसे अपनी डिवाइस की गोपनीयता सेटिंग्स में सक्षम कर सकते हैं।';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName को आपकी फ़ोटो लाइब्रेरी तक पहुँच नहीं है। आप इसे अपनी डिवाइस की गोपनीयता सेटिंग्स में सक्षम कर सकते हैं।';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName को सूचनाएं भेजने की अनुमति नहीं है। आप इसे अपनी डिवाइस सेटिंग में चालू कर सकते हैं।';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'आपकी सदस्यता का नवीनीकरण विफल हो गया है, लेकिन आपके पास $productName के लाभ $graceDate तक उपलब्ध रहेंगे। अभी कार्रवाई करें, नहीं तो आप सभी लाभ खो देंगे।';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'आपकी $productName सदस्यता रिन्यू नहीं हो पाई। $graceDate तक आपके $productName फ़ायदे बने रहेंगे।';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'आपकी $productName सदस्यता समाप्त हो गई है। अपने लाभों को बनाए रखने के लिए अभी नवीनीकृत करें।';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'आपकी $productName सदस्यता खत्म हो गई है।';
  }

  @override
  String get nagbarManageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullName में आपका स्वागत है। अपने $productName के फ़ायदे देखें और अपनी सदस्यता प्रबंधित करें।';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName की सुविधाएं देखें';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'आपके उपहार इन्वेंट्री में एक नया उपहार कोड इंतज़ार कर रहा है।';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'आपके उपहार इन्वेंट्री में $count नए उपहार कोड इंतज़ार कर रहे हैं।';
  }

  @override
  String get nagbarViewGiftInventory => 'उपहार इन्वेंट्री देखें';

  @override
  String get nagbarVisionaryMfa =>
      'अपने Visionary खाते को सुरक्षित करने के लिए दो-चरणीय प्रमाणीकरण सक्षम करें।';

  @override
  String get nagbarEnableMfa => '2FA सक्षम करें';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'सूचनाएं चालू करें ताकि आप संदेश और उल्लेख न चूकें।';

  @override
  String get nagbarEnableNotifications => 'नोटिफ़िकेशन चालू करें';

  @override
  String get email => 'ईमेल';

  @override
  String get emailInvalid => 'कृपया एक मान्य ईमेल पता दर्ज करें।';

  @override
  String get password => 'पासवर्ड';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get logIn => 'लॉग इन करें';

  @override
  String get logInWithPasskey => 'पासकी से लॉग इन करें';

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
          'साइन इन करके, आप <terms>सेवा की शर्तों</terms> और <privacy>गोपनीयता नीति</privacy> से सहमत होते हैं।',
      'terms':
          'साइन इन करके, आप <terms>सेवा की शर्तों</terms> से सहमत होते हैं।',
      'other':
          'साइन इन करके, आप <privacy>गोपनीयता नीति</privacy> से सहमत होते हैं।',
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
    return '$provider के साथ जारी रखें';
  }

  @override
  String get organizationSsoProvider =>
      'अपने संगठन के सिंगल साइन-ऑन प्रोवाइडर से साइन इन करें।';

  @override
  String get failedToStartSso => 'SSO शुरू नहीं हो पाया';

  @override
  String get ssoCancelled => 'SSO लॉगिन रद्द कर दिया गया';

  @override
  String preferSso(String provider) {
    return 'SSO का उपयोग करना पसंद है? $provider के साथ जारी रखें।';
  }

  @override
  String get needAccountPrompt => 'अकाउंट चाहिए? ';

  @override
  String get register => 'रजिस्टर करें';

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
  String get orDivider => 'या';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ipAuthCheckEmail => 'अपना ईमेल देखें';

  @override
  String ipAuthDescription(String email) {
    return 'हमने इस लॉगिन को अधिकृत करने के लिए एक लिंक भेजा है। कृपया अपना इनबॉक्स $email पर खोलें।';
  }

  @override
  String get ipAuthConnectionLost => 'कनेक्शन टूट गया';

  @override
  String get ipAuthConnectionLostDescription =>
      'ऑथराइज़ेशन का इंतज़ार करते समय हमारा कनेक्शन टूट गया। कृपया फिर से कोशिश करें।';

  @override
  String get ipAuthLinkExpired => 'साइन-इन लिंक समाप्त हो गया';

  @override
  String get ipAuthLinkExpiredDescription =>
      'यह प्राधिकरण लिंक समाप्त हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get ipAuthResendEmail => 'ईमेल फिर से भेजें';

  @override
  String get ipAuthResent => 'फिर से भेजा गया';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get back => 'वापस';

  @override
  String get next => 'आगे';

  @override
  String get create => 'बनाएँ';

  @override
  String get mfaTitle => 'दो-कारक प्रमाणीकरण';

  @override
  String get mfaChooseMethod => 'एक सत्यापन विधि चुनें';

  @override
  String get mfaMethodTotp => 'ऑथेंटिकेटर ऐप';

  @override
  String get mfaMethodWebauthn => 'सुरक्षा कुंजी / पासकी';

  @override
  String get mfaTotpDescription =>
      'अपने ऑथेंटिकेटर ऐप से 6 अंकों का कोड या अपने बैकअप कोड में से एक दर्ज करें।';

  @override
  String get mfaCodeLabel => 'कोड';

  @override
  String get mfaTryAnotherMethod => 'कोई और तरीका आज़माएँ';

  @override
  String get mfaPasskeyUnavailable =>
      'इस इंस्टेंस की पासकी इस ऐप में काम नहीं करतीं, और आपके अकाउंट में वेरिफ़िकेशन का कोई दूसरा तरीका नहीं है। इसके बजाय वेब पर साइन इन करें।';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'इसके बजाय सुरक्षा कुंजी/पासकी आज़माएँ';

  @override
  String get mfaUseBackupCode => 'बैकअप कोड इस्तेमाल करें';

  @override
  String get mfaUseAuthenticatorCode => 'ऑथेंटिकेटर ऐप का कोड इस्तेमाल करें';

  @override
  String get accountSelectorTitle => 'कोई अकाउंट चुनें';

  @override
  String get accountSelectorDescription =>
      'जारी रखने के लिए कोई अकाउंट चुनें, या कोई दूसरा जोड़ें।';

  @override
  String get accountAdd => 'अकाउंट जोड़ें';

  @override
  String get accountRemoveDescription =>
      'इससे इस अकाउंट का सेव किया गया सेशन हट जाएगा।';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifier से साइन आउट करें?';
  }

  @override
  String get accountExpired => 'समय-सीमा समाप्त';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name के लिए आपका सत्र समाप्त हो गया है। फिर से लॉग इन करें।';
  }

  @override
  String get accountManageTitle => 'अकाउंट प्रबंधित करें';

  @override
  String get accountSwitchFailed =>
      'अकाउंट स्विच नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String get profileTabMenuSwitchAccounts => 'अकाउंट बदलें';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'स्टेटस सेट करें';

  @override
  String get statusOnlineStatusSection => 'ऑनलाइन स्टेटस';

  @override
  String get statusOnline => 'ऑनलाइन';

  @override
  String get statusIdle => 'निष्क्रिय';

  @override
  String get statusDnd => 'परेशान न करें';

  @override
  String get statusInvisible => 'अदृश्य';

  @override
  String get statusOffline => 'ऑफ़लाइन';

  @override
  String get statusUntilIChangeIt => 'जब तक मैं इसे बदल न दूँ';

  @override
  String get statusDontClear => 'साफ़ न करें';

  @override
  String get statusFor10Seconds => '10 सेकंड के लिए';

  @override
  String get statusClearAfter10Seconds => '10 सेकंड';

  @override
  String get statusClearAfter15Minutes => '15 मिनट';

  @override
  String get statusClearAfter30Minutes => '30 मिनट';

  @override
  String get statusClearAfter1Hour => '1 घंटा';

  @override
  String get statusClearAfter3Hours => '3 घंटे';

  @override
  String get statusClearAfter4Hours => '4 घंटे';

  @override
  String get statusClearAfter8Hours => '8 घंटे';

  @override
  String get statusClearAfter24Hours => '24 घंटे';

  @override
  String get statusClearAfter3Days => '3 दिन';

  @override
  String get statusDndDescription => 'आपको डेस्कटॉप पर सूचनाएं नहीं मिलेंगी';

  @override
  String get statusInvisibleDescription => 'आप ऑफ़लाइन दिखेंगे';

  @override
  String get customStatusSetTitle => 'कस्टम स्टेटस सेट करें';

  @override
  String get customStatusCurrentHint => 'कस्टम स्टेटस';

  @override
  String get customStatusClear => 'कस्टम स्टेटस हटाएँ';

  @override
  String get customStatusPlaceholder => 'क्या चल रहा है?';

  @override
  String get customStatusChooseEmoji => 'एक इमोजी चुनें';

  @override
  String get customStatusClearAfter => 'हटाने का समय';

  @override
  String get customStatusSave => 'सेव करें';

  @override
  String get accountActive => 'सक्रिय अकाउंट';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get suspendedTemporaryTitle => 'खाता निलंबित';

  @override
  String get suspendedBannedTitle => 'अकाउंट बैन किया गया';

  @override
  String get suspendedClosedTitle => 'अकाउंट बंद किया गया';

  @override
  String get suspendedWhatHappened => 'क्या हुआ';

  @override
  String get suspendedWhy => 'वजह';

  @override
  String get suspendedHowWeDecided => 'हमने फैसला कैसे लिया';

  @override
  String get suspendedHowToAppeal => 'अपील कैसे करें';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'हमारी टीम का नोट: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'फैसला ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'नियम: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'अगर आपको लगता है कि हमसे गलती हुई है, तो $email पर ईमेल करें और अपना यूज़रनेम शामिल करें।';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'अगर आपको लगता है कि हमसे गलती हुई है, तो $deadline तक $email पर ईमेल करें। फैसला ID और अपना यूज़रनेम शामिल करें। अपील मुफ़्त है, और हर अपील की समीक्षा एक व्यक्ति करता है।';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'अगर आपको लगता है कि हमसे गलती हुई है, तो $deadline तक $email पर ईमेल करें। हो सके तो अपने अकाउंट वाले ईमेल पते से लिखें, और फैसला ID शामिल करें। अपील मुफ़्त है, और हर अपील की समीक्षा एक व्यक्ति करता है।';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'हमसे अपना अकाउंट और डेटा मिटाने के लिए कहने के लिए, अपने अकाउंट वाले पते से $email पर ईमेल करें।';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'हमसे अपना अकाउंट और डेटा मिटाने के लिए कहने के लिए, $email पर ईमेल करें और अपना यूज़रनेम शामिल करें।';
  }

  @override
  String get suspendedBackToLogin => 'लॉगिन पर वापस जाएं';

  @override
  String get forgotPasswordTitle => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordDescription =>
      'अपना ईमेल पता डालें और हम आपको पासवर्ड रीसेट करने के लिए एक लिंक भेजेंगे।';

  @override
  String get forgotPasswordSubmit => 'रीसेट लिंक भेजें';

  @override
  String get forgotPasswordSentTitle => 'अपना ईमेल देखें';

  @override
  String get forgotPasswordSentDescription =>
      'हमने आपके ईमेल पते पर पासवर्ड रीसेट करने के निर्देश भेज दिए हैं। कृपया अपना इनबॉक्स देखें और पासवर्ड रीसेट करने के लिए लिंक का पालन करें।';

  @override
  String get forgotPasswordBackToLogin => 'लॉगिन पर वापस जाएं';

  @override
  String get resetPasswordTitle => 'नया पासवर्ड सेट करें';

  @override
  String get resetPasswordDescription =>
      'अपना पासवर्ड रीसेट करने की प्रक्रिया पूरी करने के लिए नीचे अपना नया पासवर्ड दर्ज करें।';

  @override
  String get resetPasswordNewPassword => 'नया पासवर्ड';

  @override
  String get resetPasswordConfirm => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get resetPasswordSubmit => 'पासवर्ड रीसेट करें';

  @override
  String get resetPasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get recoverAccountTitle => 'अपना खाता रिकवर करें';

  @override
  String get recoverAccountDescription =>
      'अपना यूज़रनेम और अपनी रिकवरी किट से रिकवरी की दर्ज करें, फिर एक नया पासवर्ड चुनें।';

  @override
  String get recoverAccountNoKit =>
      'कोई रिकवरी किट नहीं है? पासवर्ड रीसेट लिंक के लिए इस इंस्टेंस के एडमिन से पूछें।';

  @override
  String get recoveryKitTitle => 'आपकी रिकवरी किट';

  @override
  String get recoveryKitCreatedDescription =>
      'अगर आप अपना पासवर्ड भूल जाते हैं, तो यह किट आपके खाते में वापस आने का एकमात्र तरीका है। इसे सुरक्षित जगह पर रखें, जैसे पासवर्ड मैनेजर या प्रिंट की हुई कॉपी।';

  @override
  String get recoveryKitReplacedDescription =>
      'आपका पुराना रिकवरी किट अब काम नहीं करता है। इस नए किट को कहीं सुरक्षित रखें।';

  @override
  String get recoveryKitRecoveredDescription =>
      'आपका पासवर्ड रीसेट हो गया है। आपकी पुरानी रिकवरी किट अब काम नहीं करेगी। इस नई किट को कहीं सुरक्षित रखें।';

  @override
  String get recoveryKitWarning =>
      'इस कुंजी वाला कोई भी व्यक्ति आपका पासवर्ड रीसेट कर सकता है। इसे कभी भी साझा न करें।';

  @override
  String get recoveryKitKeyLabel => 'रिकवरी कुंजी';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName रिकवरी किट';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'इस पेज को सुरक्षित रखें। यदि आप अपना पासवर्ड भूल जाते हैं, तो आप अपने खाते में वापस जाने के लिए इसका उपयोग कर सकते हैं। इस रिकवरी कुंजी वाला कोई भी व्यक्ति आपका पासवर्ड रीसेट कर सकता है, इसलिए इसे कभी भी साझा न करें।';

  @override
  String get recoveryKitInstanceLabel => 'इंस्टेंस';

  @override
  String get recoveryKitCreatedAtLabel => 'बनाया गया';

  @override
  String get recoveryKitQrCaption =>
      'स्कैन करके अपना विवरण भरा हुआ रिकवरी पेज खोलें।';

  @override
  String get recoveryKitStepsTitle => 'अपना खाता कैसे रिकवर करें';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl पर जाएं या QR कोड स्कैन करें।';
  }

  @override
  String get recoveryKitStepEnter => 'अपना यूज़रनेम और यह रिकवरी की दर्ज करें।';

  @override
  String get recoveryKitStepPassword =>
      'एक नया पासवर्ड चुनें। आपको एक नया रिकवरी किट मिलेगा और यह वाला काम करना बंद कर देगा।';

  @override
  String get recoveryKitBackupCodesTitle => 'टू-फैक्टर बैकअप कोड';

  @override
  String get recoveryKitBackupCodesNote =>
      'हर कोड एक बार आपके ऑथेंटिकेटर ऐप की जगह काम करता है।';

  @override
  String get recoveryKitBackupCodesFailed => 'आपके बैकअप कोड लोड नहीं हो सके।';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'सहेजी गई छवि में मेरे टू-फ़ैक्टर बैकअप कोड शामिल करें';

  @override
  String get recoveryKitCopy => 'कॉपी करें';

  @override
  String get recoveryKitCopied => 'रिकवरी कुंजी कॉपी की गई';

  @override
  String get recoveryKitSaveImage => 'छवि सहेजें';

  @override
  String get recoveryKitSaved => 'रिकवरी किट सहेजी गई';

  @override
  String get recoveryKitSavedToPhotos => 'रिकवरी किट फ़ोटो में सहेजी गई';

  @override
  String get recoveryKitSaveFailed =>
      'रिकवरी किट सहेजी नहीं जा सकी। फिर से कोशिश करें या इसके बजाय कुंजी कॉपी करें।';

  @override
  String get recoveryKitAcknowledge =>
      'मैंने अपनी रिकवरी किट कहीं सुरक्षित रख ली है';

  @override
  String get recoveryKitCreateFailed =>
      'आपका रिकवरी किट नहीं बनाया जा सका। आप इसे बाद में अपनी खाता सेटिंग में बना सकते हैं।';

  @override
  String get recoveryKitSectionTitle => 'रिकवरी किट';

  @override
  String get recoveryKitSectionDescription =>
      'यह आपको अपना पासवर्ड भूल जाने पर रीसेट करने की सुविधा देता है।';

  @override
  String get recoveryKitNone => 'आपके पास अभी तक कोई रिकवरी किट नहीं है';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time को बनाया गया';
  }

  @override
  String get recoveryKitCreate => 'रिकवरी किट बनाएँ';

  @override
  String get recoveryKitCreateNew => 'नया किट बनाएँ';

  @override
  String get recoveryKitReplaceTitle => 'नया रिकवरी किट बनाएँ?';

  @override
  String get recoveryKitReplaceDescription =>
      'आपका मौजूदा किट नया किट बनने के तुरंत बाद काम करना बंद कर देगा।';

  @override
  String get recoveryKitReminderTitle => 'रिकवरी किट सहेजें';

  @override
  String get recoveryKitReminderBody =>
      'आपके खाते में कोई ईमेल पता नहीं है। यदि आप अपना पासवर्ड भूल जाते हैं, तो रिकवरी किट ही वापस आने का एकमात्र तरीका है। इसमें बस एक मिनट लगता है।';

  @override
  String get registerUsernameSignInHint =>
      'आप इस यूज़रनेम से साइन इन करते हैं। ऐसा यूज़रनेम चुनें जो आपको याद रहे।';

  @override
  String get registerUsernameTaken =>
      'यह उपयोगकर्ता नाम पहले से ही लिया हुआ है';

  @override
  String get registerUsernameAvailable => 'यह उपयोगकर्ता नाम उपलब्ध है';

  @override
  String get claimAccountUsernameDescription =>
      'अपना अकाउंट क्लेम करने के लिए एक यूज़रनेम और पासवर्ड चुनें। आप इनसे साइन इन करेंगे, इसलिए ऐसे चुनें जो आपको याद रहें।';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'आपका खाता अभी तक क्लेम नहीं किया गया है। यूज़रनेम और पासवर्ड के बिना, आप अन्य डिवाइस से साइन इन नहीं कर पाएंगे और आप अपने खाते तक पहुंच खो सकते हैं। अपने खाते को सुरक्षित करने के लिए अभी क्लेम करें।';

  @override
  String get registerTitle => 'अकाउंट बनाएँ';

  @override
  String get registerDisplayName => 'डिस्प्ले नाम (वैकल्पिक)';

  @override
  String get registerDisplayNameHint => 'लोग आपको किस नाम से बुलाएँ?';

  @override
  String get registerUsername => 'यूज़रनेम (वैकल्पिक)';

  @override
  String get registerUsernameHint => 'रैंडम यूज़रनेम के लिए खाली छोड़ दें';

  @override
  String get registerUsernameTagHint =>
      'एक 4-अंकीय टैग स्वचालित रूप से जोड़ा जाएगा ताकि विशिष्टता सुनिश्चित हो सके';

  @override
  String get registerDateOfBirth => 'जन्म तिथि';

  @override
  String get registerDateOfBirthDone => 'हो गया';

  @override
  String get registerDateOfBirthNotSet => 'सेट नहीं है';

  @override
  String get registerMonth => 'महीना';

  @override
  String get registerDay => 'दिन';

  @override
  String get registerYear => 'साल';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'मैं <terms>सेवा की शर्तों</terms> और <privacy>गोपनीयता नीति</privacy> से सहमत हूँ',
      'terms': 'मैं <terms>सेवा की शर्तों</terms> से सहमत हूँ',
      'other': 'मैं <privacy>गोपनीयता नीति</privacy> से सहमत हूँ',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'मैं सहमत हूँ कि यह इंस्टेंस आपत्तिजनक सामग्री या अपमानजनक यूज़र्स को बिल्कुल बर्दाश्त नहीं करता, और इसके एडमिनिस्ट्रेटर इन नियमों को तोड़ने वाली सामग्री और अकाउंट हटा सकते हैं।';

  @override
  String get registerConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get registerSubmit => 'अकाउंट बनाएँ';

  @override
  String get registerHaveAccount => 'पहले से ही अकाउंट है? ';

  @override
  String get registerPendingApproval =>
      'आपके अकाउंट का अनुरोध मंज़ूरी के इंतज़ार में है। एडमिन के मंज़ूर करने के बाद आप साइन इन कर सकेंगे।';

  @override
  String get registerClosed =>
      'फ़िलहाल रजिस्ट्रेशन बंद है। अकाउंट बनाने के लिए किसी एडमिन से मिला रजिस्ट्रेशन लिंक इस्तेमाल करें।';

  @override
  String get passkeyNoCredentials =>
      'इस ऐप के लिए कोई पासकी नहीं मिली। इसके बजाय ईमेल और पासवर्ड से लॉग इन करें।';

  @override
  String get passkeyNoCredentialsForAccount =>
      'इस डिवाइस पर इस अकाउंट के लिए कोई पासकी नहीं है। वह डिवाइस या पासवर्ड मैनेजर इस्तेमाल करें जिसमें आपने इसे सेव किया था।';

  @override
  String get passkeyDeviceNotSupported =>
      'यह डिवाइस पासकी का समर्थन नहीं करता है।';

  @override
  String get passkeyDomainNotAssociated =>
      'इस ऐप के लिए पासकी कॉन्फ़िगर नहीं की गई हैं। इसके बजाय ईमेल और पासवर्ड से लॉग इन करें।';

  @override
  String get passkeyTimeout =>
      'पासकी प्रमाणीकरण का समय समाप्त हो गया। कृपया पुनः प्रयास करें।';

  @override
  String get passkeyFailed =>
      'पासकी प्रमाणीकरण विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get errorUnableToCreateAccount =>
      'खाता बनाने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get errorUnableToSignIn =>
      'अभी साइन इन करने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get errorServiceUnavailable =>
      'यह इंस्टेंस अस्थायी रूप से अनुपलब्ध है। थोड़ी देर में पुनः प्रयास करें।';

  @override
  String get errorInvalidEmailOrPassword => 'अमान्य ईमेल या पासवर्ड।';

  @override
  String get errorInvalidUsernameOrPassword =>
      'अमान्य उपयोगकर्ता नाम या पासवर्ड।';

  @override
  String get errorUnableToSendResetLink =>
      'रीसेट लिंक भेजने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get errorUnableToResetPassword =>
      'पासवर्ड रीसेट करने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get embedInviteJoin => 'कम्युनिटी में शामिल हों';

  @override
  String get embedInviteGoTo => 'कम्युनिटी पर जाएं';

  @override
  String embedInviteOnline(String count) {
    return '$count ऑनलाइन';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount सदस्य';
  }

  @override
  String get embedInviteUnknownTitle => 'अज्ञात इनवाइट';

  @override
  String get embedInviteUnknownSubtitle => 'नया इनवाइट माँगकर देखें।';

  @override
  String get embedInviteUnavailable => 'इनवाइट उपलब्ध नहीं है';

  @override
  String get embedInviteJoinGroup => 'ग्रुप में शामिल हों';

  @override
  String get embedInviteAlreadyJoined => 'पहले से शामिल हैं';

  @override
  String get embedInviteDisabled => 'इनवाइट बंद हैं';

  @override
  String get embedInvitePaused => 'इस कम्युनिटी के लिए इनवाइट रोके गए हैं।';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName ने संभावित रेड का पता लगाया है, इसलिए नए यूज़र अभी शामिल नहीं हो सकते।';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'इस कम्युनिटी ने इनवाइट रोक दिए हैं। आप बाद में फिर से कोशिश कर सकते हैं।';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName ने इस कम्युनिटी में संभावित रेड का पता लगाया है। इनवाइट रोक दिए गए हैं, इसलिए नए यूज़र अभी शामिल नहीं हो सकते हैं।';
  }

  @override
  String get inviteAcceptTitle =>
      'आपको इसमें शामिल होने के लिए आमंत्रित किया गया है';

  @override
  String get inviteAcceptJoinButton => 'कम्युनिटी में शामिल हों';

  @override
  String get inviteAcceptGoToButton => 'कम्युनिटी पर जाएं';

  @override
  String get inviteAcceptInvitesPaused => 'इनवाइट रोके गए';

  @override
  String get inviteAcceptNotFoundTitle => 'आमंत्रण अमान्य';

  @override
  String get inviteAcceptNotFoundDescription =>
      'यह आमंत्रण समाप्त हो गया हो सकता है या अमान्य हो सकता है।';

  @override
  String get invalidDeepLinkTitle => 'लिंक नहीं खोला जा सका';

  @override
  String get invalidDeepLinkDescription =>
      'यह लिंक टूटा हुआ हो सकता है, केवल वेब पर उपलब्ध हो सकता है, या आपके पास इसकी पहुँच नहीं हो सकती है। लिंक की जाँच करें और पुनः प्रयास करें।';

  @override
  String get invalidDeepLinkGoHomeButton => 'होम पर जाएं';

  @override
  String get inviteAcceptJoinGroupButton => 'ग्रुप में शामिल हों';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'आपको $inviterName ने एक ग्रुप DM में शामिल होने के लिए आमंत्रित किया है';
  }

  @override
  String get inviteAcceptSomeone => 'कोई';

  @override
  String get mentionUnknownChannel => 'अज्ञात-चैनल';

  @override
  String get channelAccessDeniedTitle => 'चैनल का एक्सेस नहीं है';

  @override
  String get channelAccessDeniedDescription =>
      'आपके पास उस चैनल का एक्सेस नहीं है जहाँ यह मैसेज भेजा गया था।';

  @override
  String get messageJumpLinkNoAccess => 'कोई एक्सेस नहीं';

  @override
  String get okay => 'ठीक है';

  @override
  String get embedThemeTitle => 'शेयर की गई थीम';

  @override
  String get embedThemeWebOnly =>
      'आप थीम केवल वेब या डेस्कटॉप पर इंपोर्ट कर सकते हैं।';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'विज़नरी (लाइफटाइम $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन $productName के',
      one: '1 दिन $productName का',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते $productName',
      one: '1 हफ़्ता $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने $productName',
      one: '1 महीना $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल का $productName',
      one: '1 साल का $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return '$creatorTag से';
  }

  @override
  String get embedGiftClaimHelp => 'अपना उपहार पाने के लिए क्लिक करें!';

  @override
  String get embedGiftAlreadyRedeemed => 'पहले ही रिडीम किया गया';

  @override
  String get embedGiftClaimAccountHelp =>
      'यह उपहार पाने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get embedGiftClaim => 'उपहार क्लेम करें';

  @override
  String get embedGiftClaimAccount => 'रिडीम करने के लिए अकाउंट क्लेम करें';

  @override
  String get embedGiftUnknownTitle => 'अज्ञात उपहार';

  @override
  String get embedGiftUnknownSubtitle =>
      'यह उपहार कोड अमान्य है या पहले ही क्लेम किया जा चुका है।';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'अपने $productName सब्सक्रिप्शन को सक्रिय करने के लिए अपना उपहार प्राप्त करें!';
  }

  @override
  String get giftAcceptAlreadyClaimed =>
      'यह उपहार पहले ही क्लेम किया जा चुका है।';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'यह उपहार iOS ऐप में क्लेम नहीं किया जा सकता। आप इसे डेस्कटॉप ऐप में क्लेम कर सकते हैं।';

  @override
  String get giftAcceptMaybeLater => 'बाद में करें';

  @override
  String get giftRedeemedToast => 'उपहार रिडीम किया गया!';

  @override
  String get giftRedeemInvalidTitle => 'अमान्य उपहार कोड';

  @override
  String get giftRedeemInvalidMessage =>
      'यह कोड अमान्य है या पहले ही इस्तेमाल किया जा चुका है।';

  @override
  String get giftRedeemAlreadyRedeemedTitle =>
      'उपहार पहले ही रिडीम किया जा चुका है';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'यह कोड पहले ही रिडीम किया जा चुका है।';

  @override
  String get giftRedeemNotFoundTitle => 'उपहार नहीं मिला';

  @override
  String get giftRedeemNotFoundMessage => 'यह कोड मौजूद नहीं है।';

  @override
  String get giftRedeemFailedTitle => 'गिफ्ट रिडीम करने में विफल';

  @override
  String get giftRedeemFailedMessage =>
      'यह उपहार रिडीम नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'यह उपहार रिडीम नहीं किया जा सकता';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'विजनरी खाते Plutonium उपहारों को रिडीम नहीं कर सकते हैं। इसके बजाय इसे किसी दोस्त के साथ साझा करने के लिए लिंक कॉपी करें।';

  @override
  String get giftCopyLink => 'उपहार लिंक कॉपी करें';

  @override
  String get privacySettings => 'गोपनीयता सेटिंग्स';

  @override
  String get privacyDirectMessages => 'डायरेक्ट मैसेज';

  @override
  String get privacyDirectMessagesDescription =>
      'इस समुदाय के अन्य सदस्यों से डायरेक्ट मैसेज की अनुमति दें';

  @override
  String get privacyBotDirectMessages => 'बॉट डायरेक्ट मैसेज';

  @override
  String get privacyBotDirectMessagesDescription =>
      'इस समुदाय के बॉट्स को आपको सीधे संदेश भेजने की अनुमति दें';

  @override
  String get privacyMutualDmsDisabled =>
      'समुदाय के एडमिन ने इस समुदाय में केवल आपसी सदस्यों से सीधे संदेश प्राप्त करना अक्षम कर दिया है।';

  @override
  String get communityDebug => 'कम्युनिटी डीबग';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get notificationSettings => 'सूचना सेटिंग';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName को म्यूट करें';
  }

  @override
  String get notificationMuteDescription =>
      'किसी समुदाय को म्यूट करने से आपको मेंशन किए जाने के अलावा, अनरीड इंडिकेटर और नोटिफ़िकेशन दिखाई नहीं देंगे';

  @override
  String get notificationCommunitySettings => 'कम्युनिटी सूचना सेटिंग';

  @override
  String get notificationAllMessages => 'सभी मैसेज';

  @override
  String get notificationOnlyMentions => 'सिर्फ़ मेंशन';

  @override
  String get notificationNothing => 'कुछ नहीं';

  @override
  String get notificationSuppressEveryone => '@everyone और @here को दबाएँ';

  @override
  String get notificationSuppressRoles => 'सभी भूमिका उल्लेखों को दबाएं';

  @override
  String get notificationMobilePush => 'मोबाइल पुश नोटिफ़िकेशन';

  @override
  String get notificationOverrides => 'सूचना ओवरराइड';

  @override
  String get notificationSelectChannel => 'कोई चैनल या श्रेणी चुनें';

  @override
  String get notificationOnlyAtMentions => 'सिर्फ़ @उल्लेखों पर';

  @override
  String get notificationMuteChannel => 'चैनल म्यूट करें';

  @override
  String get notificationUnmuteChannel => 'चैनल अनम्यूट करें';

  @override
  String get notificationUseCategoryDefault => 'श्रेणी डिफ़ॉल्ट का उपयोग करें';

  @override
  String get notificationUseCommunityDefault => 'समुदाय डिफ़ॉल्ट का उपयोग करें';

  @override
  String get notificationNoCategory => 'कोई श्रेणी नहीं';

  @override
  String get dmMarkAsRead => 'पढ़ा गया मार्क करें';

  @override
  String get dmMuteConversation => 'DM म्यूट करें';

  @override
  String get dmUnmuteConversation => 'DM अनम्यूट करें';

  @override
  String get dmPinDm => 'DM पिन करें';

  @override
  String get dmUnpinDm => 'DM अनपिन करें';

  @override
  String get dmAlwaysShowInSidebar => 'हमेशा साइडबार में दिखाएँ';

  @override
  String get dmRemoveFromAlwaysShown => 'हमेशा दिखाएँ से हटाएँ';

  @override
  String get dmCloseDm => 'DM बंद करें';

  @override
  String get dmCloseDmConfirmTitle => 'DM बंद करें';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'क्या आप वाकई $username के साथ अपना डीएम बंद करना चाहते हैं? आप इसे बाद में कभी भी फिर से खोल सकते हैं।';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'इस बातचीत में अपने मैसेज मिटाएँ?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'इससे इस बातचीत में आपके द्वारा भेजे गए सभी मैसेज हमेशा के लिए मिट जाएंगे। इसे पहले जैसा नहीं किया जा सकता।';

  @override
  String get dmCopyChannelId => 'चैनल आईडी कॉपी करें';

  @override
  String get dmChannelIdCopied => 'चैनल आईडी कॉपी की गई';

  @override
  String get dmCopyUserId => 'यूज़र आईडी कॉपी करें';

  @override
  String get dmUserIdCopied => 'यूज़र आईडी कॉपी हो गई';

  @override
  String get dmViewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get dmVoiceCall => 'वॉइस कॉल शुरू करें';

  @override
  String get incomingVoiceCallTitle => 'आने वाली वॉइस कॉल';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'स्वीकार करें';

  @override
  String get incomingVoiceCallDecline => 'अस्वीकार करें';

  @override
  String get incomingVoiceCallLabel => 'इनकमिंग कॉल';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'अनदेखा करें';

  @override
  String get directVoiceCallNotEligible =>
      'यह कॉल अभी शुरू नहीं की जा सकती। थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get voiceJoinCallFailed =>
      'इस कॉल से कनेक्ट नहीं हो सका। अपना कनेक्शन जांचें और दोबारा प्रयास करें।';

  @override
  String get voiceJoinIncomingCallFailed =>
      'इस कॉल में शामिल नहीं हो सके। अपना कनेक्शन जांचें और दोबारा प्रयास करें।';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'सर्वर पर इस कॉल को अपडेट नहीं किया जा सका। अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get dmAddNote => 'नोट जोड़ें';

  @override
  String get dmEditGroup => 'ग्रुप एडिट करें';

  @override
  String get dmInviteToCommunity => 'कम्युनिटी में आमंत्रित करें';

  @override
  String get dmBlock => 'ब्लॉक करें';

  @override
  String get dmLeaveGroup => 'ग्रुप छोड़ें';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityName का इनवाइट भेजा गया';
  }

  @override
  String get dmInviteSendFailed =>
      'इनवाइट भेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String dmGroupMemberCount(int count) {
    return '$count सदस्य';
  }

  @override
  String get dmMuteFor15Min => '15 मिनट के लिए';

  @override
  String get dmMuteFor30Min => '30 मिनट के लिए';

  @override
  String get dmMuteFor1Hour => '1 घंटे के लिए';

  @override
  String get dmMuteFor3Hours => '3 घंटे के लिए';

  @override
  String get dmMuteFor4Hours => '4 घंटे के लिए';

  @override
  String get dmMuteFor8Hours => '8 घंटे के लिए';

  @override
  String get dmMuteFor24Hours => '24 घंटे के लिए';

  @override
  String get dmMuteFor3Days => '3 दिन के लिए';

  @override
  String get dmMuteForever => 'जब तक मैं इसे वापस चालू न करूँ';

  @override
  String get dmPinGroupDm => 'ग्रुप DM पिन करें';

  @override
  String get dmUnpinGroupDm => 'ग्रुप DM को अनपिन करें';

  @override
  String get dmUnnamedGroup => 'बिना नाम का ग्रुप';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName का ग्रुप';
  }

  @override
  String get dmChangeFriendNickname => 'दोस्त का उपनाम बदलें';

  @override
  String get dmRemoveFriend => 'दोस्त हटाएँ';

  @override
  String get dmAddFriend => 'दोस्त जोड़ें';

  @override
  String get dmAcceptFriendRequest => 'फ्रेंड रिक्वेस्ट स्वीकार करें';

  @override
  String get dmIgnoreFriendRequest => 'फ्रेंड रिक्वेस्ट अनदेखा करें';

  @override
  String get dmFriendRequestSent => 'फ्रेंड रिक्वेस्ट भेजी गई';

  @override
  String get dmUnblock => 'अनब्लॉक करें';

  @override
  String get dmDebugUser => 'यूज़र को डीबग करें';

  @override
  String get dmDebugChannel => 'चैनल डीबग करें';

  @override
  String get dmDebugCategory => 'श्रेणी डीबग करें';

  @override
  String get dmPinned => 'पिन किया गया DM';

  @override
  String get dmUnpinned => 'अनपिन किया गया DM';

  @override
  String get dmMuted => 'DM म्यूट किया गया';

  @override
  String get dmUnmuted => 'DM अनम्यूट किया गया';

  @override
  String get dmRemoveFriendConfirmTitle => 'दोस्त हटाएँ';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'क्या आप वाकई $username को दोस्त के तौर पर हटाना चाहते हैं?';
  }

  @override
  String get dmBlockConfirmTitle => 'यूज़र को ब्लॉक करें';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'क्या आप वाकई $username को ब्लॉक करना चाहते हैं? वे आपको मैसेज या फ्रेंड रिक्वेस्ट नहीं भेज पाएंगे।';
  }

  @override
  String get dmFriendRequestSentToast => 'फ्रेंड रिक्वेस्ट भेजी गई';

  @override
  String get dmAddFriends => 'दोस्त जोड़ें';

  @override
  String get addFriendSheetTitle => 'दोस्त जोड़ें';

  @override
  String get addFriendUsernameLabel => 'दोस्त का यूज़रनेम';

  @override
  String get addFriendSendRequest => 'रिक्वेस्ट भेजें';

  @override
  String get addFriendNoUserFound => 'इस यूज़रनेम से कोई यूज़र नहीं मिला।';

  @override
  String get addFriendInvalidUsername =>
      'एक मान्य उपयोगकर्ता नाम दर्ज करें (Username#0000)।';

  @override
  String get addFriendOutgoingSuccess => 'फ्रेंड रिक्वेस्ट भेजी गई';

  @override
  String get addFriendClaimTitle => 'अपना अकाउंट क्लेम करें';

  @override
  String get addFriendClaimDescription =>
      'फ्रेंड रिक्वेस्ट भेजने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get addFriendVerifyTitle => 'अपना ईमेल वेरिफ़ाई करें';

  @override
  String get addFriendVerifyDescription =>
      'फ्रेंड रिक्वेस्ट भेजने से पहले आपको अपना ईमेल पता वेरिफ़ाई करना होगा।';

  @override
  String get addFriendVerifyEmail => 'ईमेल वेरिफ़ाई करें';

  @override
  String addFriendIncomingRequests(int count) {
    return 'आने वाले फ्रेंड रिक्वेस्ट ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'बाहरी मित्र अनुरोध ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'आने वाली फ्रेंड रिक्वेस्ट';

  @override
  String get addFriendOutgoingStatus => 'फ्रेंड रिक्वेस्ट भेजी गई';

  @override
  String get addFriendViewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get addFriendAccept => 'स्वीकार करें';

  @override
  String get addFriendIgnore => 'अनदेखा करें';

  @override
  String get addFriendAcceptTitle => 'फ्रेंड रिक्वेस्ट स्वीकार करें';

  @override
  String get addFriendIgnoreTitle => 'फ्रेंड रिक्वेस्ट अनदेखा करें';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userName की फ्रेंड रिक्वेस्ट स्वीकार करें?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'क्या आप $displayName की फ्रेंड रिक्वेस्ट को अनदेखा करना चाहते हैं?';
  }

  @override
  String get addFriendCancelRequest => 'अनुरोध रद्द करें';

  @override
  String get addFriendCancelRequestFailed =>
      'फ्रेंड रिक्वेस्ट रद्द नहीं की जा सकी। फिर से कोशिश करें।';

  @override
  String get addFriendNotAcceptingRequests =>
      'वे अभी फ्रेंड रिक्वेस्ट स्वीकार नहीं कर रहे हैं।';

  @override
  String get addFriendUnblockFirst =>
      'फ्रेंड रिक्वेस्ट भेजने के लिए पहले उन्हें अनब्लॉक करें।';

  @override
  String get addFriendCannotSendToSelf =>
      'आप खुद को फ्रेंड रिक्वेस्ट नहीं भेज सकते।';

  @override
  String get addFriendAlreadyFriends => 'आप पहले से ही इस यूज़र के दोस्त हैं।';

  @override
  String get addFriendClaimToSend =>
      'फ्रेंड रिक्वेस्ट भेजने के लिए साइन अप पूरा करें।';

  @override
  String get addFriendVerifyToSend =>
      'फ्रेंड रिक्वेस्ट भेजने से पहले अपना ईमेल वेरिफ़ाई करें।';

  @override
  String get addFriendFriendsListFull =>
      'आपकी या उनकी दोस्त सूची भर गई है। किसी को हटाएँ और फिर से कोशिश करें।';

  @override
  String get addFriendSendFailedTitle => 'फ्रेंड रिक्वेस्ट नहीं भेजी जा सकी';

  @override
  String get addFriendSendFailedMessage =>
      'फ्रेंड रिक्वेस्ट नहीं भेजी जा सकी। फिर से कोशिश करें।';

  @override
  String get userTagBot => 'बॉट';

  @override
  String get userTagSystem => 'सिस्टम';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'अपनी पसंद की इमोजी ढूंढें';

  @override
  String get emojiSearchEmpty => 'कोई इमोजी आपके खोज से मेल नहीं खाती';

  @override
  String get emojiAutocompleteDefaultLabel => 'डिफ़ॉल्ट इमोजी';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'यह $productName पर एक डिफ़ॉल्ट इमोजी है।';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'यह इमोजी इस समुदाय से है। आप इसे कहीं भी इस्तेमाल कर सकते हैं।';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'यह किसी कम्युनिटी का कस्टम इमोजी है।';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'यह एक समुदाय का कस्टम इमोजी है। इस इमोजी का इस्तेमाल करने के लिए लेखक से इनवाइट मांगें।';

  @override
  String get emojiInfoFromHeader => 'यह इमोजी इससे है';

  @override
  String get emojiInfoDiscoverableCommunity => 'एक्सप्लोर में लिस्टेड';

  @override
  String get emojiInfoPrivateCommunity => 'निजी समुदाय';

  @override
  String get emojiInfoVerifiedCommunity => 'वेरिफ़ाइड कम्युनिटी';

  @override
  String get emojiFrequentlyUsed => 'अक्सर इस्तेमाल किए गए';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'स्टिकर';

  @override
  String get emojiTabEmojis => 'इमोजी';

  @override
  String get gifPickerSearch => 'GIF खोजें';

  @override
  String get gifPickerSearchKlipy => 'Klipy खोजें';

  @override
  String get gifPickerSearchTenor => 'Tenor पर खोजें';

  @override
  String get gifPickerFavorites => 'पसंदीदा';

  @override
  String get gifPickerFavoritesEmptyTitle => 'अभी तक कोई पसंदीदा GIF नहीं है';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'ट्रेंडिंग GIF';

  @override
  String get gifPickerNoResultsTitle => 'कोई खोज परिणाम नहीं';

  @override
  String get gifPickerNoResultsDescription => 'कोई दूसरा सर्च टर्म आज़माएं';

  @override
  String get gifPickerLoadFailedTitle => 'GIF लोड नहीं हो सके';

  @override
  String get gifPickerLoadFailedBody =>
      'अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get emojiCategoryPeople => 'लोग';

  @override
  String get emojiCategoryNature => 'प्रकृति';

  @override
  String get emojiCategoryFood => 'खाना और पेय';

  @override
  String get emojiCategoryActivity => 'गतिविधियाँ';

  @override
  String get emojiCategoryTravel => 'यात्रा और स्थान';

  @override
  String get emojiCategoryObjects => 'वस्तुएँ';

  @override
  String get emojiCategorySymbols => 'चिह्न';

  @override
  String get emojiCategoryFlags => 'झंडे';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutonium के साथ $communityCount से $emojiCount अनलॉक करें।';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'दोबारा न दिखाएँ';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कस्टम इमोजी',
      one: '1 कस्टम इमोजी',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समुदाय',
      one: '1 समुदाय',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'सही स्टिकर ढूंढें';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'कोई स्टिकर उपलब्ध नहीं';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'स्टिकर वाली किसी कम्युनिटी से जुड़ें, ताकि आप उन्हें यहाँ इस्तेमाल कर सकें।';

  @override
  String get stickerPickerEmptyHereTitle => 'कोई स्टिकर उपलब्ध नहीं';

  @override
  String get stickerPickerEmptyHereBody =>
      'इस बातचीत में कोई स्टिकर उपलब्ध नहीं है।';

  @override
  String get stickerPickerNoResultsTitle => 'कोई स्टिकर नहीं मिला';

  @override
  String get stickerPickerNoResultsBody => 'कोई दूसरा सर्च शब्द आज़माएँ।';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium के साथ $communityCount से $stickerCount अनलॉक करें।';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टिकर',
      one: '1 स्टिकर',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'बाहरी लिंक चेतावनी';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'आप $productName छोड़ने वाले हैं';
  }

  @override
  String get externalLinkWarningDescription =>
      'बाहरी लिंक खतरनाक हो सकते हैं। कृपया सावधान रहें।';

  @override
  String get externalLinkWarningDestinationUrl => 'गंतव्य यूआरएल:';

  @override
  String get externalLinksSectionTitle => 'बाहरी लिंक';

  @override
  String get externalLinksSectionDescription =>
      'बाहरी लिंक चेतावनियों को कैसे संभाला जाए, इसे कॉन्फ़िगर करें।';

  @override
  String get externalLinkWarningTrustPrefix => 'हमेशा भरोसा करें ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — अगली बार इस चेतावनी को छोड़ें';

  @override
  String get externalLinkVisitSite => 'साइट पर जाएं';

  @override
  String get externalLinkTrustAllLabel => 'सभी बाहरी लिंक पर भरोसा करें';

  @override
  String get externalLinkStripTrackingLabel =>
      'यूआरएल से ट्रैकिंग पैरामीटर हटाएँ';

  @override
  String get externalLinkStripTrackingDescription =>
      'आपके भेजे गए मैसेज में मौजूद यूआरएल से ट्रैकिंग पैरामीटर (जैसे utm_source, fbclid, gclid) अपने आप हटा दिए जाते हैं। लिंक किसी और तक पहुँचने से पहले ही साफ़ हो जाता है।';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'सभी बाहरी लिंक पर भरोसा करें?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'इससे सभी बाहरी लिंक पर भरोसा किया जाएगा और हर डोमेन के लिए चेतावनी को छोड़ दिया जाएगा। आपके मौजूदा भरोसेमंद डोमेन बदल दिए जाएँगे। यह कम सुरक्षित है।';

  @override
  String get externalLinkTrustAllConfirmAction => 'सभी पर भरोसा करें';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'सभी लिंक पर भरोसा करना बंद करें?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'बाहरी लिंक की चेतावनियां फिर से दिखाई जाएंगी। आपको विश्वसनीय डोमेन को एक-एक करके जोड़ना होगा।';

  @override
  String get externalLinkStopTrustingAllAction => 'सभी पर भरोसा करना बंद करें';

  @override
  String get externalLinkTrustedAllDescription =>
      'सभी बाहरी लिंक विश्वसनीय हैं। चेतावनियाँ नहीं दिखाई जाएँगी।';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'आपके पास $count विश्वसनीय डोमेन हैं। बाहरी लिंक पर जाते समय बॉक्स को चेक करके और जोड़ें।';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'सक्षम होने पर, बाहरी लिंक की कोई चेतावनी नहीं दिखाई जाएगी। यह कम सुरक्षित है।';

  @override
  String get imageFileTooLarge =>
      'छवि फ़ाइल बहुत बड़ी है। कृपया 10 MB से छोटी फ़ाइल चुनें।';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'एनिमेटेड अवतारों के लिए Plutonium की आवश्यकता होती है';

  @override
  String get animatedBannersRequirePlutonium =>
      'एनिमेटेड बैनर के लिए Plutonium की आवश्यकता होती है';

  @override
  String get animatedAvifNotSupported => 'एनिमेटेड AVIF समर्थित नहीं है';

  @override
  String get animatedAvifNotSupportedBody =>
      'एनिमेटेड AVIF फ़ाइलों को क्रॉप करना और घुमाना अभी समर्थित नहीं है। यदि आप आगे बढ़ते हैं, तो इसे इसके मूल रूप में अपलोड किया जाएगा।';

  @override
  String get uploadAsIs => 'जैसा है अपलोड करें';

  @override
  String get croppingAnimatedNotSupported =>
      'एनिमेटेड इमेज को क्रॉप करना अभी समर्थित नहीं है। मूल अपलोड का उपयोग किया जाएगा।';

  @override
  String get cropAvatar => 'अवतार क्रॉप करें';

  @override
  String get cropBanner => 'बैनर क्रॉप करें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get crop => 'क्रॉप';

  @override
  String get cropTouchHint =>
      'ज़ूम करने के लिए पिंच करें, रीपोजिशन करने के लिए ड्रैग करें';

  @override
  String get cropMouseHint => 'कोनों को खींचकर आकार बदलें, अंदर खींचकर ले जाएँ';

  @override
  String get changeYourFluxerTag => 'अपना यूज़रनेम बदलें';

  @override
  String get fluxerTagDescriptionBase =>
      'यूज़रनेम में सिर्फ़ अक्षर (a-z, A-Z), नंबर (0-9) और अंडरस्कोर हो सकते हैं। यूज़रनेम केस-इनसेंसिटिव होते हैं।';

  @override
  String get fluxerTagDescriptionVisionary =>
      'उपयोगकर्ता नाम में केवल अक्षर (a-z, A-Z), संख्याएँ (0-9) और अंडरस्कोर हो सकते हैं। उपयोगकर्ता नाम केस-इनसेंसिटिव होते हैं। आप #0000 से #9999 तक कोई भी उपलब्ध 4-अंकीय टैग चुन सकते हैं।';

  @override
  String get fluxerTagDescriptionPremium =>
      'उपयोगकर्ता नाम में केवल अक्षर (a-z, A-Z), संख्याएँ (0-9) और अंडरस्कोर हो सकते हैं। उपयोगकर्ता नाम केस-संवेदी नहीं होते हैं। आप #0001 से #9999 तक कोई भी उपलब्ध 4-अंकीय टैग चुन सकते हैं।';

  @override
  String validationLengthRange(int min, int max) {
    return '$min और $max कैरेक्टर के बीच';
  }

  @override
  String get validationAllowedChars =>
      'केवल अक्षर (a-z, A-Z), संख्याएँ (0-9) और अंडरस्कोर (_)';

  @override
  String get fluxerTagAlreadyTaken => 'यूज़रनेम पहले से मौजूद है';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'उपयोगकर्ता नाम $username#$discriminator पहले से ही लिया हुआ है। जारी रखने पर आपका डिस्क्रिमिनेटर अपने आप बदल जाएगा।';
  }

  @override
  String get customTagIsTemporary => 'कस्टम टैग अस्थायी है';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'आपका कस्टम 4-अंकीय टैग तभी उपलब्ध होगा जब आपकी Plutonium सदस्यता सक्रिय होगी। जब आपकी सदस्यता $date को समाप्त हो जाएगी, तो 3-दिन की छूट अवधि के बाद आपका टैग बेतरतीब ढंग से असाइन किए गए नंबर पर वापस आ जाएगा।';
  }

  @override
  String get customTagTemporaryBody =>
      'आपका कस्टम 4-अंकीय टैग तभी उपलब्ध है जब आपकी Plutonium सदस्यता सक्रिय हो। जब आपकी सदस्यता समाप्त हो जाएगी, तो 3-दिन की छूट अवधि के बाद आपका टैग एक रैंडम रूप से असाइन किए गए नंबर पर वापस आ जाएगा।';

  @override
  String get iUnderstandContinue => 'मैं समझ गया, जारी रखें';

  @override
  String get premiumWarningPendingDiscriminator =>
      'अगर आप यह यूज़रनेम सेव करते हैं, तो आपकी Plutonium सदस्यता खत्म होने पर आपका कस्टम 4-अंकों वाला टैग एक रैंडम नंबर में बदल जाएगा। अगर आपकी सदस्यता रिन्यू नहीं हो पाती है, तो टैग बदलने से पहले आपके पास 3 दिन की छूट अवधि होगी।';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'आपकी कस्टम 4-अंकीय टैग (#$discriminator) तब तक सक्रिय है जब तक आपकी Plutonium सदस्यता सक्रिय है। यदि आपकी सदस्यता समाप्त हो जाती है या 3-दिन की छूट अवधि के बाद नवीनीकृत नहीं होती है, तो आपकी टैग एक रैंडम संख्या में वापस आ जाएगी।';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'अपने 4-अंकीय टैग को कस्टमाइज़ करें या उपयोगकर्ता नाम बदलते समय इसे रखें';

  @override
  String get fluxerTagUpdated => 'यूज़रनेम अपडेट किया गया';

  @override
  String get fluxerTagUpdateFailed =>
      'उपयोगकर्ता नाम अपडेट करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get continueAction => 'जारी रखें';

  @override
  String get profileCustomizationTitle => 'प्रोफ़ाइल कस्टमाइज़ेशन';

  @override
  String get profileCustomizationDescription =>
      'अपनी प्रोफ़ाइल का स्वरूप बदलें और लाइव प्रीव्यू देखें';

  @override
  String get usernameLabel => 'यूज़रनेम';

  @override
  String get claimAccountToChangeFluxerTag =>
      'अपना यूज़रनेम बदलने के लिए अपना अकाउंट क्लेम करें';

  @override
  String get changeFluxerTag => 'यूज़रनेम बदलें';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Plutonium के साथ अपनी 4-अंकीय टैग (#$discriminator) को अपनी पसंद के अनुसार अनुकूलित करें';
  }

  @override
  String get changeUsernameAndTagHint => 'अपना यूज़रनेम और 4-अंकीय टैग बदलें';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'आपका कस्टम टैग (#$discriminator) आपकी Plutonium सदस्यता से जुड़ा है और इसकी समय-सीमा समाप्त होने पर यह एक रैंडम टैग में बदल जाएगा।';
  }

  @override
  String get displayNameLabel => 'डिस्प्ले नाम';

  @override
  String get pronounsLabel => 'सर्वनाम';

  @override
  String get avatarLabel => 'अवतार';

  @override
  String get changeAvatar => 'अवतार बदलें';

  @override
  String get removeAvatar => 'अवतार हटाएँ';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. अधिकतम 10MB. अनुशंसित: 512×512px';

  @override
  String get bannerLabel => 'बैनर';

  @override
  String get changeBanner => 'बैनर बदलें';

  @override
  String get removeBanner => 'बैनर हटाएँ';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. अधिकतम 10MB. न्यूनतम: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'एक्सेंट रंग';

  @override
  String get accentColorDescription =>
      'आपकी प्रोफ़ाइल पर बॉर्डर और बैनर का रंग कस्टमाइज़ करता है';

  @override
  String get aboutMeLabel => 'मेरे बारे में';

  @override
  String get aboutMeHelperText =>
      'आप लिंक, इमोजी और मार्कडाउन का इस्तेमाल कर सकते हैं।';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'इमोजी';

  @override
  String get profileBadgesSettingsTitle => 'बैज';

  @override
  String get profileBadgesSettingsDescription =>
      'चुनें कि दूसरे लोग आपकी प्रोफ़ाइल पर कौन-से बैज देखें।';

  @override
  String get profileBadgesSettingsEmpty => 'आपके पास अभी कोई बैज नहीं है।';

  @override
  String get profileBadgesSettingsLoadFailed => 'आपके बैज लोड नहीं हो सके।';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'अपनी प्रोफ़ाइल पर $badgeLabel दिखाएँ';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'सभी बैज दिखाएँ';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count और बैज, सभी दिखाएँ',
      one: '+$count और बैज, सभी दिखाएँ',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'यह तभी दिखता है जब आपका Visionary बैज दिख रहा हो और सदस्यता के रूप में न दिखाया गया हो।';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium बैज गोपनीयता';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'नियंत्रित करें कि आपका Plutonium बैज दूसरों को कैसे दिखाई देता है';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium बैज को पूरी तरह से छिपाएँ';

  @override
  String get hidePlutoniumBadgeDescription =>
      'अन्य उपयोगकर्ताओं से अपना Plutonium बैज पूरी तरह से छिपाएँ';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium खरीदने की तारीख छिपाएँ';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium खरीद की तारीख छिपाएँ ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'जब आपने पहली बार Plutonium खरीदा था, तो उसे अपने बैज से हटा दें';

  @override
  String get maskVisionaryAsSubscription =>
      'विजनरी को सदस्यता के रूप में दिखाएँ';

  @override
  String get maskVisionaryDescription =>
      'अपनी विजनरी को सामान्य सदस्यता के तौर पर दिखाएँ';

  @override
  String get hideVisionaryIdBadge => 'विजनरी आईडी बैज छिपाएँ';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary ID बैज छिपाएँ (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'अपना विजनरी आईडी बैज हटाएँ';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return '$since से Operator Pass';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'मेरी प्रोफ़ाइल पर बैज दिखाएँ';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'छिपाएँ कि आपको $operatorPassName कब मिला';
  }

  @override
  String get operatorPassHideCount =>
      'छिपाएँ कि आपके पास कितने Operator Pass हैं';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. अधिकतम 10MB. अनुशंसित: 512×512px. एनिमेटेड अवतार (GIF) के लिए Plutonium की आवश्यकता होती है।';

  @override
  String get bannerPlutoniumUpsell =>
      'अपनी प्रोफ़ाइल को अलग दिखाने के लिए एक स्थिर या एनिमेटेड बैनर इमेज के साथ कस्टमाइज़ करें।';

  @override
  String get getPlutonium => 'Plutonium पाएं';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'ऐप के इस वर्ज़न में Plutonium नहीं खरीदा जा सकता।';

  @override
  String get profilePreviewLabel => 'प्रीव्यू';

  @override
  String get profilePreviewMessage => 'मैसेज करें';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName पर सदस्य बने';
  }

  @override
  String get unclaimedAccountTitle => 'क्लेम न किया गया अकाउंट';

  @override
  String get unclaimedAccountDescription =>
      'आपका खाता अभी तक दावा नहीं किया गया है। ईमेल और पासवर्ड के बिना, आप पहुंच खो सकते हैं। इसे सुरक्षित करने के लिए अभी अपने खाते का दावा करें।';

  @override
  String get claimAccount => 'अकाउंट क्लेम करें';

  @override
  String get profileTypeLabel => 'प्रोफ़ाइल प्रकार';

  @override
  String get profileTypeGlobal => 'ग्लोबल प्रोफ़ाइल';

  @override
  String get profileTypeGuildDescription =>
      'आप अपनी कम्युनिटी-विशिष्ट प्रोफ़ाइल एडिट कर रहे हैं। यह प्रोफ़ाइल सिर्फ़ इसी कम्युनिटी में दिखेगी और आपकी ग्लोबल प्रोफ़ाइल को ओवरराइड कर देगी।';

  @override
  String get communityNicknameLabel => 'कम्युनिटी उपनाम';

  @override
  String get perGuildPremiumUpsellText =>
      'अलग-अलग कम्युनिटी के लिए अपना बैनर, एक्सेंट रंग और बायो कस्टमाइज़ करने के लिए Plutonium ज़रूरी है। कम्युनिटी निकनेम, अवतार और सर्वनाम सभी के लिए मुफ़्त हैं। एनिमेटेड अवतार के लिए Plutonium ज़रूरी है।';

  @override
  String get avatarModeInherit => 'ग्लोबल प्रोफ़ाइल का उपयोग करें';

  @override
  String get avatarModeCustom => 'कस्टम इमेज का इस्तेमाल करें';

  @override
  String get avatarModeUnset => 'न दिखाएँ';

  @override
  String get profileSavedToast => 'प्रोफ़ाइल अपडेट की गई';

  @override
  String get sudoTitle => 'अपनी पहचान सत्यापित करें';

  @override
  String get sudoDescription =>
      'इस क्रिया को जारी रखने के लिए सत्यापन की आवश्यकता है।';

  @override
  String get sudoAuthenticatorCode => 'ऑथेंटिकेटर कोड';

  @override
  String get sudoMethodPassword => 'पासवर्ड';

  @override
  String get sudoMethodTotp => 'ऑथेंटिकेटर';

  @override
  String get sudoVerificationFailed =>
      'सत्यापन विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get sudoWrongPassword => 'यह पासवर्ड गलत है। फिर से कोशिश करें।';

  @override
  String get sudoEmailCodeSend => 'मुझे एक कोड ईमेल करें';

  @override
  String get sudoEmailCodeSent =>
      'हमने आपके ईमेल पते पर 6 अंकों का कोड भेजा है।';

  @override
  String get sudoEmailCodeLabel => 'ईमेल में आया कोड';

  @override
  String get sudoEmailCodeResend => 'नया कोड भेजें';

  @override
  String get sudoSsoReauthHint =>
      'यह पक्का करने के लिए कि यह आप ही हैं, फिर से साइन इन करें।';

  @override
  String get sudoSsoReauthButtonGeneric => 'फिर से साइन इन करें';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$provider से साइन इन करें';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'आपने किसी दूसरे खाते में साइन इन किया। उसी खाते से साइन इन करें जिसका आप यहाँ उपयोग कर रहे हैं।';

  @override
  String get sudoPasskeyUnavailable =>
      'इस इंस्टेंस की पासकी इस ऐप में काम नहीं करतीं। अपना ऑथेंटिकेटर ऐप या बैकअप कोड इस्तेमाल करें, या वेब पर पुष्टि करें।';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'अकाउंट';

  @override
  String get securityAccountDescription =>
      'अपना ईमेल, पासवर्ड और खाता सेटिंग प्रबंधित करें';

  @override
  String get securitySectionTitle => 'सुरक्षा';

  @override
  String get securitySectionDescription =>
      'टू-फ़ैक्टर ऑथेंटिकेशन और पासकी से अपने अकाउंट को सुरक्षित रखें';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'टू-फ़ैक्टर ऑथेंटिकेशन से अपने अकाउंट को सुरक्षित रखें';

  @override
  String get securityLoginEmailSectionTitle => 'ईमेल सेटिंग्स';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName में साइन इन करने के लिए आप जिस ईमेल पते का उपयोग करते हैं, उसे प्रबंधित करें';
  }

  @override
  String get securityLoginEmailAddressLabel => 'ईमेल पता';

  @override
  String get securityLoginNoEmailSet => 'कोई ईमेल पता सेट नहीं है';

  @override
  String get securityLoginChangeEmail => 'ईमेल बदलें';

  @override
  String get securityLoginAddEmail => 'ईमेल जोड़ें';

  @override
  String get securityLoginReveal => 'दिखाएँ';

  @override
  String get securityLoginHide => 'छिपाएँ';

  @override
  String get securityLoginPasswordSectionTitle => 'पासवर्ड';

  @override
  String get securityLoginPasswordSectionDescription =>
      'अपने खाते को सुरक्षित रखने के लिए अपना पासवर्ड बदलें';

  @override
  String get securityLoginCurrentPasswordLabel => 'वर्तमान पासवर्ड';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'पिछली बार बदला गया: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'पिछली बार बदला गया: कभी नहीं';

  @override
  String get securityLoginNoPasswordSet => 'कोई पासवर्ड सेट नहीं है';

  @override
  String get securityLoginChangePassword => 'पासवर्ड बदलें';

  @override
  String get securityLoginSetPassword => 'पासवर्ड सेट करें';

  @override
  String get passwordChangeTitle => 'पासवर्ड बदलें';

  @override
  String get passwordChangeIntroDescription =>
      'हम आपका पासवर्ड बदलने से पहले आपकी पहचान की पुष्टि करने के लिए आपके ईमेल पते पर एक सत्यापन कोड भेजेंगे।';

  @override
  String get passwordChangeStart => 'शुरू करें';

  @override
  String get passwordChangeVerifyTitle => 'अपना ईमेल वेरिफ़ाई करें';

  @override
  String get passwordChangeVerifyDescription =>
      'अपने ईमेल पते पर भेजा गया सत्यापन कोड दर्ज करें।';

  @override
  String get passwordChangeVerificationCode => 'वेरिफ़िकेशन कोड';

  @override
  String get passwordChangeVerify => 'वेरिफ़ाई करें';

  @override
  String get passwordChangeNewPasswordTitle => 'नया पासवर्ड सेट करें';

  @override
  String get passwordChangeNewPasswordDescription =>
      'अपना नया पासवर्ड नीचे दर्ज करें।';

  @override
  String get passwordChangeNewPassword => 'नया पासवर्ड';

  @override
  String get passwordChangeConfirmPassword => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get passwordChangeSubmit => 'पासवर्ड बदलें';

  @override
  String get passwordChangeSuccess => 'पासवर्ड बदल दिया गया';

  @override
  String get passwordChangePasswordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get passwordChangeInvalidCode =>
      'कोड अमान्य है या उसकी समय-सीमा समाप्त हो चुकी है';

  @override
  String get emailChangeTitle => 'ईमेल बदलें';

  @override
  String get emailChangeIntroDescription =>
      'हम आपका ईमेल पता बदलने से पहले आपकी पहचान सत्यापित करने के लिए सत्यापन कोड भेजेंगे।';

  @override
  String get emailChangeStart => 'शुरू करें';

  @override
  String get emailChangeVerifyOriginalTitle => 'वर्तमान ईमेल सत्यापित करें';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'अपने वर्तमान ईमेल पते पर भेजा गया सत्यापन कोड दर्ज करें।';

  @override
  String get emailChangeNewEmailTitle => 'नया ईमेल डालें';

  @override
  String get emailChangeNewEmailDescription =>
      'आप जिस नए ईमेल पते का उपयोग करना चाहते हैं, उसे दर्ज करें।';

  @override
  String get emailChangeNewEmailLabel => 'नया ईमेल';

  @override
  String get emailChangeNewEmailSubmit => 'वेरिफ़िकेशन कोड भेजें';

  @override
  String get emailChangeVerifyNewTitle => 'नया ईमेल सत्यापित करें';

  @override
  String get emailChangeVerifyNewDescription =>
      'अपने नए ईमेल पते पर भेजा गया सत्यापन कोड दर्ज करें।';

  @override
  String get emailChangeSuccess => 'ईमेल बदल गया';

  @override
  String get emailChangeInvalidCode =>
      'कोड अमान्य है या उसकी समय-सीमा समाप्त हो चुकी है';

  @override
  String get resend => 'फिर से भेजें';

  @override
  String resendCountdown(int seconds) {
    return 'फिर से भेजें ($secondsसेकंड)';
  }

  @override
  String get verificationCode => 'वेरिफ़िकेशन कोड';

  @override
  String get verify => 'वेरिफ़ाई करें';

  @override
  String get enable => 'चालू करें';

  @override
  String get disable => 'बंद करें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get save => 'सेव करें';

  @override
  String get securityTfaSectionTitle => 'दो-कारक प्रमाणीकरण';

  @override
  String get securityTfaSectionDescription =>
      'अपने अकाउंट में सुरक्षा की एक और लेयर जोड़ें';

  @override
  String get securityTfaAuthenticatorApp => 'ऑथेंटिकेटर ऐप';

  @override
  String get securityTfaAuthenticatorEnabled => 'दो-कारक प्रमाणीकरण चालू है';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'दो-कारक प्रमाणीकरण के लिए कोड जनरेट करने के लिए एक ऑथेंटिकेटर ऐप का उपयोग करें';

  @override
  String get securityTfaBackupCodes => 'बैकअप कोड';

  @override
  String get securityTfaBackupCodesDescription =>
      'अकाउंट रिकवरी के लिए अपने बैकअप कोड देखें और प्रबंधित करें';

  @override
  String get securityTfaViewCodes => 'कोड देखें';

  @override
  String get securityPasskeysSectionTitle => 'पासकी';

  @override
  String get securityPasskeysSectionDescription =>
      'पासवर्ड-रहित साइन-इन और दो-कारक प्रमाणीकरण के लिए पासकी का उपयोग करें';

  @override
  String get securityPasskeysRegistered => 'रजिस्टर्ड पासकी';

  @override
  String get securityPasskeysNone => 'कोई पासकी पंजीकृत नहीं है';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पासकी',
      one: 'पासकी',
    );
    return '$count $_temp0 पंजीकृत (अधिकतम 10)';
  }

  @override
  String get securityPasskeysAdd => 'पासकी जोड़ें';

  @override
  String securityPasskeysAdded(String date) {
    return 'जोड़ा गया: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'पिछली बार इस्तेमाल किया गया: $date';
  }

  @override
  String get securityPasskeysRename => 'नाम बदलें';

  @override
  String get securityPasskeysDeleteTitle => 'पासकी मिटाएँ';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'क्या आप वाकई पासकी \"$name\" को हटाना चाहते हैं?';
  }

  @override
  String get securityPasskeyNameTitle => 'पासकी को नाम दें';

  @override
  String get securityPasskeyNameLabel => 'पासकी का नाम';

  @override
  String get securityPasskeyNameHint =>
      'जैसे: YubiKey, iPhone, ऑफ़िस का कंप्यूटर';

  @override
  String get securityClaimTitle => 'सुरक्षा सुविधाएं';

  @override
  String get securityClaimDescription =>
      'दो-कारक प्रमाणीकरण और पासकी जैसे सुरक्षा फ़ीचर एक्सेस करने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get securityVerifyEmailRequired =>
      'दो-कारक प्रमाणीकरण या पासकी सेट करने से पहले आपको अपना ईमेल पता सत्यापित करना होगा।';

  @override
  String get totpEnableTitle => 'ऑथेंटिकेटर ऐप सेट अप करें';

  @override
  String get totpEnableDescription =>
      'अपने ऑथेंटिकेटर ऐप से क्यूआर कोड स्कैन करें ताकि दो-कारक प्रमाणीकरण के लिए कोड जनरेट हो सकें।';

  @override
  String get totpEnableCodeLabel => 'कोड';

  @override
  String get totpEnableCodeHint =>
      'अपने ऑथेंटिकेटर ऐप से 6-अंकीय कोड दर्ज करें';

  @override
  String get totpEnableSuccess => 'टू-फैक्टर ऑथेंटिकेशन सक्षम कर दिया गया है';

  @override
  String get totpDisableTitle => 'ऑथेंटिकेटर ऐप हटाएँ';

  @override
  String get totpDisableDescription =>
      'अपने ऑथेंटिकेटर ऐप से 6-अंकीय कोड दर्ज करें ताकि टू-फैक्टर ऑथेंटिकेशन को डिसेबल किया जा सके।';

  @override
  String get totpDisableSuccess => 'दो-कारक प्रमाणीकरण बंद किया गया';

  @override
  String get backupCodesTitle => 'बैकअप कोड';

  @override
  String get backupCodesWarning =>
      'अगर आप अपने ऑथेंटिकेटर ऐप का ऐक्सेस खो देते हैं और आपके पास ये कोड नहीं हैं, तो आप अपने अकाउंट से स्थायी रूप से लॉक हो जाएंगे। इन्हें अभी डाउनलोड या कॉपी करें और कहीं सुरक्षित जगह पर रखें।';

  @override
  String get backupCodesCopy => 'कॉपी करें';

  @override
  String get backupCodesCopied => 'बैकअप कोड क्लिपबोर्ड पर कॉपी किए गए';

  @override
  String get backupCodesAcknowledge =>
      'मैंने अपने बैकअप कोड डाउनलोड या कॉपी कर लिए हैं और उन्हें सुरक्षित स्थान पर रख दिया है।';

  @override
  String get backupCodesDone => 'हो गया';

  @override
  String get dangerZoneSectionTitle => 'खतरे का क्षेत्र';

  @override
  String get dangerZoneSectionDescription =>
      'अपरिवर्तनीय और विनाशकारी क्रियाएं';

  @override
  String get dangerZoneDisableTitle => 'अकाउंट निष्क्रिय करें';

  @override
  String get dangerZoneDisableDescription =>
      'अपना अकाउंट कुछ समय के लिए बंद करें। आप बाद में फिर से साइन इन करके इसे चालू कर सकते हैं।';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'अपना अकाउंट और निजी डेटा मिटाएँ। आप अपने मैसेज भी मिटा सकते हैं।';

  @override
  String get dangerZoneDeleteIntro =>
      'आपका अकाउंट, प्रोफ़ाइल और निजी डेटा मिटा दिया जाता है। जो मैसेज आप नहीं मिटाते, वे जहाँ भेजे गए थे वहीं रहते हैं, लेकिन आपके नाम या प्रोफ़ाइल के बिना।';

  @override
  String get dangerZoneDeleteMessagesLabel => 'मेरे मैसेज भी मिटाएँ';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'आपके अकाउंट के साथ, DM, ग्रुप DM और कम्युनिटी में आपके भेजे गए हर मैसेज को मिटा देता है।';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'अपने डेटा की कॉपी रखने के लिए, पहले $privacyDashboard में एक्सपोर्ट का अनुरोध करें।';
  }

  @override
  String get dangerZoneDeleteLater => '14 दिनों में मिटाएँ';

  @override
  String get dangerZoneDeleteLaterHint =>
      'आप इन 14 दिनों के दौरान साइन इन करके इसे रद्द कर सकते हैं।';

  @override
  String get dangerZoneDeleteSchedule => 'मिटाना शेड्यूल करें';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'इस इंस्टेंस की इंतज़ार अवधि के बाद आपका अकाउंट मिटा दिया जाता है। उससे पहले साइन इन करने पर यह रद्द हो जाता है।';

  @override
  String get dangerZoneDeleteNow => 'अभी मिटाएँ';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'अपना अकाउंट अभी मिटाएँ?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'आपका अकाउंट तुरंत मिटा दिया जाता है और इसे वापस नहीं पाया जा सकता।';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'आपकी Plutonium सदस्यता का बिल Apple देता है। अकाउंट मिटाने से यह रद्द नहीं होती, इसलिए पहले इसे App Store में रद्द करें।';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'आपकी Plutonium सदस्यता का बिल Google Play देता है। अकाउंट मिटाने से यह रद्द नहीं होती, इसलिए पहले इसे Google Play में रद्द करें।';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'आपका अकाउंट डिसेबल करने पर आपको सभी सेशन से लॉग आउट कर दिया जाएगा। आप कभी भी दोबारा लॉग इन करके अपना अकाउंट फिर से इनेबल कर सकते हैं।';

  @override
  String get dangerZoneDeleteTitle => 'अकाउंट मिटाएँ';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'अकाउंट नहीं मिटाया जा सकता';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'आप इन कम्युनिटी के मालिक हैं। अपना अकाउंट मिटाने से पहले, हर एक को मिटाएँ या किसी दूसरे सदस्य को सौंप दें।';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'किसी कम्युनिटी की सेटिंग्स खोलने के लिए उस पर टैप करें। \"कम्युनिटी मिटाएँ\" सबसे नीचे है। इसे किसी और को देने के लिए, \"सदस्य\" खोलें, किसी सदस्य पर टैप करें, उसकी प्रोफ़ाइल पर तीन बिंदुओं पर टैप करें और \"स्वामित्व ट्रांसफ़र करें\" चुनें।';

  @override
  String get claimAccountTitle => 'अपना अकाउंट क्लेम करें';

  @override
  String get claimAccountDescription =>
      'ईमेल और पासवर्ड जोड़कर अपना अकाउंट क्लेम करें। पूरा करने से पहले हम आपके ईमेल की पुष्टि करने के लिए एक वेरिफ़िकेशन कोड भेजेंगे।';

  @override
  String get claimAccountEmailLabel => 'ईमेल';

  @override
  String get claimAccountPasswordLabel => 'पासवर्ड';

  @override
  String get claimAccountSendCode => 'कोड भेजें';

  @override
  String get claimAccountVerifyDescription =>
      'इसे वेरिफ़ाई करने के लिए, हमने आपके ईमेल पर जो कोड भेजा है उसे डालें। कोड कन्फ़र्म होने के बाद आपका पासवर्ड सेट हो जाएगा।';

  @override
  String get claimAccountSuccess => 'अकाउंट सफलतापूर्वक क्लेम किया गया';

  @override
  String get genericError => 'एक त्रुटि हुई';

  @override
  String get networkErrorMessage => 'कुछ गलत हो गया। कृपया पुनः प्रयास करें।';

  @override
  String get invalidCode => 'अमान्य कोड';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल पहले',
      one: '1 साल पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने पहले',
      one: '1 महीना पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
      one: '1 घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते पहले',
      one: '1 हफ़्ते पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट में',
      one: '1 मिनट में',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे में',
      one: '1 घंटे में',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनों में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्तों में',
      one: '1 हफ़्ते में',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीनों में',
      one: '1 महीने में',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल में',
      one: '1 साल में',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'अभी';

  @override
  String get authorizedAppsTitle => 'अधिकृत ऐप्लिकेशन';

  @override
  String authorizedAppsDescription(String productName) {
    return 'इन ऐप्लिकेशन्स को आपके $productName खाते तक पहुँच प्रदान की गई है।';
  }

  @override
  String get authorizedAppsEmptyTitle => 'कोई अधिकृत ऐप्लिकेशन नहीं';

  @override
  String get authorizedAppsEmptyDescription =>
      'आपने अपने अकाउंट का एक्सेस पाने के लिए किसी भी ऐप्लिकेशन को अनुमति नहीं दी है।';

  @override
  String get authorizedAppsLoadError => 'अधिकृत ऐप्लिकेशन लोड नहीं हो पाए';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date को अधिकृत किया गया';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'अनुमतियाँ दी गईं';

  @override
  String get authorizedAppsRevoke => 'रद्द करें';

  @override
  String get authorizedAppsRevokeTitle => 'एप्लिकेशन एक्सेस रद्द करें';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'क्या आप वाकई $appName के लिए एक्सेस रद्द करना चाहते हैं? इस एप्लिकेशन के पास अब आपके खाते तक पहुंच नहीं होगी।';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'आपकी बुनियादी प्रोफ़ाइल जानकारी (यूज़रनेम, अवतार आदि) एक्सेस करना';

  @override
  String get authorizedAppsScopeEmail => 'अपना ईमेल पता देखें';

  @override
  String get authorizedAppsScopeGuilds =>
      'उन कम्युनिटी को देखें जिनके आप सदस्य हैं';

  @override
  String get authorizedAppsScopeConnections =>
      'अपने कनेक्ट किए गए अकाउंट देखें';

  @override
  String get authorizedAppsScopeBot =>
      'मांगी गई अनुमतियों के साथ किसी कम्युनिटी में बॉट जोड़ना';

  @override
  String get authorizedAppsScopeAdmin => 'प्रशासनिक एंडपॉइंट्स तक पहुँचें';

  @override
  String get applicationsTitle => 'ऐप्लिकेशन';

  @override
  String get applicationsCreate => 'ऐप्लिकेशन बनाएँ';

  @override
  String get applicationsCreateSubmit => 'बनाएँ';

  @override
  String get applicationsCreateClaimTooltip =>
      'ऐप्लिकेशन बनाने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String applicationsDocsLink(String domain) {
    return 'डॉक्यूमेंटेशन पढ़ें ($domain)';
  }

  @override
  String get applicationsLoadError => 'ऐप्लिकेशन लोड नहीं हो पा रहे हैं';

  @override
  String get applicationsLoadErrorDescription =>
      'अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get applicationsEmptyTitle => 'अभी तक कोई ऐप्लिकेशन नहीं';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName के साथ शुरुआत करने के लिए अपना पहला ऐप्लिकेशन बनाएँ।';
  }

  @override
  String applicationsCreated(String date) {
    return 'बनाया गया $date';
  }

  @override
  String get applicationsName => 'ऐप्लिकेशन का नाम';

  @override
  String get applicationsNameHint => 'मेरा ऐप्लिकेशन';

  @override
  String get applicationsNameRequired => 'ऐप्लिकेशन का नाम ज़रूरी है';

  @override
  String get applicationsBackToList => 'सूची पर वापस';

  @override
  String get applicationsDetailLoadError => 'यह ऐप्लिकेशन लोड नहीं हो सका';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'फिर से कोशिश करें या ऐप्लिकेशन सूची पर वापस जाएँ।';

  @override
  String get applicationsId => 'ऐप्लिकेशन आईडी';

  @override
  String get applicationsCopyId => 'आईडी कॉपी करें';

  @override
  String get applicationsSecretsTitle => 'सीक्रेट और टोकन';

  @override
  String get applicationsSecretsDescription =>
      'इन्हें सुरक्षित रखें। फिर से जनरेट करने पर मौजूदा इंटिग्रेशन टूट जाएँगे।';

  @override
  String get applicationsClientSecret => 'क्लाइंट सीक्रेट';

  @override
  String get applicationsBotToken => 'बॉट टोकन';

  @override
  String get applicationsRegenerate => 'फिर से जनरेट करें';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'क्लाइंट सीक्रेट फिर से जनरेट करें?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'बॉट टोकन फिर से जनरेट करें?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'फिर से जनरेट करने से मौजूदा सीक्रेट अमान्य हो जाएगा। पुराने मान का इस्तेमाल करने वाले किसी भी कोड को अपडेट करें।';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'फिर से जनरेट करने से मौजूदा टोकन अमान्य हो जाएगा। पुराने मान का इस्तेमाल करने वाले किसी भी कोड को अपडेट करें।';

  @override
  String get applicationsClientSecretRegenerated =>
      'क्लाइंट सीक्रेट फिर से जनरेट हो गया है। पुराने सीक्रेट का इस्तेमाल करने वाले किसी भी कोड को अपडेट करें।';

  @override
  String get applicationsBotTokenRegenerated =>
      'बॉट टोकन फिर से जनरेट हो गया है। पुराने टोकन का इस्तेमाल करने वाले किसी भी कोड को अपडेट करें।';

  @override
  String get applicationsRegenerateFailed =>
      'सीक्रेट रीजेनरेट नहीं किया जा सका';

  @override
  String get applicationsInfoTitle => 'ऐप्लिकेशन की जानकारी';

  @override
  String get applicationsInfoDescription =>
      'बुनियादी सेटिंग्स और अनुमत रीडायरेक्ट यूआरआई।';

  @override
  String get applicationsPublicBot => 'सार्वजनिक बॉट';

  @override
  String get applicationsPublicBotDescription =>
      'किसी को भी इस बॉट को अपनी कम्युनिटी में आमंत्रित करने की अनुमति दें।';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2 कोड ग्रांट ज़रूरी है';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'इस बॉट को आमंत्रित करते समय रीडायरेक्ट यूआरआई और ऑथराइज़ेशन कोड ज़रूरी होता है।';

  @override
  String get applicationsRedirectUris => 'रीडायरेक्ट यूआरआई';

  @override
  String get applicationsAddRedirect => 'रीडायरेक्ट जोड़ें';

  @override
  String get applicationsDeleteRedirect => 'रीडायरेक्ट यूआरआई मिटाएँ';

  @override
  String get applicationsBotProfileTitle => 'बॉट प्रोफ़ाइल';

  @override
  String get applicationsBotProfileDescription =>
      'आपके बॉट के लिए अवतार, टैग और विस्तृत प्रोफ़ाइल जानकारी।';

  @override
  String get applicationsBotAvatar => 'बॉट अवतार';

  @override
  String get applicationsUsernameRequired => 'यूज़रनेम ज़रूरी है';

  @override
  String get applicationsUsernameTooLong =>
      'यूज़रनेम ज़्यादा से ज़्यादा 32 वर्णों का होना चाहिए';

  @override
  String get applicationsUsernameInvalid =>
      'यूज़रनेम में सिर्फ़ अक्षर, नंबर और अंडरस्कोर हो सकते हैं';

  @override
  String get applicationsBotUsername => 'बॉट यूज़रनेम';

  @override
  String get applicationsDiscriminator => 'डिस्क्रिमिनेटर';

  @override
  String get applicationsBotBio => 'बॉट बायो';

  @override
  String get applicationsBotBioHint => 'एक मददगार बॉट जो कमाल के काम करता है!';

  @override
  String get applicationsNoBotBanner => 'कोई बॉट बैनर नहीं';

  @override
  String get applicationsFriendlyBot => 'फ्रेंडली बॉट';

  @override
  String get applicationsFriendlyBotDescription =>
      'यूज़र को मैन्युअल मंज़ूरी के लिए इस बॉट को फ्रेंड रिक्वेस्ट भेजने दें।';

  @override
  String get applicationsManualFriendApproval =>
      'दोस्ती के लिए मैन्युअल मंज़ूरी ज़रूरी है';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'इस बॉट को भेजी गई फ्रेंड रिक्वेस्ट को मैन्युअल मंज़ूरी की ज़रूरत है।';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 यूआरएल बिल्डर';

  @override
  String get applicationsOauthBuilderDescription =>
      'स्कोप और अनुमतियों के साथ एक ऑथोराइज़ URL बनाएँ।';

  @override
  String get applicationsScopes => 'अनुमतियाँ';

  @override
  String get applicationsRedirectUri => 'रीडायरेक्ट यूआरआई';

  @override
  String get applicationsSelectRedirectUri => 'रीडायरेक्ट यूआरआई चुनें';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'रीडायरेक्ट यूआरआई ज़रूरी है क्योंकि इस बॉट को OAuth2 कोड ग्रांट चाहिए।';

  @override
  String get applicationsRedirectRequiredScopes =>
      'जब केवल बॉट स्कोप का उपयोग नहीं किया जा रहा हो, तो रीडायरेक्ट यूआरआई ज़रूरी है।';

  @override
  String get applicationsBotPermissions => 'बॉट अनुमतियाँ';

  @override
  String get applicationsAuthorizeUrl => 'ऑथराइज़ यूआरएल';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'स्कोप चुनें (और अगर ज़रूरी हो, तो रीडायरेक्ट यूआरआई)';

  @override
  String get applicationsCopyAuthorizeUrl => 'ऑथराइज़ URL कॉपी करें';

  @override
  String get applicationsCopiedUrl => 'यूआरएल क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get applicationsDangerTitle => 'खतरे का क्षेत्र';

  @override
  String get applicationsDangerSubtitle =>
      'इसे पूर्ववत नहीं किया जा सकता। ऐप्लिकेशन हटाने से उसका बॉट भी हट जाएगा।';

  @override
  String get applicationsDangerHelper =>
      'एक बार डिलीट होने के बाद, ऐप्लिकेशन और उसके क्रेडेंशियल हमेशा के लिए हटा दिए जाते हैं।';

  @override
  String get applicationsDelete => 'ऐप्लिकेशन मिटाएँ';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं? इस कार्रवाई को पूर्ववत नहीं किया जा सकता है। बॉट उपयोगकर्ता सहित सभी संबंधित डेटा स्थायी रूप से हटा दिया जाएगा।';
  }

  @override
  String get applicationsDeleteFailed => 'ऐप्लिकेशन को हटाया नहीं जा सका';

  @override
  String get applicationsUpdated => 'ऐप्लिकेशन सफलतापूर्वक अपडेट किया गया';

  @override
  String get applicationsNoChanges => 'सेव करने के लिए कोई बदलाव नहीं';

  @override
  String get applicationsSearchBots => 'ऐप्लिकेशन और बॉट';

  @override
  String get applicationsSearchBotsDescription =>
      'अपने अकाउंट के लिए ऐप्लिकेशन और बॉट बनाएँ और मैनेज करें';

  @override
  String get applicationsSearchInfoDescription =>
      'ऐप्लिकेशन की बुनियादी बातें और रीडायरेक्ट यूआरआई एडिट करें';

  @override
  String get applicationsSearchBotProfileDescription =>
      'बॉट अवतार, टैग, बायो, बैनर और फ्रेंड रिक्वेस्ट व्यवहार को एडिट करें';

  @override
  String get applicationsSearchOauthDescription =>
      'स्कोप, रीडायरेक्ट और बॉट अनुमतियों के साथ एक ऑथराइज़ेशन यूआरएल बनाएँ';

  @override
  String get applicationsSearchSecretsDescription =>
      'क्लाइंट सीक्रेट और बॉट टोकन देखें और फिर से जनरेट करें';

  @override
  String get applicationsSearchBotsKeyword => 'बॉट';

  @override
  String get applicationsSearchDocumentation => 'डॉक्यूमेंटेशन';

  @override
  String get blockedUsersTitle => 'ब्लॉक किए गए यूज़र';

  @override
  String get blockedUsersDescription =>
      'ब्लॉक किए गए यूज़र आपको फ़्रेंड रिक्वेस्ट नहीं भेज सकते या सीधे मैसेज नहीं कर सकते।';

  @override
  String get blockedUsersEmptyTitle => 'कोई ब्लॉक किया गया यूज़र नहीं';

  @override
  String get blockedUsersEmptyDescription =>
      'आपने अभी तक किसी को ब्लॉक नहीं किया है।';

  @override
  String get blockedUsersLoadError =>
      'ब्लॉक किए गए उपयोगकर्ताओं को लोड करने में विफल';

  @override
  String get blockedUsersUnblock => 'अनब्लॉक करें';

  @override
  String get blockedUsersUnblockTitle => 'यूज़र को अनब्लॉक करें';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'क्या आप वाकई $username को अनब्लॉक करना चाहते हैं?';
  }

  @override
  String get blockedUsersCopyTag => 'यूज़रनेम कॉपी करें';

  @override
  String get blockedUsersCopyId => 'यूज़र आईडी कॉपी करें';

  @override
  String get userProfileLoadError => 'प्रोफ़ाइल लोड नहीं हो सकी';

  @override
  String get userProfileLoading => 'प्रोफ़ाइल लोड हो रही है';

  @override
  String get userProfileRetry => 'पुनः प्रयास करें';

  @override
  String get userProfileMessage => 'मैसेज करें';

  @override
  String get userProfileVoiceCall => 'वॉइस कॉल';

  @override
  String get userProfileVideoCall => 'वीडियो कॉल';

  @override
  String get userProfileEditProfile => 'प्रोफ़ाइल एडिट करें';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName स्टाफ़';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName समुदाय टीम';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName पार्टनर';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName बग हंटर';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName के सदस्य हैं $date से';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName विजनरी';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName विजनरी, $date से';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'विज़नरी आईडी #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'साझा दोस्त ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'साझा कम्युनिटी ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'साझा दोस्त';

  @override
  String get userProfileMutualCommunitiesTitle => 'साझा कम्युनिटी';

  @override
  String get userProfileNoMutualFriends => 'कोई कॉमन दोस्त नहीं मिले।';

  @override
  String get userProfileNoMutualCommunities => 'कोई कॉमन कम्युनिटी नहीं मिली।';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'उपनाम: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM खोलें';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'आपने $username को ब्लॉक कर दिया है। जब तक आप उन्हें अनब्लॉक नहीं करते, तब तक आप संदेश नहीं भेज पाएंगे।';
  }

  @override
  String get blockedUserComposerBarrierAction => 'अनब्लॉक करें';

  @override
  String get userProfileOpenDm => 'DM खोलें';

  @override
  String get userProfileNoteTitle => 'नोट';

  @override
  String get userProfileNoteVisibility => '(सिर्फ आपको दिखेगा)';

  @override
  String get userProfileNoteSave => 'सेव करें';

  @override
  String get userProfileNoteDelete => 'मिटाएँ';

  @override
  String get userProfileMemberSince => 'सदस्य बने';

  @override
  String get userProfileAboutMe => 'मेरे बारे में';

  @override
  String get userProfileRoles => 'रोल';

  @override
  String get memberRoleAdd => 'रोल जोड़ें';

  @override
  String memberRoleRemove(String roleName) {
    return '$roleName रोल हटाएँ';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'इस यूज़र के इस कम्युनिटी में कोई रोल नहीं है।';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'अभी कोई रोल नहीं है। $rolesSettingsPath में रोल जोड़ें';
  }

  @override
  String get memberRolesNoRolesAvailable => 'कोई रोल उपलब्ध नहीं है';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'इस समुदाय में इस समय असाइन करने के लिए कोई भूमिका नहीं है, लेकिन आप $rolesSettingsPath में एक नई भूमिका बना सकते हैं।';
  }

  @override
  String get guildSettingsTitle => 'कम्युनिटी सेटिंग्स';

  @override
  String get guildSettingsRolesTab => 'रोल';

  @override
  String get memberRolesConfirmOk => 'ठीक है';

  @override
  String get userProfileLocalTime => 'स्थानीय समय';

  @override
  String get profileLocalTimeSettingsTitle => 'प्रोफ़ाइल का स्थानीय समय';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'अपना समय क्षेत्र एक बार सेट कर दें ताकि डेलाइट सेविंग समय बदलने पर $productName आपका UTC ऑफ़सेट सही रख सके। दूसरे लोग सिर्फ़ आपका UTC ऑफ़सेट देख सकते हैं, आपका सटीक समय क्षेत्र पहचानकर्ता नहीं।';
  }

  @override
  String get profileLocalTimeEditButton => 'प्रोफ़ाइल का स्थानीय समय बदलें';

  @override
  String get profileLocalTimeTimezoneLabel => 'समय क्षेत्र';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'वह समय क्षेत्र चुनें जिससे $productName आपकी प्रोफ़ाइल के स्थानीय समय के लिए UTC ऑफ़सेट निकालता है।';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'समय क्षेत्र खोजें';

  @override
  String get profileLocalTimeNotSet => 'सेट नहीं है';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'जब आप प्रोफ़ाइल पर लोकल समय शेयर करना चुनते हैं, तभी दूसरे लोग आपका मौजूदा UTC ऑफ़सेट देख पाते हैं। उन्हें आपका सटीक टाइमज़ोन आईडी नहीं दिखता, जैसे $timezoneIdentifierExample। $productName वह आईडी सिर्फ़ इसलिए सेव रखता है ताकि डेलाइट सेविंग टाइम बदलने पर ऑफ़सेट अपने आप अपडेट हो सके।';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'हर कोई';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'जो कोई भी आपकी पूरी प्रोफ़ाइल देख सकता है, उसे आपका स्थानीय समय देखने की अनुमति दें';

  @override
  String get profileLocalTimePrivacyFriends => 'दोस्त';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'अपने दोस्तों को अपना स्थानीय समय देखने दें';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'कम्युनिटी सदस्य';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'आप जिन कम्युनिटी में हैं, उनके सदस्यों को अपना स्थानीय समय देखने दें';

  @override
  String get userProfileSameTimeAsYou => 'आपके जैसा ही समय';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'आपसे $duration आगे';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'आपसे $duration पीछे';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '1 घंटा',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'यूज़रनेम कॉपी करें';

  @override
  String get userProfileCopyUserId => 'यूज़र आईडी कॉपी करें';

  @override
  String get userProfileViewMainProfile => 'मुख्य प्रोफ़ाइल देखें';

  @override
  String get userProfileViewCommunityProfile => 'कम्युनिटी प्रोफ़ाइल देखें';

  @override
  String get userProfileBlockUser => 'यूज़र को ब्लॉक करें';

  @override
  String get userProfileUnblockUser => 'यूज़र को अनब्लॉक करें';

  @override
  String get userProfileRemoveFriend => 'दोस्त हटाएँ';

  @override
  String get userProfileBlockConfirmTitle => 'यूज़र को ब्लॉक करें';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'क्या आप वाकई $username को ब्लॉक करना चाहते हैं?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'यूज़र को अनब्लॉक करें';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'क्या आप वाकई $username को अनब्लॉक करना चाहते हैं?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'दोस्त हटाएँ';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'क्या आप वाकई $username को दोस्त के तौर पर हटाना चाहते हैं?';
  }

  @override
  String get userProfileFailedSaveNote => 'नोट सहेजने में विफल';

  @override
  String get userProfileChangeNickname => 'उपनाम बदलें';

  @override
  String get userProfileKick => 'किक करें';

  @override
  String get userProfileBan => 'बैन करें';

  @override
  String get userProfileTimeout => 'टाइमआउट';

  @override
  String get userProfileRemoveTimeout => 'टाइमआउट हटाएँ';

  @override
  String get userProfileTransferOwnership => 'स्वामित्व ट्रांसफ़र करें';

  @override
  String get userProfileReportMessage => 'मैसेज की रिपोर्ट करें';

  @override
  String get userProfileReportUserProfile => 'प्रोफ़ाइल की रिपोर्ट करें';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'क्या $username को किक करें?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'क्या आप निश्चित हैं कि आप $username को किक करना चाहते हैं? वे एक नए आमंत्रण के साथ फिर से शामिल हो सकते हैं।';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'टाइमआउट हटाएँ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'टाइमआउट हटाने से $username फिर से मैसेज भेज पाएंगे, रिएक्ट कर पाएंगे और वॉयस चैनल जॉइन कर पाएंगे।';
  }

  @override
  String get userProfileTransferConfirmTitle => 'स्वामित्व स्थानांतरित करें?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'क्या आप इस समुदाय का स्वामित्व $username को हस्तांतरित करना चाहते हैं? यह अपरिवर्तनीय है और आप मालिक के सभी विशेषाधिकार खो देंगे।';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username को बैन करें';
  }

  @override
  String get userProfileBanDurationLabel => 'बैन की अवधि';

  @override
  String get userProfileBanCustomSecondsLabel => 'कस्टम अवधि (सेकंड)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min से $max सेकंड तक';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'मैसेज हिस्ट्री मिटाएँ';

  @override
  String get userProfileBanDeleteNone => 'कोई भी डिलीट न करें';

  @override
  String get userProfileBanDelete24h => 'पिछले 24 घंटे';

  @override
  String get userProfileBanDelete7d => 'पिछले 7 दिन';

  @override
  String get userProfileBanReasonLabel => 'वजह (वैकल्पिक)';

  @override
  String get userProfileBanReasonHint => 'बैन करने की वजह डालें';

  @override
  String get userProfileBanSubmit => 'सदस्य को बैन करें';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username को टाइम आउट करें';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'टाइमआउट अवधि';

  @override
  String get userProfileTimeoutSubmit => 'सदस्य को टाइम आउट करें';

  @override
  String get userProfileNicknameLabel => 'उपनाम';

  @override
  String get userProfileNicknameHint => 'एक उपनाम दर्ज करें';

  @override
  String get userProfileNicknameSave => 'सेव करें';

  @override
  String userProfileKickSuccess(String username) {
    return '$username को किक कर दिया गया';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username को बैन कर दिया गया';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username को टाइम आउट कर दिया गया';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username के लिए टाइमआउट हटा दिया गया';
  }

  @override
  String get userProfileNicknameSuccess => 'उपनाम अपडेट किया गया';

  @override
  String get userProfileTransferSuccess => 'स्वामित्व ट्रांसफ़र किया गया';

  @override
  String get durationPermanent => 'स्थायी';

  @override
  String get duration60Seconds => '60 सेकंड';

  @override
  String get duration5Minutes => '5 मिनट';

  @override
  String get duration10Minutes => '10 मिनट';

  @override
  String get duration1Hour => '1 घंटा';

  @override
  String get duration12Hours => '12 घंटे';

  @override
  String get duration1Day => '1 दिन';

  @override
  String get duration3Days => '3 दिन';

  @override
  String get duration5Days => '5 दिन';

  @override
  String get duration1Week => '1 हफ़्ता';

  @override
  String get duration2Weeks => '2 हफ़्ते';

  @override
  String get duration1Month => '1 महीना';

  @override
  String get durationCustom => 'कस्टम…';

  @override
  String typingIndicatorOne(String name) {
    return '$name टाइप कर रहा है…';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 और $name2 टाइप कर रहे हैं…';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 और $name3 टाइप कर रहे हैं…';
  }

  @override
  String get typingIndicatorMultiple => 'कई लोग टाइप कर रहे हैं…';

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
  String get typingIndicatorHandful => 'कुछ लोग टाइप कर रहे हैं…';

  @override
  String get typingIndicatorSymphony => 'टाइपिंग जारी है…';

  @override
  String get typingIndicatorFiesta => 'यहां तो टाइपिंग की धूम मची है';

  @override
  String get typingIndicatorApocalypse =>
      'अरे बाप रे, इतने सारे लोग टाइप कर रहे हैं';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'खुशी है कि आप यहाँ हैं, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'नमस्ते, $username! इसे अपना ही घर समझें।';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'नमस्ते, $username! आपको यहाँ देखकर अच्छा लगा।';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'नमस्ते, $username! जब आप तैयार हों, तब शामिल हों।';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'नमस्ते $username, आपको यहां देखकर बहुत अच्छा लगा!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'नमस्ते, $username! आशा है कि आप यहाँ का आनंद लेंगे।';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'नमस्ते, $username, आपका स्वागत है!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'खुशी है कि आप आ गए, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'आपका स्वागत है, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'नमस्ते, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'नमस्ते, $username! हमें खुशी है कि आप यहाँ हैं।';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'नमस्ते, $username! उम्मीद है आपको यहां अच्छा लगेगा।';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'नमस्ते, $username! आपकी अगली बातचीत यहीं से शुरू होती है।';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'नमस्ते, $username। आपके यहाँ होने से हमें खुशी है।';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return '$username, आपको देखकर अच्छा लगा! आपका स्वागत है।';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'आप आ गए, $username! आपको हमारे साथ पाकर अच्छा लगा।';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'आप आ गए, $username! चलिए शुरू करते हैं।';
  }

  @override
  String get relativeTimeShortNow => 'अभी';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मि',
      one: '1 मि',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मि',
      one: '1 मि',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल',
      one: '1 साल',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'मेरे डिवाइस';

  @override
  String get linkedDevicesDescription =>
      'उन सभी डिवाइसों को देखें जो वर्तमान में आपके खाते में लॉग इन हैं। उन सत्रों को रद्द करें जिन्हें आप नहीं पहचानते हैं।';

  @override
  String get linkedDevicesCurrentDevice => 'मौजूदा डिवाइस';

  @override
  String get linkedDevicesOtherDevices => 'अन्य डिवाइस';

  @override
  String get linkedDevicesEnterSelection => 'चयन मोड दर्ज करें';

  @override
  String get linkedDevicesExitSelection => 'चयन मोड से बाहर निकलें';

  @override
  String get linkedDevicesSelectAll => 'सभी चुनें';

  @override
  String get linkedDevicesClearSelection => 'चयन साफ़ करें';

  @override
  String get linkedDevicesRevokeTooltip => 'डिवाइस हटाएँ';

  @override
  String get linkedDevicesSignOutAll => 'अन्य सभी डिवाइस से साइन आउट करें';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डिवाइस से साइन आउट करें',
      one: '1 डिवाइस से साइन आउट करें',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डिवाइस से साइन आउट करें',
      one: '1 डिवाइस से साइन आउट करें',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'अन्य सभी डिवाइस से साइन आउट करें';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह चयनित डिवाइसों को आपके खाते से लॉग आउट कर देगा। आपको उन डिवाइसों पर फिर से लॉग इन करना होगा।',
      one:
          'यह चयनित डिवाइस को आपके खाते से लॉग आउट कर देगा। आपको उस डिवाइस पर फिर से लॉग इन करना होगा।',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'यह चयनित डिवाइसों को आपके खाते से लॉग आउट कर देगा। आपको उन डिवाइसों पर फिर से लॉग इन करना होगा।';

  @override
  String get linkedDevicesSignOutConfirm => 'जारी रखें';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'आपको सभी लॉग आउट किए गए डिवाइस पर फिर से लॉग इन करना होगा';

  @override
  String get linkedDevicesLoadErrorTitle => 'नेटवर्क में गड़बड़ी';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'हम स्पेस-टाइम कॉन्टिनम से कनेक्ट करने में समस्या का सामना कर रहे हैं। कृपया अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'डिवाइस निरस्त किए गए',
      one: 'डिवाइस निरस्त किया गया',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'साइन आउट नहीं हो सका। कृपया पुनः प्रयास करें।';

  @override
  String get linkedDevicesUnknownOs => 'अज्ञात OS';

  @override
  String get linkedDevicesUnknownPlatform => 'अज्ञात प्लेटफ़ॉर्म';

  @override
  String get linkedDevicesViewDetails => 'विवरण देखें';

  @override
  String get linkedDevicesDetailsTitle => 'डिवाइस विवरण';

  @override
  String get linkedDevicesDetailsDevice => 'डिवाइस';

  @override
  String get linkedDevicesDetailsClient => 'क्लाइंट';

  @override
  String get linkedDevicesDetailsLocation => 'जगह';

  @override
  String get linkedDevicesDetailsIp => 'आईपी पता';

  @override
  String get linkedDevicesDetailsLastUsed => 'अंतिम उपयोग';

  @override
  String get linkedDevicesCurrentSession => 'मौजूदा सेशन';

  @override
  String get linkedDevicesUnknown => 'अज्ञात';

  @override
  String get slowmodeStatusEnabled => 'स्लोमोड चालू है';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'स्लोमोड सक्रिय है ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'स्लोमोड $durationLabel पर सेट है, लेकिन आप इससे मुक्त हैं।';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'स्लोमोड $durationLabel पर सेट है। दूसरा मैसेज भेजने से पहले इंतज़ार करें।';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'इस चैनल के लिए स्लोमोड $durationLabel पर सेट है।';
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
      'आप इस चैनल में मैसेज नहीं भेज सकते।';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName स्टाफ़ की सिस्टम घोषणाएँ। आप यहाँ जवाब नहीं दे सकते।';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'इस कम्युनिटी में मैसेजिंग अस्थायी रूप से रोक दी गई है।';

  @override
  String get channelComposerBarrierTimedOut =>
      'आपका टाइमआउट चल रहा है। टाइमआउट खत्म होने तक मैसेजिंग, रिएक्शन और वॉइस रोक दिए गए हैं।';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'इस कम्युनिटी में मैसेज भेजने के लिए आपको अपना अकाउंट क्लेम करना होगा।';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'इस कम्युनिटी में मैसेज भेजने के लिए आपको अपना ईमेल वेरिफ़ाई करना होगा।';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'इस कम्युनिटी में मैसेज भेजने के लिए आपका अकाउंट बहुत नया है।';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'आप अभी इतने समय से इस कम्युनिटी के सदस्य नहीं हैं कि मैसेज भेज सकें।';

  @override
  String get channelComposerBarrierVerifyEmail => 'ईमेल वेरिफ़ाई करें';

  @override
  String get accountLimitedNotice =>
      'आपके अकाउंट पर मैसेजिंग अभी रुकी हुई है। आगे बढ़ने के लिए अपना ईमेल देखें, बस एक आसान स्टेप पूरा करना है।';

  @override
  String get messagingPausedTextDidNotGoThrough => 'मेरा SMS नहीं गया';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail पर ईमेल करें, हमारी टीम का कोई व्यक्ति आपका अकाउंट देखेगा। आप हमारे भेजे गए ईमेल का जवाब भी दे सकते हैं।';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'आप किस देश में हैं';

  @override
  String get messagingPausedHelpCopyDetails => 'विवरण कॉपी करें';

  @override
  String get messagingPausedHelpEmailSupport => 'सपोर्ट को ईमेल करें';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'अकाउंट आईडी: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'यूज़रनेम: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'अकाउंट बनाया गया: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'देश: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'ये फ़ाइलें एक साथ भेजने के लिए बहुत बड़ी हैं';

  @override
  String get chatAttachmentDropToUpload => 'अपलोड करने के लिए फ़ाइलें छोड़ें';

  @override
  String get chatAttachmentDropToSend => 'Shift दबाकर फ़ाइलें छोड़ने पर भेजें';

  @override
  String get voiceMessageTitle => 'वॉइस मैसेज';

  @override
  String get voiceMessageHoldHint =>
      'दबाकर रिकॉर्ड करें। हटाने के लिए खींचें, लॉक करने के लिए ऊपर स्लाइड करें, या भेजने के लिए छोड़ें।';

  @override
  String get voiceMessageDiscard => 'वॉइस मैसेज हटाएँ';

  @override
  String get voiceMessageSend => 'वॉइस मैसेज भेजें';

  @override
  String get voiceMessageMicPermissionDenied =>
      'रिकॉर्डिंग शुरू नहीं कर पा रहे हैं। माइक्रोफ़ोन एक्सेस की अनुमति दें।';

  @override
  String get voiceMessageMicInUse =>
      'वॉयस मैसेज रिकॉर्ड करने के लिए वॉयस कॉल छोड़ें।';

  @override
  String get voiceMessageRecordingFailed =>
      'रिकॉर्डिंग विफल रही। फिर से कोशिश करें।';

  @override
  String get voiceMessageSendFailed =>
      'वॉइस मैसेज भेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get voiceMessagePlay => 'चलाएँ';

  @override
  String get voiceMessagePause => 'रोकें';

  @override
  String get voiceMessageSeekForward => 'आगे बढ़ाएँ';

  @override
  String get voiceMessageSeekBackward => 'पीछे जाएं';

  @override
  String get chatAttachmentEditTitle => 'अटैचमेंट एडिट करें';

  @override
  String get chatAttachmentFilenameLabel => 'फ़ाइल का नाम';

  @override
  String get chatAttachmentDescriptionLabel => 'विवरण';

  @override
  String get chatAttachmentDescriptionHint => 'वैकल्पिक ऑल्ट टेक्स्ट';

  @override
  String get chatAttachmentSpoilerLabel => 'स्पॉइलर मार्क करें';

  @override
  String get chatAttachmentRemove => 'अटैचमेंट हटाएँ';

  @override
  String get chatAttachmentDownload => 'डाउनलोड करें';

  @override
  String get chatAttachmentDownloadedToast => 'फ़ोटो में सहेजा गया';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'अटैचमेंट डाउनलोड नहीं हो सका';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'इस अटैचमेंट को सेव करने के लिए $productName को आपकी फ़ोटो लाइब्रेरी तक पहुँच चाहिए।';
  }

  @override
  String get chatAttachmentExpiredTooltip =>
      'अटैचमेंट की समय-सीमा खत्म हो गई है';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'विस्तार करें ($count पंक्तियाँ)',
      one: 'विस्तार करें ($count पंक्ति)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count लाइनें) छिपाएँ',
      one: '($count लाइन) छिपाएँ',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'विस्तार करें ($count पंक्तियाँ)',
      one: 'विस्तार करें ($count पंक्ति)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पंक्तियाँ ($count) छिपाएँ',
      one: 'पंक्ति ($count) छिपाएँ',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count लाइनें बची हैं)',
      one: '... ($count लाइन बची है)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count पंक्तियाँ बची हैं)',
      one: '... ($count पंक्ति बची है)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'पूरी फ़ाइल देखें';

  @override
  String get chatTextualPreviewChangeLanguage => 'भाषा बदलें';

  @override
  String get chatTextualPreviewSearchLanguage => 'भाषा खोजें…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'सिंटैक्स हाइलाइटिंग';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'कोई परिणाम नहीं मिला';

  @override
  String get chatTextualPreviewMoreOptions => 'ज़्यादा विकल्प';

  @override
  String get chatTextualPreviewWrapText => 'टेक्स्ट रैप करें';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'फ़ाइल इनलाइन प्रीव्यू के लिए बहुत बड़ी है (सीमा $previewLimitKb KB)।';
  }

  @override
  String get chatTextualPreviewLoadError => 'प्रीव्यू लोड नहीं हो पाया।';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'सादा टेक्स्ट';

  @override
  String get chatTextualPreviewCopy => 'कॉपी करें';

  @override
  String get chatAttachmentSourceGallery => 'गैलरी';

  @override
  String get chatAttachmentSourceCamera => 'कैमरा';

  @override
  String get chatAttachmentSourceBrowse => 'फ़ाइलें ब्राउज़ करें';

  @override
  String get chatAttachmentSpoiler => 'स्पॉइलर';

  @override
  String get chatMediaSpoilerOverlayLabel => 'स्पॉइलर';

  @override
  String get chatMediaSpoilerRevealLabel => 'स्पॉइलर दिखाएँ';

  @override
  String get matureMediaRevealButton => 'दिखाएँ';

  @override
  String get matureMediaRevealLabel => 'संवेदनशील मीडिया दिखाएँ';

  @override
  String get matureMediaAppLockedLabel =>
      'iPhone और iPad पर संवेदनशील मीडिया छिपा हुआ है।';

  @override
  String get matureMediaMinorLockedLabel =>
      'आपके अकाउंट के लिए संवेदनशील मीडिया छिपा हुआ है।';

  @override
  String get matureContentTitle => 'वयस्क सामग्री';

  @override
  String get matureCommunityTitle => 'वयस्क कम्युनिटी';

  @override
  String get matureCategoryTitle => 'वयस्क श्रेणी';

  @override
  String get matureChannelTitle => 'वयस्क चैनल';

  @override
  String get communityContentWarningTitle => 'कम्युनिटी सामग्री चेतावनी';

  @override
  String get categoryContentWarningTitle => 'श्रेणी सामग्री चेतावनी';

  @override
  String get channelContentWarningTitle => 'चैनल सामग्री चेतावनी';

  @override
  String get defaultContentWarningBody => 'इसमें संवेदनशील सामग्री है।';

  @override
  String get matureCommunityBody =>
      'यह कम्युनिटी वयस्क सामग्री के लिए चिह्नित है और इसमें ऐसी सामग्री हो सकती है जो कुछ यूज़र के लिए अनुपयुक्त हो सकती है।';

  @override
  String get matureCategoryBody =>
      'यह श्रेणी वयस्क सामग्री के लिए चिह्नित है और इसमें ऐसी सामग्री हो सकती है जो कुछ यूज़र के लिए अनुपयुक्त हो सकती है।';

  @override
  String get matureChannelBody =>
      'यह चैनल वयस्क सामग्री के लिए चिह्नित है और इसमें ऐसी सामग्री हो सकती है जो कुछ यूज़र के लिए अनुपयुक्त हो सकती है।';

  @override
  String get matureVoiceChannelBody =>
      'यह वॉइस चैनल वयस्क सामग्री के लिए चिह्नित है और इसमें ऐसी सामग्री हो सकती है जो कुछ यूज़र के लिए अनुपयुक्त हो सकती है।';

  @override
  String get matureLinkChannelBody =>
      'यह लिंक चैनल वयस्क सामग्री के लिए चिह्नित है और ऐसी सामग्री खोल सकता है जो कुछ यूज़र के लिए अनुपयुक्त हो सकती है।';

  @override
  String get matureCommunityUnavailableBody =>
      'यह वयस्क कम्युनिटी आपके अकाउंट के लिए उपलब्ध नहीं है।';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'यह वयस्क श्रेणी आपके अकाउंट के लिए उपलब्ध नहीं है।';

  @override
  String get matureChannelUnavailableBody =>
      'यह वयस्क चैनल आपके अकाउंट के लिए उपलब्ध नहीं है।';

  @override
  String get matureContentAppLockedBody =>
      'iPhone और iPad पर 18+ सामग्री बंद है। यहाँ 18+ के रूप में मार्क की गई कम्युनिटी और चैनल देखने के लिए, वेब या डेस्कटॉप पर Fluxer खोलें, अपनी सेटिंग्स में \"गोपनीयता\" पर जाएँ और \"iPhone और iPad पर 18+ सामग्री की अनुमति दें\" चालू करें।';

  @override
  String get matureMessageHiddenPreview => '18+ चैनल में मैसेज';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer इस अकाउंट पर उपलब्ध नहीं है';

  @override
  String get ageRangeUnderMinimumBody =>
      'आपके Apple Account द्वारा शेयर की गई आयु सीमा 13 से कम है। Fluxer सिर्फ़ 13 साल और उससे ज़्यादा उम्र के लोगों के लिए है।';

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
  String get matureContentProceedButton => 'आगे बढ़ें';

  @override
  String get matureContentUnderstandButton => 'मैं समझ गया/गई';

  @override
  String get matureContentOpenLinkButton => 'लिंक खोलें';

  @override
  String get sensitiveContentFriendDmLabel => 'दोस्तों के डायरेक्ट मैसेज';

  @override
  String get sensitiveContentNonFriendDmLabel => 'दूसरों के डायरेक्ट मैसेज';

  @override
  String get sensitiveContentGuildLabel => 'कम्युनिटी चैनलों में मैसेज';

  @override
  String get sensitiveContentFilterShow => 'दिखाएँ';

  @override
  String get sensitiveContentFilterBlur => 'धुंधला करें';

  @override
  String get sensitiveContentFilterBlock => 'ब्लॉक करें';

  @override
  String get sensitiveContentResetButton => 'रीसेट करें';

  @override
  String get sensitiveContentSaveButton => 'सेव करें';

  @override
  String get sensitiveContentAppLockedHint =>
      'यहाँ \"दिखाएँ\" चुनने के लिए, वेब या डेस्कटॉप पर Fluxer खोलें, अपनी सेटिंग्स में \"गोपनीयता\" पर जाएँ और \"iPhone और iPad पर 18+ सामग्री की अनुमति दें\" चालू करें।';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें अपलोड हो रही हैं',
      one: '1 फ़ाइल अपलोड हो रही है',
    );
    return '$_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '$date को समाप्त होगा';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$start और $end के बीच समाप्त हो रहा है';
  }

  @override
  String get connectionsTitle => 'कनेक्शन';

  @override
  String connectionsDescription(String productName) {
    return 'अपने $productName प्रोफ़ाइल से बाहरी खातों और डोमेन को लिंक करें। सत्यापित कनेक्शन दूसरों को देखने के लिए आपकी प्रोफ़ाइल पर प्रदर्शित किए जाएंगे।';
  }

  @override
  String get connectionsEmptyTitle => 'अभी तक कोई कनेक्शन नहीं है';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'अपने ब्लूस्काई खाते को लिंक करें या अपने प्रोफ़ाइल पर दिखाने के लिए डोमेन स्वामित्व सत्यापित करें।';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'अपनी प्रोफ़ाइल पर दिखाने के लिए डोमेन स्वामित्व सत्यापित करें।';

  @override
  String get connectionsAddBluesky => 'ब्लूस्काई';

  @override
  String get connectionsAddDomain => 'डोमेन';

  @override
  String get connectionsAddBlueskyAriaLabel => 'ब्लूस्काई कनेक्शन जोड़ें';

  @override
  String get connectionsAddDomainAriaLabel => 'डोमेन कनेक्शन जोड़ें';

  @override
  String get connectionEdit => 'एडिट करें';

  @override
  String get connectionRemove => 'हटाएँ';

  @override
  String get connectionVerifiedLabel => 'यह कनेक्शन वेरिफ़ाई हो गया है।';

  @override
  String get connectionUnverifiedLabel =>
      'यह कनेक्शन वेरिफ़ाई नहीं किया गया है।';

  @override
  String get connectionAddTitle => 'कनेक्शन जोड़ें';

  @override
  String get connectionTypeLabel => 'कनेक्शन का प्रकार';

  @override
  String get connectionHandleLabel => 'हैंडल';

  @override
  String get connectionDomainLabel => 'डोमेन';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'यह कनेक्शन आपके पास पहले से है।';

  @override
  String get connectionConnectBluesky => 'ब्लूस्काई से कनेक्ट करें';

  @override
  String get connectionContinue => 'जारी रखें';

  @override
  String get connectionVerifyTitle => 'कनेक्शन वेरिफ़ाई करें';

  @override
  String get connectionVerifyInstructions =>
      'डोमेन स्वामित्व साबित करने के लिए नीचे दिए गए रिकॉर्ड का उपयोग करें।';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT रिकॉर्ड';

  @override
  String get connectionDnsHostLabel => 'होस्ट';

  @override
  String get connectionDnsValueLabel => 'मान';

  @override
  String get connectionCopyHost => 'होस्ट कॉपी करें';

  @override
  String get connectionCopyValue => 'वैल्यू कॉपी करें';

  @override
  String get connectionCopied => 'कॉपी किया गया!';

  @override
  String get connectionTokenFileTitle => 'टोकन फ़ाइल होस्ट करें';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification** डाउनलोड करें और इसे अपने **.well-known** फ़ोल्डर में रखें ताकि हम डोमेन को मान्य कर सकें।';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification डाउनलोड करें';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'फ़ाइल में वह सत्यापन टोकन है जिसे हम **$dnsUrl** से प्राप्त करेंगे।';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Fluxer-सत्यापन सहेजें';

  @override
  String get connectionVerifyButton => 'वेरिफ़ाई करें';

  @override
  String get connectionBack => 'वापस';

  @override
  String get connectionEditTitle => 'कनेक्शन एडिट करें';

  @override
  String get connectionEditDescription =>
      'चुनें कि आपकी प्रोफ़ाइल पर यह कनेक्शन कौन देख सकता है।';

  @override
  String get connectionVisibilityEveryone => 'हर कोई';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'किसी को भी अपनी प्रोफ़ाइल पर यह कनेक्शन देखने दें';

  @override
  String get connectionVisibilityFriends => 'दोस्त';

  @override
  String get connectionVisibilityFriendsDesc =>
      'अपने दोस्तों को यह कनेक्शन देखने दें';

  @override
  String get connectionVisibilityCommunityMembers => 'कम्युनिटी सदस्य';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'आप जिन कम्युनिटी में हैं, उनके सदस्यों को यह कनेक्शन देखने दें';

  @override
  String get connectionRemoveTitle => 'कनेक्शन हटाएँ';

  @override
  String get connectionRemoveDescription =>
      'क्या आप निश्चित हैं कि आप इस कनेक्शन को हटाना चाहते हैं? इस कार्रवाई को पूर्ववत नहीं किया जा सकता है।';

  @override
  String get connectionRemoveConfirm => 'हटाएँ';

  @override
  String get connectionsLoadError => 'कनेक्शन लोड करने में विफल';

  @override
  String get connectionsReorderError => 'ऑर्डर अपडेट करने में विफल';

  @override
  String get connectionInitiateFailed =>
      'सत्यापन शुरू नहीं हो सका। दोबारा कोशिश करें।';

  @override
  String get connectionVerifyFailed =>
      'सत्यापन नहीं हो सका। अपना DNS रिकॉर्ड जांचें और पुनः प्रयास करें।';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'ब्लूस्काई ऑथराइज़ेशन शुरू नहीं हो सका।';

  @override
  String get connectionUpdateFailed => 'कनेक्शन अपडेट नहीं हो सका';

  @override
  String get connectionRemoveFailed => 'कनेक्शन हटाया नहीं जा सका';

  @override
  String get connectionTokenSavedToast => 'फ़्लक्सर-सत्यापन सहेजा गया';

  @override
  String get connectionTokenSaveFailedToast => 'फ़ाइल सहेजी नहीं जा सकी';

  @override
  String get connectionEnterHandle => 'ब्लूस्काई हैंडल दर्ज करें।';

  @override
  String get connectionEnterDomain => 'एक डोमेन दर्ज करें।';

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
  String get lookAndFeelThemeSectionTitle => 'थीम';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'सिस्टम, डार्क, कोल या लाइट अपीयरेंस में से चुनें।';

  @override
  String get lookAndFeelHdrSectionTitle => 'हाई डायनामिक रेंज';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'नियंत्रित करें कि HDR-सक्षम मॉनिटर पर HDR इमेज कैसे दिखें।';

  @override
  String get lookAndFeelHdrFullName => 'फुल डायनामिक रेंज';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR इमेज को पूरी ब्राइटनेस और कलर रेंज में दिखाएँ।';

  @override
  String get lookAndFeelHdrStandardName => 'सामान्य रेंज';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR इमेज को सामान्य रेंज में टोन-मैप करें, जिससे पीक ब्राइटनेस कम हो जाएगी।';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'हाई डायनामिक रेंज डिस्प्ले मोड';

  @override
  String get lookAndFeelThemeDark => 'डार्क थीम';

  @override
  String get lookAndFeelThemeDarkLegacy => 'डार्क (पुराना) थीम';

  @override
  String get lookAndFeelThemeCoal => 'कोल थीम';

  @override
  String get lookAndFeelThemeLight => 'लाइट थीम';

  @override
  String get lookAndFeelThemeSystem => 'सिस्टम थीम';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'सभी डिवाइस पर थीम सिंक करें';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'सक्षम होने पर, थीम परिवर्तन आपकी सभी डिवाइसों पर सिंक हो जाएंगे। अक्षम होने पर, यह डिवाइस अपनी थीम सेटिंग का उपयोग करेगी।';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'सिस्टम थीम इस डिवाइस पर आपकी सिस्टम की प्राथमिकता को ट्रैक करने के लिए सिंक को स्वचालित रूप से अक्षम कर देती है।';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'आपके खाते में थीम सिंक नहीं हो सकी। कृपया पुनः प्रयास करें।';

  @override
  String get lookAndFeelThemeColorsTitle => 'थीम के रंग';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'इस डिवाइस के लिए थीम के अलग-अलग रंग कस्टमाइज़ करें।';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode एडिट हो रहा है';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'थीम स्टूडियो सिंक';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'थीम स्टूडियो के रंग इस्तेमाल करें';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'चालू होने पर, डेस्कटॉप पर थीम स्टूडियो में किए गए रंग बदलाव इस डिवाइस पर लागू होते हैं। बंद होने पर, यह डिवाइस अपने रंग रखता है।';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'रंग बदलाव थीम स्टूडियो को भेजें';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'चालू होने पर, यहाँ बदले गए रंग आपके दूसरे डिवाइस पर थीम स्टूडियो में सिंक होते हैं। बंद होने पर, डेस्कटॉप थीम स्टूडियो अपने रंग रखता है।';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'डेस्कटॉप थीम स्टूडियो के रंग बदलाव इस डिवाइस पर लागू नहीं होंगे।';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'मुख्य रंग';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'अगर आपने चैट वॉलपेपर सेट किया है, तो आपको यह रंग नहीं दिखेगा।';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode के सभी रंग रीसेट करें';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'थीम के रंग रीसेट करें?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'इससे इस डिवाइस पर $mode के लिए आपके कस्टम रंग हट जाएंगे।';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'ब्रांड और बटन';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'चैट और मैसेज';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'साइडबार और नेविगेशन';

  @override
  String get lookAndFeelThemeColorsGroupText => 'टेक्स्ट';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'हेडर';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'स्टेटस';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'एम्बेड और मेंशन';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'एक्सेंट और अलर्ट';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'सतहें और कंट्रोल';

  @override
  String get lookAndFeelChatFontScalingTitle => 'चैट फ़ॉन्ट स्केलिंग';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'चैट एरिया में फ़ॉन्ट का साइज़ एडजस्ट करें।';

  @override
  String get lookAndFeelChatFontSizeLabel => 'चैट फ़ॉन्ट का आकार';

  @override
  String get lookAndFeelAppZoomTitle => 'ऐप ज़ूम स्तर';

  @override
  String get lookAndFeelAppZoomDescription => 'ऐप के ज़ूम लेवल को एडजस्ट करें।';

  @override
  String get lookAndFeelChatWallpaperTitle => 'चैट वॉलपेपर';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'चैट के लिए एक बैकग्राउंड चुनें। यह इसी डिवाइस पर रहेगा।';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'यह सेटिंग इसी डिवाइस पर रहेगी';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'चैट वॉलपेपर केवल इसी डिवाइस पर सेव होता है और दूसरे डिवाइस पर सिंक नहीं होता है।';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'डिफ़ॉल्ट';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'कस्टम इमेज';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'स्टारफ़ील्ड';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'रंग $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'ग्रेडिएंट $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'वॉलपेपर को डिम करें';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'उस इमेज को आपके वॉलपेपर के रूप में सेट नहीं किया जा सका।';

  @override
  String get lookAndFeelMessagesSectionTitle => 'मैसेज';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'चुनें कि चैट चैनलों में मैसेज कैसे दिखते हैं।';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'मैसेज ग्रुप के बीच की जगह';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'मैसेज डिस्प्ले मोड';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'आरामदायक';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'मैसेज के बीच साफ़ विज़ुअल सेपरेशन के साथ ज़्यादा जगह वाला लेआउट।';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'सघन';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'कम से कम स्पेस के साथ ज़्यादा से ज़्यादा मैसेज दिखते हैं।';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'यूज़र अवतार छिपाएं';

  @override
  String get lookAndFeelInterfaceTitle => 'इंटरफ़ेस';

  @override
  String get lookAndFeelInterfaceDescription =>
      'इंटरफ़ेस एलिमेंट और व्यवहार को कस्टमाइज़ करें।';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'चैनल सूची में टाइपिंग इंडिकेटर';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'चैनल सूची में टाइपिंग इंडिकेटर कैसे दिखें, यह चुनें कि जब कोई चैनल में टाइप कर रहा हो।';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'टाइपिंग इंडिकेटर + अवतार';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'चैनल सूची में यूज़र अवतार के साथ टाइपिंग इंडिकेटर दिखाएं';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'सिर्फ़ टाइपिंग इंडिकेटर';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'बिना अवतार के सिर्फ़ टाइपिंग इंडिकेटर दिखाएं';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'छिपा हुआ';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'चैनल सूची में टाइपिंग इंडिकेटर न दिखाएं';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'चुने हुए चैनल पर टाइपिंग दिखाएँ';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'जब अक्षम (डिफ़ॉल्ट) हो, तो टाइपिंग इंडिकेटर उस चैनल पर दिखाई नहीं देंगे जिसे आप वर्तमान में देख रहे हैं।';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'सामान्य';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'कीबोर्ड हिंट';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'टूलटिप्स के अंदर कीबोर्ड शॉर्टकट संकेत दिखाई दें या नहीं, इसे नियंत्रित करें।';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'टूलटिप्स में कीबोर्ड संकेत छिपाएँ';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'सक्षम होने पर, शॉर्टकट बैज टूलटिप पॉपअप में छिपे रहेंगे।';

  @override
  String get lookAndFeelGuildSidebarTitle => 'गिल्ड साइडबार';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'डायरेक्ट मैसेज कैसे दिखें, इसे कॉन्फ़िगर करें।';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count समुदाय फ़्लक्स कैपेसिटर में खराबी के कारण अस्थायी रूप से अनुपलब्ध हैं।',
      one:
          '1 समुदाय फ़्लक्स कैपेसिटर में खराबी के कारण अस्थायी रूप से अनुपलब्ध है।',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'कम्युनिटी अभी उपलब्ध नहीं है';

  @override
  String get guildUnavailableDescription =>
      'कुछ गड़बड़ हो गई है। हम इसे ठीक करने में लगे हैं।';

  @override
  String get guildNotFoundTitle =>
      'यह वह कम्युनिटी नहीं है जिसे आप ढूंढ रहे हैं।';

  @override
  String get guildNotFoundDescription =>
      'आप जिस कम्युनिटी को ढूंढ रहे हैं, हो सकता है उसे डिलीट कर दिया गया हो या आपके पास उसका एक्सेस न हो।';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName अभी केवल $productName स्टाफ़ सदस्यों के लिए ही उपलब्ध है';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'फ़िलहाल अनुपलब्ध';

  @override
  String get lookAndFeelCollapseDMsLabel => 'फ़ोल्डर में डीएम को समेटें';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'जब सक्षम हो, तो गिल्ड साइडबार में अपठित डीएम को $productName बटन में एक फ़ोल्डर में संक्षिप्त कर दिया जाता है। फ़ोल्डर को फैलाने या संक्षिप्त करने के लिए डीएम पृष्ठ पर रहते हुए $productName बटन पर क्लिक करें।';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'कम्युनिटी को आपके आखिरी चैनल पर खोलें';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'किसी कम्युनिटी पर टैप करने से आप सीधे उस चैनल पर पहुँचते हैं जिसे आपने वहाँ आखिरी बार देखा था। उसकी चैनल सूची देखने के लिए दाईं ओर स्वाइप करें।';

  @override
  String get lookAndFeelChannelListSectionTitle => 'चैनल सूची';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'चैनल सूची में म्यूट किए गए चैनलों के लिए न पढ़े गए इंडिकेटर के व्यवहार को नियंत्रित करें।';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'म्यूट किए गए चैनलों पर न पढ़े गए इंडिकेटर दिखाएं';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'जब सक्षम किया जाता है, तो म्यूट किए गए चैनलों पर बाईं ओर एक हल्का अनरीड इंडिकेटर दिखाई देता है। इस सेटिंग के बावजूद उल्लेख अभी भी दिखाई देते हैं।';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'अभी सक्रिय';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'ऐप में \'अभी सक्रिय\' कैसे दिखे, इसे नियंत्रित करें।';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'होम स्क्रीन पर \'अभी सक्रिय\' दिखाएं';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'होम स्क्रीन पर \'अभी सक्रिय\' दिखाएं ताकि आप उन दोस्तों को देख सकें जो वॉइस चैट में सक्रिय हैं। आपको एक झलक, चैनल का संदर्भ, कौन पहले से मौजूद है, और तुरंत जुड़ने का एक आसान तरीका दिखाई देगा।';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'ऐप में पसंदीदा की दृश्यता को नियंत्रित करें।';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'चालू होने पर, आप चैनलों को पसंदीदा बना सकते हैं और वे पसंदीदा अनुभाग में दिखाई देंगे। बंद होने पर, पसंदीदा से संबंधित सभी यूआई तत्व (बटन, मेनू आइटम) छिपे रहेंगे। आपके मौजूदा पसंदीदा सुरक्षित रहेंगे।';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'चैट हेडर से चैनलों को स्टार करें ताकि वे यहीं रहें।';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'आपके पसंदीदा चैनल, DM और ग्रुप तक तुरंत पहुँचने के लिए आपकी निजी जगह। किसी भी चैनल को यहाँ जोड़ने के लिए उस पर स्टार दबाएँ।';

  @override
  String get favoritesWelcomeTip => 'आपके लिए नहीं है? इसे कभी भी बंद कर दें।';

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
  String get favoritesCreateCategory => 'श्रेणी बनाएँ';

  @override
  String get favoritesCategoryNameLabel => 'श्रेणी का नाम';

  @override
  String get favoritesHideMutedChannels => 'म्यूट किए गए चैनल छिपाएं';

  @override
  String get favoritesShowMutedChannels => 'म्यूट किए गए चैनल दिखाएं';

  @override
  String get favoritesSetNickname => 'उपनाम सेट करें';

  @override
  String get favoritesNicknameLabel => 'उपनाम';

  @override
  String get favoritesSaveNickname => 'निकनेम सेव करें';

  @override
  String get favoritesMoveToCategory => 'श्रेणी में ले जाएँ';

  @override
  String get favoritesUncategorized => 'बिना श्रेणी';

  @override
  String get favoritesOtherCategory => 'अन्य';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'इससे सभी पसंदीदा से संबंधित UI तत्व छिप जाएंगे, जिनमें बटन और मेनू आइटम शामिल हैं। आपके मौजूदा पसंदीदा सुरक्षित रहेंगे और इन्हें कभी भी Settings > Advanced > Appearance से फिर से सक्षम किया जा सकता है।';

  @override
  String get favoritesDirectMessageSubtitle => 'डायरेक्ट मैसेज';

  @override
  String get messagesMediaDisplayGroupTitle => 'डिस्प्ले';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'संदेशों, मीडिया और अन्य सामग्री को कैसे प्रदर्शित किया जाए, इसे नियंत्रित करें।';

  @override
  String get messagesMediaMediaGroupTitle => 'मीडिया';

  @override
  String get messagesMediaMediaGroupDescription =>
      'मीडिया का आकार और बटन की प्राथमिकताएँ सेट करें।';

  @override
  String get messagesMediaInputGroupTitle => 'इनपुट';

  @override
  String get messagesMediaInputGroupDescription =>
      'संदेश इनपुट सेटिंग को कस्टमाइज़ करें।';

  @override
  String get messagesMediaSidebarGroupTitle => 'साइडबार';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'समुदाय साइडबार कैसे प्रदर्शित होता है, इसे कॉन्फ़िगर करें।';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'म्यूट किए गए चैनल डिफ़ॉल्ट रूप से छिपाएँ';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'नई कम्युनिटी में शामिल होने पर म्यूट किए गए चैनल को साइडबार में अपने आप छिपाएँ';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'म्यूट किए गए चैनल डिफ़ॉल्ट रूप से छिपाएँ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'आप जिन नई कम्युनिटी में शामिल होंगे, उनमें म्यूट किए गए चैनल अपने आप छिपे रहेंगे। क्या आप यह सेटिंग अपनी सभी मौजूदा कम्युनिटी पर भी लागू करना चाहेंगे?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'म्यूट किए गए चैनल को डिफ़ॉल्ट रूप से छिपाना बंद करें?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'आप जिन नई कम्युनिटी में शामिल होंगे, उनमें म्यूट किए गए चैनल अब अपने आप नहीं छिपेंगे। क्या आप अपनी सभी मौजूदा कम्युनिटी में भी म्यूट किए गए चैनल दिखाना चाहेंगे?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'सभी कम्युनिटी पर लागू करें';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'सभी कम्युनिटी में दिखाएं';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'सिर्फ़ नई कम्युनिटी';

  @override
  String get messagesMediaDisplaySectionTitle => 'मीडिया डिस्प्ले';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'यह नियंत्रित करें कि चित्र, वीडियो और अन्य मीडिया कैसे दिखाए जाते हैं। सभी मीडिया का आकार बदला जाता है और परिवर्तित किया जाता है। संपीड़न योग्य पूर्वावलोकन में संपीड़ित नहीं की जा सकने वाली अत्यंत बड़ी फ़ाइलें इन सेटिंग्स की परवाह किए बिना एम्बेड नहीं होंगी।';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'जब चैट पर लिंक के तौर पर पोस्ट किया जाए';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'जब सीधे $productName पर अपलोड किया जाता है';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'लिंक प्रीव्यू';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'चैट में वेबसाइट लिंक का पूर्वावलोकन कैसे करें, इसे नियंत्रित करें';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'एम्बेड और वेबसाइट लिंक का प्रीव्यू दिखाएं';

  @override
  String get messagesMediaReactionsSectionTitle => 'रिएक्शन';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'संदेशों पर इमोजी प्रतिक्रियाएँ कॉन्फ़िगर करें';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'मैसेज पर इमोजी रिएक्शन दिखाएं';

  @override
  String get messagesMediaSpoilersSectionTitle => 'स्पॉइलर कॉन्टेंट';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'स्पॉइलर सामग्री कैसे प्रदर्शित की जाती है, इसे नियंत्रित करें';

  @override
  String get messagesMediaSpoilersRadioLabel => 'स्पॉइलर सामग्री दिखाएं';

  @override
  String get messagesMediaSpoilersOnClickName => 'क्लिक करने पर';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'क्लिक करने पर स्पॉइलर कॉन्टेंट दिखाएँ';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'जिन चैनलों का मैं मॉडरेटर हूँ';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'उन चैनलों में स्पॉइलर सामग्री हमेशा दिखाएं जहाँ आपके पास \"संदेश प्रबंधित करें\" की अनुमति है';

  @override
  String get messagesMediaSpoilersAlwaysName => 'हमेशा';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'स्पॉइलर सामग्री हमेशा दिखाएं';

  @override
  String get messagesMediaSizeSectionTitle => 'मीडिया आकार की प्राथमिकताएँ';

  @override
  String get messagesMediaSizeSectionDescription =>
      'एंबेडेड और अटैच किए गए मीडिया के लिए अधिकतम डिस्प्ले आकार को कस्टमाइज़ करें। छोटे आकार कम स्क्रीन स्पेस का उपयोग करते हैं, जबकि बड़े आकार अधिक विवरण दिखाते हैं।';

  @override
  String get messagesMediaSizeEmbedLabel => 'लिंक से मीडिया (एंबेड)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'अपलोड किए गए अटैचमेंट';

  @override
  String get messagesMediaSizeCompactName => 'छोटा (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'छोटी मीडिया साइज़';

  @override
  String get messagesMediaSizeComfortableName => 'आरामदायक (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'अधिक विवरण के साथ बड़ी मीडिया साइज़';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF व्यवहार';

  @override
  String get messagesMediaGifsSectionDescription =>
      'चैट में GIF कैसे डाले जाते हैं, इसे नियंत्रित करें';

  @override
  String get messagesMediaGifsAutoSendLabel => 'चुनने पर GIF अपने आप भेजें';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'कैमरा अपलोड';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'चुनें कि इन-ऐप कैमरे से ली गई फ़ोटो और वीडियो आपके डिवाइस पर रखी जाएं या नहीं';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'डिवाइस पर सेव करें';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'एक्सप्रेशन ऑटो-कम्प्लीट (कोलन ऑटो-कम्प्लीट)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'जब आप कोलन टाइप करते हैं तो एक्सप्रेशन ऑटो-कम्प्लीट में क्या दिखाई देता है, उसे कंट्रोल करें। अपनी पसंद के अनुसार सुझावों को कस्टमाइज़ करें।';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में डिफ़ॉल्ट इमोजी दिखाएं';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में कस्टम इमोजी दिखाएं';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में स्टिकर दिखाएं';

  @override
  String get accessibilitySaturationTitle => 'सैचुरेशन';

  @override
  String get accessibilityVisualGroupTitle => 'विज़ुअल';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'लिंक को हमेशा रेखांकित करें';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'छवियों पर वैकल्पिक टेक्स्ट दिखाएँ';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'जब उपलब्ध हो, तो छवियों के नीचे वैकल्पिक टेक्स्ट दिखाएँ।';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'स्ट्राइकथ्रू टेक्स्ट को हल्का करें';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM मैसेज प्रीव्यू';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DM मैसेज प्रीव्यू मोड';

  @override
  String get accessibilityDmMessagePreviewAllName => 'सभी मैसेज';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'सभी DM चैट के लिए मैसेज के प्रीव्यू दिखाएं';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => 'केवल अपठित DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'केवल बिना पढ़े मैसेज वाले DM के लिए मैसेज प्रीव्यू दिखाएं';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'कोई नहीं';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DM सूची में मैसेज के प्रीव्यू न दिखाएं';

  @override
  String get accessibilityScreenReaderGroupTitle => 'स्क्रीन रीडर';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'स्क्रीन रीडर के साथ $productName के काम करने का तरीका नियंत्रित करें।';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'नए मैसेज की घोषणा करें';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'जब खुले चैनल में नए मैसेज आएं, तो स्क्रीन रीडर उन्हें अनाउंस करें। नोटिफ़िकेशन की आवाज़ पर कोई असर नहीं होगा।';

  @override
  String get accessibilityTtsGroupTitle => 'टेक्स्ट-टू-स्पीच';

  @override
  String get accessibilityTtsGroupDescription =>
      'बोले गए टेक्स्ट के लिए एक गति चुनें।';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'स्पीच प्लेबैक स्पीड';

  @override
  String get accessibilityTtsPlaySampleLabel => 'नमूना चलाएं';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'नमूना बंद करें';

  @override
  String get accessibilityPreviewButtonLabel => 'प्रीव्यू बटन';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'यह दिखाता है कि लिंक कैसे दिखते हैं: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'पूर्वावलोकन उपयोगकर्ता';

  @override
  String get accessibilityKeyboardGroupTitle => 'कीबोर्ड';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'चैट टेक्स्ट एरिया पर फ़ोकस रिंग दिखाएं';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'एस्केप कुंजी कीबोर्ड मोड से बाहर निकालती है';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'कॉन्टेक्स्ट मेन्यू शॉर्टकट दिखाएं';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'कॉल शुरू करने से पहले पुष्टि करें';

  @override
  String get accessibilityAnimationGroupTitle => 'एनिमेशन';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'कम की गई गति चालू है, इसलिए सामग्री एनिमेशन डिफ़ॉल्ट रूप से रुके हुए हैं। आप इसे चलाने के लिए अभी भी इनमें से किसी को भी वापस चालू कर सकते हैं।';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'एनिमेटेड इमोजी चलाएं';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIF अपने आप चलाएँ';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'जब $productName फ़ोकस में हो, तो GIF अपने आप चलाएँ';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'कम गति के बावजूद चल रहा है।';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'कम गति के कारण रोका गया। एनिमेटेड इमोजी चलाने के लिए चालू करें।';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'कम गति के कारण रोका गया। GIF चलाने के लिए चालू करें।';

  @override
  String get accessibilityStickerAnimationsTitle => 'स्टिकर एनिमेशन';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'स्टिकर एनिमेशन की पसंद';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'हमेशा ऐनिमेट करें';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'स्टिकर हमेशा एनिमेट होंगे';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'इंटरैक्शन पर एनिमेट करें';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'स्टिकर दबाने पर ऐनिमेट होंगे';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'स्टिकर तब ऐनिमेट होंगे, जब आप उन पर होवर करेंगे या उनसे इंटरैक्ट करेंगे';

  @override
  String get accessibilityStickerNeverAnimateName => 'कभी ऐनिमेट न करें';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'स्टिकर कभी ऐनिमेट नहीं होंगे';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'कम गति के बावजूद हमेशा एनिमेट हो रहा है।';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'कम की गई गति स्टिकर को इंटरैक्शन पर एनिमेट करने तक सीमित करती है। ओवरराइड करने के लिए हमेशा एनिमेट चुनें।';

  @override
  String get accessibilityMotionGroupTitle => 'मोशन';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'सिस्टम के साथ कम मोशन सेटिंग सिंक करें';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'इस डिवाइस की सिस्टम रिड्यूस्ड मोशन प्राथमिकता का उपयोग करें या इसे नीचे कस्टमाइज़ करें।';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'मोशन कम करें';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'एनिमेशन और ट्रांज़िशन बंद करें। यह अभी आपकी सिस्टम सेटिंग से कंट्रोल होता है।';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'पूरे ऐप में एनिमेशन और ट्रांज़िशन बंद करें।';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'एनिमेटेड इमोजी, GIF और स्टिकर एनिमेशन टैब में आपके नियंत्रण में रहते हैं।';

  @override
  String get accessibilityConfirmStartCallTitle => 'कॉल शुरू करें?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'क्या आप वाकई यह कॉल शुरू करना चाहते हैं?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'कॉल शुरू करें';

  @override
  String get accessibilityTtsSampleDescription =>
      'चुनी हुई स्पीड पर सैंपल लाइन सुनें।';

  @override
  String get accessibilityTtsSampleText =>
      'डॉक्टर, मैं भविष्य से आया हूँ। मैं आपकी बनाई टाइम मशीन से यहाँ आया हूँ। अब, मुझे 1985 में वापस जाने के लिए आपकी मदद चाहिए।';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'इस डिवाइस पर स्पीच सिंथेसिस उपलब्ध नहीं है।';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'स्पीच प्लेबैक विफल रहा। फिर से कोशिश करें, या जाँचें कि ऑडियो आउटपुट काम कर रहा है या नहीं।';

  @override
  String get ttsSubstitutionUnknownUser => 'अज्ञात यूज़र';

  @override
  String get ttsSubstitutionUnknownRole => 'अज्ञात रोल';

  @override
  String get ttsSubstitutionUnknownChannel => 'अज्ञात चैनल';

  @override
  String get ttsSubstitutionCodeBlock => 'कोड ब्लॉक';

  @override
  String get ttsSubstitutionSpoiler => 'स्पॉइलर';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'इमोजी $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'स्लैश $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName ने कहा: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName को जवाब देते हुए, $authorName ने कहा: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName ने $description';
  }

  @override
  String get ttsSentSticker => 'एक स्टिकर भेजा';

  @override
  String get ttsSentAttachment => 'एक अटैचमेंट भेजा';

  @override
  String ttsSentAttachments(int count) {
    return '$count अटैचमेंट भेजे गए';
  }

  @override
  String get ttsSentEmbed => 'एक एम्बेड भेजा';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author ने $summary भेजा';
  }

  @override
  String get dmListSentAnAttachment => 'अटैचमेंट भेजा';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username ने इस चैनल पर एक मैसेज पिन किया है।';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username ने $userName को ग्रुप में जोड़ा।';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username ने किसी को ग्रुप में जोड़ा।';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username ने ग्रुप छोड़ दिया।';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username ने $userName को ग्रुप से हटा दिया।';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username ने किसी को ग्रुप से हटा दिया।';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username ने चैनल का नाम बदलकर $newName कर दिया।';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username ने चैनल का नाम बदला।';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username ने चैनल का आइकॉन बदला।';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username ने कॉल शुरू की।';
  }

  @override
  String get systemCallJoinTheCall => 'कॉल में शामिल हों';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username ने $duration तक चली कॉल शुरू की।';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'आपने $username से एक कॉल मिस कर दी जो $duration तक चली।';
  }

  @override
  String systemCallMissed(String username) {
    return 'आपने $username से कॉल मिस कर दी।';
  }

  @override
  String get systemCallDurationFewSeconds => 'कुछ सेकंड';

  @override
  String get systemCallDurationMinute => 'एक मिनट';

  @override
  String get systemCallDurationOneYear => '1 साल';

  @override
  String get systemCallDurationOneMonth => '1 महीना';

  @override
  String get systemCallDurationOneWeek => '1 हफ़्ता';

  @override
  String get systemCallDurationOneDay => '1 दिन';

  @override
  String get systemCallDurationOneHour => '1 घंटा';

  @override
  String systemCallDurationYears(int count) {
    return '$count साल';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count महीने';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count हफ़्ते';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count दिन';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count घंटे';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'यह मैसेज देखने के लिए $productName को अपडेट करें।';
  }

  @override
  String get voiceConnectionConfirmTitle => 'वॉइस कनेक्शन की पुष्टि';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आप पहले से ही $count अन्य डिवाइस से इस वॉयस चैनल से जुड़े हुए हैं। आप क्या करना चाहेंगे?',
      one:
          'आप पहले से ही 1 अन्य डिवाइस से इस वॉयस चैनल से जुड़े हुए हैं। आप क्या करना चाहेंगे?',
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
  String get voiceConnectionConfirmSwitch => 'इस डिवाइस पर स्विच करें';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'बस शामिल हों (अन्य कनेक्शन रखें)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'कुछ न करें, मुझे शामिल नहीं होना';

  @override
  String get voiceJoinFailedTitle => 'आवाज़ में शामिल नहीं हो सके';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'आपके अन्य डिवाइस डिस्कनेक्ट नहीं हो सके। थोड़ी देर में फिर से प्रयास करें।';

  @override
  String get voiceChannelJoin => 'वॉइस चैनल में शामिल हों';

  @override
  String get voiceCallJoin => 'कॉल में शामिल हों';

  @override
  String get voiceChannelJoinConnect => 'वॉइस से कनेक्ट करें';

  @override
  String get voiceChannelNoConnectPermission =>
      'आपके पास इस वॉइस चैनल से जुड़ने की अनुमति नहीं है';

  @override
  String get voiceChannelE2eeEncrypted =>
      'माइक्रोफ़ोन, कैमरा और स्क्रीन शेयर की सामग्री एंड-टू-एंड एन्क्रिप्टेड है।';

  @override
  String get voiceCallE2eeEncrypted =>
      'माइक्रोफ़ोन, कैमरा और स्क्रीन शेयर की सामग्री एंड-टू-एंड एन्क्रिप्टेड है।';

  @override
  String get voiceChannelE2eeBroken =>
      'एंड-टू-एंड एन्क्रिप्शन उपलब्ध नहीं है क्योंकि इस वॉइस चैनल में एक असमर्थित प्रतिभागी है।';

  @override
  String get voiceCallE2eeBroken =>
      'एंड-टू-एंड एन्क्रिप्शन उपलब्ध नहीं है क्योंकि इस कॉल में एक असमर्थित प्रतिभागी है।';

  @override
  String get voiceE2eeUpdateRequired =>
      'इस एन्क्रिप्टेड कॉल में शामिल होने के लिए इस क्लाइंट को अपडेट किया जाना चाहिए।';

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
      'आपका माइक्रोफ़ोन शुरू नहीं हो सका। आप अभी भी कॉल में हैं।';

  @override
  String get voiceChannelStatusConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'मोबाइल डिवाइस';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'डेस्कटॉप डिवाइस';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'समुदाय ने म्यूट किया';

  @override
  String get voiceParticipantTooltipMuted => 'म्यूट किया गया';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'समुदाय ने म्यूट किया';

  @override
  String get voiceParticipantTooltipDeafened => 'डीफ़ेन किया गया';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'कनेक्शन: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रतिभागी',
      one: '1 प्रतिभागी',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'छोड़ें';

  @override
  String get voiceControlMute => 'म्यूट करें';

  @override
  String get voiceControlUnmute => 'अनम्यूट करें';

  @override
  String get voiceControlDeafen => 'डीफ़ेन करें';

  @override
  String get voiceControlUndeafen => 'अनडीफ़ेन करें';

  @override
  String get voiceControlVideo => 'वीडियो';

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
  String get voiceControlFlipCamera => 'कैमरा पलटें';

  @override
  String get voiceControlScreenShare => 'स्क्रीन शेयर';

  @override
  String get voiceScreenShareNotificationText => 'आपकी स्क्रीन शेयर हो रही है।';

  @override
  String get voiceControlDisconnect => 'डिस्कनेक्ट करें';

  @override
  String get voiceInChat => 'वॉइस चैट में';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'कनेक्शन विफल';

  @override
  String get voiceConnectionRetry => 'फिर से कोशिश करें';

  @override
  String get voiceConnectionDismiss => 'खारिज करें';

  @override
  String get voiceCallControlsSheetLabel => 'वॉइस कॉल कंट्रोल';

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
  String get voiceConnectionDisconnected => 'डिस्कनेक्ट हो गया';

  @override
  String voicePingMs(int currentLatency) {
    return 'पिंग: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'लेटेंसी मापी जा रही है…';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabel पर जाएं';
  }

  @override
  String get shellResizeSidebar => 'साइडबार का आकार बदलें';

  @override
  String get voiceConnectionTitle => 'वॉइस कनेक्शन';

  @override
  String get voiceConnectionAdvancedStats => 'एडवांस';

  @override
  String get voiceShowCallAvatars => 'कॉल अवतार दिखाएं';

  @override
  String get voiceShowConnectionId => 'कनेक्शन आईडी दिखाएं';

  @override
  String get voiceAudioProcessing => 'ऑडियो प्रोसेसिंग';

  @override
  String get voiceConnectionSessionSection => 'सेशन';

  @override
  String get voiceConnectionDurationLabel => 'अवधि';

  @override
  String get voiceConnectionParticipantsLabel => 'प्रतिभागी';

  @override
  String get voiceConnectionNetworkSection => 'नेटवर्क';

  @override
  String get voiceConnectionPingLabel => 'पिंग';

  @override
  String get voiceConnectionJitterLabel => 'जिटर';

  @override
  String get voiceConnectionSendLabel => 'भेजें';

  @override
  String get voiceConnectionReceiveLabel => 'प्राप्त';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes मि $seconds से';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency मि';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter मि';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth केबीपीएस';
  }

  @override
  String get userAreaMuteMicrophone => 'माइक म्यूट करें';

  @override
  String get userAreaUnmuteMicrophone => 'माइक अनम्यूट करें';

  @override
  String get userAreaUserSettings => 'यूज़र सेटिंग्स';

  @override
  String get voiceParticipantMenuViewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get voiceParticipantMenuReport => 'रिपोर्ट करें';

  @override
  String get voiceParticipantMenuFocus => 'इस व्यक्ति पर फ़ोकस करें';

  @override
  String get voiceParticipantMenuUnfocus => 'अनफोकस करें';

  @override
  String get voiceParticipantMenuCommunityMute => 'कम्युनिटी म्यूट';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'कम्युनिटी डीफ़ेन';

  @override
  String get voiceParticipantMenuUserVolume => 'यूज़र का वॉल्यूम';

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
  String get voiceParticipantMenuStreamVolume => 'स्ट्रीम वॉल्यूम';

  @override
  String get voiceParticipantMenuStopStreaming => 'स्ट्रीमिंग बंद करें';

  @override
  String get voiceControlChat => 'चैट';

  @override
  String get voiceCallViewModeLabel => 'देखें';

  @override
  String get voiceCallViewModeGrid => 'ग्रिड';

  @override
  String get voiceCallViewModeFocus => 'फ़ोकस';

  @override
  String get voicePanelSettingsSectionTitle => 'वॉइस सेटिंग्स';

  @override
  String get voicePanelUseEarpieceLabel => 'ईयरपीस का उपयोग करें';

  @override
  String get voiceOutputRouteSpeaker => 'स्पीकर';

  @override
  String get voiceOutputRouteEarpiece => 'ईयरपीस';

  @override
  String get voiceOutputRouteHeadset => 'हेडफ़ोन';

  @override
  String get voiceOutputRouteBluetooth => 'ब्लूटूथ';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'ऑडियो आउटपुट बदलें';

  @override
  String get voicePanelOnlyShowVideosLabel => 'सिर्फ़ वीडियो दिखाएँ';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'केवल उन प्रतिभागियों को दिखाएं जिनका कैमरा चालू है।';

  @override
  String get voicePanelShowOwnCameraLabel => 'मेरा कैमरा दिखाएं';

  @override
  String get voicePrioritizeSpeakersLabel => 'बोलने वालों को प्राथमिकता दें';

  @override
  String get voiceTextChatShow => 'चैट दिखाएं';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपठित संदेशों के साथ चैट दिखाएं',
      one: '$count अपठित संदेश के साथ चैट दिखाएं',
    );
    return '$_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'वीडियो के लिए कैमरा अनुमति आवश्यक है।';

  @override
  String get voiceMicPermissionRequired =>
      'इस कॉल में अनम्यूट करने के लिए माइक्रोफ़ोन एक्सेस की अनुमति दें।';

  @override
  String get voiceErrorScreenShareToggle =>
      'स्क्रीन शेयरिंग शुरू नहीं हो सकी। कृपया पुनः प्रयास करें।';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'स्क्रीन-शेयरिंग की अनुमति अस्वीकार कर दी गई थी।';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'इस डिवाइस पर स्क्रीन शेयरिंग उपलब्ध नहीं है।';

  @override
  String get voiceWatchStream => 'स्ट्रीम देखें';

  @override
  String get voiceStopWatching => 'देखना बंद करें';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'वर्तमान स्ट्रीम देखना बंद करें';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'फ़ुल स्क्रीन';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'फ़ुल स्क्रीन से बाहर निकलें';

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
    return 'ज़ूम $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'आप प्रसारण कर रहे हैं';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'आपकी स्ट्रीम प्रतिभागियों के लिए लाइव है।';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'आपके ब्लॉक किए गए किसी व्यक्ति का वीडियो';

  @override
  String get voiceLiveBadge => 'लाइव';

  @override
  String get dmVoiceViewCall => 'कॉल देखें';

  @override
  String get dmVoiceCallFullScreen => 'पूर्ण स्क्रीन';

  @override
  String get dmVoiceCallFullScreenTooltip => 'कॉल को फुल स्क्रीन में खोलें';

  @override
  String get dmVoiceStripStatusConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get dmVoiceStripStatusInCall => 'कॉल पर';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'वॉइस कॉल';

  @override
  String get dmVoiceCallBarConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'सीधी कॉल';

  @override
  String get dmVoiceCallBarGroupPrimary => 'ग्रुप कॉल';

  @override
  String get dmVoiceCallBarIssueFallback => 'आवाज़ की समस्या';

  @override
  String get dmVoiceFullscreenTitle => 'वॉइस';

  @override
  String get voiceCallBarGuildConnectedFallback => 'आवाज़ कनेक्टेड';

  @override
  String get notificationsPageTitle => 'सूचनाएँ';

  @override
  String get notificationsFilterUnreads => 'अपठित';

  @override
  String get notificationsFilterMentions => 'मेंशन';

  @override
  String get notificationsBookmarksTooltip => 'बुकमार्क';

  @override
  String get notificationsMentionFilterTooltip => 'मेंशन फ़िल्टर करें';

  @override
  String get notificationsMentionFiltersTitle => 'Mention फ़िल्टर';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone और @here मेंशन शामिल करें';

  @override
  String get notificationsMentionIncludeRoles => 'भूमिका उल्लेख शामिल करें';

  @override
  String get notificationsMentionIncludeGuilds =>
      'सभी कम्युनिटी मेंशन शामिल करें';

  @override
  String get notificationsNoUnreadTitle => 'कोई अपठित मैसेज नहीं';

  @override
  String get notificationsNoUnreadBody => 'आपने सब कुछ देख लिया है।';

  @override
  String get notificationsNoMentionsTitle => 'कोई हालिया मेंशन नहीं';

  @override
  String get notificationsNoMentionsBody =>
      'आपके सभी @उल्लेख यहाँ 7 दिनों के लिए दिखाई देंगे।';

  @override
  String get notificationsMentionsEndTitle => 'आप अंत तक पहुँच गए हैं';

  @override
  String get notificationsMentionsEndBody =>
      'आपने अपने सभी हालिया उल्लेख देख लिए हैं। चिंता न करें, जल्द ही और भी यहाँ दिखाई देंगे।';

  @override
  String get notificationsJump => 'जाएं';

  @override
  String get notificationsRemoveMentionTooltip => 'मेंशन हटाएँ';

  @override
  String get notificationsViewAllUnread => 'सभी अपठित देखें';

  @override
  String get notificationsMarkAsRead => 'पढ़ा गया मार्क करें';

  @override
  String get notificationsExpand => 'बड़ा करें';

  @override
  String get notificationsCollapse => 'छोटा करें';

  @override
  String get notificationsMessageUnavailable => 'यह संदेश लोड नहीं हो सका।';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author ने $place में आपको मेंशन किया:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ने $place में आपको जवाब दिया:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author ने आपको मेंशन किया:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ने आपको जवाब दिया:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'जवाब भेजें';

  @override
  String get notificationsRecentActivity => 'हाल की गतिविधि';

  @override
  String get notificationsRemoveNotification => 'सूचना हटाएँ';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining वर्ण बचे हैं';
  }

  @override
  String get characterCounterTooLong => 'मैसेज बहुत लंबा है';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'मैसेज में ज़्यादा से ज़्यादा $maxLengthString कैरेक्टर हो सकते हैं। इसे भेजने के लिए मैसेज छोटा करें।';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining अक्षर बचे हैं। $premiumMaxLength अक्षर तक लिखने के लिए $productName प्राप्त करें।';
  }

  @override
  String get chatMessageFailedToSend => 'संदेश भेजने में विफल';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'संदेश भेजने में विफल। विकल्पों के लिए टैप करें।';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'आपका संदेश डिलीवर नहीं हो सका। ऐसा आमतौर पर इसलिए होता है क्योंकि आप प्राप्तकर्ता के साथ कोई समुदाय साझा नहीं करते हैं या प्राप्तकर्ता केवल दोस्तों से डायरेक्ट मैसेज स्वीकार कर रहा है। आपको अपने डायरेक्ट मैसेज की गोपनीयता सेटिंग्स को $settingsPath में भी एडजस्ट करने की आवश्यकता हो सकती है।';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'आपका मैसेज डिलीवर नहीं हो पाया। डायरेक्ट मैसेज भेजने के लिए आपको अपना अकाउंट क्लेम करना होगा।';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'आपका मैसेज डिलीवर नहीं हो पाया। मैसेज भेजने के लिए आपको अपना अकाउंट क्लेम करना होगा।';

  @override
  String get chatSendFailureContentBlocked =>
      'आपका मैसेज डिलीवर नहीं हो सका क्योंकि इसे हमारे सुरक्षा सिस्टम ने फ़्लैग किया था। अगर आपको लगता है कि यह गलती से हुआ है, तो कृपया सहायता टीम से संपर्क करें।';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'आपका मैसेज डिलीवर नहीं हो सका क्योंकि इसे हमारे सुरक्षा सिस्टम ने फ़्लैग किया था। अगर आपको लगता है कि यह गलती से हुआ है, तो कृपया इस इंस्टेंस के एडमिनिस्ट्रेटर से संपर्क करें।';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'आपका संदेश डिलीवर नहीं हो सका क्योंकि इसमें ऐसे परिपक्व इमोजी या स्टिकर थे जो इस संदर्भ में अनुमत नहीं हैं।';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'यह संदेश केवल आप ही देख सकते हैं।';

  @override
  String get chatClientSystemDismiss => 'खारिज करें';

  @override
  String get privacyDashboardCommunicationSection => 'कम्युनिकेशन';

  @override
  String get privacyDashboardProfilePrivacySection => 'प्रोफ़ाइल गोपनीयता';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'दोस्त और डायरेक्ट मैसेज';

  @override
  String get privacyDashboardActivitySharingSection => 'गतिविधि शेयरिंग';

  @override
  String get privacyDashboardSensitiveContentSection => 'संवेदनशील सामग्री';

  @override
  String get privacyDashboardDataExportSection => 'डेटा एक्सपोर्ट';

  @override
  String get privacyDashboardDataDeletionSection => 'डेटा मिटाना';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'आपकी पूरी प्रोफ़ाइल कौन देख सकता है';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'दोस्त और सभी कम्युनिटी';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'आपकी पूरी प्रोफ़ाइल दोस्तों और आपकी कम्युनिटी में मौजूद किसी भी व्यक्ति को दिखाई देती है';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'सिर्फ़ दोस्त और छोटी कम्युनिटी';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'आपकी पूरी प्रोफ़ाइल आपके दोस्तों को और आपकी उन कम्युनिटी के सदस्यों को दिखाई देती है जिनमें 200 या उससे कम सदस्य हैं';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'सिर्फ़ दोस्त';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'आपकी पूरी प्रोफ़ाइल केवल आपके दोस्तों को दिखाई देती है';

  @override
  String get privacyDashboardFriendRequestsTitle => 'फ्रेंड रिक्वेस्ट';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'हर कोई';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'दोस्तों के दोस्त';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'कम्युनिटी सदस्य';

  @override
  String get privacyDashboardDirectMessagesTitle => 'डायरेक्ट मैसेज';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'कम्युनिटी सदस्यों से डायरेक्ट मैसेज की अनुमति दें';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'कम्युनिटी बॉट से डायरेक्ट मैसेज की अनुमति दें';

  @override
  String get privacyDashboardIncomingCallsTitle => 'इनकमिंग कॉल';

  @override
  String get privacyDashboardAllowedCallers => 'अनुमत कॉलर';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'सभी आने वाली कॉल ब्लॉक करें';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'केवल दोस्तों को आपको कॉल करने की अनुमति दें (अनुशंसित)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'दोस्तों को अनुमति दें और अतिरिक्त समूह जिन्हें आप चुनते हैं';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'किसी को भी आपको कॉल करने दें, अजनबी भी';

  @override
  String get privacyDashboardAdditionalGroups => 'अतिरिक्त समूह';

  @override
  String get privacyDashboardRingBehavior => 'रिंग करने का तरीका';

  @override
  String get privacyDashboardSilentCalls => 'सभी से साइलेंट कॉल';

  @override
  String get privacyDashboardGroupDmTitle =>
      'आपको ग्रुप चैट में कौन जोड़ सकता है';

  @override
  String get privacyDashboardAllowedInvites => 'अनुमत इनवाइट';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'किसी को भी आपको पूछे बिना ग्रुप चैट में जोड़ने न दें';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'सिर्फ़ दोस्तों को बिना पूछे आपको जोड़ने की अनुमति दें (अनुशंसित)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'दोस्तों के साथ-साथ अतिरिक्त ग्रुप को भी आपको जोड़ने की अनुमति दें';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'सभी को आपको बिना पूछे ग्रुप चैट में जोड़ने की अनुमति दें';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      '\'अभी सक्रिय\' में वॉइस गतिविधि';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'दोस्तों के साथ अपनी वॉइस गतिविधि शेयर करें';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'सभी दोस्तों के साथ वॉइस गतिविधि शेयर करें?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'सभी दोस्तों के साथ वॉइस गतिविधि शेयर करना बंद करें?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'आप अपनी वॉइस गतिविधि अपने सभी दोस्तों के साथ शेयर करने वाले हैं, जिनमें आगे बनने वाले दोस्त भी शामिल हैं। यह उन सभी को एक अपडेट भेजेगा और इसे दोबारा 24 घंटे बाद ही बदला जा सकेगा।';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'आप अपनी वॉइस गतिविधि अपने सभी दोस्तों के साथ शेयर करना बंद करने वाले हैं, जिनमें आगे बनने वाले दोस्त भी शामिल हैं। यह उन सभी को एक अपडेट भेजेगा और इसे दोबारा 24 घंटे बाद ही बदला जा सकेगा।';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'हाँ, सभी दोस्तों के साथ शेयर करें';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'हाँ, शेयर करना बंद करें';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time में फिर से उपलब्ध होगा';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'वॉइस गतिविधि शेयरिंग अपडेट की गई';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'वॉइस गतिविधि शेयरिंग अभी अपडेट नहीं की जा सकी';

  @override
  String get privacyDashboardDataExportDesc =>
      'अपने अकाउंट डेटा का डाउनलोड करने लायक आर्काइव बनाएँ, जिसमें मैसेज और अटैचमेंट यूआरएल शामिल हैं। ज़्यादातर लोग सब कुछ चाहते हैं, लेकिन आप नीचे दायरे को सीमित कर सकते हैं।';

  @override
  String get privacyDashboardExportMyData => 'मेरा डेटा एक्सपोर्ट करें';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM, ग्रुप DM और कम्युनिटी में आपके भेजे गए मैसेज स्थायी रूप से हटा दें। यह काम बैकग्राउंड में चलता है और पूरा होने पर आपको एक DM मिलेगा।';

  @override
  String get privacyDashboardDeleteMyMessages => 'मेरे मैसेज मिटाएँ';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'क्या आप कम्युनिटी सदस्यों से डायरेक्ट मैसेज की अनुमति देना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'क्या आप कम्युनिटी सदस्यों से डायरेक्ट मैसेज ब्लॉक करना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'क्या बॉट आपको डायरेक्ट मैसेज भेज सकते हैं?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'क्या आप बॉट से आने वाले डायरेक्ट मैसेज ब्लॉक करना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'क्या आप अपनी मौजूदा कम्युनिटी के सदस्यों से डायरेक्ट मैसेज की अनुमति भी देना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'क्या आप अपनी मौजूदा कम्युनिटी के सदस्यों के डायरेक्ट मैसेज भी ब्लॉक करना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'क्या आप अपनी मौजूदा कम्युनिटी के बॉट को भी आपको डायरेक्ट मैसेज भेजने की अनुमति देना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'क्या आप अपने मौजूदा समुदायों से बॉट को भी ब्लॉक करना चाहते हैं?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'आप समुदाय का नाम देर तक दबाकर और \'गोपनीयता सेटिंग्स\' चुनकर इस सेटिंग को प्रति-समुदाय भी बदल सकते हैं।';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'सभी कम्युनिटी के लिए अनुमति दें';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'सभी कम्युनिटी के लिए ब्लॉक करें';

  @override
  String get privacyDashboardDmConfirmSkip => 'यह चरण छोड़ें';

  @override
  String get privacyDashboardDataRequestGoBack => 'वापस जाएँ';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'मेरा डेटा एक्सपोर्ट करें';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'मेरे मैसेज मिटाएँ';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'हम इसे जल्द से जल्द प्रोसेस करेंगे। आपका आर्काइव तैयार होने पर आपको एक ईमेल मिलेगा।';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'हम इसे जल्द से जल्द प्रोसेस करेंगे। पूरा होने पर आपको हमारी ओर से एक DM मिलेगा।';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'क्या शामिल करें';

  @override
  String get privacyDashboardDataRequestExportEverything => 'सब कुछ';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'आपके द्वारा भेजे गए सभी मैसेज, साथ ही आपकी सभी अकाउंट सेटिंग, मेंबरशिप और मेटाडेटा एक्सपोर्ट करें।';

  @override
  String get privacyDashboardDataRequestExportCustom => 'कस्टम चयन';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'आर्काइव में शामिल करने के लिए बातचीत के प्रकार, कम्युनिटी और समय-सीमा चुनें।';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'चुनें कि क्या शामिल करना है';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'चुनें कि किस तरह की बातचीत को साफ़ करना है।';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'केवल वे जगहें जहाँ अब मेरा एक्सेस नहीं है';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'केवल उन कम्युनिटी और ग्रुप DM से मैसेज मिटाएं जिन्हें आपने छोड़ा है या जिनसे आपको हटा दिया गया है।';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'कौन सी बातचीत';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'आप जिन बातचीत को शामिल करना चाहते हैं, उनके प्रकार टॉगल करें।';

  @override
  String get privacyDashboardDataRequestKindDms => 'खुले DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'बंद किए गए DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'ग्रुप DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'कम्युनिटी';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'कौन सी कम्युनिटी';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'कम्युनिटी फ़िल्टर';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'चुने गए को छोड़कर सभी शामिल करें';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'सिर्फ़ चुने हुए';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'आप अभी किसी भी कम्युनिटी में नहीं हैं।';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'समय अवधि';

  @override
  String get privacyDashboardDataRequestDateMode => 'समय अवधि';

  @override
  String get privacyDashboardDataRequestAllTime => 'सभी समय';

  @override
  String get privacyDashboardDataRequestCustomRange => 'कस्टम रेंज';

  @override
  String get privacyDashboardDataRequestStartDate => 'शुरुआती तारीख';

  @override
  String get privacyDashboardDataRequestEndDate => 'अंतिम तिथि';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'विंडो के उस सिरे को असीमित छोड़ने के लिए किसी भी फ़ील्ड को खाली छोड़ दें।';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'शामिल करने के लिए कम से कम एक तरह की बातचीत चुनें।';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'शुरुआती तारीख, आखिरी तारीख से पहले होनी चाहिए।';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'समीक्षा करें और पुष्टि करें';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'हम आपके भेजे गए हर मैसेज का डाउनलोड करने लायक आर्काइव बनाएंगे और तैयार होने पर आपको ईमेल करेंगे। उस ईमेल में डाउनलोड लिंक 7 दिनों के बाद समाप्त हो जाएगा।';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'हम नीचे दिए गए फ़िल्टर से मेल खाने वाला डाउनलोड करने लायक आर्काइव बनाएंगे और तैयार होने पर आपको ईमेल करेंगे। उस ईमेल में डाउनलोड लिंक 7 दिनों के बाद समाप्त हो जाएगा।';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'नीचे दिए गए फ़िल्टर से मेल खाने वाले मैसेज हमेशा के लिए मिटा दें। इसे पहले जैसा नहीं किया जा सकता।';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'एक बार शुरू होने के बाद इसे वापस नहीं पाया जा सकता है। पूरा होने पर हम आपको DM करेंगे।';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'एक्सपोर्ट का अनुरोध करें';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'मैसेज मिटाएँ';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'दायरा';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'बातचीत';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'कम्युनिटी';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'समय अवधि';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'कोई नहीं';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return '$start से';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end तक';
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
      other: '$count समुदायों को छोड़कर',
      one: '$count समुदाय को छोड़कर',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कम्युनिटीज़',
      one: '$count कम्युनिटी',
    );
    return 'सिर्फ़ $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => 'खुले डायरेक्ट मैसेज';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'बंद किए गए डायरेक्ट मैसेज';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'डायरेक्ट मैसेज (खुले और बंद)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'ग्रुप DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'कम्युनिटी';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '$hours घंटा',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    return '$_temp0 और $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '$hours घंटा',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'गोपनीयता सेटिंग लोड करने में विफल';

  @override
  String get privacyDashboardRetry => 'पुनः प्रयास करें';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'संवेदनशील सामग्री सेटिंग सहेजने में विफल।';

  @override
  String get privacyDashboardDataRequestFailed => 'अनुरोध पूरा करने में विफल।';

  @override
  String get chatMessageDeleteFailed => 'डिलीट किया गया संदेश';

  @override
  String get chatMessageAddReaction => 'रिएक्शन जोड़ें';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'किसी मैसेज पर डबल टैप करके रिएक्ट करें:';

  @override
  String get doubleTapEditHint =>
      'अपना मैसेज एडिट करने के लिए उस पर डबल टैप करें';

  @override
  String get doubleTapReactionEdit => 'एडिट करें';

  @override
  String get doubleTapReactionEditTitle => 'डिफ़ॉल्ट संपादित करें';

  @override
  String get doubleTapReactionEditSubtitle => 'डबल टैप इमोजी चुनें';

  @override
  String get messagesMediaGesturesSectionTitle => 'जेस्चर';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'मैसेज पर डबल टैप और स्वाइप कॉन्फ़िगर करें।';

  @override
  String get messagesMediaGesturesReactionLabel => 'रिएक्शन इमोजी';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'तब इस्तेमाल होता है जब डबल टैप रिएक्शन जोड़ने पर सेट हो।';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'डबल टैप एक्शन';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'रिएक्शन जोड़ें';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'आपकी डिफ़ॉल्ट डबल टैप इमोजी को रिएक्शन के रूप में जोड़ता है।';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'मैसेज एडिट करें';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'आपके भेजे गए मैसेज पर एडिटर खोलता है। दूसरे मैसेज पर कुछ नहीं होता।';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'कुछ नहीं';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'डबल टैप बंद है।';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'दाएँ से बाएँ स्वाइप करें';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'स्वाइप करके जवाब दें';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'जवाब देने के लिए मैसेज को स्वाइप करें, और अपने मैसेज एडिट करने के लिए दबाकर रखें।';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'चैनल विवरण दिखाएँ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'साइड पैनल में चैनल विवरण खोलने के लिए मैसेज को स्वाइप करें या चैनल हेडर पर टैप करें।';

  @override
  String get chatMessageEdit => 'मैसेज एडिट करें';

  @override
  String get chatMessageReply => 'रिप्लाई करें';

  @override
  String get notificationReplyPlaceholder => 'मैसेज';

  @override
  String get notificationReplyFailed => 'जवाब नहीं भेजा जा सका';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'मैसेज';

  @override
  String get notificationChannelDirectMessages => 'डायरेक्ट मैसेज';

  @override
  String get notificationChannelForumPosts => 'नई फ़ोरम पोस्ट';

  @override
  String get notificationChannelMessagesSilent => 'बिना आवाज़ वाले मैसेज';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'बिना आवाज़ वाले डायरेक्ट मैसेज';

  @override
  String get notificationChannelDescription => 'मैसेज और अलर्ट';

  @override
  String get notificationNewMessageFallback => 'नया मैसेज';

  @override
  String get notificationLocalUserName => 'मैं';

  @override
  String get notificationGroupDmTitle => 'ग्रुप DM';

  @override
  String get notificationUnknownSender => 'अज्ञात';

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
  String get chatMessageForward => 'फ़ॉरवर्ड करें';

  @override
  String get forwardMessageTitle => 'मैसेज फ़ॉरवर्ड करें';

  @override
  String get forwardSearchHint => 'चैनल या DM खोजें';

  @override
  String get forwardDirectMessagesSection => 'डायरेक्ट मैसेज';

  @override
  String get forwardCommentHint => 'कोई टिप्पणी जोड़ें (वैकल्पिक)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'भेजें ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'कोई चैनल नहीं मिला';

  @override
  String get forwardSuccessToast => 'मैसेज फ़ॉरवर्ड किया गया';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'टिप्पणियाँ उपलब्ध नहीं हैं क्योंकि चयनित चैनल में स्लोमोड सक्षम है।';

  @override
  String get forwardSendSlowmodeBlocked =>
      'एक या ज़्यादा चुने गए चैनलों में स्लोमोड के खत्म होने का इंतज़ार किया जा रहा है।';

  @override
  String get slowmodeRateLimitedTitle => 'स्लोमोड सक्रिय है';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'स्लोमोड चालू है — दूसरा मैसेज भेजने से पहले $duration इंतज़ार करें।';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'धीमी गति के दौरान डायरेक्ट अपलोड अक्षम है।';

  @override
  String get shareMediaTitle => 'इस पर शेयर करें';

  @override
  String get shareMediaMessageHint => 'एक वैकल्पिक संदेश जोड़ें…';

  @override
  String get shareMediaSendButton => 'भेजें';

  @override
  String get shareMediaSuccessToast => 'मीडिया शेयर किया गया';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count डेस्टिनेशन पर शेयर किया गया';
  }

  @override
  String get shareMediaFailedToast => 'मीडिया शेयर करने में विफल';

  @override
  String get forwardDestinationNoSendPermission =>
      'आप यहाँ संदेश नहीं भेज सकते';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'आप यहाँ लिंक एम्बेड नहीं कर सकते';

  @override
  String get forwardDestinationNoAttachPermission =>
      'आप यहां फ़ाइलें अटैच नहीं कर सकते';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'इस कम्युनिटी में मैसेज भेजना बंद है';

  @override
  String get forwardDestinationTimedOut =>
      'आप इस कम्युनिटी में टाइम आउट पर हैं';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'धीमा मोड - प्रतीक्षा करें $remaining';
  }

  @override
  String get chatMessageCopyText => 'मैसेज कॉपी करें';

  @override
  String get chatMessageCopyEmbedText => 'एम्बेड टेक्स्ट कॉपी करें';

  @override
  String get chatMessageTranslate => 'अनुवाद करें';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$language से अनुवादित';
  }

  @override
  String get chatMessageSeeOriginal => 'मूल देखें';

  @override
  String get chatMessageSeeTranslation => 'अनुवाद देखें';

  @override
  String get chatMessageTranslating => 'अनुवाद हो रहा है…';

  @override
  String get chatMessageTranslateFailed =>
      'इस संदेश का अनुवाद नहीं किया जा सका।';

  @override
  String get chatMessageTranslateUnavailable =>
      'इस डिवाइस पर अनुवाद उपलब्ध नहीं है।';

  @override
  String get chatMessageSpeak => 'मैसेज बोलकर सुनाएँ';

  @override
  String get chatMessageStopSpeaking => 'बोलना बंद करें';

  @override
  String get chatMessagePin => 'मैसेज पिन करें';

  @override
  String get chatMessageUnpin => 'मैसेज अनपिन करें';

  @override
  String get chatMessageUnpinIt => 'अनपिन करें';

  @override
  String get chatMessageBookmark => 'मैसेज को बुकमार्क करें';

  @override
  String get chatMessageRemoveBookmark => 'बुकमार्क हटाएँ';

  @override
  String get chatMessageMarkAsUnread => 'अपठित मार्क करें';

  @override
  String get chatMessageCopyMessageLink => 'मैसेज लिंक कॉपी करें';

  @override
  String get chatMessageOpenLink => 'लिंक खोलें';

  @override
  String get chatMessageCopyLink => 'लिंक कॉपी करें';

  @override
  String get chatMessageCopyMessageId => 'मैसेज आईडी कॉपी करें';

  @override
  String get chatMessageViewReactions => 'रिएक्शन देखें';

  @override
  String get chatMessageRemoveAllReactions => 'सभी रिएक्शन हटाएँ';

  @override
  String get chatMessageDebug => 'मैसेज डीबग करें';

  @override
  String get messageAlertNote => 'नोट';

  @override
  String get messageAlertTip => 'टिप';

  @override
  String get messageAlertImportant => 'ज़रूरी';

  @override
  String get messageAlertWarning => 'चेतावनी';

  @override
  String get messageAlertCaution => 'सावधान';

  @override
  String get chatMessageDebugSheetTitle => 'मैसेज डीबग करें';

  @override
  String get chatMessageDebugCopyJson => 'JSON कॉपी करें';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'संदेश JSON क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get chatReactionsSheetTitle => 'रिएक्शन';

  @override
  String get chatReactionsSheetEmpty =>
      'अभी तक किसी ने इससे रिएक्ट नहीं किया है।';

  @override
  String get chatReactionAddFailed => 'प्रतिक्रिया जोड़ने में विफल';

  @override
  String get chatReactionRemoveFailed => 'प्रतिक्रिया हटाने में विफल';

  @override
  String get chatMessageReport => 'मैसेज की रिपोर्ट करें';

  @override
  String get reportFlowTitleMessage => 'मैसेज की रिपोर्ट करें';

  @override
  String get reportFlowTitleUserProfile => 'प्रोफ़ाइल की रिपोर्ट करें';

  @override
  String get reportFlowTitleCommunity => 'कम्युनिटी की रिपोर्ट करें';

  @override
  String get reportFlowSummaryTitle => 'अपनी रिपोर्ट जाँचें';

  @override
  String get reportFlowSummarySubtitle =>
      'भेजने से पहले सुनिश्चित करें कि यह सही दिख रहा है।';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'केवल वही रिपोर्ट करें जो आपको ईमानदारी से लगता है कि नियमों को तोड़ता है। रिपोर्ट का दुरुपयोग हमारे $guidelines के विरुद्ध है।';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'कम्युनिटी दिशानिर्देशों';

  @override
  String get reportFlowDisclaimerNoLink =>
      'केवल वही रिपोर्ट करें जो आपको ईमानदारी से लगता है कि नियमों को तोड़ता है, और कृपया एक ही रिपोर्ट दो बार न भेजें।';

  @override
  String get reportFlowSelectedMessage => 'आप जिस मैसेज की रिपोर्ट कर रहे हैं';

  @override
  String get reportFlowSelectedPerson => 'आप जिस व्यक्ति की रिपोर्ट कर रहे हैं';

  @override
  String get reportFlowSelectedCommunity =>
      'जिस कम्युनिटी की आप रिपोर्ट कर रहे हैं';

  @override
  String get reportFlowReportCategory => 'आपके जवाब';

  @override
  String get reportFlowSubmit => 'रिपोर्ट भेजें';

  @override
  String get reportFlowBack => 'वापस';

  @override
  String get reportFlowNext => 'आगे';

  @override
  String get reportFlowDone => 'हो गया';

  @override
  String get reportFlowThankYouTitle => 'रिपोर्ट भेजी गई';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'इसे फ़्लैग करने के लिए धन्यवाद';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName की सुरक्षा टीम आपकी रिपोर्ट की समीक्षा करेगी। हम यह नहीं बताएंगे कि यह आपसे आई है।';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'इस इंस्टेंस के एडमिनिस्ट्रेटर आपकी रिपोर्ट की समीक्षा करेंगे। हम यह नहीं बताएंगे कि यह आपसे आई है।';

  @override
  String get reportFlowThankYouNoReportBody =>
      'हमें बताने के लिए धन्यवाद। यह अपने आप में हमारे नियमों का उल्लंघन नहीं करता है, इसलिए हमने कोई रिपोर्ट नहीं भेजी। यदि यह किसी को लक्षित करता है या अपशब्दों का प्रयोग करता है, तो इसे फिर से रिपोर्ट करें और “अपमानजनक या हानिकारक सामग्री” चुनें।';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'हमें बताने के लिए धन्यवाद। यह अपने आप में हमारे नियमों का उल्लंघन नहीं करता है, इसलिए हमने कोई रिपोर्ट नहीं भेजी।';

  @override
  String get reportFlowMoreYouCanDo => 'आपके विकल्प';

  @override
  String reportFlowBlockName(String name) {
    return '$name को ब्लॉक करें';
  }

  @override
  String get reportFlowBlockDescription =>
      'उनके मैसेज छिपाए जाते हैं और वे आपको मैसेज नहीं भेज पाते';

  @override
  String get reportFlowBlockButton => 'ब्लॉक करें';

  @override
  String get reportFlowBlockedButton => 'ब्लॉक किया गया';

  @override
  String get reportFlowUrgentBanner =>
      'अगर कोई तत्काल खतरे में है, तो पहले स्थानीय आपातकालीन सेवाओं से संपर्क करें।';

  @override
  String get reportFlowLoadFailed => 'रिपोर्ट फ़ॉर्म लोड नहीं हो सका।';

  @override
  String get reportFlowTryAgain => 'फिर से कोशिश करें';

  @override
  String get reportFlowOutdated =>
      'रिपोर्ट फ़ॉर्म बदल गया है। कृपया फिर से शुरू करें।';

  @override
  String get reportFlowAlreadyReported =>
      'आपने इस मैसेज की पहले ही रिपोर्ट कर दी है।';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'आपने आज इस प्रोफ़ाइल की पहले ही रिपोर्ट कर दी है।';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'आपने इस कम्युनिटी की पहले ही रिपोर्ट कर दी है।';

  @override
  String get reportFlowRateLimited =>
      'आप बहुत तेज़ी से रिपोर्ट भेज रहे हैं। बाद में फिर से कोशिश करें।';

  @override
  String get reportFlowSubmitFailed =>
      'आपकी रिपोर्ट नहीं भेजी जा सकी। फिर से कोशिश करें।';

  @override
  String get reportFlowAccountSetupRequired =>
      'रिपोर्ट भेजने के लिए अपना अकाउंट क्लेम करें और अपना ईमेल वेरिफ़ाई करें।';

  @override
  String get chatMessageSuppressEmbeds => 'एम्बेड छिपाएँ';

  @override
  String get chatMessageUnsuppressEmbeds => 'एम्बेड अनसप्रेस करें';

  @override
  String get chatMessageDelete => 'मैसेज मिटाएँ';

  @override
  String get chatMessageDeleteConfirmTitle => 'मैसेज मिटाएँ';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'क्या आप वाकई यह संदेश हटाना चाहते हैं?';

  @override
  String get chatMessageDeleteAttachment => 'अटैचमेंट मिटाएँ';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'क्या आप वाकई यह अटैचमेंट डिलीट करना चाहते हैं?';

  @override
  String get chatMessageEditAttachmentAltText => 'ऑल्ट टेक्स्ट एडिट करें';

  @override
  String get chatMessageMore => 'ज़्यादा';

  @override
  String get chatEditingMessage => 'मैसेज एडिट कर रहे हैं';

  @override
  String get chatReplyOriginalDeleted => 'मूल मैसेज मिटा दिया गया';

  @override
  String get chatReplyOriginalFailedToLoad => 'मूल मैसेज लोड नहीं हो पाया';

  @override
  String get chatReplyAttachedMedia => 'मैसेज में अटैच किया गया मीडिया है';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ब्लॉक किए गए संदेश',
      one: '1 ब्लॉक किया गया संदेश',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संभावित स्पैमर संदेश',
      one: '1 संभावित स्पैमर संदेश',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'जवाब छिपा दिया गया है क्योंकि मूल लेखक ब्लॉक किया गया है।';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'जवाब छिपा दिया गया है क्योंकि मूल लेखक को स्पैमर के तौर पर मार्क किया गया है।';

  @override
  String get devMarkAsSpamLocally => 'स्थानीय रूप से स्पैम मार्क करें';

  @override
  String get devIgnoreSpamFlag => 'स्पैम फ़्लैग को अनदेखा करें';

  @override
  String get chatMessagesLoadError => 'संदेश लोड नहीं हो सके।';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'मैसेज लोड नहीं हो पाए';

  @override
  String get chatReplyMentionOverrideTitle => 'मेंशन प्राथमिकता ओवरराइड करें?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname चाहते हैं कि जवाब में उन्हें @मेंशन किया जाए। फिर भी बिना मेंशन के भेजें?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname बिना @मेंशन वाले जवाब पसंद करते हैं। फिर भी मेंशन के साथ भेजें?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'प्राथमिकता को अनदेखा करें';

  @override
  String get chatReplyMentionDisableTooltip =>
      'जिस यूज़र को आप जवाब दे रहे हैं, उसे पिंग करना बंद करने के लिए क्लिक करें।';

  @override
  String get chatReplyMentionEnableTooltip =>
      'जिस यूज़र को आप जवाब दे रहे हैं, उसे पिंग करने के लिए क्लिक करें।';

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
      'जवाब दिए गए यूज़र का ज़िक्र करें';

  @override
  String get chatReplyMentionOn => 'चालू';

  @override
  String get chatReplyMentionOff => 'बंद';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorName को जवाब दे रहे हैं';
  }

  @override
  String chatForwardedFrom(String source) {
    return '$source से फ़ॉरवर्ड किया गया';
  }

  @override
  String get chatForwardedLabel => 'फ़ॉरवर्ड किया गया';

  @override
  String get chatForwardedFromLabel => 'फ़ॉरवर्ड का स्रोत';

  @override
  String get chatReplyCancel => 'जवाब रद्द करें';

  @override
  String get chatEditMessageHint => 'मैसेज एडिट करें';

  @override
  String get chatEditNoChanges => 'सेव करने के लिए कोई बदलाव नहीं';

  @override
  String get chatEditFailed => 'आपका मैसेज अपडेट नहीं हुआ';

  @override
  String get chatEditFailedEditAgain => 'फिर से एडिट करें';

  @override
  String get chatChannelNotReady =>
      'यह चैनल अभी तैयार नहीं है। थोड़ी देर में फिर से प्रयास करें।';

  @override
  String get chatMessageEdited => '(संपादित)';

  @override
  String get chatMessageSilent => 'यह एक @silent संदेश था।';

  @override
  String chatMessageTimestampToday(String time) {
    return 'आज $time बजे';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'कल $time बजे';
  }

  @override
  String get mediaViewerImagePreview => 'इमेज प्रीव्यू';

  @override
  String get mediaViewerClose => 'मीडिया व्यूअर बंद करें';

  @override
  String get mediaViewerOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get mediaViewerOptions => 'मीडिया विकल्प';

  @override
  String get mediaViewerCopyLink => 'लिंक कॉपी करें';

  @override
  String get mediaViewerForward => 'फ़ॉरवर्ड करें';

  @override
  String get mediaViewerZoomIn => 'ज़ूम इन करें';

  @override
  String get mediaViewerZoomOut => 'ज़ूम आउट करें';

  @override
  String get mediaViewerPreviousAttachment => 'पिछला अटैचमेंट';

  @override
  String get mediaViewerNextAttachment => 'अगला अटैचमेंट';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'अटैचमेंट $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'खारिज करें';

  @override
  String get videoPlayerPlay => 'चलाएँ';

  @override
  String get videoPlayerPause => 'रोकें';

  @override
  String get videoPlayerVolume => 'वॉल्यूम';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'प्लेबैक स्पीड ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'फ़ुल स्क्रीन';

  @override
  String get chatAttachmentVideoToggleControls => 'वीडियो कंट्रोल टॉगल करें';

  @override
  String get chatAttachmentVideoMute => 'वीडियो म्यूट करें';

  @override
  String get chatAttachmentVideoUnmute => 'वीडियो म्यूट करें';

  @override
  String get chatAttachmentVideoPlay => 'वीडियो चलाएं';

  @override
  String get chatAttachmentVideoPause => 'वीडियो रोकें';

  @override
  String get chatAttachmentVideoProgress => 'वीडियो प्रगति';

  @override
  String get chatVideoPlaybackFailed => 'यह वीडियो नहीं चलाया जा सका।';

  @override
  String get chatImageCouldNotLoad => 'यह इमेज लोड नहीं हो सकी।';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'इस रोल वाले उन यूज़र को नोटिफ़ाई करें जिनके पास इस चैनल को देखने की अनुमति है।';

  @override
  String get composerAutocompleteSuggestions => 'सुझाव';

  @override
  String get composerAutocompleteCommandsHeading => 'कमांड';

  @override
  String get composerAutocompleteChoicesHeading => 'विकल्प';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'वैकल्पिक आर्ग्युमेंट';

  @override
  String get composerAutocompleteStickersHeading => 'स्टिकर';

  @override
  String get composerAutocompleteEmojisHeading => 'इमोजी';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'कोई GIF नहीं मिला';

  @override
  String get composerCommandShrugDescription =>
      'आपके मैसेज में ¯\\_(ツ)_/¯ जोड़ता है।';

  @override
  String get composerCommandTableflipDescription =>
      'आपके मैसेज में (╯°□°)╯︵ ┻━┻ जोड़ता है।';

  @override
  String get composerCommandUnflipDescription =>
      'आपके मैसेज में ┬─┬ ノ( ゜-゜ノ) जोड़ता है।';

  @override
  String get composerCommandMeDescription =>
      'एक्शन मैसेज भेजें (इटैलिक में रैप हो जाता है)।';

  @override
  String get composerCommandSpoilerDescription =>
      'स्पॉइलर मैसेज भेजें (स्पॉइलर टैग में रैप हो जाता है)।';

  @override
  String get composerCommandTtsDescription => 'टेक्स्ट-टू-स्पीच मैसेज भेजें।';

  @override
  String get composerCommandNickDescription =>
      'इस कम्युनिटी में अपना उपनाम बदलें।';

  @override
  String get composerCommandKickDescription =>
      'इस कम्युनिटी से किसी सदस्य को किक करें।';

  @override
  String get composerCommandBanDescription =>
      'इस कम्युनिटी से किसी सदस्य को बैन करें।';

  @override
  String get composerCommandMsgDescription =>
      'किसी यूज़र को डायरेक्ट मैसेज भेजें।';

  @override
  String get composerCommandSavedDescription =>
      'सेव किया गया मीडिया आइटम भेजें।';

  @override
  String get composerCommandStickerDescription => 'स्टिकर भेजें।';

  @override
  String get composerCommandGifDescription => 'GIF खोजें और भेजें।';

  @override
  String get composerCommandMemberOption => 'जिस सदस्य पर कार्रवाई करनी है।';

  @override
  String get composerCommandReasonOption => 'वजह (वैकल्पिक)।';

  @override
  String get composerCommandMessageOption => 'जो मैसेज भेजना है।';

  @override
  String get composerCommandQueryOption => 'क्या खोजना है।';

  @override
  String get composerCommandNicknameOption =>
      'आपका नया उपनाम, या इसे रीसेट करने के लिए खाली छोड़ दें।';

  @override
  String get composerCommandDeleteMessagesOption =>
      'सदस्य की हालिया मैसेज हिस्ट्री का कितना हिस्सा मिटाना है।';

  @override
  String get composerCommandDeleteMessagesNone => 'कोई भी डिलीट न करें';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'पिछले $count दिन';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'पिछले 24 घंटे';

  @override
  String get composerCommandOptionRequired =>
      'यह विकल्प आवश्यक है। कृपया कोई मान दें।';

  @override
  String get composerCommandClear => 'कमांड साफ़ करें';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'आपने इस कम्युनिटी में अपना उपनाम **$previousNickname** से बदलकर **$newNickname** कर लिया है।';
  }

  @override
  String get composerCommandUnknownUser => 'अज्ञात यूज़र';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username** को संदेश भेजने में विफल। हो सकता है कि उन्होंने DM अक्षम कर दिए हों या आपको ब्लॉक कर दिया हो।';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count और';
  }

  @override
  String get addGuildModalTitle => 'कम्युनिटी जोड़ें';

  @override
  String get addGuildModalLandingDescription =>
      'एक नई कम्युनिटी बनाएँ या किसी मौजूदा कम्युनिटी से जुड़ें।';

  @override
  String get addGuildCreateCommunity => 'कम्युनिटी बनाएँ';

  @override
  String get addGuildJoinCommunity => 'कम्युनिटी में शामिल हों';

  @override
  String get addGuildImportDiscordTemplate => 'डिस्कॉर्ड टेम्प्लेट आयात करें';

  @override
  String get addGuildJoinTitle => 'कम्युनिटी में शामिल हों';

  @override
  String get addGuildJoinDescription =>
      'किसी कम्युनिटी में शामिल होने के लिए इनवाइट लिंक डालें।';

  @override
  String get addGuildInviteLinkLabel => 'इनवाइट लिंक';

  @override
  String get addGuildJoinSubmit => 'कम्युनिटी में शामिल हों';

  @override
  String get addGuildInviteInvalid =>
      'यह आमंत्रण अमान्य है या समाप्त हो गया है।';

  @override
  String get addGuildCreateTitle => 'कम्युनिटी बनाएँ';

  @override
  String get addGuildCreateDescription =>
      'अपने और दोस्तों के चैट करने के लिए एक कम्युनिटी बनाएँ।';

  @override
  String get addGuildCreateNameLabel => 'कम्युनिटी का नाम';

  @override
  String get addGuildCreateSubmit => 'कम्युनिटी बनाएँ';

  @override
  String get addGuildCreateFailed =>
      'समुदाय नहीं बना सका। कृपया पुनः प्रयास करें।';

  @override
  String get addGuildCreateClaimTitle => 'अपना अकाउंट क्लेम करें';

  @override
  String get addGuildCreateClaimDescription =>
      'कम्युनिटी बनाने से पहले आपको अपना अकाउंट क्लेम करना होगा।';

  @override
  String get addGuildCreateVerifyTitle => 'अपना ईमेल वेरिफ़ाई करें';

  @override
  String get addGuildCreateVerifyDescription =>
      'कम्युनिटी बनाने से पहले आपको अपना ईमेल पता वेरिफ़ाई करना होगा।';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'नई कम्युनिटी बनाते समय एनिमेटेड आइकॉन समर्थित नहीं हैं। स्थिर इमेज इस्तेमाल करें।';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'समुदाय बनाकर, आप इनका पालन करने और इन्हें बनाए रखने के लिए सहमत होते हैं ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName समुदाय दिशानिर्देश';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'यह इंस्टेंस एक ही समुदाय का है, इसलिए अतिरिक्त समुदाय नहीं बनाए जा सकते।';

  @override
  String get addGuildCreateChangeIcon => 'आइकॉन बदलें';

  @override
  String get addGuildCreateIconLabel => 'कम्युनिटी आइकॉन';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. अधिकतम 10MB. अनुशंसित: 512×512px';

  @override
  String get addGuildImportDescription =>
      'अपने नए समुदाय में संरचना आयात करने के लिए एक डिस्कॉर्ड टेम्प्लेट यूआरएल पेस्ट करें।';

  @override
  String get addGuildImportUrlLabel => 'टेम्पलेट यूआरएल';

  @override
  String get addGuildImportUrlInvalid =>
      'एक मान्य डिस्कॉर्ड टेम्पलेट यूआरएल या कोड दर्ज करें।';

  @override
  String get addGuildImportFetchFailed =>
      'समुदाय टेम्पलेट लाने में विफल। टेम्पलेट मौजूद नहीं हो सकता है या बाहरी सेवा अनुपलब्ध है।';

  @override
  String get addGuildImportInvalidResponse =>
      'यह एक मान्य टेम्प्लेट प्रतिक्रिया नहीं लगती है।';

  @override
  String get addGuildImportTemplateLabel => 'टेम्पलेट';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount टेक्स्ट, $voiceChannelCount वॉइस, $categoryCount कैटेगरी, $roleCount भूमिकाएँ';
  }

  @override
  String get addGuildImportRemoveIcon => 'आइकॉन हटाएँ';

  @override
  String get addGuildImportTemplateInvalid =>
      'समुदाय टेम्पलेट डेटा अमान्य या खराब है।';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'सभी रिएक्शन हटाएँ';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'क्या आप वाकई इस संदेश से सभी प्रतिक्रियाएँ हटाना चाहते हैं?';

  @override
  String get chatMessagePinConfirm => 'पिन करें';

  @override
  String get chatMessagePinConfirmDescription =>
      'इस मैसेज को चैनल में पिन करें ताकि सभी देख सकें।';

  @override
  String get chatMessageUnpinConfirmTitle => 'मैसेज अनपिन करें';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'इस पिन को अतीत में वापस भेज दें?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username ने $messageLink को इस चैनल पर पिन किया। $allPinsLink देखें।';
  }

  @override
  String get systemPinMessageMessageLink => 'एक संदेश';

  @override
  String get systemPinMessageAllPinsLink => 'सभी पिन किए गए संदेश';

  @override
  String get channelPinsEmptyTitle => 'कोई पिन किए गए मैसेज नहीं';

  @override
  String get channelPinsEmptyDescription => 'पिन किए गए मैसेज यहां दिखते हैं।';

  @override
  String get channelDetailsFallbackTitle => 'विवरण';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'ग्रुप डीएम · $count सदस्य';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$name के साथ अपनी बातचीत बंद करें?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name को छोड़ें?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'चैनल सेटिंग्स';

  @override
  String get channelDetailsGroupSettingsTitle => 'ग्रुप सेटिंग्स';

  @override
  String get channelDetailsDmSettingsTitle => 'DM सेटिंग्स';

  @override
  String get channelDetailsInvitePeople => 'लोगों को आमंत्रित करें';

  @override
  String get channelDetailsCopyLink => 'लिंक कॉपी करें';

  @override
  String get channelMenuCopyChannelLink => 'चैनल लिंक कॉपी करें';

  @override
  String get channelMenuCopyRedirectLink => 'रीडायरेक्ट लिंक कॉपी करें';

  @override
  String get channelDetailsAddFriendsToGroup => 'ग्रुप में दोस्त जोड़ें';

  @override
  String get channelDetailsGroupInvites => 'ग्रुप इनवाइट';

  @override
  String get channelDetailsEditChannel => 'चैनल एडिट करें';

  @override
  String get channelDetailsDeleteChannel => 'चैनल मिटाएँ';

  @override
  String get channelSettingsEditCategory => 'श्रेणी एडिट करें';

  @override
  String get channelSettingsTabOverview => 'अवलोकन';

  @override
  String get channelSettingsTabPermissions => 'अनुमतियाँ';

  @override
  String get channelSettingsTabInvites => 'इनवाइट';

  @override
  String get channelSettingsTabWebhooks => 'वेबहुक';

  @override
  String get channelSettingsDeleteChannel => 'चैनल मिटाएँ';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'क्या आप निश्चित हैं कि आप $channelName को हटाना चाहते हैं? इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'क्या आप पक्का $categoryName को हटाना चाहते हैं? इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get channelSettingsDeleteCategory => 'श्रेणी मिटाएँ';

  @override
  String get channelSettingsChannelUpdated => 'चैनल अपडेट किया गया';

  @override
  String get channelSettingsChannelName => 'चैनल का नाम';

  @override
  String get channelSettingsCategoryName => 'श्रेणी का नाम';

  @override
  String get channelSettingsMyCategory => 'मेरी श्रेणी';

  @override
  String get categoryExpandCategory => 'श्रेणी को बड़ा करें';

  @override
  String get categoryCollapseCategory => 'श्रेणी को छोटा करें';

  @override
  String get categoryExpandAllCategories => 'सभी श्रेणियाँ बड़ी करें';

  @override
  String get categoryCollapseAllCategories => 'सभी श्रेणियों को छोटा करें';

  @override
  String get categoryMuteCategory => 'श्रेणी म्यूट करें';

  @override
  String get categoryUnmuteCategory => 'श्रेणी को अनम्यूट करें';

  @override
  String get categoryCopyCategoryId => 'श्रेणी आईडी कॉपी करें';

  @override
  String get categoryIdCopied => 'श्रेणी आईडी कॉपी की गई';

  @override
  String get channelSettingsChannelNamePlaceholder => 'सामान्य';

  @override
  String get channelSettingsUrl => 'यूआरएल';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'विषय';

  @override
  String get channelSettingsTopicPlaceholder => 'इस चैनल में कोई विषय जोड़ें';

  @override
  String get channelSettingsInsertEmoji => 'इमोजी डालें';

  @override
  String get channelSettingsTopicTooLongTitle => 'चैनल का विषय बहुत लंबा है।';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'विषय छोटा करें और फिर से कोशिश करें।';

  @override
  String get channelSettingsSlowmode => 'स्लोमोड';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'संदेशों के बीच प्रतीक्षा करें। \"$bypassSlowmodePermissionLabel\" इसे बायपास कर सकता है।';
  }

  @override
  String get channelSettingsSlowmodeOff => 'बंद';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours घंटे';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute मिनट';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour घंटा';
  }

  @override
  String get channelSettingsVoiceQuality => 'वॉइस क्वालिटी';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'उच्च बिटरेट = बेहतर गुणवत्ता और अधिक बैंडविड्थ का उपयोग।';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'प्रतिभागी सीमा';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'एक बार में शामिल होने वाले सदस्यों की अधिकतम संख्या। 0 का मतलब असीमित है।';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रतिभागी',
      one: '1 प्रतिभागी',
      zero: '∞ कोई सीमा नहीं',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'कनेक्शन सीमा';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'इस चैनल में एक सदस्य अधिकतम कितने सक्रिय कनेक्शन रख सकता है।';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कनेक्शन',
      one: '1 कनेक्शन',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'वॉइस रीजन';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'इस चैनल के लिए एक वॉयस रीजन चुनें। ऑटोमैटिक सबसे नज़दीकी रीजन का उपयोग करता है।';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'ऑटोमैटिक';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'वॉइस क्षेत्र लोड नहीं हो पाए';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'कुछ देर में फिर से कोशिश करें।';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'इस चैनल के लिए $scopeLevel-स्तरीय सेटिंग को ओवरराइड करें। परिपक्व सामग्री प्रवेश से पहले एक गेट के पीछे दिखाई जाती है।';
  }

  @override
  String get channelSettingsMatureContentInherit => 'इनहेरिट करें';

  @override
  String get channelSettingsMatureContentOn => 'चालू';

  @override
  String get channelSettingsMatureContentOff => 'बंद';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'इस चैनल को परिपक्व सामग्री के लिए चिह्नित करें।';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'इस चैनल को परिपक्व सामग्री के लिए अनियंत्रित छोड़ दें।';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel से लिया गया: चालू';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel से इनहेरिट किया गया: बंद';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'श्रेणी';

  @override
  String get channelSettingsMatureContentCommunityScope => 'कम्युनिटी';

  @override
  String get channelSettingsContentWarningToggle =>
      'इस चैनल में सामग्री चेतावनी दिखाएं';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'इस चैनल में प्रवेश करने से पहले एक सहमति प्रॉम्प्ट चालू करता है।';

  @override
  String get channelSettingsContentWarningText => 'कस्टम चेतावनी टेक्स्ट';

  @override
  String get channelSettingsContentWarningDefault =>
      'इसमें संवेदनशील सामग्री है।';

  @override
  String get channelSettingsUnknownRole => 'अज्ञात रोल';

  @override
  String get channelSettingsUnknownUser => 'अज्ञात यूज़र';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'एक्सेस ओवरराइड';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name के लिए एक्सेस संपादित करें';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'ओवरराइड पर वापस जाएँ';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'इस चैनल के लिए मूल एक्सेस कॉन्फ़िगर करें';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'इस रोल के लिए ओवरराइड कॉन्फ़िगर करें';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'इस सदस्य के लिए ओवरराइड कॉन्फ़िगर करें';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'अनुमतियाँ खोजें…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'चैनल एक्सेस अपडेट किया गया';

  @override
  String get channelSettingsPermissionsTitle => 'पहुँच नियंत्रण';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'यह चैनल पैरेंट कैटेगरी के साथ सिंक किया गया है ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '।';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'यह चैनल पैरेंट कैटेगरी के साथ सिंक नहीं है ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '।';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'श्रेणी के साथ सिंक करें';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'चैनल पैरेंट श्रेणी से सिंक किया गया';

  @override
  String get channelSettingsPermissionsAddOverride => 'ओवरराइड जोड़ें';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'रोल या सदस्य खोजें…';

  @override
  String get channelSettingsDeleteInvite => 'इनवाइट मिटाएँ';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'यह इनवाइट मिटाएँ? इसे पूर्ववत नहीं किया जा सकता है।';

  @override
  String get channelSettingsCopyInviteCode => 'इनवाइट कोड कॉपी करें';

  @override
  String get channelSettingsCopyInviteUrl => 'इनवाइट यूआरएल कॉपी करें';

  @override
  String get channelSettingsWebhookCreated => 'वेबहुक बनाया गया';

  @override
  String get channelSettingsWebhookCreateFailed => 'वेबहुक नहीं बन पाया';

  @override
  String get channelSettingsCreateWebhook => 'वेबहुक बनाएँ';

  @override
  String get channelSettingsInvitesDescription =>
      'इस चैनल के लिए इनवाइट लिंक प्रबंधित करें।';

  @override
  String get channelSettingsInvitesCreate => 'इनवाइट बनाएँ';

  @override
  String get channelSettingsInvitesEmpty => 'कोई इनवाइट लिंक नहीं';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'इस चैनल में अभी तक कोई इनवाइट लिंक नहीं है। लोगों को इस चैनल में इनवाइट करने के लिए एक बनाएँ।';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'इस चैनल के लिए इनवाइट लिंक लोड करने में समस्या हुई। फिर से कोशिश करें।';

  @override
  String get channelSettingsWebhooksDescription =>
      'इस चैनल में मैसेज पोस्ट कर सकने वाले इनकमिंग वेबहुक प्रबंधित करें।';

  @override
  String get channelSettingsWebhooksEmpty => 'कोई वेबहुक नहीं';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'इस चैनल के लिए कोई वेबहुक कॉन्फ़िगर नहीं किया गया है। बाहरी ऐप्लिकेशन को मैसेज पोस्ट करने की अनुमति देने के लिए एक वेबहुक बनाएँ।';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'यह चैनल वेबहुक को सपोर्ट नहीं करता है।';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'आपको इस चैनल के वेबहुक देखने और संपादित करने के लिए \"$permission\" अनुमति की आवश्यकता है।';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'वेबहुक लोड नहीं हो पाए';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'इस चैनल के लिए वेबहुक लोड करने में समस्या हुई। फिर से कोशिश करें।';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creator द्वारा $date को बनाया गया';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'अवतार';

  @override
  String get channelSettingsWebhooksUploadImage => 'इमेज अपलोड करें';

  @override
  String get channelSettingsWebhooksRemove => 'हटाएँ';

  @override
  String get channelSettingsWebhooksName => 'नाम';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'वेबहुक का नाम';

  @override
  String get channelSettingsWebhooksChannel => 'चैनल';

  @override
  String get channelSettingsWebhooksUrl => 'वेबहुक यूआरएल';

  @override
  String get channelSettingsWebhooksCopyUrl => 'वेबहुक यूआरएल कॉपी करें';

  @override
  String get channelSettingsWebhooksDelete => 'वेबहुक मिटाएँ';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'इस वेबहुक को हटाया नहीं जा सका';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'इस वेबहुक को हटा दें? इसे वापस नहीं लाया जा सकता।';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'कुछ देर में फिर से कोशिश करें।';

  @override
  String get channelMenuOpenChat => 'चैट खोलें';

  @override
  String get channelMenuDuplicateChannel => 'चैनल डुप्लिकेट करें';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'नया चैनल $channelName की अनुमतियों का इस्तेमाल करेगा।';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'नया वॉइस चैनल $channelName की अनुमतियों, यूज़र सीमा और बिटरेट का इस्तेमाल करेगा।';
  }

  @override
  String get channelMenuMoveToCategory => 'श्रेणी में ले जाएँ';

  @override
  String get channelMenuNoCategory => 'कोई श्रेणी नहीं';

  @override
  String get channelMoveCategoryFullTitle => 'श्रेणी भरी हुई है';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'इस श्रेणी में पहले से ही अधिकतम $maxChannelsPerCategory चैनल हैं।';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'वयस्क सामग्री सहमति स्थिति रीसेट करें';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'इस चैनल में अपने मैसेज मिटाएँ?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'इससे इस चैनल में आपके द्वारा भेजे गए सभी मैसेज हमेशा के लिए मिट जाएंगे। इसे पहले जैसा नहीं किया जा सकता है।';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'मेरे मैसेज मिटाएँ';

  @override
  String get channelMenuDeletedYourMessages => 'आपके संदेश हटा दिए गए';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'आपके मैसेज मिटाए नहीं जा सके';

  @override
  String get channelDetailsSystemMessage => 'सिस्टम संदेश';

  @override
  String get channelDetailsTextChannel => 'टेक्स्ट चैनल';

  @override
  String get channelDetailsVoiceChannel => 'वॉइस चैनल';

  @override
  String get channelDetailsCategory => 'श्रेणी';

  @override
  String get channelDetailsLinkChannel => 'चैनल लिंक करें';

  @override
  String get channelDetailsGenericChannel => 'चैनल';

  @override
  String get channelDetailsMutedConversation => 'बातचीत म्यूट की गई';

  @override
  String get channelDetailsUnmutedConversation => 'बातचीत अनम्यूट की गई';

  @override
  String get channelDetailsMutedChannel => 'चैनल म्यूट किया गया';

  @override
  String get channelDetailsUnmutedChannel => 'चैनल अनम्यूट किया गया';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'सूचना सेटिंग अपडेट की गईं';

  @override
  String get channelDetailsTabMembers => 'सदस्य';

  @override
  String get channelDetailsTabPins => 'पिन';

  @override
  String get channelDetailsActionMute => 'म्यूट करें';

  @override
  String get channelDetailsActionUnmute => 'अनम्यूट करें';

  @override
  String get channelDetailsActionSearch => 'खोजें';

  @override
  String get channelDetailsActionMore => 'ज़्यादा';

  @override
  String get channelDetailsMembersEmptyTitle => 'कोई सदस्य नहीं';

  @override
  String get channelDetailsMembersEmptyBody =>
      'सदस्य यहाँ तब दिखाई देंगे जब समुदाय का डेटा लोड हो जाएगा।';

  @override
  String get memberListPermissionDeniedTitle => 'आप सदस्य नहीं देख सकते';

  @override
  String get memberListPermissionDeniedBody =>
      'आप इस कम्युनिटी में इस चैनल के सदस्यों को नहीं देख सकते';

  @override
  String get memberListUnavailableTitle => 'सदस्य सूची उपलब्ध नहीं है';

  @override
  String get memberListUnavailableBody =>
      'इस कम्युनिटी में सदस्यों की सूची अभी उपलब्ध नहीं है';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'पिन लोड नहीं हो सके';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"Pin Messages\" अनुमति वाले सदस्य संदेशों को पिन कर सकते हैं ताकि सभी देख सकें।';

  @override
  String get channelDetailsPinsDmEndHint =>
      'आप इस बातचीत में संदेशों को पिन कर सकते हैं ताकि सभी देख सकें।';

  @override
  String get channelDetailsPinsEndReached => 'आप अंत तक पहुँच गए हैं';

  @override
  String get channelHeaderPinnedMessages => 'पिन किए गए मैसेज';

  @override
  String get channelHeaderPinnedMessagesUnread => 'अनदेखे पिन किए गए संदेश';

  @override
  String get channelHeaderMemberList => 'सदस्य सूची';

  @override
  String get channelHeaderInbox => 'इनबॉक्स';

  @override
  String get channelHeaderNotificationSettingsMuted => 'सूचना सेटिंग, म्यूट';

  @override
  String get channelHeaderOpenDetails => 'चैनल की जानकारी खोलें';

  @override
  String get channelDetailsSearchTitle => 'खोजें';

  @override
  String get channelDetailsSearchHint => 'मैसेज खोजें';

  @override
  String get channelDetailsSearchFilterFrom => 'भेजने वाला';

  @override
  String get channelDetailsSearchFilterHas => 'कंटेंट';

  @override
  String get channelDetailsSearchFilterIn => 'चैनल';

  @override
  String get channelDetailsSearchFilterMentions => 'मेंशन';

  @override
  String get channelDetailsSearchFilterMore => 'ज़्यादा';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'सक्रिय';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count चैनल';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count उपयोगकर्ता';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'यूज़र';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'बॉट';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'वेबहुक';

  @override
  String get channelDetailsSearchFilterByChannel =>
      'चैनल के अनुसार फ़िल्टर करें';

  @override
  String get channelDetailsSearchChannelsHint => 'चैनल खोजें';

  @override
  String get channelDetailsSearchChannelsEmpty => 'कोई चैनल नहीं मिला';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'पिन किया हुआ';

  @override
  String get channelDetailsSearchPinnedTrue => 'केवल पिन किए गए';

  @override
  String get channelDetailsSearchPinnedFalse => 'पिन किए गए को छोड़कर';

  @override
  String get channelDetailsSearchClearFilter => 'साफ़ करें';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'लेखक का प्रकार';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'तारीख';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'तारीख मोड';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'तारीख चुनें';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'लिंक होस्टनाम';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'फ़ाइल नाम में शामिल है';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'फ़ाइल एक्सटेंशन';

  @override
  String get channelDetailsSearchContentPoll => 'पोल';

  @override
  String get channelDetailsSearchContentPollDescription => 'पोल वाले संदेश';

  @override
  String get channelDetailsSearchContentForward => 'फ़ॉरवर्ड करें';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'फॉरवर्ड किए गए संदेश';

  @override
  String get channelDetailsSearchFilterSort => 'क्रमबद्ध करें';

  @override
  String get channelHeaderSearchFiltersTitle => 'खोज फ़िल्टर';

  @override
  String get channelHeaderSearchRecentTitle => 'हाल की खोजें';

  @override
  String get channelHeaderSearchUsersTitle => 'यूज़र';

  @override
  String get channelHeaderSearchChannelsTitle => 'चैनल';

  @override
  String get channelHeaderSearchValuesTitle => 'मान';

  @override
  String get channelHeaderSearchDatesTitle => 'तारीखें';

  @override
  String get channelHeaderSearchDefaultBadge => 'डिफ़ॉल्ट';

  @override
  String get channelHeaderSearchClearHistory => 'साफ़ करें';

  @override
  String get channelSearchRemoveRecent => 'हाल की खोजों से हटाएँ';

  @override
  String get channelSearchFiltersButton => 'फ़िल्टर';

  @override
  String get channelSearchFilterMenuTitle => 'नतीजे फ़िल्टर करें';

  @override
  String get channelSearchFilterFromLabel => 'किसी खास व्यक्ति से';

  @override
  String get channelSearchFilterMentionsLabel =>
      'किसी खास व्यक्ति को मेंशन करता है';

  @override
  String get channelSearchFilterHasLabel => 'इसमें लिंक, फ़ाइल या एम्बेड है';

  @override
  String get channelSearchFilterInLabel => 'किसी खास चैनल में';

  @override
  String get channelSearchFilterDuringLabel => 'किसी तारीख को भेजा गया';

  @override
  String get channelSearchFilterBeforeLabel => 'किसी तारीख से पहले भेजा गया';

  @override
  String get channelSearchFilterAfterLabel => 'किसी तारीख के बाद भेजा गया';

  @override
  String get channelSearchFilterPinnedLabel => 'पिन किया हुआ या नहीं';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'लेखक के प्रकार के अनुसार';

  @override
  String get channelSearchDateToday => 'आज';

  @override
  String get channelSearchDateYesterday => 'कल';

  @override
  String get channelSearchTabMessages => 'मैसेज';

  @override
  String get channelSearchTabImages => 'इमेज';

  @override
  String get channelSearchTabPins => 'पिन';

  @override
  String get channelSearchTabLinks => 'लिंक';

  @override
  String get channelSearchTabFiles => 'फ़ाइलें';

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
  String get channelHeaderSearchFilterDescFrom => 'कोई यूज़र';

  @override
  String get channelHeaderSearchFilterDescMentions => 'कोई यूज़र';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'लिंक, एम्बेड, इमेज, वीडियो, साउंड, फ़ाइल, स्टिकर, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'कोई तारीख या तारीखों की रेंज';

  @override
  String get channelHeaderSearchFilterDescOn => 'कोई तारीख या तारीखों की रेंज';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'कोई तारीख या तारीखों की रेंज';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'कोई तारीख या तारीखों की रेंज';

  @override
  String get channelHeaderSearchFilterDescIn => 'एक चैनल';

  @override
  String get channelHeaderSearchFilterDescPinned => 'सही या गलत';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'उपयोगकर्ता, बॉट या वेबहुक';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'एक होस्टनाम, जैसे example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'अटैचमेंट फ़ाइल नाम का हिस्सा';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'एक फ़ाइल एक्सटेंशन, जैसे png';

  @override
  String get channelHeaderSearchFilterDescSort => 'टाइमस्टैंप या प्रासंगिकता';

  @override
  String get channelHeaderSearchFilterDescOrder => 'आरोही या अवरोही';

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
      other: '$countString परिणाम',
      one: '1 परिणाम',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'यूज़र के अनुसार फ़िल्टर करें';

  @override
  String get channelDetailsSearchFilterByContent =>
      'कंटेंट के अनुसार फ़िल्टर करें';

  @override
  String get channelDetailsSearchSortBy =>
      'परिणामों को इनके अनुसार क्रमबद्ध करें';

  @override
  String get channelDetailsSearchIn => 'इसमें खोजें';

  @override
  String get channelDetailsSearchEmptyTitle => 'इस बातचीत में खोजें';

  @override
  String get channelDetailsSearchEmptyBody =>
      'संदेश खोजने के लिए टेक्स्ट, लेखक या सामग्री फ़िल्टर दर्ज करें।';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'संदेश इंडेक्स किए जा रहे हैं';

  @override
  String get channelDetailsSearchIndexingBody =>
      'इस दायरे की खोज पूरी होने के बाद थोड़ी देर में फिर से प्रयास करें।';

  @override
  String get channelDetailsSearchNoResultsTitle => 'कोई परिणाम नहीं';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'अलग-अलग खोज शब्द या फ़िल्टर आज़माएँ।';

  @override
  String get channelDetailsMembersOnline => 'ऑनलाइन';

  @override
  String get channelDetailsMembersOffline => 'ऑफ़लाइन';

  @override
  String get channelDetailsMemberYou => 'आप';

  @override
  String get channelDetailsSearchUsersHint => 'यूज़र खोजें';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'सदस्यों को खोजने के लिए टाइप करें';

  @override
  String get channelDetailsSearchUsersEmpty => 'कोई यूज़र नहीं मिला';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'कोई यूज़र उपलब्ध नहीं है';

  @override
  String get channelDetailsDone => 'हो गया';

  @override
  String get channelDetailsHasFilterPrompt =>
      'ऐसे मैसेज दिखाएं जिनमें ये शामिल हों:';

  @override
  String get channelDetailsRetry => 'पुनः प्रयास करें';

  @override
  String get channelDetailsPinnedMessageTitle => 'पिंड किया गया संदेश';

  @override
  String get channelDetailsSearchResultTitle => 'खोज परिणाम';

  @override
  String get channelDetailsJumpToMessage => 'मैसेज पर जाएं';

  @override
  String get channelDetailsUnpinMessage => 'मैसेज अनपिन करें';

  @override
  String get channelDetailsCopyMessageLink => 'मैसेज लिंक कॉपी करें';

  @override
  String get channelDetailsCopyMessageId => 'मैसेज आईडी कॉपी करें';

  @override
  String get channelDetailsMessageUnpinned => 'मैसेज अनपिन किया गया';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'मौजूदा कम्युनिटी';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'मौजूदा DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'सभी कम्युनिटी';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'केवल सभी DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'सभी DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'केवल खुले DM';

  @override
  String get channelDetailsSearchScopeOpenDms => 'खुले DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'सभी DM + कम्युनिटी';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'खुले DM + कम्युनिटी';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'सिर्फ़ इस कम्युनिटी में खोजें';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'सिर्फ़ इस DM में खोजें';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'आपके द्वारा वर्तमान में शामिल की गई सभी कम्युनिटीज़ में';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'सिर्फ़ उन सभी DM में जिनमें आप कभी रहे हैं';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'उन सभी DM में जिनमें आप कभी रहे हैं';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'आपके द्वारा खोले गए सभी डीएम में';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'आपके द्वारा खोले गए सभी डीएम में';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'आपके द्वारा की गई सभी DMs + आपके द्वारा वर्तमान में शामिल सभी समुदायों में';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'आपके सभी खुले हुए DMs + आपके द्वारा वर्तमान में शामिल सभी समुदायों में';

  @override
  String get channelDetailsSearchSortNewest => 'सबसे नया पहले';

  @override
  String get channelDetailsSearchSortOldest => 'सबसे पुराना पहले';

  @override
  String get channelDetailsSearchSortRelevance => 'सबसे ज़्यादा प्रासंगिक';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'सबसे नए मैसेज पहले दिखाएं';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'सबसे पुराने मैसेज पहले दिखाएं';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'सबसे प्रासंगिक मैसेज पहले दिखाएं';

  @override
  String get channelDetailsSearchContentImage => 'इमेज अपलोड';

  @override
  String get channelDetailsSearchContentVideo => 'वीडियो अपलोड';

  @override
  String get channelDetailsSearchContentAudio => 'ऑडियो अपलोड';

  @override
  String get channelDetailsSearchContentFile => 'फ़ाइल अपलोड';

  @override
  String get channelDetailsSearchContentLink => 'लिंक';

  @override
  String get channelDetailsSearchContentEmbed => 'लिंक प्रीव्यू या एम्बेड';

  @override
  String get channelDetailsSearchContentSticker => 'स्टिकर';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'सिर्फ़ अपलोड की गई इमेज फ़ाइलें';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'सिर्फ़ अपलोड की गई वीडियो फ़ाइलें';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'सिर्फ़ अपलोड की गई ऑडियो फ़ाइलें';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'कोई भी अपलोड किया गया अटैचमेंट';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'मैसेज टेक्स्ट में टाइप किया गया यूआरएल';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'लिंक से बने प्रीव्यू और रिच एम्बेड, अपलोड नहीं';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'मैसेज के साथ स्टिकर अटैच किया गया';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count प्रकार';
  }

  @override
  String get personalNotesTitle => 'निजी नोट्स';

  @override
  String get personalNotesSubtitle =>
      'आपके विचारों और रिमाइंडर के लिए आपकी निजी जगह';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName में आपका स्वागत है। ग्रुप शुरू करने के लिए दोस्तों को जोड़ें।';
  }

  @override
  String get groupDmWelcomeEditGroup => 'ग्रुप एडिट करें';

  @override
  String get groupDmWelcomeAddFriends => 'ग्रुप में दोस्त जोड़ें';

  @override
  String get dmGroupInvites => 'इनवाइट';

  @override
  String get groupDmEditTitle => 'ग्रुप एडिट करें';

  @override
  String get groupDmGroupName => 'ग्रुप का नाम';

  @override
  String get groupDmMyGroup => 'मेरा ग्रुप';

  @override
  String get groupDmGroupNameMaxLength =>
      'ग्रुप का नाम 100 वर्ण से ज़्यादा नहीं होना चाहिए';

  @override
  String get groupDmGroupIcon => 'ग्रुप आइकॉन';

  @override
  String get groupDmUploadIcon => 'आइकॉन अपलोड करें';

  @override
  String get groupDmChangeIcon => 'आइकॉन बदलें';

  @override
  String get groupDmRemoveIcon => 'आइकॉन हटाएँ';

  @override
  String get groupDmUpdated => 'ग्रुप अपडेट किया गया';

  @override
  String get groupDmUpdateFailed =>
      'समूह को अपडेट नहीं किया जा सका। पुनः प्रयास करें।';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'एनिमेटेड आइकॉन समर्थित नहीं हैं। स्थिर इमेज इस्तेमाल करें।';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'एनिमेटेड आइकॉन समर्थित नहीं हैं';

  @override
  String get groupDmIconFileTooLargeTitle => 'आइकॉन फ़ाइल बहुत बड़ी है';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'आइकन फ़ाइल बहुत बड़ी है। $maxSize से छोटी फ़ाइल चुनें।';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'आइकॉन फ़ॉर्मैट समर्थित नहीं है';

  @override
  String get groupDmUnsupportedIconFormatBody => 'असमर्थित फ़ाइल प्रकार।';

  @override
  String get groupDmInvalidImage => 'अमान्य इमेज';

  @override
  String get groupDmInvalidImageBody =>
      'यह इमेज अमान्य है। कोई दूसरी इमेज आज़माएँ।';

  @override
  String get groupDmAddFriends => 'जोड़ें';

  @override
  String get groupDmOrSendInvite => 'या किसी दोस्त को इनवाइट भेजें:';

  @override
  String get groupDmGenerateInviteLink => 'इनवाइट लिंक जनरेट करें';

  @override
  String get groupDmCreateInvite => 'बनाएँ';

  @override
  String get groupDmInviteExpires24Hours =>
      'आपका इनवाइट 24 घंटे में समाप्त हो जाएगा';

  @override
  String get groupDmAddFriendFailed =>
      'इस दोस्त को ग्रुप में नहीं जोड़ा जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get groupDmGroupFull =>
      'यह ग्रुप भरा हुआ है। और लोगों को जोड़ने से पहले किसी को हटाएँ।';

  @override
  String get groupDmRateLimited =>
      'आप बहुत तेज़ी से आगे बढ़ रहे हैं। कुछ देर इंतज़ार करें और फिर से कोशिश करें।';

  @override
  String get groupDmCreateInviteFailedBody =>
      'इनवाइट लिंक जनरेट नहीं किया जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get guildNavbarCreateInviteFailed =>
      'आमंत्रण लिंक नहीं बना सका। कृपया पुनः प्रयास करें।';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'इस चैनल में आमंत्रण बनाने की आपकी अनुमति नहीं है।';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'यह समुदाय अपनी आमंत्रण सीमा तक पहुँच गया है।';

  @override
  String get groupDmCopyInviteFailed => 'इनवाइट लिंक कॉपी नहीं हो पाया';

  @override
  String get groupDmInvitesOwnerOnly =>
      'केवल ग्रुप का मालिक ही इनवाइट मैनेज कर सकता है।';

  @override
  String get groupDmNoInvitesCreated => 'कोई इनवाइट नहीं बनाया गया';

  @override
  String get groupDmLoadingInvites => 'इनवाइट लोड हो रहे हैं…';

  @override
  String get groupDmInvitesLoadFailed =>
      'इनवाइट लोड नहीं हो पाए। फिर से कोशिश करें।';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'यह इनवाइट रद्द करें? इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get groupDmInviteRevoked => 'इनवाइट रद्द किया गया';

  @override
  String get groupDmRemoveFromGroup => 'ग्रुप से हटाएँ';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'क्या आप $userName को ग्रुप से हटाना चाहते हैं?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'हटाएँ';

  @override
  String get groupDmRemovedFromGroup => 'ग्रुप से हटा दिया गया';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName अभी भी ग्रुप में है। थोड़ी देर में फिर से कोशिश करें।';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name द्वारा बनाया गया। $time में समाप्त हो रहा है।';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'यह $channelName की शुरुआत है।';
  }

  @override
  String get personalNotesComposerHint => 'खुद को संदेश भेजें';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelName में मैसेज करें';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientName को संदेश भेजें';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupName को मैसेज करें';
  }

  @override
  String get groupDmComposerHint => 'मैसेज ग्रुप';

  @override
  String get composerHint => 'मैसेज करें';

  @override
  String get composerOpenExpressionPicker => 'इमोजी और मीडिया पिकर खोलें';

  @override
  String get composerShowKeyboard => 'कीबोर्ड दिखाएँ';

  @override
  String get composerCloseAttachmentPanel => 'अटैचमेंट पिकर बंद करें';

  @override
  String get composerSendMessage => 'संदेश भेजें';

  @override
  String get chatAttachmentPanelPhotos => 'फ़ोटो';

  @override
  String get chatAttachmentPanelFiles => 'फ़ाइलें';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'फोटो लाइब्रेरी एक्सेस की आवश्यकता है';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'हाल की फ़ोटो और वीडियो देखने और अटैच करने के लिए फ़ोटो लाइब्रेरी एक्सेस की अनुमति दें।';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'सेटिंग्स खोलें';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'यहाँ सिर्फ़ वही फ़ोटो और वीडियो दिखते हैं जिन्हें आपने शेयर करने के लिए चुना है।';

  @override
  String get chatAttachmentLibraryLimitedManage => 'प्रबंधित करें';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', भेज रहा है';

  @override
  String get messageAccessibilityFailedSuffix => ', भेजने में विफल';

  @override
  String get messageAccessibilityAttachmentSummary => 'एक अटैचमेंट';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count अटैचमेंट';
  }

  @override
  String get messageAccessibilityImageSummary => 'एक छवि';

  @override
  String get messageAccessibilityVideoSummary => 'एक वीडियो';

  @override
  String get messageAccessibilityAudioSummary => 'एक ऑडियो फ़ाइल';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'स्टिकर $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'फ़ाइल $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'एक स्पॉइलर अटैचमेंट';

  @override
  String get messageAccessibilityEmbedSummary => 'एक एम्बेड';

  @override
  String get messageAccessibilityEmptySummary => 'एक संदेश';

  @override
  String get personalNotesPrivateSpace => 'आपकी निजी जगह';

  @override
  String get purgePersonalNotes => 'निजी नोट्स मिटाएँ';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'यह आपके व्यक्तिगत नोट्स में हर संदेश और अटैचमेंट को स्थायी रूप से हटा देगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get purgePersonalNotesConfirmButton => 'मिटाएँ';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'व्यक्तिगत नोट्स से $count संदेश हटा दिए गए';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'निजी नोट्स पहले से ही खाली थे';

  @override
  String get purgePersonalNotesFailed => 'व्यक्तिगत नोट्स साफ़ नहीं किए जा सके';

  @override
  String get userSettingsGroupYourAccount => 'आपका खाता';

  @override
  String get userSettingsGroupBilling => 'बिलिंग';

  @override
  String get userSettingsGroupApplication => 'ऐप्लिकेशन';

  @override
  String get userSettingsGroupDeveloper => 'डेवलपर';

  @override
  String get userSettingsGroupStaffOnly => 'सिर्फ़ स्टाफ़';

  @override
  String get userSettingsSearchPlaceholder => 'सेटिंग्स खोजें…';

  @override
  String get userSettingsSearchClear => 'खोज साफ़ करें';

  @override
  String get userSettingsSearchNoResults => 'कोई सेटिंग्स नहीं मिलीं';

  @override
  String get userSettingsCopyLinkToSection => 'अनुभाग का लिंक कॉपी करें';

  @override
  String get userSettingsCopyLinkToPage => 'पेज का लिंक कॉपी करें';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName पेज';
  }

  @override
  String get userSettingsNavProfile => 'प्रोफ़ाइल';

  @override
  String get userSettingsNavSecurityLogin => 'सुरक्षा और लॉगिन';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'उपहार';

  @override
  String get giftSettingsClaimAccountTitle => 'अपना अकाउंट क्लेम करें';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium उपहार कोड को रिडीम करने या प्रबंधित करने के लिए अपना खाता क्लेम करें।';

  @override
  String get giftSettingsRedeemTitle => 'उपहार रिडीम करें';

  @override
  String get giftSettingsRedeemDescription =>
      'अपने खाते के लिए Plutonium रिडीम करने के लिए एक उपहार कोड दर्ज करें।';

  @override
  String get giftSettingsRedeemPlaceholder => 'उपहार कोड डालें…';

  @override
  String get giftSettingsRedeemButton => 'रिडीम करें';

  @override
  String get giftSettingsRedeemSuccess =>
      'उपहार सफलतापूर्वक रिडीम हो गया. अपने Plutonium का आनंद लें।';

  @override
  String get giftSettingsPurchasedTitle => 'खरीदे गए उपहार';

  @override
  String get giftSettingsPurchasedDescription =>
      'अपने खरीदे गए Plutonium उपहार कोड प्रबंधित करें। उपहार URL किसी खास व्यक्ति के साथ साझा करें या इसे अपने लिए रिडीम करें!';

  @override
  String get giftSettingsEmptyTitle => 'अभी तक कोई उपहार नहीं';

  @override
  String get giftSettingsEmptyDescription =>
      'दोस्तों के साथ साझा करने के लिए Plutonium टैब से Plutonium उपहार खरीदें।';

  @override
  String get giftSettingsGoToPlutonium => 'Plutonium पर जाएँ';

  @override
  String get giftSettingsLoadFailedTitle => 'उपहार इन्वेंट्री लोड नहीं हो पाई';

  @override
  String get giftSettingsLoadFailedDescription => 'बाद में फिर से कोशिश करें।';

  @override
  String get giftSettingsTryAgain => 'फिर से कोशिश करें';

  @override
  String get giftSettingsGiftUrl => 'उपहार यूआरएल';

  @override
  String get giftSettingsCopy => 'कॉपी करें';

  @override
  String get giftSettingsCopied => 'कॉपी किया गया';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$date को खरीदा गया';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$date को रिडीम किया गया';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$name द्वारा रिडीम किया गया';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'यह उपहार रिडीम हो चुका है';

  @override
  String get giftSettingsRedeemForYourself => 'अपने लिए रिडीम करें';

  @override
  String get giftSettingsShareWithFriend => 'किसी दोस्त के साथ शेयर करें';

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
  String get premiumMonthly => 'मासिक';

  @override
  String get premiumYearly => 'सालाना';

  @override
  String get premiumBuyGift => 'उपहार खरीदें';

  @override
  String get premiumScrollPrompt =>
      'Plutonium के साथ शामिल सभी सुविधाओं को देखने के लिए नीचे स्क्रॉल करें';

  @override
  String get premiumFreeVsPlutonium => 'मुफ़्त बनाम Plutonium';

  @override
  String get premiumFreeColumn => 'मुफ़्त';

  @override
  String get premiumGiftBannerOne =>
      'आपके लिए एक नया उपहार कोड इंतज़ार कर रहा है!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'आपके लिए $count नए उपहार कोड इंतज़ार कर रहे हैं!';
  }

  @override
  String get premiumViewGifts => 'उपहार देखें';

  @override
  String get premiumReadyToUpgrade => 'अपग्रेड करने के लिए तैयार हैं?';

  @override
  String get premiumReadyToBuyGift => 'उपहार खरीदने के लिए तैयार हैं?';

  @override
  String get premiumManageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String get premiumRedeemGiftCode => 'उपहार कोड रिडीम करें';

  @override
  String get premiumGiftBadge => 'उपहार';

  @override
  String get premiumCancelSubscriptionTitle => 'सदस्यता रद्द करें?';

  @override
  String get premiumCancelSubscriptionBody =>
      'आपके पर्क आपकी अगली रिन्यूअल तारीख तक बने रहेंगे, फिर दोबारा सदस्यता लेने और अपनी सब्सक्राइबर हिस्ट्री बनाए रखने के लिए 3 दिन का ग्रेस पीरियड मिलेगा।';

  @override
  String get premiumCancelSubscriptionConfirm => 'सदस्यता रद्द करें';

  @override
  String get premiumPurchaseHistoryTitle => 'खरीद इतिहास';

  @override
  String get premiumPurchaseHistoryDescription =>
      'आपकी हाल की इनवॉइस। अपने सब्सक्रिप्शन के लिए भुगतान विधि बदलने के लिए, बिलिंग पोर्टल में एक जोड़ें या चुनें और उसे डिफ़ॉल्ट बनाएं।';

  @override
  String get premiumManagePaymentMethods => 'भुगतान के तरीके प्रबंधित करें';

  @override
  String get premiumSelfServeRefundButton => 'पिछली खरीदारी का रिफ़ंड';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'खरीदारी करके, आप <terms>सेवा की शर्तों</terms> और <privacy>गोपनीयता नीति</privacy> से सहमत होते हैं।',
      'terms':
          'खरीदारी करके, आप <terms>सेवा की शर्तों</terms> से सहमत होते हैं।',
      'other':
          'खरीदारी करके, आप <privacy>गोपनीयता नीति</privacy> से सहमत होते हैं।',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'खरीदारी करके, आप <terms>सेवा की शर्तों</terms> और <privacy>गोपनीयता नीति</privacy> से सहमत हुए।',
      'terms': 'खरीदारी करके, आप <terms>सेवा की शर्तों</terms> से सहमत हुए।',
      'other': 'खरीदारी करके, आप <privacy>गोपनीयता नीति</privacy> से सहमत हुए।',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>सेवा की शर्तें</terms> और <privacy>गोपनीयता नीति</privacy>',
      'terms': '<terms>सेवा की शर्तें</terms>',
      'other': '<privacy>गोपनीयता नीति</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$date तक सक्रिय';
  }

  @override
  String get premiumSubscriptionCanceling => 'रद्द किया जा रहा है';

  @override
  String premiumCancelsOn(String date) {
    return '$date को रद्द हो जाएगा। तब तक लाभ सक्रिय रहेंगे।';
  }

  @override
  String get premiumReactivateSubscription => 'फिर से सक्रिय करें';

  @override
  String premiumGiftedUntil(String date) {
    return '$date तक उपहार में दिया गया। यह स्वतः नवीनीकृत नहीं होता है।';
  }

  @override
  String get premiumGiftGraceEnded =>
      'आपका उपहार समय समाप्त हो गया है। Plutonium जारी रखने के लिए सब्सक्राइब करें।';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'आपको अभी शुल्क लिया जाएगा। आपके उपहार का शेष समय आपके भुगतान की अवधि के बाद जोड़ा जाएगा, इसलिए इसमें से कुछ भी व्यर्थ नहीं जाएगा।';

  @override
  String get premiumComparisonFeatureColumn => 'सुविधा';

  @override
  String get premiumDisclaimerRefund =>
      'भुगतान के 3 दिनों के भीतर, हर 30 दिनों में एक बार, सेल्फ़-सर्व रिफंड उपलब्ध है। सदस्यता वापस करने से वह रद्द हो जाती है। EU/EEA खरीदार तुरंत सामग्री एक्सेस करने के लिए चेकआउट पर 14-दिन के निकासी के अधिकार को छोड़ देते हैं। चार्जबैक के बजाय इन-ऐप रिफंड बटन का उपयोग करें। चार्जबैक आपके अकाउंट को स्थायी रूप से प्रतिबंधित कर सकते हैं। Stripe भुगतान को सुरक्षित रूप से संभालता है। हम आपका पूरा कार्ड नंबर कभी नहीं देखते हैं।';

  @override
  String get premiumTermsOfService => 'सेवा की शर्तें';

  @override
  String get premiumPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get premiumCheckoutStartFailedTitle => 'चेकआउट शुरू नहीं किया जा सका';

  @override
  String get premiumCheckoutStartFailedBody =>
      'चेकआउट शुरू करते समय कुछ गड़बड़ हो गई। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get premiumPlanUnavailable =>
      'यह प्लान उपलब्ध नहीं है। सहायता से संपर्क करें।';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'यह प्लान उपलब्ध नहीं है। इस इंस्टेंस के एडमिनिस्ट्रेटर से संपर्क करें।';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'ऐप के इस संस्करण में कीमतें थोड़ी ज़्यादा हैं, क्योंकि हर भुगतान का $percent इसके वितरण की लागत में जाता है।';
  }

  @override
  String get premiumCompletePaymentTitle => 'भुगतान पूरा करें';

  @override
  String get premiumCompletePaymentBody =>
      'आप भुगतान पूरा करने के लिए अब स्ट्राइप पर जा रहे हैं। इसे पूरा करने के बाद Fluxer पर वापस आएं।';

  @override
  String get premiumChoosePaymentMethodTitle => 'भुगतान का तरीका चुनें';

  @override
  String get premiumPixPaymentPromptDescription =>
      'अपने ब्राज़ीलियाई बैंक से सीधे आवर्ती शुल्क को अधिकृत करने के लिए Pix ऑटोमैटिको से भुगतान करें। या अगले स्क्रीन पर स्ट्राइप पर क्रेडिट कार्ड दर्ज करने के लिए कार्ड का उपयोग करें।';

  @override
  String get premiumUsePix => 'Pix का उपयोग करें';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'UPI से भुगतान करके अपने भारतीय बैंक से RBI-अनुपालक ई-मैंडेट सेट करें। या स्ट्राइप की अगली स्क्रीन पर क्रेडिट कार्ड डालने के लिए कार्ड का उपयोग करें।';

  @override
  String get premiumUseUpi => 'UPI का उपयोग करें';

  @override
  String get premiumUseCard => 'कार्ड का उपयोग करें';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'बिलिंग पोर्टल नहीं खुल सका';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'बिलिंग पोर्टल खोलते समय कुछ गड़बड़ हो गई। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get premiumAlreadyVisionaryTitle => 'आप पहले से ही विजनरी हैं';

  @override
  String get premiumAlreadyVisionaryBody =>
      'विजनरी में पहले से ही परमानेंट एक्सेस शामिल है, इसलिए बार-बार सदस्यता लेने की ज़रूरत नहीं है। आप अभी भी दूसरों के लिए उपहार खरीद सकते हैं।';

  @override
  String get premiumExistingSubscriptionTitle => 'सदस्यता पहले से मौजूद है';

  @override
  String get premiumExistingSubscriptionBody =>
      'हमें इस खाते के लिए एक मौजूदा Fluxer Plutonium सदस्यता मिली है। भुगतान विवरण अपडेट करने या नवीनीकरण की स्थिति जांचने के लिए इसे सुरक्षित बिलिंग पोर्टल में प्रबंधित करें। यदि आपने अभी भुगतान किया है, तो एक मिनट प्रतीक्षा करें और इस पृष्ठ को पुनः खोलें।';

  @override
  String get premiumPurchasesDisabledTitle => 'खरीदारी उपलब्ध नहीं है';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'इस खाते के लिए खरीदारी अक्षम कर दी गई है। यदि यह गलत लगता है तो $supportEmail पर संपर्क करें।';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'इस खाते के लिए खरीदारी अक्षम कर दी गई है। यदि यह गलत लगता है तो इस इंस्टेंस के एडमिनिस्ट्रेटर से संपर्क करें।';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium खरीदने के लिए अपना खाता क्लेम करें।';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium खरीदने से पहले आपको अपना ईमेल वेरिफाई करना होगा।';

  @override
  String get premiumPerkCommunities => 'कम्युनिटी';

  @override
  String get premiumPerkMessageCharacterLimit => 'मैसेज वर्ण सीमा';

  @override
  String get premiumPerkFileUploadSize => 'फ़ाइल अपलोड का साइज़';

  @override
  String get premiumPerkUseAnimatedEmojis => 'एनिमेटेड इमोजी इस्तेमाल करें';

  @override
  String get premiumPerkVideoQuality => 'वीडियो क्वालिटी';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'एनिमेटेड अवतार और प्रोफ़ाइल बैनर';

  @override
  String get premiumPerkEarlyAccess => 'नई सुविधाओं का अर्ली एक्सेस';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '4K/60fps तक';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly या $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'या';

  @override
  String get storePlutoniumManageHeading => 'आपकी सदस्यता';

  @override
  String get storePlutoniumCompareProfile =>
      'हर कम्युनिटी के लिए एक अलग प्रोफ़ाइल';

  @override
  String get storePlutoniumCompareBadge => 'आपकी प्रोफ़ाइल पर सब्सक्राइबर बैज';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'सहेजे जा सकने वाले वीडियो कॉल बैकग्राउंड';

  @override
  String get storePlutoniumCompareCommunities =>
      'आप जिन कम्युनिटी से जुड़ सकते हैं';

  @override
  String get storePlutoniumCompareCharacters => 'एक संदेश में अक्षर';

  @override
  String get storePlutoniumCompareUpload => 'अपलोड करने के लिए सबसे बड़ी फ़ाइल';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'संदेशों में एनिमेटेड इमोजी का उपयोग करें';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'किसी भी कम्युनिटी में कस्टम इमोजी और स्टिकर का उपयोग करें';

  @override
  String get storePlutoniumCompareAvatar => 'एनिमेटेड अवतार और प्रोफ़ाइल बैनर';

  @override
  String get storePlutoniumCompareThemes => 'ऐप के लिए कस्टम थीम';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Visionary के बारे में और जानें।';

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
      'किसी भी चैट में कस्टम इमोजी और स्टिकर';

  @override
  String get storePlutoniumHighlightProfile =>
      'एनिमेटेड प्रोफ़ाइल, बैज और कस्टम 4-अंकीय संख्या';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'हर कम्युनिटी के लिए एक अलग प्रोफ़ाइल';

  @override
  String get storePlutoniumHighlightsMore => 'और भी बहुत कुछ';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'जब तक आप रद्द नहीं करते, Google Play के माध्यम से अपने आप नवीनीकृत हो जाता है।';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'जब तक आप रद्द नहीं करते, तब तक App Store के माध्यम से अपने आप नवीनीकृत होता रहता है।';

  @override
  String get storePlutoniumAppleEula =>
      'Apple की स्टैंडर्ड उपयोग की शर्तें (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'खरीदारी रीस्टोर करें';

  @override
  String get storePlutoniumRestoreDone =>
      'आपकी Plutonium सदस्यता रीस्टोर हो गई।';

  @override
  String get storePlutoniumRestoreNothing =>
      'इस Apple Account के लिए रीस्टोर करने को कोई Plutonium सदस्यता नहीं है।';

  @override
  String get storePlutoniumRestoreFailed =>
      'खरीदारी रीस्टोर नहीं हो सकी। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'आपके पास पहले से ही Fluxer Plutonium की सदस्यता है।';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'इस डिवाइस का Apple Account पहले से किसी दूसरे Fluxer अकाउंट के Plutonium के लिए भुगतान कर रहा है।';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium नहीं जोड़ा गया';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store ने आपकी खरीदारी की पुष्टि कर दी है, लेकिन Plutonium इस अकाउंट में नहीं जोड़ा जा सका। फिर से कोशिश करने के लिए \"खरीदारी रीस्टोर करें\" पर टैप करें, या अगर फिर भी काम न करे तो सहायता टीम से संपर्क करें।';

  @override
  String get storePlutoniumWaiting =>
      'खरीद प्राप्त हुई। Plutonium सक्रिय होने के बाद यहां दिखाई देगा।';

  @override
  String get storePlutoniumApprovalPending =>
      'आपकी खरीदारी मंज़ूरी का इंतज़ार कर रही है। मंज़ूरी मिलते ही Plutonium आपके अकाउंट में जोड़ दिया जाएगा।';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium प्लान लोड नहीं हो सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get storePlutoniumRetry => 'फिर से कोशिश करें';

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
      'Visionary में पहले से ही स्थायी एक्सेस शामिल है, इसलिए बार-बार सदस्यता लेने की आवश्यकता नहीं है।';

  @override
  String get userSettingsNavPrivacyDashboard => 'निजता डैशबोर्ड';

  @override
  String get userSettingsNavAuthorizedApps => 'अधिकृत ऐप';

  @override
  String get userSettingsNavBlockedUsers => 'ब्लॉक किए गए यूज़र';

  @override
  String get userSettingsNavLinkedDevices => 'लिंक किए गए डिवाइस';

  @override
  String get userSettingsNavConnections => 'कनेक्शन';

  @override
  String get userSettingsNavLookAndFeel => 'रूप और अनुभव';

  @override
  String get userSettingsNavAccessibility => 'एक्सेसिबिलिटी';

  @override
  String get userSettingsNavChat => 'चैट';

  @override
  String get userSettingsNavAudioAndVideo => 'ऑडियो और वीडियो';

  @override
  String get userSettingsNavShortcuts => 'शॉर्टकट';

  @override
  String get audioAndVideoAudioSectionTitle => 'ऑडियो';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'अपने माइक्रोफ़ोन, स्पीकर और वॉयस प्रोसेसिंग को कॉन्फ़िगर करें।';

  @override
  String get audioAndVideoVideoSectionTitle => 'वीडियो';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'अपने कैमरे और स्क्रीन शेयरिंग की क्वालिटी सेट करें।';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'कॉल के दौरान का व्यवहार';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'कॉल के दौरान पुष्टि प्रॉम्प्ट को नियंत्रित करें।';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'इनपुट डिवाइस';

  @override
  String get audioAndVideoOutputDeviceLabel => 'आउटपुट डिवाइस';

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
  String get audioAndVideoDefaultDeviceLabel => 'डिफ़ॉल्ट';

  @override
  String get audioAndVideoUseSpeakerLabel => 'स्पीकर का उपयोग करें';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'जब बंद हो, तो ऑडियो ईयरपीस या कनेक्टेड हेडफ़ोन के माध्यम से चलेगा।';

  @override
  String get audioAndVideoInputVolumeLabel => 'इनपुट वॉल्यूम';

  @override
  String get audioAndVideoOutputVolumeLabel => 'आउटपुट वॉल्यूम';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'वॉइस प्रोसेसिंग';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'फ़ोकस्ड वॉइस';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'सुझाया गया। स्पष्ट आवाज़ के लिए आपके माइक ऑडियो को साफ़ करता है।';

  @override
  String get audioAndVideoDirectInputLabel => 'सीधा इनपुट';

  @override
  String get audioAndVideoDirectInputDescription =>
      'आपका ऑडियो बिना किसी बदलाव के भेजता है। अगर आप बाहरी ऑडियो सॉफ़्टवेयर का उपयोग कर रहे हैं तो यह सबसे अच्छा है।';

  @override
  String get audioAndVideoCustomProfileLabel => 'कस्टम';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'हर सेटिंग खुद एडजस्ट करें: शोर दबाना, इको कैंसलेशन और गेन।';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'शोर दबाना';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'कोई नहीं';

  @override
  String get audioAndVideoEchoCancellationLabel => 'इको कैंसलेशन';

  @override
  String get audioAndVideoAutomaticGainControlLabel => 'ऑटोमैटिक गेन कंट्रोल';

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
  String get audioAndVideoMicTestSectionTitle => 'माइक टेस्ट';

  @override
  String get audioAndVideoMicTestStartLabel => 'माइक्रोफ़ोन की जाँच शुरू करें';

  @override
  String get audioAndVideoMicTestStopLabel => 'माइक्रोफ़ोन की जाँच रोकें';

  @override
  String get audioAndVideoCameraLabel => 'कैमरा';

  @override
  String get audioAndVideoMirrorCameraLabel => 'कैमरा मिरर करें';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'कैमरा क्वालिटी';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'स्क्रीन शेयर क्वालिटी';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'फ़्रेम रेट';

  @override
  String get audioAndVideoFrameRate15Label => '15 एफपीएस';

  @override
  String get audioAndVideoFrameRate30Label => '30 एफपीएस';

  @override
  String get audioAndVideoFrameRate60Label => '60 एफपीएस';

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
      'कैमरा छिपाने पर न पूछें';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'अपनी स्क्रीन शेयर छिपाते समय न पूछें';

  @override
  String get userSettingsNavNotifications => 'सूचनाएँ';

  @override
  String get notificationsGeneralSectionTitle => 'सामान्य';

  @override
  String get notificationsEnableNotificationsLabel => 'नोटिफ़िकेशन चालू करें';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'जब आपको मैसेज मिलें, तब नोटिफ़िकेशन पाएँ। आपको अपनी डिवाइस सेटिंग्स में $productName के लिए नोटिफ़िकेशन की अनुमति देनी पड़ सकती है। हर चैनल/हर कम्युनिटी के कंट्रोल के लिए, किसी कम्युनिटी के मेन्यू से नोटिफ़िकेशन सेटिंग्स खोलें।';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'डेस्कटॉप नोटिफ़िकेशन चालू करें';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'OS के सूचना केंद्र का उपयोग करता है। चैनल या कम्युनिटी के हिसाब से कंट्रोल के लिए, किसी कम्युनिटी आइकन पर राइट-क्लिक करें और सूचना सेटिंग्स खोलें।';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'पुश नोटिफ़िकेशन निष्क्रिय टाइमआउट';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return 'जब आप अपने कंप्यूटर पर होते हैं, तब $productName आपके मोबाइल डिवाइस पर पुश नोटिफ़िकेशन भेजने से बचता है। चुनें कि पुश नोटिफ़िकेशन मिलने से पहले आपको डेस्कटॉप पर कितनी देर निष्क्रिय रहना चाहिए।';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute मिनट';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'मेंशन प्राथमिकता';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'रिप्लाई मेंशन प्राथमिकता';

  @override
  String get notificationsMentionNoPreferenceName => 'कोई प्राथमिकता नहीं';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName => '@मेंशन चाहिए';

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
  String get notificationsMentionPreferNoMentionName => '@मेंशन नहीं चाहिए';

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
  String get notificationsTtsSectionTitle => 'टेक्स्ट-टू-स्पीच सूचनाएं';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts स्पीच प्लेबैक चालू करें';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts को आपका मैसेज ज़ोर से पढ़ने दें। सेटिंग बंद करने पर ये कमांड सामान्य टेक्स्ट के रूप में दिखेंगे।';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'प्लेबैक स्पीड एडजस्ट करें ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'एक्सेसिबिलिटी';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '।';

  @override
  String get notificationsTtsAutoNarrationTitle => 'मैसेज अपने आप सुनाना';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'आने वाले कॉन्टेंट को स्पीच में बदलता है, भले ही वह /tts से आया हो या नहीं।';

  @override
  String get notificationsTtsModeAllChannelsName => 'हर चैनल';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'हर आने वाले मैसेज को बोलकर सुनाया जाए, चाहे कोई भी चैनल खुला हो।';

  @override
  String get notificationsTtsModeCurrentChannelName => 'केवल सक्रिय चैनल';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'सिर्फ़ उसी चैनल को सुनाता है जिसे आप देख रहे हैं। आप चैनल बदलते हैं तो सुनाना भी आपके साथ चलता है।';

  @override
  String get notificationsTtsModeNeverName => 'कभी भी अपने आप नहीं';

  @override
  String get notificationsTtsModeNeverDescription =>
      'जब तक कोई खुद /tts न चलाए, तब तक कुछ नहीं सुनाया जाता।';

  @override
  String get notificationsTtsModeAriaLabel => 'सभी मैसेज बोलकर सुनाएं';

  @override
  String get notificationsSoundsSectionTitle => 'साउंड';

  @override
  String get notificationsMasterVolumeLabel => 'मास्टर वॉल्यूम';

  @override
  String get notificationsMasterVolumeDescription =>
      'हर ध्वनि प्रभाव के लिए लेवल सेट करता है। अलग-अलग ध्वनि के ओवरराइड इसे अनदेखा करते हैं।';

  @override
  String get notificationsResetToDefaultVolume =>
      'डिफ़ॉल्ट वॉल्यूम पर रीसेट करें';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'सभी सूचनाओं की आवाज़ बंद करें';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'आपकी मौजूदा नोटिफ़िकेशन साउंड सेटिंग्स सेव रहेंगी।';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'ज़्यादा ध्वनि प्रभाव दिखाएं';

  @override
  String get notificationsShowFewerSoundEffects => 'कम ध्वनि प्रभाव दिखाएं';

  @override
  String get notificationsPreviewSound => 'साउंड का प्रीव्यू करें';

  @override
  String get notificationsPerSoundVolumeTitle => 'हर ध्वनि के लिए वॉल्यूम';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'अलग-अलग आवाज़ों के लिए कस्टम वॉल्यूम सेट करें। जिन आवाज़ों में ओवरराइड नहीं है, वे मास्टर वॉल्यूम के अनुसार होंगी।';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'सक्रिय कस्टम ध्वनि वॉल्यूम ओवरराइड: $overrideCount।';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'मास्टर का अनुसरण कर रहा है • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label को मास्टर वॉल्यूम पर रीसेट करें';
  }

  @override
  String get notificationsResetAllOverrides => 'सभी ओवरराइड रीसेट करें';

  @override
  String notificationsMuteSound(String label) {
    return '$label को म्यूट करें';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label को अनम्यूट करें';
  }

  @override
  String get notificationsSoundMessage => 'कम्युनिटी मैसेज की सूचनाएँ';

  @override
  String get notificationsSoundDirectMessage => 'डायरेक्ट मैसेज की सूचनाएँ';

  @override
  String get notificationsSoundSameChannelMessage =>
      'मौजूदा चैनल के मैसेज की सूचनाएँ';

  @override
  String get notificationsSoundMute => 'वॉइस म्यूट';

  @override
  String get notificationsSoundUnmute => 'वॉइस अनम्यूट';

  @override
  String get notificationsSoundDeaf => 'वॉइस डीफ़ेन';

  @override
  String get notificationsSoundUndeaf => 'वॉइस अनडीफ़ेन';

  @override
  String get notificationsSoundUserJoin => 'यूज़र चैनल में शामिल होता है';

  @override
  String get notificationsSoundUserLeave => 'यूज़र चैनल छोड़ता है';

  @override
  String get notificationsSoundUserMove => 'उपयोगकर्ता चैनल में चला गया';

  @override
  String get notificationsSoundViewerJoin => 'दर्शक स्ट्रीम में शामिल होता है';

  @override
  String get notificationsSoundViewerLeave => 'दर्शक स्ट्रीम छोड़ता है';

  @override
  String get notificationsSoundVoiceDisconnect => 'वॉइस डिसकनेक्ट हो गई';

  @override
  String get notificationsSoundIncomingRing => 'इनकमिंग कॉल';

  @override
  String get notificationsSoundCameraOn => 'कैमरा चालू';

  @override
  String get notificationsSoundCameraOff => 'कैमरा बंद';

  @override
  String get notificationsSoundScreenShareStart => 'स्क्रीन शेयर शुरू होना';

  @override
  String get notificationsSoundScreenShareStop => 'स्क्रीन शेयर बंद होना';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'पुश सूचना टाइमआउट अपडेट नहीं हो सका। पुनः प्रयास करें।';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Mention preference अपडेट नहीं हो सका। दोबारा कोशिश करें।';

  @override
  String get notificationsPermissionDeniedTitle => 'सूचनाएँ ब्लॉक की गईं';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'सूचनाएं चालू नहीं की जा सकीं। जारी रखने के लिए सूचना अनुमति दें।';

  @override
  String get notificationsPushDeliveryProviderLabel => 'पुश प्रोवाइडर';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'डिस्ट्रीब्यूटर';

  @override
  String get notificationsPushDeliveryDistributorNone => 'चुना नहीं गया';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'डिस्ट्रीब्यूटर चुनें';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'पुश डिस्ट्रीब्यूटर बदलें';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'गेटवे';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push रिले';

  @override
  String get notificationsPushDeliveryRelayInUse => 'इस्तेमाल में';

  @override
  String get notificationsPushDeliveryRelayOff => 'बंद';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'इस्तेमाल नहीं हो रहा';

  @override
  String get notificationsPushRelaySectionTitle => 'पुश सूचना रिले';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider पुश सूचनाएँ केवल अपनी सेवा के ज़रिए भेजता है, इसलिए इस डिवाइस की सूचनाएँ Fluxer रिले से होकर जाती हैं।';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Fluxer पुश रिले का उपयोग करें';

  @override
  String get notificationsPushRelayConsentDescription =>
      'इसे बंद करने पर इस डिवाइस का पुश पंजीकरण हट जाएगा और डिवाइस को पुश सूचनाएँ मिलना बंद हो जाएँगी।';

  @override
  String get pushRelayConsentTitle => 'पुश सूचना रिले';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider पुश सूचनाएँ केवल अपनी सेवा के ज़रिए भेजता है, इसलिए इस डिवाइस की सूचनाएँ Fluxer रिले से होकर जाती हैं।';
  }

  @override
  String get pushRelayConsentNoticePrefix =>
      'इस डिवाइस पर पुश सूचनाएँ चालू करने के लिए ';

  @override
  String get pushRelayConsentNoticeLink => 'पुश रिले गोपनीयता सूचना';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' स्वीकार करें। हर डिवाइस पर केवल एक बार स्वीकार करना होता है।';

  @override
  String get pushRelayConsentAgree => 'स्वीकार करें और जारी रखें';

  @override
  String get pushRelayConsentDecline => 'अभी नहीं';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'भाषा और समय';

  @override
  String get languageAndTimeLanguageSectionTitle => 'इंटरफ़ेस भाषा';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'ऐप में इस्तेमाल की जाने वाली भाषा चुनें';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'समय फ़ॉर्मैट';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'चुनें कि ऐप में समय कैसे दिखाया जाए';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'समय फ़ॉर्मैट चुनें';

  @override
  String get languageAndTimeTimeFormatAuto => 'ऑटो';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 घंटे';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 घंटे';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'ऐप की भाषा के अनुसार समय प्रारूप: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'सिस्टम का समय प्रारूप: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'समय फ़ॉर्मैट के लिए सिस्टम का लोकेल इस्तेमाल करें';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'समय प्रारूप अपडेट करने में विफल';

  @override
  String get userSettingsNavDefaultApps => 'डिफ़ॉल्ट ऐप्स';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'वेब ब्राउज़र';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'वह ब्राउज़र चुनें जो लिंक पर टैप करने पर खुलता है।';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'अगर किसी साइट के लिए कोई ऐप इंस्टॉल किया गया है, तो लिंक पहले उस ऐप में खुलेंगे।';

  @override
  String get defaultAppsWebBrowserInApp => 'इन-ऐप ब्राउज़र';

  @override
  String get defaultAppsWebBrowserExternal => 'बाहरी ब्राउज़र';

  @override
  String get userSettingsNavAppIcon => 'ऐप आइकॉन';

  @override
  String get appIconSectionTitle => 'ऐप आइकॉन';

  @override
  String get appIconSectionDescription =>
      'चुनें कि आपकी होम स्क्रीन पर कौन सा आइकॉन दिखाई देता है।';

  @override
  String get appIconSectionDescriptionAndroid =>
      'चुनें कि आपकी होम स्क्रीन पर कौन-सा आइकॉन दिखे। आइकॉन बदलने पर ऐप रीस्टार्ट हो जाता है।';

  @override
  String get appIconAndroidChangeTitle => 'ऐप आइकॉन बदलें?';

  @override
  String get appIconAndroidChangeDescription =>
      'नया होम स्क्रीन आइकॉन लागू करने के लिए Fluxer रीस्टार्ट होगा।';

  @override
  String get appIconAndroidChangeConfirm => 'आइकॉन बदलें';

  @override
  String get appIconOptionDefault => 'डिफ़ॉल्ट';

  @override
  String get appIconOptionStarfield => 'स्टारफ़ील्ड';

  @override
  String get appIconOptionSweden => 'स्वीडन';

  @override
  String get appIconOptionGreyscale => 'ग्रेस्केल';

  @override
  String get appIconOptionRainbow => 'इंद्रधनुष';

  @override
  String get appIconOptionWaves => 'लहरें';

  @override
  String get appIconOptionChromaticAberration => 'क्रोमैटिक एबरेशन';

  @override
  String get appIconOptionDefaultBrutalist => 'ब्रूटलिस्ट';

  @override
  String get appIconOptionGreyscaleBrutalist => 'ग्रेस्केल ब्रूटलिस्ट';

  @override
  String get appIconUnsupported => 'इस डिवाइस पर ऐप आइकन बदलना उपलब्ध नहीं है।';

  @override
  String get userSettingsNavAdvanced => 'एडवांस';

  @override
  String get advancedPerformanceReportingTitle => 'प्रदर्शन रिपोर्टिंग';

  @override
  String get advancedCrashReportingSectionDescription =>
      'क्रैश और परफ़ॉर्मेंस डेटा शेयर करके इस ऐप के बग ठीक करने में Fluxer की मदद करें। यह डिफ़ॉल्ट रूप से बंद है।';

  @override
  String get advancedPerformanceReportingLabel =>
      'क्रैश और परफॉरमेंस रिपोर्ट भेजें';

  @override
  String get advancedCrashReportingDescription =>
      'रिपोर्ट Fluxer के एरर ट्रैकर पर जाती हैं, तब भी जब आप किसी दूसरे इंस्टेंस में साइन इन हों। ये इस इंस्टॉल की एक रैंडम ID से जुड़ी होती हैं, और इनमें आपके अकाउंट की ID, इंस्टेंस के नाम या मैसेज की सामग्री शामिल नहीं होती।';

  @override
  String get observabilityReportingConsentTitle =>
      'क्रैश ठीक करने में मदद करें';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer अचानक बंद हो गया। क्रैश रिपोर्ट भेजने से हमें समस्या को जल्दी ढूँढने और ठीक करने में मदद मिलती है।';

  @override
  String get observabilityReportingConsentBody =>
      'रिपोर्ट में क्रैश लॉग, एरर, परफ़ॉर्मेंस डेटा, नेटवर्क अनुरोधों का समय, और समस्या तक ले जाने वाली स्क्रीन और टैप शामिल होते हैं, जो इस इंस्टॉल की एक रैंडम ID से जुड़े होते हैं। इनमें मैसेज की सामग्री कभी शामिल नहीं होती, और ये सिर्फ़ Fluxer के अपने एरर ट्रैकर पर जाती हैं। आप इसे कभी भी बंद कर सकते हैं।';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'बाद में चालू करने के लिए, सेटिंग्स → एडवांस → $reportingToggle खोलें।';
  }

  @override
  String get observabilityReportingConsentAgree => 'क्रैश रिपोर्ट भेजें';

  @override
  String get observabilityReportingConsentDecline => 'फिर से न पूछें';

  @override
  String get observabilityReportingConsentNotNow => 'अभी नहीं';

  @override
  String get advancedSettingsConfigure => 'कॉन्फ़िगर करें';

  @override
  String get advancedSettingsCategoryPrivacy => 'गोपनीयता';

  @override
  String get advancedSettingsCategoryAppearance => 'दिखावट';

  @override
  String get advancedSettingsCategoryAccessibility => 'एक्सेसिबिलिटी';

  @override
  String get advancedSettingsCategoryChat => 'चैट';

  @override
  String get advancedSettingsCategoryMedia => 'मीडिया';

  @override
  String get advancedSettingsCategoryVoice => 'वॉइस';

  @override
  String get advancedSettingsCategoryDeveloper => 'डेवलपर';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'टेक्स्ट चुनने की सुविधा चालू करें';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'ऐप में टेक्स्ट चुनने की अनुमति दें';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'वीडियो सीक थंबनेल चालू करें';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'वीडियो स्क्रब करते समय थंबनेल या लाइव फ़्रेम';

  @override
  String get advancedSettingHapticFeedbackLabel => 'हैप्टिक फ़ीडबैक';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'टैप और क्रियाओं के लिए कंपन प्रतिक्रिया। डिवाइसों में सिंक नहीं होगी।';

  @override
  String get advancedSettingShowNekoLabel => 'नेको दिखाएं';

  @override
  String get advancedSettingShowNekoDescription =>
      'आपके कर्सर का पीछा करने वाली नेको बिल्ली';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'अपनी चैट इनपुट पर नेको दिखाएं';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'स्प्लैश ज़ूम एनिमेशन';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'स्प्लैश स्क्रीन से बाहर निकलते समय लोगो को ज़ूम आउट करें';

  @override
  String get advancedSettingSplashQuotesLabel => 'स्प्लैश स्क्रीन कोट्स';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'स्प्लैश स्क्रीन पर एक रैंडम कोट दिखाएँ। डिवाइस के बीच सिंक नहीं होगा।';

  @override
  String get advancedSettingKeyboardHintsLabel => 'कीबोर्ड हिंट';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'टूलटिप में कीबोर्ड शॉर्टकट हिंट';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'वॉइस चैनल में शामिल होने का तरीका';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'कम्युनिटी वॉइस जॉइन के लिए पुष्टि या डबल-क्लिक';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'वॉइस चैनल से जुड़ने के लिए डबल-क्लिक ज़रूरी है';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'वॉइस चैनल में शामिल होने से पहले पुष्टि करें';

  @override
  String get advancedSettingAutoSendGifsLabel => 'चुनने पर GIF अपने आप भेजें';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'पुष्टि के बिना सीधे पिकर से GIF भेजें';

  @override
  String get advancedSettingMediaButtonsLabel => 'मीडिया बटन';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'मीडिया अटैचमेंट और एम्बेड पर दिखने वाले बटन और इंडिकेटर को कस्टमाइज़ करें';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'भेजने से पहले अटैचमेंट अपलोड करें';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'मैसेज इनपुट में जोड़े जाते ही अटैचमेंट अपलोड करना शुरू करें';

  @override
  String get advancedSettingStripTrackingLabel =>
      'यूआरएल से ट्रैकिंग पैरामीटर हटाएँ';

  @override
  String get advancedSettingStripTrackingDescription =>
      'आपके भेजे गए मैसेज में यूआरएल से ट्रैकिंग पैरामीटर अपने-आप हटाएँ';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'सभी बाहरी लिंक पर भरोसा करें';

  @override
  String get advancedSettingSearchEnginesLabel => 'सर्च इंजन';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'चयनित टेक्स्ट से उपयोग किए जाने वाले खोज इंजन को कॉन्फ़िगर करें';

  @override
  String get advancedSettingTranslatorsLabel => 'अनुवादक';

  @override
  String get advancedSettingTranslatorsDescription =>
      'चयनित टेक्स्ट से उपयोग किए जाने वाले अनुवादक प्रदाताओं को कॉन्फ़िगर करें';

  @override
  String get advancedSettingReverseImageSearchLabel => 'रिवर्स इमेज सर्च';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'रिवर्स इमेज सर्च प्रोवाइडर';

  @override
  String get advancedSettingMessageActionBarLabel => 'मैसेज एक्शन बार';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'मैसेज पर होवर करने पर दिखने वाले ऐक्शन बार को कस्टमाइज़ करें';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'चुनें कि मैसेज इनपुट में कोलन टाइप करने पर क्या दिखे';

  @override
  String get advancedSettingInputButtonsLabel => 'मैसेज इनपुट बटन';

  @override
  String get advancedSettingInputButtonsDescription =>
      'चुनें कि मैसेज इनपुट में कौन से बटन दिखें';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'मैसेज भेजने पर सबसे नीचे स्क्रॉल करें';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'मैसेज भेजने के बाद चैट कैसे आगे बढ़े, यह चुनें';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      '\"सभी को पढ़ा गया मार्क करें\" की पुष्टि छोड़ें';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'सभी अपठित इनबॉक्स चैनलों को बिना पुष्टि पूछे तुरंत पढ़ा गया मार्क करें';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'म्यूट किए गए चैनल डिफ़ॉल्ट रूप से छिपाएँ';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'म्यूट किए गए चैनल कम्युनिटी साइडबार से छिपाएं';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF इंडिकेटर दिखाएं';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'अटैचमेंट की समय-सीमा खत्म होने का इंडिकेटर दिखाएं';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'डिलीट बटन दिखाएं';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'डाउनलोड बटन दिखाएं';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'एम्बेड छिपाने का बटन दिखाएं';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'मैसेज ऐक्शन बार दिखाएं';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'सिर्फ़ और बटन दिखाएं';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'क्विक रिएक्शन दिखाएं';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'शिफ़्ट दबाकर बड़ा करना चालू करें';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में डिफ़ॉल्ट इमोजी दिखाएं';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में कस्टम इमोजी दिखाएं';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'एक्सप्रेशन ऑटो-कम्प्लीट में स्टिकर दिखाएं';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF बटन दिखाएं';

  @override
  String get advancedSettingShowStickersButtonLabel => 'स्टिकर बटन दिखाएं';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'इमोजी बटन दिखाएं';

  @override
  String get advancedSettingShowSendButtonLabel => 'भेजें बटन दिखाएं';

  @override
  String get advancedSettingNewDeviceAlertsLabel => 'नए डिवाइस अलर्ट दिखाएं';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'नया ऑडियो डिवाइस कनेक्ट होने पर पूछें';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'कनेक्शन वॉल्यूम नियंत्रण';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'वॉइस मेन्यू में प्रति-डिवाइस प्रतिभागी वॉल्यूम स्लाइडर दिखाएं';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'स्क्रीन शेयर प्रीव्यू का तरीका';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'प्रीव्यू, पॉपआउट और स्ट्रीम थंबनेल का व्यवहार';

  @override
  String get advancedSettingScreenShareCodecLabel => 'स्क्रीन शेयर कोडेक';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'स्क्रीन शेयर के लिए वीडियो कोडेक';

  @override
  String get advancedSettingScreenShareCodecAuto => 'स्वचालित (अनुशंसित)';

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
      'बैकग्राउंड में मेरा स्क्रीन शेयर प्रीव्यू रोकें';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'मेरे स्ट्रीम पूर्वावलोकन थंबनेल को छिपाएँ';

  @override
  String get advancedSettingDeveloperModeLabel => 'डेवलपर मोड चालू करें';

  @override
  String get advancedSettingDeveloperModeDescription => 'डेवलपर मोड चालू करें';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'डिफ़ॉल्ट सर्च इंजन';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'चुने गए टेक्स्ट को सर्च करते समय डिफ़ॉल्ट रूप से किस सर्च इंजन का उपयोग किया जाता है, उसे चुनें।';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'बिल्ट-इन सर्च इंजन';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'बिल्ट-इन सर्च इंजन को चालू या बंद करें। टेक्स्ट चुने जाने पर चालू किए गए इंजन मैसेज कॉन्टेक्स्ट मेन्यू में दिखते हैं।';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'कस्टम सर्च इंजन';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'अपना कस्टम यूआरएल पैटर्न के साथ अपने स्वयं के सर्च इंजन जोड़ें। सर्च टेक्स्ट के लिए प्लेसहोल्डर के रूप में \'$query\' का उपयोग करें।';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'सर्च इंजन जोड़ें';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'नीचे कम से कम एक सर्च इंजन चालू करें।';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'सर्च इंजन हटाएँ';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'डिफ़ॉल्ट अनुवादक';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'चुने गए टेक्स्ट का अनुवाद करने के लिए डिफ़ॉल्ट रूप से किस अनुवादक का उपयोग किया जाता है, उसे चुनें।';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'बिल्ट-इन ट्रांसलेटर';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'बिल्ट-इन ट्रांसलेटर चालू या बंद करें। टेक्स्ट चुने जाने पर चालू ट्रांसलेटर मैसेज कॉन्टेक्स्ट मेन्यू में दिखते हैं।';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'कस्टम अनुवादक';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'अपने कस्टम यूआरएल पैटर्न के साथ अपने स्वयं के अनुवादक जोड़ें। अनुवाद करने के लिए टेक्स्ट के प्लेसहोल्डर के रूप में \'$query\' का उपयोग करें।';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'अनुवादक जोड़ें';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'नीचे कम से कम एक अनुवादक चालू करें।';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'अनुवादक हटाएँ';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'डिफ़ॉल्ट रिवर्स इमेज सर्च';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'चुनें कि इमेज सर्च करने के लिए डिफ़ॉल्ट रूप से किस रिवर्स इमेज सर्च सेवा का उपयोग किया जाता है।';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'बिल्ट-इन रिवर्स इमेज सर्च';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'बिल्ट-इन रिवर्स इमेज सर्च प्रोवाइडर को चालू या बंद करें। चालू प्रोवाइडर इमेज के विकल्पों में दिखते हैं।';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'कस्टम रिवर्स इमेज सर्च';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'अपनी कस्टम यूआरएल पैटर्न के साथ रिवर्स इमेज सर्च प्रोवाइडर जोड़ें। इमेज यूआरएल के लिए प्लेसहोल्डर के रूप में \'$url\' का उपयोग करें।';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'रिवर्स इमेज सर्च जोड़ें';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engine से खोजें';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engine से अनुवाद करें';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'नीचे कम से कम एक रिवर्स इमेज सर्च प्रोवाइडर चालू करें।';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'रिवर्स इमेज सर्च हटाएँ';

  @override
  String get advancedSettingAddSearchEngineTitle => 'सर्च इंजन जोड़ें';

  @override
  String get advancedSettingEditSearchEngineTitle => 'सर्च इंजन एडिट करें';

  @override
  String get advancedSettingAddTranslatorTitle => 'अनुवाद प्रदाता जोड़ें';

  @override
  String get advancedSettingEditTranslatorTitle => 'अनुवाद प्रदाता एडिट करें';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'रिवर्स इमेज सर्च इंजन जोड़ें';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'रिवर्स इमेज सर्च इंजन एडिट करें';

  @override
  String get advancedSettingSearchProviderNameLabel => 'नाम';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'यूआरएल पैटर्न';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'मेरा सर्च इंजन';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'मेरा अनुवादक';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'मेरा रिवर्स इमेज सर्च';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '\'$query\' का उपयोग करें जहाँ खोज टेक्स्ट डाला जाना चाहिए।';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '\'$query\' का उपयोग करें जहाँ अनुवादित टेक्स्ट डाला जाना चाहिए।';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return '\'$url\' का उपयोग करें जहाँ इमेज का URL डाला जाना चाहिए।';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'नाम ज़रूरी है।';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'यूआरएल पैटर्न ज़रूरी है।';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL पैटर्न में \'$query\' होना चाहिए।';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL पैटर्न में \'$url\' होना चाहिए।';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'यूआरएल पैटर्न एक मान्य यूआरएल होना चाहिए।';

  @override
  String get advancedSettingAddSearchProviderAction => 'जोड़ें';

  @override
  String get advancedSettingEditSearchProviderAction => 'एडिट करें';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'हटाएँ';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'क्या आप वाकई $engineName को हटाना चाहते हैं?';
  }

  @override
  String get userSettingsNavApplications => 'ऐप्लिकेशन';

  @override
  String get userSettingsNavAppLogs => 'ऐप लॉग';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fluxer ऐप की गोपनीयता नीति';

  @override
  String get userSettingsTitle => 'सेटिंग्स';

  @override
  String get userSettingsCopyAppInfo => 'ऐप की जानकारी कॉपी करें';

  @override
  String get userSettingsNavDeveloperTools => 'डेवलपर टूल';

  @override
  String get userSettingsNavLimitsConfig => 'सीमाएँ कॉन्फ़िगर करें';

  @override
  String get userSettingsNavFeatureFlags => 'फ़ीचर फ़्लैग';

  @override
  String get userSettingsNavHelp => 'सहायता और सपोर्ट';

  @override
  String get userSettingsNavWhatsNew => 'नया क्या है';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer लैब्स से जुड़ें';

  @override
  String get userSettingsGiveFeedback => 'फ़ीडबैक दें';

  @override
  String get userSettingsNavAppLicenses => 'ऐप लाइसेंस';

  @override
  String get userSettingsAppLicensesDescription =>
      'इस ऐप द्वारा उपयोग किया जाने वाला ओपन-सोर्स सॉफ़्टवेयर। यह ऐप फ़्लटर के साथ बनाया गया है।';

  @override
  String get userSettingsAppLicensesLoadError => 'ऐप लाइसेंस लोड नहीं हो सके।';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइसेंस',
      one: '1 लाइसेंस',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'लॉग आउट करें';

  @override
  String get userSettingsLogOutConfirmTitle => 'साइन आउट करें?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'आप कभी भी वापस साइन इन कर सकते हैं।';

  @override
  String get quickSwitcherTabSearch => 'खोजें';

  @override
  String get quickSwitcherTabFriends => 'दोस्त';

  @override
  String get quickSwitcherSearchPlaceholder => 'चैनल, लोग या कम्युनिटी खोजें';

  @override
  String get quickSwitcherSearchFriends => 'दोस्त खोजें';

  @override
  String get quickSwitcherNoMatchesFound => 'कोई मिलान नहीं मिला';

  @override
  String get quickSwitcherEmptyHint =>
      'कोई दूसरा नाम आज़माएँ या नतीजों को फ़िल्टर करने के लिए @ / # / ! / * प्रीफ़िक्स का इस्तेमाल करें।';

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
  String get quickSwitcherSectionPeople => 'लोग';

  @override
  String get quickSwitcherSectionTextChannels => 'टेक्स्ट चैनल';

  @override
  String get quickSwitcherSectionVoiceChannels => 'वॉइस चैनल';

  @override
  String get quickSwitcherSectionCommunities => 'कम्युनिटी';

  @override
  String get quickSwitcherHomeLabel => 'होम';

  @override
  String get quickSwitcherDirectMessagesLabel => 'डायरेक्ट मैसेज';

  @override
  String get quickSwitcherUserSettingsLabel => 'यूज़र सेटिंग्स';

  @override
  String get quickSwitcherNotificationsLabel => 'सूचनाएँ';

  @override
  String get quickSwitcherBookmarksLabel => 'बुकमार्क';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'बुकमार्क हटाएँ';

  @override
  String get savedMessagesAddedToast => 'बुकमार्क में जोड़ा गया';

  @override
  String get savedMessagesRemovedToast => 'बुकमार्क से हटाया गया';

  @override
  String get quickSwitcherMentionsLabel => 'मेंशन';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'अभी कोई दोस्त नहीं';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'शुरू करने के लिए किसी दोस्त को जोड़ें।';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'इस खोज से कोई दोस्त मेल नहीं खाता';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'कोई दूसरा नाम आज़माएँ।';

  @override
  String get uiClose => 'बंद करें';

  @override
  String get chatJumpToBottom => 'नीचे पर जाएँ';

  @override
  String get chatUnreadDividerNew => 'नया';

  @override
  String get uiConfirm => 'पुष्टि करें';

  @override
  String get uiUnderstood => 'समझ आ गया';

  @override
  String get uiLoading => 'लोड हो रहा है';

  @override
  String get uiSearch => 'खोजें';

  @override
  String get uiStartCall => 'कॉल शुरू करें';

  @override
  String get uiStartVideoCall => 'वीडियो कॉल शुरू करें';

  @override
  String get uiPlay => 'चलाएँ';

  @override
  String get uiPause => 'रोकें';

  @override
  String get uiDownload => 'डाउनलोड करें';

  @override
  String get uiMoreActions => 'ज़्यादा ऐक्शन';

  @override
  String get uiUnsavedChanges => 'सेव नहीं किए गए बदलाव';

  @override
  String get uiReset => 'रीसेट करें';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'कलर पिकर खोलें';

  @override
  String get uiSelectPlaceholder => 'चुनें';

  @override
  String get uiSearchPlaceholder => 'खोजें';

  @override
  String get uiNoOptionsFound => 'कोई विकल्प नहीं मिला';

  @override
  String get uiDismissNotification => 'सूचना बंद करें';

  @override
  String get uiColorPickerTitle => 'कलर पिकर';

  @override
  String get mentionConfirmTitle => 'सभी को मेंशन करें?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'यह $count सदस्यों को सूचित करेगा। जारी रखें?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'यह $count ऑनलाइन सदस्यों को सूचित करेगा। जारी रखें?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'यह $count सदस्यों को $roleName भूमिका के साथ सूचित करेगा। जारी रखें?';
  }

  @override
  String get mentionConfirmButton => 'मेंशन करें';

  @override
  String get composerEmojiUnavailable =>
      'आप यहाँ वह इमोजी इस्तेमाल नहीं कर सकते।';

  @override
  String get instanceUrlLabel => 'इंस्टेंस यूआरएल';

  @override
  String get instanceUrlPlaceholder =>
      'इंस्टेंस यूआरएल दर्ज करें (जैसे fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'आधिकारिक इंस्टेंस के लिए fluxer.com का उपयोग करें, या स्वयं-होस्ट किए गए इंस्टेंस का सटीक URL उपयोग करें।';

  @override
  String get resetToDefaultInstance => 'Fluxer पर रीसेट करें';

  @override
  String get instanceConnect => 'कनेक्ट करें';

  @override
  String get instanceConnecting => 'कनेक्ट हो रहा है…';

  @override
  String get instanceConnectFailed => 'इंस्टेंस से कनेक्ट करने में विफल';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain से कनेक्ट नहीं हो सका। फिर से प्रयास करें।';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'इस इंस्टेंस का कॉन्फ़िगरेशन पढ़ा नहीं जा सका। पता जाँचें और फिर से कोशिश करें।';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'यह इंस्टेंस इस ऐप के लिए पुराना है। $domain चलाने वाले से Fluxer अपडेट करने को कहें।';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain पर Fluxer का ऐसा वर्शन चलता है जो इस ऐप से नया है। ऐप अपडेट करें और फिर से कोशिश करें।';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain सुरक्षित कनेक्शन (https) का इस्तेमाल नहीं करता। Fluxer, http पर सिर्फ़ आपके लोकल नेटवर्क के इंस्टेंस से कनेक्ट होता है।';
  }

  @override
  String get instanceCompatibilityTitle =>
      'इस इंस्टेंस का इस्तेमाल नहीं हो सकता';

  @override
  String get instanceCompatibilityRetry => 'फिर से कोशिश करें';

  @override
  String get instanceCompatibilityUpdateApp => 'ऐप अपडेट करें';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'अपडेट के लिए स्टेटस पेज देखें।';

  @override
  String get instanceCompatibilityStatusPageLink => 'स्टेटस पेज';

  @override
  String get recentInstances => 'हाल के इंस्टेंस';

  @override
  String removeRecentInstance(String domain) {
    return '$domain को हाल की इंस्टेंस से हटाएँ';
  }

  @override
  String get instanceSheetTitle => 'इंस्टेंस से कनेक्ट करें';

  @override
  String get changeInstance => 'बदलें';

  @override
  String get instanceConnectionRequired =>
      'साइन इन करने के लिए इंस्टेंस से कनेक्ट करें';

  @override
  String get guildNavbarDirectMessages => 'डायरेक्ट मैसेज';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'कम्युनिटी एक्सप्लोर करें';

  @override
  String get discoveryExplore => 'एक्सप्लोर';

  @override
  String get discoveryExplorePublicCommunities =>
      'सार्वजनिक समुदायों को एक्सप्लोर करें';

  @override
  String get discoveryListingSubheading =>
      'क्या आप अपना समुदाय यहाँ सूचीबद्ध करना चाहते हैं? यदि आप अपनी कम्युनिटी की सेटिंग्स > एक्सप्लोर में दी गई आवश्यकताओं को पूरा करते हैं तो आवेदन करें।';

  @override
  String get discoverySearchCommunities => 'कम्युनिटी खोजें';

  @override
  String get discoveryFilterByLanguage => 'भाषा के अनुसार फ़िल्टर करें';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'सभी भाषाएँ';

  @override
  String get discoveryAllCategories => 'सभी';

  @override
  String get discoveryCategoryGaming => 'गेमिंग';

  @override
  String get discoveryCategoryMusic => 'संगीत';

  @override
  String get discoveryCategoryEntertainment => 'मनोरंजन';

  @override
  String get discoveryCategoryEducation => 'शिक्षा';

  @override
  String get discoveryCategoryScienceAndTechnology => 'विज्ञान और तकनीक';

  @override
  String get discoveryCategoryContentCreator => 'कंटेंट क्रिएटर';

  @override
  String get discoveryCategoryAnimeAndManga => 'एनीमे और मांगा';

  @override
  String get discoveryCategoryMoviesAndTv => 'फ़िल्में और टीवी';

  @override
  String get discoveryCategoryOther => 'अन्य';

  @override
  String get discoveryNoCommunitiesMatch => 'कोई कम्युनिटी मेल नहीं खाती।';

  @override
  String get discoveryJoinCommunity => 'कम्युनिटी में शामिल हों';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'जुड़ गए';

  @override
  String discoveryOnlineCount(String count) {
    return '$count ऑनलाइन';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सदस्य',
      one: '1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'कोई विवरण नहीं।';

  @override
  String get discoveryCommunities => 'कम्युनिटी';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'इस कम्युनिटी में शामिल नहीं हो सके';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'कुछ गड़बड़ हो गई। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get discoveryJoinErrorFullTitle => 'यह कम्युनिटी भरी हुई है';

  @override
  String get discoveryJoinErrorFullMessage =>
      'इस कम्युनिटी में सदस्यों की संख्या पूरी हो चुकी है, इसलिए आप अभी इसमें शामिल नहीं हो सकते हैं।';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'आप कम्युनिटी की अधिकतम सीमा तक पहुँच गए हैं';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'आप अधिकतम कम्युनिटी की सीमा तक पहुँच गए हैं। किसी एक को छोड़ें और फिर से कोशिश करें।';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'आप इस कम्युनिटी से नहीं जुड़ सकते';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'आपको इस कम्युनिटी से बैन कर दिया गया है।';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'यह कम्युनिटी अब उपलब्ध नहीं है';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'हो सकता है कि यह एक्सप्लोर से हट गई हो या इसने नए लोगों का शामिल होना बंद कर दिया हो। पेज रीफ़्रेश करें और यह आपको दोबारा नहीं दिखेगी।';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'आप बहुत तेज़ जा रहे हैं';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'कृपया कुछ देर प्रतीक्षा करें और फिर से कोशिश करें।';

  @override
  String get guildNavbarAddCommunity => 'कम्युनिटी जोड़ें';

  @override
  String get guildNavbarHelp => 'सहायता';

  @override
  String get scrollIndicatorNew => 'नया';

  @override
  String get scrollIndicatorNewMessages => 'नए मैसेज';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName को छोटा करें';
  }

  @override
  String get guildNavbarGuildSelected => 'चुना गया';

  @override
  String get guildNavbarGuildUnread => 'अपठित';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उल्लेख',
      one: '1 उल्लेख',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'म्यूट किया गया';

  @override
  String get authShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get authHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get authCheckStillWorking => 'अभी भी काम कर रहा है…';

  @override
  String get authVerificationFailed =>
      'सत्यापन पूरा नहीं हो सका। फिर से कोशिश करें।';

  @override
  String get chatLoadingMessages => 'संदेश लोड हो रहे हैं';

  @override
  String get friendsMessageFriend => 'मैसेज करें';

  @override
  String get friendsFriendActions => 'मित्र क्रियाएँ';

  @override
  String get friendsAcceptRequest => 'फ्रेंड रिक्वेस्ट स्वीकार करें';

  @override
  String get friendsDeclineRequest => 'दोस्ती का अनुरोध अस्वीकार करें';

  @override
  String get friendsCancelRequest => 'फ्रेंड रिक्वेस्ट रद्द करें';

  @override
  String get friendsOpenInbox => 'इनबॉक्स';

  @override
  String get friendsPageTitle => 'मेरे दोस्त';

  @override
  String get friendsActiveNowTitle => 'अभी सक्रिय';

  @override
  String get friendsActiveNowEmptyTitle => 'अभी सन्नाटा है...';

  @override
  String get friendsActiveNowEmptyBody =>
      'जब दोस्त वॉइस चैनल में सक्रिय होंगे, तो उनकी गतिविधि यहां दिखेगी।';

  @override
  String get friendsTabOnline => 'ऑनलाइन';

  @override
  String get friendsTabAll => 'सभी';

  @override
  String get friendsTabPending => 'लंबित';

  @override
  String get friendsTabBlocked => 'ब्लॉक किए गए';

  @override
  String get friendsSearchOnline => 'ऑनलाइन दोस्तों को खोजें';

  @override
  String get friendsSearchAll => 'दोस्त खोजें';

  @override
  String get friendsSearchPending => 'लंबित रिक्वेस्ट खोजें';

  @override
  String get friendsSearchBlocked => 'ब्लॉक किए गए यूज़र खोजें';

  @override
  String get friendsEmptySearchTitle => 'इस खोज से कोई दोस्त मेल नहीं खाता';

  @override
  String get friendsEmptySearchBody =>
      'कोई दूसरा नाम आज़माएँ या अपनी स्पेलिंग जाँचें।';

  @override
  String get friendsEmptyOnlineTitle => 'कोई दोस्त ऑनलाइन नहीं';

  @override
  String get friendsEmptyOnlineBody => 'जब वे ऑनलाइन आएंगे, तो यहीं दिखेंगे।';

  @override
  String get friendsEmptyAllTitle => 'अभी कोई दोस्त नहीं';

  @override
  String get friendsEmptyAllBody =>
      'जहाँ हम जा रहे हैं, वहाँ हमें और दोस्त चाहिए।';

  @override
  String get friendsEmptyPendingTitle => 'कोई लंबित रिक्वेस्ट नहीं';

  @override
  String get friendsEmptyPendingBody => 'लंबित फ्रेंड रिक्वेस्ट यहां दिखेंगी।';

  @override
  String get friendsEmptyBlockedBody => 'आपने किसी को ब्लॉक नहीं किया है।';

  @override
  String get friendsOutgoingStatus => 'भेजी गई फ्रेंड रिक्वेस्ट';

  @override
  String get friendsBlockedStatus => 'ब्लॉक किया गया';

  @override
  String get profileRemoveFriend => 'दोस्त हटाएँ';

  @override
  String get profileUnblockUser => 'यूज़र को अनब्लॉक करें';

  @override
  String get profileAcceptFriendRequest => 'फ्रेंड रिक्वेस्ट स्वीकार करें';

  @override
  String get profileCancelFriendRequest => 'फ्रेंड रिक्वेस्ट रद्द करें';

  @override
  String get profileSendFriendRequest => 'दोस्त जोड़ें';

  @override
  String get accountOverflowMenu => 'खाता विकल्प';

  @override
  String get navHome => 'होम';

  @override
  String get navNotifications => 'सूचनाएँ';

  @override
  String get navYou => 'आप';

  @override
  String get guildFolderSettingsTitle => 'फ़ोल्डर सेटिंग्स';

  @override
  String get guildFolderNameLabel => 'फ़ोल्डर का नाम';

  @override
  String get guildFolderColorLabel => 'फ़ोल्डर का रंग';

  @override
  String get guildFolderShowIconWhenCollapsed => 'छोटा करने पर आइकॉन दिखाएं';

  @override
  String get guildFolderIconLabel => 'फ़ोल्डर आइकॉन';

  @override
  String get guildFolderDelete => 'फ़ोल्डर मिटाएँ';

  @override
  String get guildFolderIconFolder => 'फ़ोल्डर';

  @override
  String get guildFolderIconStar => 'तारा';

  @override
  String get guildFolderIconHeart => 'दिल';

  @override
  String get guildFolderIconBookmark => 'बुकमार्क';

  @override
  String get guildFolderIconGameController => 'गेम कंट्रोलर';

  @override
  String get guildFolderIconShield => 'शील्ड';

  @override
  String get guildFolderIconMusicNote => 'म्यूज़िक नोट';

  @override
  String get guildFolderMarkAsRead => 'फ़ोल्डर को पढ़ा गया मार्क करें';

  @override
  String get guildBulkMuteCommunities => 'कम्युनिटी को म्यूट करें';

  @override
  String get guildBulkUnmuteCommunities => 'कम्युनिटी को अनम्यूट करें';

  @override
  String get guildBulkCommunityNotificationSettings => 'कम्युनिटी सूचना सेटिंग';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'कम्युनिटी प्राइवेसी सेटिंग्स';

  @override
  String get guildBulkAllowEveryoneAndHere =>
      '@everyone और @here की अनुमति दें';

  @override
  String get guildBulkAllowRoleMentions => 'रोल के मेंशन की अनुमति दें';

  @override
  String get guildBulkEnableMobilePush => 'मोबाइल पुश नोटिफ़िकेशन चालू करें';

  @override
  String get guildBulkDisableMobilePush => 'मोबाइल पुश नोटिफ़िकेशन बंद करें';

  @override
  String get guildBulkAllowDirectMessages => 'डायरेक्ट मैसेज की अनुमति दें';

  @override
  String get guildBulkBlockDirectMessages => 'डायरेक्ट मैसेज ब्लॉक करें';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'बॉट से डायरेक्ट मैसेज की अनुमति दें';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'बॉट के डायरेक्ट मैसेज ब्लॉक करें';

  @override
  String get guildNavbarGroupDm => 'ग्रुप DM';

  @override
  String get guildNavbarCreateChannel => 'चैनल बनाएँ';

  @override
  String get guildNavbarChannelType => 'चैनल का प्रकार';

  @override
  String get guildNavbarTextChannel => 'टेक्स्ट चैनल';

  @override
  String get guildNavbarTextChannelDescription =>
      'संदेश, चित्र, GIF और इमोजी भेजें';

  @override
  String get guildNavbarVoiceChannel => 'वॉइस चैनल';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'आवाज़, वीडियो और स्क्रीन शेयर के साथ एक साथ समय बिताएं';

  @override
  String get guildNavbarLinkChannel => 'चैनल लिंक करें';

  @override
  String get guildNavbarLinkChannelDescription =>
      'किसी बाहरी वेबसाइट या संसाधन तक त्वरित पहुँच';

  @override
  String get guildNavbarNameLabel => 'नाम';

  @override
  String get guildNavbarNewChannelHint => 'नया-चैनल';

  @override
  String get guildNavbarUrlLabel => 'यूआरएल';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'चैनल का प्रकार चुनें';

  @override
  String get guildNavbarPrivateChannel => 'निजी चैनल';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'केवल चुने गए सदस्य और रोल ही इस चैनल को देख पाएंगे।';

  @override
  String get guildNavbarAddMembersOrRoles => 'सदस्य या रोल जोड़ें';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'सदस्य या रोल खोजें';

  @override
  String get guildNavbarCreateCategory => 'श्रेणी बनाएँ';

  @override
  String get guildNavbarNewCategoryHint => 'नई श्रेणी';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityName में दोस्तों को आमंत्रित करें';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'प्राप्तकर्ता #$channelName में ले जाए जाएंगे';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'दोस्त खोजें';

  @override
  String get guildNavbarNoFriendsYet => 'अभी कोई दोस्त नहीं';

  @override
  String get guildNavbarNoResults => 'कोई परिणाम नहीं';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'या, किसी दोस्त को इनवाइट लिंक भेजें:';

  @override
  String get guildNavbarInviteLink => 'इनवाइट लिंक';

  @override
  String get guildNavbarCopy => 'कॉपी करें';

  @override
  String get guildNavbarCopied => 'कॉपी किया गया!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'आपकी आमंत्रण लिंक 7 दिनों में समाप्त हो जाएगी।';

  @override
  String get guildNavbarInviteNeverExpires =>
      'यह इनवाइट लिंक कभी समाप्त नहीं होगा।';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'आपका आमंत्रण लिंक $duration में समाप्त हो जाएगा।';
  }

  @override
  String get guildNavbarEditInviteLink => 'इनवाइट लिंक एडिट करें';

  @override
  String get guildNavbarInviteLinkSettings => 'इनवाइट लिंक सेटिंग्स';

  @override
  String get guildNavbarExpireAfter => 'इसके बाद समाप्त होगा';

  @override
  String get guildNavbarMaxUses => 'उपयोग की अधिकतम संख्या';

  @override
  String get guildNavbarGrantTemporaryMembership => 'अस्थायी सदस्यता दें';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'सदस्य ऑफ़लाइन होने पर हटा दिए जाएंगे, जब तक कि कोई भूमिका न सौंपी जाए';

  @override
  String get guildNavbarCreateNewLink => 'नया लिंक बनाएँ';

  @override
  String get guildNavbarSent => 'भेजा गया';

  @override
  String get guildNavbarInvite => 'आमंत्रित करें';

  @override
  String get guildNavbarLeaveCommunityTitle => 'कम्युनिटी छोड़ें';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'क्या आप निश्चित हैं कि आप इस समुदाय को छोड़ना चाहते हैं? आप कोई भी संदेश नहीं देख पाएंगे।';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'कम्युनिटी छोड़ें';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'इस कम्युनिटी में अपने मैसेज मिटाएँ?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'आपके द्वारा यहाँ भेजे गए सभी संदेश, हर चैनल में, स्थायी रूप से हटा दिए जाएंगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'मेरे मैसेज मिटाएँ';

  @override
  String get guildNavbarDeletedYourMessages => 'आपके संदेश हटा दिए गए';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'आपके मैसेज मिटाए नहीं जा सके';

  @override
  String get guildNavbarRemoveOverride => 'ओवरराइड हटाएँ';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDate तक म्यूट किया गया';
  }

  @override
  String get channelMutedHint => 'म्यूट किया गया';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'केवल $productName के कर्मचारियों के लिए सुलभ';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'इस कम्युनिटी में इनवाइट अभी रोके गए हैं';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'संदिग्ध रेड के बाद इनवाइट रोक दिए गए हैं';

  @override
  String get guildNavbarDurationNever => 'कभी नहीं';

  @override
  String get guildNavbarDuration30Minutes => '30 मिनट';

  @override
  String get guildNavbarDuration1Hour => '1 घंटा';

  @override
  String get guildNavbarDuration6Hours => '6 घंटे';

  @override
  String get guildNavbarDuration12Hours => '12 घंटे';

  @override
  String get guildNavbarDuration1Day => '1 दिन';

  @override
  String get guildNavbarDuration7Days => '7 दिन';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count सेकंड';
  }

  @override
  String get guildNavbarNever => 'कभी नहीं';

  @override
  String get guildNavbarNoLimit => 'कोई सीमा नहीं';

  @override
  String get guildNavbarOneUse => '1 उपयोग';

  @override
  String guildNavbarUses(int count) {
    return '$count बार';
  }

  @override
  String get guildMenuMarkAsRead => 'पढ़ा गया मार्क करें';

  @override
  String get guildMenuInviteMembers => 'सदस्यों को आमंत्रित करें';

  @override
  String get guildMenuCommunitySettings => 'कम्युनिटी सेटिंग्स';

  @override
  String get guildMenuEditCommunityProfile => 'कम्युनिटी प्रोफ़ाइल एडिट करें';

  @override
  String get guildMenuUnmuteCommunity => 'कम्युनिटी को अनम्यूट करें';

  @override
  String get guildMenuMuteCommunity => 'कम्युनिटी म्यूट करें';

  @override
  String get guildMenuHideMutedChannels => 'म्यूट किए गए चैनल छिपाएं';

  @override
  String get guildMenuDebugCommunity => 'कम्युनिटी डीबग करें';

  @override
  String get guildMenuCopyCommunityId => 'कम्युनिटी आईडी कॉपी करें';

  @override
  String get guildMenuReportCommunity => 'कम्युनिटी की रिपोर्ट करें';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTime तक';
  }

  @override
  String get guildMenuSettingsGeneral => 'सामान्य';

  @override
  String get guildMenuSettingsRoles => 'भूमिकाएँ और अनुमतियाँ';

  @override
  String get guildMenuSettingsEmoji => 'इमोजी';

  @override
  String get guildMenuSettingsStickers => 'स्टिकर';

  @override
  String get guildMenuSettingsSafetyModeration => 'सुरक्षा और मॉडरेशन';

  @override
  String get guildMenuSettingsActivityLog => 'गतिविधि लॉग';

  @override
  String get guildMenuSettingsWebhooks => 'वेबहुक';

  @override
  String get guildMenuSettingsDiscovery => 'एक्सप्लोर';

  @override
  String get guildMenuSettingsMembers => 'सदस्य';

  @override
  String get guildMenuSettingsInviteLinks => 'इनवाइट';

  @override
  String get guildMenuSettingsBans => 'बैन';

  @override
  String get guildMenuSettingsChannels => 'चैनल';

  @override
  String get guildSettingsNoPermission =>
      'आपके पास इस सेटिंग टैब को देखने की अनुमति नहीं है।';

  @override
  String get guildSettingsOverviewIconTitle => 'आइकॉन';

  @override
  String get guildSettingsOverviewBannerTitle => 'बैनर';

  @override
  String get guildSettingsOverviewNameTitle => 'नाम';

  @override
  String get guildSettingsOverviewNameHint => 'मेरी शानदार कम्युनिटी';

  @override
  String get guildSettingsCreateRole => 'रोल बनाएँ';

  @override
  String get guildSettingsRolesListTitle => 'रोल';

  @override
  String get guildSettingsRolesNewRole => 'नया रोल';

  @override
  String get guildSettingsRolesDeleteRole => 'रोल मिटाएँ';

  @override
  String get guildSettingsRolesBackToRoles => 'रोल पर वापस जाएँ';

  @override
  String get guildSettingsBackToSettings => 'सेटिंग्स पर वापस जाएँ';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" संपादित करें';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'रोल सेटिंग्स और अनुमतियाँ कॉन्फ़िगर करें';

  @override
  String get guildSettingsRolesDisplaySection => 'दिखाएँ';

  @override
  String get guildSettingsRolesRoleName => 'रोल का नाम';

  @override
  String get guildSettingsRolesRoleColor => 'रोल का रंग';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'कोई रंग टाइप करें (hex, rgb(), hsl(), या नाम) या पिकर का उपयोग करें।';

  @override
  String get guildSettingsRolesShowSeparately => 'यह रोल अलग से दिखाएं';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'सदस्य सूची में इस रोल वाले सदस्यों को उनके अपने सेक्शन में दिखाता है।';

  @override
  String get guildSettingsRolesAllowMentions =>
      'इस रोल के लिए मेंशन की अनुमति दें';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return '$permission अनुमति वाले सदस्य इस सेटिंग की परवाह किए बिना हमेशा भूमिकाओं का उल्लेख कर सकते हैं।';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'रोल आइकॉन';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'इमेज अपलोड करें या इमोजी चुनें। हर सदस्य के नाम के पास उसके सबसे ऊँचे ऐसे रोल का आइकॉन दिखता है जिसमें आइकॉन हो।';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. कम से कम $minimumSize, अधिकतम $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'रोल आइकॉन अपलोड करें';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'मौजूदा रोल आइकॉन, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'मौजूदा रोल आइकॉन, अपलोड की गई इमेज';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'इमोजी चुनें';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'इमेज अपलोड करें';

  @override
  String get guildSettingsRolesRoleIconRemove => 'आइकॉन हटाएँ';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'एनिमेटेड आइकॉन समर्थित नहीं हैं। स्थिर इमेज इस्तेमाल करें।';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'यह फ़ाइल टाइप समर्थित नहीं है। समर्थित टाइप हैं: $formats।';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'यह इमेज लोड नहीं हो सकी। कोई दूसरी आज़माएँ।';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'मैसेज ऐसे दिखते हैं';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'रोल आइकॉन, $roleName';
  }

  @override
  String get roleIconCropTitle => 'रोल आइकॉन क्रॉप करें';

  @override
  String get roleIconCropSave => 'आइकॉन सेव करें';

  @override
  String get roleIconCropSkip => 'क्रॉप करना छोड़ें';

  @override
  String get roleIconCropFailed =>
      'आइकॉन क्रॉप नहीं हो पाया। फिर से कोशिश करें।';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'रोल आइकॉन की जगह बदलने के लिए खींचें और ज़ूम करने के लिए स्क्रॉल व्हील या पिंच का इस्तेमाल करें। सुझाया गया न्यूनतम साइज़ $minimumWidth×$minimumHeight पिक्सल है।';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'सभी अनुमतियाँ तुरंत हटाने के लिए इस बटन का उपयोग करें।';

  @override
  String get guildSettingsRolesClearPermissions => 'अनुमतियाँ साफ़ करें';

  @override
  String get guildSettingsRolesPermissionsSection => 'अनुमतियाँ';

  @override
  String get guildSettingsRolesSearchPermissions => 'अनुमतियाँ खोजें';

  @override
  String get guildSettingsRolesDenseLayout => 'सघन लेआउट';

  @override
  String get guildSettingsRolesComfyLayout => 'आरामदायक लेआउट';

  @override
  String get guildSettingsRolesSingleColumn => 'एक कॉलम';

  @override
  String get guildSettingsRolesTwoColumns => 'दो कॉलम';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'कोई अनुमति नहीं मिली';

  @override
  String get guildSettingsRolesHoistOrder => 'होइस्ट क्रम';

  @override
  String get guildSettingsRolesResetHoistOrder => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'सदस्य सूची में रोल के दिखने का क्रम बदलने के लिए उन्हें खींचें।';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'कोई होइस्टेड रोल नहीं। किसी रोल को यहाँ देखने के लिए उस पर \"यह रोल अलग से दिखाएं\" चालू करें।';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'आपको इन अनुमतियों को संपादित करने के लिए \"$permission\" अनुमति की आवश्यकता है';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'आप अपने सबसे ऊँचे रोल के बराबर या उससे ऊपर के रोल को एडिट नहीं कर सकते';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'आप ऐसी अनुमति नहीं दे सकते जो आपके पास नहीं है';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'आप यह अनुमति नहीं हटा सकते क्योंकि इससे यह आपके लिए भी हट जाएगी';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'रोल सफलतापूर्वक अपडेट किए गए';

  @override
  String get guildSettingsRolesCreatedSuccess => 'रोल सफलतापूर्वक बन गया';

  @override
  String get guildSettingsRolesDeletedSuccess =>
      'रोल सफलतापूर्वक मिटा दिया गया';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'होइस्ट क्रम डिफ़ॉल्ट पर रीसेट किया गया';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'रोल का नाम ज़रूरी है';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'सेव करने से पहले रोल को एक नाम दें।';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'रोल नहीं बनाया जा सका';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'रोल अपडेट नहीं किए जा सके';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'रोल को हटाया नहीं जा सका';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" डिलीट नहीं हो सका। कृपया पुनः प्रयास करें।';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'होइस्ट क्रम रीसेट नहीं किया जा सका';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'कुछ देर में फिर से कोशिश करें।';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'क्या आप वाकई $name रोल हटाना चाहते हैं? इस रोल वाले किसी भी सदस्य के पास अब यह नहीं रहेगा।';
  }

  @override
  String get permissionCategoryCommunityWide => 'पूरी कम्युनिटी';

  @override
  String get permissionCategoryMessagesMedia => 'मैसेज और मीडिया';

  @override
  String get permissionCategoryModeration => 'मॉडरेशन';

  @override
  String get permissionCategoryChannelAccess => 'चैनल एक्सेस';

  @override
  String get permissionCategoryChannelManagement => 'चैनल प्रबंधन';

  @override
  String get permissionCategoryAudioVideo => 'ऑडियो और वीडियो';

  @override
  String get permissionAdministrator => 'एडमिनिस्ट्रेटर';

  @override
  String get permissionAdministratorDescription =>
      'सभी अनुमतियाँ देता है और चैनल प्रतिबंधों को बायपास करता है। अत्यधिक संवेदनशील।';

  @override
  String get permissionViewActivityLog => 'गतिविधि लॉग देखें';

  @override
  String get permissionViewActivityLogDescription =>
      'कम्युनिटी के बदलावों और मॉडरेशन कार्रवाइयों का गतिविधि लॉग पढ़ें।';

  @override
  String get permissionManageCommunity => 'कम्युनिटी प्रबंधित करें';

  @override
  String get permissionManageCommunityDescription =>
      'नाम, विवरण और आइकॉन जैसी ग्लोबल सेटिंग्स एडिट करें।';

  @override
  String get permissionManageRoles => 'रोल प्रबंधित करें';

  @override
  String get permissionManageRolesDescription =>
      'अपने सबसे ऊँचे रोल से नीचे के रोल बनाएँ, एडिट करें या मिटाएँ। चैनल की अनुमति ओवरराइट एडिट करने की भी अनुमति देता है।';

  @override
  String get permissionManageChannels => 'चैनल प्रबंधित करें';

  @override
  String get permissionManageChannel => 'चैनल प्रबंधित करें';

  @override
  String get permissionManageChannelDescription =>
      'इस चैनल का नाम बदलें और इसकी सेटिंग्स एडिट करें।';

  @override
  String get permissionManagePermissions => 'अनुमतियाँ प्रबंधित करें';

  @override
  String get permissionManagePermissionsDescription =>
      'इस चैनल में रोल और सदस्यों के लिए ओवरराइट एडिट करें।';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'इस चैनल के लिए वेबहुक बनाएँ, एडिट करें या मिटाएँ।';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'इस चैनल के सदस्यों की सूची देखें।';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'इस चैनल के लिए इनवाइट लिंक प्रबंधित करें।';

  @override
  String get permissionOverwriteDeny => 'अस्वीकार करें';

  @override
  String get permissionOverwriteInherit => 'तटस्थ (इनहेरिट)';

  @override
  String get permissionOverwriteAllow => 'अनुमति दें';

  @override
  String get permissionOverwriteSetAllHelp =>
      'सभी अनुमतियाँ तुरंत सेट करने के लिए इन बटनों का उपयोग करें।';

  @override
  String get permissionManageChannelsDescription =>
      'चैनल और श्रेणियाँ बनाएँ, एडिट करें या मिटाएँ।';

  @override
  String get permissionKickMembers => 'सदस्यों को किक करें';

  @override
  String get permissionBanMembers => 'सदस्यों को बैन करें';

  @override
  String get permissionCreateInviteLinks => 'इनवाइट लिंक बनाएँ';

  @override
  String get permissionChangeOwnNickname => 'अपना उपनाम बदलें';

  @override
  String get permissionChangeOwnNicknameDescription => 'अपना उपनाम अपडेट करें।';

  @override
  String get permissionManageNicknames => 'उपनाम प्रबंधित करें';

  @override
  String get permissionManageNicknamesDescription =>
      'अन्य सदस्यों के उपनाम बदलें।';

  @override
  String get permissionCreateEmojiStickers => 'इमोजी और स्टिकर बनाएँ';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'नए इमोजी और स्टिकर अपलोड करें, और अपनी बनाई चीज़ें मैनेज करें।';

  @override
  String get permissionManageEmojiStickers => 'इमोजी और स्टिकर प्रबंधित करें';

  @override
  String get permissionManageEmojiStickersDescription =>
      'दूसरे सदस्यों द्वारा बनाए गए इमोजी और स्टिकर को एडिट या डिलीट करें।';

  @override
  String get permissionManageWebhooks => 'वेबहुक प्रबंधित करें';

  @override
  String get permissionManageWebhooksDescription =>
      'वेबहुक बनाएँ, एडिट करें या मिटाएँ।';

  @override
  String get permissionSendMessages => 'मैसेज भेजें';

  @override
  String get permissionSendTtsMessages => 'TTS मैसेज भेजें';

  @override
  String get permissionSendTtsMessagesDescription =>
      'टेक्स्ट-टू-स्पीच संदेश भेजें।';

  @override
  String get permissionManageMessages => 'मैसेज प्रबंधित करें';

  @override
  String get permissionManageMessagesDescription =>
      'अन्य सदस्यों के मैसेज मिटाएँ। पिन करना अलग से नियंत्रित होता है।';

  @override
  String get permissionPinMessages => 'मैसेज पिन करें';

  @override
  String get permissionEmbedLinks => 'लिंक एम्बेड करें';

  @override
  String get permissionAttachFiles => 'फ़ाइलें अटैच करें';

  @override
  String get permissionMentionEveryone =>
      '@everyone/@here और @role का उपयोग करें';

  @override
  String get permissionMentionEveryoneDescription =>
      'सभी को या किसी भी रोल को मेंशन करें (भले ही रोल मेंशन करने योग्य न हो)।';

  @override
  String get permissionUseExternalEmoji => 'बाहरी इमोजी इस्तेमाल करें';

  @override
  String get permissionUseExternalEmojiDescription =>
      'अन्य कम्युनिटी से इमोजी इस्तेमाल करें।';

  @override
  String get permissionUseExternalStickers => 'बाहरी स्टिकर इस्तेमाल करें';

  @override
  String get permissionAddReactions => 'रिएक्शन जोड़ें';

  @override
  String get permissionAddReactionsDescription => 'मैसेज पर नई रिएक्शन जोड़ें।';

  @override
  String get permissionBypassSlowmode => 'स्लोमोड को बायपास करें';

  @override
  String get permissionBypassSlowmodeDescription =>
      'प्रति-चैनल मैसेज रेट लिमिट को अनदेखा करें।';

  @override
  String get permissionTimeOutMembers => 'सदस्यों को टाइमआउट करें';

  @override
  String get permissionTimeOutMembersDescription =>
      'सदस्यों को एक तय समय के लिए मैसेज भेजने, रिएक्शन देने और वॉइस में शामिल होने से रोकें।';

  @override
  String get permissionViewChannel => 'चैनल देखें';

  @override
  String get permissionViewChannelMembers => 'चैनल के सदस्य देखें';

  @override
  String get permissionViewChannelMembersDescription =>
      'इस कम्युनिटी के चैनलों के लिए सदस्यों की सूची देखें।';

  @override
  String get permissionConnect => 'कनेक्ट करें';

  @override
  String get permissionSpeak => 'बोलें';

  @override
  String get permissionStreamVideo => 'वीडियो स्ट्रीम करें';

  @override
  String get permissionUseVoiceActivity => 'वॉइस गतिविधि का इस्तेमाल करें';

  @override
  String get permissionUseVoiceActivityDescription =>
      'इस अनुमति के बिना, पुश-टू-टॉक ज़रूरी है।';

  @override
  String get permissionPrioritySpeaker => 'प्राथमिकता वाला स्पीकर';

  @override
  String get permissionMuteMembers => 'सदस्यों को म्यूट करें';

  @override
  String get permissionDeafenMembers => 'सदस्यों को डीफ़ेन करें';

  @override
  String get permissionMoveMembers => 'सदस्यों को मूव करें';

  @override
  String get permissionMoveMembersDescription =>
      'उन सदस्यों को उन चैनलों के बीच खींचें जहाँ वे पहुँच सकते हैं।';

  @override
  String get permissionSetVoiceRegion => 'वॉइस क्षेत्र सेट करें';

  @override
  String get permissionManageThreads => 'थ्रेड प्रबंधित करें';

  @override
  String get permissionManageThreadsDescription =>
      'थ्रेड का नाम बदलें, उन्हें आर्काइव, लॉक और डिलीट करें, उनका स्लोमोड सेट करें, और निजी थ्रेड देखें।';

  @override
  String get permissionCreatePublicThreads => 'सार्वजनिक थ्रेड बनाएँ';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'ऐसे थ्रेड शुरू करें जिन्हें चैनल देख सकने वाला हर कोई देख सके।';

  @override
  String get permissionCreatePrivateThreads => 'निजी थ्रेड बनाएँ';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'सिर्फ़ इनवाइट वाले थ्रेड शुरू करें।';

  @override
  String get permissionSendMessagesInThreads => 'थ्रेड में मैसेज भेजें';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'थ्रेड और फ़ोरम पोस्ट में मैसेज भेजें।';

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
  String get threadErrorArchived => 'यह थ्रेड आर्काइव है।';

  @override
  String get threadErrorLocked =>
      'यह थ्रेड लॉक है। सिर्फ़ मॉडरेटर ही इसमें पोस्ट कर सकते हैं या इसे फिर से खोल सकते हैं।';

  @override
  String get threadErrorAlreadyCreated =>
      'इस मैसेज के लिए पहले से एक थ्रेड मौजूद है।';

  @override
  String get threadErrorMaxActiveThreads =>
      'यह कम्युनिटी सक्रिय थ्रेड की अपनी सीमा तक पहुँच गई है।';

  @override
  String get threadErrorMaxMembers =>
      'यह थ्रेड अपनी सदस्य सीमा तक पहुँच गया है।';

  @override
  String get threadErrorMaxPinnedPosts =>
      'इस फ़ोरम में सिर्फ़ एक पोस्ट पिन की जा सकती है।';

  @override
  String get threadErrorMaxForumTags =>
      'एक फ़ोरम में ज़्यादा से ज़्यादा 20 टैग हो सकते हैं।';

  @override
  String get threadErrorTagNamesUnique => 'टैग के नाम अलग-अलग होने चाहिए।';

  @override
  String get threadErrorNoTagsForEveryone =>
      'टैग ज़रूरी करने से पहले ऐसा टैग जोड़ें जिसे हर कोई इस्तेमाल कर सके।';

  @override
  String get threadErrorTagRequired => 'इस पोस्ट के लिए कम से कम एक टैग चुनें।';

  @override
  String get threadErrorUnknownTag => 'चुने गए टैग में से एक अब मौजूद नहीं है।';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'ये सूचना सेटिंग्स थ्रेड के लिए मान्य नहीं हैं।';

  @override
  String get threadErrorSearchIndexNotReady =>
      'पोस्ट अभी इंडेक्स हो रही हैं। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get threadErrorInvalidChannelType =>
      'यह एक्शन इस चैनल में उपलब्ध नहीं है।';

  @override
  String get threadCreate => 'थ्रेड बनाएँ';

  @override
  String get threadName => 'थ्रेड का नाम';

  @override
  String get threadNameRequired => 'थ्रेड को एक नाम दें।';

  @override
  String get threadNewThreadPlaceholder => 'नया थ्रेड';

  @override
  String get threadPrivate => 'निजी थ्रेड';

  @override
  String get threadPrivateDescription =>
      'केवल आपके द्वारा आमंत्रित लोग और मॉडरेटर ही इस थ्रेड को देख सकते हैं।';

  @override
  String get threadStarterMessage => 'मैसेज';

  @override
  String get threadStarterMessagePlaceholder =>
      'बातचीत शुरू करने के लिए एक मैसेज लिखें!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'आप $seconds सेकंड में दूसरा थ्रेड शुरू कर सकते हैं।',
      one: 'आप 1 सेकंड में दूसरा थ्रेड शुरू कर सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'थ्रेड शुरू नहीं हो सका: $detail';
  }

  @override
  String get threadBrowserTitle => 'थ्रेड्स';

  @override
  String get threadBrowserActive => 'सक्रिय';

  @override
  String get threadBrowserArchived => 'बंद';

  @override
  String get threadBrowserJoined => 'जॉइन किए गए';

  @override
  String get threadBrowserOtherActive => 'अन्य सक्रिय थ्रेड';

  @override
  String get threadBrowserPublic => 'सार्वजनिक थ्रेड';

  @override
  String get threadBrowserPrivate => 'निजी थ्रेड';

  @override
  String get threadBrowserEmpty =>
      'कोई थ्रेड नहीं है। थ्रेड एक अस्थायी टेक्स्ट चैनल है, जिससे आप किसी एक बातचीत पर ध्यान बनाए रख सकते हैं।';

  @override
  String get threadBrowserArchivedEmpty => 'कोई बंद थ्रेड नहीं है।';

  @override
  String get threadBrowserLoadMore => 'और लोड करें';

  @override
  String get threadBrowserSearch => 'थ्रेड खोजें';

  @override
  String get threadBrowserSearchEmpty => 'कोई थ्रेड मेल नहीं खाता';

  @override
  String get threadBrowserSearchEmptyHint =>
      'कोई दूसरा नाम आज़माएँ या दूसरा टैब देखें।';

  @override
  String get threadBrowserSearchFailed =>
      'थ्रेड्स में खोज नहीं हो सकी। बाद में फिर से प्रयास करें।';

  @override
  String get threadBrowserSearchIndexing =>
      'इस कम्युनिटी के लिए खोज तैयार हो रही है। थोड़ी देर में फिर से कोशिश की जाएगी...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मैसेज',
      one: '1 मैसेज',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'मेंशन किए गए कुछ रोल इस थ्रेड में नहीं जोड़े गए।';

  @override
  String get threadMembers => 'थ्रेड सदस्य';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य',
      one: '1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'अभी तक किसी ने यह थ्रेड जॉइन नहीं किया है।';

  @override
  String threadRemoveMember(String name) {
    return '$name को थ्रेड से हटाएँ';
  }

  @override
  String get threadJoin => 'थ्रेड में शामिल हों';

  @override
  String get threadLeave => 'थ्रेड छोड़ें';

  @override
  String get threadJoinNotice =>
      'इस थ्रेड को अपनी चैनल सूची में फ़ॉलो करने और सूचनाएँ पाने के लिए इसमें शामिल हों।';

  @override
  String get threadArchivedNotice =>
      'यह थ्रेड बंद है। मैसेज भेजने पर यह फिर से खुल जाएगा।';

  @override
  String get threadLockedNotice =>
      'यह थ्रेड लॉक है। केवल मॉडरेटर ही मैसेज भेज सकते हैं।';

  @override
  String get threadArchive => 'थ्रेड बंद करें';

  @override
  String get threadUnarchive => 'थ्रेड फिर से खोलें';

  @override
  String get threadLock => 'थ्रेड लॉक करें';

  @override
  String get threadUnlock => 'थ्रेड अनलॉक करें';

  @override
  String get threadDelete => 'थ्रेड मिटाएँ';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'क्या आप वाकई $threadName को डिलीट करना चाहते हैं? इसे वापस नहीं किया जा सकता।';
  }

  @override
  String get threadDeleted => 'थ्रेड हटा दिया गया';

  @override
  String get threadMarkAsRead => 'पढ़ा गया मार्क करें';

  @override
  String get threadMute => 'थ्रेड म्यूट करें';

  @override
  String get threadUnmute => 'थ्रेड को अनम्यूट करें';

  @override
  String get threadMuted => 'थ्रेड म्यूट किया गया';

  @override
  String get threadUnmuted => 'थ्रेड अनम्यूट किया गया';

  @override
  String get threadNotificationSettings => 'सूचना सेटिंग';

  @override
  String get threadNotificationParentDefault => 'चैनल डिफ़ॉल्ट का उपयोग करें';

  @override
  String get threadCopyLink => 'लिंक कॉपी करें';

  @override
  String get threadCopyId => 'थ्रेड आईडी कॉपी करें';

  @override
  String get threadMoreOptions => 'ज़्यादा विकल्प';

  @override
  String get threadSettings => 'थ्रेड सेटिंग';

  @override
  String get threadSettingsSaved => 'थ्रेड सेटिंग्स सेव हो गईं';

  @override
  String get threadAutoArchive => 'निष्क्रियता के बाद छिपाएँ';

  @override
  String get threadAutoArchiveDescription =>
      'इतने समय तक कोई गतिविधि न होने पर थ्रेड चैनल सूची में दिखना बंद हो जाता है।';

  @override
  String get threadDefaultAutoArchive =>
      'निष्क्रियता के बाद डिफ़ॉल्ट रूप से छिपाएँ';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'इतने समय तक कोई गतिविधि न होने पर नए थ्रेड चैनल सूची में दिखना बंद हो जाते हैं।';

  @override
  String get threadDefaultSlowmode => 'डिफ़ॉल्ट थ्रेड स्लोमोड';

  @override
  String get threadAutoArchiveOneHour => '1 घंटा';

  @override
  String get threadAutoArchiveOneDay => '24 घंटे';

  @override
  String get threadAutoArchiveThreeDays => '3 दिन';

  @override
  String get threadAutoArchiveOneWeek => '1 हफ़्ता';

  @override
  String get threadInvitable => 'सभी सदस्यों को इनवाइट करने की अनुमति दें';

  @override
  String get threadInvitableDescription =>
      'इस निजी थ्रेड के सदस्य दूसरे लोगों को जोड़ सकते हैं।';

  @override
  String threadStartedBy(String name) {
    return '$name ने शुरू किया';
  }

  @override
  String get threadStarterDeleted => 'मूल मैसेज मिटा दिया गया था।';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username ने एक थ्रेड शुरू किया: $threadLink। $allThreadsLink देखें।';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'सभी थ्रेड';

  @override
  String get systemThreadCreatedThreadFallback => 'एक थ्रेड';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username ने एक थ्रेड शुरू किया।';
  }

  @override
  String get guildSettingsEmojiEmpty => 'अभी तक कोई कस्टम इमोजी नहीं है।';

  @override
  String get guildSettingsStickersEmpty => 'अभी तक कोई कस्टम स्टिकर नहीं है।';

  @override
  String get guildSettingsModerationVerificationTitle => 'सदस्य वेरिफ़िकेशन';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'चुनें कि सदस्यों को पोस्ट करने या कम्युनिटी के सदस्यों को DM करने से पहले क्या करना होगा।';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'रोल वाले सदस्य इन जाँचों को बायपास कर सकते हैं। सार्वजनिक जगहों के लिए, हम वेरिफ़िकेशन चालू करने की सलाह देते हैं।';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'एक्सप्लोर में लिस्ट की गई कम्युनिटी के लिए कम से कम ईमेल वेरिफ़िकेशन ज़रूरी है। जब तक आपकी कम्युनिटी एक्सप्लोर में लिस्ट है, आप \"कोई नहीं\" नहीं चुन सकते।';

  @override
  String get guildSettingsModerationMatureTitle =>
      'वयस्क सामग्री और सामग्री चेतावनियाँ';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'सदस्यों के लिए परिपक्व सामग्री लेबलिंग और वैकल्पिक सामग्री चेतावनियाँ कॉन्फ़िगर करें।';

  @override
  String get guildSettingsModerationMatureToggle => 'वयस्क सामग्री';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'इस समुदाय को परिपक्व सामग्री वाला चिह्नित करें।';

  @override
  String get guildSettingsVerificationNone => 'कोई नहीं';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'किसी वेरिफ़िकेशन की ज़रूरत नहीं है।';

  @override
  String get guildSettingsVerificationLow => 'कम';

  @override
  String get guildSettingsVerificationLowDescription =>
      'वेरिफ़ाइड ईमेल पता ज़रूरी है।';

  @override
  String get guildSettingsVerificationMedium => 'मध्यम';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'एक सत्यापित ईमेल पते और कम से कम 5 मिनट पुराने खाते की आवश्यकता है।';

  @override
  String get guildSettingsVerificationHigh => 'उच्च';

  @override
  String get guildSettingsVerificationHighDescription =>
      'मध्यम की सभी शर्तें, साथ ही कम से कम 10 मिनट से कम्युनिटी का सदस्य होना ज़रूरी है।';

  @override
  String get guildSettingsAuditLogDescription =>
      'कम्युनिटी में मॉडरेटर की कार्रवाइयों को ट्रैक करें।';

  @override
  String get guildSettingsAuditLogEmpty => 'अभी तक कोई लॉग नहीं';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'मॉडरेशन ऐक्शन और कम्युनिटी में किए गए बदलाव यहां दिखेंगे।';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'सभी यूज़र';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'सभी कार्रवाइयाँ';

  @override
  String get guildSettingsAuditLogNoReason => 'कोई वजह नहीं बताई गई।';

  @override
  String get guildSettingsAuditLogUnknownUser => 'अज्ञात यूज़र';

  @override
  String get guildSettingsAuditLogReason => 'वजह';

  @override
  String get guildSettingsAuditLogSomeone => 'कोई';

  @override
  String get guildSettingsAuditLogSomething => 'कुछ';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'अज्ञात इकाई';

  @override
  String get guildSettingsAuditLogNothing => 'कुछ भी नहीं';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'अज्ञात लक्ष्य';

  @override
  String get auditLogActionGuildUpdate => 'कम्युनिटी अपडेट की गई';

  @override
  String get auditLogActionChannelCreate => 'चैनल बनाया गया';

  @override
  String get auditLogActionChannelUpdate => 'चैनल अपडेट किया गया';

  @override
  String get auditLogActionChannelDelete => 'चैनल मिटा दिया गया';

  @override
  String get auditLogActionThreadCreate => 'थ्रेड बनाया गया';

  @override
  String get auditLogActionThreadUpdate => 'थ्रेड अपडेट किया गया';

  @override
  String get auditLogActionThreadDelete => 'थ्रेड हटा दिया गया';

  @override
  String get auditLogActionChannelOverwriteCreate => 'चैनल ओवरराइट जोड़ा गया';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'चैनल ओवरराइट अपडेट किया गया';

  @override
  String get auditLogActionChannelOverwriteDelete => 'चैनल ओवरराइट हटाया गया';

  @override
  String get auditLogActionMemberKick => 'सदस्य को किक किया गया';

  @override
  String get auditLogActionMemberPrune => 'सदस्य हटाए गए';

  @override
  String get auditLogActionMemberBanAdd => 'सदस्य को बैन किया गया';

  @override
  String get auditLogActionMemberBanRemove => 'सदस्य को अनबैन किया गया';

  @override
  String get auditLogActionMemberUpdate => 'सदस्य अपडेट किया गया';

  @override
  String get auditLogActionMemberRoleUpdate => 'सदस्य के रोल अपडेट किए गए';

  @override
  String get auditLogActionMemberMove => 'सदस्य को ले जाया गया';

  @override
  String get auditLogActionMemberDisconnect => 'सदस्य डिस्कनेक्ट हो गया';

  @override
  String get auditLogActionBotAdd => 'बॉट जोड़ा गया';

  @override
  String get auditLogActionRoleCreate => 'रोल बनाया गया';

  @override
  String get auditLogActionRoleUpdate => 'रोल अपडेट किया गया';

  @override
  String get auditLogActionRoleDelete => 'रोल मिटाया गया';

  @override
  String get auditLogActionInviteCreate => 'इनवाइट बनाया गया';

  @override
  String get auditLogActionInviteUpdate => 'आमंत्रण अपडेट किया गया';

  @override
  String get auditLogActionInviteDelete => 'इनवाइट हटाया गया';

  @override
  String get auditLogActionWebhookCreate => 'वेबहुक बनाया गया';

  @override
  String get auditLogActionWebhookUpdate => 'वेबहुक अपडेट किया गया';

  @override
  String get auditLogActionWebhookDelete => 'वेबहुक हटा दिया गया';

  @override
  String get auditLogActionEmojiCreate => 'इमोजी बनाया गया';

  @override
  String get auditLogActionEmojiUpdate => 'इमोजी अपडेट किया गया';

  @override
  String get auditLogActionEmojiDelete => 'इमोजी हटाया गया';

  @override
  String get auditLogActionStickerCreate => 'स्टिकर बनाया गया';

  @override
  String get auditLogActionStickerUpdate => 'स्टिकर अपडेट किया गया';

  @override
  String get auditLogActionStickerDelete => 'स्टिकर मिटाया गया';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'मैसेज मिटाया गया';

  @override
  String get auditLogActionMessageBulkDelete => 'मैसेज मिटाए गए';

  @override
  String get auditLogActionMessagePin => 'मैसेज पिन किया गया';

  @override
  String get auditLogActionMessageUnpin => 'मैसेज अनपिन किया गया';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor ने कम्युनिटी सेटिंग अपडेट कीं।';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor ने चैनल $target बनाया।';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor ने चैनल $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor ने चैनल $target हटा दिया।';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor ने थ्रेड $target शुरू किया।';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor ने थ्रेड $target अपडेट किया।';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor ने थ्रेड $target डिलीट किया।';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor ने $target के लिए चैनल अनुमतियाँ जोड़ीं।';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel में $target के लिए चैनल अनुमतियाँ जोड़ीं।';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor ने $target के लिए चैनल अनुमतियाँ अपडेट कीं।';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel में $target के लिए चैनल अनुमतियाँ अपडेट कीं।';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor ने $target के लिए चैनल अनुमतियाँ हटा दीं।';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel में $target के लिए चैनल अनुमतियाँ हटा दीं।';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor ने $target को किक कर दिया।';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor ने $target को बैन किया।';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor ने $target को अनबैन किया।';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor ने $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor ने $target के लिए भूमिकाएँ अपडेट कीं।';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor ने निष्क्रिय सदस्यों को हटा दिया।';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor ने $days दिनों से निष्क्रिय सदस्यों को हटा दिया।';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor ने $target को दूसरे वॉयस चैनल में ले जाया।';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $target को $channel में ले जाया।';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ने $target को वॉयस से डिस्कनेक्ट कर दिया।';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor ने बॉट $target को जोड़ा।';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor ने $target भूमिका बनाई।';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor ने $target की भूमिका अपडेट की।';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor ने $target भूमिका हटा दी।';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor ने $target आमंत्रण बनाया।';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel के लिए $target आमंत्रण बनाया।';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor ने आमंत्रण $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel के लिए आमंत्रण $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor ने $target आमंत्रण हटा दिया।';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ने $channel के लिए $target आमंत्रण हटा दिया।';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor ने वेबहुक $target बनाया।';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor ने वेबहुक $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor ने वेबहुक $target हटा दिया।';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor ने $target इमोजी जोड़ा।';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor ने इमोजी $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor ने $target इमोजी हटा दिया।';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor ने स्टिकर $target जोड़ा।';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor ने स्टिकर $target को अपडेट किया।';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor ने स्टिकर $target हटा दिया।';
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
    return '$actor ने एक संदेश हटा दिया।';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor ने $channel में एक संदेश हटा दिया।';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor ने कई संदेश हटा दिए।';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor ने $count संदेश हटा दिए।';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor ने $channel में कई संदेश हटा दिए।';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor ने $channel में $count संदेश हटा दिए।';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor ने एक संदेश पिन किया।';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor ने $channel में एक संदेश पिन किया।';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor ने एक संदेश अनपिन किया।';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor ने $channel में एक संदेश अनपिन किया।';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ने $target पर एक ऑडिट कार्रवाई की।';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field को $oldValue से $newValue में अपडेट किया गया।';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field को $newValue पर सेट करें।';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field साफ़ किया गया (था $oldValue)।';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field अपडेट किया गया।';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'समुदाय का नाम बदलकर $name कर दिया गया।';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'कम्युनिटी आइकॉन अपडेट किया गया।';

  @override
  String get auditLogChangePausedInvites => 'इनवाइट रोके गए।';

  @override
  String get auditLogChangeResumedInvites => 'इनवाइट फिर से चालू किए गए।';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'अलग बैनर चालू किया गया।';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'अलग बैनर बंद किया गया।';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'लचीले टेक्स्ट चैनल नामों की अनुमति दी गई।';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'लचीले टेक्स्ट चैनल नामों की अनुमति बंद की गई।';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'कम्युनिटी मालिक का ताज छिपाया गया।';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'कम्युनिटी मालिक का ताज छिपाना बंद किया गया।';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'दूसरों को इस कम्युनिटी के इमोजी क्लोन करने की अनुमति दी गई।';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'दूसरों को इस कम्युनिटी के इमोजी क्लोन करने की अनुमति बंद की गई।';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'दूसरों को इस कम्युनिटी के स्टिकर क्लोन करने की अनुमति दी गई।';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'दूसरों को इस कम्युनिटी के स्टिकर क्लोन करने की अनुमति बंद की गई।';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'चैनल का नाम बदलकर $name कर दिया गया।';
  }

  @override
  String get auditLogChangeClearedTopic => 'विषय साफ़ किया गया।';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return '$topic को अपडेट किया गया।';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'परिपक्व सामग्री सक्षम की गई।';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'परिपक्व सामग्री अक्षम की गई।';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'उपनाम को $nickname पर सेट करें।';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname निकनेम हटा दिया गया।';
  }

  @override
  String get auditLogChangeMutedMember => 'सदस्य को म्यूट कर दिया गया।';

  @override
  String get auditLogChangeUnmutedMember => 'सदस्य को अनम्यूट किया गया।';

  @override
  String get auditLogChangeDeafenedMember => 'सदस्य को म्यूट कर दिया।';

  @override
  String get auditLogChangeUndeafenedMember => 'सदस्य को अनम्यूट किया गया।';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles जोड़े गए।';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles हटा दिए गए।';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'रोल का आइकन $emoji पर सेट किया गया';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'रोल का आइकन $oldEmoji से बदलकर $newEmoji कर दिया गया';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'रोल का आइकन हटा दिया गया';

  @override
  String get auditLogChangeRoleIconSet => 'कस्टम रोल आइकन सेट किया गया';

  @override
  String get auditLogChangeRoleIconChanged => 'कस्टम रोल आइकन बदला गया';

  @override
  String get auditLogChangeRoleIconRemoved => 'कस्टम रोल आइकन हटा दिया गया';

  @override
  String auditLogOptionChannel(String value) {
    return 'चैनल: $value।';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'मैसेज: $value।';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$value द्वारा आमंत्रित किया गया।';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संदेश हटाए गए।',
      one: '$count संदेश हटाया गया।',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य हटाए गए।',
      one: '$count सदस्य हटाया गया।',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'यह आमंत्रण कभी समाप्त नहीं होता है।';

  @override
  String get auditLogOptionTemporaryMembership =>
      'अस्थायी सदस्यता प्रदान करता है।';

  @override
  String get auditLogOptionPermanentMembership =>
      'स्थायी सदस्यता प्रदान करता है।';

  @override
  String get guildSettingsWebhooksDescription =>
      'अपनी कम्युनिटी में कॉन्फ़िगर किए गए सभी वेबहुक देखें और प्रबंधित करें।';

  @override
  String get guildSettingsWebhooksEmpty => 'कोई वेबहुक नहीं';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'इस समुदाय में अभी तक कोई वेबहुक नहीं है। एक बनाने के लिए $channelSettingsPath पर जाएं।';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'आपको इस समुदाय के वेबहुक देखने और संपादित करने के लिए \"$permission\" अनुमति की आवश्यकता है।';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'वेबहुक लोड नहीं हो पाए';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'वेबहुक लोड करने में समस्या हुई। फिर से कोशिश करें।';

  @override
  String get guildSettingsWebhooksUpdated => 'वेबहुक अपडेट किए गए';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'वेबहुक अपडेट नहीं हो पाए';

  @override
  String get guildSettingsUnknownChannel => 'अज्ञात चैनल';

  @override
  String get guildSettingsCopiedUrl => 'यूआरएल क्लिपबोर्ड पर कॉपी हो गया';

  @override
  String get guildSettingsDiscoveryDescription =>
      'अपनी कम्युनिटी को एक्सप्लोर में लिस्ट करें ताकि दूसरे उसे ढूंढकर जॉइन कर सकें।';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'पर्याप्त सदस्य नहीं हैं';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य',
      one: '$count सदस्य',
    );
    return 'एक्सप्लोर में लिस्ट होने के लिए आपकी कम्युनिटी में कम से कम $_temp0 होने चाहिए।';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'स्थिति:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'लंबित';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'स्वीकृत';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'खारिज किया गया';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'हटाया गया';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'आपकी कम्युनिटी एक्सप्लोर में लिस्ट की गई है। आप नीचे अपनी लिस्टिंग की जानकारी अपडेट कर सकते हैं या इसे हटाने के लिए वापस ले सकते हैं।';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'आपका आवेदन समीक्षा के लिए लंबित है। आप अभी भी अपनी लिस्टिंग का विवरण अपडेट कर सकते हैं या आवेदन वापस ले सकते हैं।';

  @override
  String get guildSettingsDiscoveryCategory => 'श्रेणी';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'वह श्रेणी चुनें जो आपकी कम्युनिटी के लिए सबसे सही हो। आप इसे कभी भी बदल सकते हैं।';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'प्राथमिक भाषा';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'आपकी कम्युनिटी के ज़्यादातर लोग जिस भाषा में बात करते हैं। इसका इस्तेमाल एक्सप्लोर में नतीजों को फ़िल्टर करने के लिए किया जाता है।';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'विवरण';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'बताएं कि आपकी कम्युनिटी किस बारे में है';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'विवरण ज़रूरी है।';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'विवरण कम से कम $minLength वर्णों का होना चाहिए।';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'विवरण $maxLength वर्णों से अधिक नहीं होना चाहिए।';
  }

  @override
  String get guildSettingsDiscoveryTags => 'कस्टम टैग';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'ज़्यादा से ज़्यादा $maxTags टैग लोगों को आपकी कम्युनिटी ढूंढने में मदद करते हैं। जब लोग एक्सप्लोर में सर्च करते हैं, तब ये दिखते हैं।';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'एक टैग जोड़ें और Enter दबाएँ';

  @override
  String get guildSettingsDiscoveryAddTag => 'जोड़ें';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '$tag टैग हटाएँ';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'टैग नहीं जोड़ा जा सका';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'टैग 2 से $maxLength वर्ण के होने चाहिए और उनमें सिर्फ़ अक्षर और अंक हो सकते हैं।';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'आप केवल $maxTags टैग तक जोड़ सकते हैं।';
  }

  @override
  String get guildSettingsDiscoveryApply => 'लागू करें';

  @override
  String get guildSettingsDiscoverySave => 'सेव करें';

  @override
  String get guildSettingsDiscoveryWithdraw => 'आवेदन वापस लें';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'एक्सप्लोर में लिस्टिंग का आवेदन भेजा गया';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'एक्सप्लोर लिस्टिंग अपडेट की गई';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'एक्सप्लोर में लिस्टिंग का आवेदन वापस ले लिया गया';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'आवेदन वापस नहीं लिया जा सका';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'कुछ देर में फिर से कोशिश करें।';

  @override
  String get guildSettingsMembersSearchHint => 'यूज़रनेम या आईडी से खोजें';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count सदस्य';
  }

  @override
  String get guildMembersRecentTitle => 'हाल के सदस्य';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '$totalCount कुल सदस्यों में से $displayedCount दिखाए जा रहे हैं';
  }

  @override
  String get guildMembersSort => 'क्रमबद्ध करें';

  @override
  String get guildSettingsMembersSortNewest => 'सबसे नया पहले';

  @override
  String get guildMembersSortOldest => 'सबसे पुराना पहले';

  @override
  String get guildMembersColumnName => 'नाम';

  @override
  String get guildMembersColumnMemberSince => 'सदस्य बने';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productName से जुड़े';
  }

  @override
  String get guildMembersColumnJoinMethod => 'शामिल होने का तरीका';

  @override
  String get guildMembersColumnRoles => 'रोल';

  @override
  String get guildMembersFilterMemberSince =>
      'सदस्य बनने की तारीख के अनुसार फ़िल्टर करें';

  @override
  String get guildMembersFilterJoinedProduct =>
      'अकाउंट बनाने की तारीख के अनुसार फ़िल्टर करें';

  @override
  String get guildMembersFilterJoinMethod =>
      'शामिल होने के तरीके से फ़िल्टर करें';

  @override
  String get guildMembersFilterRoles => 'रोल के अनुसार फ़िल्टर करें';

  @override
  String get guildMembersFilterAll => 'सभी';

  @override
  String get guildMembersFilterPast1Hour => 'पिछले 1 घंटे';

  @override
  String get guildMembersFilterPast24Hours => 'पिछले 24 घंटे';

  @override
  String get guildMembersFilterPast7Days => 'पिछले 7 दिन';

  @override
  String get guildMembersFilterPast2Weeks => 'पिछले 2 हफ़्ते';

  @override
  String get guildMembersFilterPast3Weeks => 'पिछले 3 हफ़्ते';

  @override
  String get guildMembersFilterPast4Weeks => 'पिछले 4 हफ़्ते';

  @override
  String get guildMembersFilterPast3Months => 'पिछले 3 महीने';

  @override
  String get guildMembersFilterCustomRange => 'कस्टम रेंज…';

  @override
  String get guildMembersDateRangeTitle => 'कस्टम तारीख रेंज';

  @override
  String get guildMembersDateAfter => 'इस तारीख के बाद';

  @override
  String get guildMembersDateBefore => 'इस तारीख से पहले';

  @override
  String get guildMembersClearAll => 'सभी हटाएँ';

  @override
  String get guildMembersRowsPerPage => 'प्रति पेज पंक्तियाँ';

  @override
  String get guildMembersEmptySearch => 'इस खोज से कोई मेल नहीं खाता।';

  @override
  String get guildMembersLoadError =>
      'सदस्यों को लोड करने में कुछ गड़बड़ हो गई। बाद में फिर से कोशिश करें।';

  @override
  String get guildMembersIndexing => 'सदस्यों को इंडेक्स किया जा रहा है…';

  @override
  String get guildMembersJoinSourceCreator => 'कम्युनिटी बनाने वाला';

  @override
  String get guildMembersJoinSourceInvite => 'आमंत्रित करें';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'आमंत्रण ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$name द्वारा आमंत्रित';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'वैनिटी यूआरएल';

  @override
  String get guildMembersJoinSourceBotInvite => 'बॉट इनवाइट';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'प्लेटफ़ॉर्म एडमिन';

  @override
  String get guildMembersJoinSourceDiscovery => 'एक्सप्लोर';

  @override
  String get guildMembersJoinMethodUnknown => 'अज्ञात';

  @override
  String get guildMembersCommunityOwner => 'कम्युनिटी मालिक';

  @override
  String get guildMembersViewAllRoles => 'सभी रोल देखें';

  @override
  String get guildMembersJoinedJustNow => 'अभी';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
      one: '1 घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'सदस्य';

  @override
  String get guildSettingsInvitesTitle => 'इनवाइट';

  @override
  String get guildSettingsInvitesDescription =>
      'इस कम्युनिटी के सभी इनवाइट देखें। नया इनवाइट बनाने के लिए किसी चैनल पर जाएं और इनवाइट बटन का इस्तेमाल करें।';

  @override
  String get guildSettingsInvitesEmpty => 'कोई इनवाइट लिंक नहीं';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'इस कम्युनिटी में अभी कोई इनवाइट लिंक नहीं है। किसी चैनल पर जाकर लोगों को इनवाइट करने के लिए इनवाइट बनाएँ।';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'इनवाइट लोड नहीं हो पाए';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'इनवाइट लोड करने में समस्या हुई। फिर से कोशिश करें।';

  @override
  String get guildSettingsInvitesTryAgain => 'फिर से कोशिश करें';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'एक्सपायरी की तारीख के बजाय बनने की तारीख दिखाएं';

  @override
  String get guildSettingsInvitesPauseInvites => 'इनवाइट रोकें';

  @override
  String get guildSettingsInvitesEnableInvites => 'इनवाइट चालू करें';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'इस कम्युनिटी के लिए इनवाइट रोकें';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'इस कम्युनिटी के लिए इनवाइट चालू करें';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'इनवाइट रोकें? जब तक आप इन्हें फिर से चालू नहीं करते, नए यूज़र इनवाइट लिंक के ज़रिए शामिल नहीं हो पाएँगे। मौजूदा सदस्यों पर कोई असर नहीं पड़ेगा।';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'इनवाइट चालू करें? यूज़र फिर से इनवाइट लिंक के ज़रिए इस कम्युनिटी में शामिल हो पाएँगे।';

  @override
  String get guildSettingsInvitesPause => 'रोकें';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'इस कम्युनिटी के लिए इनवाइट रोके गए हैं।';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productName द्वारा संभावित रेड का पता लगने के कारण इनवाइट रोक दिए गए हैं। नए यूज़र अभी शामिल नहीं हो सकते हैं।';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'आमंत्रित करने वाला:';

  @override
  String get guildSettingsInvitesLabelChannel => 'चैनल:';

  @override
  String get guildSettingsInvitesLabelCode => 'कोड:';

  @override
  String get guildSettingsInvitesLabelUses => 'उपयोग:';

  @override
  String get guildSettingsInvitesLabelCreated => 'बनाया गया:';

  @override
  String get guildSettingsInvitesLabelExpires => 'समाप्ति:';

  @override
  String get guildSettingsInvitesUnknown => 'अज्ञात';

  @override
  String get guildSettingsInvitesNoCategory => 'कोई श्रेणी नहीं';

  @override
  String get guildSettingsInvitesExpired => 'समय-सीमा समाप्त';

  @override
  String get guildSettingsInvitesNever => 'कभी नहीं';

  @override
  String get guildSettingsInvitesCopyLink => 'इनवाइट लिंक कॉपी करें';

  @override
  String get guildSettingsInvitesRevoke => 'इनवाइट रद्द करें';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'इनवाइट रद्द नहीं किया जा सका';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'लिंक अभी भी काम कर सकता है। कुछ देर में फिर से कोशिश करें।';

  @override
  String get guildSettingsBansDescription =>
      'बैन किए गए यूज़र देखें और प्रबंधित करें।';

  @override
  String get guildSettingsBansSearchHint => 'बैन खोजें';

  @override
  String get guildSettingsBansEmpty => 'कोई प्रतिबंधित उपयोगकर्ता नहीं।';

  @override
  String get guildSettingsBanExpiresLabel => 'समाप्त होगा';

  @override
  String get guildSettingsBansNoSearchResults =>
      'आपकी खोज से मेल खाने वाला कोई बैन नहीं मिला।';

  @override
  String get guildSettingsBanDetailsTitle => 'बैन विवरण';

  @override
  String get guildSettingsBanViewDetails => 'विवरण देखें';

  @override
  String get guildSettingsBannedOn => 'बैन की तारीख';

  @override
  String get guildSettingsBannedBy => 'बैन करने वाला';

  @override
  String get guildSettingsRevokeBanTitle => 'बैन हटाएँ';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'क्या आप वाकई $displayName का बैन हटाना चाहते हैं? वे समुदाय में फिर से शामिल हो पाएंगे।';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName के लिए प्रतिबंध हटा दिया गया';
  }

  @override
  String get guildSettingsCommunitySettings => 'कम्युनिटी सेटिंग्स';

  @override
  String get guildSettingsDeleteCommunity => 'कम्युनिटी मिटाएँ';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'क्या आप वाकई इस कम्युनिटी को मिटाना चाहते हैं? इस कार्रवाई को पहले जैसा नहीं किया जा सकता। सभी चैनल, मैसेज और सेटिंग्स हमेशा के लिए मिटा दिए जाएंगे।';

  @override
  String get guildSettingsCommunityDeleted => 'कम्युनिटी मिटा दी गई';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'इस कम्युनिटी को हटाया नहीं जा सका';

  @override
  String get guildSettingsCategoryExpressions => 'एक्सप्रेशन';

  @override
  String get guildSettingsCategoryCommunity => 'कम्युनिटी';

  @override
  String get guildSettingsCategoryIntegrations => 'इंटीग्रेशन';

  @override
  String get guildSettingsCategoryPeople => 'लोग';

  @override
  String get guildSettingsOverviewBrandingTitle => 'ब्रांडिंग';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'अपना आइकॉन, नाम, बैनर और इनवाइट बैकग्राउंड अपडेट करें';

  @override
  String get guildSettingsOverviewBannerUpload => 'बैनर अपलोड करें';

  @override
  String get guildSettingsOverviewIdleTitle => 'निष्क्रियता सेटिंग्स';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK चैनल और टाइमआउट कॉन्फ़िगर करें';

  @override
  String get guildSettingsOverviewSystemTitle => 'सिस्टम और स्वागत';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'सिस्टम और स्वागत संदेशों के लिए गंतव्य चुनें';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'डिफ़ॉल्ट नोटिफ़िकेशन';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250 से ज़्यादा लोगों वाली कम्युनिटी पर \"सिर्फ़ मेंशन\" सेटिंग लागू कर दी जाती है। आपकी मूल सेटिंग सुरक्षित रहती है और कम्युनिटी के सदस्य 250 से कम होने पर वह वापस लागू कर दी जाएगी।';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'टेक्स्ट चैनल के नामों को लचीला रखें';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'कम्युनिटी मालिक का क्राउन छिपाएं';

  @override
  String get guildSettingsOverviewDetachedBanner => 'अलग बैनर';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'कम्युनिटी हेडर के नीचे बैनर को उसके अपने सेक्शन में दिखाता है।';

  @override
  String get guildSettingsOverviewUploadIcon => 'आइकॉन अपलोड करें';

  @override
  String get guildSettingsOverviewRemoveImage => 'हटाएँ';

  @override
  String get guildSettingsOverviewSplashTitle => 'इनवाइट बैकग्राउंड';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'चैट एम्बेड बैकग्राउंड';

  @override
  String get guildSettingsOverviewUploadBackground => 'बैकग्राउंड अपलोड करें';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'कोई कम्युनिटी बैनर नहीं';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'कोई इनवाइट बैकग्राउंड नहीं';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'प्रीव्यू';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'देखें कि आपका इनवाइट विज़िटर को कैसा दिखता है।';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'टेक्स्ट चैनल के नाम';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'कम्युनिटी मालिक का क्राउन';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'समुदाय के मालिक के बगल में क्राउन आइकन दिखाया जाए या नहीं, इसे कॉन्फ़िगर करें';

  @override
  String get guildSettingsSplashCardAlignment => 'कार्ड अलाइनमेंट';

  @override
  String get guildSettingsSplashAlignmentCenter => 'बीच में';

  @override
  String get guildSettingsSplashAlignmentLeft => 'बाएँ';

  @override
  String get guildSettingsSplashAlignmentRight => 'दाएँ';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'केवल चौड़ी स्क्रीन पर लागू होता है।';

  @override
  String get permissionReadMessageHistory => 'मैसेज हिस्ट्री पढ़ें';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '$permission के बिना उपयोगकर्ता क्या देख सकते हैं, यह बदलें';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'उन सदस्यों के लिए संदेश इतिहास की सीमा निर्धारित करने के लिए एक समर्पित मोडाल का उपयोग करें जिनके पास $permission अनुमति नहीं है।';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'मैसेज हिस्ट्री थ्रेशोल्ड खोलें';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'मैसेज हिस्ट्री थ्रेशोल्ड';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'मैसेज हिस्ट्री थ्रेशोल्ड चालू करें';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'थ्रेशोल्ड की तारीख';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'इस तारीख के बाद भेजे गए संदेशों को उन सदस्यों द्वारा देखा जा सकता है जिनके पास संदेश इतिहास पढ़ने की अनुमति नहीं है।';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'मैसेज हिस्ट्री थ्रेशोल्ड अपडेट किया गया';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'टेक्स्ट चैनल के नामों में बड़े अक्षरों और स्पेस की अनुमति दें। बंद रहने पर नाम सिर्फ़ छोटे अक्षरों, हाइफ़न और अंडरस्कोर तक सीमित रहते हैं।';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'समुदाय के मालिक के बगल में लगे क्राउन आइकन को सभी जगहों से छिपाता है।';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'एनिमेटेड आइकन के लिए एनिमेटेड आइकन कम्युनिटी फ़ीचर की आवश्यकता होती है।';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'एनिमेटेड बैनर के लिए एनिमेटेड बैनर कम्युनिटी फ़ीचर की आवश्यकता होती है।';

  @override
  String get guildSettingsAfkChannel => 'AFK / निष्क्रिय चैनल';

  @override
  String get guildSettingsAfkChannelHint =>
      'जब सदस्य AFK हों तो उन्हें इस चैनल में ले जाएँ।';

  @override
  String get guildSettingsNoAfkChannel => 'कोई AFK चैनल नहीं';

  @override
  String get guildSettingsAfkTimeout => 'AFK टाइमआउट';

  @override
  String get guildSettingsAfkTimeout1Min => '1 मिनट';

  @override
  String get guildSettingsAfkTimeout5Min => '5 मिनट';

  @override
  String get guildSettingsAfkTimeout15Min => '15 मिनट';

  @override
  String get guildSettingsAfkTimeout30Min => '30 मिनट';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 घंटा';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get guildSettingsSystemChannel => 'गंतव्य चैनल';

  @override
  String get guildSettingsSystemChannelHint =>
      'स्वागत और सिस्टम संदेश यहाँ दिखाई देंगे।';

  @override
  String get guildSettingsNoSystemChannel => 'कोई सिस्टम चैनल नहीं';

  @override
  String get guildSettingsHideJoinMessages => 'शामिल होने के मैसेज छिपाएं';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'गंतव्य चैनल में शामिल होने के संदेशों को दबाता है।';

  @override
  String get guildSettingsDefaultNotifications =>
      'डिफ़ॉल्ट नोटिफ़िकेशन सेटिंग्स';

  @override
  String get guildSettingsNotificationsAll => 'सभी मैसेज';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'सभी संदेशों पर सूचना दें';

  @override
  String get guildSettingsNotificationsMentions => 'सिर्फ़ मेंशन';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'सिर्फ़ मेंशन पर सूचना दें';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. अधिकतम 10MB. न्यूनतम: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. अधिकतम 10MB. न्यूनतम: 960×540px (16:9). चैट में इनवाइट एम्बेड में दिखाया गया है।';

  @override
  String get guildSettingsModerationContentFilterTitle => 'कंटेंट फ़िल्टरिंग';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'परिपक्व सामग्री के लिए चिह्नित न किए गए चैनलों में मैसेज में अश्लील सामग्री की अपने आप जाँच करें।';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'एक्सप्लोर में लिस्ट की गई कम्युनिटी को सभी सदस्यों के मैसेज स्कैन करने होंगे। जब तक आपकी कम्युनिटी एक्सप्लोर में लिस्ट है, आप यह सेटिंग नहीं बदल सकते।';

  @override
  String get guildSettingsContentFilterOff => 'बंद';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'कम्युनिटी को खुद मॉडरेट करने दें';

  @override
  String get guildSettingsContentFilterNoRole =>
      'बिना रोल वाले सदस्यों को फ़िल्टर करें';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'ज़्यादातर कम्युनिटी के लिए सुझाया गया';

  @override
  String get guildSettingsContentFilterAll => 'सभी को फ़िल्टर करें';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'परिवार के अनुकूल जगहों के लिए अधिकतम सुरक्षा';

  @override
  String get guildSettingsContentWarningToggle => 'सामग्री चेतावनी दिखाएं';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'किसी भी चैनल में प्रवेश करने से पहले एक सहमति प्रॉम्प्ट को टॉगल करता है।';

  @override
  String get guildSettingsContentWarningText => 'कस्टम चेतावनी टेक्स्ट';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'इसमें संवेदनशील सामग्री है।';

  @override
  String get guildSettingsModeration2faTitle => '2FA ज़रूरी';

  @override
  String get guildSettingsModeration2faDescription =>
      'मॉडरेटर के बैन करने, किक करने, टाइम आउट करने या मैसेज हटाने से पहले उनके लिए दो-फ़ैक्टर ऑथेंटिकेशन ज़रूरी करें।';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'मॉडरेशन ऐक्शन के लिए 2FA ज़रूरी करें';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'यह सेटिंग बदलने के लिए अपने अकाउंट पर 2FA चालू करें';

  @override
  String get guildSettingsEmojiSearchHint => 'इमोजी खोजें';

  @override
  String get guildSettingsEmojiUploadTitle => 'इमोजी अपलोड करें';

  @override
  String get guildSettingsEmojiSlotsTitle => 'इमोजी स्लॉट';

  @override
  String get guildSettingsEmojiDropZone =>
      'इमोजी फ़ाइलों को यहां खींचें और छोड़ें';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'इमोजी लोड नहीं हो पाए। बाद में फिर से कोशिश करें।';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'आपकी खोज से मेल खाने वाले कोई इमोजी नहीं मिले।';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'आप इमोजी की अधिकतम संख्या तक पहुँच गए हैं। जगह बनाने के लिए कुछ मौजूदा इमोजी हटाएँ।';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'इमोजी के नाम में कम से कम 2 वर्ण होने चाहिए और इनमें अक्षर, अंक और अंडरस्कोर इस्तेमाल हो सकते हैं। इमोजी $maxSize से छोटे होने चाहिए। स्टैटिक इमेज अपने आप 128x128 पिक्सल के कर दिए जाते हैं और कंप्रेस हो जाते हैं। एनिमेटेड इमोजी और SVG पहले से ही सीमा के भीतर होने चाहिए।';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => 'कुछ इमोजी जोड़े नहीं जा सके';

  @override
  String get guildSettingsEmojiRenameTitle => 'इमोजी का नाम बदलें';

  @override
  String get guildSettingsEmojiRenameHint => '2-32 अक्षर, संख्याएं, अंडरस्कोर।';

  @override
  String get guildSettingsEmojiColumnName => 'नाम';

  @override
  String get guildSettingsEmojiColumnUploader => 'अपलोड करने वाला';

  @override
  String get guildSettingsEmojiDeleteTitle => 'इमोजी मिटाएँ';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'क्या आप :$name: हटाना चाहते हैं? इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'इस इमोजी को स्टोरेज और CDN से हटाएँ';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'इमोजी का नाम कम से कम 2 वर्णों का होना चाहिए';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'इमोजी का नाम ज़्यादा से ज़्यादा 32 वर्णों का होना चाहिए';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'अमान्य इमोजी नाम';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'इस इमोजी का नाम नहीं बदला जा सका';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'यह इमोजी मिटाया नहीं जा सका';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'दूसरों को अपने इमोजी क्लोन करने दें';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'चालू होने पर, दूसरे समुदायों के सदस्य आपके कस्टम इमोजी पर इन-ऐप वन-क्लिक \"क्लोन\" शॉर्टकट का इस्तेमाल कर सकते हैं। इससे उन्हें इमेज सेव करने और उसे खुद अपलोड करने से नहीं रोका जा सकता।';

  @override
  String get guildSettingsCloneStickerTitle =>
      'दूसरों को अपने स्टिकर क्लोन करने दें';

  @override
  String get guildSettingsCloneStickerDescription =>
      'चालू होने पर, दूसरे समुदायों के सदस्य आपके कस्टम स्टिकर पर इन-ऐप वन-क्लिक \"क्लोन\" शॉर्टकट का उपयोग कर सकते हैं। यह उन्हें इमेज सेव करने और उसे खुद अपलोड करने से नहीं रोकता है।';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'केवल \"$permission\" अनुमति वाले सदस्य ही इसे बदल सकते हैं।';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'इमोजी क्लोनिंग अपडेट नहीं की जा सकी';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'स्टिकर क्लोनिंग अपडेट नहीं की जा सकी';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'गैर-एनिमेटेड इमोजी ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'एनिमेटेड इमोजी ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'स्टिकर खोजें';

  @override
  String get guildSettingsStickerSlotsTitle => 'स्टिकर स्लॉट';

  @override
  String get guildSettingsStickerUploadTitle => 'स्टिकर अपलोड करें';

  @override
  String get guildSettingsStickerDropZone =>
      'यहां एक स्टिकर फ़ाइल खींचें और छोड़ें (एक बार में एक)';

  @override
  String get guildSettingsStickerDensity => 'स्टिकर घनत्व';

  @override
  String get guildSettingsStickerDensityCozy => 'आरामदायक';

  @override
  String get guildSettingsStickerDensityCompact => 'कॉम्पैक्ट';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'स्टिकर लोड नहीं हो पाए';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'स्टिकर लोड करने में समस्या हुई। फिर से कोशिश करें।';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'आपकी खोज से मेल खाने वाले कोई स्टिकर नहीं मिले।';

  @override
  String get guildSettingsStickerSlotsFull =>
      'आप स्टिकर की अधिकतम संख्या तक पहुँच गए हैं। जगह बनाने के लिए कुछ मौजूदा स्टिकर हटाएँ।';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'स्टिकर 320x320 पिक्सल पर सेव होते हैं और $maxSize से कम के होने चाहिए। स्टैटिक इमेज का आकार अपने आप बदला और कंप्रेस किया जाता है। एनिमेटेड स्टिकर और SVG पहले से ही सीमा के भीतर होने चाहिए।';
  }

  @override
  String get guildSettingsStickerAddTitle => 'स्टिकर जोड़ें';

  @override
  String get guildSettingsStickerEditTitle => 'स्टिकर एडिट करें';

  @override
  String get guildSettingsStickerNameLabel => 'नाम';

  @override
  String get guildSettingsStickerNameHint => 'मेरा शानदार स्टिकर';

  @override
  String get guildSettingsStickerDescriptionLabel => 'विवरण';

  @override
  String get guildSettingsStickerDescriptionHint => 'स्टिकर का वर्णन करें';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'टैग ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'टैग जोड़ें';

  @override
  String get guildSettingsStickerTagAdd => 'जोड़ें';

  @override
  String get guildSettingsStickerNameRequired => 'नाम ज़रूरी है';

  @override
  String get guildSettingsStickerNameTooShort =>
      'नाम कम से कम 2 वर्णों का होना चाहिए';

  @override
  String get guildSettingsStickerNameTooLong =>
      'नाम 30 अक्षरों या उससे कम का होना चाहिए';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'विवरण 500 वर्णों या उससे कम का होना चाहिए';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'यह स्टिकर नहीं बनाया जा सका';

  @override
  String get guildSettingsStickerDeleteTitle => 'स्टिकर मिटाएँ';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '\"$name\" को हटा दें? इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'इस स्टिकर को स्टोरेज और CDN से हटाएँ';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'इस स्टिकर को डिलीट नहीं किया जा सका';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'वेबहुक बनाने के लिए, $channelSettingsPath खोलें। आप यहां सभी मौजूदा वेबहुक को संपादित और व्यवस्थित कर सकते हैं।';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'बैन किए गए यूज़र';

  @override
  String get guildSettingsInvitesTableInviter => 'आमंत्रित करने वाला';

  @override
  String get guildSettingsInvitesTableChannel => 'चैनल';

  @override
  String get guildSettingsInvitesTableCode => 'कोड';

  @override
  String get guildSettingsInvitesTableUses => 'उपयोग की संख्या';

  @override
  String get guildSettingsInvitesTableCreated => 'बनाया गया';

  @override
  String get guildSettingsInvitesTableExpires => 'समाप्त होगा';

  @override
  String get guildSettingsAuditLogFilterUser => 'यूज़र के अनुसार फ़िल्टर करें';

  @override
  String get guildSettingsAuditLogFilterAction =>
      'कार्रवाई के अनुसार फ़िल्टर करें';

  @override
  String get createDm => 'DM बनाएँ';

  @override
  String get createGroupDm => 'ग्रुप DM बनाएँ';

  @override
  String get createDmNewMessage => 'नया मैसेज';

  @override
  String get createDmSelectFriends => 'दोस्त चुनें';

  @override
  String get createDmChooseFriendsSubtitle =>
      'मैसेज करने के लिए दोस्तों को चुनें।';

  @override
  String get createDmSearchFriends => 'दोस्त खोजें';

  @override
  String get createDmNoFriendsFound => 'कोई दोस्त नहीं मिला';

  @override
  String get createDmNoFriendsYet => 'आपके अभी तक कोई दोस्त नहीं हैं';

  @override
  String get createDmClaimToStartDms =>
      'DM शुरू करने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get createDmVerifyToStartDms =>
      'DM शुरू करने के लिए अपना ईमेल वेरिफ़ाई करें।';

  @override
  String get createDmVerifyYourEmail => 'अपना ईमेल वेरिफ़ाई करें';

  @override
  String get createDmNewGroup => 'नया ग्रुप';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userName के साथ एक नया ग्रुप बनाएँ';
  }

  @override
  String get createDmConfirmNewGroup => 'नए ग्रुप की पुष्टि करें';

  @override
  String get createDmCreateNewGroup => 'नया ग्रुप बनाएँ';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName हटाएँ';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'इन यूज़र के साथ आपका पहले से एक ग्रुप है। क्या आप सच में नया ग्रुप बनाना चाहते हैं? वो भी ठीक है!';

  @override
  String get createDmNoActivityYet => 'अभी कोई गतिविधि नहीं';

  @override
  String get createDmSomeUsersCantBeAdded => 'कुछ यूज़र को जोड़ा नहीं जा सकता';

  @override
  String get createDmCreateWithoutThem => 'उनके बिना बनाएँ';

  @override
  String get createDmUnaddableIntro =>
      'इन लोगों को इस ग्रुप DM में नहीं जोड़ा जा सकता:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'शेष $count प्राप्तकर्ता(ओं) के साथ समूह DM बनाएं और बाकी को छोड़ दें?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'ग्रुप DM बनाने के लिए कोई और प्राप्तकर्ता नहीं बचा है।';

  @override
  String get createDmUnaddableUserNotFound => 'यूज़र नहीं मिला';

  @override
  String get createDmUnaddableBlocked => 'आप इस यूज़र को मैसेज नहीं कर सकते';

  @override
  String get createDmUnaddableNotFriends => 'आपकी दोस्त सूची में नहीं हैं';

  @override
  String get createDmUnaddableGroupDisabled =>
      'ग्रुप DM में जोड़े जाने की अनुमति नहीं देते';

  @override
  String get dmListMessagesTitle => 'मैसेज';

  @override
  String get dmListDirectMessagesTitle => 'डायरेक्ट मैसेज';

  @override
  String get dmListFriendsButton => 'दोस्त';

  @override
  String get keybindsSearchShortcuts => 'शॉर्टकट खोजें';

  @override
  String get keybindSectionDefaults => 'डिफ़ॉल्ट';

  @override
  String get keybindSectionMessages => 'मैसेज';

  @override
  String get keybindSectionNavigation => 'नेविगेशन';

  @override
  String get keybindSectionDragAndDrop => 'खींचें और छोड़ें';

  @override
  String get keybindSectionChat => 'चैट';

  @override
  String get keybindSectionVoiceAndVideo => 'वॉइस और वीडियो';

  @override
  String get keybindSectionMisc => 'अन्य';

  @override
  String get keybindActionShowShortcutsList => 'कीबोर्ड शॉर्टकट सूची दिखाएं';

  @override
  String get keybindActionCopyText => 'टेक्स्ट कॉपी करें';

  @override
  String get keybindActionMarkUnread => 'अपठित मार्क करें';

  @override
  String get keybindActionFocusTextarea => 'टेक्स्ट एरिया पर फ़ोकस करें';

  @override
  String get keybindActionSwitchCommunities => 'कम्युनिटी के बीच स्विच करें';

  @override
  String get keybindActionSwitchChannels => 'चैनलों के बीच स्विच करें';

  @override
  String get keybindActionHistoryBack =>
      'देखे गए चैनल की हिस्ट्री में पीछे जाएं';

  @override
  String get keybindActionHistoryForward =>
      'देखे गए चैनल की हिस्ट्री में आगे बढ़ें';

  @override
  String get keybindActionJumpUnreadChannels => 'अपठित चैनलों के बीच जाएं';

  @override
  String get keybindActionJumpMentionChannels =>
      'मेंशन वाले अपठित चैनलों के बीच जाएं';

  @override
  String get keybindActionJumpCurrentCall => 'मौजूदा कॉल पर जाएं';

  @override
  String get keybindActionToggleLastGuildDms =>
      'पिछली कम्युनिटी और DM के बीच टॉगल करें';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'पिछली कम्युनिटी या DM पर स्विच करें';

  @override
  String get keybindActionNextCommunityOrDms =>
      'अगली कम्युनिटी या DM पर स्विच करें';

  @override
  String get keybindActionGoToDms => 'डायरेक्ट मैसेज पर जाएं';

  @override
  String get keybindActionGoToFirstCommunity => 'पहली कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToSecondCommunity => 'दूसरी कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToThirdCommunity => 'तीसरी कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToFourthCommunity => 'चौथी कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToFifthCommunity => 'पांचवीं कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToSixthCommunity => 'छठी कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToSeventhCommunity => 'सातवीं कम्युनिटी पर जाएं';

  @override
  String get keybindActionGoToEighthCommunity => 'आठवीं कम्युनिटी पर जाएं';

  @override
  String get keybindActionToggleQuickSwitcher => 'क्विक स्विचर टॉगल करें';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'कम्युनिटी बनाएँ या उसमें शामिल हों';

  @override
  String get keybindActionStartDragAndDrop => 'खींचकर छोड़ना शुरू करें';

  @override
  String get keybindActionMove => 'ले जाएँ';

  @override
  String get keybindActionDropItem => 'आइटम छोड़ें';

  @override
  String get keybindActionCancel => 'रद्द करें';

  @override
  String get keybindActionMarkCommunityRead =>
      'कम्युनिटी को पढ़ा गया मार्क करें';

  @override
  String get keybindActionMarkChannelRead => 'चैनल को पढ़ा गया मार्क करें';

  @override
  String get keybindActionStartGroupDm => 'ग्रुप DM शुरू करें';

  @override
  String get keybindActionTogglePinnedMessages => 'पिन किए गए मैसेज टॉगल करें';

  @override
  String get keybindActionToggleInbox => 'इनबॉक्स टॉगल करें';

  @override
  String get keybindActionMarkTopInboxRead =>
      'सबसे ऊपर वाले इनबॉक्स चैनल को पढ़ा गया मार्क करें';

  @override
  String get keybindActionMarkAllInboxRead =>
      'सभी इनबॉक्स चैनलों को पढ़ा गया मार्क करें';

  @override
  String get keybindActionToggleMemberList =>
      'सदस्य सूची या वॉइस चैट टॉगल करें';

  @override
  String get keybindActionToggleEmojiPicker => 'इमोजी पिकर टॉगल करें';

  @override
  String get keybindActionToggleGifPicker => 'GIF पिकर टॉगल करें';

  @override
  String get keybindActionToggleStickerPicker => 'स्टिकर पिकर टॉगल करें';

  @override
  String get keybindActionScrollChatUp => 'चैट को ऊपर स्क्रॉल करें';

  @override
  String get keybindActionScrollChatDown => 'चैट को नीचे स्क्रॉल करें';

  @override
  String get keybindActionJumpOldestUnread => 'सबसे पुराने अपठित मैसेज पर जाएं';

  @override
  String get keybindActionFocusComposer => 'टेक्स्ट एरिया पर जाएं';

  @override
  String get keybindActionUploadFile => 'फ़ाइल अपलोड करें';

  @override
  String get keybindActionCopyChannelLink => 'चैनल लिंक कॉपी करें';

  @override
  String get keybindActionSendVoiceMessage => 'वॉइस मैसेज भेजें';

  @override
  String get keybindActionAnswerCall => 'इनकमिंग कॉल का जवाब दें';

  @override
  String get keybindActionDeclineCall => 'इनकमिंग कॉल अस्वीकार करें';

  @override
  String get keybindActionStartDmCall => 'किसी DM या ग्रुप में कॉल शुरू करें';

  @override
  String get keybindActionToggleSoundboard => 'साउंडबोर्ड टॉगल करें';

  @override
  String get keybindActionToggleCompactCallView =>
      'कॉम्पैक्ट कॉल व्यू को बड़ा या छोटा करें';

  @override
  String get keybindActionPushToTalkPriority => 'पुश टू टॉक (प्राथमिकता)';

  @override
  String get keybindActionVoiceActivityPriority => 'वॉइस गतिविधि प्राथमिकता';

  @override
  String get keybindActionOpenHelp => 'सहायता खोलें';

  @override
  String get keybindActionSearchMessages => 'मैसेज खोजें';

  @override
  String get keybindActionOpenContextMenu => 'कॉन्टेक्स्ट मेन्यू खोलें';

  @override
  String get keybindActionOpenSettings => 'अपनी सेटिंग्स खोलें';

  @override
  String get keybindActionOpenThemeStudio => 'थीम स्टूडियो पॉपआउट खोलें';

  @override
  String get keybindActionZoomIn => 'ज़ूम इन करें';

  @override
  String get keybindActionZoomOut => 'ज़ूम आउट करें';

  @override
  String get keybindActionZoomReset => 'ज़ूम रीसेट करें';

  @override
  String get clipboardPasteFailed =>
      'पेस्ट नहीं कर सका। क्लिपबोर्ड खाली था या इस ऐप के लिए ब्लॉक था।';

  @override
  String get homeQuickActionDms => 'DM';

  @override
  String get assistantNeedsLogin => 'पहले Fluxer खोलें और साइन इन करें।';

  @override
  String get assistantNotInVoice => 'आप किसी कॉल में नहीं हैं।';

  @override
  String get assistantNotFound => 'Fluxer उसे ढूंढ नहीं पाया।';

  @override
  String get assistantDmsDisabled => 'इस इंस्टेंस पर डायरेक्ट मैसेज अक्षम हैं।';

  @override
  String get assistantFailed => 'Fluxer उसे पूरा नहीं कर सका।';

  @override
  String get assistantOkMuted => 'माइक म्यूट किया गया।';

  @override
  String get assistantOkUnmuted => 'माइक अनम्यूट किया गया।';

  @override
  String get assistantOkLeftVoice => 'वॉइस चैनल छोड़ दिया।';

  @override
  String get assistantOkJoinedVoice => 'वॉइस चैनल से जुड़ रहे हैं।';

  @override
  String get assistantOkStartedCall => 'कॉल शुरू हो रही है।';

  @override
  String assistantOkStatusSet(String status) {
    return 'स्टेटस $status पर सेट किया गया।';
  }

  @override
  String get assistantOkOpened => 'Fluxer खुल रहा है।';

  @override
  String get assistantOkMessageSent => 'मैसेज भेजा गया।';

  @override
  String get assistantOkCustomStatusSet => 'कस्टम स्टेटस अपडेट किया गया।';

  @override
  String get assistantOkCustomStatusCleared => 'कस्टम स्टेटस हटा दिया गया।';

  @override
  String get guildNavbarAnnouncementChannel => 'घोषणा चैनल';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'अपडेट पोस्ट करें जिन्हें अन्य कम्युनिटी अपने चैनलों में फ़ॉलो कर सकते हैं';

  @override
  String get channelDetailsAnnouncementChannel => 'घोषणा चैनल';

  @override
  String get channelSettingsAnnouncementChannel => 'घोषणा चैनल';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'अन्य कम्युनिटी को इस चैनल को फ़ॉलो करने और आपके द्वारा प्रकाशित की गई सामग्री की प्रतियां प्राप्त करने की अनुमति देता है।';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'घोषणा चैनल बनना बंद करें?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count चैनल इस चैनल को फ़ॉलो करते हैं। इसे टेक्स्ट चैनल में बदलने से वे फ़ॉलो हट जाएँगे।',
      one:
          '1 चैनल इस चैनल को फ़ॉलो करता है। इसे टेक्स्ट चैनल में बदलने से वह फ़ॉलो हट जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'इस चैनल को टेक्स्ट चैनल में बदलने पर इसे फ़ॉलो करने वाले सभी चैनलों का फ़ॉलो हट जाएगा।';

  @override
  String get channelSettingsConvertChannel => 'बदलें';

  @override
  String get channelSettingsConvertFailed => 'इस चैनल को बदला नहीं जा सका';

  @override
  String get channelSettingsChannelHasFollowers =>
      'दूसरे चैनल अभी भी इस चैनल को फ़ॉलो कर रहे हैं। इसे बदलने से पहले उन फ़ॉलो को हटा दें।';

  @override
  String get channelMenuFollow => 'चैनल फ़ॉलो करें';

  @override
  String get channelFollowTitle => 'इस चैनल को फ़ॉलो करें';

  @override
  String get channelFollowBody =>
      'चुनें कि इसके प्रकाशित संदेश कहाँ जाने चाहिए। आप किसी भी समय कम्युनिटी सेटिंग → वेबहुक में अनफ़ॉलो कर सकते हैं।';

  @override
  String get channelFollowCommunity => 'कम्युनिटी';

  @override
  String get channelFollowChannel => 'चैनल';

  @override
  String get channelFollowAgeWarning =>
      'यह एक आयु-प्रतिबंधित चैनल है। अपडेट केवल आयु-प्रतिबंधित चैनलों पर ही जा सकते हैं।';

  @override
  String get channelFollowContentWarning =>
      'इस चैनल पर सामग्री चेतावनी है। अपडेट केवल सामग्री चेतावनी या आयु प्रतिबंध वाले चैनलों पर ही जा सकते हैं।';

  @override
  String get channelFollowHiddenHint =>
      'जिन कम्युनिटी और चैनलों में आप वेबहुक प्रबंधित नहीं कर सकते, वे छिपे हुए हैं।';

  @override
  String get channelFollowEmpty =>
      'आप किसी भी कम्युनिटी में वेबहुक प्रबंधित नहीं कर सकते। इस चैनल को फ़ॉलो करने के लिए किसी एडमिन से पूछें।';

  @override
  String get channelFollowSubmit => 'फ़ॉलो करें';

  @override
  String get channelFollowFailed => 'इस चैनल को फ़ॉलो नहीं कर पाए।';

  @override
  String get channelFollowSuccessTitle => 'अपडेट आ रहे हैं!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceName में प्रकाशित संदेश #$targetName में दिखाई देंगे।';
  }

  @override
  String get channelFollowSuccessDismiss => 'ठीक है!';

  @override
  String get channelFollowBarrier =>
      'अपनी पसंद के चैनल में ये घोषणाएँ पाने के लिए इस चैनल को फ़ॉलो करें।';

  @override
  String get channelHeaderFollow => 'चैनल फ़ॉलो करें';

  @override
  String get chatMessagePublish => 'प्रकाशित करें';

  @override
  String get chatMessagePublished => 'प्रकाशित';

  @override
  String get chatMessagePublishConfirmTitle => 'संदेश प्रकाशित करें?';

  @override
  String get chatMessagePublishConfirmBody =>
      'यह इस चैनल को फ़ॉलो करने वाले हर चैनल को एक कॉपी भेजता है।';

  @override
  String get chatMessagePublishedToast => 'संदेश प्रकाशित';

  @override
  String get chatMessageAlreadyPublished =>
      'यह मैसेज पहले ही प्रकाशित हो चुका है।';

  @override
  String get chatMessagePublishFailedTitle => 'यह संदेश प्रकाशित नहीं हो सका';

  @override
  String get chatMessagePublishFailedBody =>
      'कुछ गलत हो गया। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get chatMessagePublishLimitTitle => 'ज़रा धीरे चलें';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'आप $duration में फिर से प्रकाशित कर सकते हैं।';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'आप बहुत तेज़ी से प्रकाशित कर रहे हैं। कुछ देर में फिर से कोशिश करें।';

  @override
  String get chatMessageDeletePublished =>
      'यह उन चैनलों को भेजी गई कॉपियों को भी हटा देता है जो इस चैनल को फ़ॉलो कर रहे थे।';

  @override
  String get chatMessageEditPublishedTitle => 'प्रकाशित संदेश संपादित करें?';

  @override
  String get chatMessageEditPublishedBody =>
      'यह उन कॉपी को अपडेट करता है जो इस चैनल को फ़ॉलो करने वाले चैनलों को भेजी गई थीं।';

  @override
  String get chatMessageEditPublishedSave => 'सेव करें';

  @override
  String get chatMessageEditLimitTitle => 'ज़रा धीरे चलें';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'आप इस प्रकाशित मैसेज को $duration में फिर से एडिट कर सकते हैं।';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'आप इस प्रकाशित संदेश को बहुत तेज़ी से संपादित कर रहे हैं। कुछ देर में फिर से प्रयास करें।';

  @override
  String get chatMessageOriginalDeleted => '[मूल संदेश हटा दिया गया]';

  @override
  String get userTagCommunity => 'कम्युनिटी';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username ने इस चैनल को $source फ़ॉलो करने के लिए सेट किया। वहाँ प्रकाशित मैसेज यहाँ दिखाई देंगे।';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username ने इस चैनल को $source फ़ॉलो करने के लिए सेट किया।';
  }

  @override
  String get publishNudgeNotSent => 'अभी तक फ़ॉलोअर्स को नहीं भेजा गया।';

  @override
  String get publishNudgeHideForever => 'दोबारा न दिखाएँ';

  @override
  String get publishNudgeDismiss => 'खारिज करें';

  @override
  String get channelSettingsFollowedChannels => 'फ़ॉलो किए गए चैनल';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'घोषणा चैनल जिन्हें यह चैनल फ़ॉलो करता है। कॉपी प्राप्त करना बंद करने के लिए अनफ़ॉलो करें।';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'इस कम्युनिटी के चैनलों द्वारा फ़ॉलो किए गए घोषणा चैनल।';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return '$guildName से #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'अपडेट रोक दिए गए हैं क्योंकि स्रोत चैनल अब उपलब्ध नहीं है।';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'क्या आप $name को अनफ़ॉलो करना चाहते हैं?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'यह चैनल उस घोषणा चैनल से कॉपी प्राप्त करना बंद कर देगा।';

  @override
  String get channelSettingsUnfollow => 'अनफ़ॉलो';

  @override
  String get crosspostCommunityTitle => 'कम्युनिटी';

  @override
  String get crosspostGoToCommunity => 'कम्युनिटी पर जाएं';

  @override
  String get crosspostJoinCommunity => 'कम्युनिटी में शामिल हों';

  @override
  String get crosspostSourceFailed =>
      'इस कम्युनिटी को लोड नहीं किया जा सका। थोड़ी देर में फिर से प्रयास करें।';

  @override
  String crosspostMembers(int count) {
    return '$count सदस्य';
  }

  @override
  String crosspostOnline(int count) {
    return '$count ऑनलाइन';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '1 सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'असमर्थित चैनल प्रकार';

  @override
  String get channelUnsupportedBody =>
      'ऐप का यह वर्शन इस चैनल प्रकार का समर्थन नहीं करता है।';

  @override
  String get channelDetailsUnsupportedChannel => 'असमर्थित चैनल';

  @override
  String get forumChannelTypeForum => 'फ़ोरम';

  @override
  String get forumChannelTypeForumDescription =>
      'विषय और टैग के अनुसार व्यवस्थित पोस्ट';

  @override
  String get forumChannelTypeMedia => 'मीडिया';

  @override
  String get forumChannelTypeMediaDescription =>
      'इमेज और वीडियो पर आधारित पोस्ट';

  @override
  String get forumNewPost => 'नई पोस्ट';

  @override
  String get forumNewMediaPost => 'नई मीडिया पोस्ट';

  @override
  String get forumSearchPosts => 'पोस्ट खोजें';

  @override
  String get forumViewOptions => 'सॉर्ट और व्यू';

  @override
  String get forumSearchIndexing =>
      'इस कम्युनिटी के लिए खोज अभी तैयार हो रही है। तैयार होते ही पोस्ट यहाँ दिखेंगी।';

  @override
  String get forumNoPosts => 'अभी तक कोई पोस्ट नहीं है';

  @override
  String get forumNoPostsHint =>
      'यहाँ बातचीत शुरू करने वाले पहले व्यक्ति बनें।';

  @override
  String get forumNoSearchResults => 'कोई पोस्ट आपकी खोज से मेल नहीं खाती';

  @override
  String get forumNoSearchResultsHint =>
      'अलग शब्द आज़माएँ या टैग फ़िल्टर साफ़ करें।';

  @override
  String get forumCreateFirstPost => 'पहली पोस्ट बनाएँ';

  @override
  String get forumOlderPosts => 'पुरानी पोस्ट';

  @override
  String get forumPostsLoadFailed => 'पोस्ट लोड नहीं हो सकीं।';

  @override
  String get forumRetry => 'फिर से कोशिश करें';

  @override
  String get forumPostPinned => 'पिन किया हुआ';

  @override
  String get forumPostLocked => 'लॉक है';

  @override
  String get forumPostArchived => 'आर्काइव है';

  @override
  String get forumPostNewBadge => 'नया';

  @override
  String get forumPostStarterDeleted => 'मूल मैसेज डिलीट कर दिया गया था।';

  @override
  String get forumPostBlockedAuthor =>
      'आपके ब्लॉक किए गए किसी व्यक्ति की पोस्ट';

  @override
  String get threadBlockedAuthor => 'आपके ब्लॉक किए गए किसी व्यक्ति का थ्रेड';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नए संदेश',
      one: '$count नया संदेश',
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
  String get forumPostReact => 'डिफ़ॉल्ट रिएक्शन जोड़ें';

  @override
  String get forumOpenPost => 'पोस्ट खोलें';

  @override
  String get forumEditTags => 'टैग एडिट करें';

  @override
  String get forumSaveTags => 'टैग सेव करें';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ज़्यादा से ज़्यादा $count टैग चुनें।',
      one: 'ज़्यादा से ज़्यादा 1 टैग चुनें।',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'पोस्ट पिन करें';

  @override
  String get forumUnpinPost => 'पोस्ट को अनपिन करें';

  @override
  String get forumMarkPostRead => 'पढ़ा गया मार्क करें';

  @override
  String get forumReportPost => 'पोस्ट की रिपोर्ट करें';

  @override
  String get forumCopyPostLink => 'लिंक कॉपी करें';

  @override
  String get forumPostGuidelines => 'पोस्ट गाइडलाइन';

  @override
  String get forumGuidelinesPlaceholder =>
      'लोगों को बताएँ कि यहाँ क्या पोस्ट करना है और कैसे पोस्ट करना है।';

  @override
  String get forumPostTitle => 'शीर्षक';

  @override
  String get forumPostMessage => 'मैसेज';

  @override
  String get forumPostMessagePlaceholder => 'अपनी पोस्ट का पहला मैसेज लिखें';

  @override
  String get forumPostMediaPlaceholder => 'कैप्शन जोड़ें';

  @override
  String get forumPostTags => 'टैग';

  @override
  String get forumPostTagsRequired => 'टैग (ज़रूरी)';

  @override
  String get forumPostAddMedia => 'मीडिया जोड़ें';

  @override
  String get forumPostAddFile => 'फ़ाइल जोड़ें';

  @override
  String get forumPostRemoveAttachment => 'अटैचमेंट हटाएँ';

  @override
  String get forumPostSubmit => 'पोस्ट करें';

  @override
  String get forumPostTitleRequired => 'अपनी पोस्ट को एक शीर्षक दें।';

  @override
  String get forumPostMediaRequired =>
      'यहाँ पोस्ट करने के लिए कम से कम एक इमेज या वीडियो जोड़ें।';

  @override
  String get forumPostContentRequired => 'कोई मैसेज लिखें या फ़ाइल जोड़ें।';

  @override
  String get forumSortLatestActivity => 'हाल ही में सक्रिय';

  @override
  String get forumSortCreationTime => 'पोस्ट की तारीख';

  @override
  String get forumLayoutList => 'लिस्ट व्यू';

  @override
  String get forumLayoutGallery => 'गैलरी व्यू';

  @override
  String get forumNewPostsUnread => 'नई पोस्ट पर अपठित दिखाएँ';

  @override
  String get forumNewPostsUnreadDescription =>
      'जब कोई पोस्ट बनाए, तो इस चैनल को अपठित मार्क करें।';

  @override
  String get forumPostSlowmode => 'पोस्ट स्लोमोड';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'पोस्ट बनाने के बीच इंतज़ार करें। \"$bypassSlowmodePermissionLabel\" वाले लोग इसे बायपास कर सकते हैं।';
  }

  @override
  String get forumMessageSlowmode => 'पोस्ट में मैसेज स्लोमोड';

  @override
  String get forumMessageSlowmodeDescription =>
      'नई पोस्ट में मैसेज पर लागू होने वाला स्लोमोड।';

  @override
  String get forumDefaultAutoArchive => 'निष्क्रियता के बाद छिपाएँ';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'इतने समय तक कोई गतिविधि न होने पर नई पोस्ट आर्काइव हो जाती हैं।';

  @override
  String get forumDefaultReaction => 'डिफ़ॉल्ट रिएक्शन';

  @override
  String get forumSetDefaultReaction => 'एक इमोजी चुनें';

  @override
  String get forumChangeDefaultReaction => 'बदलें';

  @override
  String get forumRemoveDefaultReaction => 'हटाएँ';

  @override
  String get forumDefaultSortOrder => 'डिफ़ॉल्ट सॉर्ट ऑर्डर';

  @override
  String get forumDefaultLayout => 'डिफ़ॉल्ट लेआउट';

  @override
  String get forumTagMatchSetting => 'टैग फ़िल्टर';

  @override
  String get forumTagMatchSome => 'चुने गए किसी भी टैग से मेल खाए';

  @override
  String get forumTagMatchAll => 'चुने गए सभी टैग से मेल खाए';

  @override
  String get forumRequireTag => 'टैग ज़रूरी करें';

  @override
  String get forumRequireTagDescription =>
      'पोस्ट बनाते समय लोगों को कम से कम एक टैग चुनना होगा।';

  @override
  String get forumHideMediaDownloads => 'मीडिया डाउनलोड विकल्प छिपाएँ';

  @override
  String get forumHideMediaDownloadsDescription =>
      'पोस्ट में इमेज और वीडियो के लिए डाउनलोड, ब्राउज़र में खोलें और लिंक कॉपी करें विकल्प छिपाएँ।';

  @override
  String forumTagsTitle(int count, int max) {
    return 'टैग ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'टैग से लोग पोस्ट ढूंढ और फ़िल्टर कर सकते हैं। मॉडरेटेड टैग सिर्फ़ मॉडरेटर ही लगा सकते हैं।';

  @override
  String get forumCreateTag => 'टैग बनाएँ';

  @override
  String get forumEditTag => 'टैग एडिट करें';

  @override
  String get forumSaveTag => 'टैग सेव करें';

  @override
  String get forumDeleteTag => 'टैग मिटाएँ';

  @override
  String get forumTagName => 'टैग का नाम';

  @override
  String get forumTagEmoji => 'इमोजी';

  @override
  String get forumTagRemoveEmoji => 'इमोजी हटाएँ';

  @override
  String get forumTagModerated => 'सिर्फ़ मॉडरेटर लगा सकते हैं';

  @override
  String get forumTagModeratedDescription =>
      'सिर्फ़ वे सदस्य जो थ्रेड प्रबंधित कर सकते हैं, इस टैग को लगा या हटा सकते हैं।';

  @override
  String get forumTagModeratedBadge => 'मॉडरेटेड';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'आप $seconds सेकंड में फिर से पोस्ट कर सकते हैं।',
      one: 'आप 1 सेकंड में फिर से पोस्ट कर सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P मोड में शुरू करें?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'ऑडियो और वीडियो प्रतिभागियों के बीच सीधे जाते हैं, जिससे लेटेंसी कम होती है। दूसरे प्रतिभागी आपका IP एड्रेस देख सकते हैं। ज़्यादा से ज़्यादा $maxParticipants लोग हिस्सा ले सकते हैं। जो सीधे कनेक्ट नहीं कर पाता, वह तब तक हिस्सा नहीं ले सकता जब तक कोई स्टैंडर्ड कॉल पर स्विच न करे।';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P मोड में शुरू करें';

  @override
  String get voiceP2pStartStandard => 'स्टैंडर्ड कॉल शुरू करें';

  @override
  String get voiceP2pJoinTitle => 'P2P कॉल में शामिल हों?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'यह कॉल प्रतिभागियों को सीधे कनेक्ट करती है। दूसरे प्रतिभागी आपका IP एड्रेस देख सकते हैं। ज़्यादा से ज़्यादा $maxParticipants लोग हिस्सा ले सकते हैं। अगर आप सीधे कनेक्ट नहीं कर पाते, तो आप तब तक हिस्सा नहीं ले सकते जब तक कोई स्टैंडर्ड कॉल पर स्विच न करे।';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'इस चैनल में सिर्फ़ P2P कॉल की अनुमति है। प्रतिभागी सीधे कनेक्ट होते हैं और आपका IP एड्रेस देख सकते हैं। ज़्यादा से ज़्यादा $maxParticipants लोग हिस्सा ले सकते हैं। अगर आप सीधे कनेक्ट नहीं कर पाते, तो आप हिस्सा नहीं ले सकते।';
  }

  @override
  String get voiceP2pJoinConfirm => 'शामिल हों';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'दोबारा न पूछें, हमेशा सहमति दें';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'P2P कॉल में शामिल होने के लिए हमेशा सहमति दें';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'बिना पूछे P2P कॉल में शामिल हों। दूसरे प्रतिभागी आपका IP एड्रेस देख सकते हैं।';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'सीधा कनेक्शन। मीडिया प्रतिभागियों के बीच एन्क्रिप्टेड है।';

  @override
  String get voiceP2pSwitchToStandard => 'स्टैंडर्ड कॉल पर स्विच करें';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'कॉल में मौजूद सभी लोग सर्वर के ज़रिए स्टैंडर्ड कॉल पर चले जाते हैं।';

  @override
  String get voiceP2pPeerFailedDescription =>
      'सीधा कनेक्शन नहीं बन सका। कॉल छोड़ें या सभी को स्टैंडर्ड कॉल पर स्विच करें।';

  @override
  String get voiceP2pUnavailableError => 'अभी P2P कॉल उपलब्ध नहीं हैं।';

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
      'यह P2P कॉल है और इसमें शामिल होने के लिए आपकी सहमति ज़रूरी है।';

  @override
  String get voiceChannelFullError => 'यह कॉल भर चुकी है।';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P कॉल में इस डिवाइस से स्क्रीन शेयर करना उपलब्ध नहीं है।';

  @override
  String get channelMenuJoinP2p => 'P2P कॉल शुरू करें';

  @override
  String get channelSettingsRtcP2pLabel => 'सिर्फ़ P2P कॉल';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'प्रतिभागी सीधे कनेक्ट होते हैं और एक-दूसरे का IP एड्रेस देख सकते हैं। शामिल होने से पहले सभी को सहमति देनी होगी। ज़्यादा से ज़्यादा $maxParticipants लोग हिस्सा ले सकते हैं।';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name से सीधे कनेक्ट नहीं हो सका';
  }

  @override
  String get favoritesRenameCategory => 'श्रेणी का नाम बदलें';

  @override
  String get friendAcceptFailedTitle =>
      'फ्रेंड रिक्वेस्ट स्वीकार नहीं की जा सकी';

  @override
  String get friendAcceptUnavailable =>
      'वह फ्रेंड रिक्वेस्ट अब उपलब्ध नहीं है। रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get friendAcceptClaimToAccept =>
      'फ्रेंड रिक्वेस्ट स्वीकार करने के लिए साइन अप पूरा करें।';

  @override
  String get friendAcceptFailedMessage =>
      'फ्रेंड रिक्वेस्ट स्वीकार नहीं की जा सकी। फिर से कोशिश करें।';

  @override
  String get friendCancelFailedTitle => 'फ्रेंड रिक्वेस्ट रद्द नहीं की जा सकी';

  @override
  String get friendIgnoreFailedTitle =>
      'फ्रेंड रिक्वेस्ट को अनदेखा नहीं किया जा सका';

  @override
  String get friendIgnoreFailedMessage =>
      'फ्रेंड रिक्वेस्ट को अनदेखा नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String get friendRemoveFailedTitle => 'दोस्त को हटाया नहीं जा सका';

  @override
  String get friendRemoveFailedMessage =>
      'इस दोस्त को हटाया नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get userBlockFailedTitle => 'यूज़र को ब्लॉक नहीं किया जा सका';

  @override
  String get userBlockSystemAccount => 'इस अकाउंट को ब्लॉक नहीं किया जा सकता।';

  @override
  String get userBlockFailedMessage =>
      'इस यूज़र को ब्लॉक नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String get userUnblockFailedTitle => 'यूज़र को अनब्लॉक नहीं किया जा सका';

  @override
  String get userUnblockFailedMessage =>
      'इस यूज़र को अनब्लॉक नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'क्या आप $userName को भेजी गई अपनी फ्रेंड रिक्वेस्ट रद्द करना चाहते हैं?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'कुछ गड़बड़ हो गई';

  @override
  String get errorUnexpectedTryAgain =>
      'कोई अनपेक्षित गड़बड़ी हुई। फिर से कोशिश करें।';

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
  String get errorMessagingPausedTitle => 'मैसेजिंग अभी रुकी हुई है';

  @override
  String get errorMessagingPausedMessage =>
      'आपके अकाउंट पर मैसेजिंग अभी रुकी हुई है। आगे बढ़ने के लिए अपना ईमेल देखें, बस एक आसान स्टेप पूरा करना है।';

  @override
  String get errorFeatureDisabledTitle => 'सुविधा अस्थायी रूप से बंद है';

  @override
  String get errorFeatureDisabledMessage =>
      'यह सुविधा रोकी गई है। बाद में फिर से कोशिश करें।';

  @override
  String get dmErrorStartConversationTitle => 'यह बातचीत शुरू नहीं की जा सकी';

  @override
  String get dmErrorCannotMessageMessage =>
      'हो सकता है कि वे आपसे मैसेज स्वीकार न कर रहे हों या अब आप किसी कम्युनिटी में साथ न हों।';

  @override
  String get dmErrorUnknownUserMessage =>
      'यह यूज़र अब मौजूद नहीं है। रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get dmErrorClaimMessage =>
      'डायरेक्ट मैसेज शुरू करने से पहले आपको अपना अकाउंट क्लेम करना होगा।';

  @override
  String get dmErrorVerifyEmailMessage =>
      'डायरेक्ट मैसेज शुरू करने से पहले आपको अपना ईमेल पता वेरिफ़ाई करना होगा।';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'इस ग्रुप में बहुत ज़्यादा लोग हैं';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'आपने ग्रुप DM की अनुमत संख्या से ज़्यादा लोगों को जोड़ दिया है। कुछ लोगों को हटाएँ और फिर से कोशिश करें।';

  @override
  String get dmErrorMaxGroupDmsTitle => 'आप ग्रुप DM की सीमा तक पहुँच गए हैं';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'आपके या जिसे आप जोड़ रहे हैं उसके पास पहले से ही अधिकतम ग्रुप DM खुले हैं। किसी एक को छोड़ें और फिर से कोशिश करें।';

  @override
  String get groupDmAddFailedTitle => 'ग्रुप में जोड़ा नहीं जा सका';

  @override
  String get groupDmInviteFailedTitle => 'इनवाइट लिंक नहीं बनाया जा सका';

  @override
  String get dmCloseFailedTitle => 'DM बंद नहीं कर पाए';

  @override
  String get groupDmLeaveFailedTitle => 'ग्रुप नहीं छोड़ पाए';

  @override
  String get inviteJoinFailedTitle => 'कम्युनिटी में शामिल नहीं हो सके';

  @override
  String get inviteErrorPausedMessage =>
      'एडमिन ने इनवाइट रोक दिए हैं। आप अभी शामिल नहीं हो सकते।';

  @override
  String get inviteErrorAtCapacityTitle => 'कम्युनिटी की क्षमता पूरी हो गई';

  @override
  String get inviteErrorAtCapacityMessage =>
      'यह कम्युनिटी अपनी अधिकतम सदस्य संख्या तक पहुँच गई है और अभी नए सदस्यों को स्वीकार नहीं कर रही है।';

  @override
  String get inviteErrorPresenceTitle => 'गेटवे कनेक्शन ज़रूरी है';

  @override
  String get inviteErrorPresenceMessage =>
      'अस्थायी इनवाइट के लिए लाइव कनेक्शन चाहिए। अपना कनेक्शन जांचें और फिर से कोशिश करें।';

  @override
  String get inviteErrorBannedTitle => 'आपको बैन कर दिया गया है';

  @override
  String get inviteErrorBannedMessage =>
      'आपको इस कम्युनिटी से बैन कर दिया गया है और आप इसमें शामिल नहीं हो सकते।';

  @override
  String get inviteErrorIpBannedTitle => 'आपका आईपी बैन है';

  @override
  String get inviteErrorIpBannedMessage =>
      'आपका आईपी पता इस कम्युनिटी से बैन कर दिया गया है और आप इसमें शामिल नहीं हो सकते।';

  @override
  String get inviteErrorClaimTitle => 'अकाउंट वेरिफ़िकेशन ज़रूरी है';

  @override
  String get inviteErrorClaimMessage =>
      'पहले अपने अकाउंट में ईमेल और पासवर्ड जोड़ें।';

  @override
  String get leaveCommunityFailedTitle => 'कम्युनिटी नहीं छोड़ पाए';

  @override
  String get leaveCommunityFailedMessage =>
      'अभी नहीं छोड़ा जा सका। कुछ देर में फिर से कोशिश करें।';

  @override
  String get chatSendFailedTitle => 'आपका मैसेज भेजा नहीं जा सका';

  @override
  String get chatSendFailedMessage => 'अपना मैसेज फिर से भेजने की कोशिश करें।';

  @override
  String get chatSendTooQuickTitle => 'आप बहुत तेज़ी से मैसेज भेज रहे हैं';

  @override
  String get chatRateLimitedMessage =>
      'थोड़ा धीरे — दोबारा कोशिश करने से पहले एक पल रुकें।';

  @override
  String get chatMatureContentTitle => 'वयस्क सामग्री की अनुमति नहीं है';

  @override
  String get chatMatureContentGuildMessage =>
      'यह चैनल वयस्क सामग्री के लिए चिह्नित नहीं है। वयस्क सामग्री सिर्फ़ उन्हीं चैनलों में भेजी जा सकती है जो वयस्क सामग्री के लिए चिह्नित हों। अगर उचित हो, तो इस चैनल को अपडेट करने के लिए किसी मॉडरेटर से कहें।';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'आपने या जिस व्यक्ति को आप मैसेज भेज रहे हैं, उसने डायरेक्ट मैसेज में संवेदनशील मीडिया ब्लॉक करना चुना है। आप दोनों में से कोई भी इसे $settingsPath में बदल सकता है।';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'यह ग्रुप वयस्क सामग्री के लिए चिह्नित नहीं है। अगर ग्रुप के सभी सदस्य 18 वर्ष या उससे अधिक उम्र के हैं, तो ग्रुप का मालिक ग्रुप की सेटिंग में वयस्क सामग्री चालू कर सकता है।';

  @override
  String get chatFileTooLargeTitle => 'फ़ाइल का साइज़ बहुत बड़ा है';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'आप जो फ़ाइलें अपलोड करने की कोशिश कर रहे हैं उनमें से एक या ज़्यादा फ़ाइलों का साइज़, प्रति फ़ाइल $maxSize की अधिकतम साइज़ सीमा से ज़्यादा है।';
  }

  @override
  String get chatHeavyTitle => 'अरे, यह तो बहुत ज़्यादा है';

  @override
  String get chatReactionsHeavyMessage =>
      'यह एक भारी मैसेज है। और रिएक्शन जोड़ने से पहले आपको कुछ रिएक्शन हटाने होंगे।';

  @override
  String get chatReactionTimedOut =>
      'टाइमआउट के दौरान आप नए रिएक्शन नहीं जोड़ सकते।';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें',
      one: '$count फ़ाइल',
    );
    return 'आप एक बार में सिर्फ़ $_temp0 अपलोड कर सकते हैं। कम फ़ाइलों के साथ फिर से कोशिश करें।';
  }

  @override
  String get chatEditTooQuickTitle => 'आप बहुत तेज़ी से मैसेज एडिट कर रहे हैं';

  @override
  String get chatEditFailedMessage =>
      'अपना मैसेज फिर से एडिट करने की कोशिश करें।';

  @override
  String get chatDeleteTooQuickTitle => 'आप बहुत तेज़ी से मैसेज मिटा रहे हैं';

  @override
  String get chatDeleteTooQuickMessage =>
      'और मैसेज डिलीट करने से पहले थोड़ा इंतज़ार करें।';

  @override
  String get chatDeleteFailedTitle => 'वह मैसेज डिलीट नहीं हो सका';

  @override
  String get chatDeleteFailedMessage => 'वह मैसेज फिर से मिटाने की कोशिश करें।';

  @override
  String get chatAttachmentDeleteFailedTitle => 'अटैचमेंट मिटाया नहीं जा सका';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'उस अटैचमेंट को फिर से मिटाने की कोशिश करें।';

  @override
  String get chatAltTextFailedTitle => 'ऑल्ट टेक्स्ट अपडेट नहीं किया जा सका';

  @override
  String get chatAltTextUnknownMessage => 'यह मैसेज अब मौजूद नहीं है।';

  @override
  String get chatAltTextNoPermission => 'आप इस मैसेज को एडिट नहीं कर सकते हैं।';

  @override
  String get chatAltTextUnavailable =>
      'एडिटिंग अस्थायी रूप से अनुपलब्ध है। कृपया बाद में फिर से कोशिश करें।';

  @override
  String get chatAltTextFailedMessage =>
      'ऑल्ट टेक्स्ट अपडेट नहीं किया जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get chatPinFailedTitle => 'मैसेज पिन नहीं हो पाया';

  @override
  String get chatUnpinFailedTitle => 'मैसेज अनपिन नहीं हो पाया';

  @override
  String get chatPinFailedMessage =>
      'कुछ गड़बड़ हो गई। बाद में फिर से कोशिश करें।';

  @override
  String get chatPinBlockedMessage =>
      'आप अभी इस यूज़र के साथ इंटरैक्ट नहीं कर सकते हैं।';

  @override
  String get bookmarkLimitTitle => 'बुकमार्क की सीमा पूरी हो गई';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बुकमार्क',
      one: '$count बुकमार्क',
    );
    return 'आपके पास $_temp0 हो चुके हैं। नया जोड़ने के लिए कोई एक हटाएँ।';
  }

  @override
  String get errorContentBlockedTitle => 'कंटेंट ब्लॉक किया गया';

  @override
  String get errorContentBlockedMessage =>
      'आपकी कार्रवाई पूरी नहीं हो पाई क्योंकि इसे हमारे सुरक्षा सिस्टम ने फ़्लैग किया है। अगर आपको लगता है कि यह गलती से हुआ है, तो कृपया सहायता टीम से संपर्क करें।';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'आपकी कार्रवाई पूरी नहीं हो पाई क्योंकि इसे हमारे सुरक्षा सिस्टम ने फ़्लैग किया है। अगर आपको लगता है कि यह गलती से हुआ है, तो कृपया इस इंस्टेंस के एडमिनिस्ट्रेटर से संपर्क करें।';

  @override
  String get channelDeletedToast => 'चैनल मिटा दिया गया';

  @override
  String get categoryDeletedToast => 'श्रेणी मिटा दी गई';

  @override
  String get channelDeleteNoPermissionTitle => 'आप इसे हटा नहीं सकते';

  @override
  String get channelDeleteNoPermissionChannel =>
      'आपके पास इस चैनल को हटाने की अनुमति नहीं है।';

  @override
  String get channelDeleteNoPermissionCategory =>
      'आपके पास इस श्रेणी को हटाने की अनुमति नहीं है।';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'पहले ही हटा दिया गया है';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'यह चैनल अब मौजूद नहीं है। हो सकता है इसे पहले ही हटा दिया गया हो।';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'यह श्रेणी अब मौजूद नहीं है। हो सकता है इसे पहले ही हटा दिया गया हो।';

  @override
  String get channelDeleteFailedChannelTitle => 'यह चैनल हटाया नहीं जा सका';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'इस श्रेणी को हटाया नहीं जा सका';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'चैनल अनुमतियाँ अपडेट नहीं की जा सकीं';

  @override
  String get channelSettingsSaveFailedTitle => 'चैनल सेटिंग सेव नहीं हो सकी';

  @override
  String get emojiSlotsFullTitle => 'कोई इमोजी स्लॉट उपलब्ध नहीं';

  @override
  String get stickerSlotsFullTitle => 'कोई स्टिकर स्लॉट उपलब्ध नहीं';

  @override
  String get emojiSomeFailedMessage =>
      'इन फ़ाइलों की समीक्षा करें और छोटी या सरल इमेज के साथ फिर से कोशिश करें।';

  @override
  String get emojiNameInvalidCharacters =>
      'इमोजी के नाम में सिर्फ़ अक्षर, संख्याएँ और अंडरस्कोर हो सकते हैं।';

  @override
  String get emojiErrorGoneTitle => 'यह इमोजी अब मौजूद नहीं है';

  @override
  String get emojiRenameGoneMessage =>
      'हो सकता है इसे हटा दिया गया हो। नाम को पहले जैसा कर दिया गया है।';

  @override
  String get emojiRenameNoPermissionTitle => 'आप इस इमोजी का नाम नहीं बदल सकते';

  @override
  String get emojiRenameNoPermissionMessage =>
      'आपके पास इस इमोजी का नाम बदलने की अनुमति नहीं है। नाम को पहले जैसा कर दिया गया है।';

  @override
  String get emojiRenameRateLimitedMessage =>
      'कृपया कुछ देर प्रतीक्षा करें और फिर से नाम बदलने का प्रयास करें।';

  @override
  String get emojiRenameFailedMessage =>
      'नाम पहले जैसा हो गया है। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get emojiDeleteGoneMessage => 'लगता है इसे पहले ही हटा दिया गया था।';

  @override
  String get emojiDeleteNoPermissionTitle => 'आप इस इमोजी को हटा नहीं सकते';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'आपके पास इस इमोजी को हटाने की अनुमति नहीं है।';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'कृपया कुछ देर प्रतीक्षा करें और फिर से हटाने का प्रयास करें।';

  @override
  String get stickerTooLargeTitle => 'स्टिकर बहुत बड़ा है';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'अपलोड सेवा ने इस स्टिकर को $maxSize से बड़ा होने के कारण अस्वीकार कर दिया है। कोई छोटी फ़ाइल, कोई सरल इमेज या कोई छोटा एनिमेशन आज़माएँ।';
  }

  @override
  String get stickerCreateFailedMessage =>
      'इस स्टिकर को तैयार करते समय कुछ गड़बड़ हो गई। कोई दूसरी फ़ाइल आज़माएँ या कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get stickerUpdateFailedTitle => 'यह स्टिकर अपडेट नहीं हो सका';

  @override
  String get moderationTimeoutFailed =>
      'सदस्य को टाइमआउट नहीं किया जा सका। फिर से कोशिश करें।';

  @override
  String get moderationRemoveTimeoutFailed =>
      'टाइमआउट नहीं हटाया जा सका। फिर से कोशिश करें।';

  @override
  String get moderationKickFailed =>
      'सदस्य को किक नहीं कर पाए। फिर से कोशिश करें।';

  @override
  String get moderationBanFailed =>
      'सदस्य को बैन नहीं कर पाए। फिर से कोशिश करें।';

  @override
  String get transferOwnershipFailedTitle => 'स्वामित्व ट्रांसफ़र नहीं हो पाया';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'अभी $username को स्वामित्व ट्रांसफ़र नहीं किया जा सका।';
  }

  @override
  String get revokeBanFailedTitle => 'बैन नहीं हटाया जा सका';

  @override
  String get voiceModerationNoPermissionTitle => 'आप ऐसा नहीं कर सकते';

  @override
  String get voiceModerationNoPermissionMessage =>
      'आपके पास इस सदस्य के लिए ऐसा करने की अनुमति नहीं है।';

  @override
  String get voiceModerationLeftTitle => 'उन्होंने कॉल छोड़ दी';

  @override
  String get voiceModerationLeftMessage =>
      'यह सदस्य अब वॉइस से कनेक्टेड नहीं है।';

  @override
  String get voiceModerationUnknownMemberTitle => 'सदस्य नहीं मिला';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'यह सदस्य अब कम्युनिटी में नहीं है। रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get voiceJoinTimedOut => 'टाइमआउट के दौरान आप शामिल नहीं हो सकते।';

  @override
  String get voiceJoinClaimAccount =>
      'इस वॉइस चैनल से जुड़ने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      '1:1 कॉल शुरू करने या उसमें शामिल होने के लिए अपना अकाउंट क्लेम करें।';

  @override
  String get voiceJoinUserLimit =>
      'इस वॉइस चैनल में यूज़र की संख्या पूरी हो चुकी है। बाद में फिर से कोशिश करें या कोई दूसरा चैनल जॉइन करें।';

  @override
  String get voiceJoinConnectionLimit =>
      'आप इस वॉइस चैनल की कनेक्शन सीमा तक पहुँच गए हैं।';

  @override
  String get voiceJoinChannelUnavailable => 'यह वॉइस चैनल अब उपलब्ध नहीं है।';

  @override
  String get avatarUploadFailedTitle => 'अवतार अपलोड नहीं किया जा सका';

  @override
  String get bannerUploadFailedTitle => 'बैनर अपलोड नहीं किया जा सका';

  @override
  String get animatedImageUseStatic => 'इसके बजाय कोई स्टैटिक इमेज अपलोड करें।';

  @override
  String get passkeyDeleteFailedTitle => 'पासकी मिटाई नहीं जा सकी';

  @override
  String get premiumPaymentsUnavailableTitle => 'भुगतान अनुपलब्ध हैं';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'भुगतान अस्थायी रूप से अनुपलब्ध हैं। कृपया कुछ देर बाद फिर से प्रयास करें।';

  @override
  String get premiumNoSubscriptionTitle => 'कोई सक्रिय सदस्यता नहीं';

  @override
  String get premiumNoSubscriptionMessage =>
      'हमें इस अकाउंट पर कोई सक्रिय सदस्यता नहीं मिली। रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get premiumAlreadyCancelingTitle => 'पहले से रद्द करने के लिए सेट है';

  @override
  String get premiumAlreadyCancelingMessage =>
      'आपकी सदस्यता पहले से ही आपकी बिलिंग अवधि के अंत में रद्द होने के लिए सेट है।';

  @override
  String get premiumNotCancelingTitle => 'सदस्यता रद्द नहीं हो रही है';

  @override
  String get premiumNotCancelingMessage =>
      'आपकी सदस्यता रद्द होने के लिए सेट नहीं है, इसलिए फिर से सक्रिय करने के लिए कुछ भी नहीं है।';

  @override
  String get premiumCancelFailedTitle => 'आपकी सदस्यता रद्द नहीं हो पाई';

  @override
  String get premiumCancelFailedMessage =>
      'आपकी सदस्यता रद्द करते समय कुछ गड़बड़ हो गई। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get premiumReactivateFailedTitle =>
      'आपकी सदस्यता फिर से सक्रिय नहीं की जा सकी';

  @override
  String get premiumReactivateFailedMessage =>
      'आपकी सदस्यता को फिर से सक्रिय करते समय कुछ गड़बड़ हो गई। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get premiumRefundConfirmTitle =>
      'अपनी सबसे हाल की खरीदारी रिफ़ंड करें?';

  @override
  String get premiumRefundConfirmBody =>
      'इससे आपके सबसे हाल के इनवॉइस का रिफंड हो जाता है और उससे जुड़ी कोई भी सदस्यता रद्द हो जाती है। इसके बाद आप 30 दिन तक फिर से खुद रिफंड नहीं ले पाएंगे।';

  @override
  String get premiumRefundConfirm => 'खरीदारी रिफ़ंड करें';

  @override
  String get premiumRefundIssuedToast =>
      'रिफ़ंड जारी कर दिया गया है। इसे दिखने में कुछ कार्यदिवस लग सकते हैं।';

  @override
  String get premiumRefundOutsideWindowTitle => 'रिफ़ंड विंडो के बाहर';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'आपकी हाल की खरीदारी अब रिफ़ंड विंडो के अंदर नहीं है। बिलिंग संबंधी समस्याओं के लिए सहायता से संपर्क करें।';

  @override
  String get premiumRefundCooldownTitle => 'आपने हाल ही में रिफंड किया है';

  @override
  String get premiumRefundCooldownMessage =>
      'आपने हाल ही में सेल्फ़-सर्व रिफ़ंड का इस्तेमाल किया है। कूलडाउन खत्म होने के बाद आप फिर से रिफ़ंड कर सकते हैं।';

  @override
  String get premiumRefundNothingTitle => 'रिफ़ंड के लिए कुछ नहीं';

  @override
  String get premiumRefundNothingMessage =>
      'हमें इस अकाउंट पर रिफ़ंड के लिए हाल की कोई खरीदारी नहीं मिली।';

  @override
  String get premiumRefundFailedTitle =>
      'इस खरीदारी का रिफ़ंड नहीं किया जा सका';

  @override
  String get premiumRefundFailedMessage =>
      'आपका रिफंड जारी करते समय कुछ गड़बड़ हो गई। अगर ऐसा बार-बार होता है, तो सहायता टीम से संपर्क करें।';

  @override
  String get premiumVerifyEmailTitle => 'पहले अपना ईमेल वेरिफ़ाई करें';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName खरीदने से पहले आपको अपना ईमेल वेरिफ़ाई करना होगा।';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'चेकआउट अनुपलब्ध है';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'इस अकाउंट के लिए चेकआउट ब्लॉक कर दिया गया है। अगर आपको मदद चाहिए, तो $supportEmail पर संपर्क करें।';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'इस अकाउंट के लिए चेकआउट ब्लॉक है।';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain से कनेक्ट नहीं हो पा रहा है। अपना इंटरनेट कनेक्शन जाँचें और फिर से कोशिश करें।';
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
