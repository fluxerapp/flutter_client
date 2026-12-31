import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_control.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/action_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/move_icon.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ConnectionStageButton extends ConsumerWidget {
  const ConnectionStageButton({
    required this.role,
    required this.control,
    required this.onAccept,
    super.key,
  });

  static const double _kMoveIconSize = 18;

  final StageRole role;
  final StageRoleControl control;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (role == StageRole.invited) {
      return ConnectionPanelActionButton(
        icon: const VoiceStageMoveIcon(up: true, size: _kMoveIconSize),
        label: l10n.stageAcceptInvite,
        text: l10n.stageAcceptInvite,
        tone: PanelActionTone.positive,
        onPressed: control.pending ? null : (_) => onAccept(),
      );
    }
    final bool raised = role == StageRole.requesting;
    return ConnectionPanelActionButton(
      icon: const PhosphorIcon(PhosphorIconsFill.handPalm),
      label: control.label,
      text: raised ? control.label : l10n.stageRequestToSpeak,
      tone: raised ? PanelActionTone.pending : PanelActionTone.neutral,
      toggled: raised,
      isDisabled: control.disabled,
      onPressed: control.pending
          ? null
          : (_) => control.disabled
                ? ref
                      .read(toastProvider.notifier)
                      .show(FluxerToast(message: control.label))
                : control.onPressed(),
    );
  }
}
