import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/discovery_service.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_instance_provider.g.dart';

// ignore: do_not_use_environment -- compile-time override for the API base URL
const _kFluxerBaseUrl = String.fromEnvironment('FLUXER_BASE_URL');

final Provider<InstanceConfigSnapshot?> sessionInstanceProvider =
    Provider<InstanceConfigSnapshot?>((Ref ref) => null);

@Riverpod(keepAlive: true)
class ActiveInstance extends _$ActiveInstance {
  final InstanceEndpointNormalizer _normalizer =
      const InstanceEndpointNormalizer();
  final InstanceDiscoveryService _discoveryService = InstanceDiscoveryService();
  int _connectSeq = 0;

  @override
  InstanceConfigSnapshot build() {
    applyEachActivation(ref, () => state.apply());
    final InstanceConfigSnapshot? stored = ref.read(sessionInstanceProvider);
    if (stored != null) {
      if (isActiveSession(ref)) {
        stored.apply();
      }
      return stored;
    }
    final String configuredBaseUrl = _kFluxerBaseUrl.trim();
    if (configuredBaseUrl.isNotEmpty) {
      return InstanceConfigSnapshot(
        apiBaseUrl: configuredBaseUrl,
        gatewayUrl: '',
        displayDomain: _normalizer.extractDisplayDomain(configuredBaseUrl),
      );
    }
    return InstanceConfigSnapshot.officialDefault();
  }

  String describeApiEndpoint() {
    return _normalizer.describeApiEndpoint(state.apiBaseUrl);
  }

  Future<InstanceConfigSnapshot> discoverEndpoint(String input) {
    return _discoveryService.connectToEndpoint(input);
  }

  Future<List<RecentInstance>> connectToEndpoint(String input) async {
    final int connectId = ++_connectSeq;
    final InstanceConfigSnapshot snapshot = await _discoveryService
        .connectToEndpoint(input);
    if (connectId != _connectSeq) {
      return await ref
          .read(deviceDatabaseProvider)
          .recentInstancesDao
          .getRecentInstances();
    }
    _applySnapshot(snapshot);
    return await ref
        .read(deviceDatabaseProvider)
        .recentInstancesDao
        .touchRecentInstance(
          domain: snapshot.displayDomain,
          name: snapshot.instanceDisplayName,
          url: _normalizer.describeApiEndpoint(
            _normalizer.normalizeEndpoint(input),
          ),
        );
  }

  void cancelPendingConnection() {
    ++_connectSeq;
  }

  void applySnapshot(InstanceConfigSnapshot snapshot) {
    cancelPendingConnection();
    _applySnapshot(snapshot);
  }

  void _applySnapshot(InstanceConfigSnapshot snapshot) {
    if (isActiveSession(ref)) {
      snapshot.apply();
    }
    state = snapshot;
  }

  void resetToOfficialDefault() {
    applySnapshot(InstanceConfigSnapshot.officialDefault());
  }
}

@Riverpod(keepAlive: true)
String fluxerBaseUrl(Ref ref) {
  return ref.watch(activeInstanceProvider).apiBaseUrl;
}

@Riverpod(keepAlive: true)
String? activeInstanceGatewayUrl(Ref ref) {
  final InstanceConfigSnapshot instance = ref.watch(activeInstanceProvider);
  final String gateway = instance.gatewayUrl.trim();
  if (gateway.isEmpty ||
      !isGatewayTrustedForApi(gateway, instance.apiBaseUrl)) {
    return null;
  }
  return gateway;
}

@Riverpod(keepAlive: true)
String activeInstanceDisplayDomain(Ref ref) {
  final String domain = ref.watch(activeInstanceProvider).displayDomain;
  return const InstanceEndpointNormalizer().formatDisplayDomain(domain);
}

@Riverpod(keepAlive: true)
bool isActiveInstanceOfficial(Ref ref) {
  final String apiBaseUrl = ref.watch(fluxerBaseUrlProvider);
  return const InstanceEndpointNormalizer().isOfficialInstanceInput(apiBaseUrl);
}

@Riverpod(keepAlive: true)
bool activeInstanceSupportsPasskeys(Ref ref) {
  return passkeysSupportedFor(ref.watch(fluxerBaseUrlProvider));
}
