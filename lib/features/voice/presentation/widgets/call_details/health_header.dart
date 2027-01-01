import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/signal_bars.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class CallHealthHeader extends StatelessWidget {
  const CallHealthHeader({
    required this.display,
    required this.color,
    required this.actions,
    super.key,
  });

  static const double _kHeadlineSize = 15;
  static const double _kHintSize = 13;
  static const double _kHeadlineHeight = 24;
  static const double _kHintMinHeight = 36;
  static const Offset _kHeadlineRise = Offset(0, 4);

  final ConnectionDisplay display;
  final Color color;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final String headline = connectionHeadline(l10n, display);
    return Padding(
      padding: EdgeInsets.fromLTRB(layout.s3, layout.s3, layout.s3, layout.s2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: layout.s3,
        children: <Widget>[
          _Tile(display: display, color: color),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 2,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Semantics(
                        liveRegion: true,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: _kHeadlineHeight,
                          ),
                          child: FluxerFadeSwitcher(
                            value: headline,
                            offset: _kHeadlineRise,
                            child: Text(
                              headline,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.label.copyWith(
                                fontSize: _kHeadlineSize,
                                height: 20 / _kHeadlineSize,
                                fontWeight: FontWeight.w700,
                                color: color,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    ...actions,
                  ],
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: _kHintMinHeight),
                  child: FluxerFadeSwitcher(
                    value: (
                      display.status,
                      display.failure,
                      display.quality?.level,
                      display.quality?.cause,
                    ),
                    alignment: AlignmentDirectional.topStart,
                    child: Text(
                      connectionHint(l10n, display),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: _kHintSize,
                        height: 18 / _kHintSize,
                        color: context.colors.textSecondary,
                        fontFeatures: const <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.display, required this.color});

  static const double _kSize = 40;
  static const double _kRadius = 10;
  static const double _kIconSize = 18;
  static const double _kFill = 0.13;
  static const double _kUnlit = 0.28;
  static const double _kStale = 0.6;
  static const double _kBarWidth = 3.5;
  static const double _kGap = 3;
  static const List<double> _kBars = <double>[4, 8, 12, 16];

  final ConnectionDisplay display;
  final Color color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: _kSize,
      height: _kSize,
      decoration: BoxDecoration(
        color: fluxerCssColorMix(color, Colors.transparent, _kFill),
        borderRadius: BorderRadius.circular(_kRadius),
      ),
      child: FluxerFadeSwitcher(
        value: display.isFailed,
        alignment: Alignment.center,
        child: Center(
          child: display.isFailed
              ? PhosphorIcon(
                  PhosphorIconsFill.warning,
                  size: _kIconSize,
                  color: color,
                )
              : ConnectionSignalBars(
                  lit: display.isLive || display.isStale
                      ? display.quality?.level ?? 0
                      : 0,
                  color: display.isStale
                      ? fluxerCssColorMix(color, Colors.transparent, _kStale)
                      : color,
                  unlitColor: fluxerCssColorMix(
                    color,
                    Colors.transparent,
                    _kUnlit,
                  ),
                  heights: _kBars,
                  barWidth: _kBarWidth,
                  gap: _kGap,
                ),
        ),
      ),
    ),
  );
}
