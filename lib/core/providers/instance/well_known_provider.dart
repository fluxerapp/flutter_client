import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/discovery_service.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';
import 'package:fluxer_app/core/instance/instance_compatibility.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'well_known_provider.g.dart';

@Riverpod(keepAlive: true)
class WellKnown extends _$WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() async {
    final Ref ref = this.ref;
    final InstanceConfigSnapshot snapshot = ref.watch(activeInstanceProvider);
    applyEachActivation(ref, () {
      if (state.value case final WellKnownFluxerResponse response) {
        InstanceEndpoints.apply(response);
      }
    });
    final WellKnownFluxerResponse? cached = snapshot.wellKnown;
    if (cached != null) {
      InstanceCompatibility.validateWellKnownDocument(cached);
      _applyWhenShown(cached);
      unawaited(Future<void>.microtask(refresh));
      return cached;
    }
    final WellKnownFluxerResponse response = await _fetch(
      ref.watch(fluxerDioProvider),
    );
    if (!ref.mounted) {
      return response;
    }
    _applyWhenShown(response);
    unawaited(_persistSnapshot(response));
    return response;
  }

  Future<void> refresh({bool silent = true}) async {
    final Ref ref = this.ref;
    if (!ref.mounted) {
      return;
    }
    if (!silent) {
      state = const AsyncLoading<WellKnownFluxerResponse>();
    }
    final String apiBaseUrl = ref.read(fluxerBaseUrlProvider);
    try {
      final WellKnownFluxerResponse response = await _fetch(
        ref.read(fluxerDioProvider),
      );
      if (!ref.mounted || ref.read(fluxerBaseUrlProvider) != apiBaseUrl) {
        return;
      }
      _applyWhenShown(response);
      state = AsyncData<WellKnownFluxerResponse>(response);
      await _persistSnapshot(response);
    } on InstanceDiscoveryException catch (error, stackTrace) {
      if (!ref.mounted) {
        return;
      }
      if (silent && state.hasValue && !_isCompatibilityFailure(error)) {
        return;
      }
      state = AsyncError<WellKnownFluxerResponse>(error, stackTrace);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted) {
        return;
      }
      if (silent && state.hasValue) {
        return;
      }
      state = AsyncError<WellKnownFluxerResponse>(error, stackTrace);
    }
  }

  static bool _isCompatibilityFailure(InstanceDiscoveryException error) {
    return error.reason == InstanceDiscoveryFailureReason.instanceOutdated ||
        error.reason == InstanceDiscoveryFailureReason.requiresNewerClient;
  }

  Future<WellKnownFluxerResponse> _fetch(Dio dio) async {
    final Response<Map<String, dynamic>> result = await dio
        .get<Map<String, dynamic>>('/.well-known/fluxer');
    final Map<String, dynamic>? data = result.data;
    if (data == null) {
      throw const InstanceDiscoveryException(
        'Invalid instance discovery response',
        reason: InstanceDiscoveryFailureReason.invalidDiscoveryResponse,
      );
    }
    final Map<String, dynamic> payload = Map<String, dynamic>.from(data);
    InstanceCompatibility.validateDiscoveryPayload(payload);
    final WellKnownFluxerResponse parsed =
        InstanceConfigSnapshot.parseWellKnown(payload);
    InstanceCompatibility.validateWellKnownDocument(parsed);
    return parsed;
  }

  void _applyWhenShown(WellKnownFluxerResponse response) {
    if (isActiveSession(ref)) {
      InstanceEndpoints.apply(response);
    }
  }

  Future<void> _persistSnapshot(WellKnownFluxerResponse response) async {
    final String? accountId = ref.mounted
        ? ref.read(sessionAccountIdProvider)
        : null;
    if (accountId == null) {
      return;
    }
    try {
      await ref
          .read(authRepositoryProvider)
          .persistInstanceSnapshot(
            userId: accountId,
            snapshot: ref.read(activeInstanceProvider).withWellKnown(response),
          );
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[WellKnown] Failed to persist instance snapshot: $error\n$stackTrace',
      );
    }
  }
}

@Riverpod(keepAlive: true)
InstanceConfigSnapshot refreshedActiveInstance(Ref ref) {
  final InstanceConfigSnapshot instance = ref.watch(activeInstanceProvider);
  final WellKnownFluxerResponse? fresh = ref
      .watch(wellKnownProvider)
      .asData
      ?.value;
  if (fresh == null || identical(fresh, instance.wellKnown)) {
    return instance;
  }
  return instance.withWellKnown(fresh);
}

@Riverpod(keepAlive: true)
String instanceInviteBaseUrl(Ref ref) {
  final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.watch(
    wellKnownProvider,
  );
  return wellKnown.when(
    data: (WellKnownFluxerResponse response) => response.endpoints.invite,
    loading: () => InstanceEndpoints.invite,
    error: (_, _) => InstanceEndpoints.invite,
  );
}

@Riverpod(keepAlive: true)
String instanceGiftBaseUrl(Ref ref) {
  final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.watch(
    wellKnownProvider,
  );
  return wellKnown.when(
    data: (WellKnownFluxerResponse response) => response.endpoints.gift,
    loading: () => InstanceEndpoints.gift,
    error: (_, _) => InstanceEndpoints.gift,
  );
}

@Riverpod(keepAlive: true)
String instanceStaticCdnBaseUrl(Ref ref) {
  final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.watch(
    wellKnownProvider,
  );
  return wellKnown.when(
    data: (WellKnownFluxerResponse response) => response.endpoints.staticCdn,
    loading: () => ref.watch(activeInstanceProvider).staticCdnBaseUrl,
    error: (_, _) => ref.watch(activeInstanceProvider).staticCdnBaseUrl,
  );
}

@Riverpod(keepAlive: true)
String instanceMediaBaseUrl(Ref ref) {
  final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.watch(
    wellKnownProvider,
  );
  return wellKnown.when(
    data: InstanceEndpoints.mediaOf,
    loading: () => ref.watch(activeInstanceProvider).mediaBaseUrl,
    error: (_, _) => ref.watch(activeInstanceProvider).mediaBaseUrl,
  );
}

@Riverpod(keepAlive: true)
String instanceWebAppBaseUrl(Ref ref) {
  final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.watch(
    wellKnownProvider,
  );
  return wellKnown.when(
    data: (WellKnownFluxerResponse response) => response.endpoints.webapp,
    loading: () => InstanceEndpoints.webApp,
    error: (_, _) => InstanceEndpoints.webApp,
  );
}

@Riverpod(keepAlive: true)
String instanceWebAppAddress(Ref ref) {
  return const InstanceEndpointNormalizer().describeApiEndpoint(
    ref.watch(instanceWebAppBaseUrlProvider),
  );
}
