import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:riverpod/misc.dart' show ProviderFamily;

enum OwnPriority { none, available, active }

final Provider<OwnPriority> ownPriorityProvider =
    Provider.autoDispose<OwnPriority>((Ref ref) {
      final String? channelId = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) =>
              s.engine == null || s.guildId == null ? null : s.channelId,
        ),
      );
      if (channelId == null) {
        return OwnPriority.none;
      }
      final int permissions = ref.watch(
        channelPermissionCacheProvider(
          watchAccountUserId(ref),
        ).select((ChannelPermissionCaches caches) => caches[channelId] ?? 0),
      );
      if (!hasPermission(permissions, PermissionBits.prioritySpeaker)) {
        return OwnPriority.none;
      }
      return ref.watch(voicePrioritySpeakerProvider)
          ? OwnPriority.active
          : OwnPriority.available;
    });

final NotifierProvider<_RemotePriority, Set<String>> _remotePriorityProvider =
    NotifierProvider.autoDispose<_RemotePriority, Set<String>>(
      _RemotePriority.new,
    );

class _RemotePriority extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    final EngineTransport? engine = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine),
    );
    if (engine == null) {
      return const <String>{};
    }
    void onChanged() => state = engine.call.prioritySpeaking.toSet();
    engine.addListener(onChanged);
    ref.onDispose(() => engine.removeListener(onChanged));
    return engine.call.prioritySpeaking.toSet();
  }

  @override
  bool updateShouldNotify(Set<String> previous, Set<String> next) =>
      !setEquals(previous, next);
}

final ProviderFamily<bool, String?> speaksWithPriorityProvider = Provider
    .autoDispose
    .family<bool, String?>((Ref ref, String? connectionId) {
      final String? own = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => s.activeConnectionId,
        ),
      );
      if (connectionId == null) {
        return false;
      }
      return connectionId == own
          ? ref.watch(ownPriorityProvider) == OwnPriority.active
          : ref.watch(_remotePriorityProvider).contains(connectionId);
    });
