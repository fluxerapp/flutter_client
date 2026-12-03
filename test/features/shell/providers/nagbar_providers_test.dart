import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/premium/should_show_premium_commerce_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/shell/data/scheduled_maintenance_dismissal_storage.dart';
import 'package:fluxer_app/features/shell/domain/nagbar_conditions.dart';
import 'package:fluxer_app/features/shell/domain/nagbar_dismissals_state.dart';
import 'package:fluxer_app/features/shell/domain/nagbar_type.dart';
import 'package:fluxer_app/features/shell/domain/service_status_maintenance.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/guild_membership_cta_visibility_provider.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/nagbar_providers.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:fluxer_app/features/shell/providers/service_status/scheduled_maintenance_dismissal_provider.dart';
import 'package:fluxer_app/features/shell/providers/service_status/service_status_maintenance_provider.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_invite_dismissal_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

void main() {
  group('nagbarConditionsProvider', () {
    test('flags unclaimed accounts without verified email', () async {
      final ProviderContainer container = _container(
        settings: const UserSettingsViewState(
          userId: '1',
          username: 'guest',
          displayName: 'guest',
          discriminator: '0001',
          avatar: null,
          avatarColor: null,
          memberSince: null,
          status: 'online',
          messageDisplayCompact: false,
          developerMode: false,
          trustedDomains: <String>[],
          isProfileLoaded: true,
        ),
      );
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      final NagbarConditions conditions = await container.read(
        nagbarConditionsProvider.future,
      );

      expect(conditions.userIsUnclaimed, isTrue);
      expect(conditions.userNeedsVerification, isFalse);
    });

    test('does not flag unclaimed before profile is loaded', () async {
      final ProviderContainer container = _container(
        settings: const UserSettingsViewState(
          userId: '1',
          username: 'guest',
          displayName: 'guest',
          discriminator: '0001',
          avatar: null,
          avatarColor: null,
          memberSince: null,
          status: 'online',
          messageDisplayCompact: false,
          developerMode: false,
          trustedDomains: <String>[],
        ),
      );
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      final NagbarConditions conditions = await container.read(
        nagbarConditionsProvider.future,
      );

      expect(conditions.userIsUnclaimed, isFalse);
    });

    test(
      'flags email verification when email exists but is not verified',
      () async {
        final ProviderContainer container = _container(
          settings: const UserSettingsViewState(
            userId: '1',
            username: 'user',
            displayName: 'user',
            discriminator: '0001',
            avatar: null,
            avatarColor: null,
            memberSince: null,
            status: 'online',
            messageDisplayCompact: false,
            developerMode: false,
            trustedDomains: <String>[],
            email: 'user@example.com',
            isProfileLoaded: true,
          ),
        );
        addTearDown(container.dispose);
        await container.read(wellKnownProvider.future);

        final NagbarConditions conditions = await container.read(
          nagbarConditionsProvider.future,
        );

        expect(conditions.userIsUnclaimed, isFalse);
        expect(conditions.userNeedsVerification, isTrue);
      },
    );

    test('flags paused messaging on the account', () async {
      final ProviderContainer container = _container(
        settings: const UserSettingsViewState(
          userId: '1',
          username: 'user',
          displayName: 'user',
          discriminator: '0001',
          avatar: null,
          avatarColor: null,
          memberSince: null,
          status: 'online',
          messageDisplayCompact: false,
          developerMode: false,
          trustedDomains: <String>[],
          email: 'user@example.com',
          verified: true,
          isProfileLoaded: true,
          accountLimited: true,
        ),
      );
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      final NagbarConditions conditions = await container.read(
        nagbarConditionsProvider.future,
      );

      expect(conditions.canShowAccountLimited, isTrue);
    });

    test('hides premium commerce on self-hosted instances', () async {
      final ProviderContainer container = _container(selfHosted: true);
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      expect(container.read(shouldShowPremiumCommerceProvider), isFalse);
    });

    test('shows scheduled maintenance when not dismissed', () async {
      final ServiceStatusMaintenance maintenance = ServiceStatusMaintenance(
        id: 'maint-1',
        status: ServiceStatusMaintenanceStatus.scheduled,
        start: DateTime.utc(2099, 1, 1, 12),
        durationMinutes: 60,
        url: 'https://status.example',
      );
      final ProviderContainer container = _container(maintenance: maintenance);
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      final NagbarConditions conditions = await container.read(
        nagbarConditionsProvider.future,
      );

      expect(conditions.canShowScheduledMaintenance, isTrue);
    });

    test(
      'shows the gift inventory bar only where the gift section exists',
      () async {
        for (final bool giftNav in <bool>[false, true]) {
          final ProviderContainer container = _container(
            privateUser: _privateUser(hasUnreadGiftInventory: true),
            billingNav: true,
            giftNav: giftNav,
          );
          addTearDown(container.dispose);
          await container.read(wellKnownProvider.future);

          final NagbarConditions conditions = await container.read(
            nagbarConditionsProvider.future,
          );

          expect(conditions.canShowGiftInventory, giftNav);
        }
      },
    );

    test('uses the server grace end instead of three days', () async {
      final DateTime now = DateTime.now().toUtc();
      final ProviderContainer container = _container(
        settings: _defaultSettings().copyWith(
          premiumUntil: now
              .subtract(const Duration(days: 10))
              .toIso8601String(),
        ),
        privateUser: _privateUser(
          premiumGraceEndsAt: now
              .add(const Duration(days: 6))
              .toIso8601String(),
        ),
      );
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);

      final NagbarConditions conditions = await container.read(
        nagbarConditionsProvider.future,
      );

      expect(conditions.canShowPremiumGracePeriod, isTrue);
      expect(conditions.canShowPremiumExpired, isFalse);
    });
  });

  group('visibleNagbarsProvider', () {
    test('maps unclaimed conditions to the unclaimed nagbar', () async {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          nagbarConditionsProvider.overrideWith(
            (Ref ref) => _emptyConditions(userIsUnclaimed: true),
          ),
        ],
      );
      addTearDown(container.dispose);

      final List<NagbarType> types = (await container.read(
        visibleNagbarsProvider.future,
      )).map((state) => state.type).toList();

      expect(types, contains(NagbarType.unclaimedAccount));
    });

    test('maps paused messaging to the account limited nagbar', () async {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          nagbarConditionsProvider.overrideWith(
            (Ref ref) => _emptyConditions(canShowAccountLimited: true),
          ),
        ],
      );
      addTearDown(container.dispose);

      final List<NagbarType> types = (await container.read(
        visibleNagbarsProvider.future,
      )).map((state) => state.type).toList();

      expect(types, contains(NagbarType.accountLimited));
    });
  });
}

