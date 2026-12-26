import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/age/declared_age_range_lock.dart';
import 'package:fluxer_app/core/api/accept_language_interceptor.dart';
import 'package:fluxer_app/core/api/attachment_request_auth.dart';
import 'package:fluxer_app/core/api/captcha_interceptor.dart';
import 'package:fluxer_app/core/api/fluxer_api_features.dart';
import 'package:fluxer_app/core/api/fluxer_client_properties.dart';
import 'package:fluxer_app/core/api/link_failure_interceptor.dart';
import 'package:fluxer_app/core/api/premium_state_response_interceptor.dart';
import 'package:fluxer_app/core/api/rate_limit_interceptor.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/api/session_auth_interceptor.dart';
import 'package:fluxer_app/core/api/skip_auth_interceptor.dart';
import 'package:fluxer_app/core/api/sudo_dialog.dart';
import 'package:fluxer_app/core/api/sudo_interceptor.dart';
import 'package:fluxer_app/core/bootstrap/image_cache_config.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/observability/fluxer_measure_dio.dart';
import 'package:fluxer_app/core/observability/measure_http_policy.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/link_probe_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/rest.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

export 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';

part 'fluxer_client_provider.g.dart';

@Riverpod(keepAlive: true)
FluxerClientProperties fluxerClientProperties(Ref ref) {
  final AsyncValue<AppRuntimeInfo> runtime = ref.watch(appRuntimeInfoProvider);
  return runtime.when(
    data: (AppRuntimeInfo info) =>
        buildFluxerClientProperties(runtimeInfo: info),
    loading: buildFluxerClientProperties,
    error: (Object err, StackTrace stack) => buildFluxerClientProperties(),
  );
}

@Riverpod(keepAlive: true)
String fluxerClientPropertiesHeader(Ref ref) {
  final FluxerClientProperties properties = ref.watch(
    fluxerClientPropertiesProvider,
  );
  return encodeFluxerClientPropertiesHeader(
    toClientPropertiesWireMap(properties),
  );
}

