import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';

typedef StageGuildLine = ({
  String channelId,
  String title,
  List<StageSpeaker> speakers,
  int listenerCount,
});