NagbarConditions _emptyConditions({
  bool userIsUnclaimed = false,
  bool userNeedsVerification = false,
  bool canShowAccountLimited = false,
  bool canShowScheduledMaintenance = false,
  bool canShowPremiumGracePeriod = false,
  bool canShowPremiumExpired = false,
  bool canShowPremiumOnboarding = false,
}) {
  return NagbarConditions(
    canShowCorruptedInstallation: false,
    canShowScheduledMaintenance: canShowScheduledMaintenance,
    userIsUnclaimed: userIsUnclaimed,
    userNeedsVerification: userNeedsVerification,
    canShowAccountLimited: canShowAccountLimited,
    canShowPremiumExpired: canShowPremiumExpired,
    canShowPremiumGracePeriod: canShowPremiumGracePeriod,
    canShowVoiceSessionRestore: false,
    canShowPremiumOnboarding: canShowPremiumOnboarding,
    canShowGiftInventory: false,
    canShowGuildMembershipCta: false,
    canShowVisionaryMfa: false,
    canShowPushNotification: false,
    canShowLinuxInputAccess: false,
    canShowDesktopDownload: false,
    canShowSoftwareEncoder: false,
    canShowStreamerMode: false,
  );
}

ProviderContainer _container({
  UserSettingsViewState? settings,
  UserPrivateResponse? privateUser,
  bool selfHosted = false,
  bool billingNav = false,
  bool giftNav = false,
  ServiceStatusMaintenance? maintenance,
}) {
  final MapScheduledMaintenanceDismissalStorage dismissalStorage =
      MapScheduledMaintenanceDismissalStorage();
  return ProviderContainer(
    overrides: <Override>[
      stageSpeakerInviteProvider.overrideWithValue(null),
      fluxerClientProvider.overrideWithValue(_UnavailableFluxerClient()),
      userSettingsViewModelProvider.overrideWith(
        () => _FixedUserSettings(settings ?? _defaultSettings()),
      ),
      nagbarDismissalsProvider.overrideWith(
        () => _FixedNagbarDismissals(const NagbarDismissalsState()),
      ),
      currentUserIdProvider.overrideWithValue('1'),
      currentUserPrivateReadProvider(
        '1',
      ).overrideWith(() => _FixedCurrentUserPrivate(privateUser)),
      premiumBillingNavVisibleProvider.overrideWithValue(billingNav),
      premiumGiftBillingNavVisibleProvider.overrideWithValue(giftNav),
      serviceStatusMaintenanceReadProvider.overrideWith(
        () => _FixedMaintenance(maintenance),
      ),
      wellKnownProvider.overrideWith(
        () =>
            _FixedWellKnown(response: _buildWellKnown(selfHosted: selfHosted)),
      ),
      scheduledMaintenanceDismissalStorageProvider.overrideWithValue(
        dismissalStorage,
      ),
      guildMembershipCtaVisibleProvider.overrideWith((Ref ref) => false),
      pushNotificationPermissionGrantedProvider.overrideWith((Ref ref) => true),
    ],
  );
}

