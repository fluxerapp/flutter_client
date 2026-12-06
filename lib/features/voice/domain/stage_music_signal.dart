import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';

typedef StageMusicSignal = ({
  String? connection,
  bool live,
  bool speaking,
  StageRole? role,
  StageMusicBlock? blocked,
  int outputVolume,
});
