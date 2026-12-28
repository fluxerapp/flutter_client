import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/generated/limit_defaults.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_art.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';

WellKnownFluxerResponse _wellKnown({
  bool selfHosted = false,
  List<WellKnownFluxerResponseLimitsRules> rules =
      const <WellKnownFluxerResponseLimitsRules>[],
  String? premiumInfoUrl,
  String? premiumPageColor,
  String? showcaseStreamUrl,
}) {
  return WellKnownFluxerResponse(
    apiCodeVersion: 1,
    endpoints: const InstanceEndpointsSchema(
      api: 'https://example.test/api',
      apiClient: 'https://example.test/api/client',
      apiPublic: 'https://example.test/api/public',
      gateway: 'wss://example.test/gateway',
      media: 'https://example.test/media',
      staticCdn: 'https://example.test/static',
      marketing: 'https://example.test/',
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
      emailsEnabled: false,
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
      pendingApprovalMessage: null,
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
    limits: WellKnownFluxerResponseLimits(
      version: 2,
      traitDefinitions: const <String>[],
      defaultsHash: 'test',
      rules: rules,
    ),
    push: const InstancePushSchema(publicVapidKey: null),
    appPublic: InstanceAppPublicSchema(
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
        statusPageFormat: null,
        statusPageIncidentHistoryUrl: null,
        premiumProductName: 'Plutonium',
        premiumInfoUrl: premiumInfoUrl,
        faviconDarkUrl: null,
        signInBackdropUrl: null,
        premiumPageColor: premiumPageColor,
        premiumShowcaseExpressionsUrl: null,
        premiumShowcaseProfileUrl: null,
        premiumShowcaseStreamUrl: showcaseStreamUrl,
        premiumShowcaseUploadUrl: null,
        customCss: null,
        uploadLimitMessage: null,
        trustedDomains: const <String>[],
      ),
      setup: const InstanceSetupSchema(configured: true, adminUrl: null),
      legal: const InstanceAppPublicSchemaLegal(
        termsUrl: null,
        privacyUrl: null,
        guidelinesUrl: null,
      ),
      registration: const InstanceAppPublicSchemaRegistration(
        collectDateOfBirth: true,
      ),
    ),
    agePolicy: const InstanceAgePolicySchema(geos: []),
  );
}

PremiumPageInfo _info(
  WellKnownFluxerResponse? response, {
  bool official = true,
  bool externalSupportVisible = true,
  InstanceRuntimeConfig? config,
}) {
  return PremiumPageInfo.fromWellKnown(
    response,
    config: config ?? InstanceRuntimeConfig.fromWellKnown(response),
    official: official,
    externalSupportVisible: externalSupportVisible,
  );
}

