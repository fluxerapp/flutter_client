import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_streams_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/providers/rtc_regions_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod/src/framework.dart' show Override;

import 'input_modality_override.dart';

const VoiceConnectionStats kHealthyCall = VoiceConnectionStats(
  currentLatencyMs: 42,
  latencyHistory: <int>[40, 44, 52, 41, 39, 60, 48, 42, 45, 42],
  quality: EngineCallQuality(packetLoss: 0.4, jitterMs: 6),
);

const ConnectionDisplay kConnected = ConnectionDisplay(
  status: ConnectionStatus.connected,
  quality: ConnectionQuality(level: 4, pingMs: 42),
);

class PanelSession extends VoiceSession {
  PanelSession([this.initial = _kInCall]);

  static const VoiceSessionState _kInCall = VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'c1',
    activeConnectionId: 'conn-1',
  );

  final VoiceSessionState initial;
  final List<String> log = <String>[];

  @override
  VoiceSessionState build() => initial;

  @override
  Future<void> leaveVoice({bool endCall = true}) async => log.add('leave');

  @override
  void dismissFailedVoiceConnection() => log.add('dismiss');

  @override
  Future<void> retryFailedVoiceConnection() async => log.add('retry');

  @override
  Future<void> toggleSelfVideo() async => log.add('camera');
}

class PanelSettings extends VoiceSettings {
  PanelSettings([this.initial = const VoiceSettingsState()]);

  final VoiceSettingsState initial;

  @override
  VoiceSettingsState build() => initial;

  @override
  Future<void> setShareAudioMuted({required bool value}) async =>
      state = state.copyWith(shareAudioMuted: value);
}

class PanelDisplay extends ConnectionDisplayNotifier {
  PanelDisplay(this.initial);

  final ConnectionDisplay? initial;

  @override
  ConnectionDisplay? build() => initial;

  ConnectionDisplay? get shown => state;

  set shown(ConnectionDisplay? display) => state = display;
}

class _Channels extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: Guild(id: 'g1', name: 'Fluxer HQ'),
    categories: <ChannelCategory>[
      ChannelCategory(
        id: kUncategorizedCategoryId,
        name: '',
        channels: <Channel>[
          Channel(
            id: 'c1',
            guildId: 'g1',
            name: 'General',
            type: ChannelType.guildVoice,
          ),
        ],
      ),
    ],
    selectedChannelId: null,
  );
}

class _Guilds extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: 'g1', name: 'Fluxer HQ')],
  );
}

List<Override> connectionPanelOverrides({
  PanelSession? session,
  PanelSettings? settings,
  ConnectionDisplay? display = kConnected,
  VoiceConnectionStats stats = kHealthyCall,
  LocalStreams streams = const LocalStreams(),
  CallPrivacy? privacy = const CallPrivacy(
    code: '12345 67890 11111 22222 33333 44444',
  ),
  OwnPriority priority = OwnPriority.none,
  VoiceState self = const VoiceState(userId: '1', connectionId: 'conn-1'),
  bool canStream = true,
  bool touch = false,
}) {
  final StageRole? role = display?.stageRole;
  return <Override>[
    inputModalityOverride(touch: touch),
    voiceSessionProvider.overrideWith(() => session ?? PanelSession()),
    voiceSettingsProvider.overrideWith(() => settings ?? PanelSettings()),
    connectionDisplayProvider.overrideWith(() => PanelDisplay(display)),
    voiceConnectionStatsProvider.overrideWithValue(stats),
    localStreamsProvider.overrideWithValue(streams),
    callPrivacyProvider.overrideWithValue(privacy),
    ownPriorityProvider.overrideWithValue(priority),
    activeSelfVoiceStateProvider.overrideWithValue(self),
    channelListViewModelProvider.overrideWith(_Channels.new),
    guildListViewModelProvider.overrideWith(_Guilds.new),
    selfCanStreamProvider.overrideWithValue(canStream),
    videoCameraCapabilityProvider.overrideWith(
      (Ref ref) => Future<bool>.value(true),
    ),
    screenShareCapabilityProvider.overrideWith(
      (Ref ref) => Future<bool>.value(true),
    ),
    soundboardCallProvider.overrideWithValue(role == null ? 'c1' : null),
    stageSessionChannelProvider.overrideWithValue(
      role == null ? null : (guildId: 'g1', channelId: 'c1'),
    ),
    stageShownInstanceProvider('c1').overrideWithValue(null),
    stagePermissionsProvider('c1').overrideWithValue(StagePermissions.none),
    voiceRtcRegionsProvider.overrideWith(
      (Ref ref) => const <RtcRegionResponse>[],
    ),
  ];
}
