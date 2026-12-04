import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_call_accessibility_layer.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../../helpers/test_l10n.dart';

const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  channelId: 'voice-1',
  guildId: 'g1',
  activeConnectionId: 'conn-me',
);

class _ControlledVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  VoiceSessionState get current => state;

  set current(VoiceSessionState next) => state = next;
}

class _Roster extends Notifier<VoiceCallParticipantRoster> {
  @override
  VoiceCallParticipantRoster build() => const VoiceCallParticipantRoster();

  void emit(
    Map<String, String> names, {
    String key = 'g1|voice-1',
    Set<String> quiet = const <String>{},
    Set<String> video = const <String>{},
    Set<String> stream = const <String>{},
  }) {
    state = VoiceCallParticipantRoster(
      key: key,
      namesByUserId: names,
      quietUserIds: quiet,
      videoUserIds: video,
      streamUserIds: stream,
    );
  }
}

final NotifierProvider<_Roster, VoiceCallParticipantRoster> _rosterProvider =
    NotifierProvider<_Roster, VoiceCallParticipantRoster>(_Roster.new);

class _OwnServerFlags extends Notifier<VoiceCallServerFlags?> {
  @override
  VoiceCallServerFlags? build() => null;

  VoiceCallServerFlags? get current => state;

  set current(VoiceCallServerFlags? next) => state = next;
}

final NotifierProvider<_OwnServerFlags, VoiceCallServerFlags?>
_ownFlagsProvider = NotifierProvider<_OwnServerFlags, VoiceCallServerFlags?>(
  _OwnServerFlags.new,
);

class _StageStatus extends Notifier<VoiceCallStageStatus?> {
  @override
  VoiceCallStageStatus? build() => null;

  VoiceCallStageStatus? get current => state;

  set current(VoiceCallStageStatus? next) => state = next;
}

final NotifierProvider<_StageStatus, VoiceCallStageStatus?>
_stageStatusProvider = NotifierProvider<_StageStatus, VoiceCallStageStatus?>(
  _StageStatus.new,
);

class _Poor extends Notifier<bool> {
  @override
  bool build() => false;

  bool get current => state;

  set current(bool next) => state = next;
}

final NotifierProvider<_Poor, bool> _poorProvider =
    NotifierProvider<_Poor, bool>(_Poor.new);

class _Stats extends VoiceConnectionStatsNotifier {
  @override
  VoiceConnectionStats build() => const VoiceConnectionStats();

  void setLatency(int value) =>
      state = VoiceConnectionStats(currentLatencyMs: value);
}

class _SelfVoice extends Notifier<VoiceState?> {
  @override
  VoiceState? build() => null;

  VoiceState? get current => state;

  set current(VoiceState? next) => state = next;
}

final NotifierProvider<_SelfVoice, VoiceState?> _selfVoiceProvider =
    NotifierProvider<_SelfVoice, VoiceState?>(_SelfVoice.new);

class _FakeAudience extends StageAudience {
  @override
  StageAudienceList? build(String accountUserId) => null;

  @override
  void setJoinedStage(String? guildId, String? channelId) {}

  @override
  void reset() {}

  @override
  void resubscribe(String channelId) {}
}

class _ScreenReader extends ScreenReaderActive {
  _ScreenReader({required this.initial});

  final bool initial;

  @override
  bool build() => initial;
}

class _Appearance extends AppearancePreferences {
  _Appearance({required this.announceJoins});

  final bool announceJoins;

  @override
  AppearancePreferencesState build() =>
      AppearancePreferencesState(announceCallJoinsAndLeaves: announceJoins);
}

class _Harness {
  _Harness(this.container);

  final ProviderContainer container;

  _ControlledVoiceSession get session =>
      container.read(voiceSessionProvider.notifier) as _ControlledVoiceSession;

  _Roster get roster => container.read(_rosterProvider.notifier);

  _OwnServerFlags get own => container.read(_ownFlagsProvider.notifier);

  _StageStatus get stage => container.read(_stageStatusProvider.notifier);

  _Poor get poor => container.read(_poorProvider.notifier);

  _Stats get stats =>
      container.read(voiceConnectionStatsProvider.notifier) as _Stats;
}

