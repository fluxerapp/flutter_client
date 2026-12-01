import 'package:fluxer_app/features/voice/domain/stage_counts.dart';

int _roundedCountCeiling(int value) {
  if (value < 100) {
    return value;
  }
  if (value < 1000) {
    return value + 9;
  }
  return value + 99;
}

bool resolveStageVideoAllowed({
  required StageCounts counts,
  required int maxVideoUsers,
}) {
  final bool? videoEnabled = counts.videoEnabled;
  if (videoEnabled != null) {
    return videoEnabled;
  }
  return _roundedCountCeiling(counts.listenerCount) + counts.speakerCount <=
      maxVideoUsers;
}
