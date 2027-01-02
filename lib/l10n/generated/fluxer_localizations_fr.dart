// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class FluxerLocalizationsFr extends FluxerLocalizations {
  FluxerLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get chatJumpToPresent => 'Aller aux messages récents';

  @override
  String get chatViewingOlderMessages =>
      'Vous consultez des messages plus anciens';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Aller au premier message non lu';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Marquer comme lu';

  @override
  String get chatNewMessagesBarMarkRead => 'Marquer comme lu';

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

    return '$unreadCountString+ nouveaux messages depuis $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nouveaux messages',
      one: '$unreadCount nouveau message',
    );
    return '$_temp0 depuis $compactTime';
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

    return '$unreadCountString+ nouveaux depuis $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nouveaux',
      many: '$unreadCount nouveaux',
      one: '$unreadCount nouveau',
    );
    return '$_temp0 depuis $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Un problème est survenu avec l\'instance.\nCela devrait être résolu dans une seconde !';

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
  String get gatewayReconnectingToast => 'Reconnexion…';

  @override
  String get gatewayReconnectTryAgain => 'Réessayer';

  @override
  String get gatewayConnectedToast => 'Connecté';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Vous êtes hors ligne. Fluxer se reconnectera dès que vous serez de nouveau en ligne.';

  @override
  String get sessionExpiredToast =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Votre compte sera supprimé le $date. Si vous vous connectez avant cette date, la suppression est annulée.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'La suppression de votre compte est programmée. Si vous vous connectez avant la date de suppression, elle est annulée.';

  @override
  String get accountDeletionImmediateNotice =>
      'Nous supprimons votre compte maintenant. Si votre compte a une adresse e-mail, nous vous enverrons un e-mail une fois la suppression terminée.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Nous supprimons votre compte maintenant.';

  @override
  String get accountDisabledNotice =>
      'Votre compte est désactivé. Reconnectez-vous quand vous voulez l\'utiliser.';

  @override
  String splashStartupFailed(String error) {
    return 'Échec du démarrage : $error';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get splashConnectionLost => 'Connexion perdue';

  @override
  String get splashViewOnStatusPage => 'Voir sur la page d\'état';

  @override
  String get splashConnectionIssuesPrompt => 'Problèmes de connexion ?';

  @override
  String get splashStatusPageLink => 'Page d\'état';

  @override
  String get splashReadIncident => 'Lire l\'incident';

  @override
  String get splashIncidentHistory => 'Historique des incidents';

  @override
  String get nagbarLearnMore => 'En savoir plus';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Une maintenance est prévue pour $localizedTime. Durée estimée : $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Maintenance en cours. Durée prévue : $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Maintenance terminée.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Bonjour $displayName, finalisez votre inscription pour éviter de perdre l’accès à votre compte.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Salut $displayName, veuillez vérifier votre adresse e-mail.';
  }

  @override
  String get verificationResendEmail => 'Renvoyer l\'e-mail';

  @override
  String get verificationEmailSent =>
      'E-mail de vérification envoyé. Vérifiez votre boîte de réception.';

  @override
  String get verificationEmailRateLimited =>
      'Vous avez demandé trop d’e-mails de vérification. Veuillez patienter un instant et réessayer.';

  @override
  String get nagbarOpenSettings => 'Ouvrir les réglages';

  @override
  String get systemPermissionSettingsTitle => 'Activer la permission';

  @override
  String get systemPermissionSettingsOpenSettings => 'Ouvrir les réglages';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName n\'a pas accès à votre microphone. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName n\'a pas accès à votre appareil photo. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName n\'a pas accès à votre photothèque. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName n\'a pas l\'autorisation d\'envoyer des notifications. Vous pouvez l\'activer dans les paramètres de votre appareil.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Votre abonnement n\'a pas pu être renouvelé, mais vous avez toujours accès aux avantages de $productName jusqu\'au $graceDate. Agissez maintenant pour ne pas perdre tous vos avantages.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Votre abonnement $productName n\'a pas pu être renouvelé. Vous conservez vos avantages $productName jusqu\'au $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Votre abonnement $productName a expiré. Renouvelez dès maintenant pour conserver vos avantages.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Votre abonnement $productName a expiré.';
  }

  @override
  String get nagbarManageSubscription => 'Gérer l\'abonnement';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Bienvenue sur $productFullName. Découvrez vos avantages $productName et gérez votre abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Voir les fonctionnalités de $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Vous avez un nouveau code cadeau qui vous attend dans votre inventaire.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Vous avez $count nouveaux codes cadeaux dans votre inventaire.';
  }

  @override
  String get nagbarViewGiftInventory => 'Voir l\'inventaire des cadeaux';

  @override
  String get nagbarVisionaryMfa =>
      'Activez l\'authentification à deux facteurs pour protéger votre compte Visionary.';

  @override
  String get nagbarEnableMfa => 'Activer la validation en 2 étapes';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Activez les notifications pour ne manquer aucun message ni aucune mention.';

  @override
  String get nagbarEnableNotifications => 'Activer les notifications';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Veuillez saisir une adresse e-mail valide.';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get logIn => 'Se connecter';

  @override
  String get logInWithPasskey => 'Se connecter avec une clé d\'accès';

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
          'En vous connectant, vous acceptez les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En vous connectant, vous acceptez les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En vous connectant, vous acceptez la <privacy>Politique de confidentialité</privacy>.',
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
    return 'Continuer avec $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Connectez-vous avec le fournisseur d\'authentification unique de votre organisation.';

  @override
  String get failedToStartSso =>
      'Échec du démarrage de l\'authentification unique (SSO)';

  @override
  String get ssoCancelled =>
      'La connexion via authentification unique a été annulée';

  @override
  String preferSso(String provider) {
    return 'Vous préférez utiliser l\'authentification unique ? Continuez avec $provider.';
  }

  @override
  String get needAccountPrompt => 'Besoin d\'un compte ? ';

  @override
  String get register => 'S\'inscrire';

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
  String get orDivider => 'OU';

  @override
  String get cancel => 'Annuler';

  @override
  String get ipAuthCheckEmail => 'Vérifiez votre e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'Nous avons envoyé un lien par e-mail pour autoriser cette connexion. Veuillez ouvrir votre boîte de réception pour $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Connexion perdue';

  @override
  String get ipAuthConnectionLostDescription =>
      'Nous avons perdu la connexion en attendant l\'autorisation. Veuillez réessayer.';

  @override
  String get ipAuthLinkExpired => 'Le lien de connexion a expiré';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ce lien d\'autorisation a expiré. Veuillez vous reconnecter.';

  @override
  String get ipAuthResendEmail => 'Renvoyer l\'e-mail';

  @override
  String get ipAuthResent => 'Renvoyé';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Retour';

  @override
  String get next => 'Suivant';

  @override
  String get create => 'Créer';

  @override
  String get mfaTitle => 'Authentification à deux facteurs';

  @override
  String get mfaChooseMethod => 'Choisissez une méthode de vérification';

  @override
  String get mfaMethodTotp => 'Application d\'authentification';

  @override
  String get mfaMethodWebauthn => 'Clé de sécurité / clé d’accès';

  @override
  String get mfaTotpDescription =>
      'Entrez le code à 6 chiffres de votre application d\'authentification ou l\'un de vos codes de secours.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Essayer une autre méthode';

  @override
  String get mfaPasskeyUnavailable =>
      'Les clés d\'accès de cette instance ne fonctionnent pas dans cette application, et votre compte n\'a aucune autre méthode de vérification. Connectez-vous plutôt sur le web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey =>
      'Essayer plutôt une clé de sécurité / clé d\'accès';

  @override
  String get mfaUseBackupCode => 'Utiliser un code de secours';

  @override
  String get mfaUseAuthenticatorCode =>
      'Utiliser un code de l\'application d\'authentification';

  @override
  String get accountSelectorTitle => 'Choisir un compte';

  @override
  String get accountSelectorDescription =>
      'Sélectionnez un compte pour continuer ou ajoutez-en un autre.';

  @override
  String get accountAdd => 'Ajouter un compte';

  @override
  String get accountRemoveDescription =>
      'Ceci supprimera la session enregistrée pour ce compte.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Se déconnecter de $identifier ?';
  }

  @override
  String get accountExpired => 'Expiré';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Votre session pour $name a expiré. Reconnectez-vous.';
  }

  @override
  String get accountManageTitle => 'Gérer les comptes';

  @override
  String get accountSwitchFailed =>
      'Impossible de changer de compte. Veuillez réessayer.';

  @override
  String get profileTabMenuSwitchAccounts => 'Changer de compte';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Définir le statut';

  @override
  String get statusOnlineStatusSection => 'Statut en ligne';

  @override
  String get statusOnline => 'En ligne';

  @override
  String get statusIdle => 'Inactif';

  @override
  String get statusDnd => 'Ne pas déranger';

  @override
  String get statusInvisible => 'Invisible';

  @override
  String get statusOffline => 'Hors ligne';

  @override
  String get statusUntilIChangeIt => 'Jusqu\'à ce que je le modifie';

  @override
  String get statusDontClear => 'Ne pas effacer';

  @override
  String get statusFor10Seconds => 'Pendant 10 secondes';

  @override
  String get statusClearAfter10Seconds => '10 secondes';

  @override
  String get statusClearAfter15Minutes => '15 minutes';

  @override
  String get statusClearAfter30Minutes => '30 minutes';

  @override
  String get statusClearAfter1Hour => '1 heure';

  @override
  String get statusClearAfter3Hours => '3 heures';

  @override
  String get statusClearAfter4Hours => '4 heures';

  @override
  String get statusClearAfter8Hours => '8 heures';

  @override
  String get statusClearAfter24Hours => '24 heures';

  @override
  String get statusClearAfter3Days => '3 jours';

  @override
  String get statusDndDescription =>
      'Vous ne recevrez pas de notifications sur ordinateur';

  @override
  String get statusInvisibleDescription => 'Vous apparaîtrez hors ligne';

  @override
  String get customStatusSetTitle => 'Définir un statut personnalisé';

  @override
  String get customStatusCurrentHint => 'Statut personnalisé';

  @override
  String get customStatusClear => 'Effacer le statut personnalisé';

  @override
  String get customStatusPlaceholder => 'Quoi de neuf ?';

  @override
  String get customStatusChooseEmoji => 'Choisir un emoji';

  @override
  String get customStatusClearAfter => 'Effacer après';

  @override
  String get customStatusSave => 'Enregistrer';

  @override
  String get accountActive => 'Compte actif';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get suspendedTemporaryTitle => 'Compte suspendu';

  @override
  String get suspendedBannedTitle => 'Compte banni';

  @override
  String get suspendedClosedTitle => 'Compte fermé';

  @override
  String get suspendedWhatHappened => 'Ce qui s\'est passé';

  @override
  String get suspendedWhy => 'Pourquoi';

  @override
  String get suspendedHowWeDecided => 'Comment nous avons décidé';

  @override
  String get suspendedHowToAppeal => 'Comment contester la décision';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Note de notre équipe : $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID de la décision : $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Règle : $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email en indiquant votre nom d\'utilisateur.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email au plus tard le $deadline. Indiquez l\'ID de la décision et votre nom d\'utilisateur. Les contestations sont gratuites, et une personne examine chacune d\'elles.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email au plus tard le $deadline. Si possible, écrivez depuis l\'adresse e-mail de votre compte, et indiquez l\'ID de la décision. Les contestations sont gratuites, et une personne examine chacune d\'elles.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Pour nous demander de supprimer votre compte et vos données, écrivez à $email depuis l\'adresse de votre compte.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Pour nous demander de supprimer votre compte et vos données, écrivez à $email en indiquant votre nom d\'utilisateur.';
  }

  @override
  String get suspendedBackToLogin => 'Retour à la connexion';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordDescription =>
      'Saisissez votre adresse e-mail et nous vous enverrons un lien pour réinitialiser votre mot de passe.';

  @override
  String get forgotPasswordSubmit => 'Envoyer le lien de réinitialisation';

  @override
  String get forgotPasswordSentTitle => 'Vérifiez votre e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'Nous avons envoyé des instructions de réinitialisation de mot de passe à votre adresse e-mail. Veuillez vérifier votre boîte de réception et suivre le lien pour réinitialiser votre mot de passe.';

  @override
  String get forgotPasswordBackToLogin => 'Retour à la connexion';

  @override
  String get resetPasswordTitle => 'Définir un nouveau mot de passe';

  @override
  String get resetPasswordDescription =>
      'Entrez votre nouveau mot de passe ci-dessous pour terminer le processus de réinitialisation.';

  @override
  String get resetPasswordNewPassword => 'Nouveau mot de passe';

  @override
  String get resetPasswordConfirm => 'Confirmer le nouveau mot de passe';

  @override
  String get resetPasswordSubmit => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get recoverAccountTitle => 'Récupérez votre compte';

  @override
  String get recoverAccountDescription =>
      'Entrez votre nom d\'utilisateur et la clé de récupération de votre kit de récupération, puis choisissez un nouveau mot de passe.';

  @override
  String get recoverAccountNoKit =>
      'Pas de kit de récupération ? Demandez à un administrateur de cette instance un lien de réinitialisation de mot de passe.';

  @override
  String get recoveryKitTitle => 'Votre kit de récupération';

  @override
  String get recoveryKitCreatedDescription =>
      'Si vous oubliez votre mot de passe, ce kit est le seul moyen de retrouver l\'accès à votre compte. Conservez-le en lieu sûr, comme dans un gestionnaire de mots de passe ou une copie imprimée.';

  @override
  String get recoveryKitReplacedDescription =>
      'Votre ancien kit de récupération ne fonctionne plus. Conservez celui-ci en lieu sûr.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Votre mot de passe a été réinitialisé. Votre ancien kit de récupération ne fonctionne plus. Conservez ce nouveau kit en lieu sûr.';

  @override
  String get recoveryKitWarning =>
      'Toute personne possédant cette clé peut réinitialiser votre mot de passe. Ne la partagez jamais.';

  @override
  String get recoveryKitKeyLabel => 'Clé de récupération';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit de récupération $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Conservez cette page en lieu sûr. Si vous oubliez votre mot de passe, vous pourrez l\'utiliser pour retrouver l\'accès à votre compte. Toute personne possédant cette clé de récupération pourra réinitialiser votre mot de passe, alors ne la partagez jamais.';

  @override
  String get recoveryKitInstanceLabel => 'Instance';

  @override
  String get recoveryKitCreatedAtLabel => 'Créé';

  @override
  String get recoveryKitQrCaption =>
      'Scannez pour ouvrir la page de récupération avec vos informations préremplies.';

  @override
  String get recoveryKitStepsTitle => 'Comment récupérer votre compte';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Accédez à $recoverUrl ou scannez le code QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Entrez votre nom d\'utilisateur et cette clé de récupération.';

  @override
  String get recoveryKitStepPassword =>
      'Choisissez un nouveau mot de passe. Vous recevrez un nouveau kit de récupération et celui-ci cessera de fonctionner.';

  @override
  String get recoveryKitBackupCodesTitle => 'Codes de secours à deux facteurs';

  @override
  String get recoveryKitBackupCodesNote =>
      'Chaque code fonctionne une fois à la place de votre application d\'authentification.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Impossible de charger vos codes de sauvegarde.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Inclure mes codes de secours d\'authentification à deux facteurs dans l\'image enregistrée';

  @override
  String get recoveryKitCopy => 'Copier';

  @override
  String get recoveryKitCopied => 'Clé de récupération copiée';

  @override
  String get recoveryKitSaveImage => 'Enregistrer l\'image';

  @override
  String get recoveryKitSaved => 'Kit de récupération enregistré';

  @override
  String get recoveryKitSavedToPhotos =>
      'Kit de récupération enregistré dans Photos';

  @override
  String get recoveryKitSaveFailed =>
      'Impossible d\'enregistrer le kit de récupération. Réessaie ou copie plutôt la clé.';

  @override
  String get recoveryKitAcknowledge =>
      'J\'ai rangé ma trousse de secours dans un endroit sûr';

  @override
  String get recoveryKitCreateFailed =>
      'Impossible de créer votre kit de récupération. Vous pourrez en créer un plus tard dans les paramètres de votre compte.';

  @override
  String get recoveryKitSectionTitle => 'Kit de récupération';

  @override
  String get recoveryKitSectionDescription =>
      'Permet de réinitialiser votre mot de passe si vous l\'oubliez.';

  @override
  String get recoveryKitNone =>
      'Vous n\'avez pas encore de kit de récupération';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Créé le $time';
  }

  @override
  String get recoveryKitCreate => 'Créer un kit de récupération';

  @override
  String get recoveryKitCreateNew => 'Créer un nouveau kit';

  @override
  String get recoveryKitReplaceTitle =>
      'Créer un nouveau kit de récupération ?';

  @override
  String get recoveryKitReplaceDescription =>
      'Votre kit actuel cesse de fonctionner dès que le nouveau est créé.';

  @override
  String get recoveryKitReminderTitle => 'Enregistrer une trousse de secours';

  @override
  String get recoveryKitReminderBody =>
      'Votre compte n\'a pas d\'adresse e-mail. Si vous oubliez votre mot de passe, un kit de récupération est le seul moyen de revenir. Cela ne prend qu\'une minute.';

  @override
  String get registerUsernameSignInHint =>
      'Vous vous connectez avec ce nom d\'utilisateur. Choisissez-en un dont vous vous souviendrez.';

  @override
  String get registerUsernameTaken => 'Ce nom d\'utilisateur est déjà pris';

  @override
  String get registerUsernameAvailable =>
      'Ce nom d\'utilisateur est disponible';

  @override
  String get claimAccountUsernameDescription =>
      'Réclamez votre compte en choisissant un nom d\'utilisateur et un mot de passe. Vous vous connecterez avec eux, alors choisissez-en que vous n\'oublierez pas.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Votre compte n\'est pas encore revendiqué. Sans nom d\'utilisateur et mot de passe, vous ne pourrez pas vous connecter depuis d\'autres appareils et vous pourriez perdre l\'accès à votre compte. Revendiquez votre compte maintenant pour le sécuriser.';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerDisplayName => 'Nom affiché (facultatif)';

  @override
  String get registerDisplayNameHint =>
      'Comment les autres devraient-ils vous appeler ?';

  @override
  String get registerUsername => 'Nom d\'utilisateur (facultatif)';

  @override
  String get registerUsernameHint =>
      'Laisser vide pour un nom d\'utilisateur aléatoire';

  @override
  String get registerUsernameTagHint =>
      'Un tag de 4 chiffres sera ajouté automatiquement pour garantir l\'unicité';

  @override
  String get registerDateOfBirth => 'Date de naissance';

  @override
  String get registerDateOfBirthDone => 'Terminé';

  @override
  String get registerDateOfBirthNotSet => 'Non défini';

  @override
  String get registerMonth => 'Mois';

  @override
  String get registerDay => 'Jour';

  @override
  String get registerYear => 'Année';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'J\'accepte les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>',
      'terms': 'J\'accepte les <terms>Conditions d\'utilisation</terms>',
      'other': 'J\'accepte la <privacy>Politique de confidentialité</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'J\'accepte que cette instance ne tolère aucun contenu répréhensible ni aucun utilisateur malveillant, et que ses administrateurs puissent supprimer les contenus et les comptes qui enfreignent ces règles.';

  @override
  String get registerConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get registerSubmit => 'Créer un compte';

  @override
  String get registerHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get registerPendingApproval =>
      'Votre demande de compte est en attente d’approbation. Vous pourrez vous connecter lorsqu’un admin l’aura approuvée.';

  @override
  String get registerClosed =>
      'Les inscriptions sont actuellement fermées. Utilisez un lien d’inscription fourni par un admin pour créer un compte.';

  @override
  String get passkeyNoCredentials =>
      'Aucune clé d\'accès trouvée pour cette application. Connectez-vous avec votre e-mail et votre mot de passe à la place.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Cet appareil n\'a pas de clé d\'accès pour ce compte. Utilisez l\'appareil ou le gestionnaire de mots de passe où vous l\'avez enregistrée.';

  @override
  String get passkeyDeviceNotSupported =>
      'Les clés d\'accès ne sont pas prises en charge sur cet appareil.';

  @override
  String get passkeyDomainNotAssociated =>
      'Les clés d\'accès ne sont pas configurées pour cette application. Connectez-vous avec votre e-mail et votre mot de passe à la place.';

  @override
  String get passkeyTimeout =>
      'L\'authentification par clé d\'accès a expiré. Veuillez réessayer.';

  @override
  String get passkeyFailed =>
      'L\'authentification par clé d\'accès a échoué. Veuillez réessayer.';

  @override
  String get errorUnableToCreateAccount =>
      'Impossible de créer le compte. Veuillez réessayer.';

  @override
  String get errorUnableToSignIn =>
      'Impossible de vous connecter pour le moment. Veuillez réessayer.';

  @override
  String get errorServiceUnavailable =>
      'Cette instance est temporairement indisponible. Veuillez réessayer dans un instant.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Adresse e-mail ou mot de passe invalide.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nom d\'utilisateur ou mot de passe invalide.';

  @override
  String get errorUnableToSendResetLink =>
      'Impossible d\'envoyer le lien de réinitialisation. Veuillez réessayer.';

  @override
  String get errorUnableToResetPassword =>
      'Impossible de réinitialiser le mot de passe. Veuillez réessayer.';

  @override
  String get embedInviteJoin => 'Rejoindre la communauté';

  @override
  String get embedInviteGoTo => 'Aller à la communauté';

  @override
  String embedInviteOnline(String count) {
    return '$count en ligne';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount membres',
      one: '$formattedCount membre',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Invitation inconnue';

  @override
  String get embedInviteUnknownSubtitle =>
      'Essayez de demander une nouvelle invitation.';

  @override
  String get embedInviteUnavailable => 'Invitation non disponible';

  @override
  String get embedInviteJoinGroup => 'Rejoindre le groupe';

  @override
  String get embedInviteAlreadyJoined => 'Déjà membre';

  @override
  String get embedInviteDisabled => 'Invitations désactivées';

  @override
  String get embedInvitePaused =>
      'Les invitations sont suspendues pour cette communauté.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName a détecté une attaque potentielle. Les nouveaux utilisateurs ne peuvent donc pas rejoindre la communauté pour le moment.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Cette communauté a suspendu les invitations. Vous pourrez réessayer plus tard.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName a détecté une attaque potentielle dans cette communauté. Les invitations sont suspendues, de sorte que les nouveaux utilisateurs ne peuvent pas la rejoindre pour le moment.';
  }

  @override
  String get inviteAcceptTitle => 'Vous avez été invité(e) à rejoindre';

  @override
  String get inviteAcceptJoinButton => 'Rejoindre la communauté';

  @override
  String get inviteAcceptGoToButton => 'Aller à la communauté';

  @override
  String get inviteAcceptInvitesPaused => 'Invitations suspendues';

  @override
  String get inviteAcceptNotFoundTitle => 'Invitation invalide';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Cette invitation peut être expirée ou invalide.';

  @override
  String get invalidDeepLinkTitle => 'Impossible d\'ouvrir le lien';

  @override
  String get invalidDeepLinkDescription =>
      'Ce lien est peut-être rompu, disponible uniquement sur le web, ou vous n\'y avez peut-être pas accès. Vérifiez le lien et réessayez.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Aller à l\'accueil';

  @override
  String get inviteAcceptJoinGroupButton => 'Rejoindre le groupe';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Vous avez été invité à rejoindre un message direct de groupe par $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'quelqu\'un';

  @override
  String get mentionUnknownChannel => 'salon-inconnu';

  @override
  String get channelAccessDeniedTitle => 'Accès au salon refusé';

  @override
  String get channelAccessDeniedDescription =>
      'Vous n\'avez pas accès au salon où ce message a été envoyé.';

  @override
  String get messageJumpLinkNoAccess => 'Accès refusé';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Thème partagé';

  @override
  String get embedThemeWebOnly =>
      'Tu peux importer des thèmes uniquement sur le web ou sur ordinateur.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionnaire (à vie $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de $productName',
      one: '1 jour de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines de $productName',
      one: '1 semaine de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois de $productName',
      one: '1 mois de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans de $productName',
      one: '1 an de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'De la part de $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Cliquez pour récupérer votre cadeau !';

  @override
  String get embedGiftAlreadyRedeemed => 'Déjà utilisé';

  @override
  String get embedGiftClaimAccountHelp =>
      'Finalisez votre inscription pour récupérer ce cadeau.';

  @override
  String get embedGiftClaim => 'Récupérer le cadeau';

  @override
  String get embedGiftClaimAccount =>
      'Finaliser l’inscription pour récupérer le cadeau';

  @override
  String get embedGiftUnknownTitle => 'Cadeau inconnu';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ce code cadeau n\'est pas valide ou a déjà été utilisé.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Réclamez votre cadeau pour activer votre abonnement $productName !';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ce cadeau a déjà été récupéré.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Ce cadeau ne peut pas être récupéré dans l\'application iOS. Vous pouvez le récupérer dans l\'application de bureau.';

  @override
  String get giftAcceptMaybeLater => 'Peut-être plus tard';

  @override
  String get giftRedeemedToast => 'Cadeau utilisé !';

  @override
  String get giftRedeemInvalidTitle => 'Code cadeau non valide';

  @override
  String get giftRedeemInvalidMessage =>
      'Ce code est invalide ou déjà utilisé.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Cadeau déjà utilisé';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Ce code a déjà été utilisé.';

  @override
  String get giftRedeemNotFoundTitle => 'Cadeau introuvable';

  @override
  String get giftRedeemNotFoundMessage => 'Ce code n\'existe pas.';

  @override
  String get giftRedeemFailedTitle => 'Échec du remboursement du cadeau';

  @override
  String get giftRedeemFailedMessage =>
      'Impossible d\'utiliser ce cadeau. Veuillez réessayer.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Impossible de recevoir ce cadeau';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Les comptes Visionary ne peuvent pas échanger de cadeaux Plutonium. Copiez le lien pour le partager avec un ami à la place.';

  @override
  String get giftCopyLink => 'Copier le lien cadeau';

  @override
  String get privacySettings => 'Paramètres de confidentialité';

  @override
  String get privacyDirectMessages => 'Messages privés';

  @override
  String get privacyDirectMessagesDescription =>
      'Autoriser les messages directs d\'autres membres de cette communauté';

  @override
  String get privacyBotDirectMessages => 'Messages privés des bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Autoriser les bots de cette communauté à vous envoyer des messages directs';

  @override
  String get privacyMutualDmsDisabled =>
      'Les administrateurs de la communauté ont désactivé la réception de messages directs uniquement des membres mutuels de cette communauté.';

  @override
  String get communityDebug => 'Débogage de la communauté';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get notificationSettings => 'Paramètres de notification';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Désactiver les notifications de $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Masquer une communauté empêche l\'affichage des indicateurs de non lus et des notifications, sauf si vous êtes mentionné';

  @override
  String get notificationCommunitySettings =>
      'Paramètres de notification de la communauté';

  @override
  String get notificationAllMessages => 'Tous les messages';

  @override
  String get notificationOnlyMentions => 'Mentions seulement';

  @override
  String get notificationNothing => 'Aucun';

  @override
  String get notificationSuppressEveryone =>
      'Supprimer les mentions @everyone et @here';

  @override
  String get notificationSuppressRoles =>
      'Supprimer toutes les @mentions de rôle';

  @override
  String get notificationMobilePush => 'Notifications push mobiles';

  @override
  String get notificationOverrides => 'Réglages de notification spécifiques';

  @override
  String get notificationSelectChannel =>
      'Sélectionner un salon ou une catégorie';

  @override
  String get notificationOnlyAtMentions => 'Uniquement les @mentions';

  @override
  String get notificationMuteChannel => 'Désactiver les notifications du salon';

  @override
  String get notificationUnmuteChannel =>
      'Réactiver les notifications du salon';

  @override
  String get notificationUseCategoryDefault =>
      'Utiliser les paramètres par défaut de la catégorie';

  @override
  String get notificationUseCommunityDefault =>
      'Utiliser les paramètres par défaut de la communauté';

  @override
  String get notificationNoCategory => 'Aucune catégorie';

  @override
  String get dmMarkAsRead => 'Marquer comme lu';

  @override
  String get dmMuteConversation => 'Désactiver les notifications du MP';

  @override
  String get dmUnmuteConversation => 'Réactiver les notifications du MP';

  @override
  String get dmPinDm => 'Épingler la conversation privée';

  @override
  String get dmUnpinDm => 'Désépingler la conversation privée';

  @override
  String get dmAlwaysShowInSidebar =>
      'Toujours afficher dans la barre latérale';

  @override
  String get dmRemoveFromAlwaysShown =>
      'Retirer de la liste des affichages permanents';

  @override
  String get dmCloseDm => 'Fermer le MP';

  @override
  String get dmCloseDmConfirmTitle => 'Fermer le MP';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir fermer votre MP avec $username ? Vous pourrez toujours le rouvrir plus tard.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Supprimer vos messages dans cette conversation ?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Tous les messages que vous avez envoyés dans cette conversation seront supprimés définitivement. Cette action est irréversible.';

  @override
  String get dmCopyChannelId => 'Copier l\'identifiant du salon';

  @override
  String get dmChannelIdCopied => 'ID du salon copié';

  @override
  String get dmCopyUserId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get dmUserIdCopied => 'ID utilisateur copié';

  @override
  String get dmViewProfile => 'Voir le profil';

  @override
  String get dmVoiceCall => 'Lancer un appel vocal';

  @override
  String get incomingVoiceCallTitle => 'Appel vocal entrant';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Accepter';

  @override
  String get incomingVoiceCallDecline => 'Refuser';

  @override
  String get incomingVoiceCallLabel => 'Appel entrant';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignorer';

  @override
  String get directVoiceCallNotEligible =>
      'Cet appel ne peut pas être passé pour le moment. Réessayez dans un instant.';

  @override
  String get voiceJoinCallFailed =>
      'Impossible de se connecter à cet appel. Vérifiez votre connexion et réessayez.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Impossible de rejoindre cet appel. Vérifiez votre connexion et réessayez.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Impossible de mettre à jour cet appel sur le serveur. Vérifiez votre connexion et réessayez.';

  @override
  String get dmAddNote => 'Ajouter une note';

  @override
  String get dmEditGroup => 'Modifier le groupe';

  @override
  String get dmInviteToCommunity => 'Inviter dans la communauté';

  @override
  String get dmBlock => 'Bloquer';

  @override
  String get dmLeaveGroup => 'Quitter le groupe';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invitation envoyée pour $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Impossible d\'envoyer l\'invitation. Veuillez réessayer.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Pendant 15 minutes';

  @override
  String get dmMuteFor30Min => 'Pendant 30 minutes';

  @override
  String get dmMuteFor1Hour => 'Pendant 1 heure';

  @override
  String get dmMuteFor3Hours => 'Pendant 3 heures';

  @override
  String get dmMuteFor4Hours => 'Pendant 4 heures';

  @override
  String get dmMuteFor8Hours => 'Pendant 8 heures';

  @override
  String get dmMuteFor24Hours => 'Pendant 24 heures';

  @override
  String get dmMuteFor3Days => 'Pendant 3 jours';

  @override
  String get dmMuteForever => 'Jusqu\'à ce que je le réactive';

  @override
  String get dmPinGroupDm => 'Épingler la conversation de groupe';

  @override
  String get dmUnpinGroupDm => 'Désépingler la conversation de groupe';

  @override
  String get dmUnnamedGroup => 'Groupe sans nom';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Groupe de $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Modifier le surnom de l’ami';

  @override
  String get dmRemoveFriend => 'Supprimer l\'ami';

  @override
  String get dmAddFriend => 'Ajouter un ami';

  @override
  String get dmAcceptFriendRequest => 'Accepter la demande d’ami';

  @override
  String get dmIgnoreFriendRequest => 'Ignorer la demande d\'ami';

  @override
  String get dmFriendRequestSent => 'Demande d\'ami envoyée';

  @override
  String get dmUnblock => 'Débloquer';

  @override
  String get dmDebugUser => 'Déboguer l\'utilisateur';

  @override
  String get dmDebugChannel => 'Déboguer le salon';

  @override
  String get dmDebugCategory => 'Déboguer la catégorie';

  @override
  String get dmPinned => 'MP épinglé';

  @override
  String get dmUnpinned => 'MP désépinglé';

  @override
  String get dmMuted => 'Discussion en sourdine';

  @override
  String get dmUnmuted => 'Discussion non en sourdine';

  @override
  String get dmRemoveFriendConfirmTitle => 'Supprimer l\'ami';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir supprimer $username de vos amis ?';
  }

  @override
  String get dmBlockConfirmTitle => 'Bloquer l\'utilisateur';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir bloquer $username ? Il ne pourra pas vous envoyer de messages ni de demandes d\'ami.';
  }

  @override
  String get dmFriendRequestSentToast => 'Demande d\'ami envoyée';

  @override
  String get dmAddFriends => 'Ajouter des amis';

  @override
  String get addFriendSheetTitle => 'Ajouter un ami';

  @override
  String get addFriendUsernameLabel => 'Nom d\'utilisateur de l\'ami';

  @override
  String get addFriendSendRequest => 'Envoyer la demande';

  @override
  String get addFriendNoUserFound =>
      'Aucun utilisateur trouvé avec ce nom d\'utilisateur.';

  @override
  String get addFriendInvalidUsername =>
      'Entrez un nom d\'utilisateur valide (Nom d\'utilisateur#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Demande d\'ami envoyée';

  @override
  String get addFriendClaimTitle => 'Finalisez votre inscription';

  @override
  String get addFriendClaimDescription =>
      'Finalisez votre inscription pour envoyer des demandes d’ami.';

  @override
  String get addFriendVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir envoyer des demandes d\'ami.';

  @override
  String get addFriendVerifyEmail => 'Vérifier l\'e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Demandes d\'ami entrantes ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Demandes d\'ami sortantes ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Demande d\'ami reçue';

  @override
  String get addFriendOutgoingStatus => 'Demande d\'ami envoyée';

  @override
  String get addFriendViewProfile => 'Voir le profil';

  @override
  String get addFriendAccept => 'Accepter';

  @override
  String get addFriendIgnore => 'Ignorer';

  @override
  String get addFriendAcceptTitle => 'Accepter la demande d’ami';

  @override
  String get addFriendIgnoreTitle => 'Ignorer la demande d\'ami';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Accepter la demande d\'ami de $userName ?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorer la demande d\'ami de $displayName ?';
  }

  @override
  String get addFriendCancelRequest => 'Annuler la demande';

  @override
  String get addFriendCancelRequestFailed =>
      'Impossible d\'annuler la demande d\'ami. Réessayez.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Cette personne n\'accepte pas les demandes d\'amis pour le moment.';

  @override
  String get addFriendUnblockFirst =>
      'Débloquez d’abord cette personne pour lui envoyer une demande d’ami.';

  @override
  String get addFriendCannotSendToSelf =>
      'Vous ne pouvez pas vous envoyer de demande d\'ami.';

  @override
  String get addFriendAlreadyFriends =>
      'Vous êtes déjà ami avec cet utilisateur.';

  @override
  String get addFriendClaimToSend =>
      'Finalisez votre inscription pour envoyer des demandes d’ami.';

  @override
  String get addFriendVerifyToSend =>
      'Vérifiez votre adresse e-mail avant d\'envoyer des demandes d\'ami.';

  @override
  String get addFriendFriendsListFull =>
      'Votre liste d’amis ou celle de cette personne est pleine. Retirez un ami et réessayez.';

  @override
  String get addFriendSendFailedTitle =>
      'Impossible d’envoyer la demande d’ami';

  @override
  String get addFriendSendFailedMessage =>
      'Impossible d\'envoyer la demande d\'ami. Veuillez réessayer.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Système';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Trouvez l\'emoji de vos rêves';

  @override
  String get emojiSearchEmpty => 'Aucun emoji ne correspond à votre recherche';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji par défaut';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ceci est un emoji par défaut sur $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Cet emoji provient de cette communauté. Vous pouvez l\'utiliser partout.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ceci est un emoji personnalisé d\'une communauté.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Cet emoji personnalisé provient d\'une communauté. Demandez à l\'auteur une invitation pour utiliser cet emoji.';

  @override
  String get emojiInfoFromHeader => 'Cet emoji provient de';

  @override
  String get emojiInfoDiscoverableCommunity => 'Présente dans « Explorer »';

  @override
  String get emojiInfoPrivateCommunity => 'Communauté privée';

  @override
  String get emojiInfoVerifiedCommunity => 'Communauté vérifiée';

  @override
  String get emojiFrequentlyUsed => 'Fréquemment utilisés';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'Stickers';

  @override
  String get emojiTabEmojis => 'Emojis';

  @override
  String get gifPickerSearch => 'Rechercher des GIFs';

  @override
  String get gifPickerSearchKlipy => 'Rechercher sur Klipy';

  @override
  String get gifPickerSearchTenor => 'Rechercher sur Tenor';

  @override
  String get gifPickerFavorites => 'Favoris';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Aucun GIF favori pour l\'instant';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF tendance';

  @override
  String get gifPickerNoResultsTitle => 'Aucun résultat';

  @override
  String get gifPickerNoResultsDescription =>
      'Essayez un autre terme de recherche';

  @override
  String get gifPickerLoadFailedTitle => 'Impossible de charger les GIFs';

  @override
  String get gifPickerLoadFailedBody =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get emojiCategoryPeople => 'Personnes';

  @override
  String get emojiCategoryNature => 'Nature';

  @override
  String get emojiCategoryFood => 'Nourriture et boissons';

  @override
  String get emojiCategoryActivity => 'Activités';

  @override
  String get emojiCategoryTravel => 'Voyages et lieux';

  @override
  String get emojiCategoryObjects => 'Objets';

  @override
  String get emojiCategorySymbols => 'Symboles';

  @override
  String get emojiCategoryFlags => 'Drapeaux';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Débloquez $emojiCount sur $communityCount avec Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Ne plus afficher';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emojis personnalisés',
      one: '1 emoji personnalisé',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communautés',
      one: '1 communauté',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Trouver le sticker parfait';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Aucun sticker disponible';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Rejoignez une communauté qui a des stickers pour les utiliser ici.';

  @override
  String get stickerPickerEmptyHereTitle => 'Aucun sticker disponible';

  @override
  String get stickerPickerEmptyHereBody =>
      'Aucun sticker n\'est disponible dans cette conversation.';

  @override
  String get stickerPickerNoResultsTitle => 'Aucun sticker trouvé';

  @override
  String get stickerPickerNoResultsBody =>
      'Essayez un autre terme de recherche.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Débloquez $stickerCount sur $communityCount avec Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers',
      many: '$count de stickers',
      one: '$count sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Avertissement de lien externe';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Vous êtes sur le point de quitter $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Les liens externes peuvent être dangereux. Soyez prudent.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL de destination :';

  @override
  String get externalLinksSectionTitle => 'Liens externes';

  @override
  String get externalLinksSectionDescription =>
      'Configurez la gestion des avertissements de liens externes.';

  @override
  String get externalLinkWarningTrustPrefix => 'Toujours faire confiance à ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — ignorer cet avertissement la prochaine fois';

  @override
  String get externalLinkVisitSite => 'Visiter le site';

  @override
  String get externalLinkTrustAllLabel =>
      'Faire confiance à tous les liens externes';

  @override
  String get externalLinkStripTrackingLabel =>
      'Supprimer les paramètres de suivi des URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Supprime automatiquement les paramètres de suivi (comme utm_source, fbclid, gclid) des URL dans les messages que vous envoyez. Nettoie le lien avant qu\'il n\'atteigne qui que ce soit d\'autre.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Faire confiance à tous les liens externes ?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Cela approuvera tous les liens externes et ignorera l\'avertissement pour chaque domaine. Vos domaines approuvés existants seront remplacés. C\'est moins sécurisé.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Faire confiance à tous';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Arrêter de faire confiance à tous les liens ?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Les avertissements de liens externes s\'afficheront à nouveau. Vous devrez ajouter les domaines de confiance un par un.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Désactiver la confiance totale';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tous les liens externes sont considérés comme fiables. Aucun avertissement ne s’affichera.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Vous avez $count domaine(s) de confiance. Ajoutez-en d\'autres en cochant la case lorsque vous visitez des liens externes.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Lorsqu\'il est activé, aucun avertissement de lien externe ne sera affiché. C\'est moins sécurisé.';

  @override
  String get imageFileTooLarge =>
      'Le fichier image est trop volumineux. Veuillez choisir un fichier de moins de 10 Mo.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Les avatars animés nécessitent Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Les bannières animées nécessitent Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF animé non pris en charge';

  @override
  String get animatedAvifNotSupportedBody =>
      'Le recadrage et la rotation des fichiers AVIF animés ne sont pas encore pris en charge. Si vous continuez, il sera téléchargé sous sa forme originale.';

  @override
  String get uploadAsIs => 'Télécharger tel quel';

  @override
  String get croppingAnimatedNotSupported =>
      'Le recadrage des images animées n\'est pas encore pris en charge. Le téléchargement d\'origine sera utilisé.';

  @override
  String get cropAvatar => 'Recadrer l\'avatar';

  @override
  String get cropBanner => 'Recadrer la bannière';

  @override
  String get skip => 'Passer';

  @override
  String get crop => 'Recadrer';

  @override
  String get cropTouchHint =>
      'Pincez pour zoomer, faites glisser pour repositionner';

  @override
  String get cropMouseHint =>
      'Faites glisser les coins pour redimensionner, l\'intérieur pour déplacer';

  @override
  String get changeYourFluxerTag => 'Changer votre nom d\'utilisateur';

  @override
  String get fluxerTagDescriptionBase =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des tirets bas. Ils ne sont pas sensibles à la casse.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des underscores. Les noms d\'utilisateur ne sont pas sensibles à la casse. Vous pouvez choisir n\'importe quel tag à 4 chiffres disponible de #0000 à #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des underscores. Les noms d\'utilisateur ne sont pas sensibles à la casse. Vous pouvez choisir n\'importe quel tag à 4 chiffres disponible de #0001 à #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Entre $min et $max caractères';
  }

  @override
  String get validationAllowedChars =>
      'Lettres (a-z, A-Z), chiffres (0-9) et tirets bas (_) uniquement';

  @override
  String get fluxerTagAlreadyTaken => 'Nom d\'utilisateur déjà pris';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Le Nom d\'utilisateur $username#$discriminator est déjà pris. Continuer reroulera automatiquement votre discriminateur.';
  }

  @override
  String get customTagIsTemporary => 'Le tag personnalisé est temporaire';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Votre tag personnalisé à 4 chiffres n\'est disponible que tant que votre abonnement Plutonium est actif. Lorsque votre abonnement expirera le $date, votre tag reviendra à un numéro attribué aléatoirement après une période de grâce de 3 jours.';
  }

  @override
  String get customTagTemporaryBody =>
      'Votre tag personnalisé à 4 chiffres n\'est disponible que tant que votre abonnement Plutonium est actif. Lorsque votre abonnement expirera, votre tag reviendra à un numéro attribué aléatoirement après une période de grâce de 3 jours.';

  @override
  String get iUnderstandContinue => 'Je comprends, continuer';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Si vous enregistrez ce Nom d\'utilisateur, votre tag personnalisé à 4 chiffres reviendra à un numéro aléatoire à la fin de votre abonnement Plutonium. Si votre abonnement ne parvient pas à se renouveler, vous aurez une période de grâce de 3 jours avant que le tag ne change.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Votre tag personnalisé à 4 chiffres (#$discriminator) est actif tant que votre abonnement Plutonium est actif. Si votre abonnement se termine ou ne parvient pas à se renouveler après une période de grâce de 3 jours, votre tag reviendra à un numéro aléatoire.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Personnalisez votre tag à 4 chiffres ou conservez-le lors de la modification de votre nom d\'utilisateur';

  @override
  String get fluxerTagUpdated => 'Nom d\'utilisateur mis à jour';

  @override
  String get fluxerTagUpdateFailed =>
      'Échec de la mise à jour du Nom d\'utilisateur. Veuillez réessayer.';

  @override
  String get continueAction => 'Continuer';

  @override
  String get profileCustomizationTitle => 'Personnalisation du profil';

  @override
  String get profileCustomizationDescription =>
      'Modifiez l\'apparence de votre profil et voyez un aperçu en direct';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Finalisez votre inscription pour changer de nom d’utilisateur';

  @override
  String get changeFluxerTag => 'Changer de nom d\'utilisateur';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Personnalisez votre tag à 4 chiffres (#$discriminator) comme vous le souhaitez avec Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Modifiez votre nom d\'utilisateur et votre tag à 4 chiffres';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Votre tag personnalisé (#$discriminator) est lié à votre abonnement Plutonium et sera remplacé par un tag aléatoire s\'il expire.';
  }

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get pronounsLabel => 'Pronoms';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Changer d\'avatar';

  @override
  String get removeAvatar => 'Supprimer l\'avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. 10 Mo max. Recommandé : 512×512 px';

  @override
  String get bannerLabel => 'Bannière';

  @override
  String get changeBanner => 'Changer la bannière';

  @override
  String get removeBanner => 'Supprimer la bannière';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. 10 Mo max. Minimum : 960×540 px (16:9)';

  @override
  String get accentColorLabel => 'Couleur d\'accentuation';

  @override
  String get accentColorDescription =>
      'Personnalise la couleur de la bordure et de la bannière de votre profil';

  @override
  String get aboutMeLabel => 'À propos de moi';

  @override
  String get aboutMeHelperText =>
      'Vous pouvez utiliser des liens, des emojis et du Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badges';

  @override
  String get profileBadgesSettingsDescription =>
      'Choisissez les badges que les autres voient sur votre profil.';

  @override
  String get profileBadgesSettingsEmpty => 'Vous n\'avez encore aucun badge.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Impossible de charger vos badges.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Afficher $badgeLabel sur votre profil';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Afficher tous les badges';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count autres badges, tout afficher',
      many: '+$count autres badges, tout afficher',
      one: '+$count autre badge, tout afficher',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Affiché uniquement quand votre badge Visionary est visible et n\'est pas affiché comme un abonnement.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Confidentialité du badge Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Contrôlez la façon dont votre badge Plutonium est affiché aux autres';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Masquer entièrement le badge Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Masquez complètement votre badge Plutonium des autres utilisateurs';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Masquer la date d\'achat de Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Masquer la date d\'achat de Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Supprimez la date de votre premier achat de Plutonium de votre badge';

  @override
  String get maskVisionaryAsSubscription =>
      'Afficher Visionary comme un abonnement';

  @override
  String get maskVisionaryDescription =>
      'Afficher Visionary comme un abonnement classique';

  @override
  String get hideVisionaryIdBadge => 'Masquer le badge Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Masquer le badge d\'ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Supprimer votre badge Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass depuis $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Afficher le badge sur mon profil';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Masquer quand vous avez obtenu votre $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Masquer le nombre d’Operator Pass que vous avez';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. 10 Mo max. Recommandé : 512×512 px. Les avatars animés (GIF) nécessitent Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Personnalisez votre profil avec une image de bannière statique ou animée pour qu\'il se démarque.';

  @override
  String get getPlutonium => 'Obtenir Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium ne peut pas être acheté dans cette version de l\'application.';

  @override
  String get profilePreviewLabel => 'Aperçu';

  @override
  String get profilePreviewMessage => 'Message';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Membre de $productName depuis le';
  }

  @override
  String get unclaimedAccountTitle => 'Compte non finalisé';

  @override
  String get unclaimedAccountDescription =>
      'Votre compte n\'a pas encore été revendiqué. Sans e-mail ni mot de passe, vous pourriez perdre l\'accès. Revendiquez votre compte maintenant pour le sécuriser.';

  @override
  String get claimAccount => 'Finaliser l’inscription';

  @override
  String get profileTypeLabel => 'Type de profil';

  @override
  String get profileTypeGlobal => 'Profil global';

  @override
  String get profileTypeGuildDescription =>
      'Vous modifiez votre profil spécifique à cette communauté. Ce profil ne sera visible que dans cette communauté et remplacera votre profil global.';

  @override
  String get communityNicknameLabel => 'Surnom dans la communauté';

  @override
  String get perGuildPremiumUpsellText =>
      'La personnalisation de votre bannière, de votre couleur d’accentuation et de votre bio pour chaque communauté nécessite Plutonium. Tout le monde peut personnaliser gratuitement son surnom, son avatar et ses pronoms dans chaque communauté. Les avatars animés nécessitent Plutonium.';

  @override
  String get avatarModeInherit => 'Utiliser le profil global';

  @override
  String get avatarModeCustom => 'Utiliser une image personnalisée';

  @override
  String get avatarModeUnset => 'Ne pas afficher';

  @override
  String get profileSavedToast => 'Profil mis à jour';

  @override
  String get sudoTitle => 'Vérifiez votre identité';

  @override
  String get sudoDescription =>
      'Cette action nécessite une vérification pour continuer.';

  @override
  String get sudoAuthenticatorCode => 'Code d\'authentification';

  @override
  String get sudoMethodPassword => 'Mot de passe';

  @override
  String get sudoMethodTotp => 'Authentificateur';

  @override
  String get sudoVerificationFailed =>
      'La vérification a échoué. Veuillez réessayer.';

  @override
  String get sudoWrongPassword => 'Ce mot de passe est incorrect. Réessayez.';

  @override
  String get sudoEmailCodeSend => 'M’envoyer un code par e-mail';

  @override
  String get sudoEmailCodeSent =>
      'Nous avons envoyé un code à 6 chiffres à votre adresse e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Code reçu par e-mail';

  @override
  String get sudoEmailCodeResend => 'Envoyer un nouveau code';

  @override
  String get sudoSsoReauthHint =>
      'Reconnectez-vous pour confirmer qu\'il s\'agit bien de vous.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Se reconnecter';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Se connecter avec $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Tu t\'es connecté à un autre compte. Connecte-toi avec le compte que tu utilises ici.';

  @override
  String get sudoPasskeyUnavailable =>
      'Les clés d\'accès de cette instance ne fonctionnent pas dans cette application. Utilisez votre application d\'authentification ou un code de secours, ou confirmez sur le web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Compte';

  @override
  String get securityAccountDescription =>
      'Gérez votre e-mail, votre mot de passe et les paramètres de votre compte';

  @override
  String get securitySectionTitle => 'Sécurité';

  @override
  String get securitySectionDescription =>
      'Protégez votre compte avec l\'authentification à deux facteurs et les passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Protégez votre compte avec l\'authentification à deux facteurs';

  @override
  String get securityLoginEmailSectionTitle => 'Paramètres de l\'e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Gérez l\'adresse e-mail que vous utilisez pour vous connecter à $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adresse e-mail';

  @override
  String get securityLoginNoEmailSet => 'Aucune adresse e-mail définie';

  @override
  String get securityLoginChangeEmail => 'Changer d\'adresse e-mail';

  @override
  String get securityLoginAddEmail => 'Ajouter un e-mail';

  @override
  String get securityLoginReveal => 'Afficher';

  @override
  String get securityLoginHide => 'Masquer';

  @override
  String get securityLoginPasswordSectionTitle => 'Mot de passe';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Changez votre mot de passe pour sécuriser votre compte';

  @override
  String get securityLoginCurrentPasswordLabel => 'Mot de passe actuel';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Dernière modification : $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Dernière modification : Jamais';

  @override
  String get securityLoginNoPasswordSet => 'Aucun mot de passe défini';

  @override
  String get securityLoginChangePassword => 'Changer le mot de passe';

  @override
  String get securityLoginSetPassword => 'Définir le mot de passe';

  @override
  String get passwordChangeTitle => 'Changer le mot de passe';

  @override
  String get passwordChangeIntroDescription =>
      'Nous enverrons un code de vérification à votre adresse e-mail pour confirmer votre identité avant de changer votre mot de passe.';

  @override
  String get passwordChangeStart => 'Démarrer';

  @override
  String get passwordChangeVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Entrez le code de vérification envoyé à votre adresse e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Code de vérification';

  @override
  String get passwordChangeVerify => 'Vérifier';

  @override
  String get passwordChangeNewPasswordTitle =>
      'Définir un nouveau mot de passe';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Entrez votre nouveau mot de passe ci-dessous.';

  @override
  String get passwordChangeNewPassword => 'Nouveau mot de passe';

  @override
  String get passwordChangeConfirmPassword =>
      'Confirmer le nouveau mot de passe';

  @override
  String get passwordChangeSubmit => 'Changer le mot de passe';

  @override
  String get passwordChangeSuccess => 'Mot de passe modifié';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get passwordChangeInvalidCode => 'Code invalide ou expiré';

  @override
  String get emailChangeTitle => 'Changer d\'adresse e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Nous enverrons des codes de vérification pour confirmer votre identité avant de modifier votre adresse e-mail.';

  @override
  String get emailChangeStart => 'Démarrer';

  @override
  String get emailChangeVerifyOriginalTitle => 'Vérifier l\'e-mail actuel';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Entrez le code de vérification envoyé à votre adresse e-mail actuelle.';

  @override
  String get emailChangeNewEmailTitle => 'Saisir la nouvelle adresse e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Entrez la nouvelle adresse e-mail que vous souhaitez utiliser.';

  @override
  String get emailChangeNewEmailLabel => 'Nouvelle adresse e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Envoyer le code de vérification';

  @override
  String get emailChangeVerifyNewTitle => 'Vérifier le nouvel e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Entrez le code de vérification envoyé à votre nouvelle adresse e-mail.';

  @override
  String get emailChangeSuccess => 'E-mail modifié';

  @override
  String get emailChangeInvalidCode => 'Code invalide ou expiré';

  @override
  String get resend => 'Renvoyer';

  @override
  String resendCountdown(int seconds) {
    return 'Renvoyer (${seconds}s)';
  }

  @override
  String get verificationCode => 'Code de vérification';

  @override
  String get verify => 'Vérifier';

  @override
  String get enable => 'Activer';

  @override
  String get disable => 'Désactiver';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get securityTfaSectionTitle => 'Authentification à deux facteurs';

  @override
  String get securityTfaSectionDescription =>
      'Ajoutez une couche de sécurité supplémentaire à votre compte';

  @override
  String get securityTfaAuthenticatorApp => 'Application d\'authentification';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'L\'authentification à deux facteurs est activée';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Utiliser une application d’authentification pour générer les codes de l’authentification à deux facteurs';

  @override
  String get securityTfaBackupCodes => 'Codes de secours';

  @override
  String get securityTfaBackupCodesDescription =>
      'Afficher et gérer vos codes de secours pour la récupération de compte';

  @override
  String get securityTfaViewCodes => 'Afficher les codes';

  @override
  String get securityPasskeysSectionTitle => 'Clés d\'accès';

  @override
  String get securityPasskeysSectionDescription =>
      'Utilisez des clés d\'accès pour vous connecter sans mot de passe et pour l\'authentification à deux facteurs';

  @override
  String get securityPasskeysRegistered => 'Clés d\'accès enregistrées';

  @override
  String get securityPasskeysNone => 'Aucune clé d\'accès enregistrée';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'clés d\'accès',
      one: 'clé d\'accès',
    );
    return '$count $_temp0 enregistrée(s) (max 10)';
  }

  @override
  String get securityPasskeysAdd => 'Ajouter une clé d\'accès';

  @override
  String securityPasskeysAdded(String date) {
    return 'Ajoutée le : $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Dernière utilisation : $date';
  }

  @override
  String get securityPasskeysRename => 'Renommer';

  @override
  String get securityPasskeysDeleteTitle => 'Supprimer la clé d\'accès';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Êtes-vous sûr de vouloir supprimer la clé d\'accès « $name » ?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nommer la clé d\'accès';

  @override
  String get securityPasskeyNameLabel => 'Nom de la clé d\'accès';

  @override
  String get securityPasskeyNameHint =>
      'ex. : YubiKey, iPhone, ordinateur professionnel';

  @override
  String get securityClaimTitle => 'Fonctionnalités de sécurité';

  @override
  String get securityClaimDescription =>
      'Finalisez votre inscription pour accéder aux fonctionnalités de sécurité comme l’authentification à deux facteurs et les clés d’accès.';

  @override
  String get securityVerifyEmailRequired =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir configurer l\'authentification à deux facteurs ou les passkeys.';

  @override
  String get totpEnableTitle => 'Configurer l\'application d\'authentification';

  @override
  String get totpEnableDescription =>
      'Scannez le code QR avec votre application d\'authentification pour générer des codes pour l\'authentification à deux facteurs.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Entrez le code à 6 chiffres de votre application d\'authentification';

  @override
  String get totpEnableSuccess =>
      'L\'authentification à deux facteurs a été activée';

  @override
  String get totpDisableTitle => 'Supprimer l\'application d\'authentification';

  @override
  String get totpDisableDescription =>
      'Entrez le code à 6 chiffres de votre application d\'authentification pour désactiver l\'authentification à deux facteurs.';

  @override
  String get totpDisableSuccess =>
      'Authentification à deux facteurs désactivée';

  @override
  String get backupCodesTitle => 'Codes de secours';

  @override
  String get backupCodesWarning =>
      'Si vous perdez l\'accès à votre application d\'authentification et que vous n\'avez pas ces codes, vous serez définitivement bloqué hors de votre compte. Téléchargez-les ou copiez-les maintenant et stockez-les en lieu sûr.';

  @override
  String get backupCodesCopy => 'Copier';

  @override
  String get backupCodesCopied =>
      'Codes de secours copiés dans le presse-papiers';

  @override
  String get backupCodesAcknowledge =>
      'J\'ai téléchargé ou copié mes codes de secours et je les ai stockés en lieu sûr.';

  @override
  String get backupCodesDone => 'Terminé';

  @override
  String get dangerZoneSectionTitle => 'Zone de danger';

  @override
  String get dangerZoneSectionDescription =>
      'Actions irréversibles et destructrices';

  @override
  String get dangerZoneDisableTitle => 'Désactiver le compte';

  @override
  String get dangerZoneDisableDescription =>
      'Désactiver temporairement votre compte. Vous pourrez le réactiver plus tard en vous reconnectant.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Supprimez votre compte et vos données personnelles. Vous pouvez aussi supprimer vos messages.';

  @override
  String get dangerZoneDeleteIntro =>
      'Votre compte, votre profil et vos données personnelles sont supprimés. Les messages que vous ne supprimez pas restent là où vous les avez envoyés, sans votre nom ni votre profil.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Supprimer aussi mes messages';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Supprime tous les messages que vous avez envoyés dans les MP, les MP de groupe et les communautés, en même temps que votre compte.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Pour conserver une copie de vos données, demandez d\'abord une exportation dans le $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Supprimer dans 14 jours';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Vous pouvez annuler en vous connectant pendant ces 14 jours.';

  @override
  String get dangerZoneDeleteSchedule => 'Programmer la suppression';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Votre compte est supprimé après le délai d\'attente de cette instance. Si vous vous connectez avant, la suppression est annulée.';

  @override
  String get dangerZoneDeleteNow => 'Supprimer maintenant';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Supprimer votre compte maintenant ?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Votre compte est supprimé immédiatement et ne pourra pas être récupéré.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Votre abonnement Plutonium est facturé par Apple. La suppression de votre compte ne l\'annule pas, alors annulez-le d\'abord dans l\'App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Votre abonnement Plutonium est facturé par Google Play. La suppression de votre compte ne l\'annule pas, alors annulez-le d\'abord dans Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'La désactivation de votre compte vous déconnectera de toutes les sessions. Vous pourrez réactiver votre compte à tout moment en vous reconnectant.';

  @override
  String get dangerZoneDeleteTitle => 'Supprimer le compte';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Impossible de supprimer le compte';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Vous êtes propriétaire de ces communautés. Supprimez chacune d\'elles, ou transférez-la à un autre membre, avant de supprimer votre compte.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Touchez une communauté pour ouvrir ses paramètres. « Supprimer la communauté » se trouve en bas. Pour la céder, ouvrez « Membres », touchez un membre, touchez les trois points sur son profil et choisissez « Transférer la propriété ».';

  @override
  String get claimAccountTitle => 'Finalisez votre inscription';

  @override
  String get claimAccountDescription =>
      'Finalisez votre inscription en ajoutant une adresse e-mail et un mot de passe à votre compte. Nous vous enverrons un code pour vérifier votre adresse e-mail avant de terminer.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Mot de passe';

  @override
  String get claimAccountSendCode => 'Envoyer le code';

  @override
  String get claimAccountVerifyDescription =>
      'Saisissez le code que nous avons envoyé à votre adresse e-mail pour la vérifier. Votre mot de passe sera défini une fois le code confirmé.';

  @override
  String get claimAccountSuccess => 'Inscription finalisée';

  @override
  String get genericError => 'Une erreur est survenue';

  @override
  String get networkErrorMessage =>
      'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get invalidCode => 'Code invalide';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count ans',
      one: 'il y a 1 an',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count mois',
      one: 'il y a 1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count minutes',
      one: 'il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count semaines',
      one: 'il y a 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count minutes',
      one: 'dans 1 minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count heures',
      one: 'dans 1 heure',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count jours',
      one: 'dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count semaines',
      one: 'dans 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count mois',
      one: 'dans 1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count ans',
      one: 'dans 1 an',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'à l\'instant';

  @override
  String get authorizedAppsTitle => 'Applications autorisées';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Ces applications ont reçu l\'autorisation d\'accéder à votre compte $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Aucune application autorisée';

  @override
  String get authorizedAppsEmptyDescription =>
      'Vous n\'avez autorisé aucune application à accéder à votre compte.';

  @override
  String get authorizedAppsLoadError =>
      'Échec du chargement des applications autorisées';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorisé le $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Permissions accordées';

  @override
  String get authorizedAppsRevoke => 'Révoquer';

  @override
  String get authorizedAppsRevokeTitle => 'Révoquer l\'accès à l\'application';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Voulez-vous vraiment révoquer l\'accès de $appName ? Cette application n\'aura plus accès à votre compte.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Accéder à vos informations de profil de base (nom d\'utilisateur, avatar, etc.)';

  @override
  String get authorizedAppsScopeEmail => 'Voir votre adresse e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Voir les communautés dont vous êtes membre';

  @override
  String get authorizedAppsScopeConnections => 'Voir vos comptes connectés';

  @override
  String get authorizedAppsScopeBot =>
      'Ajouter un bot à une communauté avec les permissions demandées';

  @override
  String get authorizedAppsScopeAdmin =>
      'Accéder aux points d\'accès administratifs';

  @override
  String get applicationsTitle => 'Applications';

  @override
  String get applicationsCreate => 'Créer une application';

  @override
  String get applicationsCreateSubmit => 'Créer';

  @override
  String get applicationsCreateClaimTooltip =>
      'Finalisez votre inscription pour créer des applications.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Lire la documentation ($domain)';
  }

  @override
  String get applicationsLoadError => 'Impossible de charger les applications';

  @override
  String get applicationsLoadErrorDescription =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get applicationsEmptyTitle => 'Aucune application pour l\'instant';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Créez votre première application pour commencer à utiliser $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Créé le $date';
  }

  @override
  String get applicationsName => 'Nom de l\'application';

  @override
  String get applicationsNameHint => 'Mon application';

  @override
  String get applicationsNameRequired => 'Le nom de l\'application est requis';

  @override
  String get applicationsBackToList => 'Retour à la liste';

  @override
  String get applicationsDetailLoadError =>
      'Impossible de charger cette application';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Réessayez ou revenez à la liste des applications.';

  @override
  String get applicationsId => 'ID de l\'application';

  @override
  String get applicationsCopyId => 'Copier l\'ID';

  @override
  String get applicationsSecretsTitle => 'Secrets et jetons';

  @override
  String get applicationsSecretsDescription =>
      'Gardez-les en sécurité. La régénération interrompra les intégrations existantes.';

  @override
  String get applicationsClientSecret => 'Secret client';

  @override
  String get applicationsBotToken => 'Jeton du bot';

  @override
  String get applicationsRegenerate => 'Régénérer';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Régénérer le secret client ?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Régénérer le jeton du bot ?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'La régénération invalidera le secret actuel. Mettez à jour tout code qui utilise l\'ancienne valeur.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'La régénération invalidera le jeton actuel. Mettez à jour tout code qui utilise l\'ancienne valeur.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Secret client régénéré. Mettez à jour tout code utilisant l\'ancien secret.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Jeton du bot régénéré. Mettez à jour tout code qui utilise l\'ancien jeton.';

  @override
  String get applicationsRegenerateFailed =>
      'Impossible de régénérer le secret';

  @override
  String get applicationsInfoTitle => 'Informations sur l\'application';

  @override
  String get applicationsInfoDescription =>
      'Paramètres de base et URI de redirection autorisés.';

  @override
  String get applicationsPublicBot => 'Bot public';

  @override
  String get applicationsPublicBotDescription =>
      'Autoriser tout le monde à inviter ce bot dans ses communautés.';

  @override
  String get applicationsRequireCodeGrant =>
      'Exiger le flux OAuth2 avec code d’autorisation';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Nécessite une URI de redirection et un code d\'autorisation lors de l\'invitation de ce bot.';

  @override
  String get applicationsRedirectUris => 'URI de redirection';

  @override
  String get applicationsAddRedirect => 'Ajouter une redirection';

  @override
  String get applicationsDeleteRedirect => 'Supprimer l\'URI de redirection';

  @override
  String get applicationsBotProfileTitle => 'Profil du bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag et détails de profil enrichis pour votre bot.';

  @override
  String get applicationsBotAvatar => 'Avatar du bot';

  @override
  String get applicationsUsernameRequired => 'Le nom d\'utilisateur est requis';

  @override
  String get applicationsUsernameTooLong =>
      'Le nom d\'utilisateur doit contenir au maximum 32 caractères';

  @override
  String get applicationsUsernameInvalid =>
      'Le nom d\'utilisateur ne peut contenir que des lettres, des chiffres et des tirets bas';

  @override
  String get applicationsBotUsername => 'Nom d\'utilisateur du bot';

  @override
  String get applicationsDiscriminator => 'Numéro de distinction';

  @override
  String get applicationsBotBio => 'Bio du bot';

  @override
  String get applicationsBotBioHint =>
      'Un bot utile qui fait des choses incroyables !';

  @override
  String get applicationsNoBotBanner => 'Pas de bannière de bot';

  @override
  String get applicationsFriendlyBot => 'Bot convivial';

  @override
  String get applicationsFriendlyBotDescription =>
      'Autoriser les utilisateurs à envoyer des demandes d\'ami à ce bot pour approbation manuelle.';

  @override
  String get applicationsManualFriendApproval =>
      'Exiger l’approbation manuelle des demandes d’ami';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Les demandes d\'ami pour ce bot nécessitent une approbation manuelle.';

  @override
  String get applicationsOauthBuilderTitle => 'Générateur d\'URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Créez une URL d\'autorisation avec des scopes et des permissions.';

  @override
  String get applicationsScopes => 'Portées';

  @override
  String get applicationsRedirectUri => 'URI de redirection';

  @override
  String get applicationsSelectRedirectUri =>
      'Sélectionner une URI de redirection';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Une URI de redirection est requise, car ce bot utilise le flux OAuth2 avec code d’autorisation.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Une URI de redirection est requise lorsque d’autres portées que bot sont utilisées.';

  @override
  String get applicationsBotPermissions => 'Permissions du bot';

  @override
  String get applicationsAuthorizeUrl => 'URL d\'autorisation';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Sélectionner les portées et, si nécessaire, l’URI de redirection';

  @override
  String get applicationsCopyAuthorizeUrl => 'Copier l\'URL d\'autorisation';

  @override
  String get applicationsCopiedUrl => 'URL copiée dans le presse-papiers';

  @override
  String get applicationsDangerTitle => 'Zone de danger';

  @override
  String get applicationsDangerSubtitle =>
      'Cette action est irréversible. La suppression de l\'application entraîne également la suppression de son bot.';

  @override
  String get applicationsDangerHelper =>
      'Une fois supprimée, l\'application et ses identifiants sont définitivement retirés.';

  @override
  String get applicationsDelete => 'Supprimer l\'application';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Voulez-vous vraiment supprimer $name ? Cette action est irréversible. Toutes les données associées, y compris l’utilisateur bot, seront définitivement supprimées.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Impossible de supprimer l’application';

  @override
  String get applicationsUpdated => 'Application mise à jour avec succès';

  @override
  String get applicationsNoChanges => 'Aucune modification à enregistrer';

  @override
  String get applicationsSearchBots => 'Applications et bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Créer et gérer des applications et des bots pour votre compte';

  @override
  String get applicationsSearchInfoDescription =>
      'Modifier les informations de base de l\'application et les URI de redirection';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Modifier l\'avatar, le tag, la bio, la bannière et le comportement des demandes d\'amis du bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Créer une URL d’autorisation avec des portées, des redirections et des permissions de bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Afficher et régénérer les secrets client et les jetons de bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Documentation';

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get blockedUsersDescription =>
      'Les utilisateurs bloqués ne peuvent pas vous envoyer de demandes d’ami ni de messages privés.';

  @override
  String get blockedUsersEmptyTitle => 'Aucun utilisateur bloqué';

  @override
  String get blockedUsersEmptyDescription =>
      'Vous n\'avez bloqué personne pour l\'instant.';

  @override
  String get blockedUsersLoadError =>
      'Échec du chargement des utilisateurs bloqués';

  @override
  String get blockedUsersUnblock => 'Débloquer';

  @override
  String get blockedUsersUnblockTitle => 'Débloquer l\'utilisateur';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Voulez-vous vraiment débloquer $username ?';
  }

  @override
  String get blockedUsersCopyTag => 'Copier le nom d\'utilisateur';

  @override
  String get blockedUsersCopyId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get userProfileLoadError => 'Impossible de charger le profil';

  @override
  String get userProfileLoading => 'Chargement du profil';

  @override
  String get userProfileRetry => 'Réessayer';

  @override
  String get userProfileMessage => 'Message';

  @override
  String get userProfileVoiceCall => 'Appel vocal';

  @override
  String get userProfileVideoCall => 'Appel vidéo';

  @override
  String get userProfileEditProfile => 'Modifier le profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Équipe $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Équipe Communauté $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partenaire $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Chasseur de bugs $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Abonné à $premiumProductFullName depuis le $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Visionnaire $productName depuis le $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visionnaire n°$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Amis en commun ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Communautés en commun ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Amis en commun';

  @override
  String get userProfileMutualCommunitiesTitle => 'Communautés en commun';

  @override
  String get userProfileNoMutualFriends => 'Aucun ami en commun trouvé.';

  @override
  String get userProfileNoMutualCommunities =>
      'Aucune communauté en commun trouvée.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Pseudo : $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Ouvrir le MP';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Vous avez bloqué $username. Vous ne pourrez pas envoyer de messages tant que vous ne l\'aurez pas débloqué.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Débloquer';

  @override
  String get userProfileOpenDm => 'Ouvrir le MP';

  @override
  String get userProfileNoteTitle => 'Note';

  @override
  String get userProfileNoteVisibility => '(visible uniquement par vous)';

  @override
  String get userProfileNoteSave => 'Enregistrer';

  @override
  String get userProfileNoteDelete => 'Supprimer';

  @override
  String get userProfileMemberSince => 'Membre depuis';

  @override
  String get userProfileAboutMe => 'À propos de moi';

  @override
  String get userProfileRoles => 'Rôles';

  @override
  String get memberRoleAdd => 'Ajouter un rôle';

  @override
  String memberRoleRemove(String roleName) {
    return 'Retirer le rôle $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Cet utilisateur n\'a aucun rôle dans cette communauté.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Aucun rôle pour l\'instant. Ajoutez des rôles dans $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Aucun rôle disponible';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Il n’y a actuellement aucun rôle à attribuer dans cette communauté, mais vous pouvez en créer un nouveau dans $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Paramètres de la communauté';

  @override
  String get guildSettingsRolesTab => 'Rôles';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Heure locale';

  @override
  String get profileLocalTimeSettingsTitle => 'Heure locale du profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Définissez votre fuseau horaire une fois pour que $productName puisse maintenir à jour votre décalage UTC lorsque l’heure d’été change. Les autres utilisateurs ne peuvent voir que votre décalage UTC, et non votre identifiant de fuseau horaire exact.';
  }

  @override
  String get profileLocalTimeEditButton => 'Modifier l\'heure locale du profil';

  @override
  String get profileLocalTimeTimezoneLabel => 'Fuseau horaire';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Choisissez le fuseau horaire que $productName utilise pour calculer votre décalage UTC et afficher l’heure locale de votre profil.';
  }

  @override
  String get profileLocalTimeSearchTimezones =>
      'Rechercher des fuseaux horaires';

  @override
  String get profileLocalTimeNotSet => 'Non défini';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Les autres utilisateurs ne peuvent voir que votre décalage UTC actuel lorsque vous choisissez de partager l’heure locale de votre profil. Ils ne voient pas votre identifiant de fuseau horaire exact, tel que $timezoneIdentifierExample. $productName conserve cet identifiant afin que le décalage puisse être mis à jour automatiquement lors des changements d’heure d’été.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Tout le monde';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Autoriser toute personne pouvant consulter votre profil complet à voir votre heure locale';

  @override
  String get profileLocalTimePrivacyFriends => 'Amis';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Autoriser vos amis à voir votre heure locale';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Membres de la communauté';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Autoriser les membres de vos communautés à voir votre heure locale';

  @override
  String get userProfileSameTimeAsYou => 'Même heure que vous';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration d\'avance sur vous';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration de retard sur vous';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Copier le nom d\'utilisateur';

  @override
  String get userProfileCopyUserId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get userProfileViewMainProfile => 'Voir le profil principal';

  @override
  String get userProfileViewCommunityProfile =>
      'Voir le profil dans la communauté';

  @override
  String get userProfileBlockUser => 'Bloquer l\'utilisateur';

  @override
  String get userProfileUnblockUser => 'Débloquer l\'utilisateur';

  @override
  String get userProfileRemoveFriend => 'Supprimer l\'ami';

  @override
  String get userProfileBlockConfirmTitle => 'Bloquer l\'utilisateur';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir bloquer $username ?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Débloquer l\'utilisateur';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir débloquer $username ?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Supprimer l\'ami';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir supprimer $username de vos amis ?';
  }

  @override
  String get userProfileFailedSaveNote =>
      'Échec de l\'enregistrement de la note';

  @override
  String get userProfileChangeNickname => 'Modifier le surnom';

  @override
  String get userProfileKick => 'Expulser';

  @override
  String get userProfileBan => 'Bannir';

  @override
  String get userProfileTimeout => 'Appliquer une restriction temporaire';

  @override
  String get userProfileRemoveTimeout => 'Lever la restriction temporaire';

  @override
  String get userProfileTransferOwnership => 'Transférer la propriété';

  @override
  String get userProfileReportMessage => 'Signaler le message';

  @override
  String get userProfileReportUserProfile => 'Signaler le profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Expulser $username ?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir expulser $username ? Il pourra rejoindre avec une nouvelle invitation.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Supprimer le silence ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'La suppression du silence permettra à $username de renvoyer des messages, de réagir et de rejoindre à nouveau les salons vocaux.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Transférer la propriété ?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Transférer la propriété de cette communauté à $username ? Ceci est irréversible et vous perdrez tous les privilèges de propriétaire.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Bannir $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durée du bannissement';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Durée personnalisée (secondes)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Toute valeur entre $min et $max secondes';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Supprimer l\'historique des messages';

  @override
  String get userProfileBanDeleteNone => 'Ne pas supprimer';

  @override
  String get userProfileBanDelete24h => '24 dernières heures';

  @override
  String get userProfileBanDelete7d => '7 derniers jours';

  @override
  String get userProfileBanReasonLabel => 'Raison (facultative)';

  @override
  String get userProfileBanReasonHint => 'Saisir un motif de bannissement';

  @override
  String get userProfileBanSubmit => 'Bannir le membre';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Mettre en silence $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Durée de la restriction temporaire';

  @override
  String get userProfileTimeoutSubmit => 'Mettre le membre en silence';

  @override
  String get userProfileNicknameLabel => 'Surnom';

  @override
  String get userProfileNicknameHint => 'Entrez un surnom';

  @override
  String get userProfileNicknameSave => 'Enregistrer';

  @override
  String userProfileKickSuccess(String username) {
    return '$username a été expulsé(e)';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username a été banni(e)';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username a été mis(e) en silence';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Le silence de $username a été supprimé';
  }

  @override
  String get userProfileNicknameSuccess => 'Surnom mis à jour';

  @override
  String get userProfileTransferSuccess => 'Propriété transférée';

  @override
  String get durationPermanent => 'Permanente';

  @override
  String get duration60Seconds => '60 secondes';

  @override
  String get duration5Minutes => '5 minutes';

  @override
  String get duration10Minutes => '10 minutes';

  @override
  String get duration1Hour => '1 heure';

  @override
  String get duration12Hours => '12 heures';

  @override
  String get duration1Day => '1 jour';

  @override
  String get duration3Days => '3 jours';

  @override
  String get duration5Days => '5 jours';

  @override
  String get duration1Week => '1 semaine';

  @override
  String get duration2Weeks => '2 semaines';

  @override
  String get duration1Month => '1 mois';

  @override
  String get durationCustom => 'Personnalisé…';

  @override
  String typingIndicatorOne(String name) {
    return 'Touche $name en train de taper...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 et $name2 sont en train de taper...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 et $name3 sont en train de taper...';
  }

  @override
  String get typingIndicatorMultiple =>
      'Plusieurs personnes sont en train d\'écrire...';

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
      'Une poignée de guerriers du clavier se préparent...';

  @override
  String get typingIndicatorSymphony =>
      'Une symphonie de clics de touches est en cours...';

  @override
  String get typingIndicatorFiesta =>
      'C\'est une véritable fiesta de frappe ici';

  @override
  String get typingIndicatorApocalypse => 'C\'est une apocalypse de frappe';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Ravi de vous voir, $username !';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Bienvenue, $username ! Faites comme chez vous.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Bonjour, $username ! Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Bonjour, $username ! Rejoignez-nous quand vous voulez.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Salut $username, ravi de vous voir ici !';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Salut, $username ! Nous espérons que vous apprécierez votre séjour.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Salut $username, bienvenue à bord !';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Vous voilà, $username !';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Bienvenue, $username !';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Bienvenue, $username !';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Bienvenue, $username ! Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Bienvenue, $username ! Nous espérons que vous passerez un bon moment ici.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Bienvenue, $username ! Votre prochaine conversation commence ici.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Bienvenue, $username. Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Ravi de vous revoir, $username ! Bienvenue.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Vous êtes là, $username ! Content de vous avoir parmi nous.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Bienvenue, $username ! C\'est parti.';
  }

  @override
  String get relativeTimeShortNow => 'maintenant';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '1j',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}a',
      one: '1a',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mes appareils';

  @override
  String get linkedDevicesDescription =>
      'Voir tous les appareils actuellement connectés à votre compte. Révoquez les sessions que vous ne reconnaissez pas.';

  @override
  String get linkedDevicesCurrentDevice => 'Appareil actuel';

  @override
  String get linkedDevicesOtherDevices => 'Autres appareils';

  @override
  String get linkedDevicesEnterSelection => 'Passer en mode sélection';

  @override
  String get linkedDevicesExitSelection => 'Quitter le mode sélection';

  @override
  String get linkedDevicesSelectAll => 'Tout sélectionner';

  @override
  String get linkedDevicesClearSelection => 'Effacer la sélection';

  @override
  String get linkedDevicesRevokeTooltip => 'Révoquer l\'appareil';

  @override
  String get linkedDevicesSignOutAll =>
      'Se déconnecter de tous les autres appareils';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se déconnecter de $count appareils',
      one: 'Se déconnecter de 1 appareil',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se déconnecter de $count appareils',
      one: 'Se déconnecter de 1 appareil',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Se déconnecter de tous les autres appareils';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela déconnectera les appareils sélectionnés de votre compte. Vous devrez vous reconnecter sur ces appareils.',
      one:
          'Cela déconnectera l\'appareil sélectionné de votre compte. Vous devrez vous reconnecter sur cet appareil.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Cela déconnectera les appareils sélectionnés de votre compte. Vous devrez vous reconnecter sur ces appareils.';

  @override
  String get linkedDevicesSignOutConfirm => 'Continuer';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Vous devrez vous reconnecter sur tous les appareils déconnectés';

  @override
  String get linkedDevicesLoadErrorTitle => 'Erreur réseau';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Nous avons des difficultés à nous connecter au continuum espace-temps. Veuillez vérifier votre connexion et réessayer.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Appareils révoqués',
      one: 'Appareil révoqué',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Impossible de se déconnecter. Réessayez.';

  @override
  String get linkedDevicesUnknownOs => 'OS inconnu';

  @override
  String get linkedDevicesUnknownPlatform => 'Plateforme inconnue';

  @override
  String get linkedDevicesViewDetails => 'Voir les détails';

  @override
  String get linkedDevicesDetailsTitle => 'Détails de l’appareil';

  @override
  String get linkedDevicesDetailsDevice => 'Appareil';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Localisation';

  @override
  String get linkedDevicesDetailsIp => 'Adresse IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Dernière utilisation';

  @override
  String get linkedDevicesCurrentSession => 'Session actuelle';

  @override
  String get linkedDevicesUnknown => 'Inconnu';

  @override
  String get slowmodeStatusEnabled => 'Mode lent activé';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Mode lent actif ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel, mais vous en êtes exempt.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel. Attendez avant d\'envoyer un autre message.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel pour ce salon.';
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
      'Vous ne pouvez pas envoyer de messages dans ce salon.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Annonces système de l\'équipe $productName. Vous ne pouvez pas répondre ici.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'La messagerie est temporairement suspendue dans cette communauté.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Vous faites l’objet d’une restriction temporaire. L’envoi de messages, les réactions et les connexions vocales sont suspendus jusqu’à sa fin.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Vous devez finaliser votre inscription pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Vous devez vérifier votre adresse e-mail pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Votre compte est trop récent pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Vous n\'êtes pas membre de cette communauté depuis assez longtemps pour envoyer des messages.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Vérifier l\'e-mail';

  @override
  String get accountLimitedNotice =>
      'L\'envoi de messages a été mis en pause sur votre compte. Consultez vos e-mails pour savoir comment y remédier en une étape rapide.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mon SMS n\'est pas passé';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Écrivez à $supportEmail et une personne vérifiera votre compte. Vous pouvez aussi répondre à l\'e-mail que nous vous avons envoyé.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Pays où vous vous trouvez';

  @override
  String get messagingPausedHelpCopyDetails => 'Copier les détails';

  @override
  String get messagingPausedHelpEmailSupport => 'Écrire au support';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID du compte : $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nom d\'utilisateur : $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Compte créé : $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Pays : $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Ces fichiers sont trop volumineux pour être envoyés ensemble';

  @override
  String get chatAttachmentDropToUpload =>
      'Déposez les fichiers pour les télécharger';

  @override
  String get chatAttachmentDropToSend =>
      'Déposez les fichiers pour les envoyer maintenant';

  @override
  String get voiceMessageTitle => 'Message vocal';

  @override
  String get voiceMessageHoldHint =>
      'Maintenez pour enregistrer. Faites glisser pour supprimer, balayez vers le haut pour verrouiller ou relâchez pour envoyer.';

  @override
  String get voiceMessageDiscard => 'Supprimer le message vocal';

  @override
  String get voiceMessageSend => 'Envoyer un message vocal';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Impossible de démarrer l\'enregistrement. Autorisez l\'accès au microphone.';

  @override
  String get voiceMessageMicInUse =>
      'Quittez l\'appel vocal pour enregistrer un message vocal.';

  @override
  String get voiceMessageRecordingFailed =>
      'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get voiceMessageSendFailed =>
      'Impossible d\'envoyer le message vocal. Réessayez.';

  @override
  String get voiceMessagePlay => 'Lire';

  @override
  String get voiceMessagePause => 'Pause';

  @override
  String get voiceMessageSeekForward => 'Avancer';

  @override
  String get voiceMessageSeekBackward => 'Reculer';

  @override
  String get chatAttachmentEditTitle => 'Modifier la pièce jointe';

  @override
  String get chatAttachmentFilenameLabel => 'Nom du fichier';

  @override
  String get chatAttachmentDescriptionLabel => 'Description';

  @override
  String get chatAttachmentDescriptionHint => 'Texte alternatif facultatif';

  @override
  String get chatAttachmentSpoilerLabel => 'Marquer comme spoiler';

  @override
  String get chatAttachmentRemove => 'Supprimer la pièce jointe';

  @override
  String get chatAttachmentDownload => 'Télécharger';

  @override
  String get chatAttachmentDownloadedToast => 'Enregistré dans les photos';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Impossible de télécharger la pièce jointe';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName a besoin d\'accéder à votre photothèque pour enregistrer cette pièce jointe.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Pièce jointe expirée';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher ($count lignes)',
      one: 'Afficher ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réduire ($count lignes)',
      one: 'Réduire ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher ($count lignes)',
      one: 'Afficher ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réduire ($count lignes)',
      one: 'Réduire ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count lignes restantes)',
      one: '... ($count ligne restante)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count lignes restantes)',
      one: '... ($count ligne restante)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Afficher le fichier entier';

  @override
  String get chatTextualPreviewChangeLanguage => 'Changer la langue';

  @override
  String get chatTextualPreviewSearchLanguage => 'Rechercher la langue…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Coloration syntaxique';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Aucun résultat';

  @override
  String get chatTextualPreviewMoreOptions => 'Plus d\'options';

  @override
  String get chatTextualPreviewWrapText => 'Retour à la ligne';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Le fichier est trop volumineux pour l\'aperçu intégré (limite de $previewLimitKb Ko).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Impossible de charger l\'aperçu.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Texte brut';

  @override
  String get chatTextualPreviewCopy => 'Copier';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Caméra';

  @override
  String get chatAttachmentSourceBrowse => 'Parcourir les fichiers';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Afficher le spoiler';

  @override
  String get matureMediaRevealButton => 'Afficher';

  @override
  String get matureMediaRevealLabel => 'Afficher le média sensible';

  @override
  String get matureMediaAppLockedLabel =>
      'Les médias sensibles sont masqués sur iPhone et iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Les médias sensibles sont masqués pour votre compte.';

  @override
  String get matureContentTitle => 'Contenu pour adultes';

  @override
  String get matureCommunityTitle => 'Communauté réservée aux adultes';

  @override
  String get matureCategoryTitle => 'Catégorie réservée aux adultes';

  @override
  String get matureChannelTitle => 'Salon réservé aux adultes';

  @override
  String get communityContentWarningTitle =>
      'Avertissement concernant le contenu de la communauté';

  @override
  String get categoryContentWarningTitle =>
      'Avertissement relatif au contenu de la catégorie';

  @override
  String get channelContentWarningTitle =>
      'Avertissement sur le contenu du salon';

  @override
  String get defaultContentWarningBody => 'Ce contenu est sensible.';

  @override
  String get matureCommunityBody =>
      'Cette communauté est réservée aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureCategoryBody =>
      'Cette catégorie est réservée aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureChannelBody =>
      'Ce salon est réservé aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureVoiceChannelBody =>
      'Ce salon vocal est réservé aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureLinkChannelBody =>
      'Ce salon de lien est réservé aux adultes et peut ouvrir du contenu inapproprié pour certains utilisateurs.';

  @override
  String get matureCommunityUnavailableBody =>
      'Cette communauté réservée aux adultes n’est pas accessible avec votre compte.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Cette catégorie réservée aux adultes n’est pas accessible avec votre compte.';

  @override
  String get matureChannelUnavailableBody =>
      'Ce salon réservé aux adultes n’est pas accessible avec votre compte.';

  @override
  String get matureContentAppLockedBody =>
      'Le contenu 18+ est désactivé sur iPhone et iPad. Pour voir ici les communautés et les salons marqués 18+, ouvrez Fluxer sur le web ou sur ordinateur, allez dans « Confidentialité » dans vos paramètres et activez « Autoriser le contenu 18+ sur iPhone et iPad ».';

  @override
  String get matureMessageHiddenPreview => 'Message dans un salon 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer n\'est pas disponible sur ce compte';

  @override
  String get ageRangeUnderMinimumBody =>
      'La tranche d\'âge partagée par votre Apple Account est inférieure à 13 ans. Fluxer est réservé aux personnes âgées de 13 ans et plus.';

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
  String get matureContentProceedButton => 'Continuer';

  @override
  String get matureContentUnderstandButton => 'J\'ai compris';

  @override
  String get matureContentOpenLinkButton => 'Ouvrir le lien';

  @override
  String get sensitiveContentFriendDmLabel => 'Messages privés d’amis';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Messages privés d’autres personnes';

  @override
  String get sensitiveContentGuildLabel =>
      'Messages dans les salons de communauté';

  @override
  String get sensitiveContentFilterShow => 'Afficher';

  @override
  String get sensitiveContentFilterBlur => 'Flouter';

  @override
  String get sensitiveContentFilterBlock => 'Bloquer';

  @override
  String get sensitiveContentResetButton => 'Réinitialiser';

  @override
  String get sensitiveContentSaveButton => 'Enregistrer';

  @override
  String get sensitiveContentAppLockedHint =>
      'Pour choisir « Afficher » ici, ouvrez Fluxer sur le web ou sur ordinateur, allez dans « Confidentialité » dans vos paramètres et activez « Autoriser le contenu 18+ sur iPhone et iPad ».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return 'Téléchargement de $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Expire le $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Expire entre le $start et le $end';
  }

  @override
  String get connectionsTitle => 'Connexions';

  @override
  String connectionsDescription(String productName) {
    return 'Liez des comptes et des domaines externes à votre profil $productName. Les connexions vérifiées seront affichées sur votre profil pour que d\'autres puissent les voir.';
  }

  @override
  String get connectionsEmptyTitle => 'Aucune connexion pour l\'instant';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Liez votre compte Bluesky ou vérifiez la propriété d\'un domaine pour les afficher sur votre profil.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Vérifiez la propriété d\'un domaine pour l\'afficher sur votre profil.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domaine';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Ajouter une connexion Bluesky';

  @override
  String get connectionsAddDomainAriaLabel =>
      'Ajouter une connexion de domaine';

  @override
  String get connectionEdit => 'Modifier';

  @override
  String get connectionRemove => 'Supprimer';

  @override
  String get connectionVerifiedLabel => 'Cette connexion a été vérifiée.';

  @override
  String get connectionUnverifiedLabel =>
      'Cette connexion n\'a pas été vérifiée.';

  @override
  String get connectionAddTitle => 'Ajouter une connexion';

  @override
  String get connectionTypeLabel => 'Type de connexion';

  @override
  String get connectionHandleLabel => 'Pseudo';

  @override
  String get connectionDomainLabel => 'Domaine';

  @override
  String get connectionHandlePlaceholder => 'nomutilisateur.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Vous avez déjà cette connexion.';

  @override
  String get connectionConnectBluesky => 'Se connecter avec Bluesky';

  @override
  String get connectionContinue => 'Continuer';

  @override
  String get connectionVerifyTitle => 'Vérifier la connexion';

  @override
  String get connectionVerifyInstructions =>
      'Utilisez l\'enregistrement ci-dessous pour prouver la propriété du domaine.';

  @override
  String get connectionDnsRecordTitle => 'Enregistrement DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Hôte';

  @override
  String get connectionDnsValueLabel => 'Valeur';

  @override
  String get connectionCopyHost => 'Copier l\'hôte';

  @override
  String get connectionCopyValue => 'Copier la valeur';

  @override
  String get connectionCopied => 'Copié !';

  @override
  String get connectionTokenFileTitle => 'Fournir le fichier de jeton';

  @override
  String get connectionTokenFileDescription =>
      'Téléchargez **fluxer-verification** et placez-le dans votre dossier **.well-known** afin que nous puissions valider le domaine.';

  @override
  String get connectionTokenFileDownload => 'Télécharger fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Le fichier contient le jeton de vérification que nous allons récupérer depuis **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle =>
      'Enregistrer fluxer-verification';

  @override
  String get connectionVerifyButton => 'Vérifier';

  @override
  String get connectionBack => 'Retour';

  @override
  String get connectionEditTitle => 'Modifier la connexion';

  @override
  String get connectionEditDescription =>
      'Choisissez qui peut voir cette connexion sur votre profil.';

  @override
  String get connectionVisibilityEveryone => 'Tout le monde';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Autoriser tout le monde à voir cette connexion sur votre profil';

  @override
  String get connectionVisibilityFriends => 'Amis';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Autoriser vos amis à voir cette connexion';

  @override
  String get connectionVisibilityCommunityMembers => 'Membres de la communauté';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Autoriser les membres des communautés dont vous faites partie à voir cette connexion';

  @override
  String get connectionRemoveTitle => 'Supprimer la connexion';

  @override
  String get connectionRemoveDescription =>
      'Êtes-vous sûr de vouloir supprimer cette connexion ? Cette action est irréversible.';

  @override
  String get connectionRemoveConfirm => 'Supprimer';

  @override
  String get connectionsLoadError => 'Échec du chargement des connexions';

  @override
  String get connectionsReorderError => 'Échec de la mise à jour de l\'ordre';

  @override
  String get connectionInitiateFailed =>
      'Impossible de démarrer la vérification. Réessayez.';

  @override
  String get connectionVerifyFailed =>
      'Impossible de vérifier. Vérifiez votre enregistrement DNS et réessayez.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Impossible de démarrer l\'autorisation Bluesky.';

  @override
  String get connectionUpdateFailed =>
      'Impossible de mettre à jour la connexion';

  @override
  String get connectionRemoveFailed => 'Impossible de supprimer la connexion';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification enregistré';

  @override
  String get connectionTokenSaveFailedToast =>
      'Impossible d\'enregistrer le fichier';

  @override
  String get connectionEnterHandle => 'Entrez un pseudonyme Bluesky.';

  @override
  String get connectionEnterDomain => 'Entrez un domaine.';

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
  String get lookAndFeelThemeSectionTitle => 'Thème';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Choisissez l\'apparence du système ou une apparence sombre, anthracite ou claire.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Plage dynamique élevée';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Contrôlez la façon dont les images HDR s\'affichent sur les écrans compatibles HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Plage dynamique complète';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Afficher les images HDR avec la luminosité et la gamme de couleurs maximales.';

  @override
  String get lookAndFeelHdrStandardName => 'Gamme standard';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Convertir les images HDR en plage standard, réduisant ainsi la luminosité maximale.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'Mode d\'affichage HDR';

  @override
  String get lookAndFeelThemeDark => 'Thème sombre';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Ancien thème sombre';

  @override
  String get lookAndFeelThemeCoal => 'Thème charbon';

  @override
  String get lookAndFeelThemeLight => 'Thème clair';

  @override
  String get lookAndFeelThemeSystem => 'Thème du système';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchroniser le thème sur tous les appareils';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Lorsque cette option est activée, les modifications de thème seront synchronisées sur tous vos appareils. Lorsqu\'elle est désactivée, cet appareil utilisera son propre paramètre de thème.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Le thème du système désactive automatiquement la synchronisation pour suivre les préférences de votre système sur cet appareil.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Impossible de synchroniser le thème avec votre compte. Veuillez réessayer.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Couleurs du thème';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Personnalisez individuellement les couleurs du thème sur cet appareil.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Modification de $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronisation avec Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Utiliser les couleurs de Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Lorsque cette option est activée, les modifications de couleurs faites dans Theme Studio sur ordinateur s\'appliquent à cet appareil. Lorsqu\'elle est désactivée, cet appareil conserve ses propres couleurs.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Envoyer les modifications de couleurs à Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Lorsque cette option est activée, les couleurs que vous modifiez ici sont synchronisées avec Theme Studio sur vos autres appareils. Lorsqu\'elle est désactivée, Theme Studio sur ordinateur conserve ses propres couleurs.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Les modifications de couleurs de Theme Studio sur ordinateur ne s\'appliqueront pas à cet appareil.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Couleurs essentielles';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Si vous avez défini un fond d\'écran de discussion, cette couleur ne sera pas visible.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Réinitialiser toutes les couleurs pour $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Réinitialiser les couleurs du thème ?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Cela supprime vos couleurs personnalisées pour $mode sur cet appareil.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marque et boutons';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces =>
      'Discussion et messages';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Barres latérales et navigation';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Texte';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'En-têtes';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Statut';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Contenus intégrés et mentions';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Accents et alertes';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Surfaces et commandes';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Taille de la police du chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Ajuster la taille de la police dans la zone de discussion.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Taille de la police du chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Niveau de zoom de l’application';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Ajuster le niveau de zoom de l\'application.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Fond d\'écran du chat';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Choisissez un arrière-plan pour le chat. Il reste sur cet appareil.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Ce paramètre reste sur cet appareil';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Le fond d\'écran du chat est enregistré uniquement sur cet appareil et n\'est pas synchronisé avec d\'autres appareils.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Par défaut';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Image personnalisée';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Champ d\'étoiles';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Couleur $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Dégradé $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Estomper le fond d\'écran';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Impossible de définir cette image comme fond d\'écran.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Messages';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Choisissez comment les messages s\'affichent dans les salons de discussion.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Espacement entre les groupes de messages';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Mode d\'affichage des messages';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Confortable';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Mise en page aérée avec une séparation visuelle claire entre les messages.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Dense';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Optimise l\'affichage des messages avec un espacement minimal.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Masquer les avatars des utilisateurs';

  @override
  String get lookAndFeelInterfaceTitle => 'Interface';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Personnaliser les éléments et les comportements de l\'interface.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indicateurs de saisie dans la liste des salons';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Choisissez comment les indicateurs de frappe apparaissent dans la liste des salons lorsque quelqu\'un tape dans un salon.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indicateur de saisie + avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Afficher l\'indicateur de saisie avec les avatars des utilisateurs dans la liste des salons';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Seulement l\'indicateur de saisie';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Afficher uniquement l\'indicateur de saisie, sans les avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Masqué';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Ne pas afficher les indicateurs de saisie dans la liste des salons';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Afficher la frappe sur le salon sélectionné';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Lorsqu\'elle est désactivée (par défaut), les indicateurs de frappe n\'apparaîtront pas sur le salon que vous consultez actuellement.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'général';

  @override
  String get lookAndFeelKeyboardHintsTitle =>
      'Indications de raccourcis clavier';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Contrôlez si les indices de raccourcis clavier apparaissent dans les infobulles.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Masquer les indices clavier dans les infobulles';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Lorsqu\'elle est activée, les badges de raccourcis sont masqués dans les fenêtres contextuelles d\'infobulles.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Barre latérale des serveurs';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configurez la façon dont la barre latérale des serveurs affiche les messages directs.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count communautés sont temporairement indisponibles en raison d\'un dysfonctionnement du condensateur de flux.',
      one:
          '1 communauté est temporairement indisponible en raison d\'un dysfonctionnement du condensateur de flux.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Communauté temporairement indisponible';

  @override
  String get guildUnavailableDescription =>
      'Une erreur est survenue. Nous y travaillons.';

  @override
  String get guildNotFoundTitle =>
      'Ce n\'est pas la communauté que vous recherchez.';

  @override
  String get guildNotFoundDescription =>
      'La communauté que vous recherchez a peut-être été supprimée ou vous n\'y avez peut-être pas accès.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName est actuellement accessible uniquement aux membres de l’équipe $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'temporairement indisponible';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Réduire les MP dans un dossier';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Lorsqu\'elle est activée, les MP non lus dans la barre latérale des serveurs sont réduits dans un dossier sur le bouton $productName. Cliquez sur le bouton $productName lorsque vous êtes sur la page des MP pour développer ou réduire le dossier.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Ouvrir les communautés sur votre dernier salon';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Toucher une communauté vous amène directement au dernier salon que vous y avez consulté. Balayez vers la droite pour voir sa liste de salons.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Liste des salons';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Gérer le comportement de l\'indicateur de messages non lus pour les salons mis en sourdine dans les listes de salons.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Afficher l\'indicateur de messages non lus sur les salons mis en sourdine';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Lorsqu\'elle est activée, les salons mis en sourdine affichent un indicateur de non-lu atténué sur le côté gauche. Les mentions apparaissent toujours indépendamment de ce paramètre.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Actif en ce moment';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Contrôlez la façon dont \"Actifs maintenant\" apparaît dans l\'application.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Afficher « Actif en ce moment » sur l’écran d’accueil';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Affichez « Actif en ce moment » sur l’écran d’accueil pour retrouver vos amis actifs dans les salons vocaux. Vous verrez un aperçu, le contexte du salon, les personnes déjà présentes et un moyen de les rejoindre rapidement.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Contrôlez la visibilité des favoris dans toute l\'application.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Lorsqu\'elle est activée, vous pouvez mettre des salons en favoris et ils apparaîtront dans la section Favoris. Lorsqu\'elle est désactivée, tous les éléments d\'interface liés aux favoris (boutons, éléments de menu) seront masqués. Vos favoris existants seront conservés.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Étoilez des chaînes depuis l\'en-tête de chat pour les conserver ici.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Votre espace personnel pour accéder rapidement aux salons, messages privés et groupes que vous aimez. Appuyez sur l\'étoile de n\'importe quel salon pour l\'ajouter ici.';

  @override
  String get favoritesWelcomeTip =>
      'Pas pour vous ? Désactivez-le à tout moment.';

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
  String get favoritesCreateCategory => 'Créer une catégorie';

  @override
  String get favoritesCategoryNameLabel => 'Nom de la catégorie';

  @override
  String get favoritesHideMutedChannels => 'Masquer les salons mis en sourdine';

  @override
  String get favoritesShowMutedChannels =>
      'Afficher les salons mis en sourdine';

  @override
  String get favoritesSetNickname => 'Définir un surnom';

  @override
  String get favoritesNicknameLabel => 'Surnom';

  @override
  String get favoritesSaveNickname => 'Enregistrer le surnom';

  @override
  String get favoritesMoveToCategory => 'Déplacer vers la catégorie';

  @override
  String get favoritesUncategorized => 'Non classé';

  @override
  String get favoritesOtherCategory => 'Autre';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Cela masquera tous les éléments de l\'interface utilisateur liés aux favoris, y compris les boutons et les éléments de menu. Vos favoris existants seront conservés et pourront être réactivés à tout moment dans Paramètres > Avancé > Apparence.';

  @override
  String get favoritesDirectMessageSubtitle => 'Message privé';

  @override
  String get messagesMediaDisplayGroupTitle => 'Affichage';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Contrôlez la façon dont les messages, les médias et le contenu sont affichés.';

  @override
  String get messagesMediaMediaGroupTitle => 'Médias';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Personnalisez les préférences de taille des médias et les boutons.';

  @override
  String get messagesMediaInputGroupTitle => 'Saisie';

  @override
  String get messagesMediaInputGroupDescription =>
      'Personnalisez les paramètres de saisie des messages.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Barre latérale';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configurez l\'affichage de la barre latérale de la communauté.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Masquer les salons mis en sourdine par défaut';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Masquez automatiquement les chaînes masquées dans la barre latérale lorsque vous rejoignez de nouvelles communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Masquer les salons mis en sourdine par défaut ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Les salons mis en sourdine seront automatiquement masqués dans les nouvelles communautés que vous rejoindrez. Voulez-vous aussi appliquer ce réglage à toutes vos communautés actuelles ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Arrêter de masquer les salons mis en sourdine par défaut ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Les salons mis en sourdine des nouvelles communautés que vous rejoindrez ne seront plus masqués automatiquement. Souhaitez-vous également afficher les salons mis en sourdine dans toutes vos communautés existantes ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Appliquer à toutes les communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Afficher dans toutes les communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Nouvelles communautés uniquement';

  @override
  String get messagesMediaDisplaySectionTitle => 'Affichage des médias';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Contrôlez la façon dont les images, vidéos et autres médias sont affichés. Tous les médias sont redimensionnés et convertis. Les fichiers extrêmement volumineux qui ne peuvent pas être compressés en aperçu ne seront pas intégrés, quelles que soient ces paramètres.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Lorsqu\'ils sont publiés sous forme de liens vers le chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Lorsqu\'il est importé directement dans $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Aperçus des liens';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Contrôlez la façon dont les liens de sites Web sont prévisualisés dans le chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Afficher les aperçus des liens et les contenus intégrés';

  @override
  String get messagesMediaReactionsSectionTitle => 'Réactions';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Configurer les réactions emoji aux messages';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Afficher les réactions emoji sur les messages';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Contenu masqué';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Contrôler l\'affichage du contenu masqué';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Afficher le contenu masqué';

  @override
  String get messagesMediaSpoilersOnClickName => 'Au clic';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Afficher le contenu masqué au clic';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Dans les salons que je modère';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Toujours afficher le contenu masqué dans les salons où vous avez la permission « Gérer les messages »';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Toujours';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Toujours afficher les spoilers';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Préférences de taille des médias';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Personnalisez la taille d\'affichage maximale des médias intégrés et joints. Des tailles plus petites utilisent moins d\'espace d\'écran, tandis que des tailles plus grandes montrent plus de détails.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Médias à partir de liens (intégrations)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Pièces jointes téléchargées';

  @override
  String get messagesMediaSizeCompactName => 'Compact (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Taille de média plus petite';

  @override
  String get messagesMediaSizeComfortableName => 'Confortable (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Taille de média plus grande avec plus de détails';

  @override
  String get messagesMediaGifsSectionTitle => 'Comportement des GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Contrôler la façon dont les GIF sont insérés dans le chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Envoyer automatiquement les GIF sélectionnés';

  @override
  String get messagesMediaCameraUploadsSectionTitle =>
      'Téléchargements de la caméra';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Choisissez si les photos et vidéos prises avec l\'appareil photo intégré sont conservées sur votre appareil';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Enregistrer sur l’appareil';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Complétion automatique d\'expressions (complétion par deux-points)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Contrôler ce qui apparaît dans la complétion automatique d\'expressions lorsque vous tapez deux-points. Personnalisez les suggestions qui s\'affichent pour correspondre à vos préférences.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Afficher les emojis par défaut dans la saisie semi-automatique des expressions';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Afficher les emojis personnalisés dans la saisie semi-automatique des expressions';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Afficher les stickers dans la saisie semi-automatique des expressions';

  @override
  String get accessibilitySaturationTitle => 'Saturation';

  @override
  String get accessibilityVisualGroupTitle => 'Affichage';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Toujours souligner les liens';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Afficher le texte alternatif des images';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Afficher le texte alternatif sous les images lorsqu\'il est disponible.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Atténuer le texte barré';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Aperçus des messages privés';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Mode d\'aperçu des messages privés';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tous les messages';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Afficher les aperçus des messages pour toutes les conversations privées';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'MP non lus uniquement';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Afficher les aperçus de message uniquement pour les MP non lus';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Aucun';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Ne pas afficher les aperçus de messages dans la liste des MP';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Lecteur d\'écran';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Contrôlez le fonctionnement de $productName avec les lecteurs d\'écran.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Annoncer les nouveaux messages';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Les lecteurs d\'écran annoncent les nouveaux messages dès leur arrivée dans le salon ouvert. Les sons de notification ne sont pas affectés.';

  @override
  String get accessibilityTtsGroupTitle => 'Synthèse vocale';

  @override
  String get accessibilityTtsGroupDescription =>
      'Choisissez la vitesse de lecture à voix haute.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Vitesse de lecture vocale';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Écouter l\'exemple';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Échantillon de silence';

  @override
  String get accessibilityPreviewButtonLabel => 'Bouton d\'aperçu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Voici comment les liens s\'affichent : $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Aperçu de l\'utilisateur';

  @override
  String get accessibilityKeyboardGroupTitle => 'Clavier';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Afficher l\'anneau de focus sur la zone de texte du chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'La touche Échap quitte le mode clavier';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Afficher les raccourcis du menu contextuel';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Confirmer avant de lancer des appels';

  @override
  String get accessibilityAnimationGroupTitle => 'Animation';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'La réduction des animations est activée, les animations de contenu sont donc mises en pause par défaut. Vous pouvez toujours les réactiver pour les relancer.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Lire les emojis animés';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Lire les GIF automatiquement';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Lire automatiquement les GIF quand $productName est au premier plan';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Lecture malgré la réduction des animations.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Lecture mise en pause par la réduction des animations. Activez cette option pour continuer à lire les emojis animés.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Lecture mise en pause par la réduction des animations. Activez cette option pour continuer à lire les GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animations des stickers';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Préférence d\'animation des stickers';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Toujours animer';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Les stickers seront toujours animés';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animer lors de l\'interaction';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Les stickers s\'animeront quand vous appuierez dessus';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Les stickers s\'animeront lorsque vous les survolerez ou interagirez avec eux';

  @override
  String get accessibilityStickerNeverAnimateName => 'Ne jamais animer';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Les stickers ne seront jamais animés';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Toujours animé malgré la réduction des animations.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Le mouvement réduit limite l\'animation des autocollants à l\'interaction. Choisissez « Toujours animer » pour annuler cette option.';

  @override
  String get accessibilityMotionGroupTitle => 'Mouvement';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchroniser la réduction des animations avec le système';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Utilisez la préférence de réduction des animations du système de cet appareil ou personnalisez-la ci-dessous.';

  @override
  String get accessibilityReducedMotionOverrideLabel =>
      'Réduire les animations';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Désactiver les animations et les transitions. Actuellement contrôlé par les réglages de votre système.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Désactiver les animations et les transitions dans toute l\'application.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Vous pouvez contrôler les emojis, GIF et stickers animés dans l’onglet Animation.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Démarrer l\'appel ?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Voulez-vous vraiment démarrer cet appel ?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Démarrer l\'appel';

  @override
  String get accessibilityTtsSampleDescription =>
      'Écoutez l\'exemple de phrase prononcé à la vitesse choisie.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, je viens du futur. Je suis venu ici dans une machine à voyager dans le temps que vous avez inventée. Maintenant, j\'ai besoin de votre aide pour retourner en 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'La synthèse vocale n’est pas disponible sur cet appareil.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Échec de la lecture vocale. Réessayez ou vérifiez que la sortie audio fonctionne.';

  @override
  String get ttsSubstitutionUnknownUser => 'utilisateur inconnu';

  @override
  String get ttsSubstitutionUnknownRole => 'rôle inconnu';

  @override
  String get ttsSubstitutionUnknownChannel => 'salon inconnu';

  @override
  String get ttsSubstitutionCodeBlock => 'bloc de code';

  @override
  String get ttsSubstitutionSpoiler => 'contenu masqué';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '/ $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName a dit : $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'En réponse à $replyAuthorName, $authorName a dit : $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'a envoyé un sticker';

  @override
  String get ttsSentAttachment => 'a envoyé une pièce jointe';

  @override
  String ttsSentAttachments(int count) {
    return 'envoyé $count pièces jointes';
  }

  @override
  String get ttsSentEmbed => 'a envoyé un aperçu';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author a envoyé $summary';
  }

  @override
  String get dmListSentAnAttachment => 'A envoyé une pièce jointe';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username a épinglé un message dans ce salon.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username a ajouté $userName au groupe.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username a ajouté quelqu\'un au groupe.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username a quitté le groupe.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username a retiré $userName du groupe.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username a retiré quelqu\'un du groupe.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username a changé le nom du salon en $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username a modifié le nom du salon.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username a changé l\'icône du salon.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username a démarré un appel.';
  }

  @override
  String get systemCallJoinTheCall => 'Rejoindre l\'appel';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username a lancé un appel qui a duré $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Vous avez manqué un appel de $username qui a duré $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Vous avez manqué un appel de $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'quelques secondes';

  @override
  String get systemCallDurationMinute => 'une minute';

  @override
  String get systemCallDurationOneYear => '1 an';

  @override
  String get systemCallDurationOneMonth => '1 mois';

  @override
  String get systemCallDurationOneWeek => '1 semaine';

  @override
  String get systemCallDurationOneDay => '1 jour';

  @override
  String get systemCallDurationOneHour => '1 heure';

  @override
  String systemCallDurationYears(int count) {
    return '$count ans';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count mois';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count semaines';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count jours';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count heures';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minutes';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Mettez à jour $productName pour afficher ce message.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Confirmation de la connexion vocale';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous êtes déjà connecté à ce salon vocal depuis $count autres appareils. Que souhaitez-vous faire ?',
      one:
          'Vous êtes déjà connecté à ce salon vocal depuis 1 autre appareil. Que souhaitez-vous faire ?',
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
  String get voiceConnectionConfirmSwitch => 'Passer à cet appareil';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Rejoindre (garder les autres connexions)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ne rien faire, je ne veux pas rejoindre';

  @override
  String get voiceJoinFailedTitle => 'Impossible de rejoindre la voix';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Impossible de déconnecter vos autres appareils. Réessayez dans un instant.';

  @override
  String get voiceChannelJoin => 'Rejoindre le salon vocal';

  @override
  String get voiceCallJoin => 'Rejoindre l\'appel';

  @override
  String get voiceChannelJoinConnect => 'Se connecter à un salon vocal';

  @override
  String get voiceChannelNoConnectPermission =>
      'Vous n\'avez pas l\'autorisation de rejoindre ce salon vocal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Le son du microphone, la vidéo de la caméra et le contenu du partage d’écran sont chiffrés de bout en bout.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Le son du microphone, la vidéo de la caméra et le contenu du partage d’écran sont chiffrés de bout en bout.';

  @override
  String get voiceChannelE2eeBroken =>
      'Le chiffrement de bout en bout n’est pas disponible, car un participant utilise un client incompatible dans ce salon vocal.';

  @override
  String get voiceCallE2eeBroken =>
      'Le chiffrement de bout en bout n’est pas disponible, car un participant utilise un client incompatible dans cet appel.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ce client doit être mis à jour avant de rejoindre cet appel chiffré.';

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
      'Impossible de démarrer votre microphone. Vous êtes toujours dans l\'appel.';

  @override
  String get voiceChannelStatusConnecting => 'Connexion…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Appareil mobile';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Appareil de bureau';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Muted par la communauté';

  @override
  String get voiceParticipantTooltipMuted => 'Coupé';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Assourdi par la communauté';

  @override
  String get voiceParticipantTooltipDeafened => 'Son désactivé';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Connexion : $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Quitter';

  @override
  String get voiceControlMute => 'Couper le son';

  @override
  String get voiceControlUnmute => 'Rétablir le son';

  @override
  String get voiceControlDeafen => 'Désactiver le son';

  @override
  String get voiceControlUndeafen => 'Réactiver le son';

  @override
  String get voiceControlVideo => 'Vidéo';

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
  String get voiceControlFlipCamera => 'Retourner la caméra';

  @override
  String get voiceControlScreenShare => 'Partage d\'écran';

  @override
  String get voiceScreenShareNotificationText => 'Partage de votre écran.';

  @override
  String get voiceControlDisconnect => 'Déconnecter';

  @override
  String get voiceInChat => 'En chat vocal';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Échec de la connexion';

  @override
  String get voiceConnectionRetry => 'Réessayer';

  @override
  String get voiceConnectionDismiss => 'Ignorer';

  @override
  String get voiceCallControlsSheetLabel => 'Commandes de l\'appel vocal';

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
  String get voiceConnectionDisconnected => 'Déconnecté';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping : $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mesure de la latence...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Aller à $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Redimensionner la barre latérale';

  @override
  String get voiceConnectionTitle => 'Connexion vocale';

  @override
  String get voiceConnectionAdvancedStats => 'Avancé';

  @override
  String get voiceShowCallAvatars => 'Afficher les avatars d\'appel';

  @override
  String get voiceShowConnectionId => 'Afficher l\'ID de connexion';

  @override
  String get voiceAudioProcessing => 'Traitement audio';

  @override
  String get voiceConnectionSessionSection => 'Session';

  @override
  String get voiceConnectionDurationLabel => 'Durée';

  @override
  String get voiceConnectionParticipantsLabel => 'Participants';

  @override
  String get voiceConnectionNetworkSection => 'Réseau';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Gigue';

  @override
  String get voiceConnectionSendLabel => 'Envoyer';

  @override
  String get voiceConnectionReceiveLabel => 'Recevoir';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes min $seconds s';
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
    return '$bandwidth kbit/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Couper le micro';

  @override
  String get userAreaUnmuteMicrophone => 'Réactiver le micro';

  @override
  String get userAreaUserSettings => 'Paramètres utilisateur';

  @override
  String get voiceParticipantMenuViewProfile => 'Voir le profil';

  @override
  String get voiceParticipantMenuReport => 'Signaler';

  @override
  String get voiceParticipantMenuFocus => 'Mettre en avant cette personne';

  @override
  String get voiceParticipantMenuUnfocus => 'Désélectionner';

  @override
  String get voiceParticipantMenuCommunityMute => 'Couper le micro du membre';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Désactiver le son du membre';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume de l\'utilisateur';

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
  String get voiceParticipantMenuStreamVolume => 'Volume de la diffusion';

  @override
  String get voiceParticipantMenuStopStreaming => 'Arrêter le partage';

  @override
  String get voiceControlChat => 'Discussion';

  @override
  String get voiceCallViewModeLabel => 'Afficher';

  @override
  String get voiceCallViewModeGrid => 'Grille';

  @override
  String get voiceCallViewModeFocus => 'Mise en avant';

  @override
  String get voicePanelSettingsSectionTitle => 'Paramètres vocaux';

  @override
  String get voicePanelUseEarpieceLabel => 'Utiliser le récepteur';

  @override
  String get voiceOutputRouteSpeaker => 'Haut-parleur';

  @override
  String get voiceOutputRouteEarpiece => 'Récepteur';

  @override
  String get voiceOutputRouteHeadset => 'Écouteurs';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Changer la sortie audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Afficher uniquement les vidéos';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Afficher uniquement les participants qui ont leur caméra activée.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Afficher ma propre caméra';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioriser les intervenants';

  @override
  String get voiceTextChatShow => 'Afficher le chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '$count message non lu',
    );
    return 'Afficher le chat avec $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'La permission de la caméra est requise pour la vidéo.';

  @override
  String get voiceMicPermissionRequired =>
      'Autorisez l\'accès au micro pour réactiver votre micro dans cet appel.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Impossible de démarrer le partage d\'écran. Veuillez réessayer.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'La permission de partage d\'écran a été refusée.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Le partage d\'écran n\'est pas disponible sur cet appareil.';

  @override
  String get voiceWatchStream => 'Regarder la diffusion';

  @override
  String get voiceStopWatching => 'Arrêter de regarder';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Arrêter de regarder le flux actuel';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Plein écran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Quitter le plein écran';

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
  String get voiceOwnScreenShareTitle => 'Vous diffusez';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Votre flux est en direct pour les participants.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Vidéo d\'une personne que vous avez bloquée';

  @override
  String get voiceLiveBadge => 'En direct';

  @override
  String get dmVoiceViewCall => 'Voir l\'appel';

  @override
  String get dmVoiceCallFullScreen => 'Plein écran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Ouvrir l\'appel en plein écran';

  @override
  String get dmVoiceStripStatusConnecting => 'Connexion…';

  @override
  String get dmVoiceStripStatusInCall => 'En appel';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Appel vocal';

  @override
  String get dmVoiceCallBarConnecting => 'Connexion…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Appel direct';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Appel de groupe';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problème vocal';

  @override
  String get dmVoiceFullscreenTitle => 'Vocal';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Voix connectée';

  @override
  String get notificationsPageTitle => 'Notifications';

  @override
  String get notificationsFilterUnreads => 'Non lus';

  @override
  String get notificationsFilterMentions => 'Mentions';

  @override
  String get notificationsBookmarksTooltip => 'Messages enregistrés';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrer les mentions';

  @override
  String get notificationsMentionFiltersTitle => 'Filtres de mentions';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Inclure les mentions @everyone et @here';

  @override
  String get notificationsMentionIncludeRoles => 'Inclure les mentions de rôle';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Inclure toutes les mentions de la communauté';

  @override
  String get notificationsNoUnreadTitle => 'Aucun message non lu';

  @override
  String get notificationsNoUnreadBody => 'Vous êtes à jour.';

  @override
  String get notificationsNoMentionsTitle => 'Aucune mention récente';

  @override
  String get notificationsNoMentionsBody =>
      'Toutes les @mentions de vous apparaîtront ici pendant 7 jours.';

  @override
  String get notificationsMentionsEndTitle => 'Vous avez atteint la fin';

  @override
  String get notificationsMentionsEndBody =>
      'Vous avez vu toutes vos mentions récentes. Ne vous inquiétez pas, d\'autres apparaîtront bientôt ici.';

  @override
  String get notificationsJump => 'Aller à';

  @override
  String get notificationsRemoveMentionTooltip => 'Supprimer la mention';

  @override
  String get notificationsViewAllUnread => 'Voir tous les non lus';

  @override
  String get notificationsMarkAsRead => 'Marquer comme lu';

  @override
  String get notificationsExpand => 'Développer';

  @override
  String get notificationsCollapse => 'Réduire';

  @override
  String get notificationsMessageUnavailable =>
      'Ce message n\'a pas pu être chargé.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author vous a mentionné dans $place :';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author vous a répondu dans $place :';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author vous a mentionné :';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author vous a répondu :';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Envoyer une réponse';

  @override
  String get notificationsRecentActivity => 'Activité récente';

  @override
  String get notificationsRemoveNotification => 'Supprimer la notification';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining caractères restants';
  }

  @override
  String get characterCounterTooLong => 'Message trop long';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Les messages peuvent contenir jusqu\'à $maxLengthString caractères. Raccourcissez celui-ci pour l\'envoyer.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining caractères restants. Obtenez $productName pour écrire jusqu\'à $premiumMaxLength caractères.';
  }

  @override
  String get chatMessageFailedToSend => 'Échec de l\'envoi du message';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Échec de l\'envoi du message. Appuyez pour voir les options.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Votre message n\'a pas pu être délivré. C\'est généralement parce que vous ne partagez pas de communauté avec le destinataire ou que le destinataire n\'accepte les messages directs que de ses amis. Vous devrez peut-être également ajuster vos propres paramètres de confidentialité des messages directs dans $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Votre message n’a pas pu être envoyé. Vous devez finaliser votre inscription pour envoyer des messages privés.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Votre message n’a pas pu être envoyé. Vous devez finaliser votre inscription pour envoyer des messages.';

  @override
  String get chatSendFailureContentBlocked =>
      'Votre message n\'a pas pu être envoyé, car il a été signalé par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter l\'assistance.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Votre message n\'a pas pu être envoyé, car il a été signalé par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter les administrateurs de cette instance.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Votre message n\'a pas pu être délivré car il contient des emoji ou des autocollants pour adultes qui ne sont pas autorisés dans ce contexte.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Seul vous pouvez voir ce message.';

  @override
  String get chatClientSystemDismiss => 'Ignorer';

  @override
  String get privacyDashboardCommunicationSection => 'Communication';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Confidentialité du profil';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Amis et messages privés';

  @override
  String get privacyDashboardActivitySharingSection => 'Partage d’activité';

  @override
  String get privacyDashboardSensitiveContentSection => 'Contenu sensible';

  @override
  String get privacyDashboardDataExportSection => 'Exportation des données';

  @override
  String get privacyDashboardDataDeletionSection => 'Suppression des données';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Qui peut voir votre profil complet';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Amis et toutes les communautés';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Votre profil complet est visible par vos amis et par tous les membres de vos communautés';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Amis et petites communautés uniquement';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Votre profil complet est visible par vos amis et les membres de vos communautés de 200 membres ou moins';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Amis seulement';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Votre profil complet n\'est visible que par vos amis';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Demandes d\'ami';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Tout le monde';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Amis d\'amis';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Membres de la communauté';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Messages privés';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Autoriser les messages privés des membres de la communauté';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Autoriser les messages privés des bots de la communauté';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Appels entrants';

  @override
  String get privacyDashboardAllowedCallers => 'Appelants autorisés';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Bloquer tous les appels entrants';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Autoriser uniquement les amis à vous appeler (recommandé)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Autoriser les amis plus des groupes supplémentaires que vous choisissez';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Autoriser tout le monde à vous appeler, même des inconnus';

  @override
  String get privacyDashboardAdditionalGroups => 'Groupes supplémentaires';

  @override
  String get privacyDashboardRingBehavior => 'Comportement de la sonnerie';

  @override
  String get privacyDashboardSilentCalls =>
      'Appels silencieux de tout le monde';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Qui peut vous ajouter aux conversations de groupe';

  @override
  String get privacyDashboardAllowedInvites => 'Invitations autorisées';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Ne laissez personne vous ajouter à des discussions de groupe sans demander';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Autoriser uniquement les amis à vous ajouter sans demande (recommandé)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Autoriser les amis et d\'autres groupes à vous ajouter';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Autoriser n\'importe qui à vous ajouter à des discussions de groupe sans demander';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Activité vocale dans « Actif en ce moment »';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Partager votre activité vocale avec vos amis';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Partager l\'activité vocale avec tous les amis ?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Arrêter de partager l\'activité vocale avec tous les amis ?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Vous allez partager votre activité vocale avec tous vos amis actuels et futurs. Leur affichage sera mis à jour, et vous devrez attendre 24 heures avant de modifier à nouveau ce réglage.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Vous êtes sur le point d\'arrêter de partager votre activité vocale avec tous vos amis, y compris les futurs. Cela leur enverra une mise à jour et ne pourra être modifié à nouveau que dans 24 heures.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Oui, partager avec tous les amis';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Oui, arrêter le partage';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'De nouveau disponible dans $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Partage de l\'activité vocale mis à jour';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Impossible de mettre à jour le partage d\'activité vocale pour le moment';

  @override
  String get privacyDashboardDataExportDesc =>
      'Créez une archive téléchargeable de vos données de compte, y compris les messages et les URL de pièces jointes. La plupart des gens veulent tout, mais vous pouvez affiner la portée ci-dessous.';

  @override
  String get privacyDashboardExportMyData => 'Exporter mes données';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Supprimez définitivement vos messages dans les conversations privées, les conversations de groupe et les communautés. L’opération s’exécute en arrière-plan. Vous recevrez un message privé une fois qu’elle sera terminée.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Supprimer mes messages';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Autoriser les messages privés des membres de la communauté ?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Bloquer les messages privés des membres de la communauté ?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Autoriser les bots à vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Empêcher les bots de vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Voulez-vous aussi autoriser les messages privés des membres de vos communautés actuelles ?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Voulez-vous aussi bloquer les messages privés des membres de vos communautés actuelles ?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Voulez-vous aussi autoriser les bots de vos communautés actuelles à vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Voulez-vous aussi bloquer les bots de vos communautés existantes ?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Vous pouvez également modifier ce réglage par communauté en appuyant longuement sur le nom de la communauté et en sélectionnant Paramètres de confidentialité.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Autoriser pour toutes les communautés';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Bloquer pour toutes les communautés';

  @override
  String get privacyDashboardDmConfirmSkip => 'Passer cette étape';

  @override
  String get privacyDashboardDataRequestGoBack => 'Retour';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Exporter mes données';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Supprimer mes messages';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Nous traiterons cette demande dès que possible. Vous recevrez un e-mail lorsque votre archive sera prête.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Nous traiterons cela dès que possible. Vous recevrez un message privé de notre part une fois l’opération terminée.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Éléments à inclure';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Tout';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exporte tous les messages que vous avez envoyés, ainsi que tous les paramètres de votre compte, vos adhésions et vos métadonnées.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Sélection personnalisée';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Choisissez les types de conversations, les communautés et la période à inclure dans l\'archive.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Choisir ce qu\'il faut inclure';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Choisissez les types de conversations à nettoyer.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Uniquement les endroits auxquels je n\'ai plus accès';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Supprimer uniquement les messages des communautés et des MP de groupe que vous avez quittés ou dont vous avez été retiré.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Quelles conversations';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Sélectionnez les types de conversations à inclure.';

  @override
  String get privacyDashboardDataRequestKindDms => 'MP ouverts';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'MP fermés';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'MP de groupe';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communautés';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Quelles communautés';

  @override
  String get privacyDashboardDataRequestGuildFilterMode =>
      'Filtrer les communautés';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Inclure tout sauf la sélection';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Seulement ceux sélectionnés';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Vous ne faites partie d\'aucune communauté pour le moment.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Période';

  @override
  String get privacyDashboardDataRequestDateMode => 'Période';

  @override
  String get privacyDashboardDataRequestAllTime => 'Toute la période';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Plage personnalisée';

  @override
  String get privacyDashboardDataRequestStartDate => 'Date de début';

  @override
  String get privacyDashboardDataRequestEndDate => 'Date de fin';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Laissez l\'un des champs vide pour laisser cette extrémité de la période illimitée.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Sélectionnez au moins un type de conversation à inclure.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'La date de début doit être antérieure à la date de fin.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Vérifier et confirmer';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Nous allons créer une archive téléchargeable de tous les messages que vous avez envoyés et vous enverrons un e-mail lorsqu\'elle sera prête. Le lien de téléchargement dans cet e-mail expirera après 7 jours.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Nous allons créer une archive téléchargeable correspondant aux filtres ci-dessous et vous enverrons un e-mail lorsqu\'elle sera prête. Le lien de téléchargement dans cet e-mail expirera après 7 jours.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Supprimer définitivement les messages qui correspondent aux filtres ci-dessous. Cette action est irréversible.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Une fois lancée, cette action est irréversible. Nous vous enverrons un message privé une fois terminée.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Demander l\'exportation';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Supprimer les messages';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Portée';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Conversations';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communautés';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Période';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Aucun';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'À partir du $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Jusqu\'au $end';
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
      other: '$count communautés',
      one: '$count communauté',
    );
    return 'Toutes sauf $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communautés',
      one: '$count communauté',
    );
    return 'Seulement $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Messages privés ouverts';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Conversations privées fermées';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Messages privés (ouverts et fermés)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'MP de groupe';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communautés';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0 et $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Impossible de charger les paramètres de confidentialité';

  @override
  String get privacyDashboardRetry => 'Réessayer';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Impossible de sauvegarder les paramètres du contenu sensible.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'La demande n\'a pas pu être complétée.';

  @override
  String get chatMessageDeleteFailed => 'Échec de la suppression du message';

  @override
  String get chatMessageAddReaction => 'Ajouter une réaction';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Appuyez deux fois sur un message pour';

  @override
  String get doubleTapEditHint =>
      'Touchez deux fois votre propre message pour le modifier';

  @override
  String get doubleTapReactionEdit => 'Modifier';

  @override
  String get doubleTapReactionEditTitle => 'Modifier la valeur par défaut';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Choisir l\'emoji du double appui';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gestes';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Configurez le double toucher et le balayage sur les messages.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji de réaction';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Utilisé lorsque le double toucher est réglé pour ajouter une réaction.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Action du double toucher';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Ajouter une réaction';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Ajoute votre emoji de double toucher par défaut en tant que réaction.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Modifier le message';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Ouvre l\'éditeur sur les messages que vous avez envoyés. Les autres messages ne sont pas concernés.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Aucune';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Le double toucher est désactivé.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Balayer de droite à gauche';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Balayer pour répondre';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Balayez un message pour y répondre, et maintenez appuyé pour modifier vos propres messages.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Afficher les détails du salon';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Balayez un message ou touchez l\'en-tête du salon pour ouvrir les détails du salon dans un panneau latéral.';

  @override
  String get chatMessageEdit => 'Modifier le message';

  @override
  String get chatMessageReply => 'Répondre';

  @override
  String get notificationReplyPlaceholder => 'Message';

  @override
  String get notificationReplyFailed => 'Impossible d\'envoyer la réponse';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get notificationChannelDirectMessages => 'Messages privés';

  @override
  String get notificationChannelForumPosts => 'Nouvelles publications du forum';

  @override
  String get notificationChannelMessagesSilent => 'Messages sans son';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Messages privés sans son';

  @override
  String get notificationChannelDescription => 'Messages et alertes';

  @override
  String get notificationNewMessageFallback => 'Nouveau message';

  @override
  String get notificationLocalUserName => 'Moi';

  @override
  String get notificationGroupDmTitle => 'Groupe privé';

  @override
  String get notificationUnknownSender => 'Inconnu';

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
  String get chatMessageForward => 'Transférer';

  @override
  String get forwardMessageTitle => 'Transférer le message';

  @override
  String get forwardSearchHint => 'Rechercher des salons ou des MP';

  @override
  String get forwardDirectMessagesSection => 'Messages privés';

  @override
  String get forwardCommentHint => 'Ajouter un commentaire (facultatif)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Envoyer ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Aucun salon trouvé';

  @override
  String get forwardSuccessToast => 'Message transféré';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Les commentaires sont indisponibles car un salon sélectionné a le mode lent activé.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'En attente de l\'expiration du mode lent dans un ou plusieurs salons sélectionnés.';

  @override
  String get slowmodeRateLimitedTitle => 'Mode lent activé';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Le mode lent est activé — attendez $duration avant d\'envoyer un autre message.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Le téléchargement direct est désactivé pendant le mode lent.';

  @override
  String get shareMediaTitle => 'Partager sur';

  @override
  String get shareMediaMessageHint => 'Ajouter un message facultatif…';

  @override
  String get shareMediaSendButton => 'Envoyer';

  @override
  String get shareMediaSuccessToast => 'Média partagé';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Partagé vers $count destinations';
  }

  @override
  String get shareMediaFailedToast => 'Échec du partage des médias';

  @override
  String get forwardDestinationNoSendPermission =>
      'Vous ne pouvez pas envoyer de messages ici';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Vous ne pouvez pas intégrer de liens ici';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Vous ne pouvez pas joindre de fichiers ici';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'L\'envoi de messages est désactivé dans cette communauté';

  @override
  String get forwardDestinationTimedOut =>
      'Vous êtes en période d\'attente dans cette communauté';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Mode lent - attendez $remaining';
  }

  @override
  String get chatMessageCopyText => 'Copier le message';

  @override
  String get chatMessageCopyEmbedText => 'Copier le texte intégré';

  @override
  String get chatMessageTranslate => 'Traduire';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Traduit depuis $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Voir l\'original';

  @override
  String get chatMessageSeeTranslation => 'Voir la traduction';

  @override
  String get chatMessageTranslating => 'Traduction en cours…';

  @override
  String get chatMessageTranslateFailed => 'Impossible de traduire ce message.';

  @override
  String get chatMessageTranslateUnavailable =>
      'La traduction n\'est pas disponible sur cet appareil.';

  @override
  String get chatMessageSpeak => 'Lire le message à voix haute';

  @override
  String get chatMessageStopSpeaking => 'Arrêter la lecture vocale';

  @override
  String get chatMessagePin => 'Épingler le message';

  @override
  String get chatMessageUnpin => 'Désépingler le message';

  @override
  String get chatMessageUnpinIt => 'Désépingler';

  @override
  String get chatMessageBookmark => 'Enregistrer le message';

  @override
  String get chatMessageRemoveBookmark => 'Retirer des messages enregistrés';

  @override
  String get chatMessageMarkAsUnread => 'Marquer comme non lu';

  @override
  String get chatMessageCopyMessageLink => 'Copier le lien du message';

  @override
  String get chatMessageOpenLink => 'Ouvrir le lien';

  @override
  String get chatMessageCopyLink => 'Copier le lien';

  @override
  String get chatMessageCopyMessageId => 'Copier l\'ID du message';

  @override
  String get chatMessageViewReactions => 'Voir les réactions';

  @override
  String get chatMessageRemoveAllReactions => 'Supprimer toutes les réactions';

  @override
  String get chatMessageDebug => 'Déboguer le message';

  @override
  String get messageAlertNote => 'Note';

  @override
  String get messageAlertTip => 'Astuce';

  @override
  String get messageAlertImportant => 'Important';

  @override
  String get messageAlertWarning => 'Attention';

  @override
  String get messageAlertCaution => 'Attention';

  @override
  String get chatMessageDebugSheetTitle => 'Déboguer le message';

  @override
  String get chatMessageDebugCopyJson => 'Copier le JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON du message copié dans le presse-papiers';

  @override
  String get chatReactionsSheetTitle => 'Réactions';

  @override
  String get chatReactionsSheetEmpty => 'Personne n\'a encore réagi avec ça.';

  @override
  String get chatReactionAddFailed => 'Impossible d\'ajouter la réaction';

  @override
  String get chatReactionRemoveFailed => 'Impossible de supprimer la réaction';

  @override
  String get chatMessageReport => 'Signaler le message';

  @override
  String get reportFlowTitleMessage => 'Signaler le message';

  @override
  String get reportFlowTitleUserProfile => 'Signaler le profil';

  @override
  String get reportFlowTitleCommunity => 'Signaler la communauté';

  @override
  String get reportFlowSummaryTitle => 'Vérifier votre signalement';

  @override
  String get reportFlowSummarySubtitle =>
      'Vérifiez que tout est correct avant d\'envoyer.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Ne signalez que ce que vous pensez sincèrement contraire aux règles. L\'utilisation abusive des signalements va à l\'encontre de nos $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'règles de la communauté';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Ne signalez que ce que vous pensez sincèrement contraire aux règles, et veuillez ne pas envoyer deux fois le même signalement.';

  @override
  String get reportFlowSelectedMessage => 'Message que vous signalez';

  @override
  String get reportFlowSelectedPerson => 'Personne que vous signalez';

  @override
  String get reportFlowSelectedCommunity => 'Communauté que vous signalez';

  @override
  String get reportFlowReportCategory => 'Vos réponses';

  @override
  String get reportFlowSubmit => 'Envoyer le signalement';

  @override
  String get reportFlowBack => 'Retour';

  @override
  String get reportFlowNext => 'Suivant';

  @override
  String get reportFlowDone => 'Terminé';

  @override
  String get reportFlowThankYouTitle => 'Signalement envoyé';

  @override
  String get reportFlowThankYouNoReportTitle => 'Merci d\'avoir signalé ceci';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'L\'équipe de sécurité de $productName examinera votre signalement. Nous ne révélerons pas que cela vient de vous.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Les administrateurs de cette instance examineront votre signalement. Nous ne révélerons pas que cela vient de vous.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Merci de nous en avoir informés. Cela n\'enfreint pas nos règles à lui seul, donc nous n\'avons pas envoyé de signalement. Si cela vise quelqu\'un ou contient des insultes, signalez-le à nouveau et choisissez « Contenu abusif ou nuisible ».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Merci de nous en avoir informés. Cela n\'enfreint pas nos règles à lui seul, donc nous n\'avons pas envoyé de signalement.';

  @override
  String get reportFlowMoreYouCanDo => 'Vos options';

  @override
  String reportFlowBlockName(String name) {
    return 'Bloquer $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Masque ses messages et l\'empêche de vous envoyer des messages';

  @override
  String get reportFlowBlockButton => 'Bloquer';

  @override
  String get reportFlowBlockedButton => 'Bloqué';

  @override
  String get reportFlowUrgentBanner =>
      'Si quelqu\'un est en danger immédiat, contactez d\'abord les services d\'urgence locaux.';

  @override
  String get reportFlowLoadFailed =>
      'Impossible de charger le formulaire de signalement.';

  @override
  String get reportFlowTryAgain => 'Réessayer';

  @override
  String get reportFlowOutdated =>
      'Le formulaire de signalement a changé. Veuillez recommencer.';

  @override
  String get reportFlowAlreadyReported => 'Vous avez déjà signalé ce message.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Vous avez déjà signalé ce profil aujourd\'hui.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Vous avez déjà signalé cette communauté.';

  @override
  String get reportFlowRateLimited =>
      'Vous envoyez des signalements trop rapidement. Réessayez plus tard.';

  @override
  String get reportFlowSubmitFailed =>
      'Votre signalement n\'a pas pu être envoyé. Réessayez.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Finalisez votre inscription et vérifiez votre adresse e-mail pour envoyer des signalements.';

  @override
  String get chatMessageSuppressEmbeds => 'Masquer les contenus intégrés';

  @override
  String get chatMessageUnsuppressEmbeds => 'Réafficher les contenus intégrés';

  @override
  String get chatMessageDelete => 'Supprimer le message';

  @override
  String get chatMessageDeleteConfirmTitle => 'Supprimer le message';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Êtes-vous sûr de vouloir supprimer ce message ?';

  @override
  String get chatMessageDeleteAttachment => 'Supprimer la pièce jointe';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Voulez-vous vraiment supprimer cette pièce jointe ?';

  @override
  String get chatMessageEditAttachmentAltText => 'Modifier le texte alternatif';

  @override
  String get chatMessageMore => 'Plus';

  @override
  String get chatEditingMessage => 'Modification du message';

  @override
  String get chatReplyOriginalDeleted => 'Le message original a été supprimé';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Échec du chargement du message d\'origine';

  @override
  String get chatReplyAttachedMedia =>
      'Le message contient des médias en pièce jointe';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages bloqués',
      one: '1 message bloqué',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages suspects de spam',
      one: '1 message suspect de spam',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Réponse masquée car l\'auteur original est bloqué.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Réponse masquée car l\'auteur original a été signalé comme spammeur.';

  @override
  String get devMarkAsSpamLocally => 'Marquer comme spam localement';

  @override
  String get devIgnoreSpamFlag => 'Ignorer le signalement de spam';

  @override
  String get chatMessagesLoadError => 'Impossible de charger les messages.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Échec du chargement des messages';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Remplacer la préférence de mention ?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname préfère être mentionné dans les réponses. Envoyer sans la mention quand même ?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname préfère les réponses sans @mention. Envoyer avec la mention quand même ?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignorer la préférence';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Cliquez pour désactiver la notification de l\'utilisateur à qui vous répondez.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Cliquez pour activer la notification de l\'utilisateur à qui vous répondez.';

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
      'Mentionner l\'utilisateur répondu';

  @override
  String get chatReplyMentionOn => 'ACTIVÉE';

  @override
  String get chatReplyMentionOff => 'DÉSACTIVÉE';

  @override
  String chatReplyingTo(String authorName) {
    return 'En réponse à $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Transféré depuis $source';
  }

  @override
  String get chatForwardedLabel => 'Transféré';

  @override
  String get chatForwardedFromLabel => 'Transféré depuis';

  @override
  String get chatReplyCancel => 'Annuler la réponse';

  @override
  String get chatEditMessageHint => 'Modifier le message';

  @override
  String get chatEditNoChanges => 'Aucune modification à enregistrer';

  @override
  String get chatEditFailed => 'Votre message n\'a pas été mis à jour';

  @override
  String get chatEditFailedEditAgain => 'Modifier à nouveau';

  @override
  String get chatChannelNotReady =>
      'Ce salon n\'est pas encore prêt. Veuillez réessayer dans un moment.';

  @override
  String get chatMessageEdited => '(modifié)';

  @override
  String get chatMessageSilent => 'Ceci était un message @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Aujourd\'hui à $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Hier à $time';
  }

  @override
  String get mediaViewerImagePreview => 'Aperçu de l\'image';

  @override
  String get mediaViewerClose => 'Fermer la visionneuse de médias';

  @override
  String get mediaViewerOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get mediaViewerOptions => 'Options des médias';

  @override
  String get mediaViewerCopyLink => 'Copier le lien';

  @override
  String get mediaViewerForward => 'Transférer';

  @override
  String get mediaViewerZoomIn => 'Zoom avant';

  @override
  String get mediaViewerZoomOut => 'Zoom arrière';

  @override
  String get mediaViewerPreviousAttachment => 'Pièce jointe précédente';

  @override
  String get mediaViewerNextAttachment => 'Pièce jointe suivante';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Pièce jointe $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Ignorer';

  @override
  String get videoPlayerPlay => 'Lire';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Vitesse de lecture ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Plein écran';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Afficher/masquer les commandes vidéo';

  @override
  String get chatAttachmentVideoMute => 'Mettre la vidéo en sourdine';

  @override
  String get chatAttachmentVideoUnmute => 'Activer le son de la vidéo';

  @override
  String get chatAttachmentVideoPlay => 'Lire la vidéo';

  @override
  String get chatAttachmentVideoPause => 'Mettre la vidéo en pause';

  @override
  String get chatAttachmentVideoProgress => 'Progression de la vidéo';

  @override
  String get chatVideoPlaybackFailed => 'Impossible de lire cette vidéo.';

  @override
  String get chatImageCouldNotLoad => 'Impossible de charger cette image.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Notifier les utilisateurs ayant ce rôle et autorisés à voir ce salon.';

  @override
  String get composerAutocompleteSuggestions => 'Suggestions';

  @override
  String get composerAutocompleteCommandsHeading => 'Commandes';

  @override
  String get composerAutocompleteChoicesHeading => 'Choix';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Arguments facultatifs';

  @override
  String get composerAutocompleteStickersHeading => 'Stickers';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojis';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Aucun GIF trouvé';

  @override
  String get composerCommandShrugDescription =>
      'Ajoute ¯\\_(ツ)_/¯ à votre message.';

  @override
  String get composerCommandTableflipDescription =>
      'Ajoute (╯°□°)╯︵ ┻━┻ à votre message.';

  @override
  String get composerCommandUnflipDescription =>
      'Ajoute ┬─┬ ノ( ゜-゜ノ) à votre message.';

  @override
  String get composerCommandMeDescription =>
      'Envoyer un message d\'action (s\'affiche en italique).';

  @override
  String get composerCommandSpoilerDescription =>
      'Envoyer un message spoiler (masqué par des balises spoiler).';

  @override
  String get composerCommandTtsDescription =>
      'Envoyer un message de synthèse vocale.';

  @override
  String get composerCommandNickDescription =>
      'Modifier votre surnom dans cette communauté.';

  @override
  String get composerCommandKickDescription =>
      'Expulser un membre de cette communauté.';

  @override
  String get composerCommandBanDescription =>
      'Bannir un membre de cette communauté.';

  @override
  String get composerCommandMsgDescription =>
      'Envoyer un message privé à un utilisateur.';

  @override
  String get composerCommandSavedDescription => 'Envoyer un média enregistré.';

  @override
  String get composerCommandStickerDescription => 'Envoyer un sticker.';

  @override
  String get composerCommandGifDescription => 'Rechercher et envoyer un GIF.';

  @override
  String get composerCommandMemberOption => 'Le membre à cibler.';

  @override
  String get composerCommandReasonOption => 'Raison (facultative).';

  @override
  String get composerCommandMessageOption => 'Le message à envoyer.';

  @override
  String get composerCommandQueryOption => 'Ce qu\'il faut rechercher.';

  @override
  String get composerCommandNicknameOption =>
      'Votre nouveau surnom, ou laissez vide pour le réinitialiser.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Quantité d\'historique de messages récents du membre à supprimer.';

  @override
  String get composerCommandDeleteMessagesNone => 'Ne pas supprimer';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Les $count derniers jours';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 dernières heures';

  @override
  String get composerCommandOptionRequired =>
      'Cette option est requise. Veuillez fournir une valeur.';

  @override
  String get composerCommandClear => 'Effacer la commande';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Vous avez remplacé votre surnom **$previousNickname** par **$newNickname** dans cette communauté.';
  }

  @override
  String get composerCommandUnknownUser => 'Utilisateur inconnu';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Impossible d\'envoyer un message à **$username**. Il/Elle a peut-être désactivé les MP ou vous a bloqué(e).';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count de plus';
  }

  @override
  String get addGuildModalTitle => 'Ajouter une communauté';

  @override
  String get addGuildModalLandingDescription =>
      'Créez une nouvelle communauté ou rejoignez-en une existante.';

  @override
  String get addGuildCreateCommunity => 'Créer une communauté';

  @override
  String get addGuildJoinCommunity => 'Rejoindre la communauté';

  @override
  String get addGuildImportDiscordTemplate => 'Importer un modèle Discord';

  @override
  String get addGuildJoinTitle => 'Rejoindre une communauté';

  @override
  String get addGuildJoinDescription =>
      'Saisissez le lien d\'invitation pour rejoindre une communauté.';

  @override
  String get addGuildInviteLinkLabel => 'Lien d\'invitation';

  @override
  String get addGuildJoinSubmit => 'Rejoindre la communauté';

  @override
  String get addGuildInviteInvalid =>
      'Cette invitation est invalide ou a expiré.';

  @override
  String get addGuildCreateTitle => 'Créer une communauté';

  @override
  String get addGuildCreateDescription =>
      'Créez une communauté pour discuter avec vos amis.';

  @override
  String get addGuildCreateNameLabel => 'Nom de la communauté';

  @override
  String get addGuildCreateSubmit => 'Créer une communauté';

  @override
  String get addGuildCreateFailed =>
      'Impossible de créer la communauté. Veuillez réessayer.';

  @override
  String get addGuildCreateClaimTitle => 'Finalisez votre inscription';

  @override
  String get addGuildCreateClaimDescription =>
      'Vous devez finaliser votre inscription avant de pouvoir créer une communauté.';

  @override
  String get addGuildCreateVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir créer une communauté.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Les icônes animées ne sont pas prises en charge lors de la création d’une nouvelle communauté. Utilisez une image statique.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'En créant une communauté, vous acceptez de suivre et de respecter les ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Règles de la communauté $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Cette instance est une communauté unique, les communautés supplémentaires ne peuvent donc pas être créées.';

  @override
  String get addGuildCreateChangeIcon => 'Changer l\'icône';

  @override
  String get addGuildCreateIconLabel => 'Icône de la communauté';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. 10 Mo max. Recommandé : 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Collez une URL de modèle Discord pour importer sa structure dans une nouvelle communauté.';

  @override
  String get addGuildImportUrlLabel => 'URL du modèle';

  @override
  String get addGuildImportUrlInvalid =>
      'Entrez une URL ou un code de modèle Discord valide.';

  @override
  String get addGuildImportFetchFailed =>
      'Impossible de récupérer le modèle de communauté. Le modèle peut ne pas exister ou le service externe est indisponible.';

  @override
  String get addGuildImportInvalidResponse =>
      'Cela ne ressemble pas à une réponse de modèle valide.';

  @override
  String get addGuildImportTemplateLabel => 'Modèle';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount textuels, $voiceChannelCount vocaux, $categoryCount catégories, $roleCount rôles';
  }

  @override
  String get addGuildImportRemoveIcon => 'Supprimer l\'icône';

  @override
  String get addGuildImportTemplateInvalid =>
      'Les données du modèle de communauté sont invalides ou malformées.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Supprimer toutes les réactions';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Êtes-vous sûr de vouloir supprimer toutes les réactions de ce message ?';

  @override
  String get chatMessagePinConfirm => 'Épingler';

  @override
  String get chatMessagePinConfirmDescription =>
      'Épingler ce message au salon pour que tout le monde puisse le voir.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Désépingler le message';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Renvoyer cet élément épinglé dans le passé ?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username a épinglé $messageLink dans ce salon. Voir $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'un message';

  @override
  String get systemPinMessageAllPinsLink => 'tous les messages épinglés';

  @override
  String get channelPinsEmptyTitle => 'Aucun message épinglé';

  @override
  String get channelPinsEmptyDescription =>
      'Les messages épinglés s\'affichent ici.';

  @override
  String get channelDetailsFallbackTitle => 'Détails';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Discussion de groupe · $count membres';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Fermer votre conversation avec $name ?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Quitter $name ?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Paramètres du salon';

  @override
  String get channelDetailsGroupSettingsTitle => 'Paramètres du groupe';

  @override
  String get channelDetailsDmSettingsTitle => 'Paramètres des messages privés';

  @override
  String get channelDetailsInvitePeople => 'Inviter des personnes';

  @override
  String get channelDetailsCopyLink => 'Copier le lien';

  @override
  String get channelMenuCopyChannelLink => 'Copier le lien du salon';

  @override
  String get channelMenuCopyRedirectLink => 'Copier le lien de redirection';

  @override
  String get channelDetailsAddFriendsToGroup => 'Ajouter des amis au groupe';

  @override
  String get channelDetailsGroupInvites => 'Invitations de groupe';

  @override
  String get channelDetailsEditChannel => 'Modifier le salon';

  @override
  String get channelDetailsDeleteChannel => 'Supprimer le salon';

  @override
  String get channelSettingsEditCategory => 'Modifier la catégorie';

  @override
  String get channelSettingsTabOverview => 'Vue d’ensemble';

  @override
  String get channelSettingsTabPermissions => 'Permissions';

  @override
  String get channelSettingsTabInvites => 'Invitations';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Supprimer le salon';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Êtes-vous sûr de vouloir supprimer $channelName ? Cette action est irréversible.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Êtes-vous sûr de vouloir supprimer $categoryName ? Cette action est irréversible.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Supprimer la catégorie';

  @override
  String get channelSettingsChannelUpdated => 'Salon mis à jour';

  @override
  String get channelSettingsChannelName => 'Nom du salon';

  @override
  String get channelSettingsCategoryName => 'Nom de la catégorie';

  @override
  String get channelSettingsMyCategory => 'Ma catégorie';

  @override
  String get categoryExpandCategory => 'Développer la catégorie';

  @override
  String get categoryCollapseCategory => 'Réduire la catégorie';

  @override
  String get categoryExpandAllCategories => 'Développer toutes les catégories';

  @override
  String get categoryCollapseAllCategories => 'Réduire toutes les catégories';

  @override
  String get categoryMuteCategory =>
      'Désactiver les notifications de la catégorie';

  @override
  String get categoryUnmuteCategory =>
      'Réactiver les notifications de la catégorie';

  @override
  String get categoryCopyCategoryId => 'Copier l\'ID de la catégorie';

  @override
  String get categoryIdCopied => 'ID de catégorie copié';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Général';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Sujet';

  @override
  String get channelSettingsTopicPlaceholder => 'Ajouter un sujet à ce salon';

  @override
  String get channelSettingsInsertEmoji => 'Insérer un emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Le sujet du salon est trop long.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Raccourcissez le sujet et réessayez.';

  @override
  String get channelSettingsSlowmode => 'Mode lent';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Attendre entre les messages. « $bypassSlowmodePermissionLabel » peut contourner cette limite.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Désactivé';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds secondes';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours heures';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minute';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour heure';
  }

  @override
  String get channelSettingsVoiceQuality => 'Qualité vocale';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Un débit binaire plus élevé = meilleure qualité et utilisation plus importante de la bande passante.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limite de participants';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Nombre maximum de membres pouvant rejoindre en même temps. 0 signifie illimité.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
      zero: '∞ Aucune limite',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limite de connexions';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Nombre maximal de connexions actives qu\'un membre peut maintenir dans ce salon.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connexions',
      one: '1 connexion',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Région vocale';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Sélectionnez une région vocale pour ce canal. Automatique utilise la région la plus proche.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatique';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Impossible de charger les régions vocales';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Réessayez dans un instant.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Ignorer le réglage de niveau $scopeLevel pour ce canal. Le contenu pour adultes est affiché derrière un filtre avant l\'entrée.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Hériter';

  @override
  String get channelSettingsMatureContentOn => 'Activé';

  @override
  String get channelSettingsMatureContentOff => 'Désactivé';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Marquer cette chaîne pour du contenu pour adultes.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Laisser ce canal sans restriction pour le contenu pour adultes.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Hérité de $inheritedSourceLabel : activé';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Hérité de $inheritedSourceLabel : désactivé';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Catégorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Communauté';

  @override
  String get channelSettingsContentWarningToggle =>
      'Afficher un avertissement de contenu dans ce salon';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Active une invite de consentement avant d\'entrer dans ce canal.';

  @override
  String get channelSettingsContentWarningText =>
      'Texte d\'avertissement personnalisé';

  @override
  String get channelSettingsContentWarningDefault => 'Ce contenu est sensible.';

  @override
  String get channelSettingsUnknownRole => 'Rôle inconnu';

  @override
  String get channelSettingsUnknownUser => 'Utilisateur inconnu';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Permissions spécifiques';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Modifier l\'accès pour $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Retour aux permissions spécifiques';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Configurer l\'accès de base pour ce salon';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Configurer les permissions spécifiques à ce rôle';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Configurer les permissions spécifiques à ce membre';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Rechercher des permissions…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Accès au salon mis à jour';

  @override
  String get channelSettingsPermissionsTitle => 'Contrôle d\'accès';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ce salon est synchronisé avec la catégorie parente ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ce salon n\'est pas synchronisé avec la catégorie parente ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchroniser avec la catégorie';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Salon synchronisé avec la catégorie parente';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Ajouter des permissions spécifiques';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rechercher des rôles ou des membres…';

  @override
  String get channelSettingsDeleteInvite => 'Supprimer l\'invitation';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Supprimer cette invitation ? Cette action est irréversible.';

  @override
  String get channelSettingsCopyInviteCode => 'Copier le code d\'invitation';

  @override
  String get channelSettingsCopyInviteUrl => 'Copier le lien d\'invitation';

  @override
  String get channelSettingsWebhookCreated => 'Webhook créé';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Échec de la création du webhook';

  @override
  String get channelSettingsCreateWebhook => 'Créer un webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Gérez les liens d’invitation pour ce salon.';

  @override
  String get channelSettingsInvitesCreate => 'Créer une invitation';

  @override
  String get channelSettingsInvitesEmpty => 'Aucun lien d\'invitation';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ce salon n’a pas encore de liens d’invitation. Créez-en un pour inviter des personnes à le rejoindre.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des liens d\'invitation pour ce salon. Veuillez réessayer.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Gérez les webhooks entrants qui peuvent publier des messages dans ce salon.';

  @override
  String get channelSettingsWebhooksEmpty => 'Aucun webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Aucun webhook n\'est configuré pour ce salon. Créez un webhook pour permettre aux applications externes de publier des messages.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ce salon ne prend pas en charge les webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour afficher et modifier les webhooks de ce canal.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Échec du chargement des webhooks';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des webhooks pour ce salon. Veuillez réessayer.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Créé par $creator le $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Importer une image';

  @override
  String get channelSettingsWebhooksRemove => 'Supprimer';

  @override
  String get channelSettingsWebhooksName => 'Nom';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nom du webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Salon';

  @override
  String get channelSettingsWebhooksUrl => 'URL du webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Copier l\'URL du webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Supprimer le webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Impossible de supprimer ce webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Supprimer ce webhook ? Cette action est irréversible.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Réessayez dans un instant.';

  @override
  String get channelMenuOpenChat => 'Ouvrir le chat';

  @override
  String get channelMenuDuplicateChannel => 'Dupliquer le salon';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Le nouveau salon reprendra les permissions de $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Le nouveau salon vocal reprendra les permissions, la limite d\'utilisateurs et le débit binaire de $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Déplacer vers une catégorie';

  @override
  String get channelMenuNoCategory => 'Aucune catégorie';

  @override
  String get channelMoveCategoryFullTitle => 'Catégorie pleine';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Cette catégorie contient déjà le nombre maximal de $maxChannelsPerCategory salons.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Réinitialiser l’acceptation des contenus pour adultes';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Supprimer vos messages dans ce salon ?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Tous les messages que vous avez envoyés dans ce salon seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Supprimer mes messages';

  @override
  String get channelMenuDeletedYourMessages => 'Vos messages ont été supprimés';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Impossible de supprimer vos messages';

  @override
  String get channelDetailsSystemMessage => 'Message système';

  @override
  String get channelDetailsTextChannel => 'Salon textuel';

  @override
  String get channelDetailsVoiceChannel => 'Salon vocal';

  @override
  String get channelDetailsCategory => 'Catégorie';

  @override
  String get channelDetailsLinkChannel => 'Lier un salon';

  @override
  String get channelDetailsGenericChannel => 'Salon';

  @override
  String get channelDetailsMutedConversation => 'Conversation désactivée';

  @override
  String get channelDetailsUnmutedConversation => 'Conversation non-muette';

  @override
  String get channelDetailsMutedChannel => 'Canal masqué';

  @override
  String get channelDetailsUnmutedChannel => 'Canal non silencié';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Paramètres de notification mis à jour';

  @override
  String get channelDetailsTabMembers => 'Membres';

  @override
  String get channelDetailsTabPins => 'Messages épinglés';

  @override
  String get channelDetailsActionMute => 'Désactiver';

  @override
  String get channelDetailsActionUnmute => 'Désactiver le mode silencieux';

  @override
  String get channelDetailsActionSearch => 'Rechercher';

  @override
  String get channelDetailsActionMore => 'Plus';

  @override
  String get channelDetailsMembersEmptyTitle => 'Aucun membre à afficher';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Les membres apparaîtront ici une fois que les données de la communauté seront chargées.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Vous ne pouvez pas voir les membres';

  @override
  String get memberListPermissionDeniedBody =>
      'Vous ne pouvez pas voir les membres de ce salon dans cette communauté';

  @override
  String get memberListUnavailableTitle => 'Liste des membres indisponible';

  @override
  String get memberListUnavailableBody =>
      'Les listes de membres sont temporairement indisponibles dans cette communauté';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Impossible de charger les épingles';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Les membres ayant la permission « Épingler des messages » peuvent épingler des messages pour que tout le monde les voie.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Vous pouvez épingler des messages dans cette conversation pour que tout le monde les voie.';

  @override
  String get channelDetailsPinsEndReached => 'Vous avez atteint la fin';

  @override
  String get channelHeaderPinnedMessages => 'Messages épinglés';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Messages épinglés, non lus';

  @override
  String get channelHeaderMemberList => 'Liste des membres';

  @override
  String get channelHeaderInbox => 'Boîte de réception';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Paramètres des notifications, silencié';

  @override
  String get channelHeaderOpenDetails => 'Ouvrir les détails du salon';

  @override
  String get channelDetailsSearchTitle => 'Rechercher';

  @override
  String get channelDetailsSearchHint => 'Rechercher des messages';

  @override
  String get channelDetailsSearchFilterFrom => 'De';

  @override
  String get channelDetailsSearchFilterHas => 'Contient';

  @override
  String get channelDetailsSearchFilterIn => 'Dans';

  @override
  String get channelDetailsSearchFilterMentions => 'Mentions';

  @override
  String get channelDetailsSearchFilterMore => 'Plus';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Actif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count canaux';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count utilisateurs';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Utilisateur';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrer par salon';

  @override
  String get channelDetailsSearchChannelsHint => 'Rechercher des salons';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Aucun salon trouvé';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Épinglé';

  @override
  String get channelDetailsSearchPinnedTrue => 'Épinglé uniquement';

  @override
  String get channelDetailsSearchPinnedFalse => 'Exclure les épinglés';

  @override
  String get channelDetailsSearchClearFilter => 'Effacer';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Type d\'auteur';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Date';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Mode de date';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Choisir une date';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Lien vers le nom d\'hôte';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Le nom du fichier contient';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Extension de fichier';

  @override
  String get channelDetailsSearchContentPoll => 'Sondage';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Messages avec un sondage';

  @override
  String get channelDetailsSearchContentForward => 'Transférer';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Messages transférés';

  @override
  String get channelDetailsSearchFilterSort => 'Trier';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtres de recherche';

  @override
  String get channelHeaderSearchRecentTitle => 'Recherches récentes';

  @override
  String get channelHeaderSearchUsersTitle => 'Utilisateurs';

  @override
  String get channelHeaderSearchChannelsTitle => 'Salons';

  @override
  String get channelHeaderSearchValuesTitle => 'Valeurs';

  @override
  String get channelHeaderSearchDatesTitle => 'Dates';

  @override
  String get channelHeaderSearchDefaultBadge => 'Par défaut';

  @override
  String get channelHeaderSearchClearHistory => 'Effacer';

  @override
  String get channelSearchRemoveRecent => 'Retirer des recherches récentes';

  @override
  String get channelSearchFiltersButton => 'Filtres';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrer les résultats';

  @override
  String get channelSearchFilterFromLabel => 'D\'une personne précise';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Mentionne une personne précise';

  @override
  String get channelSearchFilterHasLabel =>
      'Contient un lien, un fichier ou un contenu intégré';

  @override
  String get channelSearchFilterInLabel => 'Dans un salon précis';

  @override
  String get channelSearchFilterDuringLabel => 'Envoyé à une date';

  @override
  String get channelSearchFilterBeforeLabel => 'Envoyé avant une date';

  @override
  String get channelSearchFilterAfterLabel => 'Envoyé après une date';

  @override
  String get channelSearchFilterPinnedLabel => 'Épinglé ou non épinglé';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Par type d\'auteur';

  @override
  String get channelSearchDateToday => 'Aujourd\'hui';

  @override
  String get channelSearchDateYesterday => 'Hier';

  @override
  String get channelSearchTabMessages => 'Messages';

  @override
  String get channelSearchTabImages => 'Images';

  @override
  String get channelSearchTabPins => 'Messages épinglés';

  @override
  String get channelSearchTabLinks => 'Liens';

  @override
  String get channelSearchTabFiles => 'Fichiers';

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
  String get channelHeaderSearchFilterDescFrom => 'un utilisateur';

  @override
  String get channelHeaderSearchFilterDescMentions => 'un utilisateur';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'lien, aperçu, image, vidéo, son, fichier, autocollant, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescIn => 'un salon';

  @override
  String get channelHeaderSearchFilterDescPinned => 'vrai ou faux';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'utilisateur, bot ou webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'un nom d\'hôte, par ex. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'partie d\'un nom de fichier de pièce jointe';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'une extension de fichier, par exemple png';

  @override
  String get channelHeaderSearchFilterDescSort => 'date ou pertinence';

  @override
  String get channelHeaderSearchFilterDescOrder => 'asc ou desc';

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
      other: '$countString résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtrer par utilisateur';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrer par contenu';

  @override
  String get channelDetailsSearchSortBy => 'Trier les résultats par';

  @override
  String get channelDetailsSearchIn => 'Rechercher dans';

  @override
  String get channelDetailsSearchEmptyTitle =>
      'Rechercher dans cette conversation';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Saisissez du texte, un auteur ou un filtre de contenu pour trouver des messages.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Les messages sont en cours d\'indexation';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Réessayez peu après que la recherche ait fini d\'indexer cette portée.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Aucun résultat';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Essayez d\'autres termes ou filtres de recherche.';

  @override
  String get channelDetailsMembersOnline => 'En ligne';

  @override
  String get channelDetailsMembersOffline => 'Hors ligne';

  @override
  String get channelDetailsMemberYou => 'Vous';

  @override
  String get channelDetailsSearchUsersHint => 'Rechercher des utilisateurs';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Tapez pour rechercher des membres';

  @override
  String get channelDetailsSearchUsersEmpty => 'Aucun utilisateur trouvé';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Aucun utilisateur disponible';

  @override
  String get channelDetailsDone => 'Terminé';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Afficher les messages qui contiennent :';

  @override
  String get channelDetailsRetry => 'Réessayer';

  @override
  String get channelDetailsPinnedMessageTitle => 'Message épinglé';

  @override
  String get channelDetailsSearchResultTitle => 'Résultat de la recherche';

  @override
  String get channelDetailsJumpToMessage => 'Aller au message';

  @override
  String get channelDetailsUnpinMessage => 'Désépingler le message';

  @override
  String get channelDetailsCopyMessageLink => 'Copier le lien du message';

  @override
  String get channelDetailsCopyMessageId => 'Copier l\'ID du message';

  @override
  String get channelDetailsMessageUnpinned => 'Message désépinglé';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Communauté actuelle';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'MP actuel';

  @override
  String get channelDetailsSearchScopeAllCommunities =>
      'Toutes les communautés';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Tous les MP uniquement';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tous les MP';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'MP ouverts uniquement';

  @override
  String get channelDetailsSearchScopeOpenDms => 'MP ouverts';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tous les MP et toutes les communautés';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Messages privés ouverts + communautés';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Rechercher uniquement dans la communauté actuelle';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Rechercher uniquement dans la conversation privée actuelle';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Dans toutes les communautés où vous vous trouvez actuellement';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Uniquement dans les conversations privées auxquelles vous avez participé';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Dans toutes les conversations privées auxquelles vous avez participé';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Dans tous vos MP ouverts uniquement';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Dans tous vos MP ouverts';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Dans tous les MP que vous avez jamais eus + toutes les communautés auxquelles vous appartenez actuellement';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Dans tous vos MP ouverts + toutes les communautés auxquelles vous appartenez';

  @override
  String get channelDetailsSearchSortNewest => 'Du plus récent au plus ancien';

  @override
  String get channelDetailsSearchSortOldest => 'Du plus ancien au plus récent';

  @override
  String get channelDetailsSearchSortRelevance => 'Les plus pertinents';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Afficher les messages les plus récents en premier';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Afficher les messages les plus anciens en premier';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Afficher les messages les plus pertinents en premier';

  @override
  String get channelDetailsSearchContentImage => 'Envoi d’image';

  @override
  String get channelDetailsSearchContentVideo => 'Envoi de vidéo';

  @override
  String get channelDetailsSearchContentAudio => 'Envoi de fichier audio';

  @override
  String get channelDetailsSearchContentFile => 'Envoi de fichier';

  @override
  String get channelDetailsSearchContentLink => 'Lien';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Aperçu du lien ou contenu intégré';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Fichiers image importés uniquement';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Uniquement les fichiers vidéo importés';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Fichiers audio importés uniquement';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Toute pièce jointe envoyée';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL saisie dans le message';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Aperçus générés et contenus intégrés enrichis, hors fichiers envoyés';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker joint au message';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count types';
  }

  @override
  String get personalNotesTitle => 'Notes personnelles';

  @override
  String get personalNotesSubtitle =>
      'Votre espace privé pour vos pensées et rappels';

  @override
  String groupDmWelcome(String displayName) {
    return 'Bienvenue sur $displayName. Ajoutez des amis pour lancer la conversation.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Modifier le groupe';

  @override
  String get groupDmWelcomeAddFriends => 'Ajouter des amis au groupe';

  @override
  String get dmGroupInvites => 'Invitations';

  @override
  String get groupDmEditTitle => 'Modifier le groupe';

  @override
  String get groupDmGroupName => 'Nom du groupe';

  @override
  String get groupDmMyGroup => 'Mon groupe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Le nom du groupe ne doit pas dépasser 100 caractères';

  @override
  String get groupDmGroupIcon => 'Icône du groupe';

  @override
  String get groupDmUploadIcon => 'Importer une icône';

  @override
  String get groupDmChangeIcon => 'Changer l\'icône';

  @override
  String get groupDmRemoveIcon => 'Supprimer l\'icône';

  @override
  String get groupDmUpdated => 'Groupe mis à jour';

  @override
  String get groupDmUpdateFailed =>
      'Impossible de mettre à jour le groupe. Réessayez.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Les icônes animées ne sont pas prises en charge. Utilisez une image statique.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Les icônes animées ne sont pas prises en charge';

  @override
  String get groupDmIconFileTooLargeTitle =>
      'Le fichier de l’icône est trop volumineux';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'L\'icône est trop volumineuse. Choisissez un fichier de moins de $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Format d’icône non pris en charge';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Type de fichier non pris en charge.';

  @override
  String get groupDmInvalidImage => 'Image non valide';

  @override
  String get groupDmInvalidImageBody =>
      'Cette image n\'est pas valide. Veuillez en essayer une autre.';

  @override
  String get groupDmAddFriends => 'Ajouter';

  @override
  String get groupDmOrSendInvite => 'ou envoyer une invitation à un ami :';

  @override
  String get groupDmGenerateInviteLink => 'Générer un lien d\'invitation';

  @override
  String get groupDmCreateInvite => 'Créer';

  @override
  String get groupDmInviteExpires24Hours =>
      'Votre invitation expire dans 24 heures';

  @override
  String get groupDmAddFriendFailed =>
      'Impossible d’ajouter cet ami au groupe. Veuillez réessayer.';

  @override
  String get groupDmGroupFull =>
      'Ce groupe est plein. Retirez un membre avant d’ajouter d’autres personnes.';

  @override
  String get groupDmRateLimited =>
      'Vous allez trop vite. Patientez un instant et réessayez.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Impossible de générer un lien d’invitation. Veuillez réessayer.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Impossible de créer un lien d\'invitation. Veuillez réessayer.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Vous n’avez pas la permission de créer une invitation dans ce canal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Cette communauté a atteint sa limite d\'invitations.';

  @override
  String get groupDmCopyInviteFailed =>
      'Échec de la copie du lien d\'invitation';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Seul le propriétaire du groupe peut gérer les invitations.';

  @override
  String get groupDmNoInvitesCreated => 'Aucune invitation créée';

  @override
  String get groupDmLoadingInvites => 'Chargement des invitations...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Échec du chargement des invitations. Veuillez réessayer.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Révoquer cette invitation ? Cette action est irréversible.';

  @override
  String get groupDmInviteRevoked => 'Invitation révoquée';

  @override
  String get groupDmRemoveFromGroup => 'Retirer du groupe';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Retirer $userName du groupe ?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Retirer';

  @override
  String get groupDmRemovedFromGroup => 'Retiré du groupe';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName fait toujours partie du groupe. Réessayez dans un instant.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Créé par $name. Expire dans $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ceci est le début de $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Envoyez-vous un message';

  @override
  String channelComposerHint(String channelName) {
    return 'Envoyer un message dans #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Envoyer un message à @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Envoyer un message à $groupName';
  }

  @override
  String get groupDmComposerHint => 'Groupe de messages';

  @override
  String get composerHint => 'Message';

  @override
  String get composerOpenExpressionPicker =>
      'Ouvrir le sélecteur d\'expressions';

  @override
  String get composerShowKeyboard => 'Afficher le clavier';

  @override
  String get composerCloseAttachmentPanel =>
      'Fermer le sélecteur de pièces jointes';

  @override
  String get composerSendMessage => 'Envoyer le message';

  @override
  String get chatAttachmentPanelPhotos => 'Photos';

  @override
  String get chatAttachmentPanelFiles => 'Fichiers';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Accès à la photothèque requis';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Autoriser l’accès à la photothèque pour parcourir et joindre des photos et vidéos récentes.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Ouvrir les réglages';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Seuls les photos et vidéos que vous avez choisi de partager s\'affichent ici.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Gérer';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', en cours d\'envoi';

  @override
  String get messageAccessibilityFailedSuffix => ', échec de l\'envoi';

  @override
  String get messageAccessibilityAttachmentSummary => 'une pièce jointe';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count pièces jointes';
  }

  @override
  String get messageAccessibilityImageSummary => 'une image';

  @override
  String get messageAccessibilityVideoSummary => 'une vidéo';

  @override
  String get messageAccessibilityAudioSummary => 'un fichier audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'autocollant $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fichier $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'une pièce jointe masquée';

  @override
  String get messageAccessibilityEmbedSummary => 'un embed';

  @override
  String get messageAccessibilityEmptySummary => 'un message';

  @override
  String get personalNotesPrivateSpace => 'Votre espace privé';

  @override
  String get purgePersonalNotes => 'Purger les notes personnelles';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Cela supprimera définitivement tous les messages et pièces jointes de vos notes personnelles. Cette action est irréversible.';

  @override
  String get purgePersonalNotesConfirmButton => 'Purger';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count message(s) supprimé(s) des notes personnelles';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Les notes personnelles étaient déjà vides';

  @override
  String get purgePersonalNotesFailed =>
      'Impossible de vider les notes personnelles';

  @override
  String get userSettingsGroupYourAccount => 'Votre compte';

  @override
  String get userSettingsGroupBilling => 'Facturation';

  @override
  String get userSettingsGroupApplication => 'Application';

  @override
  String get userSettingsGroupDeveloper => 'Développeur';

  @override
  String get userSettingsGroupStaffOnly => 'Réservé au staff';

  @override
  String get userSettingsSearchPlaceholder => 'Rechercher dans les réglages...';

  @override
  String get userSettingsSearchClear => 'Effacer la recherche';

  @override
  String get userSettingsSearchNoResults => 'Aucun paramètre trouvé';

  @override
  String get userSettingsCopyLinkToSection => 'Copier le lien vers la section';

  @override
  String get userSettingsCopyLinkToPage => 'Copier le lien vers la page';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Page $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sécurité et connexion';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Cadeaux';

  @override
  String get giftSettingsClaimAccountTitle => 'Finalisez votre inscription';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Réclamez votre compte pour échanger ou gérer les codes cadeaux Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Utiliser un cadeau';

  @override
  String get giftSettingsRedeemDescription =>
      'Entrez un code cadeau pour obtenir du Plutonium pour votre compte.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Saisir le code cadeau…';

  @override
  String get giftSettingsRedeemButton => 'Utiliser';

  @override
  String get giftSettingsRedeemSuccess =>
      'Cadeau reçu avec succès. Profitez de votre Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Cadeaux achetés';

  @override
  String get giftSettingsPurchasedDescription =>
      'Gérez vos codes Plutonium offerts achetés. Partagez l\'URL du cadeau avec une personne spéciale ou utilisez-le vous-même !';

  @override
  String get giftSettingsEmptyTitle => 'Pas encore de cadeaux';

  @override
  String get giftSettingsEmptyDescription =>
      'Achetez un cadeau Plutonium dans l\'onglet Plutonium à partager avec vos amis.';

  @override
  String get giftSettingsGoToPlutonium => 'Aller à Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Échec du chargement de l\'inventaire de cadeaux';

  @override
  String get giftSettingsLoadFailedDescription => 'Réessayez plus tard.';

  @override
  String get giftSettingsTryAgain => 'Réessayer';

  @override
  String get giftSettingsGiftUrl => 'URL du cadeau';

  @override
  String get giftSettingsCopy => 'Copier';

  @override
  String get giftSettingsCopied => 'Copié';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Acheté le $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Offert le $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Utilisé par $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ce cadeau a été utilisé';

  @override
  String get giftSettingsRedeemForYourself => 'Utiliser pour soi';

  @override
  String get giftSettingsShareWithFriend => 'Partager avec un ami';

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
  String get premiumMonthly => 'Mensuel';

  @override
  String get premiumYearly => 'Annuel';

  @override
  String get premiumBuyGift => 'Offrir';

  @override
  String get premiumScrollPrompt =>
      'Faites défiler vers le bas pour voir tous les avantages inclus avec Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratuit ou Plutonium';

  @override
  String get premiumFreeColumn => 'Gratuit';

  @override
  String get premiumGiftBannerOne =>
      'Vous avez un nouveau code cadeau qui vous attend !';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Vous avez $count nouveaux codes cadeaux qui vous attendent !';
  }

  @override
  String get premiumViewGifts => 'Voir les cadeaux';

  @override
  String get premiumReadyToUpgrade => 'Prêt à passer à la version supérieure ?';

  @override
  String get premiumReadyToBuyGift => 'Prêt(e) à offrir un cadeau ?';

  @override
  String get premiumManageSubscription => 'Gérer l\'abonnement';

  @override
  String get premiumRedeemGiftCode => 'Utiliser un code cadeau';

  @override
  String get premiumGiftBadge => 'Cadeau';

  @override
  String get premiumCancelSubscriptionTitle => 'Résilier l’abonnement ?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Vous conservez vos avantages jusqu’à la date de votre prochain renouvellement, puis vous disposez d’une période de grâce de 3 jours pour vous réabonner et conserver votre historique d’abonné.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Résilier l’abonnement';

  @override
  String get premiumPurchaseHistoryTitle => 'Historique des achats';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Vos factures récentes. Pour modifier le mode de paiement de votre abonnement, ajoutez-en un ou choisissez-en un dans le portail de facturation et définissez-le comme mode de paiement par défaut.';

  @override
  String get premiumManagePaymentMethods => 'Gérer les modes de paiement';

  @override
  String get premiumSelfServeRefundButton => 'Rembourser le dernier achat';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'En effectuant un achat, vous acceptez les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En effectuant un achat, vous acceptez les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En effectuant un achat, vous acceptez la <privacy>Politique de confidentialité</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'En effectuant cet achat, vous avez accepté les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En effectuant cet achat, vous avez accepté les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En effectuant cet achat, vous avez accepté la <privacy>Politique de confidentialité</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Conditions d\'utilisation</terms> et <privacy>Politique de confidentialité</privacy>',
      'terms': '<terms>Conditions d\'utilisation</terms>',
      'other': '<privacy>Politique de confidentialité</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Actif jusqu\'au $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Résiliation programmée';

  @override
  String premiumCancelsOn(String date) {
    return 'Annulation le $date. Les avantages restent actifs jusqu\'à cette date.';
  }

  @override
  String get premiumReactivateSubscription => 'Réactiver';

  @override
  String premiumGiftedUntil(String date) {
    return 'Offert jusqu\'au $date. Ne se renouvelle pas automatiquement.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Votre temps offert est terminé. Abonnez-vous pour conserver Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Vous serez facturé maintenant. Votre temps cadeau restant sera ajouté après votre période payante, ainsi rien ne sera perdu.';

  @override
  String get premiumComparisonFeatureColumn => 'Fonctionnalité';

  @override
  String get premiumDisclaimerRefund =>
      'Les remboursements en libre-service sont disponibles dans les 3 jours suivant le paiement, une fois tous les 30 jours. Le remboursement d’un abonnement entraîne sa résiliation. Les acheteurs de l’UE et de l’EEE renoncent au droit de rétractation de 14 jours lors du paiement pour accéder immédiatement au contenu. Utilisez le bouton de remboursement dans l’application plutôt qu’une rétrofacturation. Les rétrofacturations peuvent entraîner des restrictions permanentes sur votre compte. Stripe traite les paiements en toute sécurité. Nous ne voyons jamais votre numéro de carte complet.';

  @override
  String get premiumTermsOfService => 'Conditions d\'utilisation';

  @override
  String get premiumPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Impossible de démarrer le paiement';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Un problème est survenu lors du démarrage du paiement. Veuillez réessayer dans un instant.';

  @override
  String get premiumPlanUnavailable =>
      'Ce forfait n\'est pas disponible. Contactez l\'assistance.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ce forfait n\'est pas disponible. Contactez les administrateurs de cette instance.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Les prix de cette version de l\'application sont un peu plus élevés, car $percent de chaque paiement servent à couvrir les frais de sa distribution.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Finaliser le paiement';

  @override
  String get premiumCompletePaymentBody =>
      'Vous êtes maintenant redirigé vers Stripe pour finaliser le paiement. Revenez sur Fluxer une fois que vous aurez terminé.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Choisir le mode de paiement';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Payez avec Pix automatique pour autoriser les frais récurrents directement depuis votre banque brésilienne. Ou choisissez d\'utiliser une carte pour saisir une carte de crédit sur l\'écran suivant de Stripe.';

  @override
  String get premiumUsePix => 'Utiliser Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Payez avec UPI pour configurer un e-mandat conforme à la RBI depuis votre banque indienne. Ou choisissez d\'utiliser une carte pour saisir une carte de crédit sur l\'écran suivant de Stripe.';

  @override
  String get premiumUseUpi => 'Utiliser UPI';

  @override
  String get premiumUseCard => 'Utiliser une carte';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Impossible d\'ouvrir le portail de facturation';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Un problème est survenu lors de l\'ouverture du portail de facturation. Veuillez réessayer dans un instant.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Vous êtes déjà membre Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary inclut déjà un accès permanent, un abonnement récurrent n\'est donc pas nécessaire. Vous pouvez toujours acheter des cadeaux pour d\'autres personnes.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnement déjà existant';

  @override
  String get premiumExistingSubscriptionBody =>
      'Nous avons trouvé un abonnement Fluxer Plutonium existant pour ce compte. Gérez-le dans le portail de facturation sécurisé pour mettre à jour les détails de paiement ou vérifier le statut du renouvellement. Si vous venez de payer, attendez une minute et rouvrez cette page.';

  @override
  String get premiumPurchasesDisabledTitle => 'Achats indisponibles';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Les achats sont désactivés pour ce compte. Contactez $supportEmail si cela vous semble incorrect.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Les achats sont désactivés pour ce compte. Contactez les administrateurs de cette instance si cela vous semble incorrect.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Réclamez votre compte pour acheter Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Vous devez vérifier votre e-mail avant de pouvoir acheter Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Communautés';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Limite de caractères des messages';

  @override
  String get premiumPerkFileUploadSize => 'Taille de l\'envoi de fichiers';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Utiliser les emojis animés';

  @override
  String get premiumPerkVideoQuality => 'Qualité vidéo';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatars animés et bannières de profil';

  @override
  String get premiumPerkEarlyAccess =>
      'Accès anticipé aux nouvelles fonctionnalités';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Jusqu’à 4K à 60 FPS';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly ou $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'ou';

  @override
  String get storePlutoniumManageHeading => 'Votre abonnement';

  @override
  String get storePlutoniumCompareProfile =>
      'Un profil distinct pour chaque communauté';

  @override
  String get storePlutoniumCompareBadge => 'Badge d\'abonné sur votre profil';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Arrière-plans d\'appel vidéo que vous pouvez enregistrer';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communautés que vous pouvez rejoindre';

  @override
  String get storePlutoniumCompareCharacters =>
      'Caractères dans un seul message';

  @override
  String get storePlutoniumCompareUpload =>
      'Taille maximale des fichiers que vous pouvez envoyer';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Utiliser des emojis animés dans les messages';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Utiliser des emojis et des autocollants personnalisés dans n’importe quelle communauté';

  @override
  String get storePlutoniumCompareAvatar =>
      'Avatar et bannière de profil animés';

  @override
  String get storePlutoniumCompareThemes =>
      'Thèmes personnalisés pour l’application';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'En savoir plus sur Visionary.';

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
      'Emojis et stickers personnalisés dans n’importe quelle discussion';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profil animé, badge et numéro à 4 chiffres personnalisé';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Un profil distinct pour chaque communauté';

  @override
  String get storePlutoniumHighlightsMore => 'Et plus encore';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Se renouvelle automatiquement via Google Play jusqu\'à votre annulation.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Se renouvelle automatiquement via l’App Store jusqu’à votre annulation.';

  @override
  String get storePlutoniumAppleEula =>
      'Conditions d\'utilisation standard d\'Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Restaurer les achats';

  @override
  String get storePlutoniumRestoreDone =>
      'Votre abonnement Plutonium a été restauré.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Aucun abonnement Plutonium à restaurer pour cet Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Impossible de restaurer les achats. Réessayez dans un instant.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Vous avez déjà un abonnement Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'L\'Apple Account de cet appareil paie déjà Plutonium pour un autre compte Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium n\'a pas été ajouté';

  @override
  String get storePlutoniumClaimFailedBody =>
      'L\'App Store a confirmé votre achat, mais Plutonium n\'a pas pu être ajouté à ce compte. Touchez « Restaurer les achats » pour réessayer, ou contactez le support si le problème persiste.';

  @override
  String get storePlutoniumWaiting =>
      'Achat reçu. Plutonium s’affichera ici une fois activé.';

  @override
  String get storePlutoniumApprovalPending =>
      'Votre achat est en attente d\'approbation. Plutonium sera ajouté à votre compte une fois l\'achat approuvé.';

  @override
  String get storePlutoniumLoadFailed =>
      'Impossible de charger les offres Plutonium. Vérifiez votre connexion et réessayez.';

  @override
  String get storePlutoniumRetry => 'Réessayer';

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
      'Visionary inclut déjà un accès permanent, un abonnement récurrent n\'est donc pas nécessaire.';

  @override
  String get userSettingsNavPrivacyDashboard =>
      'Tableau de bord de confidentialité';

  @override
  String get userSettingsNavAuthorizedApps => 'Applications autorisées';

  @override
  String get userSettingsNavBlockedUsers => 'Utilisateurs bloqués';

  @override
  String get userSettingsNavLinkedDevices => 'Appareils connectés';

  @override
  String get userSettingsNavConnections => 'Connexions';

  @override
  String get userSettingsNavLookAndFeel => 'Apparence';

  @override
  String get userSettingsNavAccessibility => 'Accessibilité';

  @override
  String get userSettingsNavChat => 'Discussion';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio et vidéo';

  @override
  String get userSettingsNavShortcuts => 'Raccourcis';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configurez votre microphone, vos haut-parleurs et le traitement vocal.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Vidéo';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configurez la qualité de votre caméra et du partage d\'écran.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Comportement pendant l\'appel';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Contrôler les invites de confirmation pendant les appels vocaux et vidéo.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Périphérique d\'entrée';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Périphérique de sortie';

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
  String get audioAndVideoDefaultDeviceLabel => 'Par défaut';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Utiliser le haut-parleur';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Quand il est désactivé, l\'audio est diffusé dans l\'écouteur ou le casque connecté.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volume d\'entrée';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volume de sortie';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle =>
      'Traitement de la voix';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Optimisé pour la voix';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Recommandé. Améliore le son du micro pour une voix claire.';

  @override
  String get audioAndVideoDirectInputLabel => 'Entrée directe';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Envoie votre audio tel quel. Idéal si vous utilisez un logiciel audio externe.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Personnalisé';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Ajustez chaque paramètre vous-même : suppression du bruit, annulation de l\'écho et gain.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle =>
      'Suppression du bruit';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Aucune';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Annulation de l’écho';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Contrôle automatique du gain';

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
  String get audioAndVideoMicTestSectionTitle => 'Test micro';

  @override
  String get audioAndVideoMicTestStartLabel => 'Démarrer le test du micro';

  @override
  String get audioAndVideoMicTestStopLabel => 'Arrêter le test du micro';

  @override
  String get audioAndVideoCameraLabel => 'Caméra';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Afficher la caméra en miroir';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Qualité de la caméra';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Qualité du partage d\'écran';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Fréquence d\'images';

  @override
  String get audioAndVideoFrameRate15Label => '15 IPS';

  @override
  String get audioAndVideoFrameRate30Label => '30 IPS';

  @override
  String get audioAndVideoFrameRate60Label => '60 IPS';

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
      'Ne pas demander lors de la masquage de ma caméra';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ne pas demander lors de la masquage de mon partage d\'écran';

  @override
  String get userSettingsNavNotifications => 'Notifications';

  @override
  String get notificationsGeneralSectionTitle => 'Général';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Activer les notifications';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Recevez des notifications lorsque vous recevez des messages. Vous devrez peut-être autoriser les notifications pour $productName dans les réglages de votre appareil. Pour les contrôles par salon/par communauté, ouvrez les réglages de notification depuis le menu d\'une communauté.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Activer les notifications sur ordinateur';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Utilise le centre de notifications du système d\'exploitation. Pour les contrôles par salon/communauté, faites un clic droit sur l\'icône d\'une communauté et ouvrez les paramètres de notification.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Délai d\'inactivité des notifications push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName évite d’envoyer des notifications push à vos appareils mobiles lorsque vous êtes devant votre ordinateur. Choisissez la durée pendant laquelle vous devez être inactif sur l’ordinateur avant de recevoir les notifications push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minute';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Préférence de mention';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Préférence de mention en réponse';

  @override
  String get notificationsMentionNoPreferenceName => 'Pas de préférence';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Préférer être @mentionné';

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
      'Préférer ne pas être @mentionné';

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
      'Notifications par synthèse vocale';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Activer la lecture vocale /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Laissez /tts lire votre message à voix haute. Désactiver ce paramètre permet de conserver ces commandes comme du texte normal.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Ajuster la vitesse de lecture dans ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Accessibilité';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Narration automatique des messages';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Convertit le contenu entrant en parole, qu\'il provienne ou non de /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Tous les salons';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Lire à voix haute chaque message entrant, quel que soit le salon ouvert.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Salon actif uniquement';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Ne lit que le salon que vous consultez. La narration vous suit d\'un salon à l\'autre.';

  @override
  String get notificationsTtsModeNeverName => 'Jamais automatiquement';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Rester silencieux, sauf si quelqu\'un lance /tts manuellement.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Lire tous les messages à voix haute';

  @override
  String get notificationsSoundsSectionTitle => 'Sons';

  @override
  String get notificationsMasterVolumeLabel => 'Volume principal';

  @override
  String get notificationsMasterVolumeDescription =>
      'Définit le volume de tous les effets sonores. Les réglages individuels des sons ignorent ce paramètre.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Rétablir le volume par défaut';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Désactiver tous les sons de notification';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Vos réglages de sons de notification existants seront conservés.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Afficher plus d’effets sonores';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Afficher moins d’effets sonores';

  @override
  String get notificationsPreviewSound => 'Écouter un aperçu';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume par son';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Définissez des volumes personnalisés pour chaque son. Les sons sans réglage spécifique suivent le volume principal.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Nombre de volumes personnalisés actifs : $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Suivre la principale • $effectiveValue %';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Réinitialiser $label au volume principal';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Réinitialiser tous les forçages';

  @override
  String notificationsMuteSound(String label) {
    return 'Couper le son de $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Réactiver le son de $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Notifications des messages de communauté';

  @override
  String get notificationsSoundDirectMessage =>
      'Notifications des messages privés';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifications des messages du salon actuel';

  @override
  String get notificationsSoundMute => 'Micro coupé';

  @override
  String get notificationsSoundUnmute => 'Micro réactivé';

  @override
  String get notificationsSoundDeaf => 'Son désactivé';

  @override
  String get notificationsSoundUndeaf => 'Son réactivé';

  @override
  String get notificationsSoundUserJoin => 'L\'utilisateur rejoint le salon';

  @override
  String get notificationsSoundUserLeave => 'L\'utilisateur quitte le salon';

  @override
  String get notificationsSoundUserMove => 'Utilisateur a déplacé le salon';

  @override
  String get notificationsSoundViewerJoin =>
      'Un spectateur rejoint la diffusion';

  @override
  String get notificationsSoundViewerLeave =>
      'Un spectateur quitte la diffusion';

  @override
  String get notificationsSoundVoiceDisconnect => 'Déconnexion vocale';

  @override
  String get notificationsSoundIncomingRing => 'Appel entrant';

  @override
  String get notificationsSoundCameraOn => 'Caméra activée';

  @override
  String get notificationsSoundCameraOff => 'Caméra désactivée';

  @override
  String get notificationsSoundScreenShareStart =>
      'Démarrage du partage d\'écran';

  @override
  String get notificationsSoundScreenShareStop => 'Arrêt du partage d\'écran';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Impossible de mettre à jour le délai d\'attente des notifications push. Réessayez.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Impossible de mettre à jour la préférence de mention. Réessayez.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifications bloquées';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Impossible d’activer les notifications. Autorisez l’accès aux notifications pour continuer.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Fournisseur push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributeur';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Non sélectionné';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Choisir un distributeur';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Changer de distributeur push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Passerelle';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow Fluxer to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Relais Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Utilisé';

  @override
  String get notificationsPushDeliveryRelayOff => 'Désactivé';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Non utilisé';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relais de notifications push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider ne distribue les notifications push que via son propre service, les notifications de cet appareil passent donc par le relais Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Utiliser le relais push Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Désactiver cette option supprime l\'enregistrement push de cet appareil, qui cesse alors de recevoir des notifications push.';

  @override
  String get pushRelayConsentTitle => 'Relais de notifications push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider ne distribue les notifications push que via son propre service, les notifications de cet appareil passent donc par le relais Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Acceptez l\'';

  @override
  String get pushRelayConsentNoticeLink =>
      'avis de confidentialité du relais push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' pour activer les notifications push sur cet appareil. Vous n\'avez à accepter qu\'une fois par appareil.';

  @override
  String get pushRelayConsentAgree => 'Accepter et continuer';

  @override
  String get pushRelayConsentDecline => 'Pas maintenant';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Langue et heure';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Langue de l’interface';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Choisissez la langue utilisée dans toute l\'application';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format de l\'heure';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Choisissez le format d’affichage des heures dans l’application';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Sélection du format de l\'heure';

  @override
  String get languageAndTimeTimeFormatAuto => 'Auto';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 heures';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 heures';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Format horaire de la langue de l’application : $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Format horaire du système : $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Utiliser le format de l\'heure du système';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Échec de la mise à jour du format horaire';

  @override
  String get userSettingsNavDefaultApps => 'Applications par défaut';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Navigateur web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Choisissez le navigateur qui s\'ouvre lorsque vous appuyez sur un lien.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Si une application est installée pour un site, les liens s\'ouvriront d\'abord dans cette application.';

  @override
  String get defaultAppsWebBrowserInApp => 'Navigateur dans l\'application';

  @override
  String get defaultAppsWebBrowserExternal => 'Navigateur externe';

  @override
  String get userSettingsNavAppIcon => 'Icône de l\'application';

  @override
  String get appIconSectionTitle => 'Icône de l\'application';

  @override
  String get appIconSectionDescription =>
      'Choisissez l’icône qui apparaît sur votre écran d’accueil.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Choisissez l\'icône affichée sur votre écran d\'accueil. Changer l\'icône redémarre l\'application.';

  @override
  String get appIconAndroidChangeTitle =>
      'Changer l\'icône de l\'application ?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer va redémarrer pour appliquer la nouvelle icône de l\'écran d\'accueil.';

  @override
  String get appIconAndroidChangeConfirm => 'Changer l\'icône';

  @override
  String get appIconOptionDefault => 'Par défaut';

  @override
  String get appIconOptionStarfield => 'Champ d\'étoiles';

  @override
  String get appIconOptionSweden => 'Suède';

  @override
  String get appIconOptionGreyscale => 'Niveaux de gris';

  @override
  String get appIconOptionRainbow => 'Arc-en-ciel';

  @override
  String get appIconOptionWaves => 'Vagues';

  @override
  String get appIconOptionChromaticAberration => 'Aberration chromatique';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutaliste';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutaliste en niveaux de gris';

  @override
  String get appIconUnsupported =>
      'Le changement d\'icône d\'application n\'est pas disponible sur cet appareil.';

  @override
  String get userSettingsNavAdvanced => 'Avancé';

  @override
  String get advancedPerformanceReportingTitle => 'Rapports de performance';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Aidez Fluxer à corriger les bugs de cette application en partageant les données de plantage et de performances. Cette option est désactivée par défaut.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Envoyer les rapports de plantages et de performances';

  @override
  String get advancedCrashReportingDescription =>
      'Les rapports sont envoyés au système de suivi des erreurs de Fluxer, même si vous êtes connecté à une autre instance. Ils sont associés à un identifiant aléatoire propre à cette installation et n\'incluent ni l\'identifiant de votre compte, ni les noms d\'instance, ni le contenu des messages.';

  @override
  String get observabilityReportingConsentTitle =>
      'Aidez-nous à corriger les plantages';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer s\'est fermé de façon inattendue. Envoyer un rapport de plantage nous aide à trouver et à corriger le problème plus rapidement.';

  @override
  String get observabilityReportingConsentBody =>
      'Les rapports contiennent les journaux de plantage, les erreurs, les données de performance, la durée des requêtes réseau ainsi que les écrans et les appuis qui ont mené au problème, associés à un identifiant aléatoire propre à cette installation. Ils ne contiennent jamais le contenu des messages et sont envoyés uniquement à l\'outil de suivi des erreurs de Fluxer. Vous pouvez désactiver cette option à tout moment.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Pour l\'activer plus tard, ouvrez Paramètres → Avancé → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Envoyer les rapports de plantage';

  @override
  String get observabilityReportingConsentDecline => 'Ne plus demander';

  @override
  String get observabilityReportingConsentNotNow => 'Pas maintenant';

  @override
  String get advancedSettingsConfigure => 'Configurer';

  @override
  String get advancedSettingsCategoryPrivacy => 'Confidentialité';

  @override
  String get advancedSettingsCategoryAppearance => 'Apparence';

  @override
  String get advancedSettingsCategoryAccessibility => 'Accessibilité';

  @override
  String get advancedSettingsCategoryChat => 'Discussion';

  @override
  String get advancedSettingsCategoryMedia => 'Médias';

  @override
  String get advancedSettingsCategoryVoice => 'Vocal';

  @override
  String get advancedSettingsCategoryDeveloper => 'Développeur';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Activer la sélection de texte';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Autoriser la sélection de texte dans l’application';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Activer les miniatures de navigation vidéo';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniature ou image en direct lors du déplacement dans la vidéo';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Retour haptique';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Retour de vibration pour les appuis et les actions. Ne sera pas synchronisé sur les appareils.';

  @override
  String get advancedSettingShowNekoLabel => 'Afficher Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko, le chat qui poursuit votre curseur';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Afficher Neko sur votre zone de saisie de discussion';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animation de zoom de démarrage';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Réduire le logo en quittant l’écran de démarrage';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Citations de l\'écran de démarrage';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Afficher une citation aléatoire sur l\'écran de démarrage. Non synchronisé entre les appareils.';

  @override
  String get advancedSettingKeyboardHintsLabel =>
      'Indications de raccourcis clavier';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Indications de raccourcis clavier dans les infobulles';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Comportement lors de la connexion aux salons vocaux';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Confirmation ou double-clic pour rejoindre les salons vocaux des communautés';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Demander un double-clic pour rejoindre les salons vocaux';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Confirmer avant de rejoindre les salons vocaux';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Envoyer automatiquement les GIF sélectionnés';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Envoyer automatiquement les GIF depuis le sélecteur sans confirmation';

  @override
  String get advancedSettingMediaButtonsLabel => 'Boutons médias';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Personnalisez les boutons et indicateurs qui apparaissent sur les pièces jointes multimédias et les contenus intégrés';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Envoyer les pièces jointes avant le message';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Commencer l’envoi des pièces jointes dès leur ajout dans la zone de rédaction du message';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Supprimer les paramètres de suivi des URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Supprimer automatiquement les paramètres de suivi des URL dans les messages que vous envoyez';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Faire confiance à tous les liens externes';

  @override
  String get advancedSettingSearchEnginesLabel => 'Moteurs de recherche';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configurer les moteurs de recherche utilisés pour le texte sélectionné';

  @override
  String get advancedSettingTranslatorsLabel => 'Traducteurs';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configurer les fournisseurs de traduction utilisés pour le texte sélectionné';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Recherche d\'image inversée';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Fournisseurs de recherche d’images inversée';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Barre d\'actions des messages';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Personnaliser la barre d\'actions qui apparaît au survol des messages';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Saisie semi-automatique des expressions';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Choisissez ce qui s’affiche lorsque vous tapez deux-points dans la zone de saisie du message';

  @override
  String get advancedSettingInputButtonsLabel => 'Boutons de saisie de message';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Choisissez les boutons à afficher dans la zone de saisie des messages';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Faire défiler vers le bas lors de l\'envoi d\'un message';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Choisissez comment le fil de discussion se déplace après l’envoi d’un message';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Passer la confirmation « Tout marquer comme lu »';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Marquer immédiatement tous les salons non lus de la boîte de réception comme lus, sans demander de confirmation';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Masquer les salons mis en sourdine par défaut';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Masquer les salons mis en sourdine dans les barres latérales des communautés';

  @override
  String get advancedSettingShowGifIndicatorLabel =>
      'Afficher l\'indicateur GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Afficher l\'indicateur d\'expiration des pièces jointes';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Afficher le bouton de suppression';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Afficher le bouton de téléchargement';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Afficher le bouton « Masquer les contenus intégrés »';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Afficher la barre d\'actions des messages';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Afficher uniquement le bouton Plus';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Afficher les réactions rapides';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Activer Maj pour développer';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Afficher les emojis par défaut dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Afficher les emojis personnalisés dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Afficher les stickers dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Afficher le bouton GIF';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Afficher le bouton des stickers';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Afficher le bouton emoji';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Afficher le bouton d\'envoi';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Afficher les alertes de nouvel appareil';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Demander la confirmation pour les nouveaux périphériques audio.';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Contrôles du volume de connexion';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Afficher les curseurs de volume des participants par appareil dans les menus vocaux';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Comportement de l’aperçu du partage d’écran';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Comportement des aperçus, des fenêtres séparées et des miniatures de diffusion';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Codec de partage d\'écran';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec vidéo pour le partage d’écran.';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatique (recommandé)';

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
      'Mettre en pause l\'aperçu de mon partage d\'écran en arrière-plan';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Masquer la miniature d’aperçu de ma diffusion';

  @override
  String get advancedSettingDeveloperModeLabel => 'Activer le mode développeur';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Activer le mode développeur';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Moteur de recherche par défaut';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Choisissez le moteur de recherche utilisé par défaut lorsque vous recherchez le texte sélectionné.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Moteurs de recherche intégrés';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Activer ou désactiver les moteurs de recherche intégrés. Les moteurs activés apparaissent dans le menu contextuel des messages lorsqu\'un texte est sélectionné.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Moteurs de recherche personnalisés';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Ajoutez vos propres moteurs de recherche avec un modèle d\'URL personnalisé. Utilisez \'$query\' comme espace réservé pour le texte de recherche.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Ajouter un moteur de recherche';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Activez au moins un moteur de recherche ci-dessous.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Supprimer le moteur de recherche';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Traducteur par défaut';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Choisissez le traducteur utilisé par défaut pour traduire le texte sélectionné.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Traducteurs intégrés';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Activer ou désactiver les traducteurs intégrés. Les traducteurs activés apparaissent dans le menu contextuel des messages lorsque du texte est sélectionné.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Traducteurs personnalisés';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Ajoutez vos propres traducteurs avec un modèle d\'URL personnalisé. Utilisez « $query » comme espace réservé pour le texte à traduire.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Ajouter un traducteur';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Activez au moins un traducteur ci-dessous.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Supprimer le traducteur';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Recherche d\'image inversée par défaut';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Choisissez le service de recherche d\'images inversée utilisé par défaut lors de la recherche d\'une image.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Recherche d\'image inversée intégrée';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Activez ou désactivez les fournisseurs intégrés de recherche d\'image inversée. Les fournisseurs activés apparaissent dans les options des images.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Recherche d\'image inversée personnalisée';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Ajoutez vos propres fournisseurs de recherche d\'images inversées avec un modèle d\'URL personnalisé. Utilisez \'$url\' comme espace réservé pour l\'URL de l\'image.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Ajouter une recherche d\'image inversée';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Rechercher avec $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Traduire avec $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Activez au moins un fournisseur de recherche d\'images inversée ci-dessous.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Supprimer la recherche d\'image inversée';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Ajouter un moteur de recherche';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Modifier le moteur de recherche';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Ajouter un fournisseur de traduction';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Modifier le fournisseur de traduction';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Ajouter un moteur de recherche d\'images inversées';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Modifier le moteur de recherche d\'images inversées';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nom';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Modèle d\'URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mon moteur de recherche';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mon traducteur';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Ma recherche d\'image inversée';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Utilisez « $query » là où le texte de recherche doit être inséré.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Utilisez « $query » pour insérer le texte à traduire.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Utilisez « $url » pour insérer l\'URL de l\'image.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Le nom est obligatoire.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Le modèle d\'URL est requis.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'L\'URL doit contenir le modèle « $query ».';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Le modèle d\'URL doit contenir l\'espace réservé « $url ».';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Le modèle d\'URL doit être une URL valide.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Ajouter';

  @override
  String get advancedSettingEditSearchProviderAction => 'Modifier';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Supprimer';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Êtes-vous sûr de vouloir supprimer $engineName ?';
  }

  @override
  String get userSettingsNavApplications => 'Applications';

  @override
  String get userSettingsNavAppLogs => 'Journaux d\'application';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Politique de confidentialité de l\'app Fluxer';

  @override
  String get userSettingsTitle => 'Réglages';

  @override
  String get userSettingsCopyAppInfo => 'Copier les infos de l\'application';

  @override
  String get userSettingsNavDeveloperTools => 'Outils de développement';

  @override
  String get userSettingsNavLimitsConfig => 'Configuration des limites';

  @override
  String get userSettingsNavFeatureFlags => 'Indicateurs de fonctionnalités';

  @override
  String get userSettingsNavHelp => 'Aide et support';

  @override
  String get userSettingsNavWhatsNew => 'Nouveautés';

  @override
  String get userSettingsJoinFluxerLabs => 'Rejoindre Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Donner votre avis';

  @override
  String get userSettingsNavAppLicenses => 'Licences de l\'application';

  @override
  String get userSettingsAppLicensesDescription =>
      'Logiciels open source utilisés par cette application. Cette application est construite avec Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Impossible de charger les licences de l\'application.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licences',
      one: '1 licence',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Se déconnecter';

  @override
  String get userSettingsLogOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Vous pouvez vous reconnecter à tout moment.';

  @override
  String get quickSwitcherTabSearch => 'Rechercher';

  @override
  String get quickSwitcherTabFriends => 'Amis';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Rechercher des salons, des personnes ou des communautés';

  @override
  String get quickSwitcherSearchFriends => 'Rechercher des amis';

  @override
  String get quickSwitcherNoMatchesFound => 'Aucun résultat';

  @override
  String get quickSwitcherEmptyHint =>
      'Essayez un autre nom ou utilisez les préfixes @ / # / ! / * pour filtrer les résultats.';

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
  String get quickSwitcherSectionPeople => 'Personnes';

  @override
  String get quickSwitcherSectionTextChannels => 'Salons textuels';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Salons vocaux';

  @override
  String get quickSwitcherSectionCommunities => 'Communautés';

  @override
  String get quickSwitcherHomeLabel => 'Accueil';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Messages privés';

  @override
  String get quickSwitcherUserSettingsLabel => 'Paramètres utilisateur';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifications';

  @override
  String get quickSwitcherBookmarksLabel => 'Messages enregistrés';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Retirer des messages enregistrés';

  @override
  String get savedMessagesAddedToast => 'Ajouté aux messages enregistrés';

  @override
  String get savedMessagesRemovedToast => 'Retiré des messages enregistrés';

  @override
  String get quickSwitcherMentionsLabel => 'Mentions';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Pas encore d\'amis';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Ajoutez un ami pour commencer.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Aucun ami ne correspond à cette recherche';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Essayez un autre nom.';

  @override
  String get uiClose => 'Fermer';

  @override
  String get chatJumpToBottom => 'Aller en bas';

  @override
  String get chatUnreadDividerNew => 'Nouveau';

  @override
  String get uiConfirm => 'Confirmer';

  @override
  String get uiUnderstood => 'Compris';

  @override
  String get uiLoading => 'Chargement';

  @override
  String get uiSearch => 'Rechercher';

  @override
  String get uiStartCall => 'Démarrer l\'appel';

  @override
  String get uiStartVideoCall => 'Démarrer un appel vidéo';

  @override
  String get uiPlay => 'Lire';

  @override
  String get uiPause => 'Pause';

  @override
  String get uiDownload => 'Télécharger';

  @override
  String get uiMoreActions => 'Plus d\'actions';

  @override
  String get uiUnsavedChanges => 'Modifications non enregistrées';

  @override
  String get uiReset => 'Réinitialiser';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Ouvrir le sélecteur de couleurs';

  @override
  String get uiSelectPlaceholder => 'Sélectionner';

  @override
  String get uiSearchPlaceholder => 'Rechercher';

  @override
  String get uiNoOptionsFound => 'Aucune option trouvée';

  @override
  String get uiDismissNotification => 'Ignorer la notification';

  @override
  String get uiColorPickerTitle => 'Sélecteur de couleur';

  @override
  String get mentionConfirmTitle => 'Mentionner tout le monde ?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Cela notifiera $count membres. Continuer ?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Cela notifiera $count membres en ligne. Continuer ?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Cela notifiera $count membres ayant le rôle $roleName. Continuer ?';
  }

  @override
  String get mentionConfirmButton => 'Mentionner';

  @override
  String get composerEmojiUnavailable =>
      'Vous ne pouvez pas utiliser cet emoji ici.';

  @override
  String get instanceUrlLabel => 'URL de l\'instance';

  @override
  String get instanceUrlPlaceholder =>
      'Entrez l\'URL de l\'instance (par ex. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Utilisez fluxer.com pour l\'instance officielle, ou l\'URL exacte d\'une instance auto-hébergée.';

  @override
  String get resetToDefaultInstance => 'Réinitialiser à Fluxer';

  @override
  String get instanceConnect => 'Se connecter';

  @override
  String get instanceConnecting => 'Connexion…';

  @override
  String get instanceConnectFailed => 'Échec de la connexion à l\'instance';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Impossible de se connecter à $domain. Réessayez.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Impossible de lire la configuration de cette instance. Vérifiez l\'adresse et réessayez.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Cette instance n\'est pas à jour pour cette application. Demandez à la personne qui gère $domain de mettre à jour Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain utilise une version de Fluxer plus récente que cette application. Mettez l\'application à jour, puis réessayez.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain n\'utilise pas de connexion sécurisée (https). Fluxer ne se connecte en http qu\'aux instances de votre réseau local.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Impossible d\'utiliser cette instance';

  @override
  String get instanceCompatibilityRetry => 'Réessayer';

  @override
  String get instanceCompatibilityUpdateApp => 'Mettre à jour l’application';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Consultez la page d\'état pour suivre l\'évolution.';

  @override
  String get instanceCompatibilityStatusPageLink => 'page d\'état';

  @override
  String get recentInstances => 'Instances récentes';

  @override
  String removeRecentInstance(String domain) {
    return 'Supprimer $domain des instances récentes';
  }

  @override
  String get instanceSheetTitle => 'Se connecter à une instance';

  @override
  String get changeInstance => 'Changer';

  @override
  String get instanceConnectionRequired =>
      'Connectez-vous à l\'instance pour vous identifier';

  @override
  String get guildNavbarDirectMessages => 'Messages privés';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Explorer les communautés';

  @override
  String get discoveryExplore => 'Explorer';

  @override
  String get discoveryExplorePublicCommunities =>
      'Explorer les communautés publiques';

  @override
  String get discoveryListingSubheading =>
      'Vous souhaitez lister votre communauté ici ? Postulez si vous remplissez les conditions dans les paramètres de votre communauté > Explorer.';

  @override
  String get discoverySearchCommunities => 'Rechercher des communautés';

  @override
  String get discoveryFilterByLanguage => 'Filtrer par langue';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Toutes les langues';

  @override
  String get discoveryAllCategories => 'Tout';

  @override
  String get discoveryCategoryGaming => 'Jeux vidéo';

  @override
  String get discoveryCategoryMusic => 'Musique';

  @override
  String get discoveryCategoryEntertainment => 'Divertissement';

  @override
  String get discoveryCategoryEducation => 'Éducation';

  @override
  String get discoveryCategoryScienceAndTechnology =>
      'Sciences et technologies';

  @override
  String get discoveryCategoryContentCreator => 'Créateur de contenu';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime et mangas';

  @override
  String get discoveryCategoryMoviesAndTv => 'Films et séries TV';

  @override
  String get discoveryCategoryOther => 'Autre';

  @override
  String get discoveryNoCommunitiesMatch => 'Aucune communauté ne correspond.';

  @override
  String get discoveryJoinCommunity => 'Rejoindre la communauté';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Rejoint';

  @override
  String discoveryOnlineCount(String count) {
    return '$count en ligne';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Aucune description.';

  @override
  String get discoveryCommunities => 'Communautés';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Impossible de rejoindre cette communauté';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Une erreur est survenue. Veuillez réessayer dans un instant.';

  @override
  String get discoveryJoinErrorFullTitle => 'Cette communauté est pleine';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Cette communauté a atteint sa limite de membres, vous ne pouvez donc pas la rejoindre pour le moment.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Vous avez atteint la limite de communautés';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Vous avez atteint le nombre maximal de communautés. Quittez-en une et réessayez.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Vous ne pouvez pas rejoindre cette communauté';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Vous avez été banni de cette communauté.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Cette communauté n’est plus disponible';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Cette communauté a peut-être quitté « Explorer » ou désactivé les nouvelles adhésions. Actualisez la page pour qu’elle n’apparaisse plus.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Vous allez trop vite';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Veuillez patienter un instant et réessayer.';

  @override
  String get guildNavbarAddCommunity => 'Ajouter une communauté';

  @override
  String get guildNavbarHelp => 'Aide';

  @override
  String get scrollIndicatorNew => 'Nouveau';

  @override
  String get scrollIndicatorNewMessages => 'Nouveaux messages';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Réduire $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'Sélectionné';

  @override
  String get guildNavbarGuildUnread => 'non lu';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '$count mention',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'en sourdine';

  @override
  String get authShowPassword => 'Afficher le mot de passe';

  @override
  String get authHidePassword => 'Masquer le mot de passe';

  @override
  String get authCheckStillWorking => 'Toujours en cours…';

  @override
  String get authVerificationFailed =>
      'Impossible de terminer la vérification. Réessayez.';

  @override
  String get chatLoadingMessages => 'Chargement des messages';

  @override
  String get friendsMessageFriend => 'Envoyer un message';

  @override
  String get friendsFriendActions => 'Actions ami';

  @override
  String get friendsAcceptRequest => 'Accepter la demande d’ami';

  @override
  String get friendsDeclineRequest => 'Refuser la demande d\'ami';

  @override
  String get friendsCancelRequest => 'Annuler la demande d\'ami';

  @override
  String get friendsOpenInbox => 'Boîte de réception';

  @override
  String get friendsPageTitle => 'Mes amis';

  @override
  String get friendsActiveNowTitle => 'Actif en ce moment';

  @override
  String get friendsActiveNowEmptyTitle => 'C\'est calme pour l\'instant...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Lorsque vos amis sont actifs dans les salons vocaux, leur activité s\'affiche ici.';

  @override
  String get friendsTabOnline => 'En ligne';

  @override
  String get friendsTabAll => 'Tout';

  @override
  String get friendsTabPending => 'En attente';

  @override
  String get friendsTabBlocked => 'Bloqué';

  @override
  String get friendsSearchOnline => 'Rechercher des amis en ligne';

  @override
  String get friendsSearchAll => 'Rechercher des amis';

  @override
  String get friendsSearchPending => 'Rechercher les demandes en attente';

  @override
  String get friendsSearchBlocked => 'Rechercher des utilisateurs bloqués';

  @override
  String get friendsEmptySearchTitle =>
      'Aucun ami ne correspond à cette recherche';

  @override
  String get friendsEmptySearchBody =>
      'Essayez un autre nom ou vérifiez l\'orthographe.';

  @override
  String get friendsEmptyOnlineTitle => 'Aucun ami en ligne';

  @override
  String get friendsEmptyOnlineBody =>
      'Quand ils seront en ligne, ils apparaîtront ici.';

  @override
  String get friendsEmptyAllTitle => 'Pas encore d\'amis';

  @override
  String get friendsEmptyAllBody =>
      'Là où nous allons, il nous faut plus d\'amis.';

  @override
  String get friendsEmptyPendingTitle => 'Aucune demande en attente';

  @override
  String get friendsEmptyPendingBody =>
      'Les demandes d\'ami en attente s\'affichent ici.';

  @override
  String get friendsEmptyBlockedBody => 'Vous n\'avez bloqué personne.';

  @override
  String get friendsOutgoingStatus => 'Demande d\'ami envoyée';

  @override
  String get friendsBlockedStatus => 'Bloqué';

  @override
  String get profileRemoveFriend => 'Supprimer l\'ami';

  @override
  String get profileUnblockUser => 'Débloquer l\'utilisateur';

  @override
  String get profileAcceptFriendRequest => 'Accepter la demande d’ami';

  @override
  String get profileCancelFriendRequest => 'Annuler la demande d\'ami';

  @override
  String get profileSendFriendRequest => 'Ajouter un ami';

  @override
  String get accountOverflowMenu => 'Options du compte';

  @override
  String get navHome => 'Accueil';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get navYou => 'Vous';

  @override
  String get guildFolderSettingsTitle => 'Paramètres du dossier';

  @override
  String get guildFolderNameLabel => 'Nom du dossier';

  @override
  String get guildFolderColorLabel => 'Couleur du dossier';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Afficher l\'icône lorsque le dossier est réduit';

  @override
  String get guildFolderIconLabel => 'Icône du dossier';

  @override
  String get guildFolderDelete => 'Supprimer le dossier';

  @override
  String get guildFolderIconFolder => 'Dossier';

  @override
  String get guildFolderIconStar => 'Étoile';

  @override
  String get guildFolderIconHeart => 'Cœur';

  @override
  String get guildFolderIconBookmark => 'Enregistrer';

  @override
  String get guildFolderIconGameController => 'Manette de jeu';

  @override
  String get guildFolderIconShield => 'Bouclier';

  @override
  String get guildFolderIconMusicNote => 'Note de musique';

  @override
  String get guildFolderMarkAsRead => 'Marquer le dossier comme lu';

  @override
  String get guildBulkMuteCommunities =>
      'Désactiver les notifications des communautés';

  @override
  String get guildBulkUnmuteCommunities =>
      'Réactiver les notifications des communautés';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Paramètres de notification de la communauté';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Paramètres de confidentialité de la communauté';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Autoriser @everyone et @here';

  @override
  String get guildBulkAllowRoleMentions => 'Autoriser les mentions de rôle';

  @override
  String get guildBulkEnableMobilePush =>
      'Activer les notifications push sur mobile';

  @override
  String get guildBulkDisableMobilePush =>
      'Désactiver les notifications push sur mobile';

  @override
  String get guildBulkAllowDirectMessages => 'Autoriser les messages privés';

  @override
  String get guildBulkBlockDirectMessages => 'Bloquer les messages privés';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Autoriser les messages privés des bots';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Bloquer les messages privés des bots';

  @override
  String get guildNavbarGroupDm => 'MP de groupe';

  @override
  String get guildNavbarCreateChannel => 'Créer un salon';

  @override
  String get guildNavbarChannelType => 'Type de salon';

  @override
  String get guildNavbarTextChannel => 'Salon textuel';

  @override
  String get guildNavbarTextChannelDescription =>
      'Envoyez des messages, des images, des GIF et des émojis';

  @override
  String get guildNavbarVoiceChannel => 'Salon vocal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Discutez ensemble avec la voix, la vidéo et le partage d\'écran';

  @override
  String get guildNavbarLinkChannel => 'Salon de lien';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Accès rapide à un site web ou une ressource externe';

  @override
  String get guildNavbarNameLabel => 'Nom';

  @override
  String get guildNavbarNewChannelHint => 'nouveau-salon';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Sélection du type de salon';

  @override
  String get guildNavbarPrivateChannel => 'Salon privé';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Seuls les membres et rôles sélectionnés pourront voir ce salon.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Ajouter des membres ou des rôles';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Rechercher des membres ou des rôles';

  @override
  String get guildNavbarCreateCategory => 'Créer une catégorie';

  @override
  String get guildNavbarNewCategoryHint => 'Nouvelle catégorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Invitez des amis sur $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Les destinataires seront dirigés vers le salon #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Rechercher des amis';

  @override
  String get guildNavbarNoFriendsYet => 'Pas encore d\'amis';

  @override
  String get guildNavbarNoResults => 'Aucun résultat';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Ou, envoyez un lien d\'invitation à un ami :';

  @override
  String get guildNavbarInviteLink => 'Lien d\'invitation';

  @override
  String get guildNavbarCopy => 'Copier';

  @override
  String get guildNavbarCopied => 'Copié !';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Votre lien d\'invitation expire dans 7 jours.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ce lien d\'invitation n\'expire jamais.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Votre lien d\'invitation expire dans $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Modifier le lien d\'invitation';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Paramètres du lien d\'invitation';

  @override
  String get guildNavbarExpireAfter => 'Expire après';

  @override
  String get guildNavbarMaxUses => 'Nombre max. d\'utilisations';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Accorder une adhésion temporaire';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Les membres seront supprimés lorsqu\'ils seront hors ligne, sauf si un rôle est attribué';

  @override
  String get guildNavbarCreateNewLink => 'Créer un nouveau lien';

  @override
  String get guildNavbarSent => 'Envoyé';

  @override
  String get guildNavbarInvite => 'Inviter';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Quitter la communauté';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Êtes-vous sûr de vouloir quitter cette communauté ? Vous ne pourrez plus voir aucun message.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Quitter la communauté';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Supprimer vos messages dans cette communauté ?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Supprimez définitivement tous les messages que vous avez envoyés ici, dans tous les salons. Impossible d\'annuler.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Supprimer mes messages';

  @override
  String get guildNavbarDeletedYourMessages => 'Vos messages ont été supprimés';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Impossible de supprimer vos messages';

  @override
  String get guildNavbarRemoveOverride => 'Supprimer le réglage spécifique';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Muted jusqu\'au $formattedDate';
  }

  @override
  String get channelMutedHint => 'En sourdine';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Accessible uniquement au personnel $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Les invitations sont actuellement suspendues dans cette communauté';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Les invitations sont suspendues suite à un possible raid';

  @override
  String get guildNavbarDurationNever => 'jamais';

  @override
  String get guildNavbarDuration30Minutes => '30 minutes';

  @override
  String get guildNavbarDuration1Hour => '1 heure';

  @override
  String get guildNavbarDuration6Hours => '6 heures';

  @override
  String get guildNavbarDuration12Hours => '12 heures';

  @override
  String get guildNavbarDuration1Day => '1 jour';

  @override
  String get guildNavbarDuration7Days => '7 jours';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count secondes';
  }

  @override
  String get guildNavbarNever => 'Jamais';

  @override
  String get guildNavbarNoLimit => 'Aucune limite';

  @override
  String get guildNavbarOneUse => '1 utilisation';

  @override
  String guildNavbarUses(int count) {
    return '$count utilisations';
  }

  @override
  String get guildMenuMarkAsRead => 'Marquer comme lu';

  @override
  String get guildMenuInviteMembers => 'Inviter des membres';

  @override
  String get guildMenuCommunitySettings => 'Paramètres de la communauté';

  @override
  String get guildMenuEditCommunityProfile =>
      'Modifier le profil dans la communauté';

  @override
  String get guildMenuUnmuteCommunity =>
      'Réactiver les notifications de la communauté';

  @override
  String get guildMenuMuteCommunity =>
      'Désactiver les notifications de la communauté';

  @override
  String get guildMenuHideMutedChannels => 'Masquer les salons mis en sourdine';

  @override
  String get guildMenuDebugCommunity => 'Déboguer la communauté';

  @override
  String get guildMenuCopyCommunityId =>
      'Copier l\'identifiant de la communauté';

  @override
  String get guildMenuReportCommunity => 'Signaler la communauté';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Jusqu\'à $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Général';

  @override
  String get guildMenuSettingsRoles => 'Rôles et autorisations';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stickers';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sécurité et modération';

  @override
  String get guildMenuSettingsActivityLog => 'Journal d’activité';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Explorer';

  @override
  String get guildMenuSettingsMembers => 'Membres';

  @override
  String get guildMenuSettingsInviteLinks => 'Invitations';

  @override
  String get guildMenuSettingsBans => 'Bannissements';

  @override
  String get guildMenuSettingsChannels => 'Salons';

  @override
  String get guildSettingsNoPermission =>
      'Vous n\'avez pas la permission de voir cet onglet des paramètres.';

  @override
  String get guildSettingsOverviewIconTitle => 'Icône';

  @override
  String get guildSettingsOverviewBannerTitle => 'Bannière';

  @override
  String get guildSettingsOverviewNameTitle => 'Nom';

  @override
  String get guildSettingsOverviewNameHint => 'Ma super communauté';

  @override
  String get guildSettingsCreateRole => 'Créer un rôle';

  @override
  String get guildSettingsRolesListTitle => 'Rôles';

  @override
  String get guildSettingsRolesNewRole => 'Nouveau rôle';

  @override
  String get guildSettingsRolesDeleteRole => 'Supprimer le rôle';

  @override
  String get guildSettingsRolesBackToRoles => 'Retour aux rôles';

  @override
  String get guildSettingsBackToSettings => 'Retour aux paramètres';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Modifier « $name »';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Configurer les paramètres et les permissions du rôle';

  @override
  String get guildSettingsRolesDisplaySection => 'Affichage';

  @override
  String get guildSettingsRolesRoleName => 'Nom du rôle';

  @override
  String get guildSettingsRolesRoleColor => 'Couleur du rôle';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Saisissez une couleur (hex, rgb(), hsl() ou nom) ou utilisez le sélecteur.';

  @override
  String get guildSettingsRolesShowSeparately => 'Afficher ce rôle séparément';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Répertorie les membres ayant ce rôle dans leur propre section de la liste des membres.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Autoriser les mentions pour ce rôle';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Les membres ayant la permission « $permission » peuvent toujours mentionner des rôles, quel que soit ce réglage.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Icône du rôle';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Importez une image ou choisissez un emoji. À côté du nom de chaque membre s\'affiche l\'icône de son rôle le plus élevé qui en a une.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Au moins $minimumSize, $maxSize maximum.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Importer l\'icône du rôle';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Icône actuelle du rôle, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Icône actuelle du rôle, image importée';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Choisir un emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Importer une image';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Supprimer l\'icône';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Les icônes animées ne sont pas prises en charge. Utilisez une image statique.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ce type de fichier n\'est pas pris en charge. Les types pris en charge sont $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Impossible de charger cette image. Essayez-en une autre.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Voici comment les messages s\'affichent';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Icône du rôle, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Recadrer l\'icône du rôle';

  @override
  String get roleIconCropSave => 'Enregistrer l\'icône';

  @override
  String get roleIconCropSkip => 'Ignorer le recadrage';

  @override
  String get roleIconCropFailed =>
      'Échec du recadrage de l\'icône. Veuillez réessayer.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Faites glisser pour repositionner l\'icône du rôle et utilisez la molette de défilement ou le pincement pour zoomer. La taille minimale recommandée est de $minimumWidth×$minimumHeight pixels.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Utilisez ce bouton pour effacer rapidement toutes les permissions.';

  @override
  String get guildSettingsRolesClearPermissions => 'Effacer les permissions';

  @override
  String get guildSettingsRolesPermissionsSection => 'Permissions';

  @override
  String get guildSettingsRolesSearchPermissions =>
      'Rechercher des permissions';

  @override
  String get guildSettingsRolesDenseLayout => 'Disposition dense';

  @override
  String get guildSettingsRolesComfyLayout => 'Disposition confortable';

  @override
  String get guildSettingsRolesSingleColumn => 'Colonne unique';

  @override
  String get guildSettingsRolesTwoColumns => 'Deux colonnes';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Aucune permission trouvée';

  @override
  String get guildSettingsRolesHoistOrder => 'Ordre d\'affichage';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Réinitialiser par défaut';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Faites glisser les rôles pour personnaliser l\'ordre d\'affichage dans la liste des membres.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Aucun rôle affiché séparément. Activez « Afficher ce rôle séparément » dans les paramètres d’un rôle pour qu’il apparaisse ici.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour modifier ces permissions';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Vous ne pouvez pas modifier un rôle égal ou supérieur à votre rôle le plus élevé';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Vous ne pouvez pas accorder une permission que vous n’avez pas';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Vous ne pouvez pas supprimer cette autorisation, car cela vous la retirerait à vous-même';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Rôles mis à jour';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rôle créé';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rôle supprimé avec succès';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Ordre d\'affichage réinitialisé par défaut';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Le nom du rôle est obligatoire';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Donnez un nom au rôle avant d\'enregistrer.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Impossible de créer le rôle';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Impossible de mettre à jour les rôles';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Impossible de supprimer le rôle';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '« $name » n\'a pas pu être supprimé. Veuillez réessayer.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Impossible de réinitialiser l’ordre d’affichage';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Réessayez dans un instant.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le rôle $name ? Tous les membres ayant ce rôle ne l\'auront plus.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Toute la communauté';

  @override
  String get permissionCategoryMessagesMedia => 'Messages et médias';

  @override
  String get permissionCategoryModeration => 'Modération';

  @override
  String get permissionCategoryChannelAccess => 'Accès aux salons';

  @override
  String get permissionCategoryChannelManagement => 'Gestion des salons';

  @override
  String get permissionCategoryAudioVideo => 'Audio et vidéo';

  @override
  String get permissionAdministrator => 'Administrateur';

  @override
  String get permissionAdministratorDescription =>
      'Accorde toutes les permissions et contourne les restrictions des salons. Permission très sensible.';

  @override
  String get permissionViewActivityLog => 'Voir le journal d\'activité';

  @override
  String get permissionViewActivityLogDescription =>
      'Lire le journal d\'activité de la communauté (modifications et actions de modération).';

  @override
  String get permissionManageCommunity => 'Gérer la communauté';

  @override
  String get permissionManageCommunityDescription =>
      'Modifier les paramètres généraux comme le nom, la description et l\'icône.';

  @override
  String get permissionManageRoles => 'Gérer les rôles';

  @override
  String get permissionManageRolesDescription =>
      'Créer, modifier ou supprimer des rôles inférieurs à votre rôle le plus élevé. Permet également de modifier les permissions spécifiques aux salons.';

  @override
  String get permissionManageChannels => 'Gérer les salons';

  @override
  String get permissionManageChannel => 'Gérer le salon';

  @override
  String get permissionManageChannelDescription =>
      'Renommer et modifier les paramètres de ce salon.';

  @override
  String get permissionManagePermissions => 'Gérer les permissions';

  @override
  String get permissionManagePermissionsDescription =>
      'Modifier les permissions spécifiques aux rôles et aux membres dans ce salon.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Créer, modifier ou supprimer des webhooks pour ce salon.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Voir la liste des membres de ce salon.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Gérez les liens d’invitation pour ce salon.';

  @override
  String get permissionOverwriteDeny => 'Refuser';

  @override
  String get permissionOverwriteInherit => 'Neutre (hérité)';

  @override
  String get permissionOverwriteAllow => 'Autoriser';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Utilisez ces boutons pour définir rapidement toutes les permissions.';

  @override
  String get permissionManageChannelsDescription =>
      'Créer, modifier ou supprimer des salons et des catégories.';

  @override
  String get permissionKickMembers => 'Expulser des membres';

  @override
  String get permissionBanMembers => 'Bannir des membres';

  @override
  String get permissionCreateInviteLinks => 'Créer des liens d\'invitation';

  @override
  String get permissionChangeOwnNickname => 'Modifier son propre surnom';

  @override
  String get permissionChangeOwnNicknameDescription => 'Modifier votre surnom.';

  @override
  String get permissionManageNicknames => 'Gérer les surnoms';

  @override
  String get permissionManageNicknamesDescription =>
      'Modifier les surnoms des autres membres.';

  @override
  String get permissionCreateEmojiStickers =>
      'Créer des emojis et des stickers';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Importer de nouveaux emojis et stickers et gérer vos propres créations.';

  @override
  String get permissionManageEmojiStickers =>
      'Gérer les emojis et les stickers';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Modifier ou supprimer les emojis et les stickers créés par d’autres membres.';

  @override
  String get permissionManageWebhooks => 'Gérer les webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'Créer, modifier ou supprimer des webhooks.';

  @override
  String get permissionSendMessages => 'Envoyer des messages';

  @override
  String get permissionSendTtsMessages =>
      'Envoyer des messages de synthèse vocale';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Envoyer des messages vocaux.';

  @override
  String get permissionManageMessages => 'Gérer les messages';

  @override
  String get permissionManageMessagesDescription =>
      'Supprimer les messages des autres membres. L\'épinglage est géré séparément.';

  @override
  String get permissionPinMessages => 'Épingler des messages';

  @override
  String get permissionEmbedLinks => 'Intégrer des liens';

  @override
  String get permissionAttachFiles => 'Joindre des fichiers';

  @override
  String get permissionMentionEveryone => 'Utiliser @everyone/@here et @rôle';

  @override
  String get permissionMentionEveryoneDescription =>
      'Mentionner tout le monde ou n\'importe quel rôle (même si le rôle n\'est pas configuré pour être mentionnable).';

  @override
  String get permissionUseExternalEmoji => 'Utiliser des emojis externes';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Utiliser les emojis d\'autres communautés.';

  @override
  String get permissionUseExternalStickers => 'Utiliser des stickers externes';

  @override
  String get permissionAddReactions => 'Ajouter des réactions';

  @override
  String get permissionAddReactionsDescription =>
      'Ajouter de nouvelles réactions aux messages.';

  @override
  String get permissionBypassSlowmode => 'Ignorer le mode lent';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignorer les limites de fréquence des messages par salon.';

  @override
  String get permissionTimeOutMembers =>
      'Appliquer une restriction temporaire aux membres';

  @override
  String get permissionTimeOutMembersDescription =>
      'Empêcher les membres d\'envoyer des messages, de réagir et de rejoindre les conversations vocales pendant une certaine durée.';

  @override
  String get permissionViewChannel => 'Voir le salon';

  @override
  String get permissionViewChannelMembers => 'Voir les membres du salon';

  @override
  String get permissionViewChannelMembersDescription =>
      'Voir la liste des membres des salons de cette communauté.';

  @override
  String get permissionConnect => 'Connecter';

  @override
  String get permissionSpeak => 'Parler';

  @override
  String get permissionStreamVideo => 'Diffuser la vidéo';

  @override
  String get permissionUseVoiceActivity => 'Utiliser l\'activité vocale';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Sans cette permission, « Appuyer pour parler » est requis.';

  @override
  String get permissionPrioritySpeaker => 'Priorité de parole';

  @override
  String get permissionMuteMembers => 'Couper le micro des membres';

  @override
  String get permissionDeafenMembers => 'Désactiver le son des membres';

  @override
  String get permissionMoveMembers => 'Déplacer des membres';

  @override
  String get permissionMoveMembersDescription =>
      'Faites glisser les membres entre les canaux auxquels ils peuvent accéder.';

  @override
  String get permissionSetVoiceRegion => 'Définir la région vocale';

  @override
  String get permissionManageThreads => 'Gérer les fils de discussion';

  @override
  String get permissionManageThreadsDescription =>
      'Renommer, archiver, verrouiller et supprimer des fils, définir leur mode lent et voir les fils privés.';

  @override
  String get permissionCreatePublicThreads => 'Créer des fils publics';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Créer des fils visibles par toutes les personnes qui peuvent voir le salon.';

  @override
  String get permissionCreatePrivateThreads => 'Créer des fils privés';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Créer des fils accessibles uniquement sur invitation.';

  @override
  String get permissionSendMessagesInThreads =>
      'Envoyer des messages dans les fils';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Envoyer des messages dans les fils et les publications de forum.';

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
  String get threadErrorArchived => 'Ce fil est archivé.';

  @override
  String get threadErrorLocked =>
      'Ce fil est verrouillé. Seuls les modérateurs peuvent y publier ou le rouvrir.';

  @override
  String get threadErrorAlreadyCreated => 'Un fil existe déjà pour ce message.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Cette communauté a atteint sa limite de fils actifs.';

  @override
  String get threadErrorMaxMembers => 'Ce fil a atteint sa limite de membres.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Une seule publication peut être épinglée dans ce forum.';

  @override
  String get threadErrorMaxForumTags =>
      'Un forum peut avoir 20 tags au maximum.';

  @override
  String get threadErrorTagNamesUnique =>
      'Les noms des tags doivent être uniques.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Ajoutez un tag que tout le monde peut utiliser avant de rendre les tags obligatoires.';

  @override
  String get threadErrorTagRequired =>
      'Choisissez au moins un tag pour cette publication.';

  @override
  String get threadErrorUnknownTag =>
      'L\'un des tags sélectionnés n\'existe plus.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Ces paramètres de notification ne sont pas valides pour un fil.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Les publications sont encore en cours d\'indexation. Réessayez dans un instant.';

  @override
  String get threadErrorInvalidChannelType =>
      'Cette action n\'est pas disponible dans ce salon.';

  @override
  String get threadCreate => 'Créer un fil';

  @override
  String get threadName => 'Nom du fil';

  @override
  String get threadNameRequired => 'Donnez un nom au fil.';

  @override
  String get threadNewThreadPlaceholder => 'Nouveau fil';

  @override
  String get threadPrivate => 'Fil privé';

  @override
  String get threadPrivateDescription =>
      'Seules les personnes que vous invitez et les modérateurs peuvent voir ce fil.';

  @override
  String get threadStarterMessage => 'Message';

  @override
  String get threadStarterMessagePlaceholder =>
      'Saisissez un message pour démarrer la conversation !';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Vous pourrez créer un autre fil dans $seconds secondes.',
      one: 'Vous pourrez créer un autre fil dans 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Impossible de créer le fil : $detail';
  }

  @override
  String get threadBrowserTitle => 'Fils';

  @override
  String get threadBrowserActive => 'Actifs';

  @override
  String get threadBrowserArchived => 'Fermés';

  @override
  String get threadBrowserJoined => 'Rejoints';

  @override
  String get threadBrowserOtherActive => 'Autres fils actifs';

  @override
  String get threadBrowserPublic => 'Fils publics';

  @override
  String get threadBrowserPrivate => 'Fils privés';

  @override
  String get threadBrowserEmpty =>
      'Il n\'y a aucun fil. Restez concentré sur une conversation grâce à un fil, un salon textuel temporaire.';

  @override
  String get threadBrowserArchivedEmpty => 'Il n\'y a aucun fil fermé.';

  @override
  String get threadBrowserLoadMore => 'Charger plus';

  @override
  String get threadBrowserSearch => 'Rechercher des fils';

  @override
  String get threadBrowserSearchEmpty => 'Aucun fil ne correspond';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Essayez un autre nom ou consultez l\'autre onglet.';

  @override
  String get threadBrowserSearchFailed =>
      'Impossible de rechercher des fils. Réessayez plus tard.';

  @override
  String get threadBrowserSearchIndexing =>
      'La recherche se prépare pour cette communauté. Nouvel essai dans un instant…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '$count message',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Certains rôles mentionnés n\'ont pas été ajoutés à ce fil.';

  @override
  String get threadMembers => 'Membres du fil';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Personne n\'a encore rejoint ce fil.';

  @override
  String threadRemoveMember(String name) {
    return 'Retirer $name du fil';
  }

  @override
  String get threadJoin => 'Rejoindre le fil';

  @override
  String get threadLeave => 'Quitter le fil';

  @override
  String get threadJoinNotice =>
      'Rejoignez ce fil pour le suivre dans votre liste de salons et recevoir des notifications.';

  @override
  String get threadArchivedNotice =>
      'Ce fil est fermé. Envoyer un message le rouvrira.';

  @override
  String get threadLockedNotice =>
      'Ce fil est verrouillé. Seuls les modérateurs peuvent envoyer des messages.';

  @override
  String get threadArchive => 'Fermer le fil';

  @override
  String get threadUnarchive => 'Rouvrir le fil';

  @override
  String get threadLock => 'Verrouiller le fil';

  @override
  String get threadUnlock => 'Déverrouiller le fil';

  @override
  String get threadDelete => 'Supprimer le fil';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Êtes-vous sûr de vouloir supprimer $threadName ? Cette action est irréversible.';
  }

  @override
  String get threadDeleted => 'Fil supprimé';

  @override
  String get threadMarkAsRead => 'Marquer comme lu';

  @override
  String get threadMute => 'Désactiver les notifications du fil';

  @override
  String get threadUnmute => 'Réactiver les notifications du fil';

  @override
  String get threadMuted => 'Notifications du fil désactivées';

  @override
  String get threadUnmuted => 'Notifications du fil réactivées';

  @override
  String get threadNotificationSettings => 'Paramètres de notification';

  @override
  String get threadNotificationParentDefault =>
      'Utiliser le paramètre par défaut du salon';

  @override
  String get threadCopyLink => 'Copier le lien';

  @override
  String get threadCopyId => 'Copier l\'ID du fil';

  @override
  String get threadMoreOptions => 'Plus d\'options';

  @override
  String get threadSettings => 'Paramètres du fil';

  @override
  String get threadSettingsSaved => 'Paramètres du fil enregistrés';

  @override
  String get threadAutoArchive => 'Masquer après inactivité';

  @override
  String get threadAutoArchiveDescription =>
      'Le fil n\'apparaît plus dans la liste des salons après cette période d\'inactivité.';

  @override
  String get threadDefaultAutoArchive => 'Masquer par défaut après inactivité';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Les nouveaux fils n\'apparaissent plus dans la liste des salons après cette période d\'inactivité.';

  @override
  String get threadDefaultSlowmode => 'Mode lent par défaut des fils';

  @override
  String get threadAutoArchiveOneHour => '1 heure';

  @override
  String get threadAutoArchiveOneDay => '24 heures';

  @override
  String get threadAutoArchiveThreeDays => '3 jours';

  @override
  String get threadAutoArchiveOneWeek => '1 semaine';

  @override
  String get threadInvitable => 'Autoriser tout le monde à inviter';

  @override
  String get threadInvitableDescription =>
      'Les membres de ce fil privé peuvent ajouter d\'autres personnes.';

  @override
  String threadStartedBy(String name) {
    return 'Créé par $name';
  }

  @override
  String get threadStarterDeleted => 'Message d\'origine supprimé.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username a créé un fil : $threadLink. Voir $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tous les fils';

  @override
  String get systemThreadCreatedThreadFallback => 'un fil';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username a créé un fil.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Pas encore d\'émojis personnalisés.';

  @override
  String get guildSettingsStickersEmpty =>
      'Pas encore d\'autocollants personnalisés.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Vérification des membres';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Choisissez les conditions à remplir pour publier ou envoyer des messages privés aux membres de la communauté.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Les membres avec des rôles peuvent contourner ces vérifications. Pour les espaces publics, nous recommandons d\'activer la vérification.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Les communautés présentes dans « Explorer » doivent exiger au minimum la vérification de l’adresse e-mail. Vous ne pouvez pas choisir « Aucune » tant que votre communauté figure dans « Explorer ».';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Contenu pour adultes et avertissements';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configurez l\'étiquetage du contenu mature et les avertissements de contenu optionnels pour les membres.';

  @override
  String get guildSettingsModerationMatureToggle => 'Contenu pour adultes';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Marquez cette communauté comme contenant du contenu mature.';

  @override
  String get guildSettingsVerificationNone => 'Aucune';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Aucune vérification n\'est requise.';

  @override
  String get guildSettingsVerificationLow => 'Faible';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Nécessite une adresse e-mail vérifiée.';

  @override
  String get guildSettingsVerificationMedium => 'Moyen';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Nécessite une adresse e-mail vérifiée et un compte âgé d\'au moins 5 minutes.';

  @override
  String get guildSettingsVerificationHigh => 'Élevé';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Exige les conditions du niveau moyen, ainsi qu’une présence dans la communauté depuis au moins 10 minutes.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Suivre les actions des modérateurs dans toute la communauté.';

  @override
  String get guildSettingsAuditLogEmpty => 'Aucun journal pour l\'instant';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Les actions de modération et les modifications de la communauté apparaîtront ici.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tous les utilisateurs';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Toutes les actions';

  @override
  String get guildSettingsAuditLogNoReason => 'Aucune raison n\'a été fournie.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Utilisateur inconnu';

  @override
  String get guildSettingsAuditLogReason => 'Raison';

  @override
  String get guildSettingsAuditLogSomeone => 'quelqu\'un';

  @override
  String get guildSettingsAuditLogSomething => 'quelque chose';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entité inconnue';

  @override
  String get guildSettingsAuditLogNothing => 'rien';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Cible inconnue';

  @override
  String get auditLogActionGuildUpdate => 'Communauté mise à jour';

  @override
  String get auditLogActionChannelCreate => 'Salon créé';

  @override
  String get auditLogActionChannelUpdate => 'Salon mis à jour';

  @override
  String get auditLogActionChannelDelete => 'Salon supprimé';

  @override
  String get auditLogActionThreadCreate => 'Fil créé';

  @override
  String get auditLogActionThreadUpdate => 'Fil mis à jour';

  @override
  String get auditLogActionThreadDelete => 'Fil supprimé';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Autorisation de salon ajoutée';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Autorisation de salon mise à jour';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Autorisation de salon supprimée';

  @override
  String get auditLogActionMemberKick => 'Membre expulsé';

  @override
  String get auditLogActionMemberPrune => 'Membres purgés';

  @override
  String get auditLogActionMemberBanAdd => 'Membre banni';

  @override
  String get auditLogActionMemberBanRemove => 'Bannissement du membre levé';

  @override
  String get auditLogActionMemberUpdate => 'Membre mis à jour';

  @override
  String get auditLogActionMemberRoleUpdate => 'Rôles du membre mis à jour';

  @override
  String get auditLogActionMemberMove => 'Membre déplacé';

  @override
  String get auditLogActionMemberDisconnect => 'Membre déconnecté';

  @override
  String get auditLogActionBotAdd => 'Bot ajouté';

  @override
  String get auditLogActionRoleCreate => 'Rôle créé';

  @override
  String get auditLogActionRoleUpdate => 'Rôle mis à jour';

  @override
  String get auditLogActionRoleDelete => 'Rôle supprimé';

  @override
  String get auditLogActionInviteCreate => 'Invitation créée';

  @override
  String get auditLogActionInviteUpdate => 'Invitation mise à jour';

  @override
  String get auditLogActionInviteDelete => 'Invitation supprimée';

  @override
  String get auditLogActionWebhookCreate => 'Webhook créé';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook mis à jour';

  @override
  String get auditLogActionWebhookDelete => 'Webhook supprimé';

  @override
  String get auditLogActionEmojiCreate => 'Emoji créé';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji mis à jour';

  @override
  String get auditLogActionEmojiDelete => 'Emoji supprimé';

  @override
  String get auditLogActionStickerCreate => 'Sticker créé';

  @override
  String get auditLogActionStickerUpdate => 'Sticker mis à jour';

  @override
  String get auditLogActionStickerDelete => 'Sticker supprimé';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Message supprimé';

  @override
  String get auditLogActionMessageBulkDelete => 'Messages supprimés';

  @override
  String get auditLogActionMessagePin => 'Message épinglé';

  @override
  String get auditLogActionMessageUnpin => 'Message désépinglé';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor a mis à jour les paramètres de la communauté.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor a créé le salon $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor a mis à jour le salon $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor a supprimé le salon $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor a créé le fil $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor a mis à jour le fil $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor a supprimé le fil $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor a ajouté des autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a ajouté des autorisations de salon pour $target dans le salon $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor a mis à jour les autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a mis à jour les autorisations de salon pour $target dans le salon $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor a supprimé les autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a supprimé les autorisations de salon pour $target dans $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor a expulsé $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor a banni $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor a débanni $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor a mis à jour $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor a mis à jour les rôles de $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor a purgé les membres inactifs.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor a purgé les membres inactifs depuis $days jours.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor a déplacé $target vers un autre salon vocal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a déplacé $target vers $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor a déconnecté $target du vocal.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor a ajouté le bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor a créé le rôle $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor a mis à jour le rôle $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor a supprimé le rôle $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor a créé l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a créé l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor a mis à jour l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a mis à jour l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor a supprimé l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a supprimé l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor a créé le webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor a mis à jour le webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor a supprimé le webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor a ajouté l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor a mis à jour l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor a supprimé l\'emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor a ajouté le sticker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor a mis à jour le sticker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor a supprimé le sticker $target.';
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
    return '$actor a supprimé un message.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor a supprimé un message dans $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor a supprimé plusieurs messages.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor a supprimé $count messages.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor a supprimé plusieurs messages dans $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor a supprimé $count messages dans $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor a épinglé un message.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor a épinglé un message dans $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor a désépinglé un message.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor a désépinglé un message dans $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor a effectué une action d\'audit sur $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'A mis à jour $field de $oldValue à $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'A défini $field sur $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'A effacé $field (était $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'A mis à jour $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'A renommé la communauté en $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'A mis à jour l\'icône de la communauté.';

  @override
  String get auditLogChangePausedInvites => 'A suspendu les invitations.';

  @override
  String get auditLogChangeResumedInvites => 'A réactivé les invitations.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'A activé la bannière détachée.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'A désactivé la bannière détachée.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'A autorisé les noms de salons textuels flexibles.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'A cessé d\'autoriser les noms de salons textuels flexibles.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'A masqué la couronne du propriétaire de la communauté.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'A cessé de masquer la couronne du propriétaire de la communauté.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'A autorisé d\'autres personnes à cloner les emojis de cette communauté.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'A cessé d\'autoriser d\'autres personnes à cloner les emojis de cette communauté.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'A autorisé d\'autres personnes à cloner les stickers de cette communauté.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'A cessé d\'autoriser d\'autres personnes à cloner les stickers de cette communauté.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'A renommé le salon en $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'A effacé le sujet.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'A mis à jour le sujet à $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'A activé le contenu pour adultes.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'A désactivé le contenu pour adultes.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'A défini le surnom sur $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'A supprimé le surnom $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'A mis le membre en sourdine.';

  @override
  String get auditLogChangeUnmutedMember => 'A retiré la sourdine du membre.';

  @override
  String get auditLogChangeDeafenedMember => 'A rendu le membre sourd.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'A rétabli l\'audition du membre.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'A ajouté $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'A supprimé $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'A défini l\'icône du rôle sur $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'A remplacé l\'icône du rôle de $oldEmoji par $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Supprimé l\'icône du rôle';

  @override
  String get auditLogChangeRoleIconSet =>
      'A défini une icône de rôle personnalisée';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Icône de rôle personnalisée modifiée';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Supprimé l\'icône personnalisée du rôle';

  @override
  String auditLogOptionChannel(String value) {
    return 'Salon : $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Message : $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Invité par $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A supprimé $count messages.',
      one: 'A supprimé $count message.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A supprimé $count membres.',
      one: 'A supprimé $count membre.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Cette invitation n\'expire jamais.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Accorde une adhésion temporaire.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Accorde une adhésion permanente.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Afficher et gérer tous les webhooks configurés pour votre communauté.';

  @override
  String get guildSettingsWebhooksEmpty => 'Aucun webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Cette communauté n\'a pas encore de webhooks. Allez dans $channelSettingsPath pour en créer un.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour afficher et modifier les webhooks de cette communauté.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Échec du chargement des webhooks';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des webhooks. Veuillez réessayer.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks mis à jour';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Échec de la mise à jour des webhooks';

  @override
  String get guildSettingsUnknownChannel => 'Salon inconnu';

  @override
  String get guildSettingsCopiedUrl => 'URL copiée dans le presse-papiers';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Répertoriez votre communauté dans « Explorer » pour que d\'autres puissent la trouver et la rejoindre.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Pas assez de membres';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return 'Votre communauté doit compter au moins $_temp0 pour figurer dans « Explorer ».';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Statut :';

  @override
  String get guildSettingsDiscoveryStatusPending => 'En attente';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Approuvé';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Rejeté';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Supprimé';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Raison : $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Votre communauté figure dans « Explorer ». Vous pouvez modifier sa fiche ci-dessous ou la retirer.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Votre candidature est en attente d’examen. Vous pouvez encore modifier les détails de votre fiche ou retirer votre candidature.';

  @override
  String get guildSettingsDiscoveryCategory => 'Catégorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Choisissez la catégorie qui décrit le mieux votre communauté. Vous pourrez la modifier à tout moment.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Langue principale';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'La langue la plus parlée dans votre communauté. Elle sert à filtrer les résultats dans « Explorer ».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Description';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Décrivez votre communauté';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Une description est requise.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'La description doit contenir au moins $minLength caractères.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'La description ne doit pas dépasser $maxLength caractères.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Tags personnalisés';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Jusqu\'à $maxTags tags aident les gens à trouver votre communauté. Ils apparaissent quand les gens font une recherche dans « Explorer ».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Ajoutez une étiquette et appuyez sur Entrée';

  @override
  String get guildSettingsDiscoveryAddTag => 'Ajouter';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Supprimer le tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Impossible d’ajouter le tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Les tags doivent contenir entre 2 et $maxLength caractères alphanumériques.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Vous ne pouvez ajouter que $maxTags tags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Appliquer';

  @override
  String get guildSettingsDiscoverySave => 'Enregistrer';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Retirer';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Candidature à « Explorer » envoyée';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Fiche dans « Explorer » mise à jour';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Candidature à « Explorer » retirée';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Impossible de retirer la candidature';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Réessayez dans un instant.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Rechercher par nom d\'utilisateur ou ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count membres';
  }

  @override
  String get guildMembersRecentTitle => 'Membres récents';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Affichage de $displayedCount membres sur $totalCount au total';
  }

  @override
  String get guildMembersSort => 'Trier';

  @override
  String get guildSettingsMembersSortNewest => 'Du plus récent au plus ancien';

  @override
  String get guildMembersSortOldest => 'Du plus ancien au plus récent';

  @override
  String get guildMembersColumnName => 'Nom';

  @override
  String get guildMembersColumnMemberSince => 'Membre depuis';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'A rejoint $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Méthode d\'adhésion';

  @override
  String get guildMembersColumnRoles => 'Rôles';

  @override
  String get guildMembersFilterMemberSince => 'Filtrer par date d\'arrivée';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtrer par date de création du compte';

  @override
  String get guildMembersFilterJoinMethod => 'Filtrer par méthode d\'adhésion';

  @override
  String get guildMembersFilterRoles => 'Filtrer par rôles';

  @override
  String get guildMembersFilterAll => 'Tout';

  @override
  String get guildMembersFilterPast1Hour => 'Dernière heure';

  @override
  String get guildMembersFilterPast24Hours => '24 dernières heures';

  @override
  String get guildMembersFilterPast7Days => '7 derniers jours';

  @override
  String get guildMembersFilterPast2Weeks => '2 dernières semaines';

  @override
  String get guildMembersFilterPast3Weeks => '3 dernières semaines';

  @override
  String get guildMembersFilterPast4Weeks => '4 dernières semaines';

  @override
  String get guildMembersFilterPast3Months => '3 derniers mois';

  @override
  String get guildMembersFilterCustomRange => 'Plage personnalisée...';

  @override
  String get guildMembersDateRangeTitle => 'Plage de dates personnalisée';

  @override
  String get guildMembersDateAfter => 'Après le';

  @override
  String get guildMembersDateBefore => 'Avant le';

  @override
  String get guildMembersClearAll => 'Tout effacer';

  @override
  String get guildMembersRowsPerPage => 'Lignes par page';

  @override
  String get guildMembersEmptySearch =>
      'Personne ne correspond à cette recherche.';

  @override
  String get guildMembersLoadError =>
      'Un problème est survenu lors du chargement des membres. Veuillez réessayer plus tard.';

  @override
  String get guildMembersIndexing => 'Indexation des membres…';

  @override
  String get guildMembersJoinSourceCreator => 'Créateur de la communauté';

  @override
  String get guildMembersJoinSourceInvite => 'Inviter';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Invitation ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Invité par $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL personnalisée';

  @override
  String get guildMembersJoinSourceBotInvite => 'Invitation de bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Admin de la plateforme';

  @override
  String get guildMembersJoinSourceDiscovery => 'Explorer';

  @override
  String get guildMembersJoinMethodUnknown => 'Inconnu';

  @override
  String get guildMembersCommunityOwner => 'Propriétaire de la communauté';

  @override
  String get guildMembersViewAllRoles => 'Voir tous les rôles';

  @override
  String get guildMembersJoinedJustNow => 'À l\'instant';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count minute(s)',
      one: 'Il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count heures',
      one: 'Il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Membres';

  @override
  String get guildSettingsInvitesTitle => 'Invitations';

  @override
  String get guildSettingsInvitesDescription =>
      'Voir toutes les invitations pour cette communauté. Pour créer une nouvelle invitation, accédez à un salon et utilisez le bouton d\'invitation.';

  @override
  String get guildSettingsInvitesEmpty => 'Aucun lien d\'invitation';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Cette communauté n\'a pas encore de liens d\'invitation. Accédez à un salon et créez une invitation pour inviter des personnes.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Échec du chargement des invitations';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des invitations. Veuillez réessayer.';

  @override
  String get guildSettingsInvitesTryAgain => 'Réessayer';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Afficher la date de création au lieu de la date d\'expiration';

  @override
  String get guildSettingsInvitesPauseInvites =>
      'Mettre les invitations en pause';

  @override
  String get guildSettingsInvitesEnableInvites => 'Activer les invitations';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Mettre en pause les invitations pour cette communauté';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Activer les invitations pour cette communauté';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Mettre les invitations en pause ? Les nouveaux utilisateurs ne pourront pas rejoindre via les liens d\'invitation tant que vous ne les réactiverez pas. Les membres existants ne seront pas affectés.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Activer les invitations ? Les utilisateurs pourront à nouveau rejoindre cette communauté via des liens d\'invitation.';

  @override
  String get guildSettingsInvitesPause => 'Suspendre';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Les invitations sont suspendues pour cette communauté.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Les invitations sont suspendues car $productName a détecté un raid potentiel. Les nouveaux utilisateurs ne peuvent pas rejoindre pour le moment.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Auteur de l’invitation :';

  @override
  String get guildSettingsInvitesLabelChannel => 'Salon :';

  @override
  String get guildSettingsInvitesLabelCode => 'Code :';

  @override
  String get guildSettingsInvitesLabelUses => 'Utilisations :';

  @override
  String get guildSettingsInvitesLabelCreated => 'Créé :';

  @override
  String get guildSettingsInvitesLabelExpires => 'Expire :';

  @override
  String get guildSettingsInvitesUnknown => 'Inconnu';

  @override
  String get guildSettingsInvitesNoCategory => 'Aucune catégorie';

  @override
  String get guildSettingsInvitesExpired => 'Expiré';

  @override
  String get guildSettingsInvitesNever => 'Jamais';

  @override
  String get guildSettingsInvitesCopyLink => 'Copier le lien d\'invitation';

  @override
  String get guildSettingsInvitesRevoke => 'Révoquer l\'invitation';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Impossible de révoquer l\'invitation';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Le lien pourrait encore fonctionner. Réessayez dans un instant.';

  @override
  String get guildSettingsBansDescription =>
      'Voir et gérer les utilisateurs bannis.';

  @override
  String get guildSettingsBansSearchHint => 'Rechercher des bannissements';

  @override
  String get guildSettingsBansEmpty => 'Aucun utilisateur banni.';

  @override
  String get guildSettingsBanExpiresLabel => 'Expire le';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Aucun bannissement ne correspond à votre recherche.';

  @override
  String get guildSettingsBanDetailsTitle => 'Détails du bannissement';

  @override
  String get guildSettingsBanViewDetails => 'Voir les détails';

  @override
  String get guildSettingsBannedOn => 'Banni le';

  @override
  String get guildSettingsBannedBy => 'Banni par';

  @override
  String get guildSettingsRevokeBanTitle => 'Révoquer le bannissement';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Êtes-vous sûr de vouloir révoquer le bannissement de $displayName ? Il pourra rejoindre la communauté.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Bannissement révoqué pour $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Paramètres de la communauté';

  @override
  String get guildSettingsDeleteCommunity => 'Supprimer la communauté';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Voulez-vous vraiment supprimer cette communauté ? Cette action est irréversible. Tous les salons, messages et paramètres seront définitivement supprimés.';

  @override
  String get guildSettingsCommunityDeleted => 'Communauté supprimée';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Impossible de supprimer cette communauté';

  @override
  String get guildSettingsCategoryExpressions => 'Expressions';

  @override
  String get guildSettingsCategoryCommunity => 'Communauté';

  @override
  String get guildSettingsCategoryIntegrations => 'Intégrations';

  @override
  String get guildSettingsCategoryPeople => 'Personnes';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Image de marque';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Mettez à jour votre icône, votre nom, votre bannière et l\'arrière-plan d\'invitation';

  @override
  String get guildSettingsOverviewBannerUpload => 'Importer une bannière';

  @override
  String get guildSettingsOverviewIdleTitle => 'Paramètres d\'inactivité';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configurer le salon AFK et le délai d\'attente';

  @override
  String get guildSettingsOverviewSystemTitle => 'Système et accueil';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Choisir la destination des messages système et de bienvenue';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Notifications par défaut';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Les communautés de plus de 250 personnes sont automatiquement réglées sur « Mentions seulement ». Votre réglage d\'origine est conservé et sera restauré si la communauté compte moins de 250 membres.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Autoriser les noms de salons textuels flexibles';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Masquer la couronne du propriétaire de la communauté';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Bannière détachée';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Affiche la bannière dans sa propre section sous l\'en-tête de la communauté.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Importer une icône';

  @override
  String get guildSettingsOverviewRemoveImage => 'Supprimer';

  @override
  String get guildSettingsOverviewSplashTitle =>
      'Arrière-plan de l\'invitation';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Arrière-plan de l’aperçu d’invitation dans le chat';

  @override
  String get guildSettingsOverviewUploadBackground =>
      'Importer une image de fond';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Aucune bannière de communauté';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Pas d\'arrière-plan d\'invitation';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Aperçu';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Voir à quoi ressemble votre invitation pour les visiteurs.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Noms des salons textuels';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Couronne du propriétaire de la communauté';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configurez si l\'icône de la couronne est affichée à côté du propriétaire de la communauté';

  @override
  String get guildSettingsSplashCardAlignment => 'Alignement de la carte';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centrer';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Gauche';

  @override
  String get guildSettingsSplashAlignmentRight => 'Droite';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'S\'applique uniquement aux écrans larges.';

  @override
  String get permissionReadMessageHistory => 'Voir l\'historique des messages';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Définir ce que les utilisateurs sans \"$permission\" peuvent voir';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Utilisez une fenêtre dédiée pour définir une date seuil d\'historique des messages pour les membres qui n\'ont pas la permission $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Ouvrir le réglage de la date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Activer la date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Date limite';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Les membres sans Lire l\'historique des messages peuvent voir les messages envoyés après cette date.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Date limite de l’historique des messages mise à jour';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Autoriser les majuscules et les espaces dans les noms des salons textuels. Si cette option est désactivée, seules les minuscules, les tirets et les tirets bas sont autorisés.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Masque l\'icône de la couronne à côté du propriétaire de la communauté sur toutes les interfaces.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Les icônes animées nécessitent la fonctionnalité de communauté Icône animée.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Les bannières animées nécessitent la fonctionnalité de communauté Bannière animée.';

  @override
  String get guildSettingsAfkChannel => 'Salon AFK / inactif';

  @override
  String get guildSettingsAfkChannelHint =>
      'Déplacez les membres vers ce salon lorsqu\'ils sont AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Aucun salon AFK';

  @override
  String get guildSettingsAfkTimeout => 'Délai d\'inactivité';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minute';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minutes';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minutes';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minutes';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 heure';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get guildSettingsSystemChannel => 'Salon de destination';

  @override
  String get guildSettingsSystemChannelHint =>
      'Les messages de bienvenue et système apparaîtront ici.';

  @override
  String get guildSettingsNoSystemChannel => 'Aucun salon système';

  @override
  String get guildSettingsHideJoinMessages =>
      'Masquer les messages de bienvenue';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Supprime les messages de bienvenue dans le salon de destination.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Paramètres de notification par défaut';

  @override
  String get guildSettingsNotificationsAll => 'Tous les messages';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Notifier pour tous les messages';

  @override
  String get guildSettingsNotificationsMentions => 'Mentions uniquement';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Notifier uniquement pour les mentions';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 10 Mo max. Minimum : 960 x 540 px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 10 Mo max. Minimum : 960 x 540 px (16:9). S\'affiche dans les aperçus d\'invitation dans le chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrage du contenu';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Analyser automatiquement les messages à la recherche de contenu explicite dans les salons qui ne sont pas marqués comme réservés aux adultes.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Les communautés présentes dans « Explorer » doivent analyser les messages de tous les membres. Vous ne pouvez pas modifier ce paramètre tant que votre communauté figure dans « Explorer ».';

  @override
  String get guildSettingsContentFilterOff => 'Désactivé';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Laisser la communauté s\'auto-modérer';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrer les membres sans rôle';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Suggéré pour la plupart des communautés';

  @override
  String get guildSettingsContentFilterAll => 'Filtrer tout le monde';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Protection maximale pour les espaces familiaux';

  @override
  String get guildSettingsContentWarningToggle =>
      'Afficher un avertissement de contenu';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Active une invite de consentement avant d\'entrer dans un salon.';

  @override
  String get guildSettingsContentWarningText =>
      'Texte d\'avertissement personnalisé';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ce contenu est sensible.';

  @override
  String get guildSettingsModeration2faTitle => 'Exigence de la 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Exigez l\'authentification à deux facteurs pour les modérateurs avant qu\'ils ne puissent bannir, expulser, mettre en sourdine ou supprimer des messages.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Exiger la 2FA pour les actions de modération';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Activez l\'authentification à deux facteurs sur votre compte pour modifier ce paramètre';

  @override
  String get guildSettingsEmojiSearchHint => 'Rechercher des emojis';

  @override
  String get guildSettingsEmojiUploadTitle => 'Importer un emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emplacements d\'emojis';

  @override
  String get guildSettingsEmojiDropZone =>
      'Faites glisser et déposez les fichiers d\'emoji ici';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Échec du chargement des emojis. Veuillez réessayer plus tard.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Aucun emoji ne correspond à votre recherche.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Vous avez atteint le nombre maximal d\'emojis. Supprimez des emojis existants pour libérer de l\'espace.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Les noms des emojis doivent comporter au moins 2 caractères et peuvent utiliser des lettres, des chiffres et des tirets bas. Les emojis doivent avoir une taille inférieure à $maxSize. Les images statiques sont redimensionnées à 128 x 128 pixels et compressées automatiquement. Les emojis animés et les SVG doivent déjà respecter cette limite.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Certains emojis n’ont pas pu être ajoutés';

  @override
  String get guildSettingsEmojiRenameTitle => 'Renommer l\'emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2 à 32 caractères, lettres, chiffres, tirets bas.';

  @override
  String get guildSettingsEmojiColumnName => 'Nom';

  @override
  String get guildSettingsEmojiColumnUploader => 'Ajouté par';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Supprimer l\'emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Supprimer :$name: ? Cette action est irréversible.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Purger cet emoji du stockage et du CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Le nom de l\'emoji doit contenir au moins 2 caractères';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Le nom de l\'emoji doit contenir au maximum 32 caractères';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nom d’emoji non valide';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Impossible de renommer cet emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Impossible de supprimer cet emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Autoriser d\'autres utilisateurs à cloner vos émojis';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Lorsque cette option est activée, les membres d\'autres communautés peuvent utiliser le raccourci \" Cloner \" en un clic dans l\'application pour vos emojis personnalisés. Cela ne les empêche pas d\'enregistrer l\'image et de la télécharger eux-mêmes.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Autoriser les autres à cloner vos autocollants';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Lorsque cette option est activée, les membres d\'autres communautés peuvent utiliser le raccourci \" Cloner \" en un clic dans l\'application sur vos autocollants personnalisés. Cela ne les empêche pas d\'enregistrer l\'image et de la télécharger eux-mêmes.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Seuls les membres ayant la permission « $permission » peuvent modifier ceci.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Impossible de mettre à jour le clonage des emojis';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Impossible de modifier le clonage des stickers';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Émojis non animés ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Émojis animés ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Rechercher des stickers';

  @override
  String get guildSettingsStickerSlotsTitle => 'Emplacements de stickers';

  @override
  String get guildSettingsStickerUploadTitle => 'Importer un sticker';

  @override
  String get guildSettingsStickerDropZone =>
      'Faites glisser et déposez un fichier de sticker ici (un à la fois)';

  @override
  String get guildSettingsStickerDensity => 'Densité des stickers';

  @override
  String get guildSettingsStickerDensityCozy => 'Confortable';

  @override
  String get guildSettingsStickerDensityCompact => 'Compact';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Échec du chargement des stickers';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Une erreur est survenue lors du chargement des stickers. Veuillez réessayer.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Aucun sticker ne correspond à votre recherche.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Vous avez atteint le nombre maximal de stickers. Supprimez des stickers existants pour faire de la place.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Les stickers sont enregistrés en 320 × 320 pixels et doivent peser moins de $maxSize. Les images statiques sont redimensionnées et compressées automatiquement. Les stickers animés et les SVG doivent déjà respecter cette limite.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Ajouter un sticker';

  @override
  String get guildSettingsStickerEditTitle => 'Modifier le sticker';

  @override
  String get guildSettingsStickerNameLabel => 'Nom';

  @override
  String get guildSettingsStickerNameHint => 'Mon super sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Description';

  @override
  String get guildSettingsStickerDescriptionHint => 'Décrivez le sticker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Étiquettes ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Ajouter une étiquette';

  @override
  String get guildSettingsStickerTagAdd => 'Ajouter';

  @override
  String get guildSettingsStickerNameRequired => 'Le nom est obligatoire';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Le nom doit contenir au moins 2 caractères';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Le nom doit contenir 30 caractères ou moins';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'La description doit contenir 500 caractères ou moins';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Impossible de créer ce sticker';

  @override
  String get guildSettingsStickerDeleteTitle => 'Supprimer le sticker';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Purger ce sticker du stockage et du CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Impossible de supprimer cet autocollant';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Créez des webhooks depuis les paramètres du salon. Modifiez-les ici.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Utilisateurs bannis';

  @override
  String get guildSettingsInvitesTableInviter => 'Auteur de l’invitation';

  @override
  String get guildSettingsInvitesTableChannel => 'Salon';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Utilisations';

  @override
  String get guildSettingsInvitesTableCreated => 'Créé';

  @override
  String get guildSettingsInvitesTableExpires => 'Expire le';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrer par utilisateur';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrer par action';

  @override
  String get createDm => 'Créer un MP';

  @override
  String get createGroupDm => 'Créer une conversation de groupe';

  @override
  String get createDmNewMessage => 'Nouveau message';

  @override
  String get createDmSelectFriends => 'Sélectionner des amis';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Choisissez des amis à qui envoyer un message.';

  @override
  String get createDmSearchFriends => 'Rechercher des amis';

  @override
  String get createDmNoFriendsFound => 'Aucun ami trouvé';

  @override
  String get createDmNoFriendsYet => 'Vous n\'avez pas encore d\'amis';

  @override
  String get createDmClaimToStartDms =>
      'Finalisez votre inscription pour démarrer des conversations privées.';

  @override
  String get createDmVerifyToStartDms =>
      'Vérifiez votre adresse e-mail pour démarrer des conversations privées.';

  @override
  String get createDmVerifyYourEmail => 'Vérifiez votre e-mail';

  @override
  String get createDmNewGroup => 'Nouveau groupe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Créer un nouveau groupe avec $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Confirmer le nouveau groupe';

  @override
  String get createDmCreateNewGroup => 'Créer un nouveau groupe';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Supprimer $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Vous avez déjà un groupe avec ces utilisateurs. Voulez-vous vraiment en créer un nouveau ? C\'est possible aussi !';

  @override
  String get createDmNoActivityYet => 'Aucune activité pour l\'instant';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Certains utilisateurs ne peuvent pas être ajoutés';

  @override
  String get createDmCreateWithoutThem => 'Créer sans eux';

  @override
  String get createDmUnaddableIntro =>
      'Les personnes suivantes ne peuvent pas être ajoutées à cette conversation de groupe :';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Créer la conversation de groupe avec les $count destinataire(s) restant(s) et ignorer les autres ?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Il ne reste aucun destinataire avec qui créer une conversation de groupe.';

  @override
  String get createDmUnaddableUserNotFound => 'Utilisateur introuvable';

  @override
  String get createDmUnaddableBlocked =>
      'Vous ne pouvez pas envoyer de message à cet utilisateur';

  @override
  String get createDmUnaddableNotFriends => 'Pas dans votre liste d\'amis';

  @override
  String get createDmUnaddableGroupDisabled =>
      'N’autorise pas l’ajout aux conversations de groupe';

  @override
  String get dmListMessagesTitle => 'Messages';

  @override
  String get dmListDirectMessagesTitle => 'Messages privés';

  @override
  String get dmListFriendsButton => 'Amis';

  @override
  String get keybindsSearchShortcuts => 'Rechercher des raccourcis';

  @override
  String get keybindSectionDefaults => 'Défauts';

  @override
  String get keybindSectionMessages => 'Messages';

  @override
  String get keybindSectionNavigation => 'Navigation';

  @override
  String get keybindSectionDragAndDrop => 'Glisser-déposer';

  @override
  String get keybindSectionChat => 'Discussion';

  @override
  String get keybindSectionVoiceAndVideo => 'Audio et vidéo';

  @override
  String get keybindSectionMisc => 'Divers';

  @override
  String get keybindActionShowShortcutsList =>
      'Afficher la liste des raccourcis clavier';

  @override
  String get keybindActionCopyText => 'Copier le texte';

  @override
  String get keybindActionMarkUnread => 'Marquer comme non lu';

  @override
  String get keybindActionFocusTextarea =>
      'Mettre le focus sur la zone de texte';

  @override
  String get keybindActionSwitchCommunities => 'Changer de communauté';

  @override
  String get keybindActionSwitchChannels => 'Changer de salon';

  @override
  String get keybindActionHistoryBack =>
      'Revenir dans l’historique des salons consultés';

  @override
  String get keybindActionHistoryForward =>
      'Avancer dans l’historique des salons consultés';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Passer d\'un salon non lu à l\'autre';

  @override
  String get keybindActionJumpMentionChannels =>
      'Passer d\'un salon non lu à l\'autre avec des mentions';

  @override
  String get keybindActionJumpCurrentCall => 'Afficher l’appel en cours';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Basculer entre la dernière communauté et les MP';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Passer à la communauté ou aux messages privés précédents';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Passer à la communauté ou aux messages privés suivants';

  @override
  String get keybindActionGoToDms => 'Aller aux messages privés';

  @override
  String get keybindActionGoToFirstCommunity =>
      'Aller à la première communauté';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Aller à la deuxième communauté';

  @override
  String get keybindActionGoToThirdCommunity =>
      'Aller à la troisième communauté';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Aller à la quatrième communauté';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Aller à la cinquième communauté';

  @override
  String get keybindActionGoToSixthCommunity => 'Aller à la sixième communauté';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Aller à la septième communauté';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Aller à la huitième communauté';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Ouvrir/fermer le Sélecteur rapide';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Créer ou rejoindre une communauté';

  @override
  String get keybindActionStartDragAndDrop => 'Démarrer le glisser-déposer';

  @override
  String get keybindActionMove => 'Déplacer';

  @override
  String get keybindActionDropItem => 'Déposer l\'objet';

  @override
  String get keybindActionCancel => 'Annuler';

  @override
  String get keybindActionMarkCommunityRead =>
      'Marquer la communauté comme lue';

  @override
  String get keybindActionMarkChannelRead => 'Marquer le salon comme lu';

  @override
  String get keybindActionStartGroupDm => 'Démarrer une conversation de groupe';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Afficher/masquer les messages épinglés';

  @override
  String get keybindActionToggleInbox =>
      'Afficher/masquer la boîte de réception';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Marquer le premier salon de la boîte de réception comme lu';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Marquer tous les salons de la boîte de réception comme lus';

  @override
  String get keybindActionToggleMemberList =>
      'Afficher/masquer la liste des membres ou le chat vocal';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Ouvrir/fermer le sélecteur d\'emojis';

  @override
  String get keybindActionToggleGifPicker =>
      'Ouvrir/fermer le sélecteur de GIF';

  @override
  String get keybindActionToggleStickerPicker =>
      'Ouvrir/fermer le sélecteur de stickers';

  @override
  String get keybindActionScrollChatUp => 'Faire défiler le chat vers le haut';

  @override
  String get keybindActionScrollChatDown =>
      'Faire défiler la discussion vers le bas';

  @override
  String get keybindActionJumpOldestUnread =>
      'Aller au plus ancien message non lu';

  @override
  String get keybindActionFocusComposer =>
      'Placer le focus dans la zone de texte';

  @override
  String get keybindActionUploadFile => 'Importer un fichier';

  @override
  String get keybindActionCopyChannelLink => 'Copier le lien du salon';

  @override
  String get keybindActionSendVoiceMessage => 'Envoyer un message vocal';

  @override
  String get keybindActionAnswerCall => 'Répondre à l\'appel entrant';

  @override
  String get keybindActionDeclineCall => 'Refuser l\'appel entrant';

  @override
  String get keybindActionStartDmCall =>
      'Démarrer un appel dans une conversation privée ou de groupe';

  @override
  String get keybindActionToggleSoundboard => 'Ouvrir/fermer la boîte à sons';

  @override
  String get keybindActionToggleCompactCallView =>
      'Agrandir ou réduire l’affichage compact des appels';

  @override
  String get keybindActionPushToTalkPriority =>
      'Appuyer pour parler (priorité)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Priorité à l\'activité vocale';

  @override
  String get keybindActionOpenHelp => 'Ouvrir l\'aide';

  @override
  String get keybindActionSearchMessages => 'Rechercher des messages';

  @override
  String get keybindActionOpenContextMenu => 'Ouvrir le menu contextuel';

  @override
  String get keybindActionOpenSettings => 'Ouvrir vos réglages';

  @override
  String get keybindActionOpenThemeStudio =>
      'Ouvrir la fenêtre contextuelle du studio de thèmes';

  @override
  String get keybindActionZoomIn => 'Zoom avant';

  @override
  String get keybindActionZoomOut => 'Zoom arrière';

  @override
  String get keybindActionZoomReset => 'Réinitialiser le zoom';

  @override
  String get clipboardPasteFailed =>
      'Impossible de coller. Le presse-papiers était vide ou bloqué pour cette application.';

  @override
  String get homeQuickActionDms => 'MP';

  @override
  String get assistantNeedsLogin => 'Ouvrez Fluxer et connectez-vous d’abord.';

  @override
  String get assistantNotInVoice => 'Vous n\'êtes pas en appel.';

  @override
  String get assistantNotFound => 'Fluxer n’a pas trouvé cela.';

  @override
  String get assistantDmsDisabled =>
      'Les messages privés sont désactivés sur cette instance.';

  @override
  String get assistantFailed => 'Fluxer n’a pas pu terminer cette action.';

  @override
  String get assistantOkMuted => 'Micro coupé.';

  @override
  String get assistantOkUnmuted => 'Micro réactivé.';

  @override
  String get assistantOkLeftVoice => 'Vous avez quitté le salon vocal.';

  @override
  String get assistantOkJoinedVoice => 'Connexion au salon vocal.';

  @override
  String get assistantOkStartedCall => 'Démarrage de l\'appel.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Statut défini sur $status.';
  }

  @override
  String get assistantOkOpened => 'Ouverture de Fluxer.';

  @override
  String get assistantOkMessageSent => 'Message envoyé.';

  @override
  String get assistantOkCustomStatusSet => 'Statut personnalisé mis à jour.';

  @override
  String get assistantOkCustomStatusCleared => 'Statut personnalisé effacé.';

  @override
  String get guildNavbarAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publiez des mises à jour que d’autres communautés peuvent suivre dans leurs propres salons';

  @override
  String get channelDetailsAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get channelSettingsAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Permet à d’autres communautés de suivre ce salon et de recevoir des copies de ce que vous publiez.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Ne plus être un salon d\'annonces ?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count salons suivent ce salon. Le convertir en salon textuel supprime ces suivis.',
      one:
          '$count salon suit ce salon. Le convertir en salon textuel supprime ce suivi.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Convertir ce salon en salon textuel supprime le suivi de tous les salons qui le suivent.';

  @override
  String get channelSettingsConvertChannel => 'Convertir';

  @override
  String get channelSettingsConvertFailed => 'Impossible de convertir ce salon';

  @override
  String get channelSettingsChannelHasFollowers =>
      'D\'autres salons suivent encore ce salon. Supprimez ces suivis avant de le convertir.';

  @override
  String get channelMenuFollow => 'Suivre le salon';

  @override
  String get channelFollowTitle => 'Suivre ce salon';

  @override
  String get channelFollowBody =>
      'Choisissez où ses messages publiés doivent aller. Vous pouvez ne plus suivre à tout moment dans Paramètres de la communauté → Webhooks.';

  @override
  String get channelFollowCommunity => 'Communauté';

  @override
  String get channelFollowChannel => 'Salon';

  @override
  String get channelFollowAgeWarning =>
      'Ce salon est soumis à une restriction d’âge. Les mises à jour ne peuvent être envoyées qu’aux salons soumis à une restriction d’âge.';

  @override
  String get channelFollowContentWarning =>
      'Ce salon a un avertissement de contenu. Les mises à jour ne peuvent être envoyées qu’aux salons avec un avertissement de contenu ou une restriction d’âge.';

  @override
  String get channelFollowHiddenHint =>
      'Les communautés et les salons où vous ne pouvez pas gérer les webhooks sont masqués.';

  @override
  String get channelFollowEmpty =>
      'Vous ne pouvez gérer les webhooks dans aucune communauté. Demandez à un administrateur de suivre ce salon.';

  @override
  String get channelFollowSubmit => 'Suivre';

  @override
  String get channelFollowFailed => 'Impossible de suivre ce salon.';

  @override
  String get channelFollowSuccessTitle => 'Les mises à jour arrivent !';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Les messages publiés dans $sourceName apparaîtront dans #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'OK !';

  @override
  String get channelFollowBarrier =>
      'Suivez ce salon pour recevoir ces annonces dans le salon de votre choix.';

  @override
  String get channelHeaderFollow => 'Suivre le salon';

  @override
  String get chatMessagePublish => 'Publier';

  @override
  String get chatMessagePublished => 'Publié';

  @override
  String get chatMessagePublishConfirmTitle => 'Publier le message ?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ceci envoie une copie à chaque salon qui suit celui-ci.';

  @override
  String get chatMessagePublishedToast => 'Message publié';

  @override
  String get chatMessageAlreadyPublished => 'Ce message est déjà publié.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Impossible de publier ce message';

  @override
  String get chatMessagePublishFailedBody =>
      'Un problème est survenu. Veuillez réessayer dans un instant.';

  @override
  String get chatMessagePublishLimitTitle => 'Du calme';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Vous pourrez publier à nouveau dans $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Vous publiez trop rapidement. Réessayez dans un instant.';

  @override
  String get chatMessageDeletePublished =>
      'Cela supprime également les copies qui ont été envoyées aux salons qui suivent celui-ci.';

  @override
  String get chatMessageEditPublishedTitle => 'Modifier le message publié ?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ceci met à jour les copies qui ont été envoyées aux salons qui suivent celui-ci.';

  @override
  String get chatMessageEditPublishedSave => 'Enregistrer';

  @override
  String get chatMessageEditLimitTitle => 'Du calme';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Vous pourrez modifier ce message publié à nouveau dans $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Vous modifiez ce message publié trop rapidement. Réessayez dans un instant.';

  @override
  String get chatMessageOriginalDeleted => '[Message d’origine supprimé]';

  @override
  String get userTagCommunity => 'Communauté';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username a abonné ce salon à $source. Les messages publiés là-bas apparaîtront ici.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username a abonné ce salon à $source.';
  }

  @override
  String get publishNudgeNotSent => 'Pas encore envoyé aux abonnés.';

  @override
  String get publishNudgeHideForever => 'Ne plus afficher';

  @override
  String get publishNudgeDismiss => 'Ignorer';

  @override
  String get channelSettingsFollowedChannels => 'Salons suivis';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Salons d’annonces que ce salon suit. Arrêtez de les suivre pour ne plus recevoir de copies.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Salons d’annonces suivis par les salons de cette communauté.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'De $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Les mises à jour sont en pause car le salon source n’est plus disponible.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Ne plus suivre $name ?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ce salon ne recevra plus de copies de ce salon d\'annonces.';

  @override
  String get channelSettingsUnfollow => 'Ne plus suivre';

  @override
  String get crosspostCommunityTitle => 'Communauté';

  @override
  String get crosspostGoToCommunity => 'Aller à la communauté';

  @override
  String get crosspostJoinCommunity => 'Rejoindre la communauté';

  @override
  String get crosspostSourceFailed =>
      'Impossible de charger cette communauté. Réessayez dans un instant.';

  @override
  String crosspostMembers(int count) {
    return '$count membres';
  }

  @override
  String crosspostOnline(int count) {
    return '$count en ligne';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Type de salon non pris en charge';

  @override
  String get channelUnsupportedBody =>
      'Cette version de l\'application ne prend pas en charge ce type de salon.';

  @override
  String get channelDetailsUnsupportedChannel => 'Salon non pris en charge';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Publications organisées par sujet et par tags';

  @override
  String get forumChannelTypeMedia => 'Médias';

  @override
  String get forumChannelTypeMediaDescription =>
      'Publications axées sur les images et les vidéos';

  @override
  String get forumNewPost => 'Nouvelle publication';

  @override
  String get forumNewMediaPost => 'Nouvelle publication média';

  @override
  String get forumSearchPosts => 'Rechercher des publications';

  @override
  String get forumViewOptions => 'Tri et affichage';

  @override
  String get forumSearchIndexing =>
      'La recherche est encore en préparation pour cette communauté. Les publications apparaîtront ici dès qu\'elle sera prête.';

  @override
  String get forumNoPosts => 'Il n’y a encore aucune publication';

  @override
  String get forumNoPostsHint =>
      'Soyez le premier à lancer une conversation ici.';

  @override
  String get forumNoSearchResults =>
      'Aucune publication ne correspond à votre recherche';

  @override
  String get forumNoSearchResultsHint =>
      'Essayez d\'autres mots ou effacez le filtre de tag.';

  @override
  String get forumCreateFirstPost => 'Créer la première publication';

  @override
  String get forumOlderPosts => 'Publications plus anciennes';

  @override
  String get forumPostsLoadFailed => 'Impossible de charger les publications.';

  @override
  String get forumRetry => 'Réessayer';

  @override
  String get forumPostPinned => 'Épinglée';

  @override
  String get forumPostLocked => 'Verrouillée';

  @override
  String get forumPostArchived => 'Archivée';

  @override
  String get forumPostNewBadge => 'Nouveau';

  @override
  String get forumPostStarterDeleted => 'Le message d\'origine a été supprimé.';

  @override
  String get forumPostBlockedAuthor =>
      'Publication d\'une personne que vous avez bloquée';

  @override
  String get threadBlockedAuthor => 'Fil d\'une personne que vous avez bloquée';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author : $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux messages',
      one: '$count nouveau message',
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
  String get forumPostReact => 'Ajouter la réaction par défaut';

  @override
  String get forumOpenPost => 'Ouvrir la publication';

  @override
  String get forumEditTags => 'Modifier les tags';

  @override
  String get forumSaveTags => 'Enregistrer les tags';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Choisissez jusqu\'à $count tags.',
      one: 'Choisissez jusqu\'à 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Épingler la publication';

  @override
  String get forumUnpinPost => 'Désépingler la publication';

  @override
  String get forumMarkPostRead => 'Marquer comme lu';

  @override
  String get forumReportPost => 'Signaler la publication';

  @override
  String get forumCopyPostLink => 'Copier le lien';

  @override
  String get forumPostGuidelines => 'Consignes de publication';

  @override
  String get forumGuidelinesPlaceholder =>
      'Expliquez ce qu\'il faut publier ici et comment le faire.';

  @override
  String get forumPostTitle => 'Titre';

  @override
  String get forumPostMessage => 'Message';

  @override
  String get forumPostMessagePlaceholder =>
      'Écrivez le premier message de votre publication';

  @override
  String get forumPostMediaPlaceholder => 'Ajouter une légende';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (obligatoires)';

  @override
  String get forumPostAddMedia => 'Ajouter un média';

  @override
  String get forumPostAddFile => 'Ajouter un fichier';

  @override
  String get forumPostRemoveAttachment => 'Supprimer la pièce jointe';

  @override
  String get forumPostSubmit => 'Publier';

  @override
  String get forumPostTitleRequired => 'Donnez un titre à votre publication.';

  @override
  String get forumPostMediaRequired =>
      'Ajoutez au moins une image ou une vidéo pour publier ici.';

  @override
  String get forumPostContentRequired =>
      'Écrivez un message ou ajoutez un fichier.';

  @override
  String get forumSortLatestActivity => 'Activité récente';

  @override
  String get forumSortCreationTime => 'Date de publication';

  @override
  String get forumLayoutList => 'Vue en liste';

  @override
  String get forumLayoutGallery => 'Vue en galerie';

  @override
  String get forumNewPostsUnread =>
      'Afficher les nouvelles publications comme non lues';

  @override
  String get forumNewPostsUnreadDescription =>
      'Marquer ce salon comme non lu quand quelqu\'un crée une publication.';

  @override
  String get forumPostSlowmode => 'Mode lent des publications';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Délai d\'attente entre deux publications. « $bypassSlowmodePermissionLabel » permet de l\'ignorer.';
  }

  @override
  String get forumMessageSlowmode =>
      'Mode lent des messages dans les publications';

  @override
  String get forumMessageSlowmodeDescription =>
      'Mode lent appliqué aux messages des nouvelles publications.';

  @override
  String get forumDefaultAutoArchive => 'Masquer après inactivité';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Les nouvelles publications sont archivées après cette durée sans activité.';

  @override
  String get forumDefaultReaction => 'Réaction par défaut';

  @override
  String get forumSetDefaultReaction => 'Choisir un emoji';

  @override
  String get forumChangeDefaultReaction => 'Modifier';

  @override
  String get forumRemoveDefaultReaction => 'Supprimer';

  @override
  String get forumDefaultSortOrder => 'Ordre de tri par défaut';

  @override
  String get forumDefaultLayout => 'Disposition par défaut';

  @override
  String get forumTagMatchSetting => 'Filtre de tags';

  @override
  String get forumTagMatchSome => 'N’importe lequel des tags sélectionnés';

  @override
  String get forumTagMatchAll => 'Tous les tags sélectionnés';

  @override
  String get forumRequireTag => 'Exiger des tags';

  @override
  String get forumRequireTagDescription =>
      'Les personnes doivent choisir au moins un tag lorsqu\'elles créent une publication.';

  @override
  String get forumHideMediaDownloads =>
      'Masquer les options de téléchargement des médias';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Masquer les options de téléchargement, d\'ouverture dans le navigateur et de copie du lien pour les images et vidéos des publications.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Les tags aident à trouver et à filtrer les publications. Seuls les modérateurs peuvent appliquer les tags modérés.';

  @override
  String get forumCreateTag => 'Créer un tag';

  @override
  String get forumEditTag => 'Modifier le tag';

  @override
  String get forumSaveTag => 'Enregistrer le tag';

  @override
  String get forumDeleteTag => 'Supprimer le tag';

  @override
  String get forumTagName => 'Nom du tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Retirer l\'emoji';

  @override
  String get forumTagModerated => 'Réservé aux modérateurs';

  @override
  String get forumTagModeratedDescription =>
      'Seuls les membres pouvant gérer les fils peuvent appliquer ou retirer ce tag.';

  @override
  String get forumTagModeratedBadge => 'Modéré';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Vous pourrez publier à nouveau dans $seconds secondes.',
      one: 'Vous pourrez publier à nouveau dans 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Démarrer en mode P2P ?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'L\'audio et la vidéo passent directement entre les participants, avec une latence plus faible. Les autres participants peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Les personnes qui ne peuvent pas se connecter directement ne peuvent pas participer tant que quelqu\'un n\'est pas passé à un appel standard.';
  }

  @override
  String get voiceP2pStartConfirm => 'Démarrer en mode P2P';

  @override
  String get voiceP2pStartStandard => 'Démarrer un appel standard';

  @override
  String get voiceP2pJoinTitle => 'Rejoindre un appel P2P ?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Cet appel connecte les participants directement. Les autres participants peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Si vous ne pouvez pas vous connecter directement, vous ne pourrez pas participer tant que quelqu\'un ne sera pas passé à un appel standard.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ce salon n\'autorise que les appels P2P. Les participants se connectent directement et peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Si vous ne pouvez pas vous connecter directement, vous ne pourrez pas participer.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Rejoindre';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Ne plus demander et toujours accepter';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Toujours accepter de rejoindre les appels P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Rejoindre les appels P2P sans confirmation. Les autres participants peuvent voir votre adresse IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Connexion directe. Les médias sont chiffrés entre les participants.';

  @override
  String get voiceP2pSwitchToStandard => 'Passer à un appel standard';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Tous les participants passent à un appel standard via le serveur.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Impossible d\'établir une connexion directe. Quittez l\'appel ou faites passer tout le monde à un appel standard.';

  @override
  String get voiceP2pUnavailableError =>
      'Les appels P2P sont indisponibles pour le moment.';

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
      'Cet appel est en P2P et nécessite votre accord pour le rejoindre.';

  @override
  String get voiceChannelFullError => 'Cet appel est complet.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Le partage d\'écran depuis cet appareil n\'est pas disponible dans les appels P2P.';

  @override
  String get channelMenuJoinP2p => 'Démarrer un appel P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Appels P2P uniquement';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Les participants se connectent directement et peuvent voir les adresses IP des autres. Tout le monde doit donner son accord avant de rejoindre. Jusqu\'à $maxParticipants personnes peuvent participer.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Impossible de se connecter directement à $name';
  }

  @override
  String get favoritesRenameCategory => 'Renommer la catégorie';

  @override
  String get friendAcceptFailedTitle =>
      'Impossible d’accepter la demande d’ami';

  @override
  String get friendAcceptUnavailable =>
      'Cette demande d’ami n’est plus disponible. Actualisez et réessayez.';

  @override
  String get friendAcceptClaimToAccept =>
      'Finalisez votre inscription pour accepter les demandes d’ami.';

  @override
  String get friendAcceptFailedMessage =>
      'Impossible d\'accepter la demande d\'ami. Veuillez réessayer.';

  @override
  String get friendCancelFailedTitle => 'Impossible d’annuler la demande d’ami';

  @override
  String get friendIgnoreFailedTitle => 'Impossible d’ignorer la demande d’ami';

  @override
  String get friendIgnoreFailedMessage =>
      'Impossible d\'ignorer la demande d\'ami. Veuillez réessayer.';

  @override
  String get friendRemoveFailedTitle => 'Impossible de supprimer l\'ami';

  @override
  String get friendRemoveFailedMessage =>
      'Impossible de supprimer cet ami. Veuillez réessayer.';

  @override
  String get userBlockFailedTitle => 'Impossible de bloquer l\'utilisateur';

  @override
  String get userBlockSystemAccount => 'Ce compte ne peut pas être bloqué.';

  @override
  String get userBlockFailedMessage =>
      'Impossible de bloquer cet utilisateur. Veuillez réessayer.';

  @override
  String get userUnblockFailedTitle => 'Impossible de débloquer l’utilisateur';

  @override
  String get userUnblockFailedMessage =>
      'Impossible de débloquer cet utilisateur. Veuillez réessayer.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Annuler votre demande d\'ami à $userName ?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Une erreur est survenue';

  @override
  String get errorUnexpectedTryAgain =>
      'Une erreur inattendue est survenue. Veuillez réessayer.';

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
  String get errorMessagingPausedTitle => 'L\'envoi de messages est en pause';

  @override
  String get errorMessagingPausedMessage =>
      'L\'envoi de messages a été mis en pause sur votre compte. Consultez vos e-mails pour savoir comment y remédier en une étape rapide.';

  @override
  String get errorFeatureDisabledTitle =>
      'Fonctionnalité temporairement désactivée';

  @override
  String get errorFeatureDisabledMessage =>
      'Cette fonctionnalité est en pause. Réessayez plus tard.';

  @override
  String get dmErrorStartConversationTitle =>
      'Impossible de démarrer cette conversation';

  @override
  String get dmErrorCannotMessageMessage =>
      'Cette personne n’accepte peut-être pas vos messages, ou vous ne faites plus partie de la même communauté.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Cet utilisateur n’existe plus. Actualisez et réessayez.';

  @override
  String get dmErrorClaimMessage =>
      'Vous devez finaliser votre inscription avant de pouvoir démarrer une conversation privée.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir démarrer une conversation privée.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Ce groupe contient trop de personnes';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Vous avez ajouté trop de personnes pour une conversation de groupe. Retirez-en quelques-unes et réessayez.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Vous avez atteint la limite de MP de groupe';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Vous ou l\'un des destinataires avez déjà atteint le nombre maximal de MP de groupe ouverts. Quittez-en un et réessayez.';

  @override
  String get groupDmAddFailedTitle => 'Impossible d’ajouter au groupe';

  @override
  String get groupDmInviteFailedTitle =>
      'Impossible de créer le lien d’invitation';

  @override
  String get dmCloseFailedTitle =>
      'Impossible de fermer la conversation privée';

  @override
  String get groupDmLeaveFailedTitle => 'Impossible de quitter le groupe';

  @override
  String get inviteJoinFailedTitle => 'Impossible de rejoindre la communauté';

  @override
  String get inviteErrorPausedMessage =>
      'Les administrateurs ont suspendu les invitations. Vous ne pouvez pas rejoindre la communauté pour le moment.';

  @override
  String get inviteErrorAtCapacityTitle => 'Communauté pleine';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Cette communauté a atteint sa limite maximale de membres et n\'accepte plus de nouvelles adhésions pour le moment.';

  @override
  String get inviteErrorPresenceTitle => 'Connexion à la passerelle requise';

  @override
  String get inviteErrorPresenceMessage =>
      'Les invitations temporaires nécessitent une connexion active. Vérifiez la vôtre et réessayez.';

  @override
  String get inviteErrorBannedTitle => 'Vous êtes banni(e)';

  @override
  String get inviteErrorBannedMessage =>
      'Vous avez été banni de cette communauté et ne pouvez pas la rejoindre.';

  @override
  String get inviteErrorIpBannedTitle => 'Votre adresse IP est bannie';

  @override
  String get inviteErrorIpBannedMessage =>
      'Votre adresse IP est bannie de cette communauté et vous ne pouvez pas la rejoindre.';

  @override
  String get inviteErrorClaimTitle => 'Vérification du compte requise';

  @override
  String get inviteErrorClaimMessage =>
      'Ajoutez d\'abord un e-mail et un mot de passe à votre compte.';

  @override
  String get leaveCommunityFailedTitle => 'Impossible de quitter la communauté';

  @override
  String get leaveCommunityFailedMessage =>
      'Impossible de quitter pour le moment. Veuillez réessayer dans un instant.';

  @override
  String get chatSendFailedTitle => 'Votre message n\'a pas été envoyé';

  @override
  String get chatSendFailedMessage => 'Essayez de renvoyer votre message.';

  @override
  String get chatSendTooQuickTitle =>
      'Vous envoyez des messages trop rapidement';

  @override
  String get chatRateLimitedMessage =>
      'Du calme, attendez un instant avant de réessayer.';

  @override
  String get chatMatureContentTitle => 'Contenu pour adultes non autorisé';

  @override
  String get chatMatureContentGuildMessage =>
      'Ce salon n’est pas réservé aux adultes. Les contenus pour adultes peuvent uniquement être envoyés dans des salons réservés aux adultes. Demandez à un modérateur de modifier ce salon si cela convient.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Vous ou la personne à qui vous écrivez avez choisi de bloquer les médias sensibles dans les messages privés. Chacun de vous peut modifier ce réglage dans $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ce groupe n\'est pas réservé aux adultes. Le propriétaire du groupe peut activer « Contenu pour adultes » dans les paramètres du groupe si tous les membres ont 18 ans ou plus.';

  @override
  String get chatFileTooLargeTitle => 'Fichier trop volumineux';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Un ou plusieurs fichiers que vous essayez d\'envoyer dépassent la limite de taille maximale de $maxSize par fichier.';
  }

  @override
  String get chatHeavyTitle => 'Ouh là, c\'est lourd';

  @override
  String get chatReactionsHeavyMessage =>
      'Ce message est bien chargé. Retirez certaines réactions avant d\'en ajouter d\'autres.';

  @override
  String get chatReactionTimedOut =>
      'Vous ne pouvez pas ajouter de nouvelles réactions pendant votre restriction temporaire.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$count fichier',
    );
    return 'Vous ne pouvez envoyer que $_temp0 à la fois. Réessayez avec moins de fichiers.';
  }

  @override
  String get chatEditTooQuickTitle =>
      'Vous modifiez les messages trop rapidement';

  @override
  String get chatEditFailedMessage => 'Réessayez de modifier votre message.';

  @override
  String get chatDeleteTooQuickTitle =>
      'Vous supprimez les messages trop rapidement';

  @override
  String get chatDeleteTooQuickMessage =>
      'Attendez un instant avant de supprimer d\'autres messages.';

  @override
  String get chatDeleteFailedTitle => 'Impossible de supprimer ce message';

  @override
  String get chatDeleteFailedMessage => 'Réessayez de supprimer ce message.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Impossible de supprimer la pièce jointe';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Réessayez de supprimer cette pièce jointe.';

  @override
  String get chatAltTextFailedTitle =>
      'Impossible de modifier le texte alternatif';

  @override
  String get chatAltTextUnknownMessage => 'Ce message n’existe plus.';

  @override
  String get chatAltTextNoPermission =>
      'Vous ne pouvez pas modifier ce message.';

  @override
  String get chatAltTextUnavailable =>
      'La modification est temporairement indisponible. Veuillez réessayer plus tard.';

  @override
  String get chatAltTextFailedMessage =>
      'Impossible de mettre à jour le texte alternatif. Veuillez réessayer.';

  @override
  String get chatPinFailedTitle => 'Échec de l\'épinglage du message';

  @override
  String get chatUnpinFailedTitle => 'Impossible de désépingler le message';

  @override
  String get chatPinFailedMessage =>
      'Un problème est survenu. Veuillez réessayer plus tard.';

  @override
  String get chatPinBlockedMessage =>
      'Vous ne pouvez pas interagir avec cet utilisateur pour le moment.';

  @override
  String get bookmarkLimitTitle => 'Limite de messages enregistrés atteinte';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages enregistrés',
      one: '$count message enregistré',
    );
    return 'Vous avez atteint $_temp0. Retirez-en un pour en ajouter un autre.';
  }

  @override
  String get errorContentBlockedTitle => 'Contenu bloqué';

  @override
  String get errorContentBlockedMessage =>
      'Votre action n\'a pas pu être effectuée, car elle a été signalée par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter l\'assistance.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Votre action n\'a pas pu être effectuée, car elle a été signalée par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter les administrateurs de cette instance.';

  @override
  String get channelDeletedToast => 'Salon supprimé';

  @override
  String get categoryDeletedToast => 'Catégorie supprimée';

  @override
  String get channelDeleteNoPermissionTitle =>
      'Vous ne pouvez pas supprimer ceci';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Vous n\'avez pas l\'autorisation de supprimer ce salon.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Vous n’avez pas l’autorisation de supprimer cette catégorie.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Déjà supprimé';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ce salon n’existe plus. Il a peut-être déjà été supprimé.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Cette catégorie n’existe plus. Elle a peut-être déjà été supprimée.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Impossible de supprimer ce salon';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Impossible de supprimer cette catégorie';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Impossible de mettre à jour les permissions du salon';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Impossible d\'enregistrer les paramètres du salon';

  @override
  String get emojiSlotsFullTitle => 'Aucun emplacement d\'emoji disponible';

  @override
  String get stickerSlotsFullTitle => 'Aucun emplacement de sticker disponible';

  @override
  String get emojiSomeFailedMessage =>
      'Vérifiez ces fichiers et réessayez avec des images plus petites ou plus simples.';

  @override
  String get emojiNameInvalidCharacters =>
      'Les noms d\'emoji ne peuvent contenir que des lettres, des chiffres et des tirets bas.';

  @override
  String get emojiErrorGoneTitle => 'Cet emoji n’existe plus';

  @override
  String get emojiRenameGoneMessage =>
      'Il a peut-être été supprimé. Le nom a été restauré à sa version précédente.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Vous ne pouvez pas renommer cet emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Vous n\'avez pas l\'autorisation de renommer cet emoji. Le nom a été rétabli tel qu\'il était auparavant.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Veuillez patienter un instant et réessayer de renommer.';

  @override
  String get emojiRenameFailedMessage =>
      'Le nom a été restauré à sa valeur précédente. Veuillez réessayer dans un instant.';

  @override
  String get emojiDeleteGoneMessage => 'Il semble qu’il ait déjà été supprimé.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Vous ne pouvez pas supprimer cet emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Vous n\'avez pas l\'autorisation de supprimer cet emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Veuillez patienter un instant et réessayer de supprimer.';

  @override
  String get stickerTooLargeTitle => 'Le sticker est trop volumineux';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Le service d’envoi a refusé ce sticker, car sa taille dépasse $maxSize. Essayez un fichier plus petit, une image plus simple ou une animation plus courte.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Une erreur est survenue lors de la préparation de ce sticker. Essayez un autre fichier ou réessayez dans un instant.';

  @override
  String get stickerUpdateFailedTitle =>
      'Impossible de mettre à jour ce sticker';

  @override
  String get moderationTimeoutFailed =>
      'Impossible d’appliquer une restriction temporaire au membre. Veuillez réessayer.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Impossible de lever la restriction temporaire. Veuillez réessayer.';

  @override
  String get moderationKickFailed =>
      'Échec de l\'expulsion du membre. Veuillez réessayer.';

  @override
  String get moderationBanFailed =>
      'Échec du bannissement du membre. Veuillez réessayer.';

  @override
  String get transferOwnershipFailedTitle => 'Échec du transfert de propriété';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Impossible de transférer la propriété à $username pour le moment.';
  }

  @override
  String get revokeBanFailedTitle => 'Impossible de révoquer le bannissement';

  @override
  String get voiceModerationNoPermissionTitle => 'Vous ne pouvez pas faire ça';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Vous n’avez pas l’autorisation d’effectuer cette action sur ce membre.';

  @override
  String get voiceModerationLeftTitle => 'Cette personne a quitté l’appel';

  @override
  String get voiceModerationLeftMessage =>
      'Ce membre n’est plus connecté à la discussion vocale.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Membre introuvable';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Ce membre ne fait plus partie de la communauté. Actualisez et réessayez.';

  @override
  String get voiceJoinTimedOut =>
      'Vous ne pouvez pas rejoindre ce salon pendant votre restriction temporaire.';

  @override
  String get voiceJoinClaimAccount =>
      'Finalisez votre inscription pour rejoindre ce salon vocal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Finalisez votre inscription pour démarrer ou rejoindre des appels individuels.';

  @override
  String get voiceJoinUserLimit =>
      'Ce salon vocal a atteint sa limite d\'utilisateurs. Réessayez plus tard ou rejoignez un autre salon.';

  @override
  String get voiceJoinConnectionLimit =>
      'Vous avez atteint la limite de connexions de ce salon vocal.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ce salon vocal n\'est plus disponible.';

  @override
  String get avatarUploadFailedTitle => 'Impossible d’envoyer l’avatar';

  @override
  String get bannerUploadFailedTitle => 'Impossible d’envoyer la bannière';

  @override
  String get animatedImageUseStatic => 'Importez plutôt une image statique.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Impossible de supprimer la clé d’accès';

  @override
  String get premiumPaymentsUnavailableTitle => 'Paiements indisponibles';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Les paiements sont temporairement indisponibles. Veuillez réessayer dans un instant.';

  @override
  String get premiumNoSubscriptionTitle => 'Aucun abonnement actif';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nous n’avons pas trouvé d’abonnement actif pour ce compte. Actualisez et réessayez.';

  @override
  String get premiumAlreadyCancelingTitle => 'Résiliation déjà programmée';

  @override
  String get premiumAlreadyCancelingMessage =>
      'La résiliation de votre abonnement est déjà programmée pour la fin de votre période de facturation.';

  @override
  String get premiumNotCancelingTitle =>
      'Aucune résiliation n’est programmée pour cet abonnement';

  @override
  String get premiumNotCancelingMessage =>
      'Aucune résiliation n’est programmée pour votre abonnement. Il n’y a donc rien à réactiver.';

  @override
  String get premiumCancelFailedTitle =>
      'Impossible de résilier votre abonnement';

  @override
  String get premiumCancelFailedMessage =>
      'Une erreur est survenue lors de la résiliation de votre abonnement. Veuillez réessayer dans un instant.';

  @override
  String get premiumReactivateFailedTitle =>
      'Impossible de réactiver votre abonnement';

  @override
  String get premiumReactivateFailedMessage =>
      'Un problème est survenu lors de la réactivation de votre abonnement. Veuillez réessayer dans un instant.';

  @override
  String get premiumRefundConfirmTitle => 'Rembourser votre dernier achat ?';

  @override
  String get premiumRefundConfirmBody =>
      'Cela rembourse votre dernière facture et résilie tout abonnement associé. Vous ne pourrez plus utiliser le remboursement en libre-service pendant 30 jours.';

  @override
  String get premiumRefundConfirm => 'Rembourser l\'achat';

  @override
  String get premiumRefundIssuedToast =>
      'Remboursement effectué. Cela peut prendre quelques jours ouvrables avant d\'apparaître.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Hors de la période de remboursement';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Votre achat le plus récent n’est plus dans la période de remboursement. Contactez l’assistance pour les problèmes de facturation.';

  @override
  String get premiumRefundCooldownTitle =>
      'Vous avez récemment obtenu un remboursement';

  @override
  String get premiumRefundCooldownMessage =>
      'Vous avez récemment utilisé le remboursement en libre-service. Vous pourrez le réutiliser à la fin du délai d’attente.';

  @override
  String get premiumRefundNothingTitle => 'Aucun remboursement possible';

  @override
  String get premiumRefundNothingMessage =>
      'Nous n’avons pas trouvé d’achat récent à rembourser sur ce compte.';

  @override
  String get premiumRefundFailedTitle => 'Impossible de rembourser cet achat';

  @override
  String get premiumRefundFailedMessage =>
      'Un problème est survenu lors de l’émission de votre remboursement. Contactez l’assistance si cela se reproduit.';

  @override
  String get premiumVerifyEmailTitle =>
      'Vérifiez d\'abord votre adresse e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Vous devez vérifier votre adresse e-mail avant de pouvoir acheter $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Paiement indisponible';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Le paiement est bloqué pour ce compte. Contactez $supportEmail si vous avez besoin d\'aide.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Le paiement est bloqué pour ce compte.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Impossible de se connecter à $domain. Vérifiez votre connexion Internet et réessayez.';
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
