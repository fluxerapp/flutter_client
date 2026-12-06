import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel.dart';

@immutable
class StagePanelState {
  const StagePanelState({this.open, this.collapsed = const <String>{}});

  final StagePanel? open;
  final Set<String> collapsed;
}
