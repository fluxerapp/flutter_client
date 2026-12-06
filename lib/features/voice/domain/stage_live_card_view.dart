import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';

typedef StageLiveCardView = ({
  String key,
  StageLiveCardKind kind,
  String channelId,
  String topic,
  String dismissKey,
  bool rememberDismiss,
});
