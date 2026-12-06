import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_raise_hand_line.dart';
import 'package:fluxer_app/features/voice/providers/stage_raise_hand_lines_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRaiseHandActions extends ConsumerWidget {
  const VoiceStageRaiseHandActions({required this.messageId, super.key});

  final String messageId;

  static const double _kNoteSize = 12;
  static const double _kIconSize = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StageRaiseHandLine? line = ref.watch(
      stageRaiseHandLineProvider(messageId),
    );
    if (line == null) {
      return const SizedBox.shrink();
    }
    final String? guildId = ref
        .watch(channelByIdProvider(line.channelId))
        .value
        ?.guildId;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle noteStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textTertiary,
      fontSize: _kNoteSize,
      height: 16 / _kNoteSize,
    );
    final String name = line.displayName;
    void dismiss() =>
        ref.read(stageRaiseHandLinesProvider.notifier).dismiss(messageId);
    return Padding(
      padding: EdgeInsets.only(top: context.layout.s2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.layout.s2,
        children: <Widget>[
          FluxerButton.primary(
            label: l10n.stageInviteToSpeak,
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressed: guildId == null
                ? null
                : () {
                    final VoiceCallAnnouncer announcer = ref.read(
                      voiceCallAnnouncerProvider.notifier,
                    );
                    unawaited(() async {
                      final bool done = await StageCommands(
                        ref,
                      ).bringToStage(guildId, line.channelId, line.userId);
                      if (done && name.isNotEmpty) {
                        announcer.announce(l10n.stageA11yInviteSentTo(name));
                      }
                    }());
                    dismiss();
                  },
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: context.layout.s1,
            children: <Widget>[
              Icon(
                PhosphorIconsFill.eye,
                size: _kIconSize,
                color: context.colors.textTertiary,
              ),
              Text(l10n.stageModeratorsOnlyLine, style: noteStyle),
              FluxerTextLink(
                text: l10n.stageDismissMessage,
                style: noteStyle.copyWith(color: context.colors.textLink),
                onTap: dismiss,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
