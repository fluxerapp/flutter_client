import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/preview/fluxer_widget_preview.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

enum FluxerKeybindHintStyle { standard, settingsList, cheatsheet, compact }

typedef _ChipMetrics = ({
  double minWidth,
  double minHeight,
  double horizontalPadding,
  double fontSize,
  FontWeight fontWeight,
  double gap,
});

class FluxerKeybindHint extends StatelessWidget {
  const FluxerKeybindHint({
    required this.keys,
    this.style = FluxerKeybindHintStyle.standard,
    super.key,
  });

  final List<String> keys;
  final FluxerKeybindHintStyle style;

  _ChipMetrics _metrics(BuildContext context) => switch (style) {
    FluxerKeybindHintStyle.settingsList => (
      minWidth: 24,
      minHeight: 22,
      horizontalPadding: 6,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      gap: context.layout.s1,
    ),
    FluxerKeybindHintStyle.cheatsheet => (
      minWidth: 22,
      minHeight: 20,
      horizontalPadding: 5,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      gap: 3,
    ),
    FluxerKeybindHintStyle.standard || FluxerKeybindHintStyle.compact => (
      minWidth: 20,
      minHeight: 20,
      horizontalPadding: context.layout.s1_5,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      gap: 2,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    if (style == FluxerKeybindHintStyle.compact) {
      return _buildCompact(context);
    }
    final bool isKeycap =
        style == FluxerKeybindHintStyle.settingsList ||
        style == FluxerKeybindHintStyle.cheatsheet;
    if (!isKeycap && usesDesktopPointerUi(context)) {
      return _buildDesktop(context);
    }
    final _ChipMetrics metrics = _metrics(context);
    final TextStyle chipStyle = context.textStyles.smallText.copyWith(
      color: isKeycap ? colors.textPrimary : colors.textSecondary,
      fontWeight: metrics.fontWeight,
      fontSize: metrics.fontSize,
      letterSpacing: style == FluxerKeybindHintStyle.cheatsheet ? 0 : null,
      height: 1,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < keys.length; i++) ...<Widget>[
          if (i > 0) SizedBox(width: metrics.gap),
          DecoratedBox(
            decoration: BoxDecoration(
              color: isKeycap
                  ? colors.backgroundPrimary
                  : colors.backgroundSecondary,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: colors.backgroundModifierAccent),
              boxShadow: isKeycap
                  ? <BoxShadow>[
                      BoxShadow(
                        color: colors.backgroundModifierAccent,
                        offset: const Offset(0, -1),
                      ),
                    ]
                  : null,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: metrics.minWidth,
                minHeight: metrics.minHeight,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: metrics.horizontalPadding,
                  vertical: 2,
                ),
                child: Center(
                  widthFactor: 1,
                  child: Text(keys[i], softWrap: false, style: chipStyle),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCompact(BuildContext context) {
    final colors = context.colors;
    final bool isLight = Theme.of(context).brightness == Brightness.light;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: <Widget>[
        for (final String key in keys)
          Container(
            height: 18,
            constraints: const BoxConstraints(minWidth: 18),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isLight
                  ? const Color(0xFF292D35)
                  : colors.backgroundModifierAccent,
              borderRadius: BorderRadius.circular(4),
              boxShadow: isLight
                  ? const <BoxShadow>[
                      BoxShadow(color: Color(0x66000000), offset: Offset(0, 1)),
                    ]
                  : null,
            ),
            child: Text(
              key,
              style: context.textStyles.smallText.copyWith(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                height: 1,
                color: isLight
                    ? const Color(0xFFFFFFFF)
                    : colors.surfaceInteractiveSelectedColor,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDesktop(BuildContext context) {
    final colors = context.colors;
    final bool isLight = Theme.of(context).brightness == Brightness.light;
    final Color background = isLight
        ? const Color(0xFF2E2E2E)
        : colors.backgroundSecondary;
    final Color foreground = isLight
        ? const Color(0xFFFAFAFA)
        : colors.textSecondary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: <Widget>[
        for (final String key in keys)
          Container(
            height: 20,
            constraints: BoxConstraints(
              minWidth: _kKeybindSymbols.contains(key) ? 22 : 20,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 5),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              key.toUpperCase(),
              style: context.textStyles.smallText.copyWith(
                color: foreground,
                fontSize: _kKeybindSymbols.contains(key) ? 13 : 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
                height: 1,
              ),
            ),
          ),
      ],
    );
  }
}

const Set<String> _kKeybindSymbols = <String>{
  '⌃',
  '⌘',
  '⇧',
  '⌥',
  '↑',
  '↓',
  '←',
  '→',
  '↵',
  '⏎',
  '⌫',
  '⎋',
  '⇥',
};

@FluxerWidgetPreview(name: 'Default', group: 'FluxerKeybindHint')
Widget fluxerKeybindHintPreview() {
  return const FluxerKeybindHint(keys: <String>['⌘', 'K']);
}
