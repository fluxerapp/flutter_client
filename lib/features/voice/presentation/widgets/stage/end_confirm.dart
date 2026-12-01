import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> confirmVoiceStageEnd(
  BuildContext context,
  WidgetRef ref, {
  required String channelId,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final StageCommands commands = StageCommands(ref);
  final bool disconnectAll = ref
      .read(stagePermissionsProvider(channelId))
      .canEndForEveryone;

  void end() {
    unawaited(() async {
      try {
        await commands.endStage(channelId, disconnectAll: disconnectAll);
      } on Object catch (error) {
        await showStageActionFailedDialog(error);
      }
    }());
  }

  if (usesDesktopPointerUi(context) && !isMobileLayout(context)) {
    await FluxerConfirmModal.show(
      context,
      title: l10n.stageEndConfirmTitle,
      description: l10n.stageEndConfirmBody,
      confirmLabel: l10n.stageEnd,
      isDanger: true,
      onConfirm: end,
    );
    return;
  }
  await FluxerConfirmSheet.show(
    context,
    title: l10n.stageEndConfirmTitle,
    description: l10n.stageEndConfirmBody,
    confirmLabel: l10n.stageEnd,
    isDanger: true,
    onConfirm: end,
  );
}
