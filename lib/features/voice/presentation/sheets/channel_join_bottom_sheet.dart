import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/domain/channel_join_sheet_result.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/stage_content.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/voice_content.dart';
import 'package:fluxer_app/material_ui.dart';

Future<VoiceChannelJoinSheetResult?> showVoiceChannelJoinBottomSheet(
  BuildContext context, {
  required String channelName,
  required String guildId,
  required String channelId,
}) {
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final bool stage = container
      .read(stageChannelIndexProvider(readAccountUserId(container)))
      .isStage(channelId);
  return FluxerBottomSheet.show<VoiceChannelJoinSheetResult?>(
    context,
    builder: (BuildContext sheetContext, VoidCallback _) =>
        SingleChildScrollView(
          primary: false,
          padding: EdgeInsets.symmetric(
            horizontal: sheetContext.layout.pageGutter,
          ),
          child: stage
              ? VoiceJoinSheetStageContent(
                  guildId: guildId,
                  channelId: channelId,
                  channelName: channelName,
                )
              : VoiceJoinSheetVoiceContent(
                  guildId: guildId,
                  channelId: channelId,
                  channelName: channelName,
                ),
        ),
  );
}
