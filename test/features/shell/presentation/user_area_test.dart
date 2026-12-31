import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/connection_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/connection_status.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/connection_panel_harness.dart';
import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

List<Override> _userAreaOverrides({
  required VoiceSession Function() voiceSession,
  required LocalVoiceState Function() localVoice,
}) {
  return <Override>[
    userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
    userPresenceProvider(
      '1',
    ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
    voiceSessionProvider.overrideWith(voiceSession),
    localVoiceStateProvider.overrideWith(localVoice),
    dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
    voiceConnectionStatsProvider.overrideWithValue(
      const VoiceConnectionStats(),
    ),
    voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
    voiceStateForConnectionProvider(
      'conn-1',
    ).overrideWithValue(const VoiceState(userId: '1')),
    accountManagerProvider.overrideWith(_FakeAccountManager.new),
  ];
}

void main() {
  testWidgets('UserArea mic button toggles voice session when in voice', (
    WidgetTester tester,
  ) async {
    final _SpyVoiceSession session = _SpyVoiceSession();
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: () => session,
          localVoice: _FakeLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is PhosphorIcon &&
            widget.icon == PhosphorIconsFill.microphone,
      ),
    );
    await tester.pump();

    expect(session.muteToggleCount, 1);
  });

  testWidgets(
    'UserArea mic button toggles local voice state when not in voice',
    (WidgetTester tester) async {
      final _SpyLocalVoiceState localVoice = _SpyLocalVoiceState();
      final colorTheme = buildDarkColorTheme();
      await tester.pumpWidget(
        ProviderScope(
          overrides: _userAreaOverrides(
            voiceSession: _IdleVoiceSession.new,
            localVoice: () => localVoice,
          ),
          child: MaterialApp(
            locale: kTestLocale,
            localizationsDelegates: fluxerLocalizationsDelegates,
            supportedLocales: FluxerLocalizations.supportedLocales,
            theme: buildFluxerTheme(
              colorTheme: colorTheme,
              textTheme: FluxerTextTheme.fromColors(colorTheme),
              layoutTheme: FluxerLayoutTheme.scaled(),
            ),
            home: const Scaffold(body: UserArea()),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(
        find.byWidgetPredicate(
          (Widget widget) =>
              widget is PhosphorIcon &&
              widget.icon == PhosphorIconsFill.microphone,
        ),
      );
      await tester.pump();

      expect(localVoice.toggleMuteCount, 1);
    },
  );

  testWidgets('UserArea shows danger styling when locally muted', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _MutedLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    final IconTheme iconTheme = tester.widget<IconTheme>(
      find.descendant(
        of: find.byWidgetPredicate(
          (Widget widget) =>
              (widget is Tooltip && widget.message == 'Unmute microphone') ||
              (widget is FluxerTooltip &&
                  widget.message == 'Unmute microphone'),
        ),
        matching: find.byType(IconTheme),
      ),
    );
    expect(iconTheme.data.color, colorTheme.controlButtonDangerText);
  });

  testWidgets('UserArea holds an ended stage slot until the next input', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          ..._userAreaOverrides(
            voiceSession: _StageVoiceSession.new,
            localVoice: _FakeLocalVoiceState.new,
          ),
          inputModalityOverride(touch: false),
          stageSessionChannelProvider.overrideWith(
            (Ref ref) => ref.watch(voiceSessionProvider).channelId == null
                ? null
                : (guildId: 'g1', channelId: 'c1'),
          ),
          stageHasEndedProvider('c1').overrideWithValue(true),
          stageHidesConnectionProvider('c1').overrideWithValue(false),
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
            body: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(width: 342, child: UserArea()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    final double panelHeight = tester
        .getSize(find.byType(VoiceConnectionStatus))
        .height;
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(UserArea)),
    );
    (container.read(voiceSessionProvider.notifier) as _StageVoiceSession)
        .drop();
    await tester.pump();
    expect(find.byType(VoiceConnectionStatus), findsNothing);
    final Finder ended = find.text('This stage has ended');
    expect(ended, findsOneWidget);
    expect(
      tester
          .getSize(
            find.ancestor(of: ended, matching: find.byType(Container)).first,
          )
          .height,
      panelHeight,
    );
    await tester.tapAt(const Offset(640, 10));
    await tester.pump();
    await tester.pump();
    expect(ended, findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('UserArea lets the engine panel slide away after the call', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1280, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        disableAnimations: false,
        overrides: <Override>[
          ...connectionPanelOverrides(session: _EngineVoiceSession()),
          showsEnginePanelProvider.overrideWithValue(true),
          userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
          userPresenceProvider(
            '1',
          ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
          localVoiceStateProvider.overrideWith(_FakeLocalVoiceState.new),
          accountManagerProvider.overrideWith(_FakeAccountManager.new),
        ],
        child: const MediaQuery(
          data: MediaQueryData(size: Size(1280, 800)),
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(width: 342, child: UserArea()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final Finder panel = find.byType(VoiceConnectionPanel);
    expect(find.byType(VoiceConnectionStatus), findsNothing);
    final double open = tester.getSize(find.byType(UserArea)).height;
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(panel),
    );
    (container.read(connectionDisplayProvider.notifier) as PanelDisplay).shown =
        null;
    (container.read(voiceSessionProvider.notifier) as _EngineVoiceSession)
        .drop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(testL10n.voicePanelConnected), findsOneWidget);
    expect(tester.getSize(find.byType(UserArea)).height, lessThan(open));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
    expect(panel, findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('UserArea uses panel control background and divider', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _FakeLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is ColoredBox && widget.color == colorTheme.panelControlBg,
      ),
      findsOneWidget,
    );

    expect(find.byType(UserAreaDivider), findsOneWidget);

    final Container divider = tester.widget<Container>(
      find.descendant(
        of: find.byType(UserAreaDivider),
        matching: find.byType(Container),
      ),
    );
    expect(divider.color, colorTheme.userAreaDividerColor);
  });

  testWidgets('UserArea reserves bottom safe area on wide layout', (
    WidgetTester tester,
  ) async {
    const double homeIndicatorInset = 34;
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _FakeLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const MediaQuery(
            data: MediaQueryData(
              size: Size(Breakpoints.shellMinWidth, 900),
              padding: EdgeInsets.only(bottom: homeIndicatorInset),
              viewPadding: EdgeInsets.only(bottom: homeIndicatorInset),
            ),
            child: Scaffold(body: UserArea()),
          ),
        ),
      ),
    );
    await tester.pump();

    final SafeArea safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
    expect(safeArea.bottom, isTrue);
  });

  testWidgets('UserArea menu offers switch accounts on a landscape tablet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _FakeLocalVoiceState.new,
        ),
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
            body: Align(alignment: Alignment.bottomLeft, child: UserArea()),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('Tester'));
    await tester.pumpAndSettle();

    final Finder switchAccounts = find.text('Switch accounts');
    await tester.scrollUntilVisible(
      switchAccounts,
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(switchAccounts.hitTestable(), findsOneWidget);
  });

  testWidgets('UserArea shows the display name without the tag', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _FakeLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Tester'), findsOneWidget);
    expect(find.textContaining('#0001'), findsNothing);
    expect(find.textContaining('tester'), findsNothing);
  });

  testWidgets('UserArea skips bottom safe area on mobile layout', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: _userAreaOverrides(
          voiceSession: _IdleVoiceSession.new,
          localVoice: _FakeLocalVoiceState.new,
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const MediaQuery(
            data: MediaQueryData(
              size: Size(390, 844),
              padding: EdgeInsets.only(bottom: 34),
              viewPadding: EdgeInsets.only(bottom: 34),
            ),
            child: Scaffold(body: UserArea()),
          ),
        ),
      ),
    );
    await tester.pump();

    final SafeArea safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
    expect(safeArea.bottom, isFalse);
  });
}

class _FakeUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: '1',
    username: 'tester',
    displayName: 'Tester',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _FakeLocalVoiceState extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();
}

class _MutedLocalVoiceState extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData(selfMute: true);
}

class _SpyLocalVoiceState extends LocalVoiceState {
  @visibleForTesting
  int toggleMuteCount = 0;

  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();

  @override
  Future<void> toggleSelfMute() async {
    toggleMuteCount++;
    state = state.copyWith(selfMute: true);
  }
}

class _SpyVoiceSession extends VoiceSession {
  @visibleForTesting
  int muteToggleCount = 0;

  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    activeConnectionId: 'conn-1',
  );

  @override
  Future<void> toggleSelfMute() async {
    muteToggleCount++;
  }
}

class _StageVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'c1',
    activeConnectionId: 'conn-1',
  );

  void drop() => state = const VoiceSessionState();
}

class _EngineVoiceSession extends PanelSession {
  void drop() => state = const VoiceSessionState();
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _EmptyDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: <Friend>[],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class _FakeAccountManager extends AccountManager {
  @override
  Future<void> loadAccounts() async {}
}
