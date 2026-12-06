import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/badge_art.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/intro.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/providers/stage_welcome_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

final FluxerModalSlot _slot = FluxerModalSlot();

Future<void> showVoiceStageWelcomeDialog(BuildContext context, WidgetRef ref) {
  final StageWelcomePrompt prompt = ref.read(
    stageWelcomePromptProvider.notifier,
  );
  Widget build(BuildContext dialogContext, VoidCallback close) =>
      FluxerModalSlotScope(
        slot: _slot,
        child: VoiceStageWelcomeDialog(onClose: close),
      );
  return _slot.show(() async {
    try {
      if (usesDesktopPointerUi(context)) {
        await FluxerModal.showBare<void>(
          context,
          useRootNavigator: true,
          semanticLabel: FluxerLocalizations.of(context).stageWelcomeTitle,
          builder: build,
        );
      } else {
        await FluxerBottomSheet.show<void>(
          context,
          useRootNavigator: true,
          builder: build,
        );
      }
    } finally {
      prompt.markSeen();
    }
  });
}

class VoiceStageWelcomeDialog extends StatelessWidget {
  const VoiceStageWelcomeDialog({required this.onClose, super.key});

  final VoidCallback onClose;

  static const double _kTextMaxWidth = 360;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (!usesDesktopPointerUi(context)) {
      return VoiceStageDialogSheet(
        icon: PhosphorIconsFill.headphones,
        title: l10n.stageWelcomeTitle,
        text: l10n.stageWelcomeBody,
        actions: <Widget>[
          FluxerButton.primary(
            label: l10n.stageWelcomeConfirm,
            onPressed: onClose,
          ),
        ],
      );
    }
    return VoiceStageDialogFrame(
      onClose: onClose,
      stretchActions: true,
      actions: <Widget>[
        VoiceStageLiveButton.action(
          label: l10n.stageWelcomeConfirm,
          expand: true,
          onPressed: onClose,
        ),
      ],
      children: <Widget>[
        const VoiceStageBadgeArt(icon: PhosphorIconsFill.headphones),
        VoiceStageDialogIntro(
          title: l10n.stageWelcomeTitle,
          text: l10n.stageWelcomeBody,
          textMaxWidth: _kTextMaxWidth,
        ),
      ],
    );
  }
}
