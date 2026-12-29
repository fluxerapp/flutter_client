import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/soundboard/services/actions.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod/src/framework.dart' show Override;

import 'input_modality_override.dart';
import 'pump_fluxer_app.dart';

SoundPickerEntry soundEntry(
  String name, {
  bool playable = true,
  bool coolingDown = false,
}) => SoundPickerEntry(
  sound: SoundboardSound(id: name, name: name),
  playable: playable,
  coolingDown: coolingDown,
);

class FakeSoundPlayback implements SoundPlayback {
  final Completer<void> _ended = Completer<void>();

  bool get stopped => _ended.isCompleted;

  @override
  Future<void> get ended => _ended.future;

  @override
  void setGain(double gain) {}

  @override
  void stop() {
    if (!_ended.isCompleted) {
      _ended.complete();
    }
  }
}

class _FakePlayer implements SoundboardPlayback {
  const _FakePlayer(this._harness);

  final SoundboardHarness _harness;

  @override
  Future<SoundPlayback?> preview(String soundId, double volume) async {
    _harness.previewed.add(soundId);
    return _harness.start();
  }

  @override
  SoundPlayback previewClip(SoundClip clip, double volume) {
    _harness.played.add((clip, volume));
    return _harness.start();
  }

  @override
  Future<void> handleEffect(VoiceChannelEffectSendEvent event) async {}

  @override
  void dispose() {}
}

class SoundboardHarness implements SoundboardActions {
  final List<String> sent = <String>[];
  final List<String> previewed = <String>[];
  final List<(SoundClip, double)> played = <(SoundClip, double)>[];
  final List<FakeSoundPlayback> playbacks = <FakeSoundPlayback>[];
  Object? sendError;

  @override
  Future<void> send(SoundboardSound sound) async {
    sent.add(sound.name);
    if (sendError case final Object error) {
      throw Exception(error);
    }
  }

  FakeSoundPlayback start() {
    playbacks.add(FakeSoundPlayback());
    return playbacks.last;
  }

  @override
  Future<void> announceArrival() async {}

  List<Override> get overrides => <Override>[
    soundboardActionsProvider.overrideWithValue(this),
    soundboardPlaybackProvider.overrideWithValue(_FakePlayer(this)),
    soundPickerGuildsProvider.overrideWithValue(
      const SoundGuildIds(<String>[]),
    ),
    soundboardGuildsProvider.overrideWithValue(const <Guild>[
      Guild(id: 'g1', name: 'Fluxer HQ'),
      Guild(id: 'g2', name: 'Book club'),
    ]),
  ];

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    required bool touch,
    bool settle = true,
    SoundPickerModel model = const SoundPickerModel(
      sections: <SoundPickerSection>[],
    ),
    SoundCooldown? cooldown,
    String? Function(Ref ref)? call,
    List<Override> overrides = const <Override>[],
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = touch ? const Size(390, 800) : const Size(900, 700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          ...this.overrides,
          soundPickerLoadingProvider.overrideWithValue(false),
          soundboardCallProvider.overrideWith(call ?? (Ref ref) => 'c1'),
          inputModalityOverride(touch: touch),
          soundPickerModelProvider.overrideWithValue(model),
          activeSoundCooldownProvider.overrideWithValue(cooldown),
          ...overrides,
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQueryData.fromView(
              View.of(context),
            ).copyWith(disableAnimations: true),
            child: Material(child: Center(child: child)),
          ),
        ),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
  }
}

ProviderContainer containerOf(WidgetTester tester, Finder finder) =>
    ProviderScope.containerOf(tester.element(finder));
