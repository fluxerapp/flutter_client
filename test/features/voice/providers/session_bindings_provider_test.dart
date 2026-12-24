import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/providers/call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_bindings_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';

class _Live extends Notifier<bool> {
  @override
  bool build() => false;

  void start() => state = true;
}

final NotifierProvider<_Live, bool> _liveProvider =
    NotifierProvider<_Live, bool>(_Live.new);

class _Threshold extends Notifier<int> {
  @override
  int build() => 10;

  void raise() => state = 20;
}

final NotifierProvider<_Threshold, int> _thresholdProvider =
    NotifierProvider<_Threshold, int>(_Threshold.new);

class _Gate extends VoiceActivityGateController {
  final List<int> builds = <int>[];

  @override
  VoiceActivityGateConfig build() {
    final int threshold = ref.watch(_thresholdProvider);
    builds.add(threshold);
    return (active: false, threshold: threshold, inputDeviceId: '');
  }
}

class _Music extends StageWaitingMusicState {
  bool? wanted;

  @override
  StageWaitingMusic build() => const StageWaitingMusic();

  @override
  void sync({required bool wanted, required int outputVolumePercent}) {
    this.wanted = wanted;
  }
}

class _NoCall extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _Host extends ConsumerStatefulWidget {
  const _Host();

  @override
  ConsumerState<_Host> createState() => _HostState();
}

class _HostState extends ConsumerState<_Host> {
  @override
  void initState() {
    super.initState();
    ref.read(sessionBindingsProvider);
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

void main() {
  late _Music music;
  late _Gate gate;
  late ProviderContainer container;

  setUp(() {
    music = _Music();
    gate = _Gate();
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(_NoCall.new),
        voiceActivityGateControllerProvider.overrideWith(() => gate),
        stageWaitingMusicStateProvider.overrideWith(() => music),
        stageSessionChannelProvider.overrideWithValue(null),
        stageSessionRequestsProvider.overrideWithValue(null),
        stageSessionRoleProvider.overrideWithValue(null),
        voiceCallStageStatusProvider.overrideWithValue(null),
        stageMusicSignalProvider.overrideWith(
          (Ref ref) => (
            connection: 'stage',
            speaking: false,
            role: StageRole.audience,
            blocked: ref.watch(_liveProvider) ? StageMusicBlock.live : null,
            outputVolume: 100,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
  });

  Widget app({required bool covered, bool mounted = true}) =>
      UncontrolledProviderScope(
        container: container,
        child: TickerMode(
          enabled: !covered,
          child: mounted ? const _Host() : const SizedBox.shrink(),
        ),
      );

  Future<void> goLive(WidgetTester tester) async {
    container.read(_liveProvider.notifier).start();
    container.read(_thresholdProvider.notifier).raise();
    await tester.pump();
    await tester.pump();
  }

  testWidgets('a covered shell still stops the waiting music', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(covered: false));
    await tester.pump();
    expect(music.wanted, isTrue);
    await tester.pumpWidget(app(covered: true));

    await goLive(tester);

    expect(music.wanted, isFalse);
    expect(gate.builds, <int>[10, 20]);
  });

  testWidgets('an unmounted shell still stops the waiting music', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(covered: false));
    await tester.pump();
    expect(music.wanted, isTrue);
    await tester.pumpWidget(app(covered: false, mounted: false));

    await goLive(tester);

    expect(music.wanted, isFalse);
    expect(gate.builds, <int>[10, 20]);
  });
}
