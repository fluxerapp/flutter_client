import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/voice/call_page_layout.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_bar.dart';
import 'package:fluxer_app/features/ui/voice/participant_media_tile.dart';
import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_members_divider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_members_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_members_toggle.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/focus_members_row_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../../../helpers/wide_layout_test_sizes.dart';

const String _guildId = 'g1';
const String _channelId = 'voice-1';
const String _me = 'me';
const Size _phone = Size(390, 844);

const VoiceState _phoneVoice = VoiceState(
  userId: _me,
  guildId: _guildId,
  channelId: _channelId,
  connectionId: 'phone',
  isMobile: true,
);
const VoiceState _desktopVoice = VoiceState(
  userId: _me,
  guildId: _guildId,
  channelId: _channelId,
  connectionId: 'desktop',
  selfStream: true,
);

final String _streamTileId = voiceParticipantTileId(
  voice: _desktopVoice,
  userId: _me,
  source: VoiceParticipantTileSource.screenShare,
);

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  testWidgets('joining a stage does not preload your own tile', (
    WidgetTester tester,
  ) async {
    await _pumpConnectingStage(tester);

    expect(find.text('Connecting…'), findsOneWidget);
    expect(find.byType(VoiceParticipantMediaTile), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
  });

  testWidgets('focus puts the watched stream on stage, not the avatar tile', (
    WidgetTester tester,
  ) async {
    await _pumpCall(tester);

    final VoiceParticipantMediaTile stream = _mediaTile(
      tester,
      VoiceParticipantTileSource.screenShare,
    );
    final VoiceParticipantMediaTile avatar = _mediaTile(
      tester,
      VoiceParticipantTileSource.camera,
    );
    expect(stream.isTileFocused, isTrue);
    expect(avatar.isTileFocused, isFalse);

    final Rect streamRect = _mediaRect(
      tester,
      VoiceParticipantTileSource.screenShare,
    );
    final Rect avatarRect = _mediaRect(
      tester,
      VoiceParticipantTileSource.camera,
    );
    expect(streamRect.width, _phone.width);
    expect(streamRect.width / streamRect.height, closeTo(16 / 9, 0.01));
    expect(avatarRect.width, lessThan(streamRect.width * 0.75));

    final double controlsTop =
        _phone.height -
        voiceChannelControlMorphingHeaderHeight() -
        kVoiceControlBarVerticalPadding * 2;
    expect(avatarRect.bottom, lessThanOrEqualTo(controlsTop));
    expect(streamRect.bottom, lessThanOrEqualTo(avatarRect.top));

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
  });

  testWidgets('tapping the focused stream on a phone keeps focus', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);

    await tester.tapAt(
      _mediaRect(tester, VoiceParticipantTileSource.screenShare).center,
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      container.read(voiceCallLayoutProvider).mode,
      VoiceCallLayoutMode.focus,
    );
    expect(
      _mediaTile(tester, VoiceParticipantTileSource.screenShare).isTileFocused,
      isTrue,
    );

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a share in an engine call can be watched from its tile', (
    WidgetTester tester,
  ) async {
    final FakeBackend backend = FakeBackend();
    final FakeStreamGateway gateway = FakeStreamGateway();
    final EngineClient client = EngineClient(backend, FakeHost());
    final EngineTransport transport = EngineTransport(
      client: client,
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: gateway,
    )..call.connect();
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '10',
      'session_id': 'sharer',
    });
    await _pumpEngineCall(tester, transport);

    expect(_mediaFinder(VoiceParticipantTileSource.screenShare), findsOne);
    expect(gateway.log, isEmpty);

    await tester.tap(find.text(testL10n.voiceWatchStream));
    await tester.pump(const Duration(milliseconds: 400));
    expect(gateway.log, <String>['watch:guild:1:2:10']);

    transport.streams.onServerUpdate(
      streamKey: 'guild:1:2:10',
      token: 'stream',
      endpoint: 'wss://stream.example.com',
    );
    backend.emit('participant_video', <String, Object?>{
      'connection': 2,
      'user_id': '10',
      'session_id': 'sharer',
      'track': 'screen',
      'active': true,
      'paused': false,
    });
    await tester.pump();
    await tester.pump();
    backend.emit('view_size', <String, Object?>{
      'connection': 2,
      'view': 1,
      'width': 1280,
      'height': 720,
    });
    await tester.pump();
    expect(find.byType(Texture), findsOne);

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() async {
      await transport.close();
      await client.dispose();
    });
  });

  testWidgets('your own share from another device can be watched', (
    WidgetTester tester,
  ) async {
    final FakeBackend backend = FakeBackend();
    final EngineClient client = EngineClient(backend, FakeHost());
    final FakeStreamGateway gateway = FakeStreamGateway();
    final EngineTransport transport = EngineTransport(
      client: client,
      grant: testGrant(),
      observer: RecordingObserver(),
      streamGateway: gateway,
    )..call.connect();
    backend.emit('participant_joined', <String, Object?>{
      'user_id': '3',
      'session_id': 'sharer',
    });
    await _pumpEngineCall(tester, transport, sharerId: '3');

    await tester.tap(find.text(testL10n.voiceWatchStream));
    await tester.pump(const Duration(milliseconds: 400));
    expect(gateway.log, <String>['watch:guild:1:2:3']);

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() async {
      await transport.close();
      await client.dispose();
    });
  });

  testWidgets('tablet grid centers for visible and hidden call controls', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpTabletGridCall(tester);

    final double screenHeight = kTabletLandscapeTestViewportSize.height;
    final double controlsFootprint =
        voiceChannelControlMorphingHeaderHeight() +
        kVoiceControlBarVerticalPadding * 2;
    final double stageCenterY = (screenHeight - controlsFootprint) / 2;

    expect(
      _mediaRect(tester, VoiceParticipantTileSource.camera).center.dy,
      closeTo(stageCenterY, 48),
    );

    container.read(voiceCallOverlayProvider.notifier).hide();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      _mediaRect(tester, VoiceParticipantTileSource.camera).center.dy,
      closeTo(screenHeight / 2, 48),
    );

    await tester.pump(const Duration(seconds: 4));
    await releaseTestWidgetTree(tester);
  });

  for (final Size size in const <Size>[
    Size(320, 568),
    Size(390, 844),
    Size(844, 390),
    Size(669, 951),
    kTabletLandscapeTestViewportSize,
  ]) {
    for (final (int others, int streams) in const <(int, int)>[
      (1, 0),
      (4, 0),
      (8, 0),
      (19, 0),
      (4, 2),
      (19, 1),
    ]) {
      testWidgets('controls never turn the grid into focus: '
          '${size.width.round()}x${size.height.round()}, '
          '${others + 1} people, $streams streams', (
        WidgetTester tester,
      ) async {
        final ProviderContainer container = await _pumpTabletGridCall(
          tester,
          size: size,
          others: others,
          streams: streams,
        );
        Map<(String, VoiceParticipantTileSource), Size> tileSizes() =>
            <(String, VoiceParticipantTileSource), Size>{
              for (final Element element
                  in find.byType(VoiceParticipantMediaTile).evaluate())
                (
                  (element.widget as VoiceParticipantMediaTile).userId,
                  (element.widget as VoiceParticipantMediaTile).tileSource,
                ): element.size!,
            };
        void expectGrid() {
          for (final VoiceParticipantMediaTile tile
              in tester.widgetList<VoiceParticipantMediaTile>(
                find.byType(VoiceParticipantMediaTile),
              )) {
            expect(tile.isTileFocused, isFalse);
          }
        }

        final VoiceCallOverlay overlay = container.read(
          voiceCallOverlayProvider.notifier,
        )..reveal();
        await tester.pump(const Duration(milliseconds: 400));
        final Map<(String, VoiceParticipantTileSource), Size> shown =
            tileSizes();
        expect(shown, isNotEmpty);
        expectGrid();

        overlay.hide();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(tileSizes(), shown);
        expectGrid();

        overlay.reveal();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(tileSizes(), shown);
        expect(tester.takeException(), isNull);

        await tester.pump(const Duration(seconds: 4));
        await releaseTestWidgetTree(tester);
      });
    }
  }

  testWidgets('mouse grid uses equal 16:9 cards without touch controls', (
    WidgetTester tester,
  ) async {
    await _pumpDesktopCall(tester);

    final List<Rect> rects = _desktopTileRects(tester);
    expect(rects, hasLength(3));
    for (final Rect rect in rects) {
      expect(rect.width / rect.height, closeTo(16 / 9, 0.01));
      expect(rect.size, rects.first.size);
    }
    expect(find.byType(VoiceDesktopTileNameplate), findsNWidgets(3));
    expect(find.byIcon(Icons.fullscreen_rounded), findsNothing);
    expect(find.byType(VoiceDesktopMembersToggle), findsNothing);

    await _endCall(tester);
  });

  testWidgets('clicking a card focuses it and clicking again restores grid', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpDesktopCall(tester);

    await tester.tapAt(_desktopTileRects(tester).first.center);
    await tester.pump(const Duration(milliseconds: 400));

    expect(container.read(voiceCallLayoutProvider).pinnedTileId, isNotNull);
    expect(
      _desktopTiles(tester).map((VoiceDesktopTile t) => t.presentation),
      containsAll(<VoiceDesktopTilePresentation>[
        VoiceDesktopTilePresentation.focusMain,
        VoiceDesktopTilePresentation.focusSecondary,
      ]),
    );
    final Rect main = _desktopTileRects(
      tester,
      VoiceDesktopTilePresentation.focusMain,
    ).single;
    final List<Rect> members = _desktopTileRects(
      tester,
      VoiceDesktopTilePresentation.focusSecondary,
    );
    expect(members, hasLength(2));
    expect(main.width / main.height, closeTo(16 / 9, 0.01));
    expect(members.first.top, greaterThanOrEqualTo(main.bottom));

    await tester.tapAt(main.center);
    await tester.pump(const Duration(milliseconds: 400));

    expect(container.read(voiceCallLayoutProvider).pinnedTileId, isNull);
    expect(
      _desktopTileRects(tester, VoiceDesktopTilePresentation.grid),
      hasLength(3),
    );

    await _endCall(tester);
  });

  testWidgets('the members row can be hidden and resized', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpDesktopCall(tester);
    container
        .read(voiceCallLayoutProvider.notifier)
        .setMode(VoiceCallLayoutMode.focus);
    await tester.pump(const Duration(milliseconds: 400));

    final double before = tester
        .getSize(find.byType(VoiceDesktopMembersRow))
        .height;
    await tester.drag(
      find.byType(VoiceDesktopMembersDivider),
      const Offset(0, -80),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(
      tester.getSize(find.byType(VoiceDesktopMembersRow)).height,
      greaterThan(before),
    );

    container.read(voiceCallOverlayProvider.notifier).reveal();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byType(VoiceDesktopMembersToggle));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(VoiceDesktopMembersRow), findsNothing);

    await _endCall(tester);
  });

  testWidgets('clicking the members divider does not store a height', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpDesktopCall(tester);
    container
        .read(voiceCallLayoutProvider.notifier)
        .setMode(VoiceCallLayoutMode.focus);
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tapAt(
      tester.getCenter(find.byType(VoiceDesktopMembersDivider)),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(container.read(focusMembersRowProvider).height, isNull);

    await _endCall(tester);
  });

  testWidgets('tiny compact panels fit every card without overflowing', (
    WidgetTester tester,
  ) async {
    await _pumpDesktopCall(
      tester,
      size: const Size(700, 60),
      compact: true,
      withStage: false,
    );

    expect(find.byType(VoiceDesktopTile), findsNWidgets(3));
    expect(find.byType(VoiceDesktopTileNameplate), findsNothing);
    expect(tester.takeException(), isNull);

    await _endCall(tester);
  });

  testWidgets('touch keeps the touch cards on a desktop sized screen', (
    WidgetTester tester,
  ) async {
    await _pumpDesktopCall(tester, touch: true);

    expect(find.byType(VoiceDesktopTile), findsNothing);
    expect(find.byType(VoiceParticipantMediaTile), findsNWidgets(3));

    await _endCall(tester);
  });

  testWidgets('switching from mouse to touch swaps the cards live', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpDesktopCall(tester);
    expect(find.byType(VoiceDesktopTile), findsNWidgets(3));

    container
        .read(inputModalityProvider.notifier)
        .handlePointerEvent(const PointerDownEvent());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(VoiceDesktopTile), findsNothing);

    await _endCall(tester);
  });
}