void main() {
  test('falls back to the stock tiers before well-known loads', () {
    final PremiumTierLimits limits = _info(null).limits;
    expect(
      limits.free(LimitKeys.maxMessageLength),
      RestrictedLimitDefaults.maxMessageLength,
    );
    expect(
      limits.premium(LimitKeys.maxMessageLength),
      StockLimitDefaults.maxMessageLength,
    );
  });

  test('reads the free and premium tiers from the instance limits', () {
    final PremiumTierLimits limits = _info(
      _wellKnown(
        rules: const <WellKnownFluxerResponseLimitsRules>[
          WellKnownFluxerResponseLimitsRules(
            id: 'default',
            overrides: <String, num>{'max_message_length': 3000},
          ),
          WellKnownFluxerResponseLimitsRules(
            id: 'premium',
            filters: WellKnownFluxerResponseLimitsRulesFilters(
              traits: <String>['premium'],
            ),
            overrides: <String, num>{
              'max_message_length': 9000,
              'feature_global_expressions': 1,
            },
          ),
        ],
      ),
    ).limits;
    expect(limits.free(LimitKeys.maxMessageLength), 3000);
    expect(limits.premium(LimitKeys.maxMessageLength), 9000);
    expect(limits.freeHas(LimitKeys.featureGlobalExpressions), isFalse);
    expect(limits.premiumHas(LimitKeys.featureGlobalExpressions), isTrue);
  });

  test('takes the names and links from the instance', () {
    final PremiumPageInfo info = _info(
      _wellKnown(),
      config: const InstanceRuntimeConfig(
        productName: 'Example',
        premiumProductName: 'Neon',
        selfHosted: false,
        stripeEnabled: true,
        emailsEnabled: true,
        voiceEnabled: true,
        presignedAttachmentUploads: true,
        gifEnabled: true,
        blueskyEnabled: true,
        gifAttributionRequired: false,
        singleCommunity: false,
        directMessagesDisabled: false,
        registrationClosed: false,
        adminRegistrationUrlsEnabled: false,
        collectDateOfBirth: true,
      ),
    );
    expect(info.fullName, 'Example Neon');
    expect(
      info.hostedImageUrl(PremiumShowcaseArt.profileAvatar),
      'https://example.test/webapp/static/img/${PremiumShowcaseArt.profileAvatar}',
    );
    expect(info.donateUrl, 'https://example.test/donate');
    expect(info.operatorPassUrl, 'https://example.test/pass');
    expect(
      info.helpArticleUrl('visionary'),
      'https://example.test/help/visionary',
    );
  });

  test('a self-hosted instance drops hosted links and uses its own art', () {
    final PremiumPageInfo info = _info(
      _wellKnown(
        selfHosted: true,
        premiumInfoUrl: ' https://example.test/neon ',
        showcaseStreamUrl: 'https://example.test/stream.png',
      ),
      official: false,
    );
    expect(info.donateUrl, isNull);
    expect(info.helpArticleUrl('why-plutonium'), isNull);
    expect(info.premiumInfoUrl, 'https://example.test/neon');
    expect(info.showsShowcase(PremiumShowcaseSlot.stream), isTrue);
    expect(info.showsShowcase(PremiumShowcaseSlot.profile), isFalse);
    expect(
      info.showcaseUrl(PremiumShowcaseSlot.stream),
      'https://example.test/stream.png',
    );
  });

  test('flagship showcase art loads from the instance web app', () {
    expect(
      _info(_wellKnown()).showsShowcase(PremiumShowcaseSlot.stream),
      isTrue,
    );
    expect(_info(null).showsShowcase(PremiumShowcaseSlot.stream), isFalse);
    expect(
      _info(null).hostedImageUrl(PremiumShowcaseArt.profileAvatar),
      isNull,
    );
  });

  test(
    'help, Operator Pass and donate links stay on the official instance',
    () {
      final PremiumPageInfo info = _info(_wellKnown(), official: false);
      expect(info.donateUrl, isNull);
      expect(info.operatorPassUrl, isNull);
      expect(info.helpArticleUrl('visionary'), isNull);
      expect(info.helpArticleUrl('why-plutonium'), isNull);
    },
  );

  test('other instances only offer purchases where web checkout works', () {
    expect(
      _info(
        _wellKnown(),
        official: false,
        externalSupportVisible: false,
      ).purchasesVisible,
      isFalse,
    );
    expect(_info(_wellKnown(), official: false).purchasesVisible, isTrue);
    expect(
      _info(_wellKnown(), externalSupportVisible: false).purchasesVisible,
      isTrue,
    );
  });

  test('the page colour recolours the band from the instance colour', () {
    expect(PremiumPagePalette.fromHex(null), PremiumPagePalette.standard);
    final Color matched = PremiumPagePalette.fromHex('#4641d9').indigo9;
    final Color stock = PremiumPagePalette.standard.indigo9;
    expect(matched.r, closeTo(stock.r, 3 / 255));
    expect(matched.g, closeTo(stock.g, 3 / 255));
    expect(matched.b, closeTo(stock.b, 3 / 255));
    final PremiumPagePalette green = PremiumPagePalette.fromHex('#2f9e44');
    expect(green.indigo0, const Color(0xFFFFFFFF));
    expect(green.indigo9.g, greaterThan(green.indigo9.b));
  });
}
