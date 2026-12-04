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
    required this.icon,
    required this.label,
    required this.count,
    this.preview,
    this.reserved = false,
    super.key,
  });

  final String channelId;
  final StageSection section;
  final IconData icon;
  final String label;
  final int count;
  final Widget? preview;
  final bool reserved;

  static const double _kIconSize = 20;
  static const double _kLabelSize = 16;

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
    final Widget heading = DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: FluxerTappable(
        header: true,
        expanded: !collapsed,
        enabled: !reserved,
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
            spacing: context.layout.s2,
            children: <Widget>[
              Icon(icon, size: _kIconSize, color: muted),
              Text(
                label,
                style: labelStyle.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                NumberFormat.decimalPattern(l10n.localeName).format(count),
                style: labelStyle.copyWith(
                  color: context.colors.textTertiary,
                  fontWeight: FontWeight.w500,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: context.layout.s2),
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: collapsed && preview != null
                        ? preview
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
              AnimatedRotation(
                turns: collapsed ? (rtl ? 0.25 : -0.25) : 0,
                duration: context.motion.normal,
                curve: context.motion.emphasizedCurve,
                child: Icon(
                  PhosphorIconsBold.caretDown,
                  size: _kIconSize,
                  color: muted,
                ),
              ),
            ],
          );
        },
      ),
    );
    return reserved
        ? ExcludeSemantics(
            child: Visibility.maintain(visible: false, child: heading),
          )
        : heading;
  }
}
