import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_streams_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/connection_panel_harness.dart';

class _Streamer extends StreamerMode {
  _Streamer({required this.on});

  final bool on;

  @override
  StreamerModeState build() =>
      StreamerModeState(manualEnabled: on, hidePersonalInformation: on);
}

void main() {
  LocalStreams streams({
    bool sharing = true,
    bool streamer = false,
    String name = 'Figma',
  }) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(PanelSession.new),
        voiceSettingsProvider.overrideWith(PanelSettings.new),
        streamerModeProvider.overrideWith(() => _Streamer(on: streamer)),
        activeSelfVoiceStateProvider.overrideWithValue(
          VoiceState(userId: '1', selfVideo: true, selfStream: sharing),
        ),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(activeScreenShareSourceProvider.notifier)
        .set(
          ScreenShareSource(
            id: 'w1',
            name: name,
            kind: ScreenShareSourceKind.window,
          ),
        );
    container.listen(localStreamsProvider, (_, _) {});
    return container.read(localStreamsProvider);
  }

  test('knows the camera and the shared window', () {
    expect(
      streams(),
      const LocalStreams(
        camera: true,
        screen: true,
        source: StreamSource.window,
        sourceName: 'Figma',
      ),
    );
    expect(streams(sharing: false), const LocalStreams(camera: true));
    expect(streams(name: ' ').sourceName, isNull);
  });

  test('streamer mode hides the name of the window', () {
    expect(streams(streamer: true).sourceName, isNull);
    expect(streams(streamer: true).source, StreamSource.window);
  });
}
