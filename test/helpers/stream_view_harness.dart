import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/route_guild_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast_overlay.dart';
import 'package:fluxer_app/features/ui/voice/call_page_layout.dart';
import 'package:fluxer_app/features/ui/voice/participant_media_tile.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart'
    show AudioTrack, TrackSource, VideoDimensions, VideoQuality;
import 'package:riverpod/src/framework.dart' show Override;

import 'input_modality_override.dart';
import 'open_test_database.dart';
import 'test_l10n.dart';

const String kCallGuild = 'g1';
const String kCallChannel = 'voice-1';
const Channel kCallChannelInfo = Channel(
  id: kCallChannel,
  guildId: kCallGuild,
  name: 'Studio',
  type: ChannelType.guildVoice,
);
const Size kPhone = Size(390, 844);
const Size kPhoneSideways = Size(844, 390);
const Size kDuoClosed = Size(466, 678);
const Size kDuoOpen = Size(951, 669);
const Size kDuoUpright = Size(669, 951);
const Size kTablet = Size(1194, 834);
const Rect kDuoFoldAcross = Rect.fromLTRB(0, 455.5, 669, 495.5);
const Rect kDuoFoldDown = Rect.fromLTRB(455.5, 0, 495.5, 669);

VoiceState callVoice(String id, {bool stream = false}) => VoiceState(
  userId: id,
  guildId: kCallGuild,
  channelId: kCallChannel,
  connectionId: 'c-$id',
  selfStream: stream,
  selfMute: id == 'jonas',
);

final VoiceState kMe = callVoice('me');
final VoiceState kMira = callVoice('mira', stream: true);
final VoiceState kJonas = callVoice('jonas', stream: true);
final VoiceState kAma = callVoice('ama');

const String kMiraStream = 'c-mira|screen';
const String kJonasStream = 'c-jonas|screen';

class _Participant extends ChangeNotifier implements VoiceMediaParticipant {
  _Participant(this.identity);

  @override
  final String identity;

  @override
  bool get hasScreenShare => true;

  @override
  bool get hasScreenShareAudio => true;

  @override
  VoiceVideo? get cameraTrack => null;

  @override
  VoiceVideo? get screenShareTrack => null;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  bool get hasCamera => false;

  @override
  bool get hasSeparateScreenShareAudio => false;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => false;

  @override
  String? get userId => null;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {}

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}

class _Media implements VoiceMeshTransport {
  final Map<String, _Participant> _sharing = <String, _Participant>{
    for (final String id in <String>['mira', 'jonas'])
      id: _Participant('c-$id'),
  };

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) => voice.selfStream ? _sharing[userId] : null;

  @override
  Iterable<VoiceMediaParticipant> get participants => _sharing.values;

  @override
  bool get serverAnnouncesScreenShare => true;

  @override
  Set<String> get speakingKeys => const <String>{};

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _Connection extends Fake implements GatewayConnection {
  @override
  GatewayState get state => GatewayState.connected;

  @override
  void sendLazyRequest({
    required Map<String, LazyRequestSubscription> subscriptions,
  }) {}
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => VoiceSessionState(
    transport: _Media(),
    isConnected: true,
    guildId: kCallGuild,
    channelId: kCallChannel,
    activeConnectionId: 'c-me',
  );

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) {}
}

final NotifierProvider<_Call, List<VoiceState>> _callProvider =
    NotifierProvider<_Call, List<VoiceState>>(_Call.new);

class _Call extends Notifier<List<VoiceState>> {
  @override
  List<VoiceState> build() => <VoiceState>[kMe, kMira, kJonas, kAma];

  List<VoiceState> get voices => state;

  set voices(List<VoiceState> next) => state = next;
}

class CallPage {
  CallPage(this.tester, this.container, this._keyboard);

  final WidgetTester tester;
  final ProviderContainer container;
  final ValueNotifier<double> _keyboard;

  Future<void> setKeyboard(double height) async {
    _keyboard.value = height;
    await settle();
  }

  Future<void> settle() async {
    await tester.pump();
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
  }

  Finder media(String userId) => find.byWidgetPredicate(
    (Widget widget) =>
        widget is VoiceParticipantMediaTile &&
        widget.userId == userId &&
        widget.tileSource == VoiceParticipantTileSource.screenShare,
  );

  State mediaState(String userId) => tester.state(media(userId));

  Future<void> setVoices(List<VoiceState> voices) async {
    container.read(_callProvider.notifier).voices = voices;
    container
        .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
        .updateBulk(voices);
    await settle();
  }

  Future<void> end() async {
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  }
}

