import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/utils/tab_group_labels.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class TabGroupColorPicker extends StatefulWidget {
  const TabGroupColorPicker({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final TabGroupColor value;
  final ValueChanged<TabGroupColor> onChanged;

  @override
  State<TabGroupColorPicker> createState() => _TabGroupColorPickerState();
}

class _TabGroupColorPickerState extends State<TabGroupColorPicker> {
  static const double _kSwatch = 28;
  static const double _kTouchTarget = 44;
  static const double _kCheck = 14;
  static const Color _kCheckColor = Color(0xFF16151A);

  final Map<TabGroupColor, FocusNode> _nodes = <TabGroupColor, FocusNode>{
    for (final TabGroupColor color in TabGroupColor.values)
      color: FocusNode(debugLabel: 'TabGroupColor.${color.name}'),
  };

  @override
  void dispose() {
    for (final FocusNode node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _onKey(KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final int forward = Directionality.of(context) == TextDirection.rtl
        ? -1
        : 1;
    const List<TabGroupColor> colors = TabGroupColor.values;
    final int? target = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowRight => widget.value.index + forward,
      LogicalKeyboardKey.arrowLeft => widget.value.index - forward,
      LogicalKeyboardKey.arrowDown => widget.value.index + 1,
      LogicalKeyboardKey.arrowUp => widget.value.index - 1,
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => colors.length - 1,
      _ => null,
    };
    if (target == null) {
      return KeyEventResult.ignored;
    }
    final TabGroupColor next = colors[target % colors.length];
    _nodes[next]!.requestFocus();
    widget.onChanged(next);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool pointer = usesDesktopPointerUi(context);
    final double target = pointer ? _kSwatch : _kTouchTarget;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: <Widget>[
        ExcludeSemantics(
          child: Text(
            l10n.tabsGroupColor,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textPrimary,
              fontSize: 14,
              height: 20 / 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Semantics(
          container: true,
          explicitChildNodes: true,
          label: l10n.tabsGroupColor,
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: (_, KeyEvent event) => _onKey(event),
            child: Wrap(
              spacing: pointer ? 8 : 0,
              runSpacing: pointer ? 8 : 0,
              children: <Widget>[
                for (final TabGroupColor color in TabGroupColor.values)
                  FluxerTappable(
                    focusNode: _nodes[color]!
                      ..skipTraversal = color != widget.value,
                    onTap: () => widget.onChanged(color),
                    checked: color == widget.value,
                    inMutuallyExclusiveGroup: true,
                    button: false,
                    container: true,
                    semanticLabel: tabGroupColorLabel(color, l10n),
                    focusRingRadius: BorderRadius.circular(target / 2),
                    focusRingOutset: 2,
                    builder: (_, _) => SizedBox.square(
                      dimension: target,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Container(
                          width: _kSwatch,
                          height: _kSwatch,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: color.color,
                          ),
                          alignment: Alignment.center,
                          child: color == widget.value
                              ? const PhosphorIcon(
                                  PhosphorIconsBold.check,
                                  size: _kCheck,
                                  color: _kCheckColor,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
