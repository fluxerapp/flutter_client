import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

typedef CallStat = ({String label, String? value});

class CallStatsGrid extends StatelessWidget {
  const CallStatsGrid({
    required this.stats,
    required this.isPending,
    super.key,
  });

  static const double _kColumnGap = 16;
  static const double _kRowGap = 12;

  final List<CallStat> stats;
  final bool isPending;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    spacing: _kRowGap,
    children: <Widget>[
      for (int index = 0; index < stats.length; index += 2)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: _kColumnGap,
          children: <Widget>[
            Expanded(child: _StatCell(stats[index], isPending: isPending)),
            Expanded(
              child: index + 1 < stats.length
                  ? _StatCell(stats[index + 1], isPending: isPending)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
    ],
  );
}

class _StatCell extends StatelessWidget {
  const _StatCell(this.stat, {required this.isPending});

  static const double _kValueHeight = 24;
  static const Size _kSkeleton = Size(56, 12);

  final CallStat stat;
  final bool isPending;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String? value = stat.value;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            stat.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.smallText.copyWith(
              fontSize: 12,
              height: 16 / 12,
              fontWeight: FontWeight.w400,
              color: colors.textSecondary,
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: _kValueHeight),
            child: value == null && isPending
                ? Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Semantics(
                      label: FluxerLocalizations.of(context).uiLoading,
                      child: Container(
                        width: _kSkeleton.width,
                        height: _kSkeleton.height,
                        decoration: BoxDecoration(
                          color: colors.backgroundModifierAccent,
                          borderRadius: context.layout.radiusSm,
                        ),
                      ),
                    ),
                  )
                : Text(
                    value ??
                        FluxerLocalizations.of(context).voiceStatsUnavailable,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium.copyWith(
                      fontSize: value == null ? 14 : 16,
                      height: 24 / (value == null ? 14 : 16),
                      fontWeight: value == null
                          ? FontWeight.w500
                          : FontWeight.w600,
                      color: value == null
                          ? colors.textTertiary
                          : colors.textPrimary,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
