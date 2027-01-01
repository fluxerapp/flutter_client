import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/pip_actions_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice/fluxer_voice.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  Future<List<String>> labels(VoiceState? voice, {bool allowed = true}) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        appLocalizationsProvider.overrideWithValue(testL10n),
        activeSelfVoiceStateProvider.overrideWithValue(voice),
        localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
        pipMicrophoneAllowedProvider.overrideWith(
          (Ref ref) => Future<bool>.value(allowed),
        ),
      ],
    );
    addTearDown(container.dispose);
    final ProviderSubscription<List<NativePipAction>> actions = container
        .listen(pipActionsProvider, (_, _) {});
    await container.read(pipMicrophoneAllowedProvider.future);
    await container.pump();
    return <String>[
      for (final NativePipAction action in actions.read()) action.label,
    ];
  }

  VoiceState voice({
    bool selfMute = false,
    bool selfDeaf = false,
    bool mute = false,
    bool suppress = false,
  }) => VoiceState(
    userId: '3',
    selfMute: selfMute,
    selfDeaf: selfDeaf,
    mute: mute,
    suppress: suppress,
  );

  final String mute = testL10n.voiceControlMute;
  final String unmute = testL10n.voiceControlUnmute;
  final String deafen = testL10n.voiceControlDeafen;
  final String undeafen = testL10n.voiceControlUndeafen;
  final String leave = testL10n.voiceControlDisconnect;

  test('the buttons show what they do next', () async {
    expect(await labels(voice()), <String>[mute, leave, deafen]);
    expect(await labels(null), <String>[mute, leave, deafen]);
    expect(await labels(voice(selfMute: true)), <String>[
      unmute,
      leave,
      deafen,
    ]);
    expect(await labels(voice(selfDeaf: true)), <String>[
      unmute,
      leave,
      undeafen,
    ]);
  });

  test('people who cannot speak get no mute button', () async {
    expect(await labels(voice(suppress: true)), <String>[leave, deafen]);
    expect(await labels(voice(mute: true)), <String>[leave, deafen]);
    expect(await labels(voice(), allowed: false), <String>[leave, deafen]);
  });
}
