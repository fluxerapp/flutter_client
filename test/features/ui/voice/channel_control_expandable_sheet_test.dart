import 'dart:ui' show Tristate;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/volume_slider.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/call_page_layout.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_expandable_sheet.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override, Ref;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

const Size _kMobileViewport = Size(390, 844);

List<Override> _voiceTestOverrides({
  bool canScreenShare = false,
  bool textChatSupported = false,
}) {
  return <Override>[
    voiceSessionProvider.overrideWith(_TestVoiceSession.new),
    screenShareCapabilityProvider.overrideWith(
      (Ref ref) => Future<bool>.value(canScreenShare),
    ),
    voiceChannelTextChatSupportedProvider(
      'voice-1',
    ).overrideWith((Ref ref) => Future<bool>.value(textChatSupported)),
  ];
}

List<Override> _stageModeratorOverrides(StageRole role) {
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    stageSessionChannelProvider.overrideWithValue((
      guildId: 'guild-1',
      channelId: 'voice-1',
    )),
    stageSelfRoleProvider('guild-1', 'voice-1').overrideWithValue(role),
    stageShownInstanceProvider('voice-1').overrideWithValue(null),
    stageLiveProvider('voice-1').overrideWithValue(false),
    stagePermissionsProvider('voice-1').overrideWithValue(
      const StagePermissions(
        canModerate: true,
        canManageSpeakers: true,
        canRequestToSpeak: true,
        canMentionEveryone: false,
        canConnect: true,
        canStream: true,
      ),
    ),
  ];
}

