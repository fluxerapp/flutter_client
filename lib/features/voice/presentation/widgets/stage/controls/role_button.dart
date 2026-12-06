import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_control.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/move_icon.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRoleButton extends StatelessWidget {
  const VoiceStageRoleButton({required this.control, super.key});

  final StageRoleControl control;

  @override
  Widget build(BuildContext context) {
    final StageRoleControl control = this.control;
    final bool? moveUp = control.moveUp;
    return VoiceHudControlButton(
      glyph: moveUp == null
          ? const Icon(PhosphorIconsFill.handPalm)
          : VoiceStageMoveIcon(
              up: moveUp,
              size: VoiceHudControlButton.kIconSize,
            ),
      tone: control.active ? VoiceHudTone.success : VoiceHudTone.neutral,
      tooltip: control.label,
      toggled: control.active,
      semanticEnabled: !control.disabled && !control.pending,
      semanticHint: control.disabled
          ? FluxerLocalizations.of(context).voiceA11yStageMediaBlocked
          : null,
      onPressed: control.pending
          ? null
          : (_) {
              if (!control.disabled) {
                control.onPressed();
              }
            },
    );
  }
}
