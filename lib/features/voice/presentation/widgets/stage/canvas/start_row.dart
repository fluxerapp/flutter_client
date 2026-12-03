import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/option_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageStartRow extends ConsumerWidget {
  const VoiceStageStartRow({
    required this.channel,
    required this.speakerNames,
    super.key,
  });

  final Channel channel;
  final List<String> speakerNames;

  static const double _kMaxWidth = 440;
  static const double _kFooterSize = 14;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String footer = stageNotLiveSpeakingLine(l10n, speakerNames);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _kMaxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.layout.s3,
            children: <Widget>[
              VoiceStageOptionRow(
                icon: PhosphorIconsFill.broadcast,
                title: l10n.stageStart,
                description: l10n.stageStartDescription,
                primary: true,
                onPressed: () => unawaited(
                  showVoiceStageTopic(
                    context,
                    ref,
                    channel: channel,
                    mode: StageTopicMode.start,
                  ),
                ),
              ),
              Semantics(
                liveRegion: true,
                child: Text(
                  footer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: context.colors.textSecondary,
                    fontSize: _kFooterSize,
                    height: 20 / _kFooterSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
