import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_sheet_motion.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_slot.dart';
import 'package:fluxer_app/features/voice/domain/stage_invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/badge_art.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/intro.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

final FluxerModalSlot _slot = FluxerModalSlot();

Future<void> showVoiceStageInviteDialog(BuildContext context) {
  Widget build(BuildContext dialogContext, VoidCallback close) =>
      FluxerModalSlotScope(slot: _slot, child: const VoiceStageInviteDialog());
  return _slot.show(
    () => usesDesktopPointerUi(context)
        ? FluxerModal.showBare<void>(
            context,
            useRootNavigator: true,
            semanticLabel: FluxerLocalizations.of(context).stageInvitedNotice,
            builder: build,
          )
        : FluxerBottomSheet.show<void>(
            context,
            useRootNavigator: true,
            builder: build,
          ),
  );
}

class VoiceStageInviteDialog extends ConsumerStatefulWidget {
  const VoiceStageInviteDialog({super.key});

  @override
  ConsumerState<VoiceStageInviteDialog> createState() =>
      _VoiceStageInviteDialogState();
}

class _VoiceStageInviteDialogState extends ConsumerState<VoiceStageInviteDialog>
    with VoiceStagePendingCommand<VoiceStageInviteDialog> {
  StageInvitePrompt? _last;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _last = ref.read(stageInvitePromptProvider);
    if (_last == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _close());
    }
  }

  void _close() {
    if (_closed || !mounted) {
      return;
    }
    _closed = true;
    final ModalRoute<Object?>? route = ModalRoute.of(context);
    if (route == null || !route.isActive) {
      return;
    }
    if (route is FluxerSheetRoute && route.isCurrent) {
      route.closeSelf();
      return;
    }
    final NavigatorState navigator = Navigator.of(context);
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  void _respond(
    Future<bool> Function(StageCommands c, StageInvitePrompt p) run,
  ) {
    final StageInvitePrompt? prompt = ref.read(stageInvitePromptProvider);
    if (prompt == null) {
      return;
    }
    runCommand((StageCommands c) => run(c, prompt));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<StageInvitePrompt?>(stageInvitePromptProvider, (
      StageInvitePrompt? previous,
      StageInvitePrompt? next,
    ) {
      if (next == null) {
        _close();
        return;
      }
      _last = next;
    });
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? channelId = _last?.channelId;
    final String channelName = channelId == null
        ? ''
        : ref.watch(
                channelByIdProvider(
                  channelId,
                ).select((AsyncValue<Channel?> c) => c.value?.name),
              ) ??
              '';
    final VoidCallback? decline = pending
        ? null
        : () => _respond(
            (StageCommands c, StageInvitePrompt p) =>
                c.declineSpeakerInvite(p.guildId, p.channelId),
          );
    final VoidCallback? accept = pending
        ? null
        : () => _respond(
            (StageCommands c, StageInvitePrompt p) =>
                c.acceptSpeakerInvite(p.guildId, p.channelId),
          );
    if (!usesDesktopPointerUi(context)) {
      return VoiceStageDialogSheet(
        icon: PhosphorIconsFill.microphoneStage,
        title: l10n.stageInvitedNotice,
        text: l10n.stageInvitedDialogBody(channelName),
        actions: <Widget>[
          FluxerButton.primary(
            label: l10n.stageAcceptInvite,
            isLoading: pending,
            onPressed: accept,
          ),
          FluxerButton.secondary(
            label: l10n.stageDeclineInvite,
            onPressed: decline,
          ),
        ],
      );
    }
    return VoiceStageDialogFrame(
      onClose: _close,
      actions: <Widget>[
        FluxerButton.secondary(
          label: l10n.stageDeclineInvite,
          onPressed: decline,
        ),
        VoiceStageLiveButton(label: l10n.stageAcceptInvite, onPressed: accept),
      ],
      children: <Widget>[
        const VoiceStageBadgeArt(icon: PhosphorIconsFill.user, arrowUp: true),
        VoiceStageDialogIntro(
          title: l10n.stageInvitedNotice,
          text: l10n.stageInvitedDialogBody(channelName),
        ),
      ],
    );
  }
}
