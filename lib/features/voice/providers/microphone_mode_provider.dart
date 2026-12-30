import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/microphone_status_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

final StreamProvider<MicrophoneMode?> microphoneModeProvider =
    StreamProvider.autoDispose<MicrophoneMode?>((Ref ref) {
      final bool available = ref.watch(
        microphoneStatusProvider.select(
          (MicrophoneStatus status) => status.usesSystemProcessing,
        ),
      );
      return available
          ? watchMicrophoneMode()
          : Stream<MicrophoneMode?>.value(null);
    });
