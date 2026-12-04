import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/nagbars/nagbar_widget.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar_button.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar_content.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_invite_dismissal_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class StageSpeakerInviteNagbar extends ConsumerStatefulWidget
    implements NagbarWidget {
  const StageSpeakerInviteNagbar({super.key});

  @override
  ConsumerState<StageSpeakerInviteNagbar> createState() =>
      _StageSpeakerInviteNagbarState();
}

class _StageSpeakerInviteNagbarState
    extends ConsumerState<StageSpeakerInviteNagbar>
    with VoiceStagePendingCommand<StageSpeakerInviteNagbar> {
  static const Color _kBackground = Color(0xFF15803D);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isMobile = isMobileLayout(context);
    final StageSessionRole? invite = ref.watch(stageSpeakerInviteProvider);
    if (invite == null) {
      return const SizedBox.shrink();
    }
    void dismiss() => ref
        .read(stageInviteDismissalProvider.notifier)
        .dismiss(invite.channelId);
    return FluxerNagbar(
      isMobile: isMobile,
      backgroundColor: _kBackground,
      textColor: Colors.white,
      dismissible: true,
      onDismiss: dismiss,
      dismissLabel: l10n.stageA11yDismissInvite,
      liveRegion: false,
      child: FluxerNagbarContent(
        isMobile: isMobile,
        message: l10n.stageInvitedNotice,
        onDismiss: dismiss,
        dismissLabel: l10n.stageA11yDismissInvite,
        actions: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: <Widget>[
            FluxerNagbarButton(
              isMobile: isMobile,
              label: l10n.stageAcceptInvite,
              onPressed: pending
                  ? null
                  : () => runCommand(
                      (StageCommands c) => c.acceptSpeakerInvite(
                        invite.guildId,
                        invite.channelId,
                      ),
                    ),
            ),
            FluxerButton.invertedOutline(
              label: l10n.stageDeclineInvite,
              fitContent: true,
              size: isMobile
                  ? FluxerButtonSize.compact
                  : FluxerButtonSize.superCompact,
              onPressed: pending
                  ? null
                  : () => runCommand(
                      (StageCommands c) => c.declineSpeakerInvite(
                        invite.guildId,
                        invite.channelId,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