Future<CallPage> pumpCallPage(
  WidgetTester tester, {
  Size size = kPhone,
  EdgeInsets padding = const EdgeInsets.only(top: 47, bottom: 34),
  Rect? hinge,
  bool chat = false,
  bool reduceMotion = false,
  double textScale = 1,
  double keyboard = 0,
  TextDirection? direction,
  Widget? body,
  FluxerDatabase? database,
  bool gated = false,
  List<Override> overrides = const <Override>[],
}) async {
  debugSetFluxerRuntimeMobileFormFactor(value: true);
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('com.llfbandit.record/messages'),
    (MethodCall call) async => null,
  );
  addTearDown(() => debugSetFluxerRuntimeMobileFormFactor(value: null));
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final String key = voiceChannelParticipantsFamilyKey(
    kCallGuild,
    kCallChannel,
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
      inputModalityOverride(touch: true),
      voiceSessionProvider.overrideWith(_Session.new),
      currentUserIdProvider.overrideWithValue('me'),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      gatewayConnectionProvider.overrideWithValue(_Connection()),
      channelByIdProvider(
        kCallChannel,
      ).overrideWithValue(const AsyncData<Channel?>(kCallChannelInfo)),
      routeGuildProvider(kCallGuild).overrideWithValue(
        const AsyncData<Guild?>(Guild(id: kCallGuild, name: 'Fluxer HQ')),
      ),
      shouldShowMatureContentGateProvider(
        kCallChannel,
      ).overrideWith((Ref ref) => gated),
      voiceChannelTextChatSupportedProvider(
        kCallChannel,
      ).overrideWith((Ref ref) => chat),
      for (final String id in <String>['me', 'mira', 'jonas', 'ama'])
        for (final provider in <(String, String?)>[(id, kCallGuild)])
          guildUserDisplayProvider(provider).overrideWith(
            (Ref ref) => AsyncValue<GuildUserDisplay?>.data(_display(id)),
          ),
      guildUserDisplayFromDbProvider.overrideWith(
        (Ref ref, (String, String?) args) =>
            AsyncValue<GuildUserDisplay?>.data(_display(args.$1)),
      ),
      voiceChannelGridStructureProvider(key).overrideWith(
        (Ref ref) => ref
            .watch(_callProvider)
            .map((VoiceState v) => '${v.connectionId}${v.selfStream}')
            .join(';'),
      ),
      voiceChannelParticipantsProvider(key).overrideWith(
        (Ref ref) => <VoiceChannelParticipantData>[
          for (final VoiceState voice in ref.watch(_callProvider))
            VoiceChannelParticipantData(userId: voice.userId, voice: voice),
        ],
      ),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  container
      .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
      .updateBulk(container.read(_callProvider));
  container.read(viewerStreamCoordinatorProvider);
  final FluxerColorTheme colors = buildDarkColorTheme();
  final ValueNotifier<double> keyboardHeight = ValueNotifier<double>(keyboard);
  addTearDown(keyboardHeight.dispose);
  final MediaQueryData media = MediaQueryData(
    size: size,
    padding: padding,
    viewPadding: padding,
    disableAnimations: reduceMotion,
    textScaler: TextScaler.linear(textScale),
    displayFeatures: <ui.DisplayFeature>[
      if (hinge != null)
        ui.DisplayFeature(
          bounds: hinge,
          type: ui.DisplayFeatureType.hinge,
          state: ui.DisplayFeatureState.postureHalfOpened,
        ),
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colors,
          textTheme: FluxerTextTheme.fromColors(colors),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        builder: (BuildContext context, Widget? child) =>
            ValueListenableBuilder<double>(
              valueListenable: keyboardHeight,
              builder: (BuildContext context, double height, _) => MediaQuery(
                data: media.copyWith(
                  viewInsets: EdgeInsets.only(bottom: height),
                ),
                child: direction == null
                    ? child!
                    : Directionality(textDirection: direction, child: child!),
              ),
            ),
        home: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: colors.chatBackground,
          body: FluxerToastOverlay(
            child:
                body ??
                const VoiceCallMobilePageLayout(
                  channelId: kCallChannel,
                  child: VoiceParticipantGrid(
                    guildId: kCallGuild,
                    channelId: kCallChannel,
                  ),
                ),
          ),
        ),
      ),
    ),
  );
  final CallPage page = CallPage(tester, container, keyboardHeight);
  await page.settle();
  return page;
}

GuildUserDisplay _display(String id) => GuildUserDisplay(
  displayName: switch (id) {
    'mira' => 'Mira',
    'jonas' => 'Jonas',
    'ama' => 'Ama',
    _ => 'You',
  },
  accountDisplayName: id,
  avatarUrl: null,
  avatarColor: switch (id) {
    'mira' => 0x8A4B6B,
    'jonas' => 0x3F6D7A,
    'ama' => 0x6B6A35,
    _ => 0x4B4F8A,
  },
);