Dio _buildFluxerDio({
  required Ref ref,
  required String baseUrl,
  required InstanceConfigSnapshot instanceSnapshot,
}) {
  final String userAgent = ref.watch(fluxerClientPropertiesProvider).userAgent;
  final String clientPropertiesHeader = ref.watch(
    fluxerClientPropertiesHeaderProvider,
  );
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      contentType: 'application/json',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: <String, dynamic>{
        'User-Agent': userAgent,
        'X-Fluxer-Client-Properties': clientPropertiesHeader,
        fluxerApiFeaturesHeaderName: buildFluxerApiFeaturesHeaderValue(),
      },
    ),
  )..transformer = WorkerParsingTransformer();
  final ProviderContainer container = ref.container;
  dio.interceptors.add(
    AcceptLanguageInterceptor(
      readLocale: () => container.read(effectiveAppLocaleProvider),
    ),
  );
  String? readToken() => ref.read(fluxerAuthTokenProvider);
  dio.interceptors.add(
    SessionAuthInterceptor(
      readToken: readToken,
      readTokenBaseUrl: () =>
          container.read(fluxerAuthTokenProvider.notifier).issuerBaseUrl,
    ),
  );
  dio.interceptors.add(SkipAuthInterceptor());
  dio.interceptors.add(
    LinkFailureInterceptor(
      onLinkFailure: () {
        if (ref.mounted) {
          container.read(gatewayLinkProbeProvider.notifier).requestFailed();
        }
      },
    ),
  );
  dio.interceptors.add(RetryInterceptor(dio: dio, readToken: readToken));
  final RateLimitPacer rateLimitPacer = RateLimitPacer();
  ref.listen<String?>(
    fluxerAuthTokenProvider,
    (String? previous, String? next) => rateLimitPacer.clear(),
  );
  dio.interceptors.add(RateLimitInterceptor(pacer: rateLimitPacer));
  dio.interceptors.add(PremiumStateResponseInterceptor());
  attachFluxerMeasureDioInterceptor(
    dio,
    shouldTrackRequest: (Uri uri) => kMeasureHttpPolicy.shouldTrackHttpRequest(
      instance: instanceSnapshot,
      requestUri: uri,
    ),
  );
  dio.interceptors.add(
    CaptchaInterceptor(
      dio: dio,
      showSlowSolveHint: () {
        final FluxerToast toast = FluxerToast(
          message: ref.read(appLocalizationsProvider).authCheckStillWorking,
          duration: const Duration(seconds: 60),
        );
        ref.read(toastProvider.notifier).show(toast);
        return () => ref.read(toastProvider.notifier).hide(toast);
      },
    ),
  );
  final ShellNavigatorKeys navigatorKeys = ref.read(shellNavigatorKeysProvider);
  final SudoInterceptor sudoInterceptor = SudoInterceptor(
    dio: dio,
    showSudoSheet: (SudoChallenge challenge) => showSudoVerificationSheet(
      navigatorKey:
          navigatorKeys.root.currentState != null ||
              container.read(sessionVisibilityProvider) !=
                  SessionVisibility.active
          ? navigatorKeys.root
          : declaredAgeRangeNavigatorKey,
      dio: dio,
      challenge: challenge,
      passkeysSupported: passkeysSupportedFor(instanceSnapshot.apiBaseUrl),
      reauthenticateWithSso: () => _reauthenticateWithSso(container),
      ssoProviderName: instanceSnapshot.ssoConfig?.displayName,
    ),
  );
  ref.listen<String?>(
    fluxerAuthTokenProvider,
    (String? previous, String? next) => sudoInterceptor.clearCachedToken(),
  );
  dio.interceptors.add(sudoInterceptor);
  if (kDebugMode) {
    dio.interceptors.add(
      TalkerDioLogger(
        settings: const TalkerDioLoggerSettings(
          printResponseTime: true,
          printResponseData: false,
          printRequestData: false,
          printErrorData: false,
          printErrorHeaders: false,
        ),
      ),
    );
  }
  return dio;
}

Future<bool?> _reauthenticateWithSso(ProviderContainer container) async {
  final AuthRepository repository = container.read(authRepositoryProvider);
  try {
    final SsoStartResponse start = await repository.startSso(
      redirectUri: SsoAuthService.ssoCallbackUrl,
    );
    final Uri callback = await container
        .read(ssoAuthServiceProvider)
        .authenticate(
          authorizationUrl: start.authorizationUrl,
          accepts: (Uri link) => SsoAuthService.isSsoCallback(
            link,
            authorizationUrl: start.authorizationUrl,
          ),
        );
    final String? code = callback.queryParameters['code'];
    final String? state = callback.queryParameters['state'];
    if (code == null || code.isEmpty || state == null || state.isEmpty) {
      return null;
    }
    final ({String token, String userId})? session = await repository
        .completeSsoReauth(code: code, state: state);
    if (session == null) {
      return null;
    }
    if (session.userId != container.read(currentUserIdProvider)) {
      return false;
    }
    container.read(gatewayConnectionProvider).setToken(session.token);
    container.read(fluxerAuthTokenProvider.notifier).setToken(session.token);
    await repository.persistRotatedToken(
      userId: session.userId,
      token: session.token,
    );
    return true;
  } on SsoAuthCancelledException {
    return null;
  } on SignInBrowserLaunchException {
    rethrow;
  } on Object catch (error) {
    talker.error('[Sudo] SSO re-authentication failed: $error');
    return null;
  }
}

