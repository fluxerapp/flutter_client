import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';

mixin VoiceStagePendingCommand<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  bool _pending = false;

  bool get pending => _pending;

  void runCommand(Future<bool> Function(StageCommands commands) action) {
    setState(() => _pending = true);
    unawaited(() async {
      try {
        await action(StageCommands(ref));
      } finally {
        if (mounted) {
          setState(() => _pending = false);
        }
      }
    }());
  }
}
