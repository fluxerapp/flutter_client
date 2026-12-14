import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/features/settings/domain/premium_showcase_slot.dart';
import 'package:fluxer_app/features/settings/domain/premium_tier_limits.dart';
import 'package:fluxer_dart/export.dart';

@immutable
class PremiumPageInfo {
  const PremiumPageInfo({
    required this.productName,
    required this.premiumProductName,
    required this.selfHosted,
    required this.official,
    required this.uniqueUsernames,
    required this.purchasesVisible,
    required this.limits,
    this.marketingBaseUrl,
    this.webAppBaseUrl,
    this.premiumInfoUrl,
    this.premiumPageColor,
    this.showcaseUrls = const {},
  });

  factory PremiumPageInfo.fromWellKnown(
    WellKnownFluxerResponse? response, {
    required InstanceRuntimeConfig config,
    required bool official,
    required bool externalSupportVisible,
  }) {
    final InstanceBrandingSchema? branding = response?.appPublic.branding;
    return PremiumPageInfo(
      productName: config.productName,
      premiumProductName: config.premiumProductName,
      selfHosted: config.selfHosted,
      official: official,
      uniqueUsernames: config.uniqueUsernames,
      purchasesVisible: resolvePremiumPurchaseSurfaceVisible(
        officialInstance: official,
        externalSupportVisible: externalSupportVisible,
      ),
      limits: PremiumTierLimits(response?.limits),
      marketingBaseUrl: _trimmedUrl(response?.endpoints.marketing),
      webAppBaseUrl: _trimmedUrl(response?.endpoints.webapp),
      premiumInfoUrl: _trimmedUrl(branding?.premiumInfoUrl),
      premiumPageColor: _trimmed(branding?.premiumPageColor),
      showcaseUrls: {
        for (final (PremiumShowcaseSlot slot, String? url) in [
          (
            PremiumShowcaseSlot.expressions,
            branding?.premiumShowcaseExpressionsUrl,
          ),
          (PremiumShowcaseSlot.profile, branding?.premiumShowcaseProfileUrl),
          (PremiumShowcaseSlot.stream, branding?.premiumShowcaseStreamUrl),
          (PremiumShowcaseSlot.upload, branding?.premiumShowcaseUploadUrl),
        ])
          if (_trimmedUrl(url) case final String value) slot: value,
      },
    );
  }

  final String productName;
  final String premiumProductName;
  final bool selfHosted;
  final bool official;
  final bool uniqueUsernames;
  final bool purchasesVisible;
  final PremiumTierLimits limits;
  final String? marketingBaseUrl;
  final String? webAppBaseUrl;
  final String? premiumInfoUrl;
  final String? premiumPageColor;
  final Map<PremiumShowcaseSlot, String> showcaseUrls;

  String get fullName => '$productName $premiumProductName';

  String? marketingUrl(String path) {
    final String? base = marketingBaseUrl;
    return base == null ? null : '$base/$path';
  }

  String? helpArticleUrl(String slug) => officialMarketingUrl('help/$slug');

  String? officialMarketingUrl(String path) {
    return official ? marketingUrl(path) : null;
  }

  String? get donateUrl => officialMarketingUrl('donate');

  String? get operatorPassUrl => officialMarketingUrl('pass');

  String? showcaseUrl(PremiumShowcaseSlot slot) {
    return selfHosted ? showcaseUrls[slot] : null;
  }

  String? hostedImageUrl(String name) {
    final String? base = webAppBaseUrl;
    return base == null ? null : '$base/static/img/$name';
  }

  bool showsShowcase(PremiumShowcaseSlot slot) {
    if (selfHosted) {
      return showcaseUrls.containsKey(slot);
    }
    return webAppBaseUrl != null;
  }

  static String? _trimmed(String? value) {
    final String? trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  static String? _trimmedUrl(String? value) {
    return _trimmed(value)?.replaceAll(RegExp(r'/+$'), '');
  }
}