@Riverpod(keepAlive: true)
Dio fluxerDio(Ref ref) {
  final String baseUrl = ref.watch(fluxerBaseUrlProvider);
  final InstanceConfigSnapshot instance = ref.watch(activeInstanceProvider);
  final Dio dio = _buildFluxerDio(
    ref: ref,
    baseUrl: baseUrl,
    instanceSnapshot: instance,
  );
  void syncAttachmentAuth() => AttachmentRequestAuth.update(
    token: ref.read(fluxerAuthTokenProvider),
    baseUrl: ref.read(fluxerAuthTokenProvider.notifier).issuerBaseUrl,
    mintToken: ({required String url}) => _mintAttachmentToken(dio, url: url),
  );
  applyWhenActive(ref, syncAttachmentAuth);
  ref.listen<String?>(fluxerAuthTokenProvider, (
    String? previous,
    String? next,
  ) {
    if (!isActiveSession(ref)) {
      return;
    }
    syncAttachmentAuth();
    if (previous != null &&
        previous != next &&
        InstanceEndpoints.proxyAttachmentsThroughApi) {
      unawaited(clearFluxerNetworkImageCaches());
    }
  });
  return dio;
}

Future<AttachmentMediaToken?> _mintAttachmentToken(
  Dio dio, {
  required String url,
}) async {
  final Response<Map<String, dynamic>> response = await dio
      .post<Map<String, dynamic>>(
        '/users/@me/attachment-token',
        data: <String, dynamic>{'url': url},
      );
  final Object? token = response.data?['token'];
  final Object? expiresAt = response.data?['expires_at'];
  final DateTime? expiry = expiresAt is String
      ? DateTime.tryParse(expiresAt)
      : null;
  if (token is! String || token.isEmpty || expiry == null) {
    return null;
  }
  return AttachmentMediaToken(token: token, expiresAt: expiry);
}

@Riverpod(keepAlive: true)
FluxerClient fluxerClient(Ref ref) {
  final Dio dio = ref.watch(fluxerDioProvider);
  final String baseUrl = ref.watch(fluxerBaseUrlProvider);
  return FluxerClient(dio, baseUrl: baseUrl);
}

@Riverpod(keepAlive: true)
FluxerWorkerApi fluxerWorkerApi(Ref ref) {
  final Dio dio = ref.watch(fluxerDioProvider);
  final String baseUrl = ref.watch(fluxerBaseUrlProvider);
  return FluxerWorkerApi(dio, baseUrl: baseUrl);
}

@Riverpod(keepAlive: true)
String authFluxerBaseUrl(Ref ref) {
  return ref.watch(authInstanceSnapshotProvider).apiBaseUrl;
}

@Riverpod(keepAlive: true)
Dio authFluxerDio(Ref ref) {
  final String baseUrl = ref.watch(authFluxerBaseUrlProvider);
  final InstanceConfigSnapshot instance = ref.watch(
    authInstanceSnapshotProvider,
  );
  return _buildFluxerDio(
    ref: ref,
    baseUrl: baseUrl,
    instanceSnapshot: instance,
  );
}

@Riverpod(keepAlive: true)
FluxerClient authFluxerClient(Ref ref) {
  final Dio dio = ref.watch(authFluxerDioProvider);
  final String baseUrl = ref.watch(authFluxerBaseUrlProvider);
  return FluxerClient(dio, baseUrl: baseUrl);
}

@Riverpod(keepAlive: true)
class FluxerAuthToken extends _$FluxerAuthToken {
  String? _issuerBaseUrl;

  String? get issuerBaseUrl => _issuerBaseUrl;

  @override
  String? build() {
    _issuerBaseUrl = null;
    return null;
  }

  void setToken(String? token, {String? issuerBaseUrl}) {
    final String? issuer = token == null || token.isEmpty
        ? null
        : issuerBaseUrl ?? ref.read(fluxerBaseUrlProvider);
    if (state == token && _issuerBaseUrl == issuer) {
      return;
    }
    _issuerBaseUrl = issuer;
    if (state == token) {
      ref.notifyListeners();
      return;
    }
    state = token;
  }

  bool isIssuedBy(String apiBaseUrl) {
    final String? token = state;
    final String? issuer = _issuerBaseUrl;
    return token != null &&
        token.isNotEmpty &&
        issuer != null &&
        isSameBaseUrl(issuer, apiBaseUrl);
  }
}
