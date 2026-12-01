import 'dart:async';

import 'package:fluxer_app/material_ui.dart';

mixin VoiceStagePendingAction<T extends StatefulWidget> on State<T> {
  bool stageActionPending = false;

  void runStageAction(Future<void> Function() action) {
    if (stageActionPending) {
      return;
    }
    setState(() => stageActionPending = true);
    unawaited(
      action().whenComplete(() {
        if (mounted) {
          setState(() => stageActionPending = false);
        }
      }),
    );
  }
}
