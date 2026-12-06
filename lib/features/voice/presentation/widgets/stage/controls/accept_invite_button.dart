import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/move_icon.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class VoiceStageAcceptInviteButton extends ConsumerStatefulWidget {
  const VoiceStageAcceptInviteButton({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  ConsumerState<VoiceStageAcceptInviteButton> createState() =>
      _VoiceStageAcceptInviteButtonState();
}

class _VoiceStageAcceptInviteButtonState
    extends ConsumerState<VoiceStageAcceptInviteButton>
    with VoiceStagePendingCommand<VoiceStageAcceptInviteButton> {
  static const double _kSize = 32;
  static const double _kHoverMix = 0.1;

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(context).stageAcceptInvite;
    void accept() => runCommand(
      (StageCommands c) =>
          c.acceptSpeakerInvite(widget.guildId, widget.channelId),
    );
    if (!usesDesktopPointerUi(context)) {
      return UserPanelControlButton(
        icon: VoiceStageMoveIcon(up: true, color: context.colors.statusOnline),
        tooltip: label,
        onPressed: pending ? null : accept,
      );
    }
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        enabled: !pending,
        onTap: accept,
        semanticLabel: label,
        excludeChildSemantics: true,
        focusRingRadius: context.layout.radiusMd,
        builder: (BuildContext context, Set<WidgetState> states) => Container(
          width: _kSize,
          height: _kSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: states.contains(WidgetState.hovered)
                ? context.colors.controlButtonNormalText.withValues(
                    alpha:
                        context.colors.controlButtonNormalText.a * _kHoverMix,
                  )
                : Colors.transparent,
            borderRadius: context.layout.radiusMd,
          ),
          child: VoiceStageMoveIcon(
            up: true,
            color: context.colors.statusOnline,
          ),
        ),
      ),
    );
  }
}
