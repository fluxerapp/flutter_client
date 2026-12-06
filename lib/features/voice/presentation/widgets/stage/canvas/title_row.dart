import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_counts.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageTitleRow extends ConsumerWidget {
  const VoiceStageTitleRow({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  static const int _kMaxLines = 4;
  static const double _kTitleSize = 20;
  static const double _kTitleLine = 26;
  static const double _kCountsHeight = 20;
  static const double _kCountsSize = 14;
  static const double _kCountsIconSize = 16;
  static const double _kCountsIconGap = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageInstance? instance = ref.watch(
      stageShownInstanceProvider(channelId),
    );
    final bool ended = ref.watch(stageHasEndedProvider(channelId));
    final String text =
        instance?.topic ?? (ended ? l10n.stageEnded : l10n.stageNotStarted);
    final TextStyle titleStyle = context.textStyles.heading.copyWith(
      color: context.colors.textPrimary,
      fontSize: _kTitleSize,
      fontWeight: FontWeight.w600,
      height: _kTitleLine / _kTitleSize,
    );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: context.layout.s1,
        children: <Widget>[
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final TextPainter painter = TextPainter(
                text: TextSpan(text: text, style: titleStyle),
                textDirection: Directionality.of(context),
                maxLines: _kMaxLines,
                textAlign: TextAlign.center,
              )..layout(maxWidth: constraints.maxWidth);
              final bool clamped = painter.didExceedMaxLines;
              painter.dispose();
              final Widget title = Semantics(
                header: true,
                child: Text(
                  text,
                  maxLines: _kMaxLines,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: titleStyle,
                ),
              );
              return clamped
                  ? FluxerTooltip(
                      message: text,
                      excludeFromSemantics: true,
                      child: title,
                    )
                  : title;
            },
          ),
          ExcludeSemantics(
            excluding: instance == null,
            child: Visibility.maintain(
              visible: instance != null,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _kCountsHeight),
                child: _counts(context, ref, l10n),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _counts(
    BuildContext context,
    WidgetRef ref,
    FluxerLocalizations l10n,
  ) {
    final StageLiveCounts counts = ref.watch(
      stageLiveCountsProvider(guildId, channelId),
    );
    final TextStyle style = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textTertiary,
      fontSize: _kCountsSize,
      fontWeight: FontWeight.w400,
      height: _kCountsHeight / _kCountsSize,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    Widget item(IconData icon, String label) => Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _kCountsIconGap,
        children: <Widget>[
          Icon(
            icon,
            size: _kCountsIconSize,
            color: context.colors.textTertiary,
          ),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      ),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: context.layout.s4,
      children: <Widget>[
        item(
          PhosphorIconsFill.microphone,
          l10n.stageSpeakingCount(counts.speakers),
        ),
        if (counts.listeners > 0)
          item(
            PhosphorIconsFill.headphones,
            l10n.stageAudienceCount(counts.listeners),
          ),
      ],
    );
  }
}