void main() {
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  group('VoiceChannelControlExpandableSheet', () {
    testWidgets('shows morphing bar with integrated drag handle', (
      tester,
    ) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      expect(find.byKey(kVoiceControlMorphingBarKey), findsOneWidget);
      expect(find.byKey(kVoiceControlSheetDragHandleKey), findsOneWidget);
      expect(find.byType(VoiceChannelControlBarContent), findsOneWidget);
      expect(find.byType(PhosphorIcon), findsWidgets);
    });

    testWidgets('screen reader tap on the handle expands and collapses', (
      tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final Finder handleLabel = find.bySemanticsLabel('Voice call controls');
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      final double startHeight = tester.getSize(bar).height;
      SemanticsNode node = tester.getSemantics(handleLabel);
      expect(node.flagsCollection.isExpanded, Tristate.isFalse);
      tester.semantics.tap(find.semantics.byLabel('Voice call controls'));
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, greaterThan(startHeight));
      expect(find.byType(VoiceChannelControlPanelSettings), findsOneWidget);
      node = tester.getSemantics(handleLabel);
      expect(node.flagsCollection.isExpanded, Tristate.isTrue);
      tester.semantics.performAction(
        find.semantics.byLabel('Voice call controls'),
        SemanticsAction.dismiss,
      );
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, closeTo(startHeight, 1));
      handle.dispose();
    });

    testWidgets('mute button keeps a stable label and reports toggled', (
      tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final SemanticsNode mute = tester.getSemantics(
        find.bySemanticsLabel('Mute'),
      );
      expect(mute.flagsCollection.isToggled, Tristate.isFalse);
      expect(find.bySemanticsLabel('Unmute'), findsNothing);
      handle.dispose();
    });

    testWidgets('collapsed bar width fits control buttons', (tester) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final double barWidth = tester
          .getSize(find.byKey(kVoiceControlMorphingBarKey))
          .width;
      final double expectedCollapsedWidth =
          voiceChannelControlMorphingCollapsedWidth(buttonCount: 4);
      expect(barWidth, closeTo(expectedCollapsedWidth, 1));
    });

    for (final StageRole role in StageRole.values) {
      for (final double width in <double>[320, 360, 390]) {
        testWidgets(
          'stage moderator as ${role.name} can reach disconnect at $width wide',
          (tester) async {
            await _pumpExpandableSheet(
              tester,
              colorTheme: colorTheme,
              viewport: Size(width, 844),
              canScreenShare: true,
              extraOverrides: _stageModeratorOverrides(role),
            );
            final Finder disconnect = find.byWidgetPredicate(
              (Widget widget) =>
                  widget is Semantics &&
                  widget.properties.label == testL10n.voiceControlDisconnect,
            );
            void expectReachable() {
              final Rect bar = tester.getRect(
                find.byKey(kVoiceControlMorphingBarKey),
              );
              final Rect button = tester.getRect(disconnect);
              expect(button.left, greaterThanOrEqualTo(bar.left));
              expect(button.right, lessThanOrEqualTo(bar.right));
              expect(disconnect.hitTestable(), findsOneWidget);
            }

            expectReachable();
            await tester.drag(
              find.byKey(kVoiceControlSheetDragHandleKey),
              const Offset(0, -280),
              warnIfMissed: false,
            );
            await tester.pumpAndSettle();
            expect(
              find.byType(VoiceChannelControlPanelSettings),
              findsOneWidget,
            );
            expectReachable();
          },
        );
      }
    }

    testWidgets('drag up grows the bar height and width in place', (
      tester,
    ) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      final double startHeight = tester.getSize(bar).height;
      final double startWidth = tester.getSize(bar).width;
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHandleKey),
        const Offset(0, -280),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      final double endHeight = tester.getSize(bar).height;
      final double endWidth = tester.getSize(bar).width;
      expect(endHeight, greaterThan(startHeight));
      expect(endWidth, greaterThan(startWidth));
    });

    testWidgets('drag up from control buttons expands the bar', (tester) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      final double startHeight = tester.getSize(bar).height;
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHeaderKey),
        const Offset(0, -280),
      );
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, greaterThan(startHeight));
    });

    testWidgets('expanded panel shows grouped voice settings', (tester) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHeaderKey),
        const Offset(0, -280),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(kVoiceControlPanelSettingsKey), findsOneWidget);
      expect(find.byKey(kVoiceControlPanelViewModeKey), findsOneWidget);
      expect(find.byKey(kVoiceControlPanelOnlyShowVideosKey), findsOneWidget);
      expect(find.byKey(kVoiceControlPanelShowOwnCameraKey), findsOneWidget);
      expect(
        find.byType(FluxerRadioGroup<NoiseSuppressionBackend>),
        findsOneWidget,
      );
    });

    testWidgets('expanded panel shows show chat row when supported', (
      tester,
    ) async {
      await _pumpExpandableSheet(
        tester,
        colorTheme: colorTheme,
        textChatSupported: true,
      );
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHeaderKey),
        const Offset(0, -280),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(kVoiceControlPanelShowChatKey), findsOneWidget);
    });

    group('soundboard volume', () {
      final Finder row = find.byKey(kVoiceControlPanelSoundboardVolumeKey);
      final Finder slider = find.byType(SoundboardVolumeSlider);

      Future<void> pumpExpanded(
        WidgetTester tester, {
        required String? soundboardCall,
      }) async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        await _pumpExpandableSheet(
          tester,
          colorTheme: colorTheme,
          extraOverrides: <Override>[
            soundboardCallProvider.overrideWithValue(soundboardCall),
          ],
        );
        await tester.drag(
          find.byKey(kVoiceControlSheetDragHeaderKey),
          const Offset(0, -500),
        );
        await tester.pumpAndSettle();
      }

      int volume(WidgetTester tester) => ProviderScope.containerOf(
        tester.element(slider),
      ).read(soundboardListenerPrefsProvider).volume;

      testWidgets('is hidden when the call has no soundboard', (tester) async {
        await pumpExpanded(tester, soundboardCall: null);
        expect(find.byKey(kVoiceControlPanelSettingsKey), findsOneWidget);
        expect(row, findsNothing);
      });

      testWidgets('dragging changes and saves it without moving the sheet', (
        tester,
      ) async {
        await pumpExpanded(tester, soundboardCall: 'voice-1');
        expect(row, findsOneWidget);
        expect(find.text(testL10n.soundboardVolume), findsOneWidget);
        expect(volume(tester), kSoundboardVolumeDefault);
        final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
        final double expanded = tester.getSize(bar).height;
        final Rect track = tester.getRect(slider);
        await tester.dragFrom(
          track.centerRight - const Offset(8, 0),
          Offset(-track.width / 2, 0),
        );
        await tester.pumpAndSettle();
        expect(volume(tester), closeTo(50, 5));
        final SharedPreferences store = await SharedPreferences.getInstance();
        expect(store.getInt(kSoundboardVolumeKey), volume(tester));
        expect(tester.getSize(bar).height, closeTo(expanded, 1));
      });

      testWidgets('screen readers get one adjustable control', (tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        await pumpExpanded(tester, soundboardCall: 'voice-1');
        final Finder control = find.bySemanticsLabel(testL10n.soundboardVolume);
        expect(control, findsOneWidget);
        expect(
          tester.getSemantics(control).value,
          testL10n.settingsA11yPercent(kSoundboardVolumeDefault),
        );
        tester.semantics.performAction(
          find.semantics.byLabel(testL10n.soundboardVolume),
          SemanticsAction.decrease,
        );
        await tester.pumpAndSettle();
        expect(volume(tester), lessThan(kSoundboardVolumeDefault));
        handle.dispose();
      });
    });

    testWidgets('pull down on panel list collapses the bar', (tester) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHeaderKey),
        const Offset(0, -280),
      );
      await tester.pumpAndSettle();
      final double expandedHeight = tester.getSize(bar).height;
      expect(find.byKey(kVoiceControlPanelSettingsKey), findsOneWidget);
      await tester.dragFrom(
        tester.getTopLeft(find.byKey(kVoiceControlPanelSettingsKey)) +
            const Offset(40, 40),
        const Offset(0, 450),
      );
      await tester.pumpAndSettle();
      final double collapsedHeight = tester.getSize(bar).height;
      expect(collapsedHeight, lessThan(expandedHeight));
      expect(find.byKey(kVoiceControlPanelSettingsKey), findsNothing);
    });

    group('closing', () {
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      final Finder body = find.byKey(kVoiceControlPanelSettingsKey);
      final Finder header = find.byKey(kVoiceControlSheetDragHeaderKey);

      Future<void> pumpExpanded(WidgetTester tester) async {
        await _pumpExpandableSheet(tester, colorTheme: colorTheme);
        await tester.drag(header, const Offset(0, -500));
        await tester.pumpAndSettle();
        expect(body, findsOneWidget);
      }

      Offset inList(WidgetTester tester) =>
          tester.getTopLeft(body) + const Offset(40, 40);

      testWidgets('a short flick on the list closes', (tester) async {
        await pumpExpanded(tester);
        await tester.flingFrom(inList(tester), const Offset(0, 90), 900);
        await tester.pumpAndSettle();
        expect(body, findsNothing);
      });

      testWidgets('a slow pull part of the way closes', (tester) async {
        for (final bool fromList in <bool>[true, false]) {
          await pumpExpanded(tester);
          await tester.timedDragFrom(
            fromList ? inList(tester) : tester.getCenter(header),
            const Offset(0, 240),
            const Duration(seconds: 2),
          );
          await tester.pumpAndSettle();
          expect(body, findsNothing, reason: 'fromList: $fromList');
        }
      });

      testWidgets('a flick closes when the finger twitches up at the end', (
        tester,
      ) async {
        await pumpExpanded(tester);
        final TestGesture gesture = await tester.startGesture(
          tester.getCenter(header),
        );
        Duration time = Duration.zero;
        for (final double dy in <double>[20, 20, 20, 20, 20, -1]) {
          time += const Duration(milliseconds: 12);
          await gesture.moveBy(Offset(0, dy), timeStamp: time);
          await tester.pump(const Duration(milliseconds: 12));
        }
        await gesture.up(timeStamp: time);
        await tester.pumpAndSettle();
        expect(body, findsNothing);
      });

      testWidgets('the sheet follows the finger down and back up', (
        tester,
      ) async {
        await pumpExpanded(tester);
        final double expanded = tester.getSize(bar).height;
        final TestGesture gesture = await tester.startGesture(inList(tester));
        await gesture.moveBy(const Offset(0, 30));
        await gesture.moveBy(const Offset(0, 200));
        await tester.pump();
        final double lowered = tester.getSize(bar).height;
        expect(lowered, lessThan(expanded - 150));
        await gesture.moveBy(const Offset(0, -100));
        await tester.pump();
        expect(tester.getSize(bar).height, closeTo(lowered + 100, 1));
        await gesture.moveBy(const Offset(0, -130));
        await tester.pump(const Duration(seconds: 1));
        await gesture.up();
        await tester.pumpAndSettle();
        expect(tester.getSize(bar).height, closeTo(expanded, 1));
        expect(body, findsOneWidget);
      });

      testWidgets('a scrolled list scrolls back before the sheet moves', (
        tester,
      ) async {
        await pumpExpanded(tester);
        final double expanded = tester.getSize(bar).height;
        final Offset start = tester.getCenter(bar);
        await tester.timedDragFrom(
          start,
          const Offset(0, -200),
          const Duration(seconds: 1),
        );
        await tester.pumpAndSettle();
        await tester.timedDragFrom(
          start,
          const Offset(0, 100),
          const Duration(seconds: 1),
        );
        await tester.pumpAndSettle();
        expect(tester.getSize(bar).height, closeTo(expanded, 1));
      });

      testWidgets('a small nudge keeps it open', (tester) async {
        await pumpExpanded(tester);
        final double expanded = tester.getSize(bar).height;
        await tester.timedDragFrom(
          inList(tester),
          const Offset(0, 60),
          const Duration(seconds: 1),
        );
        await tester.pumpAndSettle();
        expect(tester.getSize(bar).height, closeTo(expanded, 1));
      });
    });

    testWidgets('an open sheet fits again after the screen turns and back', (
      tester,
    ) async {
      await _pumpExpandableSheet(tester, colorTheme: colorTheme);
      final Finder bar = find.byKey(kVoiceControlMorphingBarKey);
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHeaderKey),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();
      final double expanded = tester.getSize(bar).height;
      await tester.binding.setSurfaceSize(_kMobileViewport.flipped);
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, lessThan(_kMobileViewport.width));
      await tester.binding.setSurfaceSize(_kMobileViewport);
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, closeTo(expanded, 1));
    });
  });

  group('VoiceCallMobilePageLayout', () {
    testWidgets('expanded controls paint over the top banner', (tester) async {
      await tester.binding.setSurfaceSize(_kMobileViewport);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      int bannerTaps = 0;
      await tester.pumpWidget(
        ProviderScope(
          overrides: _voiceTestOverrides(),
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
              body: VoiceCallMobilePageLayout(
                channelId: 'voice-1',
                topBanner: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => bannerTaps++,
                  child: const SizedBox(key: Key('banner'), height: 400),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(
        find.byKey(kVoiceControlSheetDragHandleKey),
        const Offset(0, -600),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      final Rect overlap = tester
          .getRect(find.byKey(const Key('banner')))
          .intersect(tester.getRect(find.byKey(kVoiceControlMorphingBarKey)));
      expect(overlap.isEmpty, isFalse);
      await tester.tapAt(overlap.center);
      await tester.pumpAndSettle();
      expect(bannerTaps, 0);
    });

    testWidgets(
      'keeps the call stage full height when the overlay shows, expands, or hides',
      (tester) async {
        await tester.binding.setSurfaceSize(_kMobileViewport);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.pumpWidget(
          ProviderScope(
            overrides: _voiceTestOverrides(),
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
                  channelId: 'voice-1',
                  child: ColoredBox(
                    color: Colors.red,
                    child: SizedBox.expand(key: Key('grid')),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final double layoutHeight = tester
            .getSize(find.byType(VoiceCallMobilePageLayout))
            .height;
        final double gridHeightCollapsed = tester
            .getSize(find.byKey(const Key('grid')))
            .height;
        expect(gridHeightCollapsed, closeTo(layoutHeight, 1));
        await tester.drag(
          find.byKey(kVoiceControlSheetDragHandleKey),
          const Offset(0, -280),
          warnIfMissed: false,
        );
        await tester.pumpAndSettle();
        final double gridHeightExpanded = tester
            .getSize(find.byKey(const Key('grid')))
            .height;
        expect(gridHeightExpanded, closeTo(gridHeightCollapsed, 1));
        final ProviderContainer container = ProviderScope.containerOf(
          tester.element(find.byKey(const Key('grid'))),
        );
        container.read(voiceCallOverlayProvider.notifier).hide();
        await tester.pumpAndSettle();
        expect(
          tester.getSize(find.byKey(const Key('grid'))).height,
          closeTo(gridHeightCollapsed, 1),
        );
      },
    );
  });
}

Future<void> _pumpExpandableSheet(
  WidgetTester tester, {
  required FluxerColorTheme colorTheme,
  bool textChatSupported = false,
  bool canScreenShare = false,
  Size viewport = _kMobileViewport,
  List<Override> extraOverrides = const <Override>[],
}) async {
  await tester.binding.setSurfaceSize(viewport);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        ..._voiceTestOverrides(
          canScreenShare: canScreenShare,
          textChatSupported: textChatSupported,
        ),
        ...extraOverrides,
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
        home: Scaffold(
          body: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return Stack(
                children: <Widget>[
                  VoiceChannelControlExpandableSheet(
                    channelId: 'voice-1',
                    isConnected: true,
                    connectionId: 'conn-1',
                    parentHeight: constraints.maxHeight,
                    parentWidth: constraints.maxWidth,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _TestVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    guildId: 'g1',
    activeConnectionId: 'conn-1',
  );
}