_Harness _harness({
  bool screenReader = true,
  bool announceJoins = true,
  bool realPoorConnection = false,
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      voiceSessionProvider.overrideWith(_ControlledVoiceSession.new),
      voiceCallParticipantRosterProvider.overrideWith(
        (Ref ref) => ref.watch(_rosterProvider),
      ),
      voiceCallOwnServerFlagsProvider.overrideWith(
        (Ref ref) => ref.watch(_ownFlagsProvider),
      ),
      voiceCallStageStatusProvider.overrideWith(
        (Ref ref) => ref.watch(_stageStatusProvider),
      ),
      if (realPoorConnection)
        voiceConnectionStatsProvider.overrideWith(_Stats.new)
      else
        voiceCallPoorConnectionProvider.overrideWith(
          (Ref ref) => ref.watch(_poorProvider),
        ),
      screenReaderActiveProvider.overrideWith(
        () => _ScreenReader(initial: screenReader),
      ),
      appearancePreferencesProvider.overrideWith(
        () => _Appearance(announceJoins: announceJoins),
      ),
      appLocalizationsProvider.overrideWithValue(testL10n),
    ],
  );
  _containers.add(container);
  container.listen(voiceCallAnnouncerProvider, (_, _) {});
  return _Harness(container);
}

const Duration _kTick = Duration(milliseconds: 50);

final List<ProviderContainer> _containers = <ProviderContainer>[];

void _testAnnouncer(
  String description,
  Future<void> Function(WidgetTester tester) body,
) {
  testWidgets(description, (WidgetTester tester) async {
    await body(tester);
    for (final ProviderContainer container in _containers) {
      container.dispose();
    }
    _containers.clear();
    await tester.pump(kVoiceCallLiveRegionClearDelay);
  });
}

Future<void> _joinCall(WidgetTester tester, _Harness h) async {
  h.roster.emit(const <String, String>{'u1': 'Sam'});
  h.session.current = _connected;
  await tester.pump(kVoiceCallAnnouncementSettleDelay);
  tester.takeAnnouncements();
}

