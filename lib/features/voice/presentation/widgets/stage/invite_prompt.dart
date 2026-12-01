import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/meta_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_action.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageInvitePrompt extends ConsumerStatefulWidget {
  const VoiceStageInvitePrompt({
    required this.guildId,
    required this.channelId,
    this.stretchButtons = false,
    super.key,
  });

  final String guildId;
  final String channelId;
  final bool stretchButtons;

  @override
  ConsumerState<VoiceStageInvitePrompt> createState() =>
      _VoiceStageInvitePromptState();
}

class _VoiceStageInvitePromptState extends ConsumerState<VoiceStageInvitePrompt>
    with VoiceStagePendingAction<VoiceStageInvitePrompt> {
  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageCommands commands = StageCommands(ref);
    final Widget accept = FluxerButton.primary(
      label: l10n.stageJoinAsSpeaker,
      size: FluxerButtonSize.compact,
      fitContent: !widget.stretchButtons,
      onPressed: stageActionPending
          ? null
          : () => runStageAction(
              () => commands.acceptSpeakerInvite(
                widget.guildId,
                widget.channelId,
              ),
            ),
    );
    final Widget decline = FluxerButton.secondary(
      label: l10n.stageStayInAudience,
      size: FluxerButtonSize.compact,
      fitContent: !widget.stretchButtons,
      onPressed: stageActionPending
          ? null
          : () => runStageAction(
              () => commands.declineSpeakerInvite(
                widget.guildId,
                widget.channelId,
              ),
            ),
    );
    final Widget text = VoiceStageMetaItem(
      icon: PhosphorIconsFill.envelopeSimple,
      label: l10n.stageInvitedToSpeak,
      gap: context.layout.s2,
      style: context.textStyles.categoryName.copyWith(
        color: context.colors.textPrimary,
        height: 20 / 14,
      ),
    );
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.backgroundTertiary,
          borderRadius: context.layout.radiusLg,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.layout.s2,
            horizontal: context.layout.s3,
          ),
          child: widget.stretchButtons
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: context.layout.s2,
                  children: <Widget>[
                    text,
                    Row(
                      spacing: context.layout.s2,
                      children: <Widget>[
                        Expanded(child: accept),
                        Expanded(child: decline),
                      ],
                    ),
                  ],
                )
              : Wrap(
                  spacing: context.layout.s3,
                  runSpacing: context.layout.s2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    text,
                    Wrap(
                      spacing: context.layout.s2,
                      runSpacing: context.layout.s2,
                      children: <Widget>[accept, decline],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
