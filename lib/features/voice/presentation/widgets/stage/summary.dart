import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/meta_item.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSummary extends ConsumerWidget {
  const VoiceStageSummary({required this.channelId, super.key});

  static const double _kLiveFontSize = 13;
  static const double _kTopicFontSize = 15;

  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? topic = ref.watch(
      stageInstanceProvider(channelId).select((instance) => instance?.topic),
    );
    final StageCounts counts = ref.watch(stageCountsProvider(channelId));
    final bool ended = ref.watch(stageHasEndedProvider(channelId));
    final bool handlesRequests = ref.watch(
      stagePermissionsProvider(channelId).select((p) => p.handlesRequests),
    );
    final String topicText =
        topic ?? (ended ? l10n.stageEnded : l10n.stageNotStarted);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          spacing: context.layout.s2,
          children: <Widget>[
            if (topic != null)
              Text(
                l10n.stageLive,
                style: context.textStyles.smallText.copyWith(
                  color: context.colors.statusDanger,
                  fontSize: _kLiveFontSize,
                  height: 20 / _kLiveFontSize,
                ),
              ),
            Flexible(
              child: FluxerTooltip(
                message: topicText,
                child: Text(
                  topicText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.channelName.copyWith(
                    color: context.colors.textPrimary,
                    fontSize: _kTopicFontSize,
                    height: 20 / _kTopicFontSize,
                  ),
                ),
              ),
            ),
          ],
        ),
        Semantics(
          liveRegion: true,
          child: Wrap(
            spacing: context.layout.s3,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              VoiceStageMetaItem(
                icon: PhosphorIconsFill.headphones,
                label: l10n.stageListeningCount(counts.listenerCount),
              ),
              if (handlesRequests && counts.requestCount > 0)
                VoiceStageMetaItem(
                  icon: PhosphorIconsFill.handPalm,
                  label: l10n.stageRequestCount(counts.requestCount),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
