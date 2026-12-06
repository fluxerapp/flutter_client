import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSectionHeading extends ConsumerWidget {
  const VoiceStageSectionHeading({
    required this.channelId,
    required this.section,
    required this.label,
    required this.count,
    this.preview,
    super.key,
  });

  final String channelId;
  final StageSection section;
  final String label;
  final int count;
  final Widget? preview;

  static const double _kCaretSize = 20;
  static const double _kLabelSize = 14;
  static const Duration _kCaretTurn = Duration(milliseconds: 120);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool collapsed = ref.watch(
      stageSectionCollapsedProvider(channelId, section),
    );
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final TextStyle labelStyle = context.textStyles.bodyMedium.copyWith(
      fontSize: _kLabelSize,
      height: 20 / _kLabelSize,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: FluxerTappable(
        header: true,
        expanded: !collapsed,
        semanticLabel: l10n.stageA11yHeadingCount(label, count),
        excludeChildSemantics: true,
        onTap: () => ref
            .read(stagePanelsProvider.notifier)
            .toggleSection(channelId, section),
        builder: (BuildContext context, Set<WidgetState> states) {
          final Color muted = states.contains(WidgetState.hovered)
              ? context.colors.textSecondary
              : context.colors.textTertiary;
          final Widget? preview = this.preview;
          return Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: labelStyle.copyWith(
                          color: context.colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: context.layout.s2 - context.layout.s1),
                    Text(
                      NumberFormat.decimalPattern(
                        l10n.localeName,
                      ).format(count),
                      style: labelStyle.copyWith(
                        color: context.colors.textTertiary,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: context.layout.s2),
              if (collapsed && preview != null)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.layout.s2),
                  child: preview,
                )
              else
                SizedBox(width: context.layout.s4),
              AnimatedRotation(
                turns: collapsed ? (rtl ? 0.25 : -0.25) : 0,
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : _kCaretTurn,
                curve: Curves.easeOut,
                child: Icon(
                  PhosphorIconsBold.caretDown,
                  size: _kCaretSize,
                  color: muted,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
