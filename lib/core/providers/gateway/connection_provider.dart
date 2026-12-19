import 'package:dio/dio.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/identify_client_properties.dart';
import 'package:fluxer_app/core/gateway/presence_coordinator.dart';
import 'package:fluxer_app/core/gateway/ready_guild_parser.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/observability/fluxer_observability.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/router/app_location_persistence.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show currentUserIdProvider;
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connection_provider.g.dart';

@Riverpod(keepAlive: true)
bool gatewayHasAuthToken(Ref ref) {
  ref.watch(fluxerAuthTokenProvider);
  final String apiBaseUrl = ref.watch(fluxerBaseUrlProvider);
  return ref.read(fluxerAuthTokenProvider.notifier).isIssuedBy(apiBaseUrl);
}

@Riverpod(keepAlive: true)
class IdentifyInitialGuildId extends _$IdentifyInitialGuildId {
  @override
  String? build() => null;

  void set(String? guildId) {
    if (!ref.mounted || state == guildId) {
      return;
    }
    state = guildId;
  }
}

Future<void> restoreIdentifyInitialGuildId(
  IdentifyInitialGuildId notifier,
  FluxerDatabase database,
) async {
  final String? location = await readPersistedAppLocation(database);
  notifier.set(location == null ? null : extractGuildId(location));
}

String? readGatewaySessionId(Ref ref) => ref.read(gatewayHasAuthTokenProvider)
    ? ref.read(gatewayConnectionProvider).sessionId
    : null;

const List<String> kLegacyFavoritesEvents = <String>[
  'FAVORITE_MEME_CREATE',
  'FAVORITE_MEME_UPDATE',
  'FAVORITE_MEME_DELETE',
  'SAVED_MESSAGE_CREATE',
  'SAVED_MESSAGE_DELETE',
];

@Riverpod(keepAlive: true)
GatewayConnection gatewayConnection(Ref ref) {
  final Dio dio = ref.watch(fluxerDioProvider);
  final bool hasToken = ref.watch(gatewayHasAuthTokenProvider);
  ref.watch(activeInstanceProvider);

  if (!hasToken) {
    throw StateError('Cannot create gateway connection without auth token');
  }

  final String token = ref.read(fluxerAuthTokenProvider)!;
  final clientProperties = ref.read(fluxerClientPropertiesProvider);

  final bool active = isActiveSession(ref);
  final String? initialGuildId =
      ref.read(activeGuildIdProvider) ??
      ref.read(identifyInitialGuildIdProvider);

  final bool favoritesEnabled = readFavoritesEnabledFor(
    ref.read(localSettingsStoreProvider),
    ref.read(currentUserIdProvider),
  );

  final connection = GatewayConnection(
    token: token,
    dio: dio,
    gatewayUrl: ref.watch(activeInstanceGatewayUrlProvider),
    initialGuildId: active ? initialGuildId : null,
    presence: active || !isFluxerNativeMobileOs
        ? null
        : kInactiveAccountPresence,
    flags:
        GatewayIdentifyFlagBits.debounceMessageReactions |
        GatewayIdentifyFlagBits.channelThreads |
        GatewayIdentifyFlagBits.stageChannels |
        (favoritesEnabled ? GatewayIdentifyFlagBits.favorites : 0),
    ignoredEvents: favoritesEnabled ? kLegacyFavoritesEvents : const <String>[],
    traceAsync: FluxerObservability.instance.traceAsync,
    traceSync: FluxerObservability.instance.traceSync,
    properties: buildGatewayIdentifyProperties(clientProperties),
    prepareReady: buildReadyGuildRows,
  );

  ref.onDispose(connection.dispose);
  return connection;
}