UserSettingsViewState _defaultSettings() {
  return const UserSettingsViewState(
    userId: '1',
    username: 'user',
    displayName: 'user',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
    email: 'user@example.com',
    verified: true,
  );
}

UserPrivateResponse _privateUser({
  bool hasUnreadGiftInventory = false,
  String? premiumGraceEndsAt,
}) {
  return UserPrivateResponse(
    hasVerifiedPhone: false,
    username: 'user',
    discriminator: '0001',
    globalName: null,
    avatar: null,
    avatarColor: null,
    privacyAgreedAt: null,
    termsAgreedAt: null,
    pendingBulkMessageDeletion: null,
    flags: 0,
    unreadGiftInventoryCount: hasUnreadGiftInventory ? 1 : 0,
    isStaff: false,
    acls: const [],
    traits: const [],
    email: 'user@example.com',
    hasUnreadGiftInventory: hasUnreadGiftInventory,
    hasEverPurchased: true,
    id: '1',
    bio: null,
    pronouns: null,
    accentColor: null,
    banner: null,
    hasDismissedPremiumOnboarding: true,
    bannerColor: null,
    mfaEnabled: false,
    nsfwAllowed: true,
    verified: true,
    premiumType: null,
    premiumSince: null,
    premiumUntil: null,
    premiumWillCancel: false,
    premiumBillingCycle: null,
    premiumLifetimeSequence: null,
    premiumGraceEndsAt: premiumGraceEndsAt,
    premiumDiscriminator: false,
    requiredActions: const [],
    premiumBadgeMasked: false,
    premiumBadgeTimestampHidden: false,
    premiumBadgeSequenceHidden: false,
    premiumPurchaseDisabled: false,
    premiumEnabledOverride: false,
    passwordLastChangedAt: null,
    lastVoiceActivitySharingChangeAt: null,
    premiumBadgeHidden: false,
    premiumPerksDisabled: false,
    hiddenProfileBadges: const <String>[],
  );
}

