import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/instance/well_known_compat.dart';
import 'package:fluxer_dart/export.dart';

/// Instance URLs from `/.well-known/fluxer`, with compile-time fallbacks until loaded.
// Preserves the global endpoint holder API used across provider and link code.
// ignore: avoid_classes_with_only_static_members
abstract final class InstanceEndpoints {
  static const String defaultMedia = 'https://fluxerusercontent.com';
  static const String defaultStaticCdn = 'https://fluxerstatic.com';
  static const String defaultInvite = 'https://fluxer.app';
  static const String defaultGift = 'https://fluxer.app/gift';
  static const String defaultWebApp = 'https://web.fluxer.app';

  static String staticCdn = defaultStaticCdn;
  static String media = defaultMedia;
  static String invite = defaultInvite;
  static String gift = defaultGift;
  static String webApp = defaultWebApp;
  static String api = '';
  static String gateway = '';
  static bool selfHosted = false;
  static bool proxyAttachmentsThroughApi = false;

  static final ValueNotifier<(String, String)> _imageHosts =
      ValueNotifier<(String, String)>((media, staticCdn));

  static ValueListenable<(String, String)> get imageHosts => _imageHosts;

  static void apply(WellKnownFluxerResponse response) {
    final InstanceEndpointsSchema endpoints = response.endpoints;
    staticCdn = _normalizeBaseUrl(
      endpoints.staticCdn,
      fallback: defaultStaticCdn,
    );
    media = mediaOf(response);
    invite = _normalizeBaseUrl(endpoints.invite, fallback: defaultInvite);
    gift = _normalizeBaseUrl(endpoints.gift, fallback: defaultGift);
    webApp = _normalizeBaseUrl(endpoints.webapp, fallback: defaultWebApp);
    final String resolvedApi = endpoints.apiClient.isNotEmpty
        ? endpoints.apiClient
        : endpoints.api;
    api = resolvedApi.isNotEmpty ? _normalizeBaseUrl(resolvedApi) : api;
    gateway = endpoints.gateway.isNotEmpty ? endpoints.gateway : gateway;
    selfHosted = response.features.selfHosted;
    proxyAttachmentsThroughApi = proxiesAttachmentsThroughApi(response);
    _imageHosts.value = (media, staticCdn);
  }

  static String mediaOf(WellKnownFluxerResponse? response) {
    return _normalizeBaseUrl(
      response?.endpoints.media ?? '',
      fallback: defaultMedia,
    );
  }

  static String _normalizeBaseUrl(String value, {String? fallback}) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return fallback ?? trimmed;
    }
    return trimmed.replaceAll(RegExp(r'/+$'), '');
  }

  static void resetToDefaults() {
    staticCdn = defaultStaticCdn;
    media = defaultMedia;
    invite = defaultInvite;
    gift = defaultGift;
    webApp = defaultWebApp;
    api = '';
    gateway = '';
    selfHosted = false;
    proxyAttachmentsThroughApi = false;
    _imageHosts.value = (media, staticCdn);
  }
}
