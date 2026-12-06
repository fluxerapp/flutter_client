import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/everyone_switch.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/request_row.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/requests.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageRequestsBody extends ConsumerWidget {
  const VoiceStageRequestsBody({
    required this.channel,
    this.touch = false,
    this.shrinkWrap = false,
    super.key,
  });

  final Channel channel;
  final bool touch;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<StageAudienceRow> rows = stageRequestRows(
      ref.watch(stageAudienceViewProvider(channel.id)),
    );
    final bool canEditEveryone = ref.watch(
      stagePermissionsProvider(
        channel.id,
      ).select((StagePermissions p) => p.canEditRequestAccess),
    );
    final int leading = (canEditEveryone ? 1 : 0) + 1;
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      padding: EdgeInsets.fromLTRB(
        context.layout.s2,
        0,
        context.layout.s2,
        context.layout.s4,
      ),
      itemCount: leading + rows.length,
      findChildIndexCallback: (Key key) {
        if (key is! ValueKey<String>) {
          return null;
        }
        final int index = rows.indexWhere(
          (StageAudienceRow row) => row.connectionId == key.value,
        );
        return index < 0 ? null : leading + index;
      },
      itemBuilder: (BuildContext context, int index) {
        if (canEditEveryone && index == 0) {
          return VoiceStageEveryoneSwitch(channel: channel);
        }
        if (index == leading - 1) {
          return rows.isEmpty
              ? const VoiceStageRequestsEmptyState()
              : SizedBox(height: context.layout.s3);
        }
        final StageAudienceRow row = rows[index - leading];
        return VoiceStageRequestRow(
          key: ValueKey<String>(row.connectionId),
          guildId: channel.guildId,
          channelId: channel.id,
          row: row,
          touch: touch,
        );
      },
    );
  }
}
