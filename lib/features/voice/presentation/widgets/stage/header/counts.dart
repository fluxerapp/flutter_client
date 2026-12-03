import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_counts.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageHeaderCounts extends ConsumerWidget {
  const VoiceStageHeaderCounts({
    required this.guildId,
    required this.channelId,
    this.fontSize = _kFontSize,
    this.divider = true,
    this.gap,
    super.key,
  });

  final String guildId;
  final String channelId;
  final double fontSize;
  final bool divider;
  final double? gap;

  static const double _kFontSize = 13;
  static const double _kLineHeight = 20;
  static const double _kIconSize = 16;
  static const double _kDividerHeight = 24;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageLiveCounts counts = ref.watch(
      stageLiveCountsProvider(guildId, channelId),
    );
    final TextStyle style = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textTertiary,
      fontSize: fontSize,
      height: _kLineHeight / fontSize,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    Widget item(IconData icon, String label) => Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: context.layout.s1_5,
        children: <Widget>[
          Icon(icon, size: _kIconSize, color: context.colors.textTertiary),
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
      mainAxisSize: MainAxisSize.min,
      spacing: gap ?? context.layout.s3,
      children: <Widget>[
        if (divider)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
            child: SizedBox(
              width: 1,
              height: _kDividerHeight,
              child: ColoredBox(color: context.colors.backgroundModifierAccent),
            ),
          ),
        item(
          PhosphorIconsFill.microphone,
          l10n.stageSpeakingCount(counts.speakers),
        ),
        item(
          PhosphorIconsFill.users,
          l10n.stageAudienceCount(counts.listeners),
        ),
      ],
    );
  }
}
