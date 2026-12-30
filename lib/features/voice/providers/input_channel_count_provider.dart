import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/engine_device_names.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

final FutureProvider<int?> inputChannelCountProvider =
    FutureProvider.autoDispose<int?>((Ref ref) async {
      if (!isFluxerDesktopOs || !ref.watch(expectsEngineProvider)) {
        return null;
      }
      final String deviceId = ref.watch(
        voiceSettingsProvider.select((VoiceSettingsState s) => s.inputDeviceId),
      );
      final EngineClient? client = await ref.watch(engineClientProvider.future);
      return await client?.countInputChannels(
        await engineInputDeviceName(deviceId),
      );
    });
