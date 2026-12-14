import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/generated/limit_defaults.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_band.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/hero_highlights.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/scaffold.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/sections.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/fake_well_known.dart';
import '../../../../../../helpers/instance_runtime_config_override.dart';
import '../../../../../../helpers/test_l10n.dart';

const String kPremiumStoreTestArt =
    'assets/images/plutonium/plutonium-atom.webp';

class PremiumStoreTestWellKnown extends FakeWellKnown {
  @override
  Future<WellKnownFluxerResponse> build() async {
    final WellKnownFluxerResponse base = await super.build();
    return WellKnownFluxerResponse(
      apiCodeVersion: base.apiCodeVersion,
      endpoints: const InstanceEndpointsSchema(
        api: '',
        apiClient: '',
        apiPublic: '',
        gateway: '',
        media: '',
        staticCdn: '',
        marketing: 'https://fluxer.test',
        admin: '',
        invite: '',
        gift: '',
        webapp: 'https://fluxer.test',
      ),
      captcha: base.captcha,
      features: base.features,
      gif: base.gif,
      sso: base.sso,
      registration: base.registration,
      community: base.community,
      services: base.services,
      limits: const WellKnownFluxerResponseLimits(
        version: 2,
        traitDefinitions: <String>[kPremiumTrait],
        defaultsHash: '',
        rules: <WellKnownFluxerResponseLimitsRules>[
          WellKnownFluxerResponseLimitsRules(
            id: kPremiumTrait,
            filters: WellKnownFluxerResponseLimitsRulesFilters(
              traits: <String>[kPremiumTrait],
            ),
            overrides: StockLimitDefaults.values,
          ),
        ],
      ),
      push: base.push,
      appPublic: base.appPublic,
      agePolicy: base.agePolicy,
    );
  }
}

Widget premiumStoreTestApp({
  required Brightness brightness,
  required ScrollController controller,
  Widget? panel,
  List<Override> overrides = const [],
  InstanceRuntimeConfig config = InstanceRuntimeConfig.defaults,
}) {
  final colorTheme = brightness == Brightness.light
      ? buildLightColorTheme()
      : buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
      brightness: brightness,
    ),
    home: ProviderScope(
      overrides: [
        instanceRuntimeConfigOverride(config),
        wellKnownProvider.overrideWith(PremiumStoreTestWellKnown.new),
        ...overrides,
      ],
      child: Scaffold(
        body: PremiumStoreScaffold(
          scrollController: controller,
          hero: Builder(
            builder: (BuildContext context) => PremiumStoreHeroBand(
              heroArtAsset: kPremiumStoreTestArt,
              title:
                  '${InstanceConstants.defaultProductName} '
                  '${InstanceConstants.defaultPremiumProductName}',
              lead: FluxerLocalizations.of(context).premiumPageHeroLead(
                InstanceConstants.defaultPremiumProductName,
                InstanceConstants.defaultProductName,
              ),
              summary: const PremiumStoreHeroHighlights(),
            ),
          ),
          panel: panel,
          body: const [PremiumStoreSections()],
          banner: (bool shown) => PremiumStoreBanner(
            shown: shown,
            artAsset: kPremiumStoreTestArt,
            title: InstanceConstants.defaultPremiumProductName,
          ),
        ),
      ),
    ),
  );
}
