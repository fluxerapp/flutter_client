import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_backdrop.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_app/features/ui/voice/call_avatar.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_expandable_sheet.dart';
import 'package:fluxer_app/features/ui/voice/channel_join_button.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/presentation/channel_page_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_join_empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_empty_state.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:visibility_detector/visibility_detector.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';
import '../../../helpers/wide_layout_test_sizes.dart';

const String _guildId = 'g1';
const String _channelId = 'voice-1';

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  group('VoiceChannelPageView layout gates', () {
    testWidgets('shows join UI when not in this voice channel', (
      WidgetTester tester,
    ) async {
      await _pumpPage(tester);
      expect(find.byType(VoiceChannelJoinEmptyState), findsOneWidget);
      expect(find.byType(ChatWallpaperBackdrop), findsNothing);
      expect(find.byType(VoiceChannelJoinButton), findsOneWidget);
      expect(find.text('Join voice channel'), findsOneWidget);
      expect(
        find.text('This is a voice channel. Connect to start talking!'),
        findsNothing,
      );
      expect(
        find.textContaining('end-to-end encrypted', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey<String>('voice-participant-grid')),
        findsNothing,
      );
      expect(find.text('Connecting…'), findsNothing);
    });

    testWidgets('shows self voice card while connecting', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(
          isConnecting: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();

      expect(
        find.byKey(const ValueKey<String>('voice-participant-grid')),
        findsOneWidget,
      );
      expect(find.byType(VoiceCallAvatar), findsOneWidget);
      expect(find.text('Connecting…'), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('hides connecting pill after connected', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(
          isConnecting: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();
      expect(find.text('Connecting…'), findsOneWidget);

      session.setSession(
        const VoiceSessionState(
          isConnected: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();

      expect(
        find.byKey(const ValueKey<String>('voice-participant-grid')),
        findsOneWidget,
      );
      expect(find.text('Connecting…'), findsNothing);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('shows join error banner when session has errorMessage', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(errorMessage: kVoiceSessionErrorMicPermission),
      );
      await tester.pump();
      expect(find.byType(VoiceChannelJoinButton), findsOneWidget);
      expect(
        find.textContaining('microphone', findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('hides an error that belongs to another channel', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(
          errorMessage: kVoiceSessionErrorMicPermission,
          channelId: 'other-voice-channel',
        ),
      );
      await tester.pump();
      expect(find.byType(VoiceChannelJoinEmptyState), findsOneWidget);
      expect(find.byType(VoiceJoinErrorBanner), findsNothing);

      session.setSession(
        const VoiceSessionState(
          errorMessage: kVoiceSessionErrorMicPermission,
          channelId: _channelId,
        ),
      );
      await tester.pump();
      expect(find.byType(VoiceJoinErrorBanner), findsOneWidget);
    });

    testWidgets('a second tap on join is ignored while the first is pending', (
      WidgetTester tester,
    ) async {
      final _PendingJoinSession session = _PendingJoinSession();
      final GatewayConnection gateway = GatewayConnection(
        token: 'test-token',
        dio: Dio(),
      );
      addTearDown(gateway.dispose);
      await _pumpPage(
        tester,
        voiceSession: session,
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(gateway),
        ],
      );
      final Finder join = find.byType(VoiceChannelJoinButton);
      await tester.tap(join);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(tester.widget<VoiceChannelJoinButton>(join).onPressed, isNull);
      expect(tester.widget<VoiceChannelJoinButton>(join).isLoading, isTrue);
      await tester.tap(join, warnIfMissed: false);
      await tester.pump();
      session.pending.complete(true);
      await tester.pump();
      await tester.pump();
      expect(session.connectCallCount, 1);
      expect(find.text(testL10n.voiceJoinFailedTitle), findsNothing);
      expect(tester.widget<VoiceChannelJoinButton>(join).onPressed, isNotNull);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('still shows join UI when connecting to a different channel', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(
          isConnecting: true,
          channelId: 'other-voice-channel',
        ),
      );
      await tester.pump();

      final VoiceChannelJoinButton joinButton = tester.widget(
        find.byType(VoiceChannelJoinButton),
      );
      expect(joinButton.onPressed, isNotNull);
    });

    testWidgets(
      'shows connecting UI when guild id differs but channel matches',
      (WidgetTester tester) async {
        final _MutableVoiceSession session = _MutableVoiceSession();
        await _pumpPage(tester, voiceSession: session);
        session.setSession(
          const VoiceSessionState(isConnecting: true, channelId: _channelId),
        );
        await tester.pump();

        expect(find.text('Connecting…'), findsOneWidget);
        expect(find.byType(VoiceChannelJoinButton), findsNothing);
      },
    );

    testWidgets('shows transport failure banner on empty state', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(tester, voiceSession: session);
      session.setSession(
        const VoiceSessionState(
          errorMessage: kVoiceSessionErrorTransportFailed,
        ),
      );
      await tester.pump();
      expect(
        find.textContaining('connect', findRichText: true),
        findsOneWidget,
      );
    });
  });

  group('VoiceChannelPageView desktop chat toggle', () {
    testWidgets('hides chat toggle on tablet sizes', (
      WidgetTester tester,
    ) async {
      await _pumpPage(
        tester,
        size: kTabletLandscapeTestViewportSize,
        textChatSupported: true,
        touchPrimary: true,
      );

      expect(find.byKey(kDesktopVoiceChatToggleKey), findsNothing);
    });

    testWidgets('hides chat toggle when shortest side is below desktop', (
      WidgetTester tester,
    ) async {
      await _pumpPage(
        tester,
        size: kWideTestViewportSize,
        textChatSupported: true,
        touchPrimary: true,
      );

      expect(find.byKey(kDesktopVoiceChatToggleKey), findsNothing);
    });

    testWidgets('shows chat toggle on desktop sizes', (
      WidgetTester tester,
    ) async {
      await _pumpPage(
        tester,
        size: kDesktopTestViewportSize,
        textChatSupported: true,
      );

      expect(find.byKey(kDesktopVoiceChatToggleKey), findsOneWidget);
    });

    testWidgets('uses the touch call page for touch on a desktop size', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(
        tester,
        voiceSession: session,
        size: kDesktopTestViewportSize,
        textChatSupported: true,
        touchPrimary: true,
      );
      session.setSession(
        const VoiceSessionState(
          isConnected: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();

      expect(find.byType(VoiceDesktopStage), findsNothing);
      expect(find.byType(VoiceCallMobilePageLayout), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('uses the pointer HUD stage for a mouse on a tablet size', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(
        tester,
        voiceSession: session,
        size: kTabletLandscapeTestViewportSize,
        textChatSupported: true,
      );
      session.setSession(
        const VoiceSessionState(
          isConnected: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();

      expect(find.byType(VoiceDesktopStage), findsOneWidget);
      expect(find.byType(VoiceCallMobilePageLayout), findsNothing);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('uses the pointer HUD stage with a corner chat toggle', (
      WidgetTester tester,
    ) async {
      final _MutableVoiceSession session = _MutableVoiceSession();
      await _pumpPage(
        tester,
        voiceSession: session,
        size: kDesktopTestViewportSize,
        textChatSupported: true,
      );
      session.setSession(
        const VoiceSessionState(
          isConnected: true,
          guildId: _guildId,
          channelId: _channelId,
        ),
      );
      await tester.pump();

      expect(find.byType(VoiceDesktopStage), findsOneWidget);
      expect(find.byType(VoiceDesktopControlBar), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(VoiceDesktopStage),
          matching: find.byKey(kDesktopVoiceChatToggleKey),
        ),
        findsOneWidget,
      );
      await releaseTestWidgetTree(tester);
    });
  });
}

Future<void> _pumpPage(
  WidgetTester tester, {
  _MutableVoiceSession? voiceSession,
  Size size = const Size(390, 844),
  bool textChatSupported = false,
  bool touchPrimary = false,
  List<Override> overrides = const <Override>[],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final FluxerDatabase db = openTestDatabase();
  final _MutableVoiceSession session = voiceSession ?? _MutableVoiceSession();
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        ..._voicePageOverrides(
          db: db,
          session: session,
          textChatSupported: textChatSupported,
        ),
        inputModalityOverride(touch: touchPrimary),
        ...overrides,
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: const Scaffold(
          body: VoiceChannelPageView(guildId: _guildId, channelId: _channelId),
        ),
      ),
    ),
  );
  await tester.pump();
}

List<Override> _voicePageOverrides({
  required FluxerDatabase db,
  required _MutableVoiceSession session,
  bool textChatSupported = false,
}) {
  const Channel channel = Channel(
    id: _channelId,
    guildId: _guildId,
    name: 'Lobby',
    type: ChannelType.guildVoice,
    parentId: 'cat1',
  );
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(db),
    inMatureBlurRegionProvider.overrideWith(
      (Ref ref) => Future<bool>.value(false),
    ),
    voiceSessionProvider.overrideWith(() => session),
    guildListViewModelProvider.overrideWith(_FakeGuildListViewModel.new),
    chatViewModelProvider.overrideWith(_FakeChatViewModel.new),
    channelByIdProvider(
      _channelId,
    ).overrideWith((ref) => Stream<Channel?>.value(channel)),
    channelListViewModelProvider.overrideWith(
      () => _FakeChannelListViewModel(
        const ChannelListState(
          guild: null,
          selectedChannelId: null,
          categories: [
            ChannelCategory(id: 'cat1', name: 'Voice', channels: [channel]),
          ],
        ),
      ),
    ),
    currentUserIdProvider.overrideWithValue('me'),
    localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
    guildUserDisplayFromDbProvider.overrideWith(
      (Ref ref, (String, String?) args) =>
          const AsyncValue<GuildUserDisplay?>.data(null),
    ),
    voiceJoinEligibilityProvider(
      _channelId,
    ).overrideWith((ref) => const VoiceJoinEligibility(canJoin: true)),
    voiceChannelTextChatSupportedProvider(
      _channelId,
    ).overrideWith((ref) => textChatSupported),
    channelUnreadProvider(
      _channelId,
    ).overrideWith((ref) => Stream<UnreadState>.value(const UnreadState())),
    voiceChannelParticipantsProvider(
      voiceChannelParticipantsFamilyKey(_guildId, _channelId),
    ).overrideWith((ref) => const <VoiceChannelParticipantData>[]),
  ];
}

class _FakeChannelListViewModel extends ChannelListViewModel {
  _FakeChannelListViewModel(this._state);

  final ChannelListState _state;

  @override
  ChannelListState build() => _state;
}

class _FakeGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[
      Guild(id: _guildId, name: 'Test Guild', features: <String>['VOICE_E2EE']),
    ],
  );
}

class _FakeChatViewModel extends ChatViewModel {
  @override
  ChatViewState build() => const ChatViewState(
    channelId: _channelId,
    messages: <Message>[],
    replyingTo: null,
    replyMentioning: false,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: false,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );

  @override
  Future<void> switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) async {}
}

class _MutableVoiceSession extends VoiceSession {
  VoiceSessionState _sessionState = const VoiceSessionState();

  @override
  VoiceSessionState build() => _sessionState;

  void setSession(VoiceSessionState next) {
    _sessionState = next;
    state = next;
  }
}

class _PendingJoinSession extends _MutableVoiceSession {
  final Completer<bool> pending = Completer<bool>();
  int connectCallCount = 0;

  @override
  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) {
    connectCallCount++;
    return pending.future;
  }
}
