import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';

mixin VoiceStagePendingCommand<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  bool _pending = false;

  bool get pending => _pending;

  void runCommand(
    Future<bool> Function(StageCommands commands) action, {
    String? success,
  }) {
    setState(() => _pending = true);
    final VoiceCallAnnouncer announcer = ref.read(
      voiceCallAnnouncerProvider.notifier,
    );
    unawaited(() async {
      try {
        final bool done = await action(StageCommands(ref));
        if (done && success != null) {
          announcer.announce(success);
        }
      } finally {
        if (mounted) {
          setState(() => _pending = false);
        }
      }
    }());
  }
}
