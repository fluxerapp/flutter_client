import 'package:fluxer_app/features/voice/domain/stage_audience.dart';

typedef StageSessionRequests = ({
  String channelId,
  bool loaded,
  List<StageAudienceRow> requesting,
});
