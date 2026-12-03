import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_invite_dismissal_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageInviteCard extends ConsumerStatefulWidget {
  const VoiceStageInviteCard({super.key});

  @override
  ConsumerState<VoiceStageInviteCard> createState() =>
      _VoiceStageInviteCardState();
}

class _VoiceStageInviteCardState extends ConsumerState<VoiceStageInviteCard>
    with VoiceStagePendingCommand<VoiceStageInviteCard> {
  static const double _kDiscSize = 40;
  static const double _kDiscIconSize = 20;
  static const double _kCloseSize = 32;
  static const double _kCloseIconSize = 18;
  static const double _kTitleSize = 16;
  static const double _kButtonHeight = 44;

  @override
  Widget build(BuildContext context) {
    final StageSessionRole? invite = ref.watch(stageSpeakerInviteProvider);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Widget card = invite == null
        ? const SizedBox(width: double.infinity)
        : Padding(
            padding: EdgeInsets.fromLTRB(
              context.layout.s4,
              context.layout.s3,
              context.layout.s4,
              0,
            ),
            child: Semantics(
              container: true,
              liveRegion: true,
              child: Container(
                padding: EdgeInsets.all(context.layout.s4),
                decoration: BoxDecoration(
                  color: light
                      ? context.colors.backgroundSecondary
                      : context.colors.backgroundTertiary,
                  borderRadius: context.layout.radiusXl,
                  border: Border.all(
                    color: context.colors.statusOnline.withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: context.layout.s4,
                  children: <Widget>[
                    Row(
                      spacing: context.layout.s3,
                      children: <Widget>[
                        Container(
                          width: _kDiscSize,
                          height: _kDiscSize,
                          decoration: BoxDecoration(
                            color: context.colors.statusOnline,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            PhosphorIconsFill.microphone,
                            size: _kDiscIconSize,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            l10n.stageInvitedNotice,
                            style: context.textStyles.bodyMedium.copyWith(
                              color: context.colors.textPrimary,
                              fontSize: _kTitleSize,
                              fontWeight: FontWeight.w600,
                              height: 20 / _kTitleSize,
                            ),
                          ),
                        ),
                        FluxerTappable(
                          onTap: () => ref
                              .read(stageInviteDismissalProvider.notifier)
                              .dismiss(invite.channelId),
                          semanticLabel: l10n.uiClose,
                          excludeChildSemantics: true,
                          minSize: Size.square(context.layout.touchTargetMin),
                          focusRingRadius: BorderRadius.circular(
                            _kCloseSize / 2,
                          ),
                          builder: (BuildContext context, Set<WidgetState> _) =>
                              SizedBox.square(
                                dimension: _kCloseSize,
                                child: Icon(
                                  PhosphorIconsBold.x,
                                  size: _kCloseIconSize,
                                  color: context.colors.textSecondary,
                                ),
                              ),
                        ),
                      ],
                    ),
                    Row(
                      spacing: context.layout.s3,
                      children: <Widget>[
                        Expanded(
                          child: FluxerButton.secondary(
                            label: l10n.stageDeclineInvite,
                            onPressed: pending
                                ? null
                                : () => runCommand(
                                    (StageCommands c) => c.declineSpeakerInvite(
                                      invite.guildId,
                                      invite.channelId,
                                    ),
                                  ),
                          ),
                        ),
                        Expanded(
                          child: VoiceStageLiveButton(
                            label: l10n.stageAcceptInvite,
                            height: _kButtonHeight,
                            expand: true,
                            onPressed: pending
                                ? null
                                : () => runCommand(
                                    (StageCommands c) => c.acceptSpeakerInvite(
                                      invite.guildId,
                                      invite.channelId,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
    return AnimatedSize(
      duration: context.motion.normal,
      curve: context.motion.emphasizedCurve,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(duration: context.motion.normal, child: card),
    );
  }
}