List<String> _messages(WidgetTester tester) => tester
    .takeAnnouncements()
    .map((CapturedAccessibilityAnnouncement a) => a.message)
    .toList();

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      supportsAnnounce: true,
    );
  });

  tearDown(() {
    TestWidgetsFlutterBinding.instance.platformDispatcher
        .clearAccessibilityFeaturesTestValue();
  });

  _testAnnouncer('announces connecting and a single join by name', (
    tester,
  ) async {
    final _Harness h = _harness();
    h.roster.emit(const <String, String>{'u1': 'Sam'});
    h.session.current = _connected;
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceAnnounceConnected]);
    await tester.pump(kVoiceCallAnnouncementSettleDelay);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[
      testL10n.voiceAnnounceUserJoined('Alex'),
    ]);
  });

  _testAnnouncer('batches several joins into a count', (tester) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    await tester.pump(const Duration(milliseconds: 200));
    h.roster.emit(const <String, String>{
      'u1': 'Sam',
      'u2': 'Alex',
      'u3': 'Kai',
    });
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[testL10n.voiceAnnounceUsersJoined(2)]);
  });

  _testAnnouncer('a join and leave inside one batch cancel out', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    await tester.pump(const Duration(milliseconds: 200));
    h.roster.emit(const <String, String>{'u1': 'Sam'});
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), isEmpty);
  });

  _testAnnouncer('announces a leave using the last known name', (tester) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.roster.emit(const <String, String>{});
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[testL10n.voiceAnnounceUserLeft('Sam')]);
  });

  _testAnnouncer('stays quiet while the roster settles after a reconnect', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.session.current = const VoiceSessionState(
      isConnected: true,
      isReconnecting: true,
      channelId: 'voice-1',
      guildId: 'g1',
      activeConnectionId: 'conn-me',
    );
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceAnnounceReconnecting]);
    h.session.current = _connected;
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceAnnounceReconnected]);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), isEmpty);
  });

  _testAnnouncer('the setting turns off join and leave but not connection', (
    tester,
  ) async {
    final _Harness h = _harness(announceJoins: false);
    h.roster.emit(const <String, String>{'u1': 'Sam'});
    h.session.current = _connected;
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceAnnounceConnected]);
    await tester.pump(kVoiceCallAnnouncementSettleDelay);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), isEmpty);
  });

  _testAnnouncer('says nothing without a screen reader', (tester) async {
    final _Harness h = _harness(screenReader: false);
    await _joinCall(tester, h);
    h.roster.emit(const <String, String>{'u1': 'Sam', 'u2': 'Alex'});
    h.session.current = const VoiceSessionState();
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), isEmpty);
  });

  _testAnnouncer('announces moderator mute and deafen changes', (tester) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.own.current = (mute: false, deaf: false);
    await tester.pump(const Duration(milliseconds: 50));
    h.own.current = (mute: true, deaf: true);
    await tester.pump(const Duration(milliseconds: 50));
    expect(_messages(tester), <String>[
      testL10n.voiceAnnounceServerMuted,
      testL10n.voiceAnnounceServerDeafened,
    ]);
  });

  _testAnnouncer('announces disconnecting', (tester) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.session.current = const VoiceSessionState();
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceAnnounceDisconnected]);
  });

  _testAnnouncer('falls back to a live region where announcements are not '
      'supported', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    final _Harness h = _harness();
    h.session.current = _connected;
    await tester.pump();
    expect(tester.takeAnnouncements(), isEmpty);
    expect(
      h.container.read(voiceCallAnnouncerProvider),
      testL10n.voiceAnnounceConnected,
    );
    await tester.pump(kVoiceCallLiveRegionClearDelay);
    expect(h.container.read(voiceCallAnnouncerProvider), isNull);
  });

  _testAnnouncer('announces camera and screen share changes by others', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.roster.emit(
      const <String, String>{'u1': 'Sam'},
      video: const <String>{'u1'},
    );
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[
      testL10n.voiceA11yAnnounceCameraOn('Sam'),
    ]);
    h.roster.emit(
      const <String, String>{'u1': 'Sam'},
      stream: const <String>{'u1'},
    );
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[
      <String>[
        testL10n.voiceA11yAnnounceCameraOff('Sam'),
        testL10n.voiceA11yAnnounceScreenShareStarted('Sam'),
      ].join('. '),
    ]);
  });

  _testAnnouncer('stage listeners joining and leaving stay quiet', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.roster.emit(
      const <String, String>{'u1': 'Sam', 'u2': 'Alex', 'u3': 'Kai'},
      quiet: const <String>{'u2', 'u3'},
    );
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), isEmpty);
    h.roster.emit(
      const <String, String>{'u1': 'Sam', 'u4': 'Ira'},
      quiet: const <String>{'u1'},
    );
    await tester.pump(kVoiceCallAnnouncementBatchWindow);
    expect(_messages(tester), <String>[
      testL10n.voiceAnnounceUserJoined('Ira'),
    ]);
  });

  _testAnnouncer('announces connecting', (tester) async {
    final _Harness h = _harness();
    h.session.current = const VoiceSessionState(
      isConnecting: true,
      channelId: 'voice-1',
      guildId: 'g1',
    );
    await tester.pump();
    expect(_messages(tester), <String>[testL10n.voiceA11yAnnounceConnecting]);
  });

  _testAnnouncer('announces a poor connection once and its recovery', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.poor.current = true;
    await tester.pump(_kTick);
    h.poor.current = false;
    await tester.pump(_kTick);
    h.poor.current = true;
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[
      testL10n.voiceA11yAnnouncePoorConnection,
      testL10n.voiceA11yAnnounceConnectionRecovered,
    ]);
  });

  _testAnnouncer('a reconnect does not announce a recovered connection', (
    tester,
  ) async {
    final _Harness h = _harness(realPoorConnection: true);
    await _joinCall(tester, h);
    h.stats.setLatency(500);
    await tester.pump(_kTick);
    h.session.current = _connected.copyWith(isReconnecting: true);
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[
      testL10n.voiceA11yAnnouncePoorConnection,
      testL10n.voiceAnnounceReconnecting,
    ]);
    h.session.current = _connected;
    await tester.pump(_kTick);
    h.stats.setLatency(40);
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[
      testL10n.voiceAnnounceReconnected,
      testL10n.voiceA11yAnnounceConnectionRecovered,
    ]);
  });

  _testAnnouncer('announces the stage going live, its topic and its end', (
    tester,
  ) async {
    final _Harness h = _harness();
    await _joinCall(tester, h);
    h.stage.current = (channelId: 'voice-1', live: false, topic: '');
    await tester.pump(_kTick);
    h.stage.current = (channelId: 'voice-1', live: true, topic: 'Q&A');
    await tester.pump(_kTick);
    h.stage.current = (channelId: 'voice-1', live: true, topic: 'Roadmap');
    await tester.pump(_kTick);
    h.stage.current = (channelId: 'voice-1', live: false, topic: '');
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[
      testL10n.stageA11yLive('Q&A'),
      testL10n.stageA11yTopicChanged('Roadmap'),
      testL10n.stageEnded,
    ]);
  });

  _testAnnouncer('the live region repeats an identical message', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    final _Harness h = _harness();
    final VoiceCallAnnouncer announcer = h.container.read(
      voiceCallAnnouncerProvider.notifier,
    );
    final List<String?> seen = <String?>[];
    h.container.listen<String?>(
      voiceCallAnnouncerProvider,
      (_, String? next) => seen.add(next),
    );
    announcer
      ..announce('Sam joined')
      ..announce('Sam joined');
    await tester.pump(kVoiceCallLiveRegionRepeatGap);
    expect(seen, <String?>['Sam joined', null, 'Sam joined']);
  });

  testWidgets('a stage role change is announced instead of a moderator mute', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(supportsAnnounce: true);
    const VoiceState listening = VoiceState(
      userId: 'me',
      channelId: 'voice-1',
      guildId: 'g1',
      connectionId: 'conn-me',
      suppress: true,
    );
    final ProviderContainer container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(_ControlledVoiceSession.new),
        voiceStateForConnectionProvider(
          'conn-me',
        ).overrideWith((Ref ref) => ref.watch(_selfVoiceProvider)),
        stageSessionChannelProvider.overrideWithValue((
          guildId: 'g1',
          channelId: 'voice-1',
        )),
        stageLiveProvider('voice-1').overrideWithValue(false),
        stageInstanceProvider('voice-1').overrideWithValue(null),
        stageSessionRequestsProvider.overrideWithValue(null),
        stageAudienceProvider.overrideWith2((String _) => _FakeAudience()),
        voiceCallParticipantRosterProvider.overrideWith(
          (Ref ref) => const VoiceCallParticipantRoster(),
        ),
        voiceCallPoorConnectionProvider.overrideWith((Ref ref) => false),
        screenReaderActiveProvider.overrideWith(
          () => _ScreenReader(initial: true),
        ),
        appearancePreferencesProvider.overrideWith(
          () => _Appearance(announceJoins: true),
        ),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    );
    addTearDown(container.dispose);
    container
      ..listen(voiceCallAnnouncerProvider, (_, _) {})
      ..listen(stageSessionEffectsProvider, (_, _) {})
      ..read(_selfVoiceProvider.notifier).current = listening;
    (container.read(voiceSessionProvider.notifier) as _ControlledVoiceSession)
            .current =
        _connected;
    await tester.pump(kVoiceCallAnnouncementSettleDelay);
    tester.takeAnnouncements();

    container.read(_selfVoiceProvider.notifier).current = const VoiceState(
      userId: 'me',
      channelId: 'voice-1',
      guildId: 'g1',
      connectionId: 'conn-me',
    );
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[testL10n.stageA11yNowSpeaker]);

    container.read(_selfVoiceProvider.notifier).current = listening;
    await tester.pump(_kTick);
    expect(_messages(tester), <String>[testL10n.stageA11yNowAudience]);
  });

  testWidgets('layer keeps one live region node and swaps its label', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          voiceSessionProvider.overrideWith(_ControlledVoiceSession.new),
          voiceCallParticipantRosterProvider.overrideWith(
            (Ref ref) => const VoiceCallParticipantRoster(),
          ),
          voiceCallOwnServerFlagsProvider.overrideWith((Ref ref) => null),
          voiceCallStageStatusProvider.overrideWith((Ref ref) => null),
          voiceCallPoorConnectionProvider.overrideWith((Ref ref) => false),
          screenReaderActiveProvider.overrideWith(
            () => _ScreenReader(initial: true),
          ),
          appLocalizationsProvider.overrideWithValue(testL10n),
        ],
        child: const MediaQuery(
          data: MediaQueryData(),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: VoiceCallAccessibilityLayer(child: SizedBox.expand()),
          ),
        ),
      ),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(VoiceCallAccessibilityLayer)),
    );
    container.read(voiceCallAnnouncerProvider.notifier).announce('Sam joined');
    await tester.pump();
    final SemanticsNode first = tester.getSemantics(
      find.bySemanticsLabel('Sam joined'),
    );
    expect(first.flagsCollection.isLiveRegion, isTrue);
    container.read(voiceCallAnnouncerProvider.notifier).announce('Sam left');
    await tester.pump();
    final SemanticsNode second = tester.getSemantics(
      find.bySemanticsLabel('Sam left'),
    );
    expect(second.id, first.id);
    expect(second.flagsCollection.isLiveRegion, isTrue);
    await tester.pump(kVoiceCallLiveRegionClearDelay);
    expect(find.bySemanticsLabel('Sam left'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    handle.dispose();
  });
}
