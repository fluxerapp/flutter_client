import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stage_hud_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/waiting.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageControlStrip extends ConsumerWidget {
  const VoiceStageControlStrip({this.hudPinned = true, super.key});

  final bool hudPinned;

  static const double _kMinHeight = 80;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double bottom = MediaQuery.paddingOf(context).bottom;
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final bool waiting =
        stage != null &&
        ref.watch(stageShownInstanceProvider(stage.channelId)) == null &&
        ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) !=
            StageRole.speaker &&
        !ref.watch(
          stagePermissionsProvider(
            stage.channelId,
          ).select((p) => p.canModerate),
        );
    final double padding = context.layout.s4;
    return VoiceDesktopStageHudItem(
      pinned: hudPinned,
      child: Container(
        constraints: BoxConstraints(minHeight: _kMinHeight + bottom),
        padding: EdgeInsets.fromLTRB(
          padding,
          padding,
          padding,
          padding + bottom,
        ),
        color: waiting ? VoiceStageWaiting.floorColor(context) : null,
        child: const Center(heightFactor: 1, child: VoiceDesktopControlBar()),
      ),
    );
  }
}
