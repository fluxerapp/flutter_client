// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class FluxerLocalizationsIt extends FluxerLocalizations {
  FluxerLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get chatJumpToPresent => 'Vai ai messaggi più recenti';

  @override
  String get chatViewingOlderMessages =>
      'Stai visualizzando messaggi meno recenti';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Vai al primo messaggio non letto';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Segna come letto';

  @override
  String get chatNewMessagesBarMarkRead => 'Segna come letto';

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

    return '$unreadCountString+ nuovi messaggi da $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nuovi messaggi',
      one: '$unreadCount nuovo messaggio',
    );
    return '$_temp0 da $compactTime';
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

    return '$unreadCountString+ nuovi da $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nuovi',
      many: '$unreadCount nuovi',
      one: '$unreadCount nuovo',
    );
    return '$_temp0 da $shortTime';
  }

  @override
  String get reconnectingBody =>
      'C\'è un problema con l\'istanza.\nDovrebbe risolversi in un attimo!';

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
  String get gatewayReconnectingToast => 'Riconnessione…';

  @override
  String get gatewayReconnectTryAgain => 'Riprova';

  @override
  String get gatewayConnectedToast => 'Connesso';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String gatewayUnreachableToast(String domain) {
    return 'Can\'t reach $domain. Trying again…';
  }

  @override
  String get gatewayOfflineToast =>
      'Sei offline. Fluxer si riconnetterà quando tornerai online.';

  @override
  String get sessionExpiredToast =>
      'La tua sessione è scaduta. Accedi di nuovo.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Il tuo account verrà eliminato il $date. Se accedi prima di quella data, l\'eliminazione viene annullata.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'L\'eliminazione del tuo account è programmata. Se accedi prima della data di eliminazione, viene annullata.';

  @override
  String get accountDeletionImmediateNotice =>
      'Stiamo eliminando il tuo account. Se il tuo account ha un indirizzo email, ti invieremo un\'email quando avremo finito.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Stiamo eliminando il tuo account.';

  @override
  String get accountDisabledNotice =>
      'Il tuo account è disattivato. Accedi di nuovo quando vuoi usarlo.';

  @override
  String splashStartupFailed(String error) {
    return 'Avvio fallito: $error';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get splashConnectionLost => 'Connessione persa';

  @override
  String get splashViewOnStatusPage => 'Visualizza sulla pagina di stato';

  @override
  String get splashConnectionIssuesPrompt => 'Problemi di connessione?';

  @override
  String get splashStatusPageLink => 'Pagina di stato';

  @override
  String get splashReadIncident => 'Leggi l\'incidente';

  @override
  String get splashIncidentHistory => 'Cronologia incidenti';

  @override
  String get nagbarLearnMore => 'Scopri di più';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Manutenzione programmata per le $localizedTime. Durata prevista: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Manutenzione in corso. Durata prevista: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Manutenzione completata.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Ciao $displayName, completa la registrazione del tuo account per non perdere l’accesso.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Ciao $displayName, verifica il tuo indirizzo email.';
  }

  @override
  String get verificationResendEmail => 'Invia di nuovo l\'email';

  @override
  String get verificationEmailSent =>
      'Email di verifica inviata. Controlla la tua casella di posta.';

  @override
  String get verificationEmailRateLimited =>
      'Hai richiesto troppe email di verifica. Attendi un momento e riprova.';

  @override
  String get nagbarOpenSettings => 'Apri impostazioni';

  @override
  String get systemPermissionSettingsTitle => 'Abilita autorizzazione';

  @override
  String get systemPermissionSettingsOpenSettings => 'Apri impostazioni';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName non ha accesso al tuo microfono. Puoi abilitarlo nelle impostazioni sulla privacy del tuo dispositivo.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName non ha accesso alla tua fotocamera. Puoi abilitarlo nelle impostazioni sulla privacy del tuo dispositivo.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName non ha accesso alla tua libreria foto. Puoi abilitarlo nelle impostazioni sulla privacy del tuo dispositivo.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName non ha il permesso di inviare notifiche. Puoi abilitarlo nelle impostazioni del tuo dispositivo.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'L\'abbonamento non è stato rinnovato, ma hai ancora accesso ai vantaggi di $productName fino al $graceDate. Agisci ora o perderai tutti i vantaggi.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Il rinnovo del tuo abbonamento a $productName non è riuscito. Mantieni i vantaggi di $productName fino al $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Il tuo abbonamento a $productName è scaduto. Rinnova ora per mantenere i tuoi vantaggi.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Il tuo abbonamento a $productName è scaduto.';
  }

  @override
  String get nagbarManageSubscription => 'Gestisci abbonamento';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Benvenuto in $productFullName. Scopri i vantaggi di $productName e gestisci il tuo abbonamento.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Visualizza le funzionalità di $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Hai un nuovo codice regalo che ti aspetta nel tuo inventario regali.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Hai $count nuovi codici regalo in attesa nel tuo inventario.';
  }

  @override
  String get nagbarViewGiftInventory => 'Visualizza inventario regali';

  @override
  String get nagbarVisionaryMfa =>
      'Abilita l\'autenticazione a due fattori per proteggere il tuo account Visionary.';

  @override
  String get nagbarEnableMfa => 'Abilita l\'autenticazione a due fattori';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String get nagbarPushNotification =>
      'Abilita le notifiche per non perderti messaggi e menzioni.';

  @override
  String get nagbarEnableNotifications => 'Abilita notifiche';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Inserisci un indirizzo email valido.';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Hai dimenticato la password?';

  @override
  String get logIn => 'Accedi';

  @override
  String get logInWithPasskey => 'Accedi con una passkey';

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
          'Accedendo, accetti i <terms>Termini di servizio</terms> e l\'<privacy>Informativa sulla privacy</privacy>.',
      'terms': 'Accedendo, accetti i <terms>Termini di servizio</terms>.',
      'other':
          'Accedendo, accetti l\'<privacy>Informativa sulla privacy</privacy>.',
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
    return 'Continua con $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Accedi con il provider SSO della tua organizzazione.';

  @override
  String get failedToStartSso => 'Accesso SSO non riuscito';

  @override
  String get ssoCancelled => 'Accesso SSO annullato';

  @override
  String preferSso(String provider) {
    return 'Preferisci usare l\'SSO? Continua con $provider.';
  }

  @override
  String get needAccountPrompt => 'Ti serve un account? ';

  @override
  String get register => 'Registrati';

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
  String get orDivider => 'OPPURE';

  @override
  String get cancel => 'Annulla';

  @override
  String get ipAuthCheckEmail => 'Controlla la tua email';

  @override
  String ipAuthDescription(String email) {
    return 'Abbiamo inviato un link via email per autorizzare questo accesso. Apri la tua casella di posta per $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Connessione persa';

  @override
  String get ipAuthConnectionLostDescription =>
      'Abbiamo perso la connessione mentre attendevamo l\'autorizzazione. Riprova.';

  @override
  String get ipAuthLinkExpired => 'Link di accesso scaduto';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Questo link di autorizzazione è scaduto. Accedi di nuovo.';

  @override
  String get ipAuthResendEmail => 'Invia di nuovo l\'email';

  @override
  String get ipAuthResent => 'Inviato di nuovo';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Indietro';

  @override
  String get next => 'Avanti';

  @override
  String get create => 'Crea';

  @override
  String get mfaTitle => 'Autenticazione a due fattori';

  @override
  String get mfaChooseMethod => 'Scegli un metodo di verifica';

  @override
  String get mfaMethodTotp => 'App di autenticazione';

  @override
  String get mfaMethodWebauthn => 'Chiave di sicurezza/passkey';

  @override
  String get mfaTotpDescription =>
      'Inserisci il codice di 6 cifre dalla tua app di autenticazione o uno dei tuoi codici di backup.';

  @override
  String get mfaCodeLabel => 'Codice';

  @override
  String get mfaTryAnotherMethod => 'Prova un altro metodo';

  @override
  String get mfaPasskeyUnavailable =>
      'Le passkey di questa istanza non funzionano in questa app e il tuo account non ha altri metodi di verifica. Accedi invece dal web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux, and your account has no other verification method. Add an authenticator app to your account on another device, then sign in here with its code.';

  @override
  String get mfaUseSecurityKey => 'Usa invece una chiave di sicurezza/passkey';

  @override
  String get mfaUseBackupCode => 'Usa un codice di backup';

  @override
  String get mfaUseAuthenticatorCode =>
      'Usa un codice dall\'app di autenticazione';

  @override
  String get accountSelectorTitle => 'Scegli un account';

  @override
  String get accountSelectorDescription =>
      'Seleziona un account per continuare o aggiungine uno diverso.';

  @override
  String get accountAdd => 'Aggiungi un account';

  @override
  String get accountRemoveDescription =>
      'La sessione salvata per questo account verrà rimossa.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Uscire da $identifier?';
  }

  @override
  String get accountExpired => 'Scaduto';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'La tua sessione per $name è scaduta. Accedi di nuovo.';
  }

  @override
  String get accountManageTitle => 'Gestisci account';

  @override
  String get accountSwitchFailed => 'Impossibile cambiare account. Riprova.';

  @override
  String get profileTabMenuSwitchAccounts => 'Cambia account';

  @override
  String get profileTabMenuFriends => 'Friends';

  @override
  String get statusChangeSheetTitle => 'Imposta stato';

  @override
  String get statusOnlineStatusSection => 'Stato online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inattivo';

  @override
  String get statusDnd => 'Non disturbare';

  @override
  String get statusInvisible => 'Invisibile';

  @override
  String get statusOffline => 'Disconnesso';

  @override
  String get statusUntilIChangeIt => 'Finché non lo cambio';

  @override
  String get statusDontClear => 'Non cancellare';

  @override
  String get statusFor10Seconds => 'Per 10 secondi';

  @override
  String get statusClearAfter10Seconds => '10 secondi';

  @override
  String get statusClearAfter15Minutes => '15 minuti';

  @override
  String get statusClearAfter30Minutes => '30 minuti';

  @override
  String get statusClearAfter1Hour => '1 ora';

  @override
  String get statusClearAfter3Hours => '3 ore';

  @override
  String get statusClearAfter4Hours => '4 ore';

  @override
  String get statusClearAfter8Hours => '8 ore';

  @override
  String get statusClearAfter24Hours => '24 ore';

  @override
  String get statusClearAfter3Days => '3 giorni';

  @override
  String get statusDndDescription => 'Non riceverai notifiche sul desktop';

  @override
  String get statusInvisibleDescription => 'Risulterai offline';

  @override
  String get customStatusSetTitle => 'Imposta stato personalizzato';

  @override
  String get customStatusCurrentHint => 'Stato personalizzato';

  @override
  String get customStatusClear => 'Cancella stato personalizzato';

  @override
  String get customStatusPlaceholder => 'Cosa succede?';

  @override
  String get customStatusChooseEmoji => 'Scegli un\'emoji';

  @override
  String get customStatusClearAfter => 'Cancella dopo';

  @override
  String get customStatusSave => 'Salva';

  @override
  String get accountActive => 'Account attivo';

  @override
  String get signOut => 'Esci';

  @override
  String get suspendedTemporaryTitle => 'Account sospeso';

  @override
  String get suspendedBannedTitle => 'Account bannato';

  @override
  String get suspendedClosedTitle => 'Account chiuso';

  @override
  String get suspendedWhatHappened => 'Cosa è successo';

  @override
  String get suspendedWhy => 'Perché';

  @override
  String get suspendedHowWeDecided => 'Come abbiamo deciso';

  @override
  String get suspendedHowToAppeal => 'Come presentare ricorso';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Nota del nostro team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID decisione: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regola: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Se pensi che abbiamo sbagliato, scrivi a $email e includi il tuo nome utente.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Se pensi che abbiamo sbagliato, scrivi a $email entro il $deadline. Includi l\'ID decisione e il tuo nome utente. I ricorsi sono gratuiti e una persona esamina ciascuno di essi.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Se pensi che abbiamo sbagliato, scrivi a $email entro il $deadline. Se puoi, scrivi dall\'indirizzo email del tuo account e includi l\'ID decisione. I ricorsi sono gratuiti e una persona esamina ciascuno di essi.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Per chiederci di eliminare il tuo account e i tuoi dati, scrivi a $email dall\'indirizzo del tuo account.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Per chiederci di eliminare il tuo account e i tuoi dati, scrivi a $email e includi il tuo nome utente.';
  }

  @override
  String get suspendedBackToLogin => 'Torna al login';

  @override
  String get forgotPasswordTitle => 'Hai dimenticato la password?';

  @override
  String get forgotPasswordDescription =>
      'Inserisci la tua email e ti invieremo un link per reimpostare la password.';

  @override
  String get forgotPasswordSubmit => 'Invia link di reimpostazione';

  @override
  String get forgotPasswordSentTitle => 'Controlla la tua email';

  @override
  String get forgotPasswordSentDescription =>
      'Abbiamo inviato le istruzioni per reimpostare la password al tuo indirizzo email. Controlla la tua casella di posta e segui il link per reimpostare la password.';

  @override
  String get forgotPasswordBackToLogin => 'Torna al login';

  @override
  String get resetPasswordTitle => 'Imposta nuova password';

  @override
  String get resetPasswordDescription =>
      'Inserisci la tua nuova password qui sotto per completare il processo di reset.';

  @override
  String get resetPasswordNewPassword => 'Nuova password';

  @override
  String get resetPasswordConfirm => 'Conferma nuova password';

  @override
  String get resetPasswordSubmit => 'Reimposta password';

  @override
  String get resetPasswordMismatch => 'Le password non corrispondono.';

  @override
  String get recoverAccountTitle => 'Recupera il tuo account';

  @override
  String get recoverAccountDescription =>
      'Inserisci il tuo nome utente e la chiave di recupero dal tuo kit di recupero, quindi scegli una nuova password.';

  @override
  String get recoverAccountNoKit =>
      'Nessun kit di recupero? Chiedi a un amministratore di questa istanza un link per reimpostare la password.';

  @override
  String get recoveryKitTitle => 'Il tuo kit di recupero';

  @override
  String get recoveryKitCreatedDescription =>
      'Se dimentichi la password, questo kit è l\'unico modo per rientrare nel tuo account. Conservalo in un posto sicuro, come un gestore di password o una copia cartacea.';

  @override
  String get recoveryKitReplacedDescription =>
      'Il tuo vecchio kit di recupero non funziona più. Conserva questo nuovo in un posto sicuro.';

  @override
  String get recoveryKitRecoveredDescription =>
      'La tua password è stata reimpostata. Il tuo vecchio kit di recupero non funziona più. Conserva questo nuovo kit in un luogo sicuro.';

  @override
  String get recoveryKitWarning =>
      'Chiunque abbia questa chiave può reimpostare la tua password. Non condividerla mai.';

  @override
  String get recoveryKitKeyLabel => 'Chiave di recupero';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit di recupero $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Conserva questa pagina in un posto sicuro. Se dimentichi la password, puoi usarla per rientrare nel tuo account. Chiunque possieda questa chiave di recupero può reimpostare la tua password, quindi non condividerla mai.';

  @override
  String get recoveryKitInstanceLabel => 'Istanza';

  @override
  String get recoveryKitCreatedAtLabel => 'Creato';

  @override
  String get recoveryKitQrCaption =>
      'Scansiona per aprire la pagina di recupero con i tuoi dati precompilati.';

  @override
  String get recoveryKitStepsTitle => 'Come recuperare il tuo account';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Vai su $recoverUrl o scansiona il codice QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Inserisci il tuo nome utente e questa chiave di recupero.';

  @override
  String get recoveryKitStepPassword =>
      'Scegli una nuova password. Riceverai un nuovo kit di recupero e questo smetterà di funzionare.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Codici di backup per l\'autenticazione a due fattori';

  @override
  String get recoveryKitBackupCodesNote =>
      'Ogni codice funziona una volta sola al posto della tua app di autenticazione.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Impossibile caricare i tuoi codici di backup.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Includi i miei codici di backup per l\'autenticazione a due fattori nell\'immagine salvata';

  @override
  String get recoveryKitCopy => 'Copia';

  @override
  String get recoveryKitCopied => 'Chiave di recupero copiata';

  @override
  String get recoveryKitSaveImage => 'Salva immagine';

  @override
  String get recoveryKitSaved => 'Kit di recupero salvato';

  @override
  String get recoveryKitSavedToPhotos => 'Kit di recupero salvato in Foto';

  @override
  String get recoveryKitSaveFailed =>
      'Impossibile salvare il kit di recupero. Riprova o copia la chiave.';

  @override
  String get recoveryKitAcknowledge =>
      'Ho salvato il mio kit di recupero in un posto sicuro';

  @override
  String get recoveryKitCreateFailed =>
      'Impossibile creare il tuo kit di recupero. Potrai crearne uno in seguito nelle impostazioni del tuo account.';

  @override
  String get recoveryKitSectionTitle => 'Kit di recupero';

  @override
  String get recoveryKitSectionDescription =>
      'Ti permette di reimpostare la password se la dimentichi.';

  @override
  String get recoveryKitNone => 'Non hai ancora un kit di recupero';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Creato $time';
  }

  @override
  String get recoveryKitCreate => 'Crea kit di recupero';

  @override
  String get recoveryKitCreateNew => 'Crea un nuovo kit';

  @override
  String get recoveryKitReplaceTitle => 'Crea un nuovo kit di recupero?';

  @override
  String get recoveryKitReplaceDescription =>
      'Il tuo kit attuale smette di funzionare non appena ne viene creato uno nuovo.';

  @override
  String get recoveryKitReminderTitle => 'Salva un kit di recupero';

  @override
  String get recoveryKitReminderBody =>
      'Il tuo account non ha un indirizzo email. Se dimentichi la password, un kit di recupero è l\'unico modo per rientrare. Ci vuole solo un minuto.';

  @override
  String get registerUsernameSignInHint =>
      'Accedi con questo nome utente. Scegline uno che ricorderai.';

  @override
  String get registerUsernameTaken => 'Questo nome utente è già in uso';

  @override
  String get registerUsernameAvailable => 'Questo nome utente è disponibile';

  @override
  String get claimAccountUsernameDescription =>
      'Rivendica il tuo account scegliendo un nome utente e una password. Ti serviranno per accedere, quindi scegline di cui ti ricorderai.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Il tuo account non è ancora stato rivendicato. Senza nome utente e password, non potrai accedere da altri dispositivi e potresti perdere l\'accesso al tuo account. Rivendica subito il tuo account per metterlo in sicurezza.';

  @override
  String get registerTitle => 'Crea un account';

  @override
  String get registerDisplayName => 'Nome visualizzato (facoltativo)';

  @override
  String get registerDisplayNameHint => 'Come vuoi farti chiamare?';

  @override
  String get registerUsername => 'Nome utente (facoltativo)';

  @override
  String get registerUsernameHint => 'Lascia vuoto per un nome utente casuale';

  @override
  String get registerUsernameTagHint =>
      'Un tag di 4 cifre verrà aggiunto automaticamente per garantire l\'unicità';

  @override
  String get registerDateOfBirth => 'Data di nascita';

  @override
  String get registerDateOfBirthDone => 'Fatto';

  @override
  String get registerDateOfBirthNotSet => 'Non impostato';

  @override
  String get registerMonth => 'Mese';

  @override
  String get registerDay => 'Giorno';

  @override
  String get registerYear => 'Anno';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Accetto i <terms>Termini di servizio</terms> e l\'<privacy>Informativa sulla privacy</privacy>',
      'terms': 'Accetto i <terms>Termini di servizio</terms>',
      'other': 'Accetto l\'<privacy>Informativa sulla privacy</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Accetto che questa istanza non tollera contenuti discutibili o utenti che commettono abusi, e che i suoi amministratori possono rimuovere i contenuti e gli account che violano queste regole.';

  @override
  String get registerConfirmPassword => 'Conferma password';

  @override
  String get registerSubmit => 'Crea account';

  @override
  String get registerHaveAccount => 'Hai già un account? ';

  @override
  String get registerPendingApproval =>
      'La tua richiesta di account è in attesa di approvazione. Potrai accedere dopo l’approvazione di un amministratore.';

  @override
  String get registerClosed =>
      'La registrazione è attualmente chiusa. Usa un link di registrazione fornito da un amministratore per creare un account.';

  @override
  String get passkeyNoCredentials =>
      'Nessuna passkey trovata per questa app. Accedi invece con email e password.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Questo dispositivo non ha una passkey per questo account. Usa il dispositivo o il gestore di password in cui l\'hai salvata.';

  @override
  String get passkeyDeviceNotSupported =>
      'Le passkey non sono supportate su questo dispositivo.';

  @override
  String get passkeyDomainNotAssociated =>
      'Le passkey non sono configurate per questa app. Accedi invece con email e password.';

  @override
  String get passkeyTimeout => 'Autenticazione passkey scaduta. Riprova.';

  @override
  String get passkeyFailed =>
      'Autenticazione con passkey non riuscita. Riprova.';

  @override
  String get errorUnableToCreateAccount =>
      'Impossibile creare l\'account. Riprova.';

  @override
  String get errorUnableToSignIn => 'Impossibile accedere al momento. Riprova.';

  @override
  String get errorServiceUnavailable =>
      'Questa istanza non è temporaneamente disponibile. Riprova tra un momento.';

  @override
  String get errorInvalidEmailOrPassword => 'Email o password non validi.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nome utente o password non validi.';

  @override
  String get errorUnableToSendResetLink =>
      'Impossibile inviare il link di reimpostazione. Riprova.';

  @override
  String get errorUnableToResetPassword =>
      'Impossibile reimpostare la password. Riprova.';

  @override
  String get embedInviteJoin => 'Unisciti alla community';

  @override
  String get embedInviteGoTo => 'Vai alla community';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Membri',
      one: '$formattedCount Membro',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Invito sconosciuto';

  @override
  String get embedInviteUnknownSubtitle => 'Prova a chiedere un nuovo invito.';

  @override
  String get embedInviteUnavailable => 'Invito non disponibile';

  @override
  String get embedInviteJoinGroup => 'Unisciti al gruppo';

  @override
  String get embedInviteAlreadyJoined => 'Già iscritto';

  @override
  String get embedInviteDisabled => 'Inviti disabilitati';

  @override
  String get embedInvitePaused =>
      'Gli inviti per questa community sono in pausa.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName ha rilevato un potenziale raid, quindi i nuovi utenti non possono unirsi al momento.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Questa community ha sospeso gli inviti. Puoi riprovare più tardi.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName ha rilevato un potenziale raid in questa community. Gli inviti sono in pausa, quindi i nuovi utenti non possono unirsi in questo momento.';
  }

  @override
  String get inviteAcceptTitle => 'Sei stato invitato a unirti a';

  @override
  String get inviteAcceptJoinButton => 'Unisciti alla community';

  @override
  String get inviteAcceptGoToButton => 'Vai alla community';

  @override
  String get inviteAcceptInvitesPaused => 'Inviti in pausa';

  @override
  String get inviteAcceptNotFoundTitle => 'Invito non valido';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Questo invito potrebbe essere scaduto o non valido.';

  @override
  String get invalidDeepLinkTitle => 'Il link non è stato possibile aprirlo';

  @override
  String get invalidDeepLinkDescription =>
      'Questo link potrebbe essere interrotto, disponibile solo sul web o potresti non avere accesso. Controlla il link e riprova.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Vai alla Home';

  @override
  String get inviteAcceptJoinGroupButton => 'Unisciti al gruppo';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Sei stato invitato a unirti a una chat di gruppo da $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'qualcuno';

  @override
  String get mentionUnknownChannel => 'canale-sconosciuto';

  @override
  String get channelAccessDeniedTitle => 'Accesso al canale negato';

  @override
  String get channelAccessDeniedDescription =>
      'Non hai accesso al canale in cui è stato inviato questo messaggio.';

  @override
  String get messageJumpLinkNoAccess => 'Nessun accesso';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Tema condiviso';

  @override
  String get embedThemeWebOnly =>
      'Puoi importare i temi solo sul web o su desktop.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (a vita $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni di $productName',
      one: '1 giorno di $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane di $productName',
      one: '1 settimana di $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi di $productName',
      one: '1 mese di $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni di $productName',
      one: '1 anno di $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Da $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Fai clic per riscattare il tuo regalo!';

  @override
  String get embedGiftAlreadyRedeemed => 'Già riscattato';

  @override
  String get embedGiftClaimAccountHelp =>
      'Completa la registrazione del tuo account per riscattare questo regalo.';

  @override
  String get embedGiftClaim => 'Riscatta regalo';

  @override
  String get embedGiftClaimAccount =>
      'Completa la registrazione dell’account per riscattare';

  @override
  String get embedGiftUnknownTitle => 'Regalo sconosciuto';

  @override
  String get embedGiftUnknownSubtitle =>
      'Questo codice regalo non è valido o è già stato utilizzato.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Riscatta il tuo regalo per attivare il tuo abbonamento $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed =>
      'Questo regalo è già stato riscattato.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Questo regalo non può essere riscattato nell\'app iOS. Puoi riscattarlo nell\'app desktop.';

  @override
  String get giftAcceptMaybeLater => 'Forse dopo';

  @override
  String get giftRedeemedToast => 'Regalo riscattato!';

  @override
  String get giftRedeemInvalidTitle => 'Codice regalo non valido';

  @override
  String get giftRedeemInvalidMessage =>
      'Questo codice non è valido o è già stato usato.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Regalo già riscattato';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Questo codice è già stato riscattato.';

  @override
  String get giftRedeemNotFoundTitle => 'Regalo non trovato';

  @override
  String get giftRedeemNotFoundMessage => 'Questo codice non esiste.';

  @override
  String get giftRedeemFailedTitle => 'Impossibile riscattare il regalo';

  @override
  String get giftRedeemFailedMessage =>
      'Non è stato possibile riscattare questo regalo. Riprova.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Impossibile riscattare questo regalo';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Gli account Visionary non possono riscattare i regali Plutonium. Copia il link per condividerlo con un amico.';

  @override
  String get giftCopyLink => 'Copia link regalo';

  @override
  String get privacySettings => 'Impostazioni privacy';

  @override
  String get privacyDirectMessages => 'Messaggi diretti';

  @override
  String get privacyDirectMessagesDescription =>
      'Consenti messaggi diretti da altri membri in questa community';

  @override
  String get privacyBotDirectMessages => 'Messaggi diretti dei bot';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Consenti ai bot di questa community di inviarti messaggi diretti';

  @override
  String get privacyMutualDmsDisabled =>
      'Gli amministratori della community hanno disabilitato la ricezione di messaggi diretti esclusivamente da membri reciproci in questa community.';

  @override
  String get communityDebug => 'Debug community';

  @override
  String get copiedToClipboard => 'Copiato negli appunti';

  @override
  String get notificationSettings => 'Impostazioni notifiche';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Silenzia $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Silenziare una community impedisce la visualizzazione di indicatori di non letto e notifiche, a meno che tu non venga menzionato';

  @override
  String get notificationCommunitySettings =>
      'Impostazioni notifiche community';

  @override
  String get notificationAllMessages => 'Tutti i messaggi';

  @override
  String get notificationOnlyMentions => 'Solo menzioni';

  @override
  String get notificationNothing => 'Niente';

  @override
  String get notificationSuppressEveryone => 'Sopprimi @everyone e @here';

  @override
  String get notificationSuppressRoles =>
      'Sopprimi tutte le @menzioni di ruolo';

  @override
  String get notificationMobilePush => 'Notifiche push su cellulare';

  @override
  String get notificationOverrides => 'Override notifiche';

  @override
  String get notificationSelectChannel => 'Seleziona un canale o una categoria';

  @override
  String get notificationOnlyAtMentions => 'Solo @menzioni';

  @override
  String get notificationMuteChannel => 'Silenzia canale';

  @override
  String get notificationUnmuteChannel => 'Rimuovi il silenziamento del canale';

  @override
  String get notificationUseCategoryDefault =>
      'Usa impostazioni predefinite categoria';

  @override
  String get notificationUseCommunityDefault =>
      'Usa le impostazioni predefinite della community';

  @override
  String get notificationNoCategory => 'Nessuna categoria';

  @override
  String get dmMarkAsRead => 'Segna come letto';

  @override
  String get dmMuteConversation => 'Silenzia DM';

  @override
  String get dmUnmuteConversation => 'Rimuovi il silenziamento del DM';

  @override
  String get dmPinDm => 'Fissa DM';

  @override
  String get dmUnpinDm => 'Rimuovi DM dai fissati';

  @override
  String get dmAlwaysShowInSidebar => 'Mostra sempre nella barra laterale';

  @override
  String get dmRemoveFromAlwaysShown => 'Rimuovi da \"Mostra sempre\"';

  @override
  String get dmCloseDm => 'Chiudi DM';

  @override
  String get dmCloseDmConfirmTitle => 'Chiudi DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Sei sicuro di voler chiudere il tuo DM con $username? Potrai sempre riaprirlo in seguito.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Eliminare i tuoi messaggi in questa conversazione?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Verranno eliminati definitivamente tutti i messaggi che hai inviato in questa conversazione. Questa azione non può essere annullata.';

  @override
  String get dmCopyChannelId => 'Copia ID canale';

  @override
  String get dmChannelIdCopied => 'ID canale copiato';

  @override
  String get dmCopyUserId => 'Copia ID utente';

  @override
  String get dmUserIdCopied => 'ID utente copiato';

  @override
  String get dmViewProfile => 'Visualizza profilo';

  @override
  String get dmVoiceCall => 'Avvia chiamata vocale';

  @override
  String get incomingVoiceCallTitle => 'Chiamata vocale in arrivo';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Accetta';

  @override
  String get incomingVoiceCallDecline => 'Rifiuta';

  @override
  String get incomingVoiceCallLabel => 'Chiamata in arrivo';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignora';

  @override
  String get directVoiceCallNotEligible =>
      'Questa chiamata non può essere avviata al momento. Riprova tra poco.';

  @override
  String get voiceJoinCallFailed =>
      'Impossibile connettersi a questa chiamata. Controlla la tua connessione e riprova.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Impossibile partecipare a questa chiamata. Controlla la tua connessione e riprova.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Impossibile aggiornare questa chiamata sul server. Controlla la tua connessione e riprova.';

  @override
  String get dmAddNote => 'Aggiungi nota';

  @override
  String get dmEditGroup => 'Modifica gruppo';

  @override
  String get dmInviteToCommunity => 'Invita nella community';

  @override
  String get dmBlock => 'Blocca';

  @override
  String get dmLeaveGroup => 'Abbandona gruppo';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invito inviato per $communityName';
  }

  @override
  String get dmInviteSendFailed => 'Impossibile inviare l\'invito. Riprova.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '$count membro',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Per 15 minuti';

  @override
  String get dmMuteFor30Min => 'Per 30 minuti';

  @override
  String get dmMuteFor1Hour => 'Per 1 ora';

  @override
  String get dmMuteFor3Hours => 'Per 3 ore';

  @override
  String get dmMuteFor4Hours => 'Per 4 ore';

  @override
  String get dmMuteFor8Hours => 'Per 8 ore';

  @override
  String get dmMuteFor24Hours => 'Per 24 ore';

  @override
  String get dmMuteFor3Days => 'Per 3 giorni';

  @override
  String get dmMuteForever => 'Finché non lo riattivo';

  @override
  String get dmPinGroupDm => 'Fissa DM di gruppo';

  @override
  String get dmUnpinGroupDm => 'Rimuovi DM di gruppo dai fissati';

  @override
  String get dmUnnamedGroup => 'Gruppo senza nome';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Gruppo di $resolvedName';
  }

  @override
  String get dmChangeFriendNickname => 'Cambia soprannome amico';

  @override
  String get dmRemoveFriend => 'Rimuovi amico';

  @override
  String get dmAddFriend => 'Aggiungi amico';

  @override
  String get dmAcceptFriendRequest => 'Accetta richiesta di amicizia';

  @override
  String get dmIgnoreFriendRequest => 'Ignora richiesta di amicizia';

  @override
  String get dmFriendRequestSent => 'Richiesta di amicizia inviata';

  @override
  String get dmUnblock => 'Sblocca';

  @override
  String get dmDebugUser => 'Debug utente';

  @override
  String get dmDebugChannel => 'Debug del canale';

  @override
  String get dmDebugCategory => 'Debug categoria';

  @override
  String get dmPinned => 'DM fissato';

  @override
  String get dmUnpinned => 'DM non fissato';

  @override
  String get dmMuted => 'DM con notifiche disattivate';

  @override
  String get dmUnmuted => 'DM con notifiche attivate';

  @override
  String get dmRemoveFriendConfirmTitle => 'Rimuovi amico';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Sei sicuro di voler rimuovere $username come amico?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blocca utente';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Sei sicuro di voler bloccare $username? Non potrà inviarti messaggi o richieste di amicizia.';
  }

  @override
  String get dmFriendRequestSentToast => 'Richiesta di amicizia inviata';

  @override
  String get dmAddFriends => 'Aggiungi amici';

  @override
  String get addFriendSheetTitle => 'Aggiungi amico';

  @override
  String get addFriendUsernameLabel => 'Nome utente dell\'amico';

  @override
  String get addFriendSendRequest => 'Invia richiesta';

  @override
  String get addFriendNoUserFound =>
      'Nessun utente trovato con quel nome utente.';

  @override
  String get addFriendInvalidUsername =>
      'Inserisci un nome utente valido (Nomeutente#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Richiesta di amicizia inviata';

  @override
  String get addFriendClaimTitle => 'Completa la registrazione del tuo account';

  @override
  String get addFriendClaimDescription =>
      'Completa la registrazione del tuo account per inviare richieste di amicizia.';

  @override
  String get addFriendVerifyTitle => 'Verifica la tua email';

  @override
  String get addFriendVerifyDescription =>
      'Devi verificare il tuo indirizzo email prima di poter inviare richieste di amicizia.';

  @override
  String get addFriendVerifyEmail => 'Verifica email';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Richieste di amicizia in arrivo ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Richieste di amicizia in uscita ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Richiesta di amicizia in arrivo';

  @override
  String get addFriendOutgoingStatus => 'Richiesta di amicizia inviata';

  @override
  String get addFriendViewProfile => 'Visualizza profilo';

  @override
  String get addFriendAccept => 'Accetta';

  @override
  String get addFriendIgnore => 'Ignora';

  @override
  String get addFriendAcceptTitle => 'Accetta richiesta di amicizia';

  @override
  String get addFriendIgnoreTitle => 'Ignora richiesta di amicizia';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Accettare la richiesta di amicizia da $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorare la richiesta di amicizia da $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Annulla richiesta';

  @override
  String get addFriendCancelRequestFailed =>
      'Impossibile annullare la richiesta di amicizia. Riprova.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Al momento l’utente non accetta richieste di amicizia.';

  @override
  String get addFriendUnblockFirst =>
      'Sblocca prima l’utente per inviare una richiesta di amicizia.';

  @override
  String get addFriendCannotSendToSelf =>
      'Non puoi inviare una richiesta d\'amicizia a te stesso.';

  @override
  String get addFriendAlreadyFriends => 'Siete già amici.';

  @override
  String get addFriendClaimToSend =>
      'Completa la registrazione per inviare richieste di amicizia.';

  @override
  String get addFriendVerifyToSend =>
      'Verifica la tua email prima di inviare richieste di amicizia.';

  @override
  String get addFriendFriendsListFull =>
      'La tua lista amici o quella dell’altro utente è piena. Rimuovi qualcuno e riprova.';

  @override
  String get addFriendSendFailedTitle =>
      'Impossibile inviare la richiesta di amicizia';

  @override
  String get addFriendSendFailedMessage =>
      'Impossibile inviare la richiesta di amicizia. Riprova.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistema';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Trova l\'emoji dei tuoi sogni';

  @override
  String get emojiSearchEmpty => 'Nessuna emoji corrisponde alla tua ricerca';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji predefinita';

  @override
  String get messageEmojiTooltipHint => 'Click to learn more';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Questa è un\'emoji predefinita su $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Questa emoji proviene da questa community. Puoi usarla ovunque.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Questa è un\'emoji personalizzata di una community.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Questa è un\'emoji personalizzata di una community. Chiedi all\'autore un invito per usarla.';

  @override
  String get emojiInfoFromHeader => 'Questa emoji proviene da';

  @override
  String get emojiInfoDiscoverableCommunity => 'Elencata in Esplora';

  @override
  String get emojiInfoPrivateCommunity => 'Community privata';

  @override
  String get emojiInfoVerifiedCommunity => 'Community verificata';

  @override
  String get emojiFrequentlyUsed => 'Usati spesso';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabStickers => 'Sticker';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Cerca GIF';

  @override
  String get gifPickerSearchKlipy => 'Cerca Klipy';

  @override
  String get gifPickerSearchTenor => 'Cerca Tenor';

  @override
  String get gifPickerFavorites => 'Preferiti';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Ancora nessuna GIF preferita';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Add a GIF to Favorites to see it here.';

  @override
  String get gifPickerTrending => 'GIF di tendenza';

  @override
  String get gifPickerNoResultsTitle => 'Nessun risultato';

  @override
  String get gifPickerNoResultsDescription =>
      'Prova un altro termine di ricerca';

  @override
  String get gifPickerLoadFailedTitle => 'Impossibile caricare le GIF';

  @override
  String get gifPickerLoadFailedBody =>
      'Controlla la tua connessione e riprova.';

  @override
  String get emojiCategoryPeople => 'Persone';

  @override
  String get emojiCategoryNature => 'Natura';

  @override
  String get emojiCategoryFood => 'Cibo e bevande';

  @override
  String get emojiCategoryActivity => 'Attività';

  @override
  String get emojiCategoryTravel => 'Viaggi e luoghi';

  @override
  String get emojiCategoryObjects => 'Oggetti';

  @override
  String get emojiCategorySymbols => 'Simboli';

  @override
  String get emojiCategoryFlags => 'Bandiere';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Sblocca $emojiCount da $communityCount con Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Non mostrare più';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emoji personalizzate',
      one: '1 emoji personalizzata',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count community',
      one: '1 community',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Trova lo sticker perfetto';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Nessuno sticker disponibile';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Unisciti a una community con degli sticker per usarli qui.';

  @override
  String get stickerPickerEmptyHereTitle => 'Nessuno sticker disponibile';

  @override
  String get stickerPickerEmptyHereBody =>
      'Nessuno sticker disponibile in questa conversazione.';

  @override
  String get stickerPickerNoResultsTitle => 'Nessuno sticker trovato';

  @override
  String get stickerPickerNoResultsBody => 'Prova un altro termine di ricerca.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Sblocca $stickerCount da $communityCount con Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sticker',
      one: '1 sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Avviso link esterno';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Stai per uscire da $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'I link esterni possono essere pericolosi. Fai attenzione.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL di destinazione:';

  @override
  String get externalLinksSectionTitle => 'Link esterni';

  @override
  String get externalLinksSectionDescription =>
      'Configura come vengono gestiti gli avvisi sui link esterni.';

  @override
  String get externalLinkWarningTrustPrefix => 'Fidati sempre di ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — salta questo avviso la prossima volta';

  @override
  String get externalLinkVisitSite => 'Visita il sito';

  @override
  String get externalLinkTrustAllLabel => 'Fidati di tutti i link esterni';

  @override
  String get externalLinkStripTrackingLabel =>
      'Rimuovi i parametri di tracciamento dagli URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Rimuovi automaticamente i parametri di tracciamento (come utm_source, fbclid, gclid) dagli URL nei messaggi che invii. Il link viene pulito prima che arrivi a chiunque altro.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Ti fidi di tutti i link esterni?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'In questo modo tutti i link esterni verranno considerati attendibili e l\'avviso per ogni dominio verrà ignorato. I domini attendibili esistenti verranno sostituiti. Questa operazione è meno sicura.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Fidati di tutti';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Smettere di considerare attendibili tutti i link?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Gli avvisi per i link esterni verranno mostrati di nuovo. Dovrai aggiungere i domini attendibili singolarmente.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Disattiva \"Fidati di tutti\"';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tutti i link esterni sono attendibili. Non verranno mostrati avvisi.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Hai $count dominio/i attendibile/i. Aggiungine altri selezionando la casella quando visiti link esterni.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Quando abilitato, non verranno visualizzati avvisi sui link esterni. Questo è meno sicuro.';

  @override
  String get imageFileTooLarge =>
      'Il file immagine è troppo grande. Scegli un file più piccolo di 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Gli avatar animati richiedono Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'I banner animati richiedono Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF animato non supportato';

  @override
  String get animatedAvifNotSupportedBody =>
      'Il ritaglio e la rotazione dei file AVIF animati non sono ancora supportati. Se procedi, verrà caricato nella sua forma originale.';

  @override
  String get uploadAsIs => 'Carica così com\'è';

  @override
  String get croppingAnimatedNotSupported =>
      'Il ritaglio di immagini animate non è ancora supportato. Verrà utilizzata l\'immagine caricata originale.';

  @override
  String get cropAvatar => 'Ritaglia l\'avatar';

  @override
  String get cropBanner => 'Ritaglia banner';

  @override
  String get skip => 'Salta';

  @override
  String get crop => 'Ritaglia';

  @override
  String get cropTouchHint =>
      'Pizzica per ingrandire, trascina per riposizionare';

  @override
  String get cropMouseHint =>
      'Trascina gli angoli per ridimensionare, trascina all\'interno per spostare';

  @override
  String get changeYourFluxerTag => 'Cambia il tuo nome utente';

  @override
  String get fluxerTagDescriptionBase =>
      'I nomi utente possono contenere solo lettere (a-z, A-Z), numeri (0-9) e trattini bassi. I nomi utente non distinguono tra maiuscole e minuscole.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'I nomi utente possono contenere solo lettere (a-z, A-Z), numeri (0-9) e underscore. I nomi utente non fanno distinzione tra maiuscole e minuscole. Puoi scegliere qualsiasi tag di 4 cifre disponibile da #0000 a #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'I nomi utente possono contenere solo lettere (a-z, A-Z), numeri (0-9) e underscore. I nomi utente non fanno distinzione tra maiuscole e minuscole. Puoi scegliere qualsiasi tag di 4 cifre disponibile da #0001 a #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Tra $min e $max caratteri';
  }

  @override
  String get validationAllowedChars =>
      'Solo lettere (a-z, A-Z), numeri (0-9) e trattini bassi (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nome utente già in uso';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Il Nome utente $username#$discriminator è già in uso. Continuando, il tuo discriminatore verrà rigenerato automaticamente.';
  }

  @override
  String get customTagIsTemporary => 'Il tag personalizzato è temporaneo';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Il tuo tag personalizzato di 4 cifre è disponibile solo finché il tuo abbonamento Plutonium è attivo. Alla scadenza del tuo abbonamento il $date, il tuo tag tornerà a un numero assegnato casualmente dopo un periodo di grazia di 3 giorni.';
  }

  @override
  String get customTagTemporaryBody =>
      'Il tuo tag personalizzato di 4 cifre è disponibile solo finché il tuo abbonamento Plutonium è attivo. Alla scadenza del tuo abbonamento, il tuo tag tornerà a un numero assegnato casualmente dopo un periodo di grazia di 3 giorni.';

  @override
  String get iUnderstandContinue => 'Ho capito, continua';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Se salvi questo Nome utente, il tuo tag personalizzato di 4 cifre tornerà a essere un numero casuale al termine del tuo abbonamento Plutonium. Se il tuo abbonamento non si rinnova, avrai un periodo di grazia di 3 giorni prima che il tag cambi.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Il tuo tag personalizzato di 4 cifre (#$discriminator) è attivo finché il tuo abbonamento Plutonium è attivo. Se il tuo abbonamento termina o non si rinnova dopo un periodo di grazia di 3 giorni, il tuo tag tornerà a essere un numero casuale.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Personalizza il tuo tag di 4 cifre o mantienilo quando cambi nome utente';

  @override
  String get fluxerTagUpdated => 'Nome utente aggiornato';

  @override
  String get fluxerTagUpdateFailed =>
      'Impossibile aggiornare Nome utente. Riprova.';

  @override
  String get continueAction => 'Continua';

  @override
  String get profileCustomizationTitle => 'Personalizzazione profilo';

  @override
  String get profileCustomizationDescription =>
      'Modifica l\'aspetto del tuo profilo e guarda l\'anteprima dal vivo';

  @override
  String get usernameLabel => 'Nome utente';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Completa la registrazione del tuo account per cambiare il nome utente';

  @override
  String get changeFluxerTag => 'Cambia nome utente';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Personalizza il tuo tag a 4 cifre (#$discriminator) come preferisci con Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Cambia il tuo nome utente e tag a 4 cifre';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Il tuo tag personalizzato (#$discriminator) è legato al tuo abbonamento Plutonium e tornerà a essere un tag casuale se scade.';
  }

  @override
  String get displayNameLabel => 'Nome visualizzato';

  @override
  String get pronounsLabel => 'Pronomi';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Cambia avatar';

  @override
  String get removeAvatar => 'Rimuovi immagine del profilo';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max 10MB. Consigliato: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Cambia banner';

  @override
  String get removeBanner => 'Rimuovi banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max 10MB. Minimo: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Colore accento';

  @override
  String get accentColorDescription =>
      'Personalizza il colore del bordo e del banner sul tuo profilo';

  @override
  String get aboutMeLabel => 'Su di me';

  @override
  String get aboutMeHelperText => 'Puoi usare link, emoji e Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, I\'m from the future. I came here in a time machine that you invented. Now, I need your help to get back to the year 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badge';

  @override
  String get profileBadgesSettingsDescription =>
      'Scegli quali badge vedono gli altri sul tuo profilo.';

  @override
  String get profileBadgesSettingsEmpty => 'Non hai ancora nessun badge.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Impossibile caricare i tuoi badge.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Mostra $badgeLabel sul tuo profilo';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Mostra tutti i badge';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count altri badge, mostra tutti',
      one: '+$count altro badge, mostra tutti',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Visibile solo quando il tuo badge Visionary è visibile e non è mascherato come abbonamento.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Privacy badge Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Controlla come viene visualizzato il tuo badge Plutonium agli altri';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Nascondi completamente il badge Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Nascondi completamente il tuo badge Plutonium agli altri utenti';

  @override
  String get hidePlutoniumPurchaseDate => 'Nascondi data acquisto Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Nascondi data acquisto Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Rimuovi dal tuo badge quando hai acquistato Plutonium per la prima volta';

  @override
  String get maskVisionaryAsSubscription =>
      'Maschera Visionary come abbonamento';

  @override
  String get maskVisionaryDescription =>
      'Mostra il tuo Visionary come un normale abbonamento';

  @override
  String get hideVisionaryIdBadge => 'Nascondi badge Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Nascondi badge ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Rimuovi il tuo badge ID Visionary';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass dal $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Mostra il badge sul mio profilo';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Nascondi quando hai ottenuto il tuo $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Nascondi quanti Operator Pass hai';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max 10MB. Consigliato: 512×512px. Avatar animati (GIF) richiedono Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Personalizza il tuo profilo con un\'immagine banner statica o animata per farlo risaltare.';

  @override
  String get getPlutonium => 'Ottieni Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium non può essere acquistato in questa versione dell\'app.';

  @override
  String get profilePreviewLabel => 'Anteprima';

  @override
  String get profilePreviewMessage => 'Messaggio';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Membro di $productName dal';
  }

  @override
  String get unclaimedAccountTitle => 'Account con registrazione incompleta';

  @override
  String get unclaimedAccountDescription =>
      'Il tuo account non è ancora stato rivendicato. Senza un\'email e una password, potresti perdere l\'accesso. Rivendica subito il tuo account per metterlo in sicurezza.';

  @override
  String get claimAccount => 'Completa la registrazione dell’account';

  @override
  String get profileTypeLabel => 'Tipo di profilo';

  @override
  String get profileTypeGlobal => 'Profilo globale';

  @override
  String get profileTypeGuildDescription =>
      'Stai modificando il tuo profilo per questa community. Sarà visibile solo qui e sostituirà il tuo profilo globale.';

  @override
  String get communityNicknameLabel => 'Soprannome nella community';

  @override
  String get perGuildPremiumUpsellText =>
      'Per personalizzare banner, colore di accento e bio per le singole community serve Plutonium. Soprannomi, avatar e pronomi nelle community sono gratuiti per tutti. Gli avatar animati richiedono Plutonium.';

  @override
  String get avatarModeInherit => 'Usa profilo globale';

  @override
  String get avatarModeCustom => 'Usa immagine personalizzata';

  @override
  String get avatarModeUnset => 'Non mostrare';

  @override
  String get profileSavedToast => 'Profilo aggiornato';

  @override
  String get sudoTitle => 'Verifica la tua identità';

  @override
  String get sudoDescription =>
      'Questa azione richiede la verifica per continuare.';

  @override
  String get sudoAuthenticatorCode => 'Codice dell’app di autenticazione';

  @override
  String get sudoMethodPassword => 'Password';

  @override
  String get sudoMethodTotp => 'Autenticatore';

  @override
  String get sudoVerificationFailed => 'Verifica fallita. Riprova.';

  @override
  String get sudoWrongPassword => 'La password non è corretta. Riprova.';

  @override
  String get sudoEmailCodeSend => 'Inviami un codice via email';

  @override
  String get sudoEmailCodeSent =>
      'Abbiamo inviato un codice di 6 cifre al tuo indirizzo email.';

  @override
  String get sudoEmailCodeLabel => 'Codice dall\'email';

  @override
  String get sudoEmailCodeResend => 'Invia un nuovo codice';

  @override
  String get sudoSsoReauthHint => 'Accedi di nuovo per confermare che sei tu.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Accedi di nuovo';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Accedi con $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Hai effettuato l\'accesso a un altro account. Accedi con l\'account che usi qui.';

  @override
  String get sudoPasskeyUnavailable =>
      'Le passkey di questa istanza non funzionano in questa app. Usa la tua app di autenticazione o un codice di backup, oppure conferma dal web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'This app can\'t use passkeys on Linux. Confirm this action on the web or on another device instead.';

  @override
  String get securityAccountTitle => 'Account';

  @override
  String get securityAccountDescription =>
      'Gestisci la tua email, password e impostazioni dell\'account';

  @override
  String get securitySectionTitle => 'Sicurezza';

  @override
  String get securitySectionDescription =>
      'Proteggi il tuo account con l\'autenticazione a due fattori e le passkey';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Proteggi il tuo account con l\'autenticazione a due fattori';

  @override
  String get securityLoginEmailSectionTitle => 'Impostazioni email';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Gestisci l\'indirizzo email che usi per accedere a $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Indirizzo email';

  @override
  String get securityLoginNoEmailSet => 'Nessun indirizzo email impostato';

  @override
  String get securityLoginChangeEmail => 'Cambia email';

  @override
  String get securityLoginAddEmail => 'Aggiungi email';

  @override
  String get securityLoginReveal => 'Mostra';

  @override
  String get securityLoginHide => 'Nascondi';

  @override
  String get securityLoginPasswordSectionTitle => 'Password';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Cambia la tua password per mantenere sicuro il tuo account';

  @override
  String get securityLoginCurrentPasswordLabel => 'Password attuale';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Ultimo cambio: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Ultimo cambio: Mai';

  @override
  String get securityLoginNoPasswordSet => 'Nessuna password impostata';

  @override
  String get securityLoginChangePassword => 'Cambia password';

  @override
  String get securityLoginSetPassword => 'Imposta password';

  @override
  String get passwordChangeTitle => 'Cambia password';

  @override
  String get passwordChangeIntroDescription =>
      'Ti invieremo un codice di verifica al tuo indirizzo email per confermare la tua identità prima di cambiare la password.';

  @override
  String get passwordChangeStart => 'Inizia';

  @override
  String get passwordChangeVerifyTitle => 'Verifica la tua email';

  @override
  String get passwordChangeVerifyDescription =>
      'Inserisci il codice di verifica inviato al tuo indirizzo email.';

  @override
  String get passwordChangeVerificationCode => 'Codice di verifica';

  @override
  String get passwordChangeVerify => 'Verifica';

  @override
  String get passwordChangeNewPasswordTitle => 'Imposta nuova password';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Inserisci la tua nuova password qui sotto.';

  @override
  String get passwordChangeNewPassword => 'Nuova password';

  @override
  String get passwordChangeConfirmPassword => 'Conferma nuova password';

  @override
  String get passwordChangeSubmit => 'Cambia password';

  @override
  String get passwordChangeSuccess => 'Password modificata';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Le password non corrispondono';

  @override
  String get passwordChangeInvalidCode => 'Codice non valido o scaduto';

  @override
  String get emailChangeTitle => 'Cambia email';

  @override
  String get emailChangeIntroDescription =>
      'Invieremo codici di verifica per accertare la tua identità prima di cambiare il tuo indirizzo email.';

  @override
  String get emailChangeStart => 'Inizia';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifica email attuale';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Inserisci il codice di verifica inviato al tuo indirizzo email attuale.';

  @override
  String get emailChangeNewEmailTitle => 'Inserisci la nuova email';

  @override
  String get emailChangeNewEmailDescription =>
      'Inserisci il nuovo indirizzo email che desideri utilizzare.';

  @override
  String get emailChangeNewEmailLabel => 'Nuova email';

  @override
  String get emailChangeNewEmailSubmit => 'Invia codice di verifica';

  @override
  String get emailChangeVerifyNewTitle => 'Verifica nuova email';

  @override
  String get emailChangeVerifyNewDescription =>
      'Inserisci il codice di verifica inviato al tuo nuovo indirizzo email.';

  @override
  String get emailChangeSuccess => 'Email modificata';

  @override
  String get emailChangeInvalidCode => 'Codice non valido o scaduto';

  @override
  String get resend => 'Invia di nuovo';

  @override
  String resendCountdown(int seconds) {
    return 'Reinvia (${seconds}s)';
  }

  @override
  String get verificationCode => 'Codice di verifica';

  @override
  String get verify => 'Verifica';

  @override
  String get enable => 'Abilita';

  @override
  String get disable => 'Disattiva';

  @override
  String get delete => 'Elimina';

  @override
  String get save => 'Salva';

  @override
  String get securityTfaSectionTitle => 'Autenticazione a due fattori';

  @override
  String get securityTfaSectionDescription =>
      'Aggiungi un ulteriore livello di sicurezza al tuo account';

  @override
  String get securityTfaAuthenticatorApp => 'App di autenticazione';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Autenticazione a due fattori abilitata';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Usa un’app di autenticazione per generare i codici per l’autenticazione a due fattori';

  @override
  String get securityTfaBackupCodes => 'Codici di backup';

  @override
  String get securityTfaBackupCodesDescription =>
      'Visualizza e gestisci i codici di backup per il recupero dell\'account';

  @override
  String get securityTfaViewCodes => 'Visualizza codici';

  @override
  String get securityPasskeysSectionTitle => 'Passkey';

  @override
  String get securityPasskeysSectionDescription =>
      'Usa le passkey per l\'accesso senza password e l\'autenticazione a due fattori';

  @override
  String get securityPasskeysRegistered => 'Passkey registrate';

  @override
  String get securityPasskeysNone => 'Nessuna passkey registrata';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkey',
      one: 'passkey',
    );
    return '$count $_temp0 registrate (max 10)';
  }

  @override
  String get securityPasskeysAdd => 'Aggiungi passkey';

  @override
  String securityPasskeysAdded(String date) {
    return 'Aggiunta: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Ultimo utilizzo: $date';
  }

  @override
  String get securityPasskeysRename => 'Rinomina';

  @override
  String get securityPasskeysDeleteTitle => 'Elimina passkey';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Sei sicuro di voler eliminare la passkey \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Dai un nome alla passkey';

  @override
  String get securityPasskeyNameLabel => 'Nome passkey';

  @override
  String get securityPasskeyNameHint =>
      'es. YubiKey, iPhone, computer di lavoro';

  @override
  String get securityClaimTitle => 'Funzionalità di sicurezza';

  @override
  String get securityClaimDescription =>
      'Completa la registrazione del tuo account per accedere a funzionalità di sicurezza come l’autenticazione a due fattori e le passkey.';

  @override
  String get securityVerifyEmailRequired =>
      'Devi verificare il tuo indirizzo email prima di poter configurare l\'autenticazione a due fattori o le passkey.';

  @override
  String get totpEnableTitle => 'Configura app di autenticazione';

  @override
  String get totpEnableDescription =>
      'Scansiona il codice QR con la tua app di autenticazione per generare codici per l\'autenticazione a due fattori.';

  @override
  String get totpEnableCodeLabel => 'Codice';

  @override
  String get totpEnableCodeHint =>
      'Inserisci il codice di 6 cifre dalla tua app di autenticazione';

  @override
  String get totpEnableSuccess => 'Autenticazione a due fattori abilitata';

  @override
  String get totpDisableTitle => 'Rimuovi app di autenticazione';

  @override
  String get totpDisableDescription =>
      'Inserisci il codice di 6 cifre dalla tua app di autenticazione per disabilitare l\'autenticazione a due fattori.';

  @override
  String get totpDisableSuccess => 'Autenticazione a due fattori disabilitata';

  @override
  String get backupCodesTitle => 'Codici di backup';

  @override
  String get backupCodesWarning =>
      'Se perdi l\'accesso alla tua app di autenticazione e non hai questi codici, sarai bloccato permanentemente dal tuo account. Scaricali o copiali ora e conservali in un luogo sicuro.';

  @override
  String get backupCodesCopy => 'Copia';

  @override
  String get backupCodesCopied => 'Codici di backup copiati negli appunti';

  @override
  String get backupCodesAcknowledge =>
      'Ho scaricato o copiato i miei codici di backup e li ho conservati in un luogo sicuro.';

  @override
  String get backupCodesDone => 'Fatto';

  @override
  String get dangerZoneSectionTitle => 'Zona pericolosa';

  @override
  String get dangerZoneSectionDescription =>
      'Azioni irreversibili e distruttive';

  @override
  String get dangerZoneDisableTitle => 'Disattiva account';

  @override
  String get dangerZoneDisableDescription =>
      'Disattiva temporaneamente il tuo account. Potrai riattivarlo in seguito accedendo di nuovo.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Elimina il tuo account e i tuoi dati personali. Puoi eliminare anche i tuoi messaggi.';

  @override
  String get dangerZoneDeleteIntro =>
      'Il tuo account, il tuo profilo e i tuoi dati personali vengono eliminati. I messaggi che non elimini restano dove li hai inviati, senza il tuo nome o il tuo profilo.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Elimina anche i miei messaggi';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Elimina tutti i messaggi che hai inviato nei DM, nei DM di gruppo e nelle community, insieme al tuo account.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Per conservare una copia dei tuoi dati, richiedi prima un\'esportazione nella $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Elimina tra 14 giorni';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Puoi annullare accedendo entro i 14 giorni.';

  @override
  String get dangerZoneDeleteSchedule => 'Programma l\'eliminazione';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Il tuo account viene eliminato dopo il periodo di attesa di questa istanza. Se accedi prima, l\'eliminazione viene annullata.';

  @override
  String get dangerZoneDeleteNow => 'Elimina ora';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Eliminare il tuo account ora?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Il tuo account viene eliminato subito e non può essere recuperato.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Il tuo abbonamento a Plutonium è fatturato da Apple. Eliminare il tuo account non lo annulla, quindi annullalo prima nell\'App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Il tuo abbonamento a Plutonium è fatturato da Google Play. Eliminare il tuo account non lo annulla, quindi annullalo prima in Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'La disabilitazione del tuo account ti disconnetterà da tutte le sessioni. Potrai riabilitare il tuo account in qualsiasi momento effettuando nuovamente l\'accesso.';

  @override
  String get dangerZoneDeleteTitle => 'Elimina account';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Impossibile eliminare l\'account';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Sei il proprietario di queste community. Eliminale una per una, oppure cedile a un altro membro, prima di eliminare il tuo account.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tocca una community per aprirne le impostazioni. \"Elimina community\" si trova in fondo. Per cederla, apri \"Membri\", tocca un membro, tocca i tre puntini sul suo profilo e scegli \"Trasferisci proprietà\".';

  @override
  String get claimAccountTitle => 'Completa la registrazione del tuo account';

  @override
  String get claimAccountDescription =>
      'Completa la registrazione del tuo account aggiungendo un’email e una password. Prima di terminare, ti invieremo un codice per verificare la tua email.';

  @override
  String get claimAccountEmailLabel => 'Email';

  @override
  String get claimAccountPasswordLabel => 'Password';

  @override
  String get claimAccountSendCode => 'Invia codice';

  @override
  String get claimAccountVerifyDescription =>
      'Inserisci il codice che ti abbiamo inviato via email per verificarla. La tua password verrà impostata una volta confermato il codice.';

  @override
  String get claimAccountSuccess => 'Registrazione dell’account completata';

  @override
  String get genericError => 'Si è verificato un errore';

  @override
  String get networkErrorMessage => 'Qualcosa è andato storto. Riprova.';

  @override
  String get invalidCode => 'Codice non valido';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni fa',
      one: '1 anno fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi fa',
      one: '1 mese fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore fa',
      one: '1 ora fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti fa',
      one: '1 minuto fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane fa',
      one: '1 settimana fa',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count minuti',
      one: 'tra 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count ore',
      one: 'tra 1 ora',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count giorni',
      one: 'tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count settimane',
      one: 'tra 1 settimana',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count mesi',
      one: 'tra 1 mese',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $count anni',
      one: 'tra 1 anno',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'appena adesso';

  @override
  String get authorizedAppsTitle => 'Applicazioni autorizzate';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Queste applicazioni hanno ottenuto l\'accesso al tuo account $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Nessuna app autorizzata';

  @override
  String get authorizedAppsEmptyDescription =>
      'Non hai autorizzato alcuna applicazione ad accedere al tuo account.';

  @override
  String get authorizedAppsLoadError =>
      'Impossibile caricare le applicazioni autorizzate';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorizzato il $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Autorizzazioni concesse';

  @override
  String get authorizedAppsRevoke => 'Revoca';

  @override
  String get authorizedAppsRevokeTitle => 'Revoca accesso applicazione';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Sei sicuro di voler revocare l\'accesso a $appName? Questa applicazione non avrà più accesso al tuo account.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Accedi alle tue informazioni di base del profilo (nome utente, avatar, ecc.)';

  @override
  String get authorizedAppsScopeEmail => 'Visualizza il tuo indirizzo email';

  @override
  String get authorizedAppsScopeGuilds =>
      'Visualizza le community di cui fai parte';

  @override
  String get authorizedAppsScopeConnections =>
      'Visualizza i tuoi account collegati';

  @override
  String get authorizedAppsScopeBot =>
      'Aggiungi un bot a una community con le autorizzazioni richieste';

  @override
  String get authorizedAppsScopeAdmin => 'Accedi agli endpoint amministrativi';

  @override
  String get applicationsTitle => 'Applicazioni';

  @override
  String get applicationsCreate => 'Crea applicazione';

  @override
  String get applicationsCreateSubmit => 'Crea';

  @override
  String get applicationsCreateClaimTooltip =>
      'Completa la registrazione del tuo account per creare applicazioni.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Leggi la documentazione ($domain)';
  }

  @override
  String get applicationsLoadError => 'Impossibile caricare le applicazioni';

  @override
  String get applicationsLoadErrorDescription =>
      'Controlla la tua connessione e riprova.';

  @override
  String get applicationsEmptyTitle => 'Nessuna applicazione ancora';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Crea la tua prima applicazione per iniziare a usare $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Creato il $date';
  }

  @override
  String get applicationsName => 'Nome applicazione';

  @override
  String get applicationsNameHint => 'La mia applicazione';

  @override
  String get applicationsNameRequired => 'Nome dell\'applicazione obbligatorio';

  @override
  String get applicationsBackToList => 'Torna all\'elenco';

  @override
  String get applicationsDetailLoadError =>
      'Impossibile caricare questa applicazione';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Riprova o torna all\'elenco delle applicazioni.';

  @override
  String get applicationsId => 'ID applicazione';

  @override
  String get applicationsCopyId => 'Copia ID';

  @override
  String get applicationsSecretsTitle => 'Segreti e token';

  @override
  String get applicationsSecretsDescription =>
      'Conservale al sicuro. La rigenerazione interromperà le integrazioni esistenti.';

  @override
  String get applicationsClientSecret => 'Segreto client';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Rigenera';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Rigenerare il segreto del client?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Rigenerare il token del bot?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'La rigenerazione invaliderà il segreto attuale. Aggiorna qualsiasi codice che utilizza il vecchio valore.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'La rigenerazione invaliderà il token attuale. Aggiorna qualsiasi codice che usa il vecchio valore.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Segreto del client rigenerato. Aggiorna qualsiasi codice che utilizza il vecchio segreto.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bot rigenerato. Aggiorna qualsiasi codice che usa il vecchio token.';

  @override
  String get applicationsRegenerateFailed =>
      'Impossibile rigenerare il segreto';

  @override
  String get applicationsInfoTitle => 'Informazioni sull\'applicazione';

  @override
  String get applicationsInfoDescription =>
      'Impostazioni di base e URI di reindirizzamento consentiti.';

  @override
  String get applicationsPublicBot => 'Bot pubblico';

  @override
  String get applicationsPublicBotDescription =>
      'Consenti a chiunque di invitare questo bot nelle proprie community.';

  @override
  String get applicationsRequireCodeGrant =>
      'Richiedi il flusso OAuth2 con codice di autorizzazione';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Richiede un URI di reindirizzamento e un codice di autorizzazione quando si invita questo bot.';

  @override
  String get applicationsRedirectUris => 'URI di reindirizzamento';

  @override
  String get applicationsAddRedirect => 'Aggiungi reindirizzamento';

  @override
  String get applicationsDeleteRedirect => 'Elimina URI di reindirizzamento';

  @override
  String get applicationsBotProfileTitle => 'Profilo bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag e dettagli del profilo avanzati per il tuo bot.';

  @override
  String get applicationsBotAvatar => 'Avatar del bot';

  @override
  String get applicationsUsernameRequired => 'Nome utente obbligatorio';

  @override
  String get applicationsUsernameTooLong =>
      'Il nome utente deve contenere al massimo 32 caratteri';

  @override
  String get applicationsUsernameInvalid =>
      'Il nome utente può contenere solo lettere, numeri e trattini bassi';

  @override
  String get applicationsBotUsername => 'Nome utente bot';

  @override
  String get applicationsDiscriminator => 'Discriminatore';

  @override
  String get applicationsBotBio => 'Biografia del bot';

  @override
  String get applicationsBotBioHint =>
      'Un bot utile che fa cose straordinarie!';

  @override
  String get applicationsNoBotBanner => 'Nessun banner bot';

  @override
  String get applicationsFriendlyBot => 'Bot amico';

  @override
  String get applicationsFriendlyBotDescription =>
      'Consenti agli utenti di inviare richieste di amicizia a questo bot per l\'approvazione manuale.';

  @override
  String get applicationsManualFriendApproval =>
      'Richiedi approvazione manuale dell\'amicizia';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Le richieste di amicizia a questo bot richiedono l\'approvazione manuale.';

  @override
  String get applicationsOauthBuilderTitle => 'Generatore URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Crea un URL di autorizzazione con ambiti e permessi.';

  @override
  String get applicationsScopes => 'Ambiti di autorizzazione';

  @override
  String get applicationsRedirectUri => 'URI di reindirizzamento';

  @override
  String get applicationsSelectRedirectUri =>
      'Seleziona un URI di reindirizzamento';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'L\'URI di reindirizzamento è obbligatorio perché questo bot richiede la concessione del codice OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'L’URI di reindirizzamento è obbligatorio quando bot non è l’unico ambito di autorizzazione richiesto.';

  @override
  String get applicationsBotPermissions => 'Permessi bot';

  @override
  String get applicationsAuthorizeUrl => 'URL di autorizzazione';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Seleziona gli ambiti di autorizzazione (e l’URI di reindirizzamento, se richiesto)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Copia URL di autorizzazione';

  @override
  String get applicationsCopiedUrl => 'URL copiato negli appunti';

  @override
  String get applicationsDangerTitle => 'Zona pericolosa';

  @override
  String get applicationsDangerSubtitle =>
      'Questa azione non può essere annullata. La rimozione dell\'applicazione elimina anche il suo bot.';

  @override
  String get applicationsDangerHelper =>
      'Una volta eliminata, l\'applicazione e le sue credenziali vengono rimosse in modo permanente.';

  @override
  String get applicationsDelete => 'Elimina applicazione';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Vuoi davvero eliminare $name? Questa azione non può essere annullata. Tutti i dati associati, incluso l\'utente bot, verranno eliminati definitivamente.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Impossibile eliminare l\'applicazione';

  @override
  String get applicationsUpdated => 'Applicazione aggiornata';

  @override
  String get applicationsNoChanges => 'Nessuna modifica da salvare';

  @override
  String get applicationsSearchBots => 'Applicazioni e bot';

  @override
  String get applicationsSearchBotsDescription =>
      'Crea e gestisci applicazioni e bot per il tuo account';

  @override
  String get applicationsSearchInfoDescription =>
      'Modifica le impostazioni di base dell\'applicazione e gli URI di reindirizzamento';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Modifica l’avatar, il tag, la biografia, il banner e il comportamento delle richieste di amicizia del bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Crea un URL di autorizzazione con ambiti di autorizzazione, reindirizzamenti e permessi del bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Visualizza e rigenera i segreti del client e i token del bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bot';

  @override
  String get applicationsSearchDocumentation => 'Documentazione';

  @override
  String get blockedUsersTitle => 'Utenti bloccati';

  @override
  String get blockedUsersDescription =>
      'Gli utenti bloccati non possono inviarti richieste di amicizia o messaggi diretti.';

  @override
  String get blockedUsersEmptyTitle => 'Nessun utente bloccato';

  @override
  String get blockedUsersEmptyDescription => 'Non hai ancora bloccato nessuno.';

  @override
  String get blockedUsersLoadError =>
      'Impossibile caricare gli utenti bloccati';

  @override
  String get blockedUsersUnblock => 'Sblocca';

  @override
  String get blockedUsersUnblockTitle => 'Sblocca utente';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Sei sicuro di voler sbloccare $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Copia nome utente';

  @override
  String get blockedUsersCopyId => 'Copia ID utente';

  @override
  String get userProfileLoadError => 'Impossibile caricare il profilo';

  @override
  String get userProfileLoading => 'Caricamento profilo';

  @override
  String get userProfileRetry => 'Riprova';

  @override
  String get userProfileMessage => 'Messaggio';

  @override
  String get userProfileVoiceCall => 'Chiamata vocale';

  @override
  String get userProfileVideoCall => 'Videochiamata';

  @override
  String get userProfileEditProfile => 'Modifica profilo';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Staff di $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Team della community $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner di $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Cacciatore di bug di $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Abbonato a $premiumProductFullName dal $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary di $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Visionario $productName dal $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visionario #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Amici in comune ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Community in comune ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Amici in comune';

  @override
  String get userProfileMutualCommunitiesTitle => 'Community in comune';

  @override
  String get userProfileNoMutualFriends => 'Nessun amico in comune trovato.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nessuna community in comune trovata.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Soprannome: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Apri DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Hai bloccato $username. Non potrai inviare messaggi a meno che tu non lo sblocchi.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Sblocca';

  @override
  String get userProfileOpenDm => 'Apri DM';

  @override
  String get userProfileNoteTitle => 'Nota';

  @override
  String get userProfileNoteVisibility => '(visibile solo a te)';

  @override
  String get userProfileNoteSave => 'Salva';

  @override
  String get userProfileNoteDelete => 'Elimina';

  @override
  String get userProfileMemberSince => 'Membro dal';

  @override
  String get userProfileAboutMe => 'Su di me';

  @override
  String get userProfileRoles => 'Ruoli';

  @override
  String get memberRoleAdd => 'Aggiungi ruolo';

  @override
  String memberRoleRemove(String roleName) {
    return 'Rimuovi il ruolo $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Questo utente non ha ruoli in questa community.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ancora nessun ruolo. Aggiungi ruoli in $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Nessun ruolo disponibile';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Al momento non ci sono ruoli da assegnare in questa community, ma puoi crearne uno nuovo in $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Impostazioni community';

  @override
  String get guildSettingsRolesTab => 'Ruoli';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Ora locale';

  @override
  String get profileLocalTimeSettingsTitle => 'Ora locale del profilo';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Imposta il tuo fuso orario una sola volta: $productName manterrà aggiornato lo scostamento da UTC quando cambia l’ora legale. Gli altri possono vedere solo il tuo scostamento da UTC, non l’identificatore esatto del tuo fuso orario.';
  }

  @override
  String get profileLocalTimeEditButton => 'Modifica l\'ora locale del profilo';

  @override
  String get profileLocalTimeTimezoneLabel => 'Fuso orario';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Scegli il fuso orario che $productName utilizza per calcolare l\'offset UTC e visualizzare l\'ora locale nel tuo profilo.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Cerca fusi orari';

  @override
  String get profileLocalTimeNotSet => 'Non impostato';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Gli altri possono vedere solo il tuo scostamento attuale da UTC quando scegli di condividere l’ora locale del profilo. Non vedono l’identificatore esatto del tuo fuso orario, ad esempio $timezoneIdentifierExample. $productName memorizza quell’identificatore solo per aggiornare automaticamente lo scostamento quando cambia l’ora legale.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Tutti';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Consenti a chiunque possa visualizzare il tuo profilo completo di vedere la tua ora locale';

  @override
  String get profileLocalTimePrivacyFriends => 'Amici';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Consenti ai tuoi amici di vedere la tua ora locale';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Membri della community';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Consenti ai membri delle community di cui fai parte di vedere la tua ora locale';

  @override
  String get userProfileSameTimeAsYou => 'La tua stessa ora';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration avanti rispetto a te';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration indietro rispetto a te';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '1 ora',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Copia nome utente';

  @override
  String get userProfileCopyUserId => 'Copia ID utente';

  @override
  String get userProfileViewMainProfile => 'Visualizza profilo principale';

  @override
  String get userProfileViewCommunityProfile =>
      'Visualizza profilo della community';

  @override
  String get userProfileBlockUser => 'Blocca utente';

  @override
  String get userProfileUnblockUser => 'Sblocca utente';

  @override
  String get userProfileRemoveFriend => 'Rimuovi amico';

  @override
  String get userProfileBlockConfirmTitle => 'Blocca utente';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Sei sicuro di voler bloccare $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Sblocca utente';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Sei sicuro di voler sbloccare $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Rimuovi amico';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Sei sicuro di voler rimuovere $username come amico?';
  }

  @override
  String get userProfileFailedSaveNote => 'Impossibile salvare la nota';

  @override
  String get userProfileChangeNickname => 'Cambia soprannome';

  @override
  String get userProfileKick => 'Espelli';

  @override
  String get userProfileBan => 'Banna';

  @override
  String get userProfileTimeout => 'Metti in timeout';

  @override
  String get userProfileRemoveTimeout => 'Rimuovi timeout';

  @override
  String get userProfileTransferOwnership => 'Trasferisci proprietà';

  @override
  String get userProfileReportMessage => 'Segnala messaggio';

  @override
  String get userProfileReportUserProfile => 'Segnala profilo';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Espellere $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Sei sicuro di voler espellere $username? Potrà partecipare di nuovo con un nuovo invito.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Rimuovere il timeout?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Rimuovere il timeout consentirà a $username di inviare nuovamente messaggi, reagire e unirsi ai canali vocali.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Trasferire la proprietà?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Trasferire la proprietà di questa community a $username? Questa azione è irreversibile e perderai tutti i privilegi di proprietario.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Banna $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durata del ban';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Durata personalizzata (secondi)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Qualsiasi valore da $min a $max secondi';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Elimina cronologia messaggi';

  @override
  String get userProfileBanDeleteNone => 'Non eliminare nulla';

  @override
  String get userProfileBanDelete24h => 'Ultime 24 ore';

  @override
  String get userProfileBanDelete7d => 'Ultimi 7 giorni';

  @override
  String get userProfileBanReasonLabel => 'Motivo (facoltativo)';

  @override
  String get userProfileBanReasonHint => 'Inserisci un motivo per il ban';

  @override
  String get userProfileBanSubmit => 'Banna membro';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Metti in timeout $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Durata timeout';

  @override
  String get userProfileTimeoutSubmit => 'Metti in timeout membro';

  @override
  String get userProfileNicknameLabel => 'Soprannome';

  @override
  String get userProfileNicknameHint => 'Inserisci un nickname';

  @override
  String get userProfileNicknameSave => 'Salva';

  @override
  String userProfileKickSuccess(String username) {
    return '$username espulso';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username bannato';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Timeout per $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Timeout rimosso per $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Soprannome aggiornato';

  @override
  String get userProfileTransferSuccess => 'Proprietà trasferita';

  @override
  String get durationPermanent => 'Permanente';

  @override
  String get duration60Seconds => '60 secondi';

  @override
  String get duration5Minutes => '5 minuti';

  @override
  String get duration10Minutes => '10 minuti';

  @override
  String get duration1Hour => '1 ora';

  @override
  String get duration12Hours => '12 ore';

  @override
  String get duration1Day => '1 giorno';

  @override
  String get duration3Days => '3 giorni';

  @override
  String get duration5Days => '5 giorni';

  @override
  String get duration1Week => '1 settimana';

  @override
  String get duration2Weeks => '2 settimane';

  @override
  String get duration1Month => '1 mese';

  @override
  String get durationCustom => 'Personalizzato…';

  @override
  String typingIndicatorOne(String name) {
    return 'Sta scrivendo $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Stanno scrivendo $name1 e $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Stanno scrivendo $name1, $name2 e $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Diversi utenti stanno scrivendo...';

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
      'Un gruppo di guerrieri della tastiera si sta radunando...';

  @override
  String get typingIndicatorSymphony =>
      'È in corso una sinfonia di tasti che cliccano...';

  @override
  String get typingIndicatorFiesta =>
      'Qui è in corso una vera e propria festa di scrittura';

  @override
  String get typingIndicatorApocalypse =>
      'Whoa, è un\'apocalisse di digitazione';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Ciao $username, benvenuto!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Benvenuto, $username! Mettiti comodo.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Ciao, $username! Lieti di averti qui.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Ciao, $username! Entra pure quando vuoi.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Ciao $username, che bello vederti qui!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Ciao, $username! Spero ti trovi bene.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Ciao, $username, benvenuto!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Benvenuto, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Benvenuto, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Benvenuto, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Benvenuto, $username! Siamo felici che tu sia qui.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Benvenuto, $username! Speriamo che ti diverta qui.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Benvenuto, $username! La tua prossima conversazione inizia qui.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Benvenuto, $username. Siamo felici di averti qui.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Ciao $username! Benvenuto.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Eccoti, $username! È bello averti con noi.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Sei arrivato, $username! Iniziamo.';
  }

  @override
  String get relativeTimeShortNow => 'ora';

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
      other: '${count}m',
      one: '1m',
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
  String get linkedDevicesTitle => 'I miei dispositivi';

  @override
  String get linkedDevicesDescription =>
      'Vedi tutti i dispositivi attualmente connessi al tuo account. Revoca le sessioni che non riconosci.';

  @override
  String get linkedDevicesCurrentDevice => 'Dispositivo attuale';

  @override
  String get linkedDevicesOtherDevices => 'Altri dispositivi';

  @override
  String get linkedDevicesEnterSelection => 'Entra in modalità selezione';

  @override
  String get linkedDevicesExitSelection => 'Esci dalla modalità selezione';

  @override
  String get linkedDevicesSelectAll => 'Seleziona tutto';

  @override
  String get linkedDevicesClearSelection => 'Deseleziona';

  @override
  String get linkedDevicesRevokeTooltip => 'Revoca l’accesso del dispositivo';

  @override
  String get linkedDevicesSignOutAll => 'Esci da tutti gli altri dispositivi';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Disconnetti $count dispositivi',
      one: 'Disconnetti 1 dispositivo',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Disconnetti $count dispositivi',
      one: 'Disconnetti 1 dispositivo',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Esci da tutti gli altri dispositivi';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Questo disconnetterà i dispositivi selezionati dal tuo account. Dovrai accedere di nuovo su quei dispositivi.',
      one:
          'Questo disconnetterà il dispositivo selezionato dal tuo account. Dovrai accedere di nuovo su quel dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Questo disconnetterà i dispositivi selezionati dal tuo account. Dovrai accedere di nuovo su quei dispositivi.';

  @override
  String get linkedDevicesSignOutConfirm => 'Continua';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Dovrai accedere di nuovo su tutti i dispositivi disconnessi';

  @override
  String get linkedDevicesLoadErrorTitle => 'Errore di rete';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Stiamo riscontrando problemi di connessione al continuum spazio-temporale. Controlla la tua connessione e riprova.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dispositivi revocati',
      one: 'Dispositivo revocato',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Impossibile disconnettere. Riprova.';

  @override
  String get linkedDevicesUnknownOs => 'OS sconosciuto';

  @override
  String get linkedDevicesUnknownPlatform => 'Piattaforma sconosciuta';

  @override
  String get linkedDevicesViewDetails => 'Visualizza dettagli';

  @override
  String get linkedDevicesDetailsTitle => 'Dettagli del dispositivo';

  @override
  String get linkedDevicesDetailsDevice => 'Dispositivo';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Posizione';

  @override
  String get linkedDevicesDetailsIp => 'Indirizzo IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Ultimo utilizzo';

  @override
  String get linkedDevicesCurrentSession => 'Sessione corrente';

  @override
  String get linkedDevicesUnknown => 'Sconosciuto';

  @override
  String get slowmodeStatusEnabled => 'Modalità lenta abilitata';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Modalità lenta attiva ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'La modalità lenta è impostata a $durationLabel, ma sei immune.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'La modalità lenta è impostata a $durationLabel. Attendi prima di inviare un altro messaggio.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'La modalità lenta è impostata a $durationLabel per questo canale.';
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
      'Non puoi inviare messaggi in questo canale.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Annunci di sistema dallo staff di $productName. Non puoi rispondere qui.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'La messaggistica è temporaneamente in pausa in questa community.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Sei in timeout. Messaggi, reazioni e chiamate vocali sono in pausa fino alla scadenza del timeout.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Devi completare la registrazione del tuo account per inviare messaggi in questa community.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Devi verificare la tua email per inviare messaggi in questa community.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Il tuo account è troppo nuovo per inviare messaggi in questa community.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Non fai parte di questa community da abbastanza tempo per inviare messaggi.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Verifica email';

  @override
  String get accountLimitedNotice =>
      'L\'invio di messaggi è in pausa sul tuo account. Controlla la tua email per completare un passaggio veloce e continuare.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Il mio SMS non è arrivato';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Scrivi a $supportEmail e una persona controllerà il tuo account. Puoi anche rispondere all\'email che ti abbiamo inviato.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Paese in cui ti trovi';

  @override
  String get messagingPausedHelpCopyDetails => 'Copia i dettagli';

  @override
  String get messagingPausedHelpEmailSupport => 'Scrivi al supporto';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID account: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nome utente: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Account creato: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Paese: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Questi file sono troppo grandi per essere inviati insieme';

  @override
  String get chatAttachmentDropToUpload => 'Trascina i file per caricarli';

  @override
  String get chatAttachmentDropToSend => 'Trascina i file per inviarli ora';

  @override
  String get voiceMessageTitle => 'Messaggio vocale';

  @override
  String get voiceMessageHoldHint =>
      'Tieni premuto per registrare. Trascina nel cestino per eliminare, scorri verso l\'alto per bloccare o rilascia per inviare.';

  @override
  String get voiceMessageDiscard => 'Elimina messaggio vocale';

  @override
  String get voiceMessageSend => 'Invia messaggio vocale';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Impossibile avviare la registrazione. Consenti l\'accesso al microfono.';

  @override
  String get voiceMessageMicInUse =>
      'Lascia la chiamata vocale per registrare un messaggio vocale.';

  @override
  String get voiceMessageRecordingFailed =>
      'Registrazione non riuscita. Riprova.';

  @override
  String get voiceMessageSendFailed =>
      'Impossibile inviare il messaggio vocale. Riprova.';

  @override
  String get voiceMessagePlay => 'Riproduci';

  @override
  String get voiceMessagePause => 'Pausa';

  @override
  String get voiceMessageSeekForward => 'Avanza';

  @override
  String get voiceMessageSeekBackward => 'Riavvolgi';

  @override
  String get chatAttachmentEditTitle => 'Modifica allegato';

  @override
  String get chatAttachmentFilenameLabel => 'Nome file';

  @override
  String get chatAttachmentDescriptionLabel => 'Descrizione';

  @override
  String get chatAttachmentDescriptionHint => 'Testo alternativo opzionale';

  @override
  String get chatAttachmentSpoilerLabel => 'Segna come spoiler';

  @override
  String get chatAttachmentRemove => 'Rimuovi allegato';

  @override
  String get chatAttachmentDownload => 'Scarica';

  @override
  String get chatAttachmentDownloadedToast => 'Salvataggio in foto';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Impossibile scaricare l\'allegato';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName ha bisogno di accedere alla tua libreria foto per salvare questo allegato.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Allegato scaduto';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Espandi ($count righe)',
      one: 'Espandi ($count riga)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riduci ($count righe)',
      one: 'Riduci ($count riga)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Espandi ($count righe)',
      one: 'Espandi ($count riga)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprimi ($count righe)',
      one: 'Comprimi ($count riga)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count righe rimaste)',
      one: '... ($count riga rimasta)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count righe rimaste)',
      one: '... ($count riga rimasta)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Visualizza file completo';

  @override
  String get chatTextualPreviewChangeLanguage => 'Cambia lingua';

  @override
  String get chatTextualPreviewSearchLanguage => 'Cerca lingua…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Evidenziazione sintassi';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Nessun risultato trovato';

  @override
  String get chatTextualPreviewMoreOptions => 'Altre opzioni';

  @override
  String get chatTextualPreviewWrapText => 'Testo a capo';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Il file è troppo grande per l\'anteprima in linea (limite $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Impossibile caricare l\'anteprima.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Testo normale';

  @override
  String get chatTextualPreviewCopy => 'Copia';

  @override
  String get chatAttachmentSourceGallery => 'Galleria';

  @override
  String get chatAttachmentSourceCamera => 'Fotocamera';

  @override
  String get chatAttachmentSourceBrowse => 'Sfoglia file';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Mostra spoiler';

  @override
  String get matureMediaRevealButton => 'Mostra';

  @override
  String get matureMediaRevealLabel =>
      'Mostra contenuti multimediali sensibili';

  @override
  String get matureMediaAppLockedLabel =>
      'I contenuti multimediali sensibili sono nascosti su iPhone e iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'I contenuti multimediali sensibili sono nascosti per il tuo account.';

  @override
  String get matureContentTitle => 'Contenuti per adulti';

  @override
  String get matureCommunityTitle => 'Community per adulti';

  @override
  String get matureCategoryTitle => 'Categoria per adulti';

  @override
  String get matureChannelTitle => 'Canale per adulti';

  @override
  String get communityContentWarningTitle =>
      'Avviso sui contenuti della community';

  @override
  String get categoryContentWarningTitle =>
      'Avviso sui contenuti della categoria';

  @override
  String get channelContentWarningTitle => 'Avviso sui contenuti del canale';

  @override
  String get defaultContentWarningBody => 'Contenuto sensibile.';

  @override
  String get matureCommunityBody =>
      'Questa community è contrassegnata per contenuti per adulti e potrebbe contenere materiale non adatto ad alcuni utenti.';

  @override
  String get matureCategoryBody =>
      'Questa categoria è contrassegnata per contenuti per adulti e potrebbe contenere materiale non adatto ad alcuni utenti.';

  @override
  String get matureChannelBody =>
      'Questo canale è contrassegnato per contenuti per adulti e potrebbe contenere materiale non adatto ad alcuni utenti.';

  @override
  String get matureVoiceChannelBody =>
      'Questo canale vocale è contrassegnato per contenuti per adulti e potrebbe contenere materiale non adatto ad alcuni utenti.';

  @override
  String get matureLinkChannelBody =>
      'Questo canale link è contrassegnato per contenuti per adulti e potrebbe aprire materiale non adatto ad alcuni utenti.';

  @override
  String get matureCommunityUnavailableBody =>
      'Questa community per adulti non è disponibile per il tuo account.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Questa categoria per adulti non è disponibile per il tuo account.';

  @override
  String get matureChannelUnavailableBody =>
      'Questo canale per adulti non è disponibile per il tuo account.';

  @override
  String get matureContentAppLockedBody =>
      'I contenuti 18+ sono disattivati su iPhone e iPad. Per vedere qui le community e i canali contrassegnati come 18+, apri Fluxer sul web o su desktop, vai su \"Privacy\" nelle impostazioni e attiva \"Consenti contenuti 18+ su iPhone e iPad\".';

  @override
  String get matureMessageHiddenPreview => 'Messaggio in un canale 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer non è disponibile per questo account';

  @override
  String get ageRangeUnderMinimumBody =>
      'La fascia d\'età condivisa dal tuo Apple Account è inferiore a 13 anni. Fluxer è solo per persone dai 13 anni in su.';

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
  String get matureContentProceedButton => 'Continua';

  @override
  String get matureContentUnderstandButton => 'Ho capito';

  @override
  String get matureContentOpenLinkButton => 'Apri link';

  @override
  String get sensitiveContentFriendDmLabel => 'Messaggi diretti dagli amici';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Messaggi diretti da altri';

  @override
  String get sensitiveContentGuildLabel =>
      'Messaggi nei canali della community';

  @override
  String get sensitiveContentFilterShow => 'Mostra';

  @override
  String get sensitiveContentFilterBlur => 'Sfoca';

  @override
  String get sensitiveContentFilterBlock => 'Blocca';

  @override
  String get sensitiveContentResetButton => 'Reimposta';

  @override
  String get sensitiveContentSaveButton => 'Salva';

  @override
  String get sensitiveContentAppLockedHint =>
      'Per scegliere \"Mostra\" qui, apri Fluxer sul web o su desktop, vai su \"Privacy\" nelle impostazioni e attiva \"Consenti contenuti 18+ su iPhone e iPad\".';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return 'Caricamento di $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Scade il $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Scade tra il $start e il $end';
  }

  @override
  String get connectionsTitle => 'Connessioni';

  @override
  String connectionsDescription(String productName) {
    return 'Collega account esterni e domini al tuo profilo $productName. Le connessioni verificate verranno visualizzate sul tuo profilo.';
  }

  @override
  String get connectionsEmptyTitle => 'Nessuna connessione ancora';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Collega il tuo account Bluesky o verifica la proprietà del dominio per visualizzarli sul tuo profilo.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifica la proprietà del dominio per visualizzarla sul tuo profilo.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Dominio';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Aggiungi connessione Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Aggiungi connessione dominio';

  @override
  String get connectionEdit => 'Modifica';

  @override
  String get connectionRemove => 'Rimuovi';

  @override
  String get connectionVerifiedLabel => 'Connessione verificata.';

  @override
  String get connectionUnverifiedLabel =>
      'Questa connessione non è stata verificata.';

  @override
  String get connectionAddTitle => 'Aggiungi connessione';

  @override
  String get connectionTypeLabel => 'Tipo di connessione';

  @override
  String get connectionHandleLabel => 'Nome utente';

  @override
  String get connectionDomainLabel => 'Dominio';

  @override
  String get connectionHandlePlaceholder => 'nomeutente.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Hai già questa connessione.';

  @override
  String get connectionConnectBluesky => 'Connettiti con Bluesky';

  @override
  String get connectionContinue => 'Continua';

  @override
  String get connectionVerifyTitle => 'Verifica connessione';

  @override
  String get connectionVerifyInstructions =>
      'Usa il record qui sotto per dimostrare la proprietà del dominio.';

  @override
  String get connectionDnsRecordTitle => 'Record DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Valore';

  @override
  String get connectionCopyHost => 'Copia host';

  @override
  String get connectionCopyValue => 'Copia valore';

  @override
  String get connectionCopied => 'Copiato!';

  @override
  String get connectionTokenFileTitle =>
      'Rendi disponibile il file del token sul server';

  @override
  String get connectionTokenFileDescription =>
      'Scarica **fluxer-verification** e inseriscilo nella tua cartella **.well-known** in modo che possiamo convalidare il dominio.';

  @override
  String get connectionTokenFileDownload => 'Scarica fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Il file contiene il token di verifica che recupereremo da **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Salva fluxer-verification';

  @override
  String get connectionVerifyButton => 'Verifica';

  @override
  String get connectionBack => 'Indietro';

  @override
  String get connectionEditTitle => 'Modifica connessione';

  @override
  String get connectionEditDescription =>
      'Scegli chi può vedere questa connessione sul tuo profilo.';

  @override
  String get connectionVisibilityEveryone => 'Tutti';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Consenti a tutti di vedere questa connessione sul tuo profilo';

  @override
  String get connectionVisibilityFriends => 'Amici';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Consenti ai tuoi amici di vedere questa connessione';

  @override
  String get connectionVisibilityCommunityMembers => 'Membri della community';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Consenti ai membri delle community di cui fai parte di vedere questa connessione';

  @override
  String get connectionRemoveTitle => 'Rimuovi connessione';

  @override
  String get connectionRemoveDescription =>
      'Sei sicuro di voler rimuovere questa connessione? Questa azione non può essere annullata.';

  @override
  String get connectionRemoveConfirm => 'Rimuovi';

  @override
  String get connectionsLoadError => 'Impossibile caricare le connessioni';

  @override
  String get connectionsReorderError => 'Impossibile aggiornare l\'ordine';

  @override
  String get connectionInitiateFailed =>
      'Impossibile avviare la verifica. Riprova.';

  @override
  String get connectionVerifyFailed =>
      'Impossibile verificare. Controlla il tuo record DNS e riprova.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Impossibile avviare l\'autorizzazione Bluesky.';

  @override
  String get connectionUpdateFailed => 'Impossibile aggiornare la connessione';

  @override
  String get connectionRemoveFailed => 'Impossibile rimuovere la connessione';

  @override
  String get connectionTokenSavedToast => 'Salvato fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Impossibile salvare il file';

  @override
  String get connectionEnterHandle => 'Inserisci un handle Bluesky.';

  @override
  String get connectionEnterDomain => 'Inserisci un dominio.';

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
      'Scegli tra aspetto di sistema, scuro, carbone o chiaro.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Gamma dinamica elevata';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Controlla come le immagini HDR vengono visualizzate sui monitor compatibili con HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Gamma dinamica completa';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Visualizza le immagini HDR con la massima luminosità e gamma di colori.';

  @override
  String get lookAndFeelHdrStandardName => 'Gamma standard';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Mappa le immagini HDR all\'intervallo standard, riducendo la luminosità di picco.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'Modalità display HDR';

  @override
  String get lookAndFeelThemeDark => 'Tema scuro';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tema scuro (legacy)';

  @override
  String get lookAndFeelThemeCoal => 'Tema carbone';

  @override
  String get lookAndFeelThemeLight => 'Tema chiaro';

  @override
  String get lookAndFeelThemeSystem => 'Tema di sistema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sincronizza tema su tutti i dispositivi';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Quando abilitata, le modifiche al tema verranno sincronizzate su tutti i tuoi dispositivi. Quando disabilitata, questo dispositivo utilizzerà la propria impostazione del tema.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Il tema di sistema disabilita automaticamente la sincronizzazione per monitorare le preferenze del tuo sistema su questo dispositivo.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Impossibile sincronizzare il tema con il tuo account. Riprova.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Colori del tema';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Personalizza i singoli colori del tema su questo dispositivo.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Modifica di $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sincronizzazione con Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Usa i colori di Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Quando è attivo, le modifiche ai colori fatte in Theme Studio su desktop si applicano a questo dispositivo. Quando è disattivato, questo dispositivo mantiene i propri colori.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Invia le modifiche ai colori a Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Quando è attivo, i colori che modifichi qui vengono sincronizzati con Theme Studio sugli altri tuoi dispositivi. Quando è disattivato, Theme Studio su desktop mantiene i propri colori.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Le modifiche ai colori fatte in Theme Studio su desktop non verranno applicate a questo dispositivo.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Colori principali';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Se hai impostato uno sfondo per la chat, non vedrai questo colore.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Ripristina tutti i colori di $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Ripristinare i colori del tema?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Questo rimuove le personalizzazioni dei colori di $mode su questo dispositivo.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marchio e pulsanti';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat e messaggi';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Barre laterali e navigazione';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Testo';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Intestazioni';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Stato';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Contenuti incorporati e menzioni';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Accenti e avvisi';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Superfici e controlli';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Dimensione carattere chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Regola la dimensione del carattere nell\'area chat.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Dimensione carattere chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Livello zoom app';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Regola il livello di zoom dell\'applicazione.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Sfondo chat';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Scegli uno sfondo per la chat. Rimane su questo dispositivo.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Questa impostazione rimane su questo dispositivo';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Lo sfondo della chat viene salvato solo su questo dispositivo e non viene sincronizzato con altri dispositivi.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Predefinito';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Immagine personalizzata';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Campo stellare';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Colore $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradiente $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Sfondo attenuato';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Impossibile impostare questa immagine come sfondo.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Messaggi';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Scegli come visualizzare i messaggi nelle chat.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Spaziatura tra i gruppi di messaggi';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Modalità di visualizzazione messaggi';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Ampia';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Layout spazioso con chiara separazione visiva tra i messaggi.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Compatta';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Massimizza i messaggi visibili con una spaziatura minima.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Nascondi avatar utente';

  @override
  String get lookAndFeelInterfaceTitle => 'Interfaccia';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Personalizza elementi e comportamenti dell\'interfaccia.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indicatori di digitazione nell\'elenco canali';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Scegli come appaiono gli indicatori di digitazione nell\'elenco canali quando qualcuno sta digitando in un canale.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indicatore di digitazione + avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Mostra l\'indicatore di digitazione con gli avatar degli utenti nell\'elenco dei canali';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Solo indicatore di digitazione';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Mostra solo l\'indicatore di digitazione, senza avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Nascosto';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Non mostrare gli indicatori di digitazione nell\'elenco dei canali';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Mostra digitazione sul canale selezionato';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Quando disabilitato (predefinito), gli indicatori di digitazione non appariranno sul canale che stai visualizzando.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'generale';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Suggerimenti tastiera';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Controlla se i suggerimenti delle scorciatoie da tastiera appaiono nei tooltip.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Nascondi suggerimenti tastiera nei tooltip';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Quando abilitato, i badge delle scorciatoie vengono nascosti nei popup dei tooltip.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Barra laterale community';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configura come la barra laterale della community visualizza i messaggi diretti.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count community non sono temporaneamente disponibili a causa di un malfunzionamento del condensatore di flusso.',
      one:
          '1 community non è temporaneamente disponibile a causa di un malfunzionamento del condensatore di flusso.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Community temporaneamente non disponibile';

  @override
  String get guildUnavailableDescription =>
      'Qualcosa è andato storto. Ci stiamo lavorando.';

  @override
  String get guildNotFoundTitle =>
      'Questa non è la community che stai cercando.';

  @override
  String get guildNotFoundDescription =>
      'La community che cerchi potrebbe essere stata eliminata o potresti non avere accesso.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName è attualmente accessibile solo ai membri dello staff di $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'temporaneamente non disponibile';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Comprimi DM in cartella';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Quando abilitato, i DM non letti nella barra laterale della community vengono compressi in una cartella sul pulsante $productName. Fai clic sul pulsante $productName mentre sei nella pagina DM per espandere o comprimere la cartella.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Apri le community sull\'ultimo canale';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Toccando una community vai direttamente all\'ultimo canale che hai visualizzato lì. Scorri verso destra per vedere l\'elenco dei canali.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Elenco canali';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Controlla il comportamento dell\'indicatore dei messaggi non letti per i canali silenziati negli elenchi dei canali.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Mostra indicatore messaggi non letti nei canali silenziati';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Quando abilitato, i canali con notifiche disattivate mostrano un indicatore di non letti sbiadito sul lato sinistro. Le menzioni appaiono comunque indipendentemente da questa impostazione.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Attivi ora';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Controlla come Attivi ora viene visualizzato nell\'app.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Mostra \"Attivi ora\" nella schermata Home';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Mostra \"Attivi ora\" nella schermata Home per vedere gli amici attivi nelle chat vocali. Vedrai un\'anteprima, il contesto del canale, chi è già presente e un modo rapido per unirti.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite channels';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Controlla la visibilità dei preferiti in tutta l\'app.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Quando abilitato, puoi aggiungere canali ai preferiti e appariranno nella sezione Preferiti. Quando disabilitato, tutti gli elementi dell\'interfaccia relativi ai preferiti (pulsanti, voci di menu) saranno nascosti. I tuoi preferiti esistenti verranno conservati.';

  @override
  String get favoritesEmptyTitle => 'No favorite channels yet';

  @override
  String get favoritesEmptyDescription =>
      'Aggiungi canali ai preferiti dalla barra del titolo per tenerli qui.';

  @override
  String get favoritesWelcomeTitle => 'Welcome to Favorite channels';

  @override
  String get favoritesWelcomeDescription =>
      'Il tuo spazio personale per accedere rapidamente a canali, messaggi diretti e gruppi preferiti. Premi la stella su qualsiasi canale per aggiungerlo qui.';

  @override
  String get favoritesWelcomeTip =>
      'Non fa per te? Puoi disattivarlo in qualsiasi momento.';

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
  String get favoritesCreateCategory => 'Crea categoria';

  @override
  String get favoritesCategoryNameLabel => 'Nome categoria';

  @override
  String get favoritesHideMutedChannels => 'Nascondi canali silenziati';

  @override
  String get favoritesShowMutedChannels => 'Mostra canali silenziati';

  @override
  String get favoritesSetNickname => 'Imposta nickname';

  @override
  String get favoritesNicknameLabel => 'Soprannome';

  @override
  String get favoritesSaveNickname => 'Salva nickname';

  @override
  String get favoritesMoveToCategory => 'Sposta nella categoria';

  @override
  String get favoritesUncategorized => 'Senza categoria';

  @override
  String get favoritesOtherCategory => 'Altro';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get favoritesHideConfirmTitle => 'Hide Favorite channels';

  @override
  String get favoritesHideConfirmDescription =>
      'Questo nasconderà tutti gli elementi dell\'interfaccia utente relativi ai preferiti, inclusi pulsanti e voci di menu. I tuoi preferiti esistenti verranno conservati e potranno essere riattivati in qualsiasi momento da Impostazioni > Avanzate > Aspetto.';

  @override
  String get favoritesDirectMessageSubtitle => 'Messaggio diretto';

  @override
  String get messagesMediaDisplayGroupTitle => 'Visualizzazione';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Controlla come vengono visualizzati messaggi, media e altri contenuti.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Personalizza le preferenze sulle dimensioni dei media e i pulsanti.';

  @override
  String get messagesMediaInputGroupTitle => 'Scrittura';

  @override
  String get messagesMediaInputGroupDescription =>
      'Personalizza le impostazioni di input dei messaggi.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Barra laterale';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configura come viene visualizzata la barra laterale della community.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Nascondi i canali silenziati per impostazione predefinita';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Nascondi automaticamente i canali con audio disattivato nella barra laterale quando ti unisci a nuove community';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Nascondere i canali silenziati per impostazione predefinita?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Le nuove community a cui ti unisci avranno automaticamente i canali silenziati nascosti. Vuoi applicare questa impostazione anche a tutte le tue community esistenti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Smettere di nascondere i canali silenziati per impostazione predefinita?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Le nuove community a cui ti unisci non avranno più i canali silenziati nascosti automaticamente. Vuoi mostrare i canali silenziati anche in tutte le tue community esistenti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Applica a tutte le community';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Mostra in tutte le community';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Solo nuove community';

  @override
  String get messagesMediaDisplaySectionTitle => 'Visualizzazione media';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Controlla come vengono visualizzati immagini, video e altri media. Tutti i media vengono ridimensionati e convertiti. File estremamente grandi che non possono essere compressi in un\'anteprima non verranno incorporati indipendentemente da queste impostazioni.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Quando pubblicati come link nella chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Quando caricato direttamente su $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Anteprime link';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Controlla come vengono visualizzate le anteprime dei link ai siti web nella chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Mostra contenuti incorporati e anteprime dei link ai siti web';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reazioni';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Configura le reazioni emoji ai messaggi';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Mostra reazioni emoji sui messaggi';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Contenuto spoiler';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Controlla come viene visualizzato il contenuto spoiler';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Mostra contenuto spoiler';

  @override
  String get messagesMediaSpoilersOnClickName => 'Al clic';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Mostra contenuto spoiler al clic';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'Nei canali che modero';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Mostra sempre il contenuto spoiler nei canali in cui hai il permesso \"Gestisci messaggi\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Sempre';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Mostra sempre i contenuti spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Preferenze dimensioni media';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Personalizza la dimensione massima di visualizzazione per i media incorporati e allegati. Dimensioni più piccole utilizzano meno spazio sullo schermo, mentre dimensioni più grandi mostrano più dettagli.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media da link (embed)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Allegati caricati';

  @override
  String get messagesMediaSizeCompactName => 'Compatto (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Dimensioni media più piccole';

  @override
  String get messagesMediaSizeComfortableName => 'Comodo (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Dimensioni media più grandi con maggiori dettagli';

  @override
  String get messagesMediaGifsSectionTitle => 'Comportamento GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Controlla come le GIF vengono inserite nella chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Invia automaticamente le GIF quando selezionate';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Caricamenti fotocamera';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Scegli se le foto e i video acquisiti con la fotocamera dell\'app vengono conservati sul tuo dispositivo';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Salva sul dispositivo';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Completamento automatico espressioni (completamento automatico con due punti)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Controlla cosa appare nel completamento automatico delle espressioni quando digiti i due punti. Personalizza quali suggerimenti vengono visualizzati per adattarli alle tue preferenze.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Mostra le emoji predefinite nel completamento automatico delle espressioni';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Mostra emoji personalizzate nel completamento automatico delle espressioni';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Mostra gli sticker nel completamento automatico delle espressioni';

  @override
  String get accessibilitySaturationTitle => 'Saturazione';

  @override
  String get accessibilityVisualGroupTitle => 'Visivo';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Sottolinea sempre i link';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Mostra testo alternativo sulle immagini';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Visualizza il testo alternativo sotto le immagini, quando disponibile.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Attenua il testo barrato';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Anteprime messaggi DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Modalità di anteprima dei messaggi nei DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tutti i messaggi';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Mostra anteprime dei messaggi per tutte le conversazioni DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => 'Solo DM non letti';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Mostra anteprime messaggi solo per i DM con messaggi non letti';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Nessuno';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Non mostrare le anteprime dei messaggi nell\'elenco DM';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Lettore schermo';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Controlla come $productName funziona con gli screen reader.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Annuncia nuovi messaggi';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Consenti ai lettori schermo di annunciare i nuovi messaggi non appena arrivano nel canale aperto. I suoni di notifica non saranno influenzati.';

  @override
  String get accessibilityTtsGroupTitle => 'Sintesi vocale';

  @override
  String get accessibilityTtsGroupDescription =>
      'Scegli una velocità per il testo parlato.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Velocità di riproduzione vocale';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Riproduci esempio';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Campione di silenzio';

  @override
  String get accessibilityPreviewButtonLabel => 'Pulsante di anteprima';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Ecco come appaiono i link: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Utente di anteprima';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastiera';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Mostra l\'anello di messa a fuoco nel campo di testo della chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Il tasto Esc esce dalla modalità tastiera';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Mostra scorciatoie menu contestuale';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Chiedi conferma prima di avviare chiamate';

  @override
  String get accessibilityAnimationGroupTitle => 'Animazione';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'La riduzione del movimento è attiva, quindi le animazioni dei contenuti sono in pausa per impostazione predefinita. Puoi comunque riattivarle per riprodurle.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Riproduci emoji animate';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Riproduci automaticamente le GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Riproduci automaticamente le GIF quando $productName è in primo piano';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Riproduzione nonostante il movimento ridotto.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'In pausa per la riduzione del movimento. Attiva per mantenere la riproduzione delle emoji animate.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'In pausa per la riduzione del movimento. Attiva per riprodurre le GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animazioni sticker';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferenze animazione sticker';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Anima sempre';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Gli sticker saranno sempre animati';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Anima all\'interazione';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Gli sticker si animeranno quando li tocchi';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Gli sticker si animeranno quando ci passi sopra o interagisci con essi';

  @override
  String get accessibilityStickerNeverAnimateName => 'Non animare mai';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Gli sticker non verranno mai animati';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Sempre animato nonostante il movimento ridotto.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'La riduzione del movimento limita l\'animazione degli adesivi all\'interazione. Scegli \"Anima sempre\" per ignorare l\'impostazione.';

  @override
  String get accessibilityMotionGroupTitle => 'Movimento';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sincronizza le impostazioni di riduzione del movimento con il sistema';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Usa la preferenza di movimento ridotto del sistema di questo dispositivo, oppure personalizzala qui sotto.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Riduci movimento';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Stay fully interactive when unfocused';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Keep hover effects and message action buttons working while the window is unfocused.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Disattiva animazioni e transizioni. Attualmente controllato dalle impostazioni di sistema.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Disattiva animazioni e transizioni in tutta l\'app.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Le emoji animate, le GIF e gli sticker restano sotto il tuo controllo nella scheda Animazione.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Avviare la chiamata?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Sei sicuro di voler avviare questa chiamata?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Avvia chiamata';

  @override
  String get accessibilityTtsSampleDescription =>
      'Ascolta la frase di esempio pronunciata alla velocità scelta.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, vengo dal futuro. Sono qui grazie a una macchina del tempo che hai inventato tu. Ora ho bisogno del tuo aiuto per tornare nel 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'La sintesi vocale non è disponibile su questo dispositivo.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Riproduzione vocale non riuscita. Riprova o verifica che l’uscita audio funzioni.';

  @override
  String get ttsSubstitutionUnknownUser => 'utente sconosciuto';

  @override
  String get ttsSubstitutionUnknownRole => 'ruolo sconosciuto';

  @override
  String get ttsSubstitutionUnknownChannel => 'canale sconosciuto';

  @override
  String get ttsSubstitutionCodeBlock => 'blocco di codice';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '/$commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName ha detto: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'In risposta a $replyAuthorName, $authorName ha detto: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName di $description';
  }

  @override
  String get ttsSentSticker => 'ha inviato uno sticker';

  @override
  String get ttsSentAttachment => 'ha inviato un allegato';

  @override
  String ttsSentAttachments(int count) {
    return 'inviato $count allegati';
  }

  @override
  String get ttsSentEmbed => 'ha inviato un embed';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author ha inviato $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Ha inviato un allegato';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username ha fissato un messaggio in questo canale.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username ha aggiunto $userName al gruppo.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username ha aggiunto qualcuno al gruppo.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username ha abbandonato il gruppo.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username ha rimosso $userName dal gruppo.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username ha rimosso qualcuno dal gruppo.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username ha cambiato il nome del canale in $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username ha cambiato il nome del canale.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username ha cambiato l\'icona del canale.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username ha avviato una chiamata.';
  }

  @override
  String get systemCallJoinTheCall => 'Partecipa alla chiamata';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username ha avviato una chiamata durata $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Hai perso una chiamata da $username durata $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Hai perso una chiamata da $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'pochi secondi';

  @override
  String get systemCallDurationMinute => 'un minuto';

  @override
  String get systemCallDurationOneYear => '1 anno';

  @override
  String get systemCallDurationOneMonth => '1 mese';

  @override
  String get systemCallDurationOneWeek => '1 settimana';

  @override
  String get systemCallDurationOneDay => '1 giorno';

  @override
  String get systemCallDurationOneHour => '1 ora';

  @override
  String systemCallDurationYears(int count) {
    return '$count anni';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count mesi';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count settimane';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count giorni';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ore';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minuti';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Aggiorna $productName per visualizzare questo messaggio.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Conferma connessione vocale';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sei già connesso a questo canale vocale da $count altri dispositivi. Cosa desideri fare?',
      one:
          'Sei già connesso a questo canale vocale da 1 altro dispositivo. Cosa desideri fare?',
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
  String get voiceConnectionConfirmSwitch => 'Passa a questo dispositivo';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Partecipa (mantieni le altre connessioni)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Non fare nulla, non voglio partecipare';

  @override
  String get voiceJoinFailedTitle =>
      'Impossibile partecipare alla chiamata vocale';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Impossibile disconnettere gli altri dispositivi. Riprova tra un momento.';

  @override
  String get voiceChannelJoin => 'Partecipa al canale vocale';

  @override
  String get voiceCallJoin => 'Partecipa alla chiamata';

  @override
  String get voiceChannelJoinConnect => 'Connettiti alla chat vocale';

  @override
  String get voiceChannelNoConnectPermission =>
      'Non hai il permesso di unirti a questo canale vocale';

  @override
  String get voiceChannelE2eeEncrypted =>
      'I contenuti del microfono, della fotocamera e della condivisione schermo sono crittografati end-to-end.';

  @override
  String get voiceCallE2eeEncrypted =>
      'I contenuti del microfono, della fotocamera e della condivisione schermo sono crittografati end-to-end.';

  @override
  String get voiceChannelE2eeBroken =>
      'La crittografia end-to-end non è disponibile perché uno dei partecipanti al canale vocale utilizza un client non supportato.';

  @override
  String get voiceCallE2eeBroken =>
      'La crittografia end-to-end non è disponibile perché uno dei partecipanti alla chiamata utilizza un client non supportato.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Questo client deve essere aggiornato prima di unirsi a questa chiamata crittografata.';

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
      'Impossibile avviare il microfono. Sei ancora in chiamata.';

  @override
  String get voiceChannelStatusConnecting => 'Connessione in corso…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Dispositivo mobile';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Dispositivo desktop';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Muto dalla community';

  @override
  String get voiceParticipantTooltipMuted => 'Muto';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Silenziato dalla community';

  @override
  String get voiceParticipantTooltipDeafened => 'Audio disattivato';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Connessione: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Abbandona';

  @override
  String get voiceControlMute => 'Muto';

  @override
  String get voiceControlUnmute => 'Riattiva audio';

  @override
  String get voiceControlDeafen => 'Disattiva audio';

  @override
  String get voiceControlUndeafen => 'Riattiva audio';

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
  String get voiceControlFlipCamera => 'Inverti fotocamera';

  @override
  String get voiceControlScreenShare => 'Condivisione schermo';

  @override
  String get voiceScreenShareNotificationText => 'Condivisione dello schermo.';

  @override
  String get voiceControlDisconnect => 'Disconnetti';

  @override
  String get voiceInChat => 'In chat vocale';

  @override
  String get voiceErrorGatewayReconnecting =>
      'Fluxer is reconnecting. Wait until you\'re back online, then try again.';

  @override
  String get voiceConnectionFailed => 'Connessione non riuscita';

  @override
  String get voiceConnectionRetry => 'Riprova';

  @override
  String get voiceConnectionDismiss => 'Ignora';

  @override
  String get voiceCallControlsSheetLabel => 'Controlli della chiamata vocale';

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
  String get voiceConnectionDisconnected => 'Disconnesso';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Misurazione latenza...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Vai a $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Ridimensiona barra laterale';

  @override
  String get voiceConnectionTitle => 'Connessione vocale';

  @override
  String get voiceConnectionAdvancedStats => 'Avanzate';

  @override
  String get voiceShowCallAvatars => 'Mostra avatar della chiamata';

  @override
  String get voiceShowConnectionId => 'Mostra ID connessione';

  @override
  String get voiceAudioProcessing => 'Elaborazione audio';

  @override
  String get voiceConnectionSessionSection => 'Sessione';

  @override
  String get voiceConnectionDurationLabel => 'Durata';

  @override
  String get voiceConnectionParticipantsLabel => 'Partecipanti';

  @override
  String get voiceConnectionNetworkSection => 'Rete';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Invia';

  @override
  String get voiceConnectionReceiveLabel => 'Ricezione';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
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
  String get userAreaMuteMicrophone => 'Disattiva microfono';

  @override
  String get userAreaUnmuteMicrophone => 'Riattiva microfono';

  @override
  String get userAreaUserSettings => 'Impostazioni utente';

  @override
  String get voiceParticipantMenuViewProfile => 'Visualizza profilo';

  @override
  String get voiceParticipantMenuReport => 'Segnala';

  @override
  String get voiceParticipantMenuFocus => 'Metti in evidenza questa persona';

  @override
  String get voiceParticipantMenuUnfocus => 'Rimuovi dal primo piano';

  @override
  String get voiceParticipantMenuCommunityMute => 'Silenzia nella community';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Disattiva l’audio nella community';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume utente';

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
  String get voiceParticipantMenuStreamVolume => 'Volume dello stream';

  @override
  String get voiceParticipantMenuStopStreaming => 'Smetti di trasmettere';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Visualizza';

  @override
  String get voiceCallViewModeGrid => 'Griglia';

  @override
  String get voiceCallViewModeFocus => 'In primo piano';

  @override
  String get voicePanelSettingsSectionTitle => 'Impostazioni voce';

  @override
  String get voicePanelUseEarpieceLabel => 'Usa la capsula auricolare';

  @override
  String get voiceOutputRouteSpeaker => 'Altoparlante';

  @override
  String get voiceOutputRouteEarpiece => 'Capsula auricolare';

  @override
  String get voiceOutputRouteHeadset => 'Cuffie';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Cambia uscita audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Mostra solo video';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Mostra solo i partecipanti che hanno la videocamera attiva.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Mostra la mia fotocamera';

  @override
  String get voicePrioritizeSpeakersLabel => 'Dai priorità a chi parla';

  @override
  String get voiceTextChatShow => 'Mostra chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi non letti',
      one: '1 messaggio non letto',
    );
    return 'Mostra chat con $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Il permesso della videocamera è necessario per il video.';

  @override
  String get voiceMicPermissionRequired =>
      'Consenti l\'accesso al microfono per riattivarlo in questa chiamata.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Impossibile avviare la condivisione schermo. Riprova.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Il permesso di condivisione schermo è stato negato.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'La condivisione schermo non è disponibile su questo dispositivo.';

  @override
  String get voiceWatchStream => 'Guarda stream';

  @override
  String get voiceStopWatching => 'Interrompi la visione';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Smetti di guardare lo stream corrente';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Schermo intero';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Esci da schermo intero';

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
  String get voiceOwnScreenShareTitle => 'Stai trasmettendo';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Il tuo stream è in diretta per i partecipanti.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video di qualcuno che hai bloccato';

  @override
  String get voiceLiveBadge => 'In diretta';

  @override
  String get dmVoiceViewCall => 'Visualizza chiamata';

  @override
  String get dmVoiceCallFullScreen => 'Schermo intero';

  @override
  String get dmVoiceCallFullScreenTooltip =>
      'Apri la chiamata a schermo intero';

  @override
  String get dmVoiceStripStatusConnecting => 'Connessione in corso…';

  @override
  String get dmVoiceStripStatusInCall => 'In chiamata';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Chiamata vocale';

  @override
  String get dmVoiceCallBarConnecting => 'Connessione in corso…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Chiamata diretta';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Chiamata di gruppo';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problema vocale';

  @override
  String get dmVoiceFullscreenTitle => 'Voce';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Voce connessa';

  @override
  String get notificationsPageTitle => 'Notifiche';

  @override
  String get notificationsFilterUnreads => 'Non letti';

  @override
  String get notificationsFilterMentions => 'Menzioni';

  @override
  String get notificationsBookmarksTooltip => 'Messaggi salvati';

  @override
  String get notificationsMentionFilterTooltip => 'Filtra menzioni';

  @override
  String get notificationsMentionFiltersTitle => 'Filtri menzioni';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Includi menzioni @everyone e @here';

  @override
  String get notificationsMentionIncludeRoles => 'Includi menzioni di ruolo';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Includi tutte le menzioni della community';

  @override
  String get notificationsNoUnreadTitle => 'Nessun messaggio non letto';

  @override
  String get notificationsNoUnreadBody => 'Hai letto tutto.';

  @override
  String get notificationsNoMentionsTitle => 'Nessuna menzione recente';

  @override
  String get notificationsNoMentionsBody =>
      'Tutte le @menzioni a tuo nome appariranno qui per 7 giorni.';

  @override
  String get notificationsMentionsEndTitle => 'Sei arrivato alla fine';

  @override
  String get notificationsMentionsEndBody =>
      'Hai visto tutte le tue menzioni recenti. Non preoccuparti, altre appariranno presto qui.';

  @override
  String get notificationsJump => 'Vai a';

  @override
  String get notificationsRemoveMentionTooltip => 'Rimuovi menzione';

  @override
  String get notificationsViewAllUnread => 'Mostra tutti i non letti';

  @override
  String get notificationsMarkAsRead => 'Segna come letto';

  @override
  String get notificationsExpand => 'Espandi';

  @override
  String get notificationsCollapse => 'Comprimi';

  @override
  String get notificationsMessageUnavailable =>
      'Impossibile caricare questo messaggio.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author ti ha menzionato in $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ti ha risposto in $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author ti ha menzionato:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ti ha risposto:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Rispondi';

  @override
  String get notificationsRecentActivity => 'Attività recenti';

  @override
  String get notificationsRemoveNotification => 'Rimuovi notifica';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining caratteri rimasti';
  }

  @override
  String get characterCounterTooLong => 'Il messaggio è troppo lungo';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'I messaggi possono contenere fino a $maxLengthString caratteri. Accorcia questo messaggio per inviarlo.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining caratteri rimasti. Ottieni $productName per scrivere fino a $premiumMaxLength caratteri.';
  }

  @override
  String get chatMessageFailedToSend => 'Invio messaggio fallito';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Impossibile inviare il messaggio. Tocca per le opzioni.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Il tuo messaggio non è stato recapitato. Di solito ciò accade perché non condividi una community con il destinatario o il destinatario accetta messaggi diretti solo dagli amici. Potrebbe anche essere necessario regolare le tue impostazioni sulla privacy dei messaggi diretti in $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Impossibile consegnare il messaggio. Devi completare la registrazione del tuo account per inviare messaggi diretti.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Impossibile consegnare il messaggio. Devi completare la registrazione del tuo account per inviare messaggi.';

  @override
  String get chatSendFailureContentBlocked =>
      'Non è stato possibile consegnare il tuo messaggio perché è stato segnalato dai nostri sistemi di sicurezza. Se ritieni che si tratti di un errore, contatta il supporto.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Non è stato possibile consegnare il tuo messaggio perché è stato segnalato dai nostri sistemi di sicurezza. Se ritieni che si tratti di un errore, contatta gli amministratori di questa istanza.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Il tuo messaggio non è stato recapitato perché contiene emoji o sticker per adulti non consentiti in questo contesto.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Solo tu puoi vedere questo messaggio.';

  @override
  String get chatClientSystemDismiss => 'Ignora';

  @override
  String get privacyDashboardCommunicationSection => 'Comunicazione';

  @override
  String get privacyDashboardProfilePrivacySection => 'Privacy del profilo';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Amici e messaggi diretti';

  @override
  String get privacyDashboardActivitySharingSection => 'Condivisione attività';

  @override
  String get privacyDashboardSensitiveContentSection => 'Contenuti sensibili';

  @override
  String get privacyDashboardDataExportSection => 'Esportazione dati';

  @override
  String get privacyDashboardDataDeletionSection => 'Eliminazione dati';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Chi può vedere il tuo profilo completo';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Amici e tutte le community';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Il tuo profilo completo è visibile agli amici e a chiunque nelle tue community';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Solo amici e piccole community';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Il tuo profilo completo è visibile ad amici e membri delle tue community con 200 o meno membri';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Solo amici';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Il tuo profilo completo è visibile solo ai tuoi amici';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Richieste di amicizia';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Tutti';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Amici degli amici';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Membri della community';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Messaggi diretti';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Consenti messaggi diretti dai membri della community';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Consenti messaggi diretti dai bot della community';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Chiamate in arrivo';

  @override
  String get privacyDashboardAllowedCallers => 'Chiamanti autorizzati';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blocca tutte le chiamate in entrata';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Consenti solo agli amici di chiamarti (consigliato)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Consenti ad amici e gruppi aggiuntivi a tua scelta';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Consenti a chiunque di chiamarti, anche sconosciuti';

  @override
  String get privacyDashboardAdditionalGroups => 'Gruppi aggiuntivi';

  @override
  String get privacyDashboardRingBehavior => 'Comportamento suoneria';

  @override
  String get privacyDashboardSilentCalls => 'Chiamate silenziose da tutti';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Chi può aggiungerti alle chat di gruppo';

  @override
  String get privacyDashboardAllowedInvites => 'Inviti consentiti';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Non permettere a nessuno di aggiungerti a chat di gruppo senza chiedere';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Consenti solo agli amici di aggiungerti senza chiedere (consigliato)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Consenti ad amici e gruppi aggiuntivi di aggiungerti';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Consenti a chiunque di aggiungerti alle chat di gruppo senza chiedere';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Attività vocale su Attivi ora';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Condividi la tua attività vocale con gli amici';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Condividere l\'attività vocale con tutti gli amici?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Interrompere la condivisione dell\'attività vocale con tutti gli amici?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Stai per iniziare a condividere la tua attività vocale con tutti i tuoi amici, inclusi quelli futuri. Questo invierà un aggiornamento a tutti loro e potrà essere modificato di nuovo solo tra 24 ore.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Stai per interrompere la condivisione della tua attività vocale con tutti i tuoi amici, inclusi quelli futuri. Questo invierà un aggiornamento a tutti loro e potrà essere modificato di nuovo solo tra 24 ore.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Sì, condividi con tutti gli amici';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Sì, interrompi la condivisione';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Disponibile di nuovo tra $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Condivisione attività vocale aggiornata';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Impossibile aggiornare la condivisione dell\'attività vocale in questo momento';

  @override
  String get privacyDashboardDataExportDesc =>
      'Crea un archivio scaricabile dei dati del tuo account, inclusi messaggi e URL degli allegati. La maggior parte delle persone vuole tutto, ma puoi restringere l\'ambito qui sotto.';

  @override
  String get privacyDashboardExportMyData => 'Esporta i miei dati';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Rimuovi in modo permanente i messaggi che hai inviato in DM, DM di gruppo e community. L\'operazione viene eseguita in background e riceverai un DM al termine.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Elimina i miei messaggi';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Consenti messaggi diretti dai membri della community?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Vuoi bloccare i messaggi diretti dai membri della community?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Consentire ai bot di inviarti messaggi diretti?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Vuoi impedire ai bot di inviarti messaggi diretti?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Vuoi consentire i messaggi diretti anche dai membri delle tue community esistenti?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Vuoi bloccare anche i messaggi diretti dai membri delle tue community esistenti?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Vuoi consentire anche ai bot delle tue community esistenti di inviarti messaggi diretti?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Vuoi bloccare i bot anche dalle tue community esistenti?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Puoi anche cambiare questa impostazione per community singola tenendo premuto il nome della community e selezionando Impostazioni privacy.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Consenti per tutte le community';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blocca per tutte le community';

  @override
  String get privacyDashboardDmConfirmSkip => 'Salta questo passaggio';

  @override
  String get privacyDashboardDataRequestGoBack => 'Indietro';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Esporta i miei dati';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Elimina i miei messaggi';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Lo elaboreremo il prima possibile. Riceverai un\'email quando il tuo archivio sarà pronto.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Lo elaboreremo il prima possibile. Ti invieremo un messaggio diretto quando sarà fatto.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Cosa includere';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Tutto';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Esporta ogni messaggio che hai inviato, più tutte le impostazioni del tuo account, le iscrizioni e i metadati.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Selezione personalizzata';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Scegli quali tipi di conversazione, community e intervallo di tempo includere nell\'archivio.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Scegli cosa includere';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Scegli da quali tipi di conversazione eliminare i messaggi.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Solo i luoghi a cui non posso più accedere';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Elimina solo i messaggi delle community e dei DM di gruppo che hai lasciato o da cui sei stato rimosso.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Quali conversazioni';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Attiva i tipi di conversazioni che vuoi includere.';

  @override
  String get privacyDashboardDataRequestKindDms => 'DM aperti';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'DM chiusi';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'DM di gruppo';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Community';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Quali community';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtro community';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Includi tutti tranne i selezionati';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Solo quelli selezionati';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Al momento non fai parte di alcuna community.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Intervallo di tempo';

  @override
  String get privacyDashboardDataRequestDateMode => 'Intervallo di tempo';

  @override
  String get privacyDashboardDataRequestAllTime => 'Sempre';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Intervallo personalizzato';

  @override
  String get privacyDashboardDataRequestStartDate => 'Data di inizio';

  @override
  String get privacyDashboardDataRequestEndDate => 'Data di fine';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Lascia vuoto uno dei campi per non fissare il limite corrispondente dell’intervallo.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Scegli almeno un tipo di conversazione da includere.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'La data di inizio deve essere precedente alla data di fine.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Rivedi e conferma';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Creeremo un archivio scaricabile di ogni messaggio che hai inviato e ti invieremo un\'email quando sarà pronto. Il link per il download in quell\'email scadrà dopo 7 giorni.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Creeremo un archivio scaricabile che corrisponde ai filtri qui sotto e ti invieremo un\'email quando sarà pronto. Il link per il download in quell\'email scade dopo 7 giorni.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Elimina definitivamente i messaggi che corrispondono ai filtri qui sotto. Questa azione non può essere annullata.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Non sarà possibile recuperare i dati una volta avviata l\'operazione. Ti invieremo un messaggio diretto al termine.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Richiedi esportazione';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Elimina messaggi';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Ambito';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Conversazioni';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Community';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange =>
      'Intervallo di tempo';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Nessuno';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Dal $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Fino al $end';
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
      other: '$count community',
      one: '$count community',
    );
    return 'Tutte tranne $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count community',
      one: '$count community',
    );
    return 'Solo $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => 'DM aperti';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed => 'DM chiusi';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Messaggi diretti (aperti e chiusi)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'DM di gruppo';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Community';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours ora',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '$minutes minuto',
    );
    return '$_temp0 e $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours ora',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '$minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      one: '$seconds secondo',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Impossibile caricare le impostazioni sulla privacy';

  @override
  String get privacyDashboardRetry => 'Riprova';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Impossibile salvare le impostazioni dei contenuti sensibili.';

  @override
  String get privacyDashboardDataRequestFailed => 'Richiesta non completata.';

  @override
  String get chatMessageDeleteFailed => 'Eliminazione messaggio fallita';

  @override
  String get chatMessageAddReaction => 'Aggiungi reazione';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Tocca due volte un messaggio per';

  @override
  String get doubleTapEditHint =>
      'Tocca due volte un tuo messaggio per modificarlo';

  @override
  String get doubleTapReactionEdit => 'Modifica';

  @override
  String get doubleTapReactionEditTitle => 'Modifica predefinito';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Scegli l\'emoji del doppio tocco';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesti';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Configura il doppio tocco e lo scorrimento sui messaggi.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji di reazione';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Usata quando il doppio tocco è impostato per aggiungere una reazione.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Azione del doppio tocco';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Aggiungi reazione';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Aggiunge come reazione la tua emoji predefinita per il doppio tocco.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Modifica messaggio';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Apre l\'editor sui messaggi che hai inviato. Gli altri messaggi non cambiano.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Niente';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Il doppio tocco è disattivato.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Scorrimento da destra a sinistra';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Scorri per rispondere';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Scorri su un messaggio per rispondere e tieni premuto per modificare i tuoi messaggi.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Mostra dettagli del canale';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Scorri su un messaggio o tocca l\'intestazione del canale per aprire i dettagli del canale in un pannello laterale.';

  @override
  String get chatMessageEdit => 'Modifica messaggio';

  @override
  String get chatMessageReply => 'Rispondi';

  @override
  String get notificationReplyPlaceholder => 'Messaggio';

  @override
  String get notificationReplyFailed => 'Impossibile inviare la risposta';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Messaggi';

  @override
  String get notificationChannelDirectMessages => 'Messaggi diretti';

  @override
  String get notificationChannelForumPosts => 'Nuovi post del forum';

  @override
  String get notificationChannelMessagesSilent => 'Messaggi senza suono';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Messaggi diretti senza suono';

  @override
  String get notificationChannelDescription => 'Messaggi e avvisi';

  @override
  String get notificationNewMessageFallback => 'Nuovo messaggio';

  @override
  String get notificationLocalUserName => 'Io';

  @override
  String get notificationGroupDmTitle => 'DM di gruppo';

  @override
  String get notificationUnknownSender => 'Sconosciuto';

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
  String get chatMessageForward => 'Inoltra';

  @override
  String get forwardMessageTitle => 'Inoltra messaggio';

  @override
  String get forwardSearchHint => 'Cerca canali o DM';

  @override
  String get forwardDirectMessagesSection => 'Messaggi diretti';

  @override
  String get forwardCommentHint => 'Aggiungi un commento (facoltativo)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Invia ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nessun canale trovato';

  @override
  String get forwardSuccessToast => 'Messaggio inoltrato';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'I commenti non sono disponibili perché un canale selezionato ha la modalità lenta attiva.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'In attesa che la modalità lenta scada in uno o più canali selezionati.';

  @override
  String get slowmodeRateLimitedTitle => 'Modalità lenta attiva';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'La modalità lenta è attiva: attendi $duration prima di inviare un altro messaggio.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'L\'upload diretto è disabilitato durante il slow mode.';

  @override
  String get shareMediaTitle => 'Condividi su';

  @override
  String get shareMediaMessageHint => 'Aggiungi un messaggio facoltativo…';

  @override
  String get shareMediaSendButton => 'Invia';

  @override
  String get shareMediaSuccessToast => 'Media condivisa';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Condiviso su $count destinazioni';
  }

  @override
  String get shareMediaFailedToast => 'Impossibile condividere i media';

  @override
  String get forwardDestinationNoSendPermission =>
      'Non puoi inviare messaggi qui';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Non puoi incorporare link qui';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Non puoi allegare file qui';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'L\'invio di messaggi è disabilitato in questa community';

  @override
  String get forwardDestinationTimedOut => 'Sei in timeout in questa community';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Modalità lenta - attendi $remaining';
  }

  @override
  String get chatMessageCopyText => 'Copia messaggio';

  @override
  String get chatMessageCopyEmbedText => 'Copia testo incorporato';

  @override
  String get chatMessageTranslate => 'Traduci';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Tradotto da $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Vedi originale';

  @override
  String get chatMessageSeeTranslation => 'Vedi traduzione';

  @override
  String get chatMessageTranslating => 'Traduzione in corso…';

  @override
  String get chatMessageTranslateFailed =>
      'Impossibile tradurre questo messaggio.';

  @override
  String get chatMessageTranslateUnavailable =>
      'La traduzione non è disponibile su questo dispositivo.';

  @override
  String get chatMessageSpeak => 'Leggi messaggio';

  @override
  String get chatMessageStopSpeaking => 'Interrompi la riproduzione';

  @override
  String get chatMessagePin => 'Fissa messaggio';

  @override
  String get chatMessageUnpin => 'Rimuovi dai messaggi fissati';

  @override
  String get chatMessageUnpinIt => 'Rimuovilo dai messaggi fissati';

  @override
  String get chatMessageBookmark => 'Salva messaggio';

  @override
  String get chatMessageRemoveBookmark => 'Rimuovi dai messaggi salvati';

  @override
  String get chatMessageMarkAsUnread => 'Segna come non letto';

  @override
  String get chatMessageCopyMessageLink => 'Copia link messaggio';

  @override
  String get chatMessageOpenLink => 'Apri link';

  @override
  String get chatMessageCopyLink => 'Copia link';

  @override
  String get chatMessageCopyMessageId => 'Copia ID messaggio';

  @override
  String get chatMessageViewReactions => 'Visualizza reazioni';

  @override
  String get chatMessageRemoveAllReactions => 'Rimuovi tutte le reazioni';

  @override
  String get chatMessageDebug => 'Debug del messaggio';

  @override
  String get messageAlertNote => 'Nota';

  @override
  String get messageAlertTip => 'Suggerimento';

  @override
  String get messageAlertImportant => 'Importante';

  @override
  String get messageAlertWarning => 'Avviso';

  @override
  String get messageAlertCaution => 'Attenzione';

  @override
  String get chatMessageDebugSheetTitle => 'Debug del messaggio';

  @override
  String get chatMessageDebugCopyJson => 'Copia JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON del messaggio copiato negli appunti';

  @override
  String get chatReactionsSheetTitle => 'Reazioni';

  @override
  String get chatReactionsSheetEmpty => 'Nessuno ha ancora reagito con questo.';

  @override
  String get chatReactionAddFailed => 'Impossibile aggiungere la reazione';

  @override
  String get chatReactionRemoveFailed => 'Impossibile rimuovere la reazione';

  @override
  String get chatMessageReport => 'Segnala messaggio';

  @override
  String get reportFlowTitleMessage => 'Segnala messaggio';

  @override
  String get reportFlowTitleUserProfile => 'Segnala profilo';

  @override
  String get reportFlowTitleCommunity => 'Segnala community';

  @override
  String get reportFlowSummaryTitle => 'Controlla la tua segnalazione';

  @override
  String get reportFlowSummarySubtitle =>
      'Assicurati che sia tutto corretto prima di inviare.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Segnala solo ciò che ritieni sinceramente violi le regole. L\'uso improprio delle segnalazioni va contro le nostre $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'linee guida della community';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Segnala solo ciò che ritieni sinceramente violi le regole e, per favore, non inviare due volte la stessa segnalazione.';

  @override
  String get reportFlowSelectedMessage => 'Messaggio che stai segnalando';

  @override
  String get reportFlowSelectedPerson => 'Persona che stai segnalando';

  @override
  String get reportFlowSelectedCommunity => 'Community che stai segnalando';

  @override
  String get reportFlowReportCategory => 'Le tue risposte';

  @override
  String get reportFlowSubmit => 'Invia segnalazione';

  @override
  String get reportFlowBack => 'Indietro';

  @override
  String get reportFlowNext => 'Avanti';

  @override
  String get reportFlowDone => 'Fatto';

  @override
  String get reportFlowThankYouTitle => 'Segnalazione inviata';

  @override
  String get reportFlowThankYouNoReportTitle => 'Grazie per averlo segnalato';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Il team di sicurezza di $productName esaminerà la tua segnalazione. Non riveleremo che proviene da te.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Gli amministratori di questa istanza esamineranno la tua segnalazione. Non riveleremo che proviene da te.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Grazie per avercelo detto. Di per sé, questo non viola le nostre regole, quindi non abbiamo inviato alcuna segnalazione. Se prende di mira qualcuno o usa insulti, segnalalo di nuovo e scegli «Contenuti offensivi o dannosi».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Grazie per avercelo detto. Di per sé, questo non viola le nostre regole, quindi non abbiamo inviato alcuna segnalazione.';

  @override
  String get reportFlowMoreYouCanDo => 'Le tue opzioni';

  @override
  String reportFlowBlockName(String name) {
    return 'Blocca $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Nasconde i messaggi di questa persona e le impedisce di inviarti messaggi';

  @override
  String get reportFlowBlockButton => 'Blocca';

  @override
  String get reportFlowBlockedButton => 'Bloccato';

  @override
  String get reportFlowUrgentBanner =>
      'Se qualcuno è in pericolo immediato, contatta prima i servizi di emergenza locali.';

  @override
  String get reportFlowLoadFailed =>
      'Impossibile caricare il modulo di segnalazione.';

  @override
  String get reportFlowTryAgain => 'Riprova';

  @override
  String get reportFlowOutdated =>
      'Il modulo di segnalazione è cambiato. Ricomincia.';

  @override
  String get reportFlowAlreadyReported => 'Hai già segnalato questo messaggio.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Hai già segnalato questo profilo oggi.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Hai già segnalato questa community.';

  @override
  String get reportFlowRateLimited =>
      'Invii segnalazioni troppo velocemente. Riprova più tardi.';

  @override
  String get reportFlowSubmitFailed =>
      'La tua segnalazione non è stata inviata. Riprova.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Completa la registrazione del tuo account e verifica la tua email per inviare segnalazioni.';

  @override
  String get chatMessageSuppressEmbeds => 'Nascondi anteprime';

  @override
  String get chatMessageUnsuppressEmbeds => 'Mostra anteprime';

  @override
  String get chatMessageDelete => 'Elimina messaggio';

  @override
  String get chatMessageDeleteConfirmTitle => 'Elimina messaggio';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Sei sicuro di voler eliminare questo messaggio?';

  @override
  String get chatMessageDeleteAttachment => 'Elimina allegato';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Vuoi davvero eliminare questo allegato?';

  @override
  String get chatMessageEditAttachmentAltText => 'Modifica testo alternativo';

  @override
  String get chatMessageMore => 'Altro';

  @override
  String get chatEditingMessage => 'Modifica del messaggio in corso';

  @override
  String get chatReplyOriginalDeleted => 'Messaggio originale eliminato';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Impossibile caricare il messaggio originale';

  @override
  String get chatReplyAttachedMedia =>
      'Il messaggio contiene allegati multimediali';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi bloccati',
      one: '1 messaggio bloccato',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potenziali messaggi spam',
      one: '1 potenziale messaggio spam',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Risposta nascosta perché l\'autore originale è bloccato.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Risposta nascosta perché l\'autore originale è stato segnalato come spammer.';

  @override
  String get devMarkAsSpamLocally => 'Segna come spam (solo per me)';

  @override
  String get devIgnoreSpamFlag => 'Ignora segnalazione spam';

  @override
  String get chatMessagesLoadError => 'Impossibile caricare i messaggi.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Caricamento messaggi non riuscito';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Ignorare le preferenze delle menzioni?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname preferisce essere menzionato nelle risposte. Vuoi inviare comunque senza menzionarlo?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname preferisce risposte senza @menzione. Vuoi inviare comunque con la menzione?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignora preferenza';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Fai clic per disattivare la menzione dell’utente a cui stai rispondendo.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Fai clic per attivare la menzione dell’utente a cui stai rispondendo.';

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
      'Menziona utente a cui si risponde';

  @override
  String get chatReplyMentionOn => 'ON';

  @override
  String get chatReplyMentionOff => 'OFF';

  @override
  String chatReplyingTo(String authorName) {
    return 'In risposta a $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Inoltrato da $source';
  }

  @override
  String get chatForwardedLabel => 'Inoltrato';

  @override
  String get chatForwardedFromLabel => 'Inoltrato da';

  @override
  String get chatReplyCancel => 'Annulla risposta';

  @override
  String get chatEditMessageHint => 'Modifica messaggio';

  @override
  String get chatEditNoChanges => 'Nessuna modifica da salvare';

  @override
  String get chatEditFailed => 'Non è stato possibile aggiornare il messaggio';

  @override
  String get chatEditFailedEditAgain => 'Modifica di nuovo';

  @override
  String get chatChannelNotReady =>
      'Questo canale non è ancora pronto. Riprova tra un momento.';

  @override
  String get chatMessageEdited => '(modificato)';

  @override
  String get chatMessageSilent => 'Questo era un messaggio @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Oggi alle $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Ieri alle $time';
  }

  @override
  String get mediaViewerImagePreview => 'Anteprima immagine';

  @override
  String get mediaViewerClose => 'Chiudi visualizzatore media';

  @override
  String get mediaViewerOpenInBrowser => 'Apri nel browser';

  @override
  String get mediaViewerOptions => 'Opzioni media';

  @override
  String get mediaViewerCopyLink => 'Copia link';

  @override
  String get mediaViewerForward => 'Inoltra';

  @override
  String get mediaViewerZoomIn => 'Ingrandisci';

  @override
  String get mediaViewerZoomOut => 'Riduci zoom';

  @override
  String get mediaViewerPreviousAttachment => 'Allegato precedente';

  @override
  String get mediaViewerNextAttachment => 'Allegato successivo';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Allegato $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Ignora';

  @override
  String get videoPlayerPlay => 'Riproduci';

  @override
  String get videoPlayerPause => 'Pausa';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Velocità di riproduzione ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Schermo intero';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Mostra/nascondi controlli video';

  @override
  String get chatAttachmentVideoMute => 'Disattiva audio video';

  @override
  String get chatAttachmentVideoUnmute => 'Attiva audio video';

  @override
  String get chatAttachmentVideoPlay => 'Riproduci video';

  @override
  String get chatAttachmentVideoPause => 'Metti in pausa video';

  @override
  String get chatAttachmentVideoProgress => 'Avanzamento video';

  @override
  String get chatVideoPlaybackFailed => 'Impossibile riprodurre questo video.';

  @override
  String get chatImageCouldNotLoad => 'Impossibile caricare questa immagine.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Notifica gli utenti con questo ruolo che hanno il permesso di vedere questo canale.';

  @override
  String get composerAutocompleteSuggestions => 'Suggerimenti';

  @override
  String get composerAutocompleteCommandsHeading => 'Comandi';

  @override
  String get composerAutocompleteChoicesHeading => 'Scelte';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Argomenti facoltativi';

  @override
  String get composerAutocompleteStickersHeading => 'Sticker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Nessuna GIF trovata';

  @override
  String get composerCommandShrugDescription =>
      'Aggiunge ¯\\_(ツ)_/¯ al tuo messaggio.';

  @override
  String get composerCommandTableflipDescription =>
      'Aggiunge (╯°□°)╯︵ ┻━┻ al tuo messaggio.';

  @override
  String get composerCommandUnflipDescription =>
      'Aggiunge ┬─┬ ノ( ゜-゜ノ) al tuo messaggio.';

  @override
  String get composerCommandMeDescription =>
      'Invia un messaggio di azione (visualizzato in corsivo).';

  @override
  String get composerCommandSpoilerDescription =>
      'Invia un messaggio spoiler (lo racchiude tra tag spoiler).';

  @override
  String get composerCommandTtsDescription =>
      'Invia un messaggio con sintesi vocale.';

  @override
  String get composerCommandNickDescription =>
      'Cambia il tuo soprannome in questa community.';

  @override
  String get composerCommandKickDescription =>
      'Espelli un membro da questa community.';

  @override
  String get composerCommandBanDescription =>
      'Banna un membro da questa community.';

  @override
  String get composerCommandMsgDescription =>
      'Invia un messaggio diretto a un utente.';

  @override
  String get composerCommandSavedDescription =>
      'Invia un elemento multimediale salvato.';

  @override
  String get composerCommandStickerDescription => 'Invia uno sticker.';

  @override
  String get composerCommandGifDescription => 'Cerca e invia una GIF.';

  @override
  String get composerCommandMemberOption =>
      'Il membro su cui eseguire l’azione.';

  @override
  String get composerCommandReasonOption => 'Motivo (facoltativo).';

  @override
  String get composerCommandMessageOption => 'Il messaggio da inviare.';

  @override
  String get composerCommandQueryOption => 'Cosa cercare.';

  @override
  String get composerCommandNicknameOption =>
      'Il tuo nuovo soprannome; lascia vuoto per reimpostarlo.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Quanta cronologia recente dei messaggi del membro eliminare.';

  @override
  String get composerCommandDeleteMessagesNone => 'Non eliminare nulla';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Giorni precedenti $count';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Ultime 24 ore';

  @override
  String get composerCommandOptionRequired =>
      'Questa opzione è obbligatoria. Fornisci un valore.';

  @override
  String get composerCommandClear => 'Cancella comando';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Hai cambiato il tuo soprannome in questa community da **$previousNickname** a **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Utente sconosciuto';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Impossibile inviare un messaggio a **$username**. Potrebbe aver disabilitato i DM o averti bloccato.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count in più';
  }

  @override
  String get addGuildModalTitle => 'Aggiungi una community';

  @override
  String get addGuildModalLandingDescription =>
      'Crea una nuova community o unisciti a una esistente.';

  @override
  String get addGuildCreateCommunity => 'Crea community';

  @override
  String get addGuildJoinCommunity => 'Unisciti alla community';

  @override
  String get addGuildImportDiscordTemplate => 'Importa modello Discord';

  @override
  String get addGuildJoinTitle => 'Unisciti a una community';

  @override
  String get addGuildJoinDescription =>
      'Inserisci il link d\'invito per unirti a una community.';

  @override
  String get addGuildInviteLinkLabel => 'Link d\'invito';

  @override
  String get addGuildJoinSubmit => 'Unisciti alla community';

  @override
  String get addGuildInviteInvalid => 'Questo invito non è valido o è scaduto.';

  @override
  String get addGuildCreateTitle => 'Crea una community';

  @override
  String get addGuildCreateDescription =>
      'Crea una community per chattare con i tuoi amici.';

  @override
  String get addGuildCreateNameLabel => 'Nome della community';

  @override
  String get addGuildCreateSubmit => 'Crea community';

  @override
  String get addGuildCreateFailed =>
      'Impossibile creare la community. Riprova.';

  @override
  String get addGuildCreateClaimTitle =>
      'Completa la registrazione del tuo account';

  @override
  String get addGuildCreateClaimDescription =>
      'Devi completare la registrazione del tuo account prima di poter creare una community.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifica la tua email';

  @override
  String get addGuildCreateVerifyDescription =>
      'Devi verificare il tuo indirizzo email prima di poter creare una community.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Quando si crea una nuova community, le icone animate non sono supportate. Usa un\'immagine statica.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Creando una community, accetti di seguire e rispettare le ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Linee guida della community di $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Questa istanza è una singola community, quindi non è possibile crearne altre.';

  @override
  String get addGuildCreateChangeIcon => 'Cambia icona';

  @override
  String get addGuildCreateIconLabel => 'Icona della community';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max 10 MB. Consigliato: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Incolla un URL di modello Discord per importarne la struttura in una nuova community.';

  @override
  String get addGuildImportUrlLabel => 'URL del modello';

  @override
  String get addGuildImportUrlInvalid =>
      'Inserisci un URL o un codice modello Discord valido.';

  @override
  String get addGuildImportFetchFailed =>
      'Impossibile recuperare il modello della community. Il modello potrebbe non esistere o il servizio esterno non è disponibile.';

  @override
  String get addGuildImportInvalidResponse =>
      'Questa non sembra una risposta valida per un modello.';

  @override
  String get addGuildImportTemplateLabel => 'Modello';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount testuali, $voiceChannelCount vocali, $categoryCount categorie, $roleCount ruoli';
  }

  @override
  String get addGuildImportRemoveIcon => 'Rimuovi icona';

  @override
  String get addGuildImportTemplateInvalid =>
      'I dati del modello della community non sono validi o sono in formato errato.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Rimuovi tutte le reazioni';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Sei sicuro di voler rimuovere tutte le reazioni da questo messaggio?';

  @override
  String get chatMessagePinConfirm => 'Fissa';

  @override
  String get chatMessagePinConfirmDescription =>
      'Fissa questo messaggio al canale in modo che tutti possano vederlo.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Rimuovi dai messaggi fissati';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Vuoi rimandare indietro nel tempo questo messaggio fissato?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username ha aggiunto $messageLink a questo canale. Vedi $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'un messaggio';

  @override
  String get systemPinMessageAllPinsLink => 'tutti i messaggi con pin';

  @override
  String get channelPinsEmptyTitle => 'Nessun messaggio fissato';

  @override
  String get channelPinsEmptyDescription =>
      'I messaggi fissati vengono visualizzati qui.';

  @override
  String get channelDetailsFallbackTitle => 'Dettagli';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'DM di gruppo · $count membri';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Chiudere la conversazione con $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Lasciare $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Impostazioni canale';

  @override
  String get channelDetailsGroupSettingsTitle => 'Impostazioni gruppo';

  @override
  String get channelDetailsDmSettingsTitle => 'Impostazioni DM';

  @override
  String get channelDetailsInvitePeople => 'Invita persone';

  @override
  String get channelDetailsCopyLink => 'Copia link';

  @override
  String get channelMenuCopyChannelLink => 'Copia link canale';

  @override
  String get channelMenuCopyRedirectLink => 'Copia link di reindirizzamento';

  @override
  String get channelDetailsAddFriendsToGroup => 'Aggiungi amici al gruppo';

  @override
  String get channelDetailsGroupInvites => 'Inviti di gruppo';

  @override
  String get channelDetailsEditChannel => 'Modifica canale';

  @override
  String get channelDetailsDeleteChannel => 'Elimina canale';

  @override
  String get channelSettingsEditCategory => 'Modifica categoria';

  @override
  String get channelSettingsTabOverview => 'Panoramica';

  @override
  String get channelSettingsTabPermissions => 'Permessi';

  @override
  String get channelSettingsTabInvites => 'Inviti';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'Elimina canale';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Sei sicuro di voler eliminare $channelName? Questa azione non può essere annullata.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Sei sicuro di voler eliminare $categoryName? Questa azione non può essere annullata.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Elimina categoria';

  @override
  String get channelSettingsChannelUpdated => 'Canale aggiornato';

  @override
  String get channelSettingsChannelName => 'Nome canale';

  @override
  String get channelSettingsCategoryName => 'Nome categoria';

  @override
  String get channelSettingsMyCategory => 'La mia categoria';

  @override
  String get categoryExpandCategory => 'Espandi categoria';

  @override
  String get categoryCollapseCategory => 'Comprimi categoria';

  @override
  String get categoryExpandAllCategories => 'Espandi tutte le categorie';

  @override
  String get categoryCollapseAllCategories => 'Comprimi tutte le categorie';

  @override
  String get categoryMuteCategory => 'Silenzia categoria';

  @override
  String get categoryUnmuteCategory =>
      'Rimuovi il silenziamento della categoria';

  @override
  String get categoryCopyCategoryId => 'Copia ID categoria';

  @override
  String get categoryIdCopied => 'ID categoria copiato';

  @override
  String get channelSettingsChannelNamePlaceholder => 'generale';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Argomento';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Aggiungi un argomento a questo canale';

  @override
  String get channelSettingsInsertEmoji => 'Inserisci emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'L\'argomento del canale è troppo lungo.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Accorcia l\'argomento e riprova.';

  @override
  String get channelSettingsSlowmode => 'Modalità lenta';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Tempo di attesa tra i messaggi. \"$bypassSlowmodePermissionLabel\" può aggirare questa impostazione.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Disattivato';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds secondi';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ore';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuto';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour ora';
  }

  @override
  String get channelSettingsVoiceQuality => 'Qualità della voce';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Bitrate più alto = qualità migliore e maggiore utilizzo della larghezza di banda.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limite partecipanti';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Numero massimo di membri che possono unirsi contemporaneamente. 0 significa illimitato.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti',
      one: '1 partecipante',
      zero: 'Nessun limite',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limite connessioni';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Numero massimo di connessioni attive che un membro può mantenere in questo canale.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connessioni',
      one: '1 connessione',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Regione vocale';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Seleziona una regione voce per questo canale. Automatico utilizza la regione più vicina.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatico';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Impossibile caricare le regioni vocali';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Riprova tra un momento.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Ignora l\'impostazione di livello $scopeLevel per questo canale. I contenuti per adulti vengono mostrati dietro un filtro prima dell\'accesso.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Eredita';

  @override
  String get channelSettingsMatureContentOn => 'Attivato';

  @override
  String get channelSettingsMatureContentOff => 'Disattivato';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Segna questo canale per contenuti per adulti.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Lascia questo canale senza restrizioni per contenuti per adulti.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Ereditato da $inheritedSourceLabel: attivo';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Ereditato da $inheritedSourceLabel: disattivato';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Categoria';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Community';

  @override
  String get channelSettingsContentWarningToggle =>
      'Mostra un avviso sui contenuti in questo canale';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Attiva una richiesta di consenso prima di accedere a questo canale.';

  @override
  String get channelSettingsContentWarningText =>
      'Testo di avviso personalizzato';

  @override
  String get channelSettingsContentWarningDefault => 'Contenuto sensibile.';

  @override
  String get channelSettingsUnknownRole => 'Ruolo sconosciuto';

  @override
  String get channelSettingsUnknownUser => 'Utente sconosciuto';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Eccezioni di accesso';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Modifica l\'accesso per $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Torna alle eccezioni';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Configura l\'accesso di base per questo canale';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Configura le eccezioni per questo ruolo';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Configura le eccezioni per questo membro';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Cerca autorizzazioni…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Accesso al canale aggiornato';

  @override
  String get channelSettingsPermissionsTitle => 'Controllo accessi';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Questo canale è sincronizzato con la categoria principale ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Questo canale non è sincronizzato con la categoria principale ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sincronizza con la categoria';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Canale sincronizzato con la categoria principale';

  @override
  String get channelSettingsPermissionsAddOverride => 'Aggiungi eccezione';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Cerca ruoli o membri…';

  @override
  String get channelSettingsDeleteInvite => 'Elimina invito';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Eliminare questo invito? Non si potrà annullare.';

  @override
  String get channelSettingsCopyInviteCode => 'Copia codice invito';

  @override
  String get channelSettingsCopyInviteUrl => 'Copia link d\'invito';

  @override
  String get channelSettingsWebhookCreated => 'Webhook creato';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Impossibile creare il webhook';

  @override
  String get channelSettingsCreateWebhook => 'Crea webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Gestisci i link di invito per questo canale.';

  @override
  String get channelSettingsInvitesCreate => 'Crea invito';

  @override
  String get channelSettingsInvitesEmpty => 'Nessun link di invito';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Questo canale non ha ancora link d\'invito. Creane uno per invitare persone a questo canale.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Si è verificato un errore durante il caricamento dei link di invito per questo canale. Riprova.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Gestisci i webhook in entrata che possono pubblicare messaggi in questo canale.';

  @override
  String get channelSettingsWebhooksEmpty => 'Nessun webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Nessun webhook configurato per questo canale. Creane uno per consentire alle applicazioni esterne di pubblicare messaggi.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Questo canale non supporta i webhook.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Ti serve il permesso \"$permission\" per visualizzare e modificare i webhook per questo canale.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Impossibile caricare i webhook';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Si è verificato un errore durante il caricamento dei webhook per questo canale. Riprova.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Creato da $creator il $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Carica immagine';

  @override
  String get channelSettingsWebhooksRemove => 'Rimuovi';

  @override
  String get channelSettingsWebhooksName => 'Nome';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nome webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Canale';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Copia URL webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Elimina webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Impossibile eliminare questo webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Eliminare questo webhook? Non sarà possibile annullare l\'operazione.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Riprova tra un momento.';

  @override
  String get channelMenuOpenChat => 'Apri chat';

  @override
  String get channelMenuDuplicateChannel => 'Duplica canale';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Il nuovo canale userà gli stessi permessi di $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Il nuovo canale vocale userà gli stessi permessi, lo stesso limite di utenti e lo stesso bitrate di $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Sposta in una categoria';

  @override
  String get channelMenuNoCategory => 'Nessuna categoria';

  @override
  String get channelMoveCategoryFullTitle => 'Categoria piena';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Questa categoria contiene già il numero massimo di $maxChannelsPerCategory canali.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Reimposta lo stato di accettazione dei contenuti per adulti';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Eliminare i tuoi messaggi in questo canale?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Verranno eliminati definitivamente tutti i messaggi che hai inviato in questo canale. Questa azione non può essere annullata.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Elimina i miei messaggi';

  @override
  String get channelMenuDeletedYourMessages => 'Messaggi eliminati';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Impossibile eliminare i tuoi messaggi';

  @override
  String get channelDetailsSystemMessage => 'Messaggio di sistema';

  @override
  String get channelDetailsTextChannel => 'Canale testuale';

  @override
  String get channelDetailsVoiceChannel => 'Canale vocale';

  @override
  String get channelDetailsCategory => 'Categoria';

  @override
  String get channelDetailsLinkChannel => 'Collega canale';

  @override
  String get channelDetailsGenericChannel => 'Canale';

  @override
  String get channelDetailsMutedConversation => 'Conversazione disattivata';

  @override
  String get channelDetailsUnmutedConversation => 'Conversazione riattivata';

  @override
  String get channelDetailsMutedChannel => 'Canale disattivato';

  @override
  String get channelDetailsUnmutedChannel => 'Canale riattivato';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Impostazioni notifiche aggiornate';

  @override
  String get channelDetailsTabMembers => 'Membri';

  @override
  String get channelDetailsTabPins => 'Messaggi fissati';

  @override
  String get channelDetailsActionMute => 'Disattiva audio';

  @override
  String get channelDetailsActionUnmute => 'Riattiva audio';

  @override
  String get channelDetailsActionSearch => 'Cerca';

  @override
  String get channelDetailsActionMore => 'Altro';

  @override
  String get channelDetailsMembersEmptyTitle => 'Nessun membro da mostrare';

  @override
  String get channelDetailsMembersEmptyBody =>
      'I membri appariranno qui una volta caricati i dati della community.';

  @override
  String get memberListPermissionDeniedTitle => 'Non puoi vedere i membri';

  @override
  String get memberListPermissionDeniedBody =>
      'Non puoi visualizzare i membri di questo canale in questa community';

  @override
  String get memberListUnavailableTitle => 'Elenco membri non disponibile';

  @override
  String get memberListUnavailableBody =>
      'Gli elenchi dei membri non sono temporaneamente disponibili in questa community';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Impossibile caricare i pin';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'I membri con il permesso \"Invia messaggi\" possono inviare messaggi che tutti possono vedere.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Puoi fissare i messaggi in questa conversazione perché tutti li vedano.';

  @override
  String get channelDetailsPinsEndReached => 'Sei arrivato alla fine';

  @override
  String get channelHeaderPinnedMessages => 'Messaggi fissati';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Messaggi fissati, non letti';

  @override
  String get channelHeaderMemberList => 'Elenco membri';

  @override
  String get channelHeaderInbox => 'Posta in arrivo';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Impostazioni notifiche, con audio disattivato';

  @override
  String get channelHeaderOpenDetails => 'Apri i dettagli del canale';

  @override
  String get channelDetailsSearchTitle => 'Cerca';

  @override
  String get channelDetailsSearchHint => 'Cerca messaggi';

  @override
  String get channelDetailsSearchFilterFrom => 'Da';

  @override
  String get channelDetailsSearchFilterHas => 'Contiene';

  @override
  String get channelDetailsSearchFilterIn => 'In';

  @override
  String get channelDetailsSearchFilterMentions => 'Menzioni';

  @override
  String get channelDetailsSearchFilterMore => 'Altro';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Attiva';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count canali';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count utenti';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Utente';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtra per canale';

  @override
  String get channelDetailsSearchChannelsHint => 'Cerca canali';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nessun canale trovato';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Fissato';

  @override
  String get channelDetailsSearchPinnedTrue => 'Solo elementi fissati';

  @override
  String get channelDetailsSearchPinnedFalse => 'Escludi i fissati';

  @override
  String get channelDetailsSearchClearFilter => 'Cancella';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Tipo di autore';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Data';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Modalità data';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Scegli una data';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Dominio del link';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Il nome del file contiene';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Estensione file';

  @override
  String get channelDetailsSearchContentPoll => 'Sondaggio';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Messaggi con un sondaggio';

  @override
  String get channelDetailsSearchContentForward => 'Inoltra';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Messaggi inoltrati';

  @override
  String get channelDetailsSearchFilterSort => 'Ordina';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtri di ricerca';

  @override
  String get channelHeaderSearchRecentTitle => 'Ricerche recenti';

  @override
  String get channelHeaderSearchUsersTitle => 'Utenti';

  @override
  String get channelHeaderSearchChannelsTitle => 'Canali';

  @override
  String get channelHeaderSearchValuesTitle => 'Valori';

  @override
  String get channelHeaderSearchDatesTitle => 'Date';

  @override
  String get channelHeaderSearchDefaultBadge => 'Predefinito';

  @override
  String get channelHeaderSearchClearHistory => 'Cancella';

  @override
  String get channelSearchRemoveRecent => 'Rimuovi dalle ricerche recenti';

  @override
  String get channelSearchFiltersButton => 'Filtri';

  @override
  String get channelSearchFilterMenuTitle => 'Filtra i risultati';

  @override
  String get channelSearchFilterFromLabel => 'Da una persona specifica';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Menziona una persona specifica';

  @override
  String get channelSearchFilterHasLabel =>
      'Contiene un link, un file o un contenuto incorporato';

  @override
  String get channelSearchFilterInLabel => 'In un canale specifico';

  @override
  String get channelSearchFilterDuringLabel => 'Inviato in una data';

  @override
  String get channelSearchFilterBeforeLabel => 'Inviato prima di una data';

  @override
  String get channelSearchFilterAfterLabel => 'Inviato dopo una data';

  @override
  String get channelSearchFilterPinnedLabel => 'Fissato o non fissato';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Per tipo di autore';

  @override
  String get channelSearchDateToday => 'Oggi';

  @override
  String get channelSearchDateYesterday => 'Ieri';

  @override
  String get channelSearchTabMessages => 'Messaggi';

  @override
  String get channelSearchTabImages => 'Immagini';

  @override
  String get channelSearchTabPins => 'Messaggi fissati';

  @override
  String get channelSearchTabLinks => 'Link';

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
  String get channelHeaderSearchFilterDescFrom => 'un utente';

  @override
  String get channelHeaderSearchFilterDescMentions => 'un utente';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, embed, immagine, video, audio, file, sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'una data o un intervallo di date';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'una data o un intervallo di date';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'una data o un intervallo di date';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'una data o un intervallo di date';

  @override
  String get channelHeaderSearchFilterDescIn => 'un canale';

  @override
  String get channelHeaderSearchFilterDescPinned => 'vero o falso';

  @override
  String get channelHeaderSearchFilterDescAuthorType => 'utente, bot o webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'un nome host, ad es. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'parte del nome di un file allegato';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'un\'estensione di file, ad es. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'data o pertinenza';

  @override
  String get channelHeaderSearchFilterDescOrder => 'cresc. o decresc';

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
      other: '$countString risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtra per utente';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtra per contenuto';

  @override
  String get channelDetailsSearchSortBy => 'Ordina risultati per';

  @override
  String get channelDetailsSearchIn => 'Cerca in';

  @override
  String get channelDetailsSearchEmptyTitle => 'Cerca in questa conversazione';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Inserisci testo, un autore o un filtro di contenuto per trovare messaggi.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'I messaggi sono in fase di indicizzazione';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Riprova tra poco, una volta che la ricerca avrà finito di indicizzare questo ambito.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Nessun risultato';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Prova termini o filtri di ricerca diversi.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Disconnesso';

  @override
  String get channelDetailsMemberYou => 'Tu';

  @override
  String get channelDetailsSearchUsersHint => 'Cerca utenti';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Scrivi per cercare membri';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nessun utente trovato';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Nessun utente disponibile';

  @override
  String get channelDetailsDone => 'Fatto';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Mostra i messaggi che contengono:';

  @override
  String get channelDetailsRetry => 'Riprova';

  @override
  String get channelDetailsPinnedMessageTitle => 'Messaggio fissato';

  @override
  String get channelDetailsSearchResultTitle => 'Risultato ricerca';

  @override
  String get channelDetailsJumpToMessage => 'Vai al messaggio';

  @override
  String get channelDetailsUnpinMessage => 'Rimuovi dai messaggi fissati';

  @override
  String get channelDetailsCopyMessageLink => 'Copia link messaggio';

  @override
  String get channelDetailsCopyMessageId => 'Copia ID messaggio';

  @override
  String get channelDetailsMessageUnpinned =>
      'Messaggio rimosso dai messaggi fissati';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Community attuale';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'DM attuale';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Tutte le community';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Solo tutti i DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tutti i DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Solo DM aperti';

  @override
  String get channelDetailsSearchScopeOpenDms => 'DM aperti';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tutti i DM e tutte le community';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'DM aperti + community';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Cerca solo nella community attuale';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Cerca solo nel DM attuale';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'In tutte le community in cui ti trovi attualmente';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Solo in tutti i DM a cui hai mai partecipato';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'In tutti i DM a cui hai mai partecipato';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'In tutte le tue chat dirette aperte';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'In tutte le chat dirette aperte';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'In tutte le tue chat private e in tutte le community in cui ti trovi';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'In tutte le chat dirette aperte + in tutte le community in cui sei attualmente';

  @override
  String get channelDetailsSearchSortNewest => 'Più recenti prima';

  @override
  String get channelDetailsSearchSortOldest => 'Dal meno recente';

  @override
  String get channelDetailsSearchSortRelevance => 'Più rilevanti';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Mostra prima i messaggi più recenti';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Mostra prima i messaggi meno recenti';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Mostra prima i messaggi più pertinenti';

  @override
  String get channelDetailsSearchContentImage => 'Caricamento immagine';

  @override
  String get channelDetailsSearchContentVideo => 'Caricamento video';

  @override
  String get channelDetailsSearchContentAudio => 'File audio caricato';

  @override
  String get channelDetailsSearchContentFile => 'Caricamento file';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Anteprima del link o contenuto incorporato';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Solo immagini caricate';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Solo video caricati';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Solo file audio caricati';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Qualsiasi allegato caricato';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL digitato nel testo del messaggio';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Anteprime generate e contenuti incorporati avanzati, non file caricati';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker allegato al messaggio';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tipi';
  }

  @override
  String get personalNotesTitle => 'Note personali';

  @override
  String get personalNotesSubtitle =>
      'Il tuo spazio privato per pensieri e promemoria';

  @override
  String groupDmWelcome(String displayName) {
    return 'Benvenuto in $displayName. Aggiungi amici per animare il gruppo.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Modifica gruppo';

  @override
  String get groupDmWelcomeAddFriends => 'Aggiungi amici al gruppo';

  @override
  String get dmGroupInvites => 'Inviti';

  @override
  String get groupDmEditTitle => 'Modifica gruppo';

  @override
  String get groupDmGroupName => 'Nome del gruppo';

  @override
  String get groupDmMyGroup => 'Il mio gruppo';

  @override
  String get groupDmGroupNameMaxLength =>
      'Il nome del gruppo non può superare i 100 caratteri';

  @override
  String get groupDmGroupIcon => 'Icona gruppo';

  @override
  String get groupDmUploadIcon => 'Carica icona';

  @override
  String get groupDmChangeIcon => 'Cambia icona';

  @override
  String get groupDmRemoveIcon => 'Rimuovi icona';

  @override
  String get groupDmUpdated => 'Gruppo aggiornato';

  @override
  String get groupDmUpdateFailed =>
      'Impossibile aggiornare il gruppo. Riprova.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Le icone animate non sono supportate. Usa un\'immagine statica.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Le icone animate non sono supportate';

  @override
  String get groupDmIconFileTooLargeTitle =>
      'Il file dell\'icona è troppo grande';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'L\'icona è troppo grande. Scegli un file più piccolo di $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Formato icona non supportato';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Tipo di file non supportato.';

  @override
  String get groupDmInvalidImage => 'Immagine non valida';

  @override
  String get groupDmInvalidImageBody =>
      'L\'immagine non è valida. Provane un\'altra.';

  @override
  String get groupDmAddFriends => 'Aggiungi';

  @override
  String get groupDmOrSendInvite => 'o invia un invito a un amico:';

  @override
  String get groupDmGenerateInviteLink => 'Genera link d\'invito';

  @override
  String get groupDmCreateInvite => 'Crea';

  @override
  String get groupDmInviteExpires24Hours => 'Il tuo invito scade tra 24 ore';

  @override
  String get groupDmAddFriendFailed =>
      'Non è stato possibile aggiungere questo amico al gruppo. Riprova.';

  @override
  String get groupDmGroupFull =>
      'Questo gruppo è al completo. Rimuovi qualcuno prima di aggiungere altre persone.';

  @override
  String get groupDmRateLimited =>
      'Stai andando troppo veloce. Attendi un momento e riprova.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Non è stato possibile generare un link d\'invito. Riprova.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Impossibile creare un link di invito. Riprova.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Non hai il permesso di creare un invito in questo canale.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Questa community ha raggiunto il limite di inviti.';

  @override
  String get groupDmCopyInviteFailed => 'Impossibile copiare il link d\'invito';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Solo il proprietario del gruppo può gestire gli inviti.';

  @override
  String get groupDmNoInvitesCreated => 'Nessun invito creato';

  @override
  String get groupDmLoadingInvites => 'Caricamento inviti...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Impossibile caricare gli inviti. Riprova.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Revocare questo invito? L\'operazione non può essere annullata.';

  @override
  String get groupDmInviteRevoked => 'Invito revocato';

  @override
  String get groupDmRemoveFromGroup => 'Rimuovi dal gruppo';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Rimuovere $userName dal gruppo?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Rimuovi';

  @override
  String get groupDmRemovedFromGroup => 'Rimosso dal gruppo';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName è ancora nel gruppo. Riprova tra un attimo.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Creato da $name. Scade tra $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Questo è l\'inizio di $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Scriviti un messaggio';

  @override
  String channelComposerHint(String channelName) {
    return 'Scrivi in #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Scrivi a @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Scrivi a $groupName';
  }

  @override
  String get groupDmComposerHint => 'Gruppo di messaggi';

  @override
  String get composerHint => 'Messaggio';

  @override
  String get composerOpenExpressionPicker => 'Apri il selettore di espressioni';

  @override
  String get composerShowKeyboard => 'Mostra tastiera';

  @override
  String get composerCloseAttachmentPanel => 'Chiudi selezione allegati';

  @override
  String get composerSendMessage => 'Invia messaggio';

  @override
  String get chatAttachmentPanelPhotos => 'Foto';

  @override
  String get chatAttachmentPanelFiles => 'File';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Accesso alla libreria foto necessario';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Consenti l\'accesso alla libreria foto per sfogliare e allegare foto e video recenti.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Apri impostazioni';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Qui vengono mostrati solo le foto e i video che hai scelto di condividere.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Gestisci';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', in invio';

  @override
  String get messageAccessibilityFailedSuffix => ', invio non riuscito';

  @override
  String get messageAccessibilityAttachmentSummary => 'un allegato';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count allegati';
  }

  @override
  String get messageAccessibilityImageSummary => 'un\'immagine';

  @override
  String get messageAccessibilityVideoSummary => 'un video';

  @override
  String get messageAccessibilityAudioSummary => 'un file audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'adesivo $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'file $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'un allegato spoiler';

  @override
  String get messageAccessibilityEmbedSummary => 'un\'anteprima';

  @override
  String get messageAccessibilityEmptySummary => 'un messaggio';

  @override
  String get personalNotesPrivateSpace => 'Il tuo spazio privato';

  @override
  String get purgePersonalNotes => 'Cancella note personali';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Questo eliminerà definitivamente ogni messaggio e allegato nelle tue note personali. Non sarà possibile annullare questa operazione.';

  @override
  String get purgePersonalNotesConfirmButton => 'Svuota';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Eliminati $count messaggi dalle note personali';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Le note personali erano già vuote';

  @override
  String get purgePersonalNotesFailed =>
      'Impossibile svuotare le note personali';

  @override
  String get userSettingsGroupYourAccount => 'Il tuo account';

  @override
  String get userSettingsGroupBilling => 'Fatturazione';

  @override
  String get userSettingsGroupApplication => 'Applicazione';

  @override
  String get userSettingsGroupDeveloper => 'Sviluppatore';

  @override
  String get userSettingsGroupStaffOnly => 'Solo staff';

  @override
  String get userSettingsSearchPlaceholder => 'Cerca nelle impostazioni...';

  @override
  String get userSettingsSearchClear => 'Cancella ricerca';

  @override
  String get userSettingsSearchNoResults => 'Nessuna impostazione trovata';

  @override
  String get userSettingsCopyLinkToSection => 'Copia il link alla sezione';

  @override
  String get userSettingsCopyLinkToPage => 'Copia il link alla pagina';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Pagina $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profilo';

  @override
  String get userSettingsNavSecurityLogin => 'Sicurezza e accesso';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Regali';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Completa la registrazione del tuo account';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Rivendica il tuo account per riscattare o gestire i codici regalo Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Riscatta un regalo';

  @override
  String get giftSettingsRedeemDescription =>
      'Inserisci un codice regalo per riscattare Plutonium per il tuo account.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Inserisci codice regalo…';

  @override
  String get giftSettingsRedeemButton => 'Riscatta';

  @override
  String get giftSettingsRedeemSuccess =>
      'Regalo riscattato con successo. Goditi il tuo Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Regali acquistati';

  @override
  String get giftSettingsPurchasedDescription =>
      'Gestisci i tuoi codici regalo Plutonium acquistati. Condividi l\'URL del regalo con qualcuno di speciale o riscattalo per te!';

  @override
  String get giftSettingsEmptyTitle => 'Ancora nessun regalo';

  @override
  String get giftSettingsEmptyDescription =>
      'Acquista un regalo Plutonium dalla scheda Plutonium da condividere con gli amici.';

  @override
  String get giftSettingsGoToPlutonium => 'Vai a Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Impossibile caricare l\'inventario regali';

  @override
  String get giftSettingsLoadFailedDescription => 'Riprova più tardi.';

  @override
  String get giftSettingsTryAgain => 'Riprova';

  @override
  String get giftSettingsGiftUrl => 'URL regalo';

  @override
  String get giftSettingsCopy => 'Copia';

  @override
  String get giftSettingsCopied => 'Copiato';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Acquistato il $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Riscatto il $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Riscatto da $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Regalo già riscattato';

  @override
  String get giftSettingsRedeemForYourself => 'Riscatta per te';

  @override
  String get giftSettingsShareWithFriend => 'Condividi con un amico';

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
  String get premiumMonthly => 'Mensile';

  @override
  String get premiumYearly => 'Annuale';

  @override
  String get premiumBuyGift => 'Acquista regalo';

  @override
  String get premiumScrollPrompt =>
      'Scorri verso il basso per vedere tutti i vantaggi inclusi con Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratis o Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftBannerOne =>
      'Hai un nuovo codice regalo che ti aspetta!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Hai $count nuovi codici regalo in attesa!';
  }

  @override
  String get premiumViewGifts => 'Visualizza regali';

  @override
  String get premiumReadyToUpgrade => 'Vuoi fare l\'upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Vuoi fare un regalo?';

  @override
  String get premiumManageSubscription => 'Gestisci abbonamento';

  @override
  String get premiumRedeemGiftCode => 'Riscatta codice regalo';

  @override
  String get premiumGiftBadge => 'Regalo';

  @override
  String get premiumCancelSubscriptionTitle => 'Disdire l’abbonamento?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Manterrai i tuoi vantaggi fino alla prossima data di rinnovo, poi avrai un periodo di tolleranza di 3 giorni per riabbonarti e mantenere la tua cronologia di abbonato.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Disdici abbonamento';

  @override
  String get premiumPurchaseHistoryTitle => 'Cronologia acquisti';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Le tue fatture recenti. Per cambiare il metodo di pagamento del tuo abbonamento, aggiungine o scegline uno nel portale di fatturazione e impostalo come predefinito.';

  @override
  String get premiumManagePaymentMethods => 'Gestisci i metodi di pagamento';

  @override
  String get premiumSelfServeRefundButton => 'Rimborsa l\'ultimo acquisto';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Con l\'acquisto, accetti i <terms>Termini di servizio</terms> e l\'<privacy>Informativa sulla privacy</privacy>.',
      'terms': 'Con l\'acquisto, accetti i <terms>Termini di servizio</terms>.',
      'other':
          'Con l\'acquisto, accetti l\'<privacy>Informativa sulla privacy</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Con l\'acquisto, hai accettato i <terms>Termini di servizio</terms> e l\'<privacy>Informativa sulla privacy</privacy>.',
      'terms':
          'Con l\'acquisto, hai accettato i <terms>Termini di servizio</terms>.',
      'other':
          'Con l\'acquisto, hai accettato l\'<privacy>Informativa sulla privacy</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Termini di servizio</terms> e <privacy>Informativa sulla privacy</privacy>',
      'terms': '<terms>Termini di servizio</terms>',
      'other': '<privacy>Informativa sulla privacy</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Attivo fino al $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Annullamento in corso';

  @override
  String premiumCancelsOn(String date) {
    return 'Annullamento il $date. I vantaggi rimangono attivi fino ad allora.';
  }

  @override
  String get premiumReactivateSubscription => 'Riattiva';

  @override
  String premiumGiftedUntil(String date) {
    return 'Regalato fino al $date. Il rinnovo non è automatico.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Il tuo tempo in regalo è terminato. Abbonati per mantenere Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Ti verrà addebitato ora. Il tuo tempo regalo rimanente verrà aggiunto dopo il tuo periodo a pagamento, così non ne perderai nulla.';

  @override
  String get premiumComparisonFeatureColumn => 'Funzionalità';

  @override
  String get premiumDisclaimerRefund =>
      'Rimborsi self-service disponibili entro 3 giorni dal pagamento, una volta ogni 30 giorni. Il rimborso di un abbonamento ne comporta l\'annullamento. Gli acquirenti UE/SEE rinunciano al diritto di recesso di 14 giorni al momento del checkout per accedere immediatamente ai contenuti. Utilizza il pulsante di rimborso in-app anziché un chargeback. I chargeback possono limitare permanentemente il tuo account. Stripe gestisce il pagamento in modo sicuro. Non vediamo mai il numero completo della tua carta.';

  @override
  String get premiumTermsOfService => 'Termini di servizio';

  @override
  String get premiumPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Impossibile avviare il pagamento';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Si è verificato un errore durante l\'avvio del checkout. Riprova tra qualche istante.';

  @override
  String get premiumPlanUnavailable =>
      'Questo piano non è disponibile. Contatta l\'assistenza.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Questo piano non è disponibile. Contatta gli amministratori di questa istanza.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'I prezzi in questa versione dell\'app sono un po\' più alti perché il $percent di ogni pagamento copre i costi della sua distribuzione.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Completa il pagamento';

  @override
  String get premiumCompletePaymentBody =>
      'Ora verrai reindirizzato a Stripe per completare il pagamento. Torna su Fluxer una volta terminato.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Scegli un metodo di pagamento';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Paga con Pix automatico per autorizzare addebiti ricorrenti direttamente dal tuo conto bancario brasiliano. Oppure scegli usa carta per inserire una carta di credito nella schermata successiva di Stripe.';

  @override
  String get premiumUsePix => 'Usa Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Paga con UPI per impostare un e-mandato conforme alla RBI dalla tua banca indiana. In alternativa, scegli \"usa carta\" per inserire una carta di credito nella schermata successiva di Stripe.';

  @override
  String get premiumUseUpi => 'Usa UPI';

  @override
  String get premiumUseCard => 'Usa la carta';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Impossibile aprire il portale di fatturazione';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Si è verificato un problema durante l\'apertura del portale di fatturazione. Riprova tra qualche istante.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Sei già Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary include già l\'accesso permanente, quindi non è necessario un abbonamento ricorrente. Puoi comunque acquistare regali per altri.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abbonamento già esistente';

  @override
  String get premiumExistingSubscriptionBody =>
      'Abbiamo trovato un abbonamento Fluxer Plutonium esistente per questo account. Gestiscilo nel portale di fatturazione sicuro per aggiornare i dettagli di pagamento o verificare lo stato del rinnovo. Se hai appena pagato, attendi un minuto e riapri questa pagina.';

  @override
  String get premiumPurchasesDisabledTitle => 'Acquisti non disponibili';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Gli acquisti sono disabilitati per questo account. Contatta $supportEmail se pensi ci sia un errore.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Gli acquisti sono disabilitati per questo account. Contatta gli amministratori di questa istanza se pensi ci sia un errore.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Rivendica il tuo account per acquistare Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Devi verificare la tua email prima di poter acquistare Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Community';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Limite di caratteri per messaggio';

  @override
  String get premiumPerkFileUploadSize => 'Dimensione caricamento file';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Usa emoji animate';

  @override
  String get premiumPerkVideoQuality => 'Qualità video';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatar animati e banner del profilo';

  @override
  String get premiumPerkEarlyAccess => 'Accesso anticipato alle nuove funzioni';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Fino a 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly o $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'o';

  @override
  String get storePlutoniumManageHeading => 'Il tuo abbonamento';

  @override
  String get storePlutoniumCompareProfile =>
      'Un profilo separato per ogni community';

  @override
  String get storePlutoniumCompareBadge => 'Badge abbonato sul tuo profilo';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Sfondi per videochiamate che puoi salvare';

  @override
  String get storePlutoniumCompareCommunities => 'Community a cui puoi unirti';

  @override
  String get storePlutoniumCompareCharacters =>
      'Caratteri in un singolo messaggio';

  @override
  String get storePlutoniumCompareUpload => 'File più grande che puoi caricare';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Usa emoji animate nei messaggi';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Usa emoji e sticker personalizzati in qualsiasi community';

  @override
  String get storePlutoniumCompareAvatar =>
      'Avatar e banner del profilo animati';

  @override
  String get storePlutoniumCompareThemes => 'Temi personalizzati per l\'app';

  @override
  String get premiumPageTagFootnoteTags =>
      'You can only pick a tag that nobody else with the same username already has. Usernames aren\'t case sensitive, so Mina#4821 and mina#4821 count as the same.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'The #0000 tag is reserved for $productName Visionary members.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Scopri di più su Visionary.';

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
      'Emoji e sticker personalizzati in qualsiasi chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profilo animato, badge e numero personalizzato di 4 cifre';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Un profilo separato per ogni community';

  @override
  String get storePlutoniumHighlightsMore => 'E altro ancora';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Si rinnova automaticamente tramite Google Play finché non annulli.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Si rinnova automaticamente tramite l\'App Store finché non annulli.';

  @override
  String get storePlutoniumAppleEula =>
      'Condizioni d\'uso standard di Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Ripristina acquisti';

  @override
  String get storePlutoniumRestoreDone =>
      'Il tuo abbonamento a Plutonium è stato ripristinato.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Non c\'è nessun abbonamento a Plutonium da ripristinare per questo Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Impossibile ripristinare gli acquisti. Riprova tra un momento.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Hai già un abbonamento a Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'L\'Apple Account su questo dispositivo paga già Plutonium per un altro account Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium non è stato aggiunto';

  @override
  String get storePlutoniumClaimFailedBody =>
      'L\'App Store ha confermato il tuo acquisto, ma non è stato possibile aggiungere Plutonium a questo account. Tocca \"Ripristina acquisti\" per riprovare, oppure contatta l\'assistenza se continua a non funzionare.';

  @override
  String get storePlutoniumWaiting =>
      'Acquisto ricevuto. Plutonium apparirà qui una volta attivato.';

  @override
  String get storePlutoniumApprovalPending =>
      'Il tuo acquisto è in attesa di approvazione. Plutonium verrà aggiunto al tuo account una volta approvato.';

  @override
  String get storePlutoniumLoadFailed =>
      'Impossibile caricare i piani di Plutonium. Controlla la connessione e riprova.';

  @override
  String get storePlutoniumRetry => 'Riprova';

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
      'Visionary include già l\'accesso permanente, quindi non è necessario un abbonamento ricorrente.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Dashboard privacy';

  @override
  String get userSettingsNavAuthorizedApps => 'App autorizzate';

  @override
  String get userSettingsNavBlockedUsers => 'Utenti bloccati';

  @override
  String get userSettingsNavLinkedDevices => 'Dispositivi collegati';

  @override
  String get userSettingsNavConnections => 'Connessioni';

  @override
  String get userSettingsNavLookAndFeel => 'Aspetto';

  @override
  String get userSettingsNavAccessibility => 'Accessibilità';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio e video';

  @override
  String get userSettingsNavShortcuts => 'Scorciatoie';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configura il tuo microfono, gli altoparlanti e l\'elaborazione della voce.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configura la qualità della tua fotocamera e della condivisione dello schermo.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Comportamento durante le chiamate';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Controlla le richieste di conferma durante le chiamate vocali e video.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Dispositivo di input';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Dispositivo di output';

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
  String get audioAndVideoDefaultDeviceLabel => 'Predefinito';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Usa altoparlante';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Quando disattivato, l\'audio viene riprodotto tramite la capsula auricolare o le cuffie collegate.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volume ingresso';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volume d\'uscita';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Elaborazione voce';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Voce isolata';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Consigliato. Migliora l\'audio del microfono per una voce più chiara.';

  @override
  String get audioAndVideoDirectInputLabel => 'Input diretto';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Invia l\'audio senza modifiche. Ideale se usi software audio esterni.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Personalizzato';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Regola tu stesso ogni impostazione: soppressione del rumore, cancellazione dell\'eco e guadagno.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Soppressione rumore';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Nessuno';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Cancellazione dell\'eco';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Controllo automatico del guadagno';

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
  String get audioAndVideoMicTestSectionTitle => 'Prova microfono';

  @override
  String get audioAndVideoMicTestStartLabel => 'Avvia test del microfono';

  @override
  String get audioAndVideoMicTestStopLabel => 'Interrompi test del microfono';

  @override
  String get audioAndVideoCameraLabel => 'Fotocamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Rifletti fotocamera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Qualità fotocamera';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Qualità della condivisione schermo';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Frequenza fotogrammi';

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
      'Non chiedere quando nascondo la mia fotocamera';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Non chiedere quando nascondo la mia condivisione schermo';

  @override
  String get userSettingsNavNotifications => 'Notifiche';

  @override
  String get notificationsGeneralSectionTitle => 'Generale';

  @override
  String get notificationsEnableNotificationsLabel => 'Abilita notifiche';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Ricevi una notifica quando ricevi messaggi. Potrebbe essere necessario abilitare le notifiche per $productName nelle impostazioni del tuo dispositivo. Per i controlli per canale/community, apri le impostazioni di notifica dal menu di una community.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Abilita le notifiche desktop';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Usa il centro notifiche del sistema operativo. Per i controlli dei singoli canali o delle singole community, fai clic con il tasto destro sull’icona di una community e apri le impostazioni delle notifiche.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Timeout inattività notifiche push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName evita di inviare notifiche push ai tuoi dispositivi mobili quando sei al computer. Scegli per quanto tempo devi essere inattivo sul desktop prima di ricevere le notifiche push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuto';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Preferenze menzioni';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferenze menzioni nelle risposte';

  @override
  String get notificationsMentionNoPreferenceName => 'Nessuna preferenza';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'People choose whether to @mention you when they reply.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Preferisci essere @menzionato';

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
      'Preferisci non essere @menzionato';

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
  String get notificationsTtsSectionTitle => 'Notifiche con sintesi vocale';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Abilita la riproduzione vocale /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Fai leggere il tuo messaggio ad alta voce da /tts. Disattivando l\'impostazione, questi comandi rimarranno come testo normale.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Regola la velocità di riproduzione in ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Accessibilità';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Narrazione automatica dei messaggi';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Converte il contenuto in arrivo in parlato, indipendentemente dal fatto che provenga da /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Ogni canale';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Ogni messaggio in arrivo verrà letto ad alta voce, indipendentemente dal canale aperto.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Solo canale attivo';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Legge solo il canale che stai visualizzando. La lettura ti segue tra i canali.';

  @override
  String get notificationsTtsModeNeverName => 'Mai in automatico';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Rimani in silenzio a meno che qualcuno non esegua /tts manualmente.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Leggi tutti i messaggi ad alta voce';

  @override
  String get notificationsSoundsSectionTitle => 'Suoni';

  @override
  String get notificationsMasterVolumeLabel => 'Volume principale';

  @override
  String get notificationsMasterVolumeDescription =>
      'Imposta il livello per ogni effetto sonoro. Le impostazioni personalizzate per i singoli suoni ignorano questa impostazione.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Ripristina volume predefinito';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Disattiva tutti i suoni di notifica';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Le impostazioni audio delle notifiche esistenti verranno mantenute.';

  @override
  String get notificationsSoundCooldownLabel => 'Quiet follow-up messages';

  @override
  String get notificationsSoundCooldownDescription =>
      'Only the first message in a conversation plays a sound. Messages that follow soon after arrive silently until you open it. While the app is open, messages that mention you always play a sound.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stay quiet for';

  @override
  String get notificationsShowMoreSoundEffects => 'Mostra più effetti sonori';

  @override
  String get notificationsShowFewerSoundEffects => 'Mostra meno effetti sonori';

  @override
  String get notificationsPreviewSound => 'Riproduci suono';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume per suono';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Imposta volumi personalizzati per i singoli suoni. I suoni senza un\'impostazione personalizzata seguono il volume principale.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Override del volume personalizzato attivi: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Segui master • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Ripristina $label al volume principale';
  }

  @override
  String get notificationsResetAllOverrides => 'Ripristina tutte le modifiche';

  @override
  String notificationsMuteSound(String label) {
    return 'Disattiva il suono $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Riattiva il suono $label';
  }

  @override
  String get notificationsSoundMessage => 'Notifiche messaggi community';

  @override
  String get notificationsSoundDirectMessage => 'Notifiche messaggi diretti';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifiche messaggi canale attuale';

  @override
  String get notificationsSoundMute => 'Microfono disattivato';

  @override
  String get notificationsSoundUnmute => 'Microfono riattivato';

  @override
  String get notificationsSoundDeaf => 'Audio disattivato';

  @override
  String get notificationsSoundUndeaf => 'Audio riattivato';

  @override
  String get notificationsSoundUserJoin => 'L\'utente si unisce al canale';

  @override
  String get notificationsSoundUserLeave => 'L’utente lascia il canale';

  @override
  String get notificationsSoundUserMove => 'Utente ha spostato il canale';

  @override
  String get notificationsSoundViewerJoin => 'Spettatore si unisce allo stream';

  @override
  String get notificationsSoundViewerLeave => 'Spettatore abbandona lo stream';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Connessione vocale interrotta';

  @override
  String get notificationsSoundIncomingRing => 'Chiamata in arrivo';

  @override
  String get notificationsSoundCameraOn => 'Fotocamera attiva';

  @override
  String get notificationsSoundCameraOff => 'Fotocamera disattivata';

  @override
  String get notificationsSoundScreenShareStart => 'Avvio condivisione schermo';

  @override
  String get notificationsSoundScreenShareStop =>
      'Arresto della condivisione schermo';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Impossibile aggiornare il timeout delle notifiche push. Riprova.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Impossibile aggiornare la preferenza per le menzioni. Riprova.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifiche bloccate';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Impossibile attivare le notifiche. Concedi l\'autorizzazione per le notifiche per continuare.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Provider push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributore';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Non selezionato';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Scegli il distributore';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Cambia distributore push';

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
  String get notificationsPushDeliveryRelayLabel => 'Relay Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'In uso';

  @override
  String get notificationsPushDeliveryRelayOff => 'Disattivato';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Non usato';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relay per le notifiche push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider recapita le notifiche push solo tramite il proprio servizio, quindi quelle di questo dispositivo passano dal relay di Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Usa il relay push di Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Disattivandolo, la registrazione push di questo dispositivo viene rimossa e il dispositivo smette di ricevere notifiche push.';

  @override
  String get pushRelayConsentTitle => 'Relay per le notifiche push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider recapita le notifiche push solo tramite il proprio servizio, quindi quelle di questo dispositivo passano dal relay di Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Accetta l\'';

  @override
  String get pushRelayConsentNoticeLink =>
      'informativa sulla privacy del relay push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' per attivare le notifiche push su questo dispositivo. Devi accettare una sola volta per dispositivo.';

  @override
  String get pushRelayConsentAgree => 'Accetta e continua';

  @override
  String get pushRelayConsentDecline => 'Non ora';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Lingua e ora';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Lingua dell\'interfaccia';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Scegli la lingua da usare nell\'app';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Formato ora';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Scegli come visualizzare l\'ora nell\'app';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Selezione formato ora';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatico';

  @override
  String get languageAndTimeTimeFormat12Hour => 'Formato a 12 ore';

  @override
  String get languageAndTimeTimeFormat24Hour => 'Formato a 24 ore';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Formato orario della lingua dell’app: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Formato orario del sistema: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Usa le impostazioni internazionali del sistema per il formato dell\'ora';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Impossibile aggiornare il formato dell\'ora';

  @override
  String get userSettingsNavDefaultApps => 'App predefinite';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Browser web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Scegli quale browser si apre quando tocchi un link.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Se un\'app è installata per un sito, i link si apriranno prima in quell\'app.';

  @override
  String get defaultAppsWebBrowserInApp => 'Browser in-app';

  @override
  String get defaultAppsWebBrowserExternal => 'Browser esterno';

  @override
  String get userSettingsNavAppIcon => 'Icona dell\'app';

  @override
  String get appIconSectionTitle => 'Icona dell\'app';

  @override
  String get appIconSectionDescription =>
      'Scegli quale icona appare nella schermata Home.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Scegli quale icona appare nella schermata Home. Cambiare l\'icona riavvia l\'app.';

  @override
  String get appIconAndroidChangeTitle => 'Cambiare l\'icona dell\'app?';

  @override
  String get appIconAndroidChangeDescription =>
      'Fluxer si riavvierà per applicare la nuova icona nella schermata Home.';

  @override
  String get appIconAndroidChangeConfirm => 'Cambia icona';

  @override
  String get appIconOptionDefault => 'Predefinito';

  @override
  String get appIconOptionStarfield => 'Campo stellare';

  @override
  String get appIconOptionSweden => 'Svezia';

  @override
  String get appIconOptionGreyscale => 'Scala di grigi';

  @override
  String get appIconOptionRainbow => 'Arcobaleno';

  @override
  String get appIconOptionWaves => 'Onde';

  @override
  String get appIconOptionChromaticAberration => 'Aberrazione cromatica';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalista';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalista in scala di grigi';

  @override
  String get appIconUnsupported =>
      'La modifica dell\'icona dell\'app non è disponibile su questo dispositivo.';

  @override
  String get userSettingsNavAdvanced => 'Avanzate';

  @override
  String get advancedPerformanceReportingTitle => 'Segnalazione prestazioni';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Aiuta Fluxer a correggere i bug di questa app condividendo dati sugli arresti anomali e sulle prestazioni. Questa opzione è disattivata per impostazione predefinita.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Invia segnalazioni di crash e prestazioni';

  @override
  String get advancedCrashReportingDescription =>
      'I report vengono inviati al sistema di tracciamento degli errori di Fluxer, anche quando hai effettuato l\'accesso a un\'altra istanza. Sono collegati a un ID casuale di questa installazione e non includono l\'ID del tuo account, nomi di istanze o contenuti dei messaggi.';

  @override
  String get observabilityReportingConsentTitle =>
      'Aiutaci a correggere gli arresti anomali';

  @override
  String get observabilityReportingConsentSubtitle =>
      'Fluxer si è chiuso in modo imprevisto. Inviare un report sull\'arresto anomalo ci aiuta a trovare e risolvere il problema più velocemente.';

  @override
  String get observabilityReportingConsentBody =>
      'I report includono log degli arresti anomali, errori, dati sulle prestazioni, tempi delle richieste di rete e le schermate e i tocchi che hanno portato a un problema, collegati a un ID casuale per questa installazione. Non includono mai il contenuto dei messaggi e vengono inviati solo al sistema di tracciamento degli errori di Fluxer. Puoi disattivarli in qualsiasi momento.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Per attivarla in seguito, apri Impostazioni → Avanzate → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Invia report sugli arresti anomali';

  @override
  String get observabilityReportingConsentDecline => 'Non chiedere più';

  @override
  String get observabilityReportingConsentNotNow => 'Non ora';

  @override
  String get advancedSettingsConfigure => 'Configura';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privacy';

  @override
  String get advancedSettingsCategoryAppearance => 'Aspetto';

  @override
  String get advancedSettingsCategoryAccessibility => 'Accessibilità';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Voce';

  @override
  String get advancedSettingsCategoryDeveloper => 'Sviluppatore';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Abilita selezione testo';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Consenti la selezione del testo nell\'app';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Abilita le miniature per la navigazione nei video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatura o fotogramma in tempo reale durante lo scorrimento del video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Feedback aptico';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Feedback aptico per tocchi e azioni. Non verrà sincronizzato tra i dispositivi.';

  @override
  String get advancedSettingShowNekoLabel => 'Mostra Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Gatto Neko che insegue il cursore';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Mostra Neko nell\'input della chat';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animazione zoom all\'avvio';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Rimpicciolisci il logo all\'uscita dalla schermata di avvio';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Citazioni nella schermata di avvio';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Mostra una citazione casuale nella schermata di avvio. Non viene sincronizzato tra dispositivi.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Suggerimenti tastiera';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Suggerimenti per le scorciatoie da tastiera nei tooltip';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Show Favorite channels';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Show Favorite channels in the community list and menus';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Comportamento di accesso ai canali vocali';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Conferma o doppio clic per partecipare alle chat vocali';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Richiedi doppio clic per unirti ai canali vocali';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Chiedi conferma prima di unirti ai canali vocali';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Invia automaticamente le GIF quando selezionate';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Invia automaticamente le GIF dal selettore senza conferma';

  @override
  String get advancedSettingMediaButtonsLabel => 'Pulsanti media';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Personalizza quali pulsanti e indicatori vengono visualizzati sugli allegati multimediali e negli elementi incorporati';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Carica gli allegati prima di inviare';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Inizia a caricare gli allegati non appena vengono aggiunti all\'area di testo del messaggio';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Rimuovi i parametri di tracciamento dagli URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Rimuovi automaticamente i parametri di tracciamento dagli URL nei messaggi che invii';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Fidati di tutti i link esterni';

  @override
  String get advancedSettingSearchEnginesLabel => 'Motori di ricerca';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configura i motori di ricerca utilizzati per il testo selezionato';

  @override
  String get advancedSettingTranslatorsLabel => 'Traduttori';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configura i provider di traduzione utilizzati per il testo selezionato';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Ricerca immagini inversa';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Fornitori per la ricerca immagini inversa';

  @override
  String get advancedSettingMessageActionBarLabel => 'Barra azioni messaggio';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Personalizza la barra delle azioni che appare quando passi il mouse sui messaggi';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Completamento automatico espressioni';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Definisci cosa viene visualizzato quando digiti i due punti nella casella di testo dei messaggi';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Pulsanti di input del messaggio';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Scegli quali pulsanti visualizzare nella barra di inserimento dei messaggi';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Scorri in basso quando invii un messaggio';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Scegli come scorre la chat dopo l’invio di un messaggio';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Salta la conferma di \"Segna tutti come letti\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Segna subito come letti tutti i canali non letti nella posta in arrivo, senza chiedere conferma';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Nascondi i canali silenziati per impostazione predefinita';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Nascondi i canali silenziati dalle barre laterali della community';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Mostra indicatore GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Mostra indicatore scadenza allegato';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Mostra pulsante elimina';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Mostra pulsante download';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Show Add to Favorites button on media';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Mostra il pulsante \"Nascondi anteprime\"';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Mostra barra azioni messaggio';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Mostra solo il pulsante Altro';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Mostra reazioni rapide';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Abilita Maiusc per espandere';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Mostra le emoji predefinite nel completamento automatico delle espressioni';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Mostra emoji personalizzate nel completamento automatico delle espressioni';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Mostra gli sticker nel completamento automatico delle espressioni';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Mostra pulsante GIF';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Mostra il pulsante sticker';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Mostra il pulsante emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Mostra pulsante invio';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Mostra avvisi nuovo dispositivo';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Chiedi conferma per i nuovi dispositivi audio';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Controlli del volume della connessione';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Mostra i controlli del volume dei partecipanti per dispositivo nei menu vocali';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Comportamento delle anteprime della condivisione schermo';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Comportamento delle anteprime, delle finestre separate e delle miniature degli stream';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Codec di condivisione schermo';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec video per la condivisione dello schermo';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatico (consigliato)';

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
      'Metti in pausa l\'anteprima della mia condivisione schermo in background';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Nascondi la miniatura di anteprima del mio stream';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Abilita la modalità sviluppatore';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Abilita la modalità sviluppatore';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Motore di ricerca predefinito';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Scegli quale motore di ricerca usare come predefinito quando cerchi il testo selezionato.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Motori di ricerca integrati';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Abilita o disabilita i motori di ricerca integrati. Quelli abilitati vengono visualizzati nel menu contestuale del messaggio quando il testo è selezionato.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Motori di ricerca personalizzati';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Aggiungi i tuoi motori di ricerca con un pattern URL personalizzato. Usa \"$query\" come segnaposto per il testo della ricerca.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Aggiungi motore di ricerca';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Abilita almeno un motore di ricerca qui sotto.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Rimuovi motore di ricerca';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Traduttore predefinito';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Scegli quale traduttore usare per impostazione predefinita quando traduci il testo selezionato.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Traduttori integrati';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Attiva o disattiva i traduttori integrati. I traduttori attivati appaiono nel menu contestuale del messaggio quando il testo è selezionato.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Traduttori personalizzati';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Aggiungi i tuoi traduttori con un pattern URL personalizzato. Usa \'$query\' come segnaposto per il testo da tradurre.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Aggiungi traduttore';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Abilita almeno un traduttore qui sotto.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Rimuovi traduttore';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Ricerca immagini inversa predefinita';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Scegli quale servizio di ricerca inversa delle immagini usare come predefinito quando cerchi un\'immagine.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Ricerca immagini inversa integrata';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Attiva o disattiva i fornitori integrati per la ricerca immagini inversa. I fornitori attivi compaiono nelle opzioni delle immagini.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Ricerca inversa di immagini personalizzata';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Aggiungi i tuoi provider di ricerca per immagini inversa con un pattern URL personalizzato. Usa \"$url\" come segnaposto per l\'URL dell\'immagine.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Aggiungi ricerca inversa immagini';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Cerca con $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Traduci con $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Abilita almeno un provider di ricerca inversa di immagini qui sotto.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Rimuovi ricerca inversa immagini';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Aggiungi motore di ricerca';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Modifica motore di ricerca';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Aggiungi provider di traduzione';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Modifica provider di traduzione';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Aggiungi motore di ricerca immagini inverso';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Modifica motore di ricerca immagini inverso';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nome';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Pattern URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Il mio motore di ricerca';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Il mio traduttore';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'La mia ricerca inversa di immagini';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Usa \'$query\' dove dovrebbe essere inserito il testo della ricerca.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Usa \'$query\' dove deve essere inserito il testo da tradurre.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Usa \'$url\' dove inserire l\'URL dell\'immagine.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Il nome è obbligatorio.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Il pattern URL è obbligatorio.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Il modello URL deve contenere il segnaposto \"$query\".';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Il modello URL deve contenere il segnaposto \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Il pattern URL deve essere un URL valido.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Aggiungi';

  @override
  String get advancedSettingEditSearchProviderAction => 'Modifica';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Rimuovi';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Sei sicuro di voler rimuovere $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Applicazioni';

  @override
  String get userSettingsNavAppLogs => 'Log app';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Informativa sulla privacy dell\'app Fluxer';

  @override
  String get userSettingsTitle => 'Impostazioni';

  @override
  String get userSettingsCopyAppInfo => 'Copia informazioni sull\'app';

  @override
  String get userSettingsNavDeveloperTools => 'Strumenti per sviluppatori';

  @override
  String get userSettingsNavLimitsConfig => 'Configurazione limiti';

  @override
  String get userSettingsNavFeatureFlags => 'Flag funzionalità';

  @override
  String get userSettingsNavHelp => 'Aiuto e assistenza';

  @override
  String get userSettingsNavWhatsNew => 'Novità';

  @override
  String get userSettingsJoinFluxerLabs => 'Partecipa a Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Invia feedback';

  @override
  String get userSettingsNavAppLicenses => 'Licenze app';

  @override
  String get userSettingsAppLicensesDescription =>
      'Software open source utilizzato da questa app. Questa app è creata con Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Impossibile caricare le licenze dell\'app.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenze',
      one: '1 licenza',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Esci';

  @override
  String get userSettingsLogOutConfirmTitle => 'Vuoi disconnetterti?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Puoi accedere di nuovo in qualsiasi momento.';

  @override
  String get quickSwitcherTabSearch => 'Cerca';

  @override
  String get quickSwitcherTabFriends => 'Amici';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Cerca canali, persone o community';

  @override
  String get quickSwitcherSearchFriends => 'Cerca amici';

  @override
  String get quickSwitcherNoMatchesFound => 'Nessun risultato';

  @override
  String get quickSwitcherEmptyHint =>
      'Prova un nome diverso o usa i prefissi @ / # / ! / * per filtrare i risultati.';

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
  String get quickSwitcherSectionPeople => 'Persone';

  @override
  String get quickSwitcherSectionTextChannels => 'Canali testuali';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Canali vocali';

  @override
  String get quickSwitcherSectionCommunities => 'Community';

  @override
  String get quickSwitcherHomeLabel => 'Home';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Messaggi diretti';

  @override
  String get quickSwitcherUserSettingsLabel => 'Impostazioni utente';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifiche';

  @override
  String get quickSwitcherBookmarksLabel => 'Messaggi salvati';

  @override
  String get savedMessagesEmptyBody =>
      'Bookmark a message to find it here later.';

  @override
  String get savedMessagesRemoveTooltip => 'Rimuovi dai messaggi salvati';

  @override
  String get savedMessagesAddedToast => 'Aggiunto ai messaggi salvati';

  @override
  String get savedMessagesRemovedToast => 'Rimosso dai messaggi salvati';

  @override
  String get quickSwitcherMentionsLabel => 'Menzioni';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Ancora nessun amico';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Aggiungi un amico per iniziare.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Nessun amico corrisponde alla ricerca';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Prova un nome diverso.';

  @override
  String get uiClose => 'Chiudi';

  @override
  String get chatJumpToBottom => 'Salta in fondo';

  @override
  String get chatUnreadDividerNew => 'Nuovi';

  @override
  String get uiConfirm => 'Conferma';

  @override
  String get uiUnderstood => 'Capito';

  @override
  String get uiLoading => 'Caricamento';

  @override
  String get uiSearch => 'Cerca';

  @override
  String get uiStartCall => 'Avvia chiamata';

  @override
  String get uiStartVideoCall => 'Avvia videochiamata';

  @override
  String get uiPlay => 'Riproduci';

  @override
  String get uiPause => 'Pausa';

  @override
  String get uiDownload => 'Scarica';

  @override
  String get uiMoreActions => 'Altre azioni';

  @override
  String get uiUnsavedChanges => 'Modifiche non salvate';

  @override
  String get uiReset => 'Reimposta';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Apri selettore colore';

  @override
  String get uiSelectPlaceholder => 'Seleziona';

  @override
  String get uiSearchPlaceholder => 'Cerca';

  @override
  String get uiNoOptionsFound => 'Nessuna opzione trovata';

  @override
  String get uiDismissNotification => 'Ignora notifica';

  @override
  String get uiColorPickerTitle => 'Selettore colore';

  @override
  String get mentionConfirmTitle => 'Menzionare tutti?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Questo notificherà $count membri. Continuare?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Questo notificherà $count membri online. Continuare?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Questo notificherà $count membri con il ruolo $roleName. Continuare?';
  }

  @override
  String get mentionConfirmButton => 'Menziona';

  @override
  String get composerEmojiUnavailable => 'Non puoi usare questa emoji qui.';

  @override
  String get instanceUrlLabel => 'URL istanza';

  @override
  String get instanceUrlPlaceholder => 'Inserisci URL istanza (es. fluxer.com)';

  @override
  String get instanceUrlHelper =>
      'Usa fluxer.com per l\'istanza ufficiale o l\'URL esatto di un\'istanza self-hosted.';

  @override
  String get resetToDefaultInstance => 'Ripristina a Fluxer';

  @override
  String get instanceConnect => 'Connetti';

  @override
  String get instanceConnecting => 'Connessione in corso…';

  @override
  String get instanceConnectFailed => 'Impossibile connettersi all\'istanza';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Impossibile connettersi a $domain. Riprova.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Impossibile leggere la configurazione di questa istanza. Controlla l\'indirizzo e riprova.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Questa istanza non è aggiornata per questa app. Chiedi a chi gestisce $domain di aggiornare Fluxer.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain usa una versione di Fluxer più recente di questa app. Aggiorna l\'app e riprova.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain non usa una connessione sicura (https). Fluxer si connette tramite http solo alle istanze sulla tua rete locale.';
  }

  @override
  String get instanceCompatibilityTitle => 'Impossibile usare questa istanza';

  @override
  String get instanceCompatibilityRetry => 'Riprova';

  @override
  String get instanceCompatibilityUpdateApp => 'Aggiorna l\'app';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Controlla la pagina di stato per aggiornamenti.';

  @override
  String get instanceCompatibilityStatusPageLink => 'pagina di stato';

  @override
  String get recentInstances => 'Istanze recenti';

  @override
  String removeRecentInstance(String domain) {
    return 'Rimuovi $domain dalle istanze recenti';
  }

  @override
  String get instanceSheetTitle => 'Connetti all\'istanza';

  @override
  String get changeInstance => 'Cambia';

  @override
  String get instanceConnectionRequired =>
      'Connettiti all\'istanza per accedere';

  @override
  String get guildNavbarDirectMessages => 'Messaggi diretti';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Esplora community';

  @override
  String get discoveryExplore => 'Esplora';

  @override
  String get discoveryExplorePublicCommunities => 'Esplora community pubbliche';

  @override
  String get discoveryListingSubheading =>
      'Vuoi che la tua community sia presente qui? Candidati se soddisfi i requisiti nelle impostazioni della tua community > Esplora.';

  @override
  String get discoverySearchCommunities => 'Cerca community';

  @override
  String get discoveryFilterByLanguage => 'Filtra per lingua';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Tutte le lingue';

  @override
  String get discoveryAllCategories => 'Tutti';

  @override
  String get discoveryCategoryGaming => 'Giochi';

  @override
  String get discoveryCategoryMusic => 'Musica';

  @override
  String get discoveryCategoryEntertainment => 'Intrattenimento';

  @override
  String get discoveryCategoryEducation => 'Istruzione';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Scienza e tecnologia';

  @override
  String get discoveryCategoryContentCreator => 'Creatore di contenuti';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime e manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Film e TV';

  @override
  String get discoveryCategoryOther => 'Altro';

  @override
  String get discoveryNoCommunitiesMatch => 'Nessuna community trovata.';

  @override
  String get discoveryJoinCommunity => 'Unisciti alla community';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Unito';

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
      other: '$countString membri',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Nessuna descrizione.';

  @override
  String get discoveryCommunities => 'Community';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Impossibile unirsi a questa community';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Qualcosa è andato storto. Riprova tra un momento.';

  @override
  String get discoveryJoinErrorFullTitle => 'Questa community è al completo';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Questa community ha raggiunto il limite di membri, quindi non puoi unirti al momento.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Hai raggiunto il limite di community';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Hai raggiunto il numero massimo di community. Lasciane una e riprova.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Non puoi unirti a questa community';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Sei stato bannato da questa community.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Questa community non è più disponibile';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Potrebbe aver lasciato Esplora o aver disattivato i nuovi accessi. Aggiorna la pagina e non la vedrai più.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Stai andando troppo veloce';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Attendi un momento e riprova.';

  @override
  String get guildNavbarAddCommunity => 'Aggiungi una community';

  @override
  String get guildNavbarHelp => 'Aiuto';

  @override
  String get scrollIndicatorNew => 'Novità';

  @override
  String get scrollIndicatorNewMessages => 'Nuovi messaggi';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Comprimi $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'selezionato';

  @override
  String get guildNavbarGuildUnread => 'non letto';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menzioni',
      one: '1 menzione',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'silenziato';

  @override
  String get authShowPassword => 'Mostra password';

  @override
  String get authHidePassword => 'Nascondi password';

  @override
  String get authCheckStillWorking => 'Ancora in lavorazione…';

  @override
  String get authVerificationFailed =>
      'Impossibile completare la verifica. Riprova.';

  @override
  String get chatLoadingMessages => 'Caricamento messaggi';

  @override
  String get friendsMessageFriend => 'Messaggio';

  @override
  String get friendsFriendActions => 'Azioni amico';

  @override
  String get friendsAcceptRequest => 'Accetta richiesta di amicizia';

  @override
  String get friendsDeclineRequest => 'Rifiuta richiesta di amicizia';

  @override
  String get friendsCancelRequest => 'Annulla richiesta di amicizia';

  @override
  String get friendsOpenInbox => 'Posta in arrivo';

  @override
  String get friendsPageTitle => 'I miei amici';

  @override
  String get friendsActiveNowTitle => 'Attivi ora';

  @override
  String get friendsActiveNowEmptyTitle => 'Tutto tranquillo per ora...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Quando gli amici sono attivi nei canali vocali, la loro attività apparirà qui.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Tutti';

  @override
  String get friendsTabPending => 'In sospeso';

  @override
  String get friendsTabBlocked => 'Bloccati';

  @override
  String get friendsSearchOnline => 'Cerca amici online';

  @override
  String get friendsSearchAll => 'Cerca amici';

  @override
  String get friendsSearchPending => 'Cerca richieste in sospeso';

  @override
  String get friendsSearchBlocked => 'Cerca utenti bloccati';

  @override
  String get friendsEmptySearchTitle => 'Nessun amico corrisponde alla ricerca';

  @override
  String get friendsEmptySearchBody =>
      'Prova un altro nome o controlla l\'ortografia.';

  @override
  String get friendsEmptyOnlineTitle => 'Nessun amico online';

  @override
  String get friendsEmptyOnlineBody => 'Quando saranno online, li vedrai qui.';

  @override
  String get friendsEmptyAllTitle => 'Ancora nessun amico';

  @override
  String get friendsEmptyAllBody =>
      'Dove stiamo andando, ci servono più amici.';

  @override
  String get friendsEmptyPendingTitle => 'Nessuna richiesta in sospeso';

  @override
  String get friendsEmptyPendingBody =>
      'Le richieste di amicizia in sospeso vengono visualizzate qui.';

  @override
  String get friendsEmptyBlockedBody => 'Non hai bloccato nessuno.';

  @override
  String get friendsOutgoingStatus => 'Richiesta di amicizia inviata';

  @override
  String get friendsBlockedStatus => 'Bloccato';

  @override
  String get profileRemoveFriend => 'Rimuovi amico';

  @override
  String get profileUnblockUser => 'Sblocca utente';

  @override
  String get profileAcceptFriendRequest => 'Accetta richiesta di amicizia';

  @override
  String get profileCancelFriendRequest => 'Annulla richiesta di amicizia';

  @override
  String get profileSendFriendRequest => 'Aggiungi amico';

  @override
  String get accountOverflowMenu => 'Opzioni account';

  @override
  String get navHome => 'Home';

  @override
  String get navNotifications => 'Notifiche';

  @override
  String get navYou => 'Tu';

  @override
  String get guildFolderSettingsTitle => 'Impostazioni cartella';

  @override
  String get guildFolderNameLabel => 'Nome cartella';

  @override
  String get guildFolderColorLabel => 'Colore cartella';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Mostra icona quando è chiusa';

  @override
  String get guildFolderIconLabel => 'Icona cartella';

  @override
  String get guildFolderDelete => 'Elimina cartella';

  @override
  String get guildFolderIconFolder => 'Cartella';

  @override
  String get guildFolderIconStar => 'Stella';

  @override
  String get guildFolderIconHeart => 'Cuore';

  @override
  String get guildFolderIconBookmark => 'Segnalibro';

  @override
  String get guildFolderIconGameController => 'Controller di gioco';

  @override
  String get guildFolderIconShield => 'Scudo';

  @override
  String get guildFolderIconMusicNote => 'Nota musicale';

  @override
  String get guildFolderMarkAsRead => 'Segna cartella come letta';

  @override
  String get guildBulkMuteCommunities => 'Silenzia community';

  @override
  String get guildBulkUnmuteCommunities =>
      'Rimuovi il silenziamento delle community';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Impostazioni notifiche community';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Impostazioni privacy della community';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Consenti @everyone e @here';

  @override
  String get guildBulkAllowRoleMentions => 'Consenti menzioni di ruolo';

  @override
  String get guildBulkEnableMobilePush =>
      'Abilita le notifiche push su cellulare';

  @override
  String get guildBulkDisableMobilePush =>
      'Disattiva le notifiche push su cellulare';

  @override
  String get guildBulkAllowDirectMessages => 'Consenti messaggi diretti';

  @override
  String get guildBulkBlockDirectMessages => 'Blocca messaggi diretti';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Consenti messaggi diretti dai bot';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blocca messaggi diretti dai bot';

  @override
  String get guildNavbarGroupDm => 'DM di gruppo';

  @override
  String get guildNavbarCreateChannel => 'Crea canale';

  @override
  String get guildNavbarChannelType => 'Tipo di canale';

  @override
  String get guildNavbarTextChannel => 'Canale testuale';

  @override
  String get guildNavbarTextChannelDescription =>
      'Invia messaggi, immagini, GIF ed emoji';

  @override
  String get guildNavbarVoiceChannel => 'Canale vocale';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Passa del tempo insieme con voce, video e condivisione schermo';

  @override
  String get guildNavbarLinkChannel => 'Canale link';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Accesso rapido a un sito web o una risorsa esterna';

  @override
  String get guildNavbarNameLabel => 'Nome';

  @override
  String get guildNavbarNewChannelHint => 'nuovo-canale';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Selezione del tipo di canale';

  @override
  String get guildNavbarPrivateChannel => 'Canale privato';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Solo i membri e i ruoli selezionati potranno visualizzare questo canale.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Aggiungi membri o ruoli';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Cerca membri o ruoli';

  @override
  String get guildNavbarCreateCategory => 'Crea categoria';

  @override
  String get guildNavbarNewCategoryHint => 'Nuova categoria';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Invita amici in $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'I destinatari verranno portati in #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Invites are paused in this community by an admin. While this invite can be created, it cannot be accepted until invites are re-enabled.';

  @override
  String get guildNavbarSearchFriends => 'Cerca amici';

  @override
  String get guildNavbarNoFriendsYet => 'Ancora nessun amico';

  @override
  String get guildNavbarNoResults => 'Nessun risultato';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Oppure, invia un link d\'invito a un amico:';

  @override
  String get guildNavbarInviteLink => 'Link d\'invito';

  @override
  String get guildNavbarCopy => 'Copia';

  @override
  String get guildNavbarCopied => 'Copiato!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Il tuo link d\'invito scade tra 7 giorni.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Questo link d\'invito non scade mai.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Il tuo link d\'invito scade tra $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Modifica link d\'invito';

  @override
  String get guildNavbarInviteLinkSettings => 'Impostazioni link d\'invito';

  @override
  String get guildNavbarExpireAfter => 'Scade dopo';

  @override
  String get guildNavbarMaxUses => 'Numero massimo di utilizzi';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Concedi appartenenza temporanea';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'I membri verranno rimossi quando vanno offline a meno che non venga assegnato un ruolo';

  @override
  String get guildNavbarCreateNewLink => 'Crea nuovo link';

  @override
  String get guildNavbarSent => 'Inviato';

  @override
  String get guildNavbarInvite => 'Invita';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Lascia la community';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Sei sicuro di voler lasciare questa community? Non potrai più vedere alcun messaggio.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Lascia la community';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Eliminare i tuoi messaggi in questa community?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Elimina permanentemente ogni messaggio che hai inviato qui, in ogni canale. Non può essere annullato.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Elimina i miei messaggi';

  @override
  String get guildNavbarDeletedYourMessages => 'Messaggi eliminati';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Impossibile eliminare i tuoi messaggi';

  @override
  String get guildNavbarRemoveOverride => 'Rimuovi eccezione';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Silenzioso fino al $formattedDate';
  }

  @override
  String get channelMutedHint => 'Silenziato';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Accessibile solo allo staff di $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Gli inviti sono attualmente in pausa in questa community';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Inviti in pausa dopo un presunto raid';

  @override
  String get guildNavbarDurationNever => 'mai';

  @override
  String get guildNavbarDuration30Minutes => '30 minuti';

  @override
  String get guildNavbarDuration1Hour => '1 ora';

  @override
  String get guildNavbarDuration6Hours => '6 ore';

  @override
  String get guildNavbarDuration12Hours => '12 ore';

  @override
  String get guildNavbarDuration1Day => '1 giorno';

  @override
  String get guildNavbarDuration7Days => '7 giorni';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count secondi';
  }

  @override
  String get guildNavbarNever => 'Mai';

  @override
  String get guildNavbarNoLimit => 'Nessun limite';

  @override
  String get guildNavbarOneUse => '1 utilizzo';

  @override
  String guildNavbarUses(int count) {
    return '$count usi';
  }

  @override
  String get guildMenuMarkAsRead => 'Segna come letto';

  @override
  String get guildMenuInviteMembers => 'Invita membri';

  @override
  String get guildMenuCommunitySettings => 'Impostazioni community';

  @override
  String get guildMenuEditCommunityProfile => 'Modifica profilo community';

  @override
  String get guildMenuUnmuteCommunity =>
      'Rimuovi il silenziamento della community';

  @override
  String get guildMenuMuteCommunity => 'Silenzia community';

  @override
  String get guildMenuHideMutedChannels => 'Nascondi canali silenziati';

  @override
  String get guildMenuDebugCommunity => 'Debug della community';

  @override
  String get guildMenuCopyCommunityId => 'Copia ID community';

  @override
  String get guildMenuReportCommunity => 'Segnala community';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Fino alle $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Generale';

  @override
  String get guildMenuSettingsRoles => 'Ruoli e permessi';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Sticker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sicurezza e moderazione';

  @override
  String get guildMenuSettingsActivityLog => 'Registro attività';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'Esplora';

  @override
  String get guildMenuSettingsMembers => 'Membri';

  @override
  String get guildMenuSettingsInviteLinks => 'Inviti';

  @override
  String get guildMenuSettingsBans => 'Ban';

  @override
  String get guildMenuSettingsChannels => 'Canali';

  @override
  String get guildSettingsNoPermission =>
      'Non hai il permesso di visualizzare questa scheda delle impostazioni.';

  @override
  String get guildSettingsOverviewIconTitle => 'Icona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nome';

  @override
  String get guildSettingsOverviewNameHint => 'La mia fantastica community';

  @override
  String get guildSettingsCreateRole => 'Crea ruolo';

  @override
  String get guildSettingsRolesListTitle => 'Ruoli';

  @override
  String get guildSettingsRolesNewRole => 'Nuovo ruolo';

  @override
  String get guildSettingsRolesDeleteRole => 'Elimina ruolo';

  @override
  String get guildSettingsRolesBackToRoles => 'Torna ai ruoli';

  @override
  String get guildSettingsBackToSettings => 'Torna alle impostazioni';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Modifica \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Configura le impostazioni e i permessi del ruolo';

  @override
  String get guildSettingsRolesDisplaySection => 'Visualizzazione';

  @override
  String get guildSettingsRolesRoleName => 'Nome del ruolo';

  @override
  String get guildSettingsRolesRoleColor => 'Colore ruolo';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Digita un colore (hex, rgb(), hsl() o nome) o usa il selettore.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Mostra questo ruolo separatamente';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Elenca i membri con questo ruolo in una sezione dedicata nell\'elenco dei membri.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Consenti menzioni per questo ruolo';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'I membri con il permesso \"$permission\" potranno sempre menzionare ruoli, indipendentemente da questa impostazione.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Icona del ruolo';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Carica un\'immagine o scegli un\'emoji. Accanto al nome di ogni membro compare l\'icona del suo ruolo più alto che ne ha una.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Almeno $minimumSize, fino a $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Carica icona del ruolo';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Icona attuale del ruolo, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Icona attuale del ruolo, immagine caricata';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Scegli un\'emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Carica immagine';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Rimuovi icona';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Le icone animate non sono supportate. Usa un\'immagine statica.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Questo tipo di file non è supportato. I tipi supportati sono $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Impossibile caricare questa immagine. Provane un\'altra.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Ecco come appaiono i messaggi';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Icona del ruolo, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Ritaglia l\'icona del ruolo';

  @override
  String get roleIconCropSave => 'Salva icona';

  @override
  String get roleIconCropSkip => 'Salta ritaglio';

  @override
  String get roleIconCropFailed => 'Impossibile ritagliare l\'icona. Riprova.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Trascina per riposizionare l\'icona del ruolo e usa la rotellina o il gesto a due dita per regolare lo zoom. La dimensione minima consigliata è $minimumWidth × $minimumHeight pixel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Usa questo pulsante per cancellare rapidamente tutte le autorizzazioni.';

  @override
  String get guildSettingsRolesClearPermissions => 'Cancella permessi';

  @override
  String get guildSettingsRolesPermissionsSection => 'Permessi';

  @override
  String get guildSettingsRolesSearchPermissions => 'Cerca autorizzazioni';

  @override
  String get guildSettingsRolesDenseLayout => 'Layout compatto';

  @override
  String get guildSettingsRolesComfyLayout => 'Layout ampio';

  @override
  String get guildSettingsRolesSingleColumn => 'Colonna singola';

  @override
  String get guildSettingsRolesTwoColumns => 'Due colonne';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Nessun permesso trovato';

  @override
  String get guildSettingsRolesHoistOrder => 'Ordine di visualizzazione';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Ripristina il valore predefinito';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Trascina i ruoli per personalizzare l\'ordine in cui appaiono nell\'elenco membri.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Nessun ruolo visualizzato separatamente. Abilita \"Mostra questo ruolo separatamente\" per un ruolo per visualizzarlo qui.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Ti serve il permesso \"$permission\" per modificare questi permessi';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Non puoi modificare un ruolo uguale o superiore al tuo ruolo più alto';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Non puoi concedere un permesso che non hai';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Non puoi rimuovere questo permesso perché lo rimuoveresti anche a te stesso';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Ruoli aggiornati correttamente';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Ruolo creato';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Ruolo eliminato';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Ordine di visualizzazione ripristinato al valore predefinito';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Il nome del ruolo è obbligatorio';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Assegna un nome al ruolo prima di salvare.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Impossibile creare il ruolo';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Impossibile aggiornare i ruoli';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Impossibile eliminare il ruolo';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Impossibile eliminare \"$name\". Riprova.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Impossibile reimpostare l\'ordine di visualizzazione';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Riprova tra un momento.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Sei sicuro di voler eliminare il ruolo $name? I membri con questo ruolo non lo avranno più.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Tutta la community';

  @override
  String get permissionCategoryMessagesMedia => 'Messaggi e media';

  @override
  String get permissionCategoryModeration => 'Moderazione';

  @override
  String get permissionCategoryChannelAccess => 'Accesso al canale';

  @override
  String get permissionCategoryChannelManagement => 'Gestione canali';

  @override
  String get permissionCategoryAudioVideo => 'Audio e video';

  @override
  String get permissionAdministrator => 'Amministratore';

  @override
  String get permissionAdministratorDescription =>
      'Concede tutti i permessi e ignora le restrizioni del canale. Molto sensibile.';

  @override
  String get permissionViewActivityLog => 'Visualizza registro attività';

  @override
  String get permissionViewActivityLogDescription =>
      'Visualizza il registro attività della community con modifiche e azioni di moderazione.';

  @override
  String get permissionManageCommunity => 'Gestisci community';

  @override
  String get permissionManageCommunityDescription =>
      'Modifica le impostazioni globali come nome, descrizione e icona.';

  @override
  String get permissionManageRoles => 'Gestisci ruoli';

  @override
  String get permissionManageRolesDescription =>
      'Crea, modifica o elimina i ruoli inferiori al tuo ruolo più alto. Consente anche di modificare le eccezioni ai permessi del canale.';

  @override
  String get permissionManageChannels => 'Gestisci canali';

  @override
  String get permissionManageChannel => 'Gestisci canale';

  @override
  String get permissionManageChannelDescription =>
      'Rinomina questo canale e modificane le impostazioni.';

  @override
  String get permissionManagePermissions => 'Gestisci permessi';

  @override
  String get permissionManagePermissionsDescription =>
      'Modifica le eccezioni ai permessi di ruoli e membri in questo canale.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Crea, modifica o elimina webhook per questo canale.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Visualizza l\'elenco dei membri di questo canale.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Gestisci i link di invito per questo canale.';

  @override
  String get permissionOverwriteDeny => 'Nega';

  @override
  String get permissionOverwriteInherit => 'Neutro (ereditato)';

  @override
  String get permissionOverwriteAllow => 'Consenti';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Usa questi pulsanti per impostare rapidamente tutte le autorizzazioni.';

  @override
  String get permissionManageChannelsDescription =>
      'Crea, modifica o elimina canali e categorie.';

  @override
  String get permissionKickMembers => 'Espelli membri';

  @override
  String get permissionBanMembers => 'Banna membri';

  @override
  String get permissionCreateInviteLinks => 'Crea link d’invito';

  @override
  String get permissionChangeOwnNickname => 'Cambia il tuo soprannome';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Aggiorna il tuo soprannome.';

  @override
  String get permissionManageNicknames => 'Gestisci soprannomi';

  @override
  String get permissionManageNicknamesDescription =>
      'Cambia i soprannomi degli altri membri.';

  @override
  String get permissionCreateEmojiStickers => 'Crea emoji e sticker';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Carica nuove emoji e sticker e gestisci le tue creazioni.';

  @override
  String get permissionManageEmojiStickers => 'Gestisci emoji e sticker';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Modifica o elimina emoji e sticker creati da altri membri.';

  @override
  String get permissionManageWebhooks => 'Gestisci webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'Crea, modifica o elimina webhook.';

  @override
  String get permissionSendMessages => 'Invia messaggi';

  @override
  String get permissionSendTtsMessages => 'Invia messaggi TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Invia messaggi di sintesi vocale.';

  @override
  String get permissionManageMessages => 'Gestisci messaggi';

  @override
  String get permissionManageMessagesDescription =>
      'Elimina i messaggi degli altri membri. Il permesso di fissare i messaggi è gestito separatamente.';

  @override
  String get permissionPinMessages => 'Fissa messaggi';

  @override
  String get permissionEmbedLinks => 'Incorpora link';

  @override
  String get permissionAttachFiles => 'Allega file';

  @override
  String get permissionMentionEveryone => 'Usa @everyone/@here e @ruolo';

  @override
  String get permissionMentionEveryoneDescription =>
      'Menziona tutti o qualsiasi ruolo (anche se il ruolo non è impostato come menzionabile).';

  @override
  String get permissionUseExternalEmoji => 'Usa emoji esterne';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Usa emoji da altre community.';

  @override
  String get permissionUseExternalStickers => 'Usa sticker esterni';

  @override
  String get permissionAddReactions => 'Aggiungi reazioni';

  @override
  String get permissionAddReactionsDescription =>
      'Aggiungi nuove reazioni ai messaggi.';

  @override
  String get permissionBypassSlowmode => 'Ignora modalità lenta';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignora i limiti di frequenza dei messaggi per canale.';

  @override
  String get permissionTimeOutMembers => 'Metti in timeout i membri';

  @override
  String get permissionTimeOutMembersDescription =>
      'Impedisci ai membri di inviare messaggi, reagire e partecipare alle chat vocali per un certo periodo.';

  @override
  String get permissionViewChannel => 'Visualizza canale';

  @override
  String get permissionViewChannelMembers => 'Visualizza membri del canale';

  @override
  String get permissionViewChannelMembersDescription =>
      'Vedi l\'elenco dei membri per i canali di questa community.';

  @override
  String get permissionConnect => 'Connetti';

  @override
  String get permissionSpeak => 'Parla';

  @override
  String get permissionStreamVideo => 'Trasmetti video';

  @override
  String get permissionUseVoiceActivity => 'Usa l\'attività vocale';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Senza questo permesso, è necessario usare il push-to-talk.';

  @override
  String get permissionPrioritySpeaker => 'Priorità di parola';

  @override
  String get permissionMuteMembers => 'Silenzia membri';

  @override
  String get permissionDeafenMembers => 'Disattiva audio membri';

  @override
  String get permissionMoveMembers => 'Sposta membri';

  @override
  String get permissionMoveMembersDescription =>
      'Trascina i membri tra i canali a cui possono accedere.';

  @override
  String get permissionSetVoiceRegion => 'Imposta regione vocale';

  @override
  String get permissionManageThreads => 'Gestisci thread';

  @override
  String get permissionManageThreadsDescription =>
      'Rinomina, archivia, blocca ed elimina i thread, imposta la loro modalità lenta e visualizza i thread privati.';

  @override
  String get permissionCreatePublicThreads => 'Crea thread pubblici';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Avvia thread visibili a tutti coloro che possono vedere il canale.';

  @override
  String get permissionCreatePrivateThreads => 'Crea thread privati';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Avvia thread solo su invito.';

  @override
  String get permissionSendMessagesInThreads => 'Invia messaggi nei thread';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Invia messaggi nei thread e nei post del forum.';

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
  String get threadErrorArchived => 'Questo thread è archiviato.';

  @override
  String get threadErrorLocked =>
      'Questo thread è bloccato. Solo i moderatori possono scrivere o riaprirlo.';

  @override
  String get threadErrorAlreadyCreated =>
      'Esiste già un thread per questo messaggio.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Questa community ha raggiunto il limite di thread attivi.';

  @override
  String get threadErrorMaxMembers =>
      'Questo thread ha raggiunto il limite di membri.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'In questo forum si può fissare un solo post.';

  @override
  String get threadErrorMaxForumTags => 'Un forum può avere al massimo 20 tag.';

  @override
  String get threadErrorTagNamesUnique =>
      'I nomi dei tag devono essere univoci.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Aggiungi un tag che tutti possano usare prima di rendere obbligatori i tag.';

  @override
  String get threadErrorTagRequired => 'Scegli almeno un tag per questo post.';

  @override
  String get threadErrorUnknownTag => 'Uno dei tag selezionati non esiste più.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Queste impostazioni di notifica non sono valide per un thread.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'I post sono ancora in fase di indicizzazione. Riprova tra un momento.';

  @override
  String get threadErrorInvalidChannelType =>
      'Questa azione non è disponibile in questo canale.';

  @override
  String get threadCreate => 'Crea thread';

  @override
  String get threadName => 'Nome del thread';

  @override
  String get threadNameRequired => 'Dai un nome al thread.';

  @override
  String get threadNewThreadPlaceholder => 'Nuovo thread';

  @override
  String get threadPrivate => 'Thread privato';

  @override
  String get threadPrivateDescription =>
      'Solo le persone che inviti e i moderatori possono vedere questo thread.';

  @override
  String get threadStarterMessage => 'Messaggio';

  @override
  String get threadStarterMessagePlaceholder =>
      'Inserisci un messaggio per iniziare la conversazione!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Potrai avviare un altro thread tra $seconds secondi.',
      one: 'Potrai avviare un altro thread tra 1 secondo.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Impossibile avviare il thread: $detail';
  }

  @override
  String get threadBrowserTitle => 'Thread';

  @override
  String get threadBrowserActive => 'Attivi';

  @override
  String get threadBrowserArchived => 'Chiusi';

  @override
  String get threadBrowserJoined => 'Seguiti';

  @override
  String get threadBrowserOtherActive => 'Altri thread attivi';

  @override
  String get threadBrowserPublic => 'Thread pubblici';

  @override
  String get threadBrowserPrivate => 'Thread privati';

  @override
  String get threadBrowserEmpty =>
      'Non ci sono thread. Resta concentrato su una conversazione con un thread, un canale testuale temporaneo.';

  @override
  String get threadBrowserArchivedEmpty => 'Non ci sono thread chiusi.';

  @override
  String get threadBrowserLoadMore => 'Carica altro';

  @override
  String get threadBrowserSearch => 'Cerca thread';

  @override
  String get threadBrowserSearchEmpty => 'Nessun thread corrispondente';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Prova un nome diverso o controlla l\'altra scheda.';

  @override
  String get threadBrowserSearchFailed =>
      'Impossibile cercare i thread. Riprova più tardi.';

  @override
  String get threadBrowserSearchIndexing =>
      'La ricerca si sta preparando per questa community. Nuovo tentativo a breve...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi',
      one: '1 messaggio',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Alcuni ruoli menzionati non sono stati aggiunti a questo thread.';

  @override
  String get threadMembers => 'Membri del thread';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Nessuno si è ancora unito a questo thread.';

  @override
  String threadRemoveMember(String name) {
    return 'Rimuovi $name dal thread';
  }

  @override
  String get threadJoin => 'Partecipa al thread';

  @override
  String get threadLeave => 'Lascia il thread';

  @override
  String get threadJoinNotice =>
      'Partecipa a questo thread per seguirlo nell\'elenco dei canali e ricevere notifiche.';

  @override
  String get threadArchivedNotice =>
      'Questo thread è chiuso. L\'invio di un messaggio lo riaprirà.';

  @override
  String get threadLockedNotice =>
      'Questo thread è bloccato. Solo i moderatori possono inviare messaggi.';

  @override
  String get threadArchive => 'Chiudi thread';

  @override
  String get threadUnarchive => 'Riapri thread';

  @override
  String get threadLock => 'Blocca thread';

  @override
  String get threadUnlock => 'Sblocca thread';

  @override
  String get threadDelete => 'Elimina thread';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Vuoi davvero eliminare $threadName? L\'operazione non può essere annullata.';
  }

  @override
  String get threadDeleted => 'Thread eliminato';

  @override
  String get threadMarkAsRead => 'Segna come letto';

  @override
  String get threadMute => 'Silenzia thread';

  @override
  String get threadUnmute => 'Rimuovi il silenziamento del thread';

  @override
  String get threadMuted => 'Thread silenziato';

  @override
  String get threadUnmuted => 'Silenziamento del thread rimosso';

  @override
  String get threadNotificationSettings => 'Impostazioni notifiche';

  @override
  String get threadNotificationParentDefault =>
      'Usa le impostazioni predefinite del canale';

  @override
  String get threadCopyLink => 'Copia link';

  @override
  String get threadCopyId => 'Copia ID thread';

  @override
  String get threadMoreOptions => 'Altre opzioni';

  @override
  String get threadSettings => 'Impostazioni thread';

  @override
  String get threadSettingsSaved => 'Impostazioni del thread salvate';

  @override
  String get threadAutoArchive => 'Nascondi dopo inattività';

  @override
  String get threadAutoArchiveDescription =>
      'Il thread non viene più mostrato nell\'elenco dei canali dopo questo periodo di inattività.';

  @override
  String get threadDefaultAutoArchive =>
      'Nascondi dopo inattività (predefinito)';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'I nuovi thread non vengono più mostrati nell\'elenco dei canali dopo questo periodo di inattività.';

  @override
  String get threadDefaultSlowmode => 'Modalità lenta predefinita per i thread';

  @override
  String get threadAutoArchiveOneHour => '1 ora';

  @override
  String get threadAutoArchiveOneDay => '24 ore';

  @override
  String get threadAutoArchiveThreeDays => '3 giorni';

  @override
  String get threadAutoArchiveOneWeek => '1 settimana';

  @override
  String get threadInvitable => 'Consenti a chiunque di invitare';

  @override
  String get threadInvitableDescription =>
      'I membri di questo thread privato possono aggiungere altre persone.';

  @override
  String threadStartedBy(String name) {
    return 'Avviato da $name';
  }

  @override
  String get threadStarterDeleted => 'Messaggio originale eliminato.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username ha avviato un thread: $threadLink. Vedi $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tutti i thread';

  @override
  String get systemThreadCreatedThreadFallback => 'un thread';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username ha avviato un thread.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Nessuna emoji personalizzata ancora.';

  @override
  String get guildSettingsStickersEmpty =>
      'Nessun adesivo personalizzato ancora.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Verifica membri';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Scegli cosa devono avere i membri prima di poter pubblicare messaggi o inviare messaggi diretti ai membri della community.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'I membri con ruoli possono ignorare questi controlli. Per gli spazi pubblici, consigliamo di abilitare la verifica.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Le community elencate in Esplora devono richiedere almeno la verifica dell’email. Non puoi scegliere \"Nessuno\" finché la tua community è elencata in Esplora.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Contenuti per adulti e avvisi sui contenuti';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configura la marcatura dei contenuti per adulti e gli avvisi sui contenuti opzionali per i membri.';

  @override
  String get guildSettingsModerationMatureToggle => 'Contenuti per adulti';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Segna questa community come contenente contenuti per adulti.';

  @override
  String get guildSettingsVerificationNone => 'Nessuno';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Nessuna verifica richiesta.';

  @override
  String get guildSettingsVerificationLow => 'Basso';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Richiede un indirizzo email verificato.';

  @override
  String get guildSettingsVerificationMedium => 'Media';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Richiede un indirizzo email verificato e un account di almeno 5 minuti.';

  @override
  String get guildSettingsVerificationHigh => 'Alta';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Richiede tutti i requisiti del livello medio e l’appartenenza alla community da almeno 10 minuti.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Tieni traccia delle azioni dei moderatori in tutta la community.';

  @override
  String get guildSettingsAuditLogEmpty => 'Ancora nessuna voce nel registro';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Qui verranno visualizzate le azioni di moderazione e le modifiche della community.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tutti gli utenti';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Tutte le azioni';

  @override
  String get guildSettingsAuditLogNoReason => 'Nessun motivo fornito.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Utente sconosciuto';

  @override
  String get guildSettingsAuditLogReason => 'Motivo';

  @override
  String get guildSettingsAuditLogSomeone => 'qualcuno';

  @override
  String get guildSettingsAuditLogSomething => 'qualcosa';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entità sconosciuta';

  @override
  String get guildSettingsAuditLogNothing => 'niente';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Destinazione sconosciuta';

  @override
  String get auditLogActionGuildUpdate => 'Community aggiornata';

  @override
  String get auditLogActionChannelCreate => 'Canale creato';

  @override
  String get auditLogActionChannelUpdate => 'Canale aggiornato';

  @override
  String get auditLogActionChannelDelete => 'Canale eliminato';

  @override
  String get auditLogActionThreadCreate => 'Thread creato';

  @override
  String get auditLogActionThreadUpdate => 'Thread aggiornato';

  @override
  String get auditLogActionThreadDelete => 'Thread eliminato';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Sovrascrittura canale aggiunta';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Sovrascrittura canale aggiornata';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Sovrascrittura canale rimossa';

  @override
  String get auditLogActionMemberKick => 'Membro espulso';

  @override
  String get auditLogActionMemberPrune => 'Membri potati';

  @override
  String get auditLogActionMemberBanAdd => 'Membro bannato';

  @override
  String get auditLogActionMemberBanRemove => 'Ban del membro revocato';

  @override
  String get auditLogActionMemberUpdate => 'Membro aggiornato';

  @override
  String get auditLogActionMemberRoleUpdate => 'Ruoli del membro aggiornati';

  @override
  String get auditLogActionMemberMove => 'Membro spostato';

  @override
  String get auditLogActionMemberDisconnect => 'Membro disconnesso';

  @override
  String get auditLogActionBotAdd => 'Bot aggiunto';

  @override
  String get auditLogActionRoleCreate => 'Ruolo creato';

  @override
  String get auditLogActionRoleUpdate => 'Ruolo aggiornato';

  @override
  String get auditLogActionRoleDelete => 'Ruolo eliminato';

  @override
  String get auditLogActionInviteCreate => 'Invito creato';

  @override
  String get auditLogActionInviteUpdate => 'Invito aggiornato';

  @override
  String get auditLogActionInviteDelete => 'Invito eliminato';

  @override
  String get auditLogActionWebhookCreate => 'Webhook creato';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook aggiornato';

  @override
  String get auditLogActionWebhookDelete => 'Webhook eliminato';

  @override
  String get auditLogActionEmojiCreate => 'Emoji creata';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji aggiornata';

  @override
  String get auditLogActionEmojiDelete => 'Emoji eliminata';

  @override
  String get auditLogActionStickerCreate => 'Sticker creato';

  @override
  String get auditLogActionStickerUpdate => 'Sticker aggiornato';

  @override
  String get auditLogActionStickerDelete => 'Sticker eliminato';

  @override
  String get auditLogActionSoundboardSoundCreate => 'Sound added';

  @override
  String get auditLogActionSoundboardSoundUpdate => 'Sound updated';

  @override
  String get auditLogActionSoundboardSoundDelete => 'Sound deleted';

  @override
  String get auditLogActionMessageDelete => 'Messaggio eliminato';

  @override
  String get auditLogActionMessageBulkDelete => 'Messaggi eliminati';

  @override
  String get auditLogActionMessagePin => 'Messaggio fissato';

  @override
  String get auditLogActionMessageUnpin =>
      'Messaggio rimosso dai messaggi fissati';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor ha aggiornato le impostazioni della community.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor ha creato il canale $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor ha aggiornato il canale $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor ha eliminato il canale $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor ha avviato il thread $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor ha aggiornato il thread $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor ha eliminato il thread $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor ha aggiunto permessi del canale per $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha aggiunto permessi del canale per $target in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor ha aggiornato i permessi del canale per $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha aggiornato i permessi del canale per $target in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor ha rimosso i permessi del canale per $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha rimosso i permessi del canale per $target in $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor ha espulso $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor ha bannato $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor ha rimosso il ban a $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor ha aggiornato $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor ha aggiornato i ruoli per $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor ha eliminato i membri inattivi.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor ha eliminato i membri inattivi da $days giorni.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor ha spostato $target in un altro canale vocale.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha spostato $target nel canale $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ha disconnesso $target dalla voce.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor ha aggiunto il bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor ha creato il ruolo $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor ha aggiornato il ruolo $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor ha eliminato il ruolo $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor ha creato l\'invito $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha creato l\'invito $target per il canale $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor ha aggiornato l\'invito $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha aggiornato l\'invito $target per il canale $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor ha eliminato l\'invito $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ha eliminato l\'invito $target per il canale $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor ha creato il webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor ha aggiornato il webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor ha eliminato il webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor ha aggiunto l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor ha aggiornato l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor ha eliminato l\'emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor ha aggiunto lo sticker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor ha aggiornato lo sticker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor ha eliminato lo sticker $target.';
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
    return '$actor ha eliminato un messaggio.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor ha eliminato un messaggio in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor ha eliminato più messaggi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor ha eliminato $count messaggi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor ha eliminato più messaggi in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor ha eliminato $count messaggi in $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor ha fissato un messaggio.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor ha fissato un messaggio in $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor ha rimosso il fissaggio di un messaggio.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor ha rimosso il fissaggio di un messaggio in $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ha eseguito un\'azione di controllo su $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Aggiornato $field da $oldValue a $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Impostato $field a $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Pulito $field (era $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Aggiornato $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Rinominata la community in $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Aggiornata l\'icona della community.';

  @override
  String get auditLogChangePausedInvites => 'Ha sospeso gli inviti.';

  @override
  String get auditLogChangeResumedInvites => 'Ha riattivato gli inviti.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Ha attivato il banner separato.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Ha disattivato il banner separato.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Ha consentito nomi flessibili per i canali testuali.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Ha smesso di consentire nomi flessibili per i canali testuali.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Ha nascosto la corona del proprietario della community.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Ha smesso di nascondere la corona del proprietario della community.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Ha consentito ad altri di clonare le emoji di questa community.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Ha smesso di consentire ad altri di clonare le emoji di questa community.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Ha consentito ad altri di clonare gli sticker di questa community.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Ha smesso di consentire ad altri di clonare gli sticker di questa community.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Rinominato il canale in $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Pulito l\'argomento.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Argomento aggiornato a $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Contenuti per adulti abilitati.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Contenuti per adulti disabilitati.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Impostato nickname a $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Rimosso nickname $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Membro silenziato.';

  @override
  String get auditLogChangeUnmutedMember => 'Membro non più silenziato.';

  @override
  String get auditLogChangeDeafenedMember => 'Membro escluso dall\'audio.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Membro non più escluso dall\'audio.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Aggiunti $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Rimosso $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Impostata l\'icona del ruolo su $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Modificata l\'icona del ruolo da $oldEmoji a $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Rimossa l\'icona del ruolo';

  @override
  String get auditLogChangeRoleIconSet =>
      'Impostata un\'icona personalizzata per il ruolo';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Modificata l\'icona personalizzata del ruolo';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Rimossa l\'icona personalizzata del ruolo';

  @override
  String auditLogOptionChannel(String value) {
    return 'Canale: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Messaggio: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Invitato da $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminati $count messaggi.',
      one: 'Eliminato $count messaggio.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rimossi $count membri.',
      one: 'Rimosso $count membro.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'Questo invito non scade mai.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Concede l\'adesione temporanea.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Concede l\'adesione permanente.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Visualizza e gestisci tutti i webhook configurati nella tua community.';

  @override
  String get guildSettingsWebhooksEmpty => 'Nessun webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Questa community non ha ancora webhook. Vai su $channelSettingsPath per crearne uno.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Ti serve il permesso \"$permission\" per visualizzare e modificare i webhook per questa community.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Impossibile caricare i webhook';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Si è verificato un errore durante il caricamento dei webhook. Riprova.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook aggiornati';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Impossibile aggiornare i webhook';

  @override
  String get guildSettingsUnknownChannel => 'Canale sconosciuto';

  @override
  String get guildSettingsCopiedUrl => 'URL copiato negli appunti';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Rendi la tua community visibile in Esplora, così altri potranno trovarla e unirsi.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Membri insufficienti';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      many: '$count membri',
      one: '$count membro',
    );
    return 'La tua community deve avere almeno $_temp0 per poter essere elencata in Esplora.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Stato:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'In sospeso';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Approvato';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Rifiutato';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Rimosso';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'La tua community è elencata in Esplora. Puoi aggiornare i dettagli della scheda qui sotto o ritirarla per rimuoverla.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'La tua candidatura è in attesa di valutazione. Puoi comunque aggiornare i dettagli della scheda o ritirare la candidatura.';

  @override
  String get guildSettingsDiscoveryCategory => 'Categoria';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Scegli la categoria che descrive meglio la tua community. Puoi cambiarla in qualsiasi momento.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Lingua principale';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'La lingua parlata dalla maggior parte della tua community. Viene usata per filtrare i risultati in Esplora.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Descrizione';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Descrivi la tua community';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'È richiesta una descrizione.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'La descrizione deve essere di almeno $minLength caratteri.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'La descrizione non può superare i $maxLength caratteri.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Tag personalizzati';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Fino a $maxTags tag aiutano le persone a trovare la tua community. Compaiono quando le persone cercano in Esplora.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Aggiungi un tag e premi Invio';

  @override
  String get guildSettingsDiscoveryAddTag => 'Aggiungi';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Rimuovi tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Impossibile aggiungere il tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'I tag devono essere alfanumerici e avere una lunghezza compresa tra 2 e $maxLength caratteri.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Puoi aggiungere solo fino a $maxTags tag.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Applica';

  @override
  String get guildSettingsDiscoverySave => 'Salva';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Ritira';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Candidatura per Esplora inviata';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Scheda in Esplora aggiornata';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Candidatura per Esplora ritirata';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Impossibile ritirare la candidatura';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Riprova tra un momento.';

  @override
  String get guildSettingsMembersSearchHint => 'Cerca per nome utente o ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count membri';
  }

  @override
  String get guildMembersRecentTitle => 'Membri recenti';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Visualizzazione di $displayedCount di $totalCount membri totali';
  }

  @override
  String get guildMembersSort => 'Ordina';

  @override
  String get guildSettingsMembersSortNewest => 'Più recenti prima';

  @override
  String get guildMembersSortOldest => 'Dal meno recente';

  @override
  String get guildMembersColumnName => 'Nome';

  @override
  String get guildMembersColumnMemberSince => 'Membro dal';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Iscritto a $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metodo di accesso';

  @override
  String get guildMembersColumnRoles => 'Ruoli';

  @override
  String get guildMembersFilterMemberSince => 'Filtra per data iscrizione';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtra per data di creazione account';

  @override
  String get guildMembersFilterJoinMethod => 'Filtra per metodo di iscrizione';

  @override
  String get guildMembersFilterRoles => 'Filtra per ruoli';

  @override
  String get guildMembersFilterAll => 'Tutti';

  @override
  String get guildMembersFilterPast1Hour => 'Ultima ora';

  @override
  String get guildMembersFilterPast24Hours => 'Ultime 24 ore';

  @override
  String get guildMembersFilterPast7Days => 'Ultimi 7 giorni';

  @override
  String get guildMembersFilterPast2Weeks => 'Ultime 2 settimane';

  @override
  String get guildMembersFilterPast3Weeks => 'Ultime 3 settimane';

  @override
  String get guildMembersFilterPast4Weeks => 'Ultime 4 settimane';

  @override
  String get guildMembersFilterPast3Months => 'Ultimi 3 mesi';

  @override
  String get guildMembersFilterCustomRange => 'Intervallo personalizzato...';

  @override
  String get guildMembersDateRangeTitle => 'Intervallo di date personalizzato';

  @override
  String get guildMembersDateAfter => 'Dopo il';

  @override
  String get guildMembersDateBefore => 'Prima del';

  @override
  String get guildMembersClearAll => 'Cancella tutto';

  @override
  String get guildMembersRowsPerPage => 'Righe per pagina';

  @override
  String get guildMembersEmptySearch => 'Nessuno corrisponde alla ricerca.';

  @override
  String get guildMembersLoadError =>
      'Si è verificato un errore durante il caricamento dei membri. Riprova più tardi.';

  @override
  String get guildMembersIndexing => 'Indicizzazione dei membri in corso…';

  @override
  String get guildMembersJoinSourceCreator => 'Creatore della community';

  @override
  String get guildMembersJoinSourceInvite => 'Invita';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Invita ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Invitato da $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL personalizzato';

  @override
  String get guildMembersJoinSourceBotInvite => 'Invito bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin =>
      'Amministratore piattaforma';

  @override
  String get guildMembersJoinSourceDiscovery => 'Esplora';

  @override
  String get guildMembersJoinMethodUnknown => 'Sconosciuto';

  @override
  String get guildMembersCommunityOwner => 'Proprietario della community';

  @override
  String get guildMembersViewAllRoles => 'Visualizza tutti i ruoli';

  @override
  String get guildMembersJoinedJustNow => 'Adesso';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti fa',
      one: '1 minuto fa',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore fa',
      one: '1 ora fa',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Membri';

  @override
  String get guildSettingsInvitesTitle => 'Inviti';

  @override
  String get guildSettingsInvitesDescription =>
      'Visualizza tutti gli inviti per questa community. Per creare un nuovo invito, vai a un canale e usa il pulsante \"Invita\".';

  @override
  String get guildSettingsInvitesEmpty => 'Nessun link di invito';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Questa community non ha ancora link d\'invito. Vai in un canale e crea un invito per invitare persone.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Impossibile caricare gli inviti';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Si è verificato un errore durante il caricamento degli inviti. Riprova.';

  @override
  String get guildSettingsInvitesTryAgain => 'Riprova';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Mostra la data di creazione invece della data di scadenza';

  @override
  String get guildSettingsInvitesPauseInvites => 'Metti in pausa gli inviti';

  @override
  String get guildSettingsInvitesEnableInvites => 'Abilita inviti';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Metti in pausa gli inviti per questa community';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Abilita inviti per questa community';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Mettere in pausa gli inviti? I nuovi utenti non potranno più unirsi tramite link di invito finché non li riattiverai. I membri esistenti non saranno interessati.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Abilitare gli inviti? Gli utenti potranno di nuovo unirsi a questa community tramite link di invito.';

  @override
  String get guildSettingsInvitesPause => 'Pausa';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Gli inviti per questa community sono in pausa.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Gli inviti sono in pausa perché $productName ha rilevato un potenziale raid. I nuovi utenti non possono unirsi in questo momento.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Invitante:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Canale:';

  @override
  String get guildSettingsInvitesLabelCode => 'Codice:';

  @override
  String get guildSettingsInvitesLabelUses => 'Utilizzi:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Creato:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Scade:';

  @override
  String get guildSettingsInvitesUnknown => 'Sconosciuto';

  @override
  String get guildSettingsInvitesNoCategory => 'Nessuna categoria';

  @override
  String get guildSettingsInvitesExpired => 'Scaduto';

  @override
  String get guildSettingsInvitesNever => 'Mai';

  @override
  String get guildSettingsInvitesCopyLink => 'Copia link d\'invito';

  @override
  String get guildSettingsInvitesRevoke => 'Revoca invito';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Impossibile revocare l\'invito';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Il link potrebbe essere ancora attivo. Riprova tra un momento.';

  @override
  String get guildSettingsBansDescription =>
      'Visualizza e gestisci gli utenti bannati.';

  @override
  String get guildSettingsBansSearchHint => 'Cerca ban';

  @override
  String get guildSettingsBansEmpty => 'Nessun utente bannato.';

  @override
  String get guildSettingsBanExpiresLabel => 'Scade';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nessun ban trovato per la tua ricerca.';

  @override
  String get guildSettingsBanDetailsTitle => 'Dettagli del ban';

  @override
  String get guildSettingsBanViewDetails => 'Visualizza dettagli';

  @override
  String get guildSettingsBannedOn => 'Bannato il';

  @override
  String get guildSettingsBannedBy => 'Bannato da';

  @override
  String get guildSettingsRevokeBanTitle => 'Revoca ban';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Sei sicuro di voler annullare il ban per $displayName? Potrà riunirsi alla community.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Ban annullato per $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Impostazioni community';

  @override
  String get guildSettingsDeleteCommunity => 'Elimina community';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Vuoi davvero eliminare questa community? Questa azione non può essere annullata. Tutti i canali, i messaggi e le impostazioni verranno eliminati definitivamente.';

  @override
  String get guildSettingsCommunityDeleted => 'Community eliminata';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Impossibile eliminare questa community';

  @override
  String get guildSettingsCategoryExpressions => 'Espressioni';

  @override
  String get guildSettingsCategoryCommunity => 'Community';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrazioni';

  @override
  String get guildSettingsCategoryPeople => 'Persone';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Brand';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Aggiorna la tua icona, nome, banner e sfondo invito';

  @override
  String get guildSettingsOverviewBannerUpload => 'Carica banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Impostazioni inattività';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configura il canale AFK e il timeout';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistema e benvenuto';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Scegli la destinazione per i messaggi di sistema e di benvenuto';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Notifiche predefinite';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Le community con più di 250 persone sono impostate automaticamente su \"solo menzioni\". La tua impostazione originale è stata salvata e verrà ripristinata se la community scende sotto i 250 membri.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Consenti nomi flessibili per i canali testuali';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Nascondi la corona del proprietario della community';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Banner separato';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Mostra il banner in una sezione dedicata sotto l\'intestazione della community.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Carica icona';

  @override
  String get guildSettingsOverviewRemoveImage => 'Rimuovi';

  @override
  String get guildSettingsOverviewSplashTitle => 'Sfondo invito';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Sfondo dei contenuti incorporati in chat';

  @override
  String get guildSettingsOverviewUploadBackground => 'Carica sfondo';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Nessun banner della community';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Nessuno sfondo invito';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Anteprima';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Guarda come appare il tuo invito ai visitatori.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Nomi dei canali testuali';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Corona del proprietario della community';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configura se l\'icona della corona viene mostrata accanto al proprietario della community';

  @override
  String get guildSettingsSplashCardAlignment => 'Allineamento del riquadro';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centra';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Sinistra';

  @override
  String get guildSettingsSplashAlignmentRight => 'Destra';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Si applica solo su schermi ampi.';

  @override
  String get permissionReadMessageHistory => 'Leggi la cronologia dei messaggi';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Cambia ciò che gli utenti senza \"$permission\" possono vedere';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Usa una finestra dedicata per impostare una data limite per la cronologia dei messaggi per i membri che non hanno il permesso $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Apri le impostazioni della soglia della cronologia messaggi';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Soglia cronologia messaggi';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Abilita soglia cronologia messaggi';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Data limite';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'I membri senza Leggi cronologia messaggi possono visualizzare i messaggi inviati dopo questa data.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Soglia cronologia messaggi aggiornata';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Consenti lettere maiuscole e spazi nei nomi dei canali testuali. Quando l’impostazione è disattivata, i nomi sono limitati a lettere minuscole, trattini e trattini bassi.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Nasconde l\'icona della corona accanto al proprietario della community su tutte le interfacce.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Le icone animate richiedono la funzionalità della community Icone animate.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'I banner animati richiedono la funzionalità della community Banner animati.';

  @override
  String get guildSettingsAfkChannel => 'Canale AFK / per utenti inattivi';

  @override
  String get guildSettingsAfkChannelHint =>
      'Sposta i membri in questo canale quando sono AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Nessun canale AFK';

  @override
  String get guildSettingsAfkTimeout => 'Timeout AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuto';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minuti';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minuti';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minuti';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 ora';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds secondi';
  }

  @override
  String get guildSettingsSystemChannel => 'Canale di destinazione';

  @override
  String get guildSettingsSystemChannelHint =>
      'I messaggi di benvenuto e di sistema appariranno qui.';

  @override
  String get guildSettingsNoSystemChannel => 'Nessun canale di sistema';

  @override
  String get guildSettingsHideJoinMessages => 'Nascondi i messaggi di ingresso';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Sopprime i messaggi di accesso nel canale di destinazione.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Impostazioni predefinite delle notifiche';

  @override
  String get guildSettingsNotificationsAll => 'Tutti i messaggi';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Notifica su tutti i messaggi';

  @override
  String get guildSettingsNotificationsMentions => 'Solo menzioni';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Notifica solo sulle menzioni';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max 10 MB. Minimo: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max 10 MB. Minimo: 960×540px (16:9). Mostrato negli embed di invito in chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtro contenuti';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Controlla automaticamente la presenza di contenuti sessualmente espliciti nei messaggi dei canali non contrassegnati per contenuti per adulti.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Le community elencate in Esplora devono controllare i messaggi di tutti i membri. Non puoi modificare questa impostazione finché la tua community è elencata in Esplora.';

  @override
  String get guildSettingsContentFilterOff => 'Disattivato';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Consenti alla community di auto-moderarsi';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtra membri senza ruoli';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Consigliato per la maggior parte delle community';

  @override
  String get guildSettingsContentFilterAll => 'Filtra tutti';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Massima protezione per gli spazi adatti alle famiglie';

  @override
  String get guildSettingsContentWarningToggle =>
      'Mostra un avviso sui contenuti';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Attiva un prompt di consenso prima di accedere a qualsiasi canale.';

  @override
  String get guildSettingsContentWarningText =>
      'Testo di avviso personalizzato';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Contenuto sensibile.';

  @override
  String get guildSettingsModeration2faTitle => 'Requisito 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Richiedi l\'autenticazione a due fattori per i moderatori prima che possano bannare, espellere, mettere in timeout o rimuovere messaggi.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Richiedi 2FA per le azioni di moderazione';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Abilita l\'autenticazione a due fattori sul tuo account per modificare questa impostazione';

  @override
  String get guildSettingsEmojiSearchHint => 'Cerca emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Carica emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Slot emoji';

  @override
  String get guildSettingsEmojiDropZone => 'Trascina qui i file emoji';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Impossibile caricare le emoji. Riprova più tardi.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nessuna emoji trovata per la tua ricerca.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Hai raggiunto il numero massimo di emoji. Elimina alcune emoji esistenti per fare spazio.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'I nomi delle emoji devono avere almeno 2 caratteri e possono usare lettere, numeri e trattini bassi. Le emoji devono essere inferiori a $maxSize. Le immagini statiche vengono ridimensionate automaticamente a 128x128 pixel e compresse. Le emoji animate e i file SVG devono già rispettare il limite.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Non è stato possibile aggiungere alcune emoji';

  @override
  String get guildSettingsEmojiRenameTitle => 'Rinomina emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 caratteri, lettere, numeri, trattini bassi.';

  @override
  String get guildSettingsEmojiColumnName => 'Nome';

  @override
  String get guildSettingsEmojiColumnUploader => 'Caricato da';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Elimina emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Eliminare :$name:? Non è possibile annullare l\'operazione.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Elimina questa emoji da archivio e CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Il nome dell\'emoji deve contenere almeno 2 caratteri';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Il nome dell\'emoji deve avere al massimo 32 caratteri';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nome emoji non valido';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Impossibile rinominare questa emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Impossibile eliminare questa emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Consenti ad altri di clonare le tue emoji';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Quando abilitato, i membri di altre community possono usare la scorciatoia \"Clona\" con un tocco nell\'app per le tue emoji personalizzate. Questo non impedisce loro di salvare l\'immagine e caricarla autonomamente.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Consenti ad altri di clonare i tuoi sticker';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Quando è attiva, i membri di altre community possono usare la scorciatoia \"Clona\" one-click nell\'app per i tuoi sticker personalizzati. Questo non impedisce loro di salvare l\'immagine e caricarla autonomamente.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Solo i membri con il permesso \"$permission\" possono modificarlo.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Impossibile aggiornare la clonazione delle emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Impossibile aggiornare la clonazione degli sticker';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emoji non animate ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emoji animate ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Cerca sticker';

  @override
  String get guildSettingsStickerSlotsTitle => 'Slot sticker';

  @override
  String get guildSettingsStickerUploadTitle => 'Carica sticker';

  @override
  String get guildSettingsStickerDropZone =>
      'Trascina qui un file sticker (uno alla volta)';

  @override
  String get guildSettingsStickerDensity => 'Densità sticker';

  @override
  String get guildSettingsStickerDensityCozy => 'Ampia';

  @override
  String get guildSettingsStickerDensityCompact => 'Compatta';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Impossibile caricare gli sticker';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Si è verificato un errore durante il caricamento degli sticker. Riprova.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nessuno sticker trovato per la tua ricerca.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Hai raggiunto il numero massimo di sticker. Elimina alcuni sticker esistenti per fare spazio.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Gli sticker vengono salvati a 320x320 pixel e devono avere una dimensione inferiore a $maxSize. Le immagini statiche vengono ridimensionate e compresse automaticamente. Gli sticker animati e i file SVG devono già rispettare il limite.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Aggiungi sticker';

  @override
  String get guildSettingsStickerEditTitle => 'Modifica sticker';

  @override
  String get guildSettingsStickerNameLabel => 'Nome';

  @override
  String get guildSettingsStickerNameHint => 'Il mio sticker fantastico';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Descrizione';

  @override
  String get guildSettingsStickerDescriptionHint => 'Descrivi lo sticker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tag ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Aggiungi un tag';

  @override
  String get guildSettingsStickerTagAdd => 'Aggiungi';

  @override
  String get guildSettingsStickerNameRequired => 'Il nome è obbligatorio';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Il nome deve contenere almeno 2 caratteri';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Il nome deve contenere massimo 30 caratteri';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'La descrizione deve contenere massimo 500 caratteri';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Impossibile creare questo sticker';

  @override
  String get guildSettingsStickerDeleteTitle => 'Elimina sticker';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Eliminare \"$name\"? L\'azione non può essere annullata.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Elimina questo sticker dall\'archivio e dalla CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Impossibile eliminare questo sticker';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Per creare un webhook, apri $channelSettingsPath. Puoi ancora modificare e organizzare tutti i webhook esistenti qui.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Utenti bannati';

  @override
  String get guildSettingsInvitesTableInviter => 'Invitante';

  @override
  String get guildSettingsInvitesTableChannel => 'Canale';

  @override
  String get guildSettingsInvitesTableCode => 'Codice';

  @override
  String get guildSettingsInvitesTableUses => 'Utilizzi';

  @override
  String get guildSettingsInvitesTableCreated => 'Creato';

  @override
  String get guildSettingsInvitesTableExpires => 'Scade';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtra per utente';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtra per azione';

  @override
  String get createDm => 'Crea DM';

  @override
  String get createGroupDm => 'Crea DM di gruppo';

  @override
  String get createDmNewMessage => 'Nuovo messaggio';

  @override
  String get createDmSelectFriends => 'Seleziona amici';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Scegli gli amici a cui inviare un messaggio.';

  @override
  String get createDmSearchFriends => 'Cerca amici';

  @override
  String get createDmNoFriendsFound => 'Nessun amico trovato';

  @override
  String get createDmNoFriendsYet => 'Non hai ancora amici';

  @override
  String get createDmClaimToStartDms =>
      'Completa la registrazione del tuo account per avviare DM.';

  @override
  String get createDmVerifyToStartDms =>
      'Verifica la tua email per avviare DM.';

  @override
  String get createDmVerifyYourEmail => 'Verifica la tua email';

  @override
  String get createDmNewGroup => 'Nuovo gruppo';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Crea un nuovo gruppo con $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Conferma nuovo gruppo';

  @override
  String get createDmCreateNewGroup => 'Crea nuovo gruppo';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Rimuovi $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Hai già un gruppo con questi utenti. Vuoi davvero crearne uno nuovo? Va bene lo stesso!';

  @override
  String get createDmNoActivityYet => 'Nessuna attività ancora';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Alcuni utenti non possono essere aggiunti';

  @override
  String get createDmCreateWithoutThem => 'Crea senza di loro';

  @override
  String get createDmUnaddableIntro =>
      'Le seguenti persone non possono essere aggiunte a questo DM di gruppo:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Creare la DM di gruppo con i restanti $count destinatari e saltare gli altri?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Non rimangono destinatari con cui creare un DM di gruppo.';

  @override
  String get createDmUnaddableUserNotFound => 'Utente non trovato';

  @override
  String get createDmUnaddableBlocked =>
      'Non puoi inviare messaggi a questo utente';

  @override
  String get createDmUnaddableNotFriends => 'Non nella tua lista amici';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Non consente di essere aggiunto ai DM di gruppo';

  @override
  String get dmListMessagesTitle => 'Messaggi';

  @override
  String get dmListDirectMessagesTitle => 'Messaggi diretti';

  @override
  String get dmListFriendsButton => 'Amici';

  @override
  String get keybindsSearchShortcuts => 'Cerca scorciatoie';

  @override
  String get keybindSectionDefaults => 'Predefiniti';

  @override
  String get keybindSectionMessages => 'Messaggi';

  @override
  String get keybindSectionNavigation => 'Navigazione';

  @override
  String get keybindSectionDragAndDrop => 'Trascina e rilascia';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Chiamate vocali e video';

  @override
  String get keybindSectionMisc => 'Varie';

  @override
  String get keybindActionShowShortcutsList =>
      'Mostra elenco scorciatoie da tastiera';

  @override
  String get keybindActionCopyText => 'Copia testo';

  @override
  String get keybindActionMarkUnread => 'Segna come non letto';

  @override
  String get keybindActionFocusTextarea => 'Porta il focus sul campo di testo';

  @override
  String get keybindActionSwitchCommunities => 'Cambia community';

  @override
  String get keybindActionSwitchChannels => 'Cambia canale';

  @override
  String get keybindActionHistoryBack =>
      'Torna indietro nella cronologia dei canali visitati';

  @override
  String get keybindActionHistoryForward =>
      'Vai avanti nella cronologia dei canali visualizzati';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Passa da un canale non letto all\'altro';

  @override
  String get keybindActionJumpMentionChannels =>
      'Passa tra i canali non letti con menzioni';

  @override
  String get keybindActionJumpCurrentCall => 'Vai alla chiamata attuale';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Passa dall’ultima community ai DM e viceversa';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Passa alla community precedente o ai DM';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Passa alla community successiva o ai DM';

  @override
  String get keybindActionGoToDms => 'Vai ai messaggi diretti';

  @override
  String get keybindActionGoToFirstCommunity => 'Vai alla prima community';

  @override
  String get keybindActionGoToSecondCommunity => 'Vai alla seconda community';

  @override
  String get keybindActionGoToThirdCommunity => 'Vai alla terza community';

  @override
  String get keybindActionGoToFourthCommunity => 'Vai alla quarta community';

  @override
  String get keybindActionGoToFifthCommunity => 'Vai alla quinta community';

  @override
  String get keybindActionGoToSixthCommunity => 'Vai alla sesta community';

  @override
  String get keybindActionGoToSeventhCommunity => 'Vai alla settima community';

  @override
  String get keybindActionGoToEighthCommunity => 'Vai all\'ottava community';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Apri/chiudi la navigazione rapida';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Crea o unisciti a una community';

  @override
  String get keybindActionStartDragAndDrop => 'Avvia trascinamento';

  @override
  String get keybindActionMove => 'Sposta';

  @override
  String get keybindActionDropItem => 'Rilascia elemento';

  @override
  String get keybindActionCancel => 'Annulla';

  @override
  String get keybindActionMarkCommunityRead => 'Segna la community come letta';

  @override
  String get keybindActionMarkChannelRead => 'Segna il canale come letto';

  @override
  String get keybindActionStartGroupDm => 'Avvia un DM di gruppo';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Mostra/nascondi messaggi fissati';

  @override
  String get keybindActionToggleInbox => 'Apri/chiudi la posta in arrivo';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Segna come letto il primo canale nella posta in arrivo';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Segna tutti i canali della posta in arrivo come letti';

  @override
  String get keybindActionToggleMemberList =>
      'Mostra/nascondi l’elenco dei membri o la chat vocale';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Apri/chiudi il selettore di emoji';

  @override
  String get keybindActionToggleGifPicker => 'Apri/chiudi il selettore di GIF';

  @override
  String get keybindActionToggleStickerPicker =>
      'Apri/chiudi il selettore di sticker';

  @override
  String get keybindActionScrollChatUp => 'Scorri la chat verso l\'alto';

  @override
  String get keybindActionScrollChatDown => 'Scorri la chat in basso';

  @override
  String get keybindActionJumpOldestUnread =>
      'Vai al messaggio non letto più vecchio';

  @override
  String get keybindActionFocusComposer => 'Porta il focus sul campo di testo';

  @override
  String get keybindActionUploadFile => 'Carica un file';

  @override
  String get keybindActionCopyChannelLink => 'Copia link canale';

  @override
  String get keybindActionSendVoiceMessage => 'Invia messaggio vocale';

  @override
  String get keybindActionAnswerCall => 'Rispondi alla chiamata in arrivo';

  @override
  String get keybindActionDeclineCall => 'Rifiuta la chiamata in arrivo';

  @override
  String get keybindActionStartDmCall =>
      'Avvia una chiamata in un DM o in un gruppo';

  @override
  String get keybindActionToggleSoundboard => 'Apri/chiudi il pannello suoni';

  @override
  String get keybindActionToggleCompactCallView =>
      'Espandi o comprimi la visualizzazione compatta della chiamata';

  @override
  String get keybindActionPushToTalkPriority => 'Premi per parlare (priorità)';

  @override
  String get keybindActionVoiceActivityPriority => 'Priorità attività vocale';

  @override
  String get keybindActionOpenHelp => 'Apri la guida';

  @override
  String get keybindActionSearchMessages => 'Cerca messaggi';

  @override
  String get keybindActionOpenContextMenu => 'Apri il menu contestuale';

  @override
  String get keybindActionOpenSettings => 'Apri le impostazioni';

  @override
  String get keybindActionOpenThemeStudio =>
      'Apri lo studio dei temi in una finestra separata';

  @override
  String get keybindActionZoomIn => 'Ingrandisci';

  @override
  String get keybindActionZoomOut => 'Riduci zoom';

  @override
  String get keybindActionZoomReset => 'Reimposta zoom';

  @override
  String get clipboardPasteFailed =>
      'Impossibile incollare. Gli appunti erano vuoti o bloccati per questa app.';

  @override
  String get homeQuickActionDms => 'Messaggi diretti';

  @override
  String get assistantNeedsLogin => 'Prima apri Fluxer ed effettua l\'accesso.';

  @override
  String get assistantNotInVoice => 'Non sei in una chiamata.';

  @override
  String get assistantNotFound => 'Fluxer non è riuscito a trovarlo.';

  @override
  String get assistantDmsDisabled =>
      'I messaggi diretti sono disabilitati su questa istanza.';

  @override
  String get assistantFailed =>
      'Fluxer non è riuscito a completare l\'operazione.';

  @override
  String get assistantOkMuted => 'Microfono disattivato.';

  @override
  String get assistantOkUnmuted => 'Microfono riattivato.';

  @override
  String get assistantOkLeftVoice => 'Hai lasciato il canale vocale.';

  @override
  String get assistantOkJoinedVoice => 'Ingresso nel canale vocale.';

  @override
  String get assistantOkStartedCall => 'Avvio della chiamata.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Stato impostato su $status.';
  }

  @override
  String get assistantOkOpened => 'Apertura di Fluxer.';

  @override
  String get assistantOkMessageSent => 'Messaggio inviato.';

  @override
  String get assistantOkCustomStatusSet => 'Stato personalizzato aggiornato.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Stato personalizzato cancellato.';

  @override
  String get guildNavbarAnnouncementChannel => 'Canale annunci';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Pubblica aggiornamenti che altre community possono seguire nei loro canali';

  @override
  String get channelDetailsAnnouncementChannel => 'Canale annunci';

  @override
  String get channelSettingsAnnouncementChannel => 'Canale annunci';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Permette ad altre community di seguire questo canale e ricevere copie di ciò che pubblichi.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderators can see anonymous votes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Members with the See votes on anonymous polls permission can see who voted on anonymous polls in this channel. Polls keep the setting they had when they were posted.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Non usarlo più come canale annunci?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count canali seguono questo canale. Se lo converti in un canale testuale, quei canali smetteranno di seguirlo.',
      one:
          '1 canale segue questo canale. Se lo converti in un canale testuale, quel canale smetterà di seguirlo.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Se converti questo canale in un canale testuale, tutti i canali che lo seguono smetteranno di seguirlo.';

  @override
  String get channelSettingsConvertChannel => 'Converti';

  @override
  String get channelSettingsConvertFailed =>
      'Impossibile convertire questo canale';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Altri canali seguono ancora questo canale. Rimuovi questi follow prima di convertirlo.';

  @override
  String get channelMenuFollow => 'Segui canale';

  @override
  String get channelFollowTitle => 'Segui questo canale';

  @override
  String get channelFollowBody =>
      'Scegli dove devono essere pubblicati i suoi messaggi. Puoi smettere di seguirlo in qualsiasi momento in Impostazioni community → Webhook.';

  @override
  String get channelFollowCommunity => 'Community';

  @override
  String get channelFollowChannel => 'Canale';

  @override
  String get channelFollowAgeWarning =>
      'Questo è un canale con limiti di età. Gli aggiornamenti possono essere inviati solo ai canali con limiti di età.';

  @override
  String get channelFollowContentWarning =>
      'Questo canale ha un avviso sui contenuti. Gli aggiornamenti possono essere inviati solo a canali con un avviso sui contenuti o una restrizione d\'età.';

  @override
  String get channelFollowHiddenHint =>
      'Le community e i canali in cui non puoi gestire i webhook sono nascosti.';

  @override
  String get channelFollowEmpty =>
      'Non puoi gestire i webhook in nessuna community. Chiedi a un amministratore di seguire questo canale.';

  @override
  String get channelFollowSubmit => 'Segui';

  @override
  String get channelFollowFailed => 'Impossibile seguire questo canale.';

  @override
  String get channelFollowSuccessTitle => 'Aggiornamenti in arrivo!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'I messaggi pubblicati in $sourceName verranno visualizzati in #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Ok!';

  @override
  String get channelFollowBarrier =>
      'Segui questo canale per ricevere questi annunci in un canale a tua scelta.';

  @override
  String get channelHeaderFollow => 'Segui canale';

  @override
  String get chatMessagePublish => 'Pubblica';

  @override
  String get chatMessagePublished => 'Pubblicato';

  @override
  String get chatMessagePublishConfirmTitle => 'Pubblicare il messaggio?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Questo invia una copia a ogni canale che segue questo.';

  @override
  String get chatMessagePublishedToast => 'Messaggio pubblicato';

  @override
  String get chatMessageAlreadyPublished =>
      'Questo messaggio è già stato pubblicato.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Impossibile pubblicare questo messaggio';

  @override
  String get chatMessagePublishFailedBody =>
      'Qualcosa è andato storto. Riprova tra un momento.';

  @override
  String get chatMessagePublishLimitTitle => 'Rallenta';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Puoi pubblicare di nuovo tra $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Stai pubblicando troppo velocemente. Riprova tra un momento.';

  @override
  String get chatMessageDeletePublished =>
      'Verranno rimosse anche le copie inviate ai canali che seguono questo.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Modificare il messaggio pubblicato?';

  @override
  String get chatMessageEditPublishedBody =>
      'Questo aggiorna le copie inviate ai canali che seguono questo.';

  @override
  String get chatMessageEditPublishedSave => 'Salva';

  @override
  String get chatMessageEditLimitTitle => 'Rallenta';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Puoi modificare di nuovo questo messaggio pubblicato tra $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Stai modificando questo messaggio pubblicato troppo velocemente. Riprova tra un momento.';

  @override
  String get chatMessageOriginalDeleted => '[Messaggio originale eliminato]';

  @override
  String get userTagCommunity => 'Community';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username ha fatto seguire $source a questo canale. I messaggi pubblicati lì appariranno qui.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username ha fatto seguire $source a questo canale.';
  }

  @override
  String get publishNudgeNotSent => 'Non ancora inviato ai follower.';

  @override
  String get publishNudgeHideForever => 'Non mostrare più';

  @override
  String get publishNudgeDismiss => 'Ignora';

  @override
  String get channelSettingsFollowedChannels => 'Canali seguiti';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Canali di annunci che questo canale segue. Smetti di seguirli per non ricevere più copie.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Canali di annunci seguiti dai canali di questa community.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Da $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Gli aggiornamenti sono in pausa perché il canale di origine non è più disponibile.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Smetti di seguire $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Questo canale smetterà di ricevere copie da quel canale annunci.';

  @override
  String get channelSettingsUnfollow => 'Smetti di seguire';

  @override
  String get crosspostCommunityTitle => 'Community';

  @override
  String get crosspostGoToCommunity => 'Vai alla community';

  @override
  String get crosspostJoinCommunity => 'Unisciti alla community';

  @override
  String get crosspostSourceFailed =>
      'Impossibile caricare questa community. Riprova tra poco.';

  @override
  String crosspostMembers(int count) {
    return '$count membri';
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
      other: '$count minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi',
      one: '1 secondo',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Tipo di canale non supportato';

  @override
  String get channelUnsupportedBody =>
      'Questa versione dell\'app non supporta questo tipo di canale.';

  @override
  String get channelDetailsUnsupportedChannel => 'Canale non supportato';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Post organizzati per argomento e tag';

  @override
  String get forumChannelTypeMedia => 'Contenuti multimediali';

  @override
  String get forumChannelTypeMediaDescription =>
      'Post basati su immagini e video';

  @override
  String get forumNewPost => 'Nuovo post';

  @override
  String get forumNewMediaPost => 'Nuovo post multimediale';

  @override
  String get forumSearchPosts => 'Cerca nei post';

  @override
  String get forumViewOptions => 'Ordina e visualizza';

  @override
  String get forumSearchIndexing =>
      'La ricerca è ancora in preparazione per questa community. I post appariranno qui appena sarà pronta.';

  @override
  String get forumNoPosts => 'Non ci sono ancora post';

  @override
  String get forumNoPostsHint =>
      'Sii il primo a iniziare una conversazione qui.';

  @override
  String get forumNoSearchResults => 'Nessun post corrisponde alla tua ricerca';

  @override
  String get forumNoSearchResultsHint =>
      'Prova parole diverse o rimuovi il filtro tag.';

  @override
  String get forumCreateFirstPost => 'Crea il primo post';

  @override
  String get forumOlderPosts => 'Post precedenti';

  @override
  String get forumPostsLoadFailed => 'Impossibile caricare i post.';

  @override
  String get forumRetry => 'Riprova';

  @override
  String get forumPostPinned => 'Fissato';

  @override
  String get forumPostLocked => 'Bloccato';

  @override
  String get forumPostArchived => 'Archiviato';

  @override
  String get forumPostNewBadge => 'Nuovi';

  @override
  String get forumPostStarterDeleted =>
      'Il messaggio originale è stato eliminato.';

  @override
  String get forumPostBlockedAuthor => 'Post di qualcuno che hai bloccato';

  @override
  String get threadBlockedAuthor => 'Thread di qualcuno che hai bloccato';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi messaggi',
      one: '$count nuovo messaggio',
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
  String get forumPostReact => 'Aggiungi la reazione predefinita';

  @override
  String get forumOpenPost => 'Apri post';

  @override
  String get forumEditTags => 'Modifica tag';

  @override
  String get forumSaveTags => 'Salva tag';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scegli fino a $count tag.',
      one: 'Scegli fino a 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Fissa il post';

  @override
  String get forumUnpinPost => 'Rimuovi il post dai fissati';

  @override
  String get forumMarkPostRead => 'Segna come letto';

  @override
  String get forumReportPost => 'Segnala post';

  @override
  String get forumCopyPostLink => 'Copia link';

  @override
  String get forumPostGuidelines => 'Linee guida per i post';

  @override
  String get forumGuidelinesPlaceholder =>
      'Spiega alle persone cosa pubblicare qui e come farlo.';

  @override
  String get forumPostTitle => 'Titolo';

  @override
  String get forumPostMessage => 'Messaggio';

  @override
  String get forumPostMessagePlaceholder =>
      'Scrivi il primo messaggio del tuo post';

  @override
  String get forumPostMediaPlaceholder => 'Aggiungi una didascalia';

  @override
  String get forumPostTags => 'Tag';

  @override
  String get forumPostTagsRequired => 'Tag (obbligatori)';

  @override
  String get forumPostAddMedia => 'Aggiungi contenuti multimediali';

  @override
  String get forumPostAddFile => 'Aggiungi file';

  @override
  String get forumPostRemoveAttachment => 'Rimuovi allegato';

  @override
  String get forumPostSubmit => 'Pubblica';

  @override
  String get forumPostTitleRequired => 'Dai un titolo al tuo post.';

  @override
  String get forumPostMediaRequired =>
      'Aggiungi almeno un\'immagine o un video per pubblicare qui.';

  @override
  String get forumPostContentRequired =>
      'Scrivi un messaggio o aggiungi un file.';

  @override
  String get forumSortLatestActivity => 'Attività recente';

  @override
  String get forumSortCreationTime => 'Data di pubblicazione';

  @override
  String get forumLayoutList => 'Vista elenco';

  @override
  String get forumLayoutGallery => 'Vista galleria';

  @override
  String get forumNewPostsUnread => 'Segna come non letti i nuovi post';

  @override
  String get forumNewPostsUnreadDescription =>
      'Segna questo canale come non letto quando qualcuno crea un post.';

  @override
  String get forumPostSlowmode => 'Modalità lenta per i post';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Attesa tra la creazione di un post e l\'altro. \"$bypassSlowmodePermissionLabel\" può ignorarla.';
  }

  @override
  String get forumMessageSlowmode => 'Modalità lenta per i messaggi nei post';

  @override
  String get forumMessageSlowmodeDescription =>
      'Modalità lenta applicata ai messaggi nei nuovi post.';

  @override
  String get forumDefaultAutoArchive => 'Nascondi dopo inattività';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'I nuovi post vengono archiviati dopo questo periodo senza attività.';

  @override
  String get forumDefaultReaction => 'Reazione predefinita';

  @override
  String get forumSetDefaultReaction => 'Scegli un\'emoji';

  @override
  String get forumChangeDefaultReaction => 'Cambia';

  @override
  String get forumRemoveDefaultReaction => 'Rimuovi';

  @override
  String get forumDefaultSortOrder => 'Ordinamento predefinito';

  @override
  String get forumDefaultLayout => 'Layout predefinito';

  @override
  String get forumTagMatchSetting => 'Filtro tag';

  @override
  String get forumTagMatchSome =>
      'Corrisponde a uno qualsiasi dei tag selezionati';

  @override
  String get forumTagMatchAll => 'Corrisponde a tutti i tag selezionati';

  @override
  String get forumRequireTag => 'Rendi obbligatori i tag';

  @override
  String get forumRequireTagDescription =>
      'Le persone devono scegliere almeno un tag quando creano un post.';

  @override
  String get forumHideMediaDownloads =>
      'Nascondi opzioni di download dei media';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Nascondi le opzioni Scarica, Apri nel browser e Copia link per immagini e video nei post.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tag ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'I tag aiutano le persone a trovare e filtrare i post. Solo i moderatori possono applicare i tag moderati.';

  @override
  String get forumCreateTag => 'Crea tag';

  @override
  String get forumEditTag => 'Modifica tag';

  @override
  String get forumSaveTag => 'Salva tag';

  @override
  String get forumDeleteTag => 'Elimina tag';

  @override
  String get forumTagName => 'Nome del tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Rimuovi emoji';

  @override
  String get forumTagModerated => 'Applicabile solo dai moderatori';

  @override
  String get forumTagModeratedDescription =>
      'Solo i membri che possono gestire i thread possono applicare o rimuovere questo tag.';

  @override
  String get forumTagModeratedBadge => 'Moderato';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Potrai pubblicare di nuovo tra $seconds secondi.',
      one: 'Potrai pubblicare di nuovo tra 1 secondo.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Avvia in modalità P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio e video passano direttamente tra i partecipanti, con una latenza più bassa. Gli altri partecipanti possono vedere il tuo indirizzo IP. Possono partecipare fino a $maxParticipants persone. Chi non riesce a connettersi direttamente non può partecipare finché qualcuno non passa a una chiamata standard.';
  }

  @override
  String get voiceP2pStartConfirm => 'Avvia in modalità P2P';

  @override
  String get voiceP2pStartStandard => 'Avvia chiamata standard';

  @override
  String get voiceP2pJoinTitle => 'Partecipare a una chiamata P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Questa chiamata connette i partecipanti direttamente. Gli altri partecipanti possono vedere il tuo indirizzo IP. Possono partecipare fino a $maxParticipants persone. Se non riesci a connetterti direttamente, non potrai partecipare finché qualcuno non passa a una chiamata standard.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Questo canale consente solo chiamate P2P. I partecipanti si connettono direttamente e possono vedere il tuo indirizzo IP. Possono partecipare fino a $maxParticipants persone. Se non riesci a connetterti direttamente, non potrai partecipare.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Partecipa';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Non chiedere più, accetta sempre';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Accetta sempre di partecipare alle chiamate P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Partecipa alle chiamate P2P senza chiedere conferma. Gli altri partecipanti possono vedere il tuo indirizzo IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Connessione diretta. I media sono crittografati tra i partecipanti.';

  @override
  String get voiceP2pSwitchToStandard => 'Passa alla chiamata standard';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Tutti i partecipanti passano a una chiamata standard tramite il server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Impossibile stabilire una connessione diretta. Lascia la chiamata o passa tutti a una chiamata standard.';

  @override
  String get voiceP2pUnavailableError =>
      'Le chiamate P2P non sono disponibili al momento.';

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
      'Questa chiamata è P2P e serve il tuo consenso per partecipare.';

  @override
  String get voiceChannelFullError => 'Questa chiamata è al completo.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'La condivisione dello schermo da questo dispositivo non è disponibile nelle chiamate P2P.';

  @override
  String get channelMenuJoinP2p => 'Avvia chiamata P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Solo chiamate P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'I partecipanti si connettono direttamente e possono vedere gli indirizzi IP gli uni degli altri. Tutti devono accettare prima di partecipare. Possono partecipare fino a $maxParticipants persone.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Impossibile connettersi direttamente a $name';
  }

  @override
  String get favoritesRenameCategory => 'Rinomina categoria';

  @override
  String get friendAcceptFailedTitle =>
      'Impossibile accettare la richiesta di amicizia';

  @override
  String get friendAcceptUnavailable =>
      'La richiesta di amicizia non è più disponibile. Aggiorna e riprova.';

  @override
  String get friendAcceptClaimToAccept =>
      'Completa la registrazione per accettare le richieste di amicizia.';

  @override
  String get friendAcceptFailedMessage =>
      'Impossibile accettare la richiesta di amicizia. Riprova.';

  @override
  String get friendCancelFailedTitle =>
      'Impossibile annullare la richiesta di amicizia';

  @override
  String get friendIgnoreFailedTitle =>
      'Impossibile ignorare la richiesta di amicizia';

  @override
  String get friendIgnoreFailedMessage =>
      'Impossibile ignorare la richiesta di amicizia. Riprova.';

  @override
  String get friendRemoveFailedTitle => 'Impossibile rimuovere l\'amico';

  @override
  String get friendRemoveFailedMessage =>
      'Impossibile rimuovere questo amico. Riprova.';

  @override
  String get userBlockFailedTitle => 'Impossibile bloccare l\'utente';

  @override
  String get userBlockSystemAccount =>
      'Questo account non può essere bloccato.';

  @override
  String get userBlockFailedMessage =>
      'Impossibile bloccare questo utente. Riprova.';

  @override
  String get userUnblockFailedTitle => 'Impossibile sbloccare l\'utente';

  @override
  String get userUnblockFailedMessage =>
      'Impossibile sbloccare questo utente. Riprova.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Annullare la richiesta di amicizia a $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Qualcosa è andato storto';

  @override
  String get errorUnexpectedTryAgain =>
      'Si è verificato un errore imprevisto. Riprova.';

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
  String get errorMessagingPausedTitle => 'L\'invio di messaggi è in pausa';

  @override
  String get errorMessagingPausedMessage =>
      'L\'invio di messaggi è in pausa sul tuo account. Controlla la tua email per completare un passaggio veloce e continuare.';

  @override
  String get errorFeatureDisabledTitle =>
      'Funzione temporaneamente disabilitata';

  @override
  String get errorFeatureDisabledMessage =>
      'Questa funzione è in pausa. Riprova più tardi.';

  @override
  String get dmErrorStartConversationTitle =>
      'Impossibile avviare questa conversazione';

  @override
  String get dmErrorCannotMessageMessage =>
      'L\'utente potrebbe non accettare messaggi da te, oppure potreste non avere più una community in comune.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Questo utente non esiste più. Aggiorna e riprova.';

  @override
  String get dmErrorClaimMessage =>
      'Devi completare la registrazione del tuo account prima di poter avviare un DM.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Devi verificare il tuo indirizzo email prima di poter avviare un DM.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Questo gruppo ha troppe persone';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Hai aggiunto più persone di quelle consentite in un DM di gruppo. Rimuovine alcune e riprova.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Hai raggiunto il limite di DM di gruppo';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Tu o una delle persone che stai aggiungendo avete già il numero massimo di DM di gruppo aperti. Lasciane uno e riprova.';

  @override
  String get groupDmAddFailedTitle => 'Impossibile aggiungere al gruppo';

  @override
  String get groupDmInviteFailedTitle => 'Impossibile creare il link d\'invito';

  @override
  String get dmCloseFailedTitle => 'Impossibile chiudere il DM';

  @override
  String get groupDmLeaveFailedTitle => 'Impossibile abbandonare il gruppo';

  @override
  String get inviteJoinFailedTitle => 'Impossibile unirsi alla community';

  @override
  String get inviteErrorPausedMessage =>
      'Gli amministratori hanno messo in pausa gli inviti, non puoi unirti in questo momento.';

  @override
  String get inviteErrorAtCapacityTitle => 'Community al completo';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Questa community ha raggiunto il limite massimo di membri e al momento non può accettarne di nuovi.';

  @override
  String get inviteErrorPresenceTitle => 'Connessione al gateway richiesta';

  @override
  String get inviteErrorPresenceMessage =>
      'Gli inviti temporanei richiedono una connessione attiva. Controlla la tua e riprova.';

  @override
  String get inviteErrorBannedTitle => 'Sei stato bannato';

  @override
  String get inviteErrorBannedMessage =>
      'Sei stato bannato da questa community e non puoi unirti.';

  @override
  String get inviteErrorIpBannedTitle => 'Il tuo IP è stato bannato';

  @override
  String get inviteErrorIpBannedMessage =>
      'Il tuo indirizzo IP è stato bannato da questa community e non puoi unirti.';

  @override
  String get inviteErrorClaimTitle => 'Verifica dell\'account richiesta';

  @override
  String get inviteErrorClaimMessage =>
      'Prima aggiungi un\'email e una password al tuo account.';

  @override
  String get leaveCommunityFailedTitle =>
      'Impossibile abbandonare la community';

  @override
  String get leaveCommunityFailedMessage =>
      'Impossibile uscire in questo momento. Riprova tra un attimo.';

  @override
  String get chatSendFailedTitle => 'Messaggio non inviato';

  @override
  String get chatSendFailedMessage => 'Prova a inviare di nuovo il messaggio.';

  @override
  String get chatSendTooQuickTitle =>
      'Stai inviando messaggi troppo velocemente';

  @override
  String get chatRateLimitedMessage =>
      'Rallenta: attendi un momento prima di riprovare.';

  @override
  String get chatMatureContentTitle => 'Contenuti per adulti non consentiti';

  @override
  String get chatMatureContentGuildMessage =>
      'Questo canale non è contrassegnato per contenuti per adulti. I contenuti per adulti possono essere inviati solo nei canali contrassegnati per contenuti per adulti. Chiedi a un moderatore di aggiornare questo canale, se appropriato.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Tu o la persona con cui stai messaggiando avete scelto di bloccare contenuti multimediali sensibili nei messaggi diretti. Ognuno di voi può modificare questa impostazione in $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Questo gruppo non è contrassegnato per contenuti per adulti. Il proprietario del gruppo può attivare i Contenuti per adulti nelle impostazioni del gruppo se tutti nel gruppo hanno 18 anni o più.';

  @override
  String get chatFileTooLargeTitle => 'File troppo grande';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Uno o più file che stai cercando di caricare superano la dimensione massima consentita di $maxSize per file.';
  }

  @override
  String get chatHeavyTitle => 'Uhm, è troppo';

  @override
  String get chatReactionsHeavyMessage =>
      'Questo messaggio ha troppe reazioni. Devi rimuoverne alcune prima di poterne aggiungere altre.';

  @override
  String get chatReactionTimedOut =>
      'Non puoi aggiungere nuove reazioni mentre sei in timeout.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '$count file',
    );
    return 'Puoi caricare solo $_temp0 alla volta. Riprova con meno file.';
  }

  @override
  String get chatEditTooQuickTitle =>
      'Stai modificando i messaggi troppo velocemente';

  @override
  String get chatEditFailedMessage =>
      'Prova a modificare di nuovo il messaggio.';

  @override
  String get chatDeleteTooQuickTitle =>
      'Stai eliminando i messaggi troppo velocemente';

  @override
  String get chatDeleteTooQuickMessage =>
      'Attendi un momento prima di eliminare altri messaggi.';

  @override
  String get chatDeleteFailedTitle =>
      'Non è stato possibile eliminare il messaggio';

  @override
  String get chatDeleteFailedMessage =>
      'Prova a eliminare di nuovo il messaggio.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Impossibile eliminare l\'allegato';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Prova di nuovo a eliminare l\'allegato.';

  @override
  String get chatAltTextFailedTitle =>
      'Impossibile aggiornare il testo alternativo';

  @override
  String get chatAltTextUnknownMessage => 'Questo messaggio non esiste più.';

  @override
  String get chatAltTextNoPermission => 'Non puoi modificare questo messaggio.';

  @override
  String get chatAltTextUnavailable =>
      'La modifica non è temporaneamente disponibile. Riprova più tardi.';

  @override
  String get chatAltTextFailedMessage =>
      'Non è stato possibile aggiornare il testo alternativo. Riprova.';

  @override
  String get chatPinFailedTitle => 'Impossibile fissare il messaggio';

  @override
  String get chatUnpinFailedTitle =>
      'Impossibile rimuovere il messaggio dai messaggi fissati';

  @override
  String get chatPinFailedMessage =>
      'Si è verificato un errore. Riprova più tardi.';

  @override
  String get chatPinBlockedMessage =>
      'Non puoi interagire con questo utente al momento.';

  @override
  String get bookmarkLimitTitle => 'Limite di messaggi salvati raggiunto';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi salvati',
      one: '$count messaggio salvato',
    );
    return 'Hai raggiunto $_temp0. Rimuovine uno per aggiungerne un altro.';
  }

  @override
  String get errorContentBlockedTitle => 'Contenuto bloccato';

  @override
  String get errorContentBlockedMessage =>
      'La tua azione non può essere completata perché è stata segnalata dai nostri sistemi di sicurezza. Se pensi che sia un errore, contatta l\'assistenza.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'La tua azione non può essere completata perché è stata segnalata dai nostri sistemi di sicurezza. Se pensi che sia un errore, contatta gli amministratori di questa istanza.';

  @override
  String get channelDeletedToast => 'Canale eliminato';

  @override
  String get categoryDeletedToast => 'Categoria eliminata';

  @override
  String get channelDeleteNoPermissionTitle => 'Non puoi eliminarlo';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Non hai il permesso di eliminare questo canale.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Non hai il permesso di eliminare questa categoria.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Già eliminato';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Questo canale non esiste più. Potrebbe essere già stato eliminato.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Questa categoria non esiste più. Potrebbe essere già stata eliminata.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Impossibile eliminare questo canale';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Impossibile eliminare questa categoria';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Impossibile aggiornare i permessi del canale';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Impossibile salvare le impostazioni del canale';

  @override
  String get emojiSlotsFullTitle => 'Nessuno slot emoji disponibile';

  @override
  String get stickerSlotsFullTitle => 'Nessuno slot sticker disponibile';

  @override
  String get emojiSomeFailedMessage =>
      'Rivedi questi file e riprova con immagini più piccole o più semplici.';

  @override
  String get emojiNameInvalidCharacters =>
      'I nomi delle emoji possono contenere solo lettere, numeri e trattini bassi.';

  @override
  String get emojiErrorGoneTitle => 'Questa emoji non esiste più';

  @override
  String get emojiRenameGoneMessage =>
      'Potrebbe essere stata eliminata. Il nome è stato ripristinato a quello precedente.';

  @override
  String get emojiRenameNoPermissionTitle => 'Non puoi rinominare questa emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Non hai il permesso di rinominare questa emoji. Il nome è stato ripristinato a quello precedente.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Attendi un momento e prova a rinominare di nuovo.';

  @override
  String get emojiRenameFailedMessage =>
      'Il nome è stato ripristinato. Riprova tra qualche istante.';

  @override
  String get emojiDeleteGoneMessage => 'Sembra che sia già stata eliminata.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Non puoi eliminare questa emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Non hai il permesso di eliminare questa emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Attendi un istante e prova a eliminare di nuovo.';

  @override
  String get stickerTooLargeTitle => 'Lo sticker è troppo grande';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Il servizio di caricamento ha rifiutato questo sticker perché più grande di $maxSize. Prova un file più piccolo, un\'immagine più semplice o un\'animazione più breve.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Si è verificato un errore durante la preparazione di questo sticker. Prova un altro file o riprova tra un momento.';

  @override
  String get stickerUpdateFailedTitle =>
      'Impossibile aggiornare questo sticker';

  @override
  String get moderationTimeoutFailed =>
      'Impossibile mettere il membro in timeout. Riprova.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Rimozione del timeout non riuscita. Riprova.';

  @override
  String get moderationKickFailed =>
      'Impossibile espellere il membro. Riprova.';

  @override
  String get moderationBanFailed => 'Impossibile bannare il membro. Riprova.';

  @override
  String get transferOwnershipFailedTitle =>
      'Trasferimento proprietà non riuscito';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Al momento non è possibile trasferire la proprietà a $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Impossibile revocare il ban';

  @override
  String get voiceModerationNoPermissionTitle => 'Non puoi farlo';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Non hai il permesso di farlo a questo membro.';

  @override
  String get voiceModerationLeftTitle => 'Ha lasciato la chiamata';

  @override
  String get voiceModerationLeftMessage =>
      'Questo membro non è più connesso alla chat vocale.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Membro non trovato';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Questo membro non fa più parte della community. Aggiorna e riprova.';

  @override
  String get voiceJoinTimedOut => 'Non puoi unirti mentre sei in timeout.';

  @override
  String get voiceJoinClaimAccount =>
      'Completa la registrazione del tuo account per entrare in questo canale vocale.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Completa la registrazione del tuo account per avviare o partecipare a chiamate individuali.';

  @override
  String get voiceJoinUserLimit =>
      'Questo canale vocale ha raggiunto il limite di utenti. Riprova più tardi o unisciti a un altro canale.';

  @override
  String get voiceJoinConnectionLimit =>
      'Hai raggiunto il limite di connessioni di questo canale vocale.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Questo canale vocale non è più disponibile.';

  @override
  String get avatarUploadFailedTitle => 'Impossibile caricare l\'avatar';

  @override
  String get bannerUploadFailedTitle => 'Impossibile caricare il banner';

  @override
  String get animatedImageUseStatic => 'Carica invece un\'immagine statica.';

  @override
  String get passkeyDeleteFailedTitle => 'Impossibile eliminare la passkey';

  @override
  String get premiumPaymentsUnavailableTitle => 'Pagamenti non disponibili';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'I pagamenti non sono temporaneamente disponibili. Riprova tra qualche istante.';

  @override
  String get premiumNoSubscriptionTitle => 'Nessun abbonamento attivo';

  @override
  String get premiumNoSubscriptionMessage =>
      'Non abbiamo trovato un abbonamento attivo su questo account. Aggiorna e riprova.';

  @override
  String get premiumAlreadyCancelingTitle =>
      'Già impostato per l\'annullamento';

  @override
  String get premiumAlreadyCancelingMessage =>
      'La disdetta dell\'abbonamento è già programmata per la fine del periodo di fatturazione.';

  @override
  String get premiumNotCancelingTitle =>
      'La disdetta dell\'abbonamento non è programmata';

  @override
  String get premiumNotCancelingMessage =>
      'Non è prevista la disdetta del tuo abbonamento, quindi non c\'è nulla da riattivare.';

  @override
  String get premiumCancelFailedTitle => 'Impossibile disdire l\'abbonamento';

  @override
  String get premiumCancelFailedMessage =>
      'Si è verificato un errore durante la disdetta dell\'abbonamento. Riprova tra qualche istante.';

  @override
  String get premiumReactivateFailedTitle =>
      'Impossibile riattivare l\'abbonamento';

  @override
  String get premiumReactivateFailedMessage =>
      'Si è verificato un errore durante la riattivazione dell\'abbonamento. Riprova tra qualche istante.';

  @override
  String get premiumRefundConfirmTitle =>
      'Vuoi rimborsare il tuo acquisto più recente?';

  @override
  String get premiumRefundConfirmBody =>
      'Questo rimborserà la tua fattura più recente e annullerà qualsiasi abbonamento associato. Non potrai più richiedere un rimborso automatico per 30 giorni.';

  @override
  String get premiumRefundConfirm => 'Rimborsa acquisto';

  @override
  String get premiumRefundIssuedToast =>
      'Rimborso effettuato. Potrebbero volerci alcuni giorni lavorativi prima che sia visibile.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Periodo utile per il rimborso scaduto';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Il tuo acquisto più recente non rientra più nel periodo di rimborso. Contatta l\'assistenza per problemi di fatturazione.';

  @override
  String get premiumRefundCooldownTitle =>
      'Hai richiesto un rimborso di recente';

  @override
  String get premiumRefundCooldownMessage =>
      'Hai già usato un rimborso self-service di recente. Potrai richiederne un altro al termine del periodo di attesa.';

  @override
  String get premiumRefundNothingTitle => 'Nessun rimborso disponibile';

  @override
  String get premiumRefundNothingMessage =>
      'Non siamo riusciti a trovare un acquisto recente da rimborsare su questo account.';

  @override
  String get premiumRefundFailedTitle =>
      'Impossibile rimborsare questo acquisto';

  @override
  String get premiumRefundFailedMessage =>
      'Si è verificato un errore durante l\'emissione del rimborso. Contatta l\'assistenza se il problema persiste.';

  @override
  String get premiumVerifyEmailTitle => 'Verifica prima la tua email';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Devi verificare la tua email prima di poter acquistare $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Pagamento non disponibile';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'I pagamenti sono bloccati per questo account. Contatta $supportEmail se hai bisogno di aiuto.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'I pagamenti sono bloccati per questo account.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Impossibile connettersi a $domain. Controlla la connessione a Internet e riprova.';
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