WellKnownFluxerResponse _buildWellKnown({required bool selfHosted}) {
  return WellKnownFluxerResponse(
    apiCodeVersion: 1,
    endpoints: const InstanceEndpointsSchema(
      api: 'https://example.test/api',
      apiClient: 'https://example.test/api/client',
      apiPublic: 'https://example.test/api/public',
      gateway: 'wss://example.test/gateway',
      media: 'https://example.test/media',
      staticCdn: 'https://example.test/static',
      marketing: 'https://example.test',
      admin: 'https://example.test/admin',
      invite: 'https://example.test/invite',
      gift: 'https://example.test/gift',
      webapp: 'https://example.test/webapp',
    ),
    captcha: const InstanceCaptchaSchema(provider: CaptchaProviderSchema.none),
    features: InstanceFeaturesSchema(
      voiceEnabled: true,
      stripeEnabled: false,
      premiumEnabled: false,
      stripeServiceable: false,
      selfHosted: selfHosted,
      presignedAttachmentUploads: false,
      emailsEnabled: true,
      phoneVerificationEnabled: false,
      accountIdentity: AccountIdentityModeSchema.email,
      tagStyle: TagStyleSchema.random,
    ),
    gif: const InstanceGifSchema(
      provider: 'tenor',
      displayName: 'Tenor',
      attributionRequired: false,
    ),
    sso: const InstanceSsoSchema(
      enabled: false,
      enforced: false,
      usernameFromProvider: false,
      displayName: null,
      buttonLabel: null,
      redirectUri: 'https://example.test/sso',
    ),
    registration: const InstanceRegistrationSchema(
      mode: InstanceRegistrationModeSchema.open,
      adminRegistrationUrlsEnabled: false,
    ),
    community: const InstanceCommunitySchema(
      singleCommunity: false,
      singleCommunityGuildId: null,
      directMessagesDisabled: false,
      guildCreateAccess: true,
    ),
    services: const InstanceServicesSchema(
      connectionProviders: <InstanceConnectionProviderSchema>[],
      gifEnabled: true,
      youtubeEnabled: true,
      blueskyEnabled: false,
    ),
    limits: const WellKnownFluxerResponseLimits(
      version: 2,
      traitDefinitions: <String>[],
      defaultsHash: 'test',
      rules: <WellKnownFluxerResponseLimitsRules>[],
    ),
    push: const InstancePushSchema(publicVapidKey: null),
    appPublic: const InstanceAppPublicSchema(
      branding: InstanceBrandingSchema(
        productName: 'Fluxer',
        iconUrl: null,
        symbolUrl: null,
        logoUrl: null,
        wordmarkUrl: null,
        faviconUrl: null,
        themeColor: null,
        statusPageUrl: null,
        statusPageInstatus: false,
        statusPageIncidentHistoryUrl: null,
        premiumProductName: 'Plutonium',
        premiumInfoUrl: null,
        faviconDarkUrl: null,
        signInBackdropUrl: null,
        premiumPageColor: null,
        premiumShowcaseExpressionsUrl: null,
        premiumShowcaseProfileUrl: null,
        premiumShowcaseStreamUrl: null,
        premiumShowcaseUploadUrl: null,
        customCss: null,
        uploadLimitMessage: null,
        trustedDomains: <String>[],
      ),
      setup: InstanceSetupSchema(configured: true, adminUrl: null),
      legal: InstanceAppPublicSchemaLegal(
        termsUrl: null,
        privacyUrl: null,
        guidelinesUrl: null,
      ),
      registration: InstanceAppPublicSchemaRegistration(
        collectDateOfBirth: true,
      ),
    ),
    agePolicy: const InstanceAgePolicySchema(geos: []),
  );
}

class _UnavailableFluxerClient implements FluxerClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('network disabled in test');
}

class _FixedUserSettings extends UserSettingsViewModel {
  _FixedUserSettings(this._state);

  final UserSettingsViewState _state;

  @override
  UserSettingsViewState build() => _state;
}

class _FixedNagbarDismissals extends NagbarDismissals {
  _FixedNagbarDismissals(this._state);

  final NagbarDismissalsState _state;

  @override
  NagbarDismissalsState build() => _state;
}

class _FixedCurrentUserPrivate extends CurrentUserPrivateRead {
  _FixedCurrentUserPrivate(this._user);

  final UserPrivateResponse? _user;

  @override
  UserPrivateResponse? build(String accountUserId) => _user;
}

class _FixedMaintenance extends ServiceStatusMaintenanceRead {
  _FixedMaintenance(this._maintenance);

  final ServiceStatusMaintenance? _maintenance;

  @override
  ServiceStatusMaintenance? build() => _maintenance;
}

class _FixedWellKnown extends WellKnown {
  _FixedWellKnown({required this.response});

  final WellKnownFluxerResponse response;

  @override
  Future<WellKnownFluxerResponse> build() async => response;
}
