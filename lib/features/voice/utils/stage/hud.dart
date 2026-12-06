import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';

bool isStageHudPinned({
  required bool mobile,
  required StageInstance? shownInstance,
  required StageRole role,
}) => mobile || shownInstance == null || role == StageRole.invited;