Future<void> _endCall(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await releaseTestWidgetTree(tester);
}

Finder _desktopTileFinder([VoiceDesktopTilePresentation? presentation]) {
  return find.byWidgetPredicate(
    (Widget widget) =>
        widget is VoiceDesktopTile &&
        (presentation == null || widget.presentation == presentation),
  );
}

List<VoiceDesktopTile> _desktopTiles(WidgetTester tester) =>
    tester.widgetList<VoiceDesktopTile>(_desktopTileFinder()).toList();

List<Rect> _desktopTileRects(
  WidgetTester tester, [
  VoiceDesktopTilePresentation? presentation,
]) => <Rect>[
  for (final Element element in _desktopTileFinder(presentation).evaluate())
    tester.getRect(find.byElementPredicate((Element e) => e == element)),
];

Future<ProviderContainer> _pumpDesktopCall(
  WidgetTester tester, {
  bool touch = false,
  bool compact = false,
  bool withStage = true,
  Size size = kDesktopTestViewportSize,
}) async {
  final Widget grid = VoiceParticipantGrid(
    guildId: _guildId,
    channelId: _channelId,
    compact: compact,
  );
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final FluxerDatabase db = openTestDatabase();
  final String participantKey = voiceChannelParticipantsFamilyKey(
    _guildId,
    _channelId,
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      inputModalityOverride(touch: touch),
      voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
      currentUserIdProvider.overrideWithValue(_me),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      guildUserDisplayFromDbProvider.overrideWith(
        (Ref ref, (String, String?) args) =>
            const AsyncValue<GuildUserDisplay?>.data(null),
      ),
      voiceChannelGridStructureProvider(
        participantKey,
      ).overrideWith((Ref ref) => 'desktop'),
      voiceChannelParticipantsProvider(participantKey).overrideWith(
        (Ref ref) => const <VoiceChannelParticipantData>[
          VoiceChannelParticipantData(userId: _me, voice: _phoneVoice),
          VoiceChannelParticipantData(
            userId: 'friend-1',
            voice: VoiceState(
              userId: 'friend-1',
              guildId: _guildId,
              channelId: _channelId,
              connectionId: 'c1',
            ),
          ),
          VoiceChannelParticipantData(
            userId: 'friend-2',
            voice: VoiceState(
              userId: 'friend-2',
              guildId: _guildId,
              channelId: _channelId,
              connectionId: 'c2',
              selfMute: true,
            ),
          ),
        ],
      ),
    ],
  );
  addTearDown(container.dispose);
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: DesktopPointerUiScope(
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(
            body: withStage ? VoiceDesktopStage(child: grid) : grid,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  return container;
}

VoiceParticipantMediaTile _mediaTile(
  WidgetTester tester,
  VoiceParticipantTileSource source,
) {
  return tester.widget<VoiceParticipantMediaTile>(_mediaFinder(source));
}

Rect _mediaRect(WidgetTester tester, VoiceParticipantTileSource source) {
  return tester.getRect(_mediaFinder(source));
}

Finder _mediaFinder(VoiceParticipantTileSource source) {
  return find.byWidgetPredicate(
    (Widget widget) =>
        widget is VoiceParticipantMediaTile && widget.tileSource == source,
  );
}

Future<ProviderContainer> _pumpTabletGridCall(
  WidgetTester tester, {
  Size size = kTabletLandscapeTestViewportSize,
  int others = 0,
  int streams = 0,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final FluxerDatabase db = openTestDatabase();
  final String participantKey = voiceChannelParticipantsFamilyKey(
    _guildId,
    _channelId,
  );
  const VoiceState soloVoice = VoiceState(
    userId: _me,
    guildId: _guildId,
    channelId: _channelId,
    connectionId: 'tablet',
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      inputModalityProvider.overrideWith(_TouchPrimaryModality.new),
      voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
      currentUserIdProvider.overrideWithValue(_me),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      guildUserDisplayFromDbProvider.overrideWith(
        (Ref ref, (String, String?) args) =>
            const AsyncValue<GuildUserDisplay?>.data(null),
      ),
      voiceChannelGridStructureProvider(
        participantKey,
      ).overrideWith((Ref ref) => 'tablet'),
      voiceChannelParticipantsProvider(participantKey).overrideWith(
        (Ref ref) => <VoiceChannelParticipantData>[
          const VoiceChannelParticipantData(userId: _me, voice: soloVoice),
          for (int i = 0; i < others; i++)
            VoiceChannelParticipantData(
              userId: 'other-$i',
              voice: VoiceState(
                userId: 'other-$i',
                guildId: _guildId,
                channelId: _channelId,
                connectionId: 'other-$i',
                selfStream: i < streams,
              ),
            ),
        ],
      ),
    ],
  );
  addTearDown(container.dispose);
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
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
          body: VoiceCallMobilePageLayout(
            channelId: _channelId,
            child: VoiceParticipantGrid(
              guildId: _guildId,
              channelId: _channelId,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  return container;
}

Future<void> _pumpEngineCall(
  WidgetTester tester,
  EngineTransport transport, {
  String sharerId = '10',
}) async {
  tester.view.physicalSize = _phone;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  const VoiceState self = VoiceState(
    userId: '3',
    guildId: _guildId,
    channelId: _channelId,
    connectionId: 'self',
  );
  final VoiceState sharer = VoiceState(
    userId: sharerId,
    guildId: _guildId,
    channelId: _channelId,
    connectionId: 'sharer',
    selfStream: true,
  );
  final String participantKey = voiceChannelParticipantsFamilyKey(
    _guildId,
    _channelId,
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      voiceSessionProvider.overrideWith(() => _EngineVoiceSession(transport)),
      currentUserIdProvider.overrideWithValue('3'),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      guildUserDisplayFromDbProvider.overrideWith(
        (Ref ref, (String, String?) args) =>
            const AsyncValue<GuildUserDisplay?>.data(null),
      ),
      voiceChannelGridStructureProvider(
        participantKey,
      ).overrideWith((Ref ref) => 'self;sharer'),
      voiceChannelParticipantsProvider(participantKey).overrideWith(
        (Ref ref) => <VoiceChannelParticipantData>[
          const VoiceChannelParticipantData(userId: '3', voice: self),
          VoiceChannelParticipantData(userId: sharerId, voice: sharer),
        ],
      ),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
      .updateBulk(<VoiceState>[self, sharer]);
  container.read(viewerStreamCoordinatorProvider);
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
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
          body: VoiceParticipantGrid(guildId: _guildId, channelId: _channelId),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<ProviderContainer> _pumpCall(WidgetTester tester) async {
  tester.view.physicalSize = _phone;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final FluxerDatabase db = openTestDatabase();
  final String participantKey = voiceChannelParticipantsFamilyKey(
    _guildId,
    _channelId,
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
      currentUserIdProvider.overrideWithValue(_me),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      guildUserDisplayFromDbProvider.overrideWith(
        (Ref ref, (String, String?) args) =>
            const AsyncValue<GuildUserDisplay?>.data(null),
      ),
      voiceChannelGridStructureProvider(
        participantKey,
      ).overrideWith((Ref ref) => 'phone;desktop'),
      voiceChannelParticipantsProvider(participantKey).overrideWith(
        (Ref ref) => const <VoiceChannelParticipantData>[
          VoiceChannelParticipantData(userId: _me, voice: _phoneVoice),
          VoiceChannelParticipantData(userId: _me, voice: _desktopVoice),
        ],
      ),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(voiceScreenShareWatchTileProvider.notifier)
      .watch(_streamTileId);
  container
      .read(voiceCallLayoutProvider.notifier)
      .setMode(VoiceCallLayoutMode.focus);
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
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
          body: VoiceCallMobilePageLayout(
            channelId: _channelId,
            child: VoiceParticipantGrid(
              guildId: _guildId,
              channelId: _channelId,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  return container;
}

Future<void> _pumpConnectingStage(WidgetTester tester) async {
  tester.view.physicalSize = _phone;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final String participantKey = voiceChannelParticipantsFamilyKey(
    _guildId,
    _channelId,
  );
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      voiceSessionProvider.overrideWith(_ConnectingVoiceSession.new),
      currentUserIdProvider.overrideWithValue(_me),
      localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
      voiceChannelGridStructureProvider(
        participantKey,
      ).overrideWith((Ref ref) => ''),
      voiceChannelParticipantsProvider(
        participantKey,
      ).overrideWith((Ref ref) => const <VoiceChannelParticipantData>[]),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(stageChannelIndexProvider(readAccountUserId(container)))
      .replaceGuild(_guildId, <ChannelResponse>[
        ChannelResponse.fromJson(<String, Object?>{
          'id': _channelId,
          'guild_id': _guildId,
          'name': 'stage',
          'type': ChannelType.guildStageVoice.json,
        }),
      ]);
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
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
          body: VoiceParticipantGrid(guildId: _guildId, channelId: _channelId),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

class _ConnectingVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnecting: true,
    guildId: _guildId,
    channelId: _channelId,
  );
}

class _TouchPrimaryModality extends InputModalityNotifier {
  @override
  bool build() => true;
}

class _ConnectedVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: _guildId,
    channelId: _channelId,
    activeConnectionId: 'phone',
  );

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) {}
}

class _EngineVoiceSession extends VoiceSession {
  _EngineVoiceSession(this._transport);

  final EngineTransport _transport;

  @override
  VoiceSessionState build() => VoiceSessionState(
    isConnected: true,
    guildId: _guildId,
    channelId: _channelId,
    activeConnectionId: 'self',
    transport: _transport,
  );

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) =>
      _transport.watchStreams(viewerStreamKeys.map(viewerStreamConnectionId));
}
