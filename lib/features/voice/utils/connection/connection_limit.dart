import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_overview_update.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';

int resolveVoiceConnectionLimit(Channel? channel) =>
    channel?.voiceConnectionLimit ??
    ((channel?.type.isStage ?? false)
        ? StageLimits.defaultConnectionLimit
        : kDefaultVoiceConnectionLimit);
