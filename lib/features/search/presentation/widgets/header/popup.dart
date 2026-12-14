import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/option.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/section_header.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchSuggestionPopup extends StatelessWidget {
  const HeaderSearchSuggestionPopup({
    required this.entries,
    required this.selectedIndex,
    required this.listboxId,
    required this.semanticsLabel,
    required this.touchPrimary,
    required this.maxHeight,
    required this.maxWidth,
    required this.onEntrySelected,
    required this.onEntryHover,
    super.key,
  });

  final List<HeaderSearchSuggestion> entries;
  final int selectedIndex;
  final String listboxId;
  final String semanticsLabel;
  final bool touchPrimary;
  final double maxHeight;
  final double maxWidth;
  final ValueChanged<HeaderSearchSuggestion> onEntrySelected;
  final ValueChanged<int> onEntryHover;

  static const double absoluteMaxHeight = 420;
  static const double absoluteMaxWidth = 480;
  static const double absoluteMinWidth = 280;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }
    final double panelHeight = math.min(maxHeight, absoluteMaxHeight);
    final BorderRadius radius = BorderRadius.circular(12);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundTextarea,
        borderRadius: radius,
        border: Border.all(color: context.colors.backgroundModifierAccent),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x33000000), offset: Offset(0, 2)),
          BoxShadow(
            color: Color(0x47000000),
            offset: Offset(0, 8),
            blurRadius: 24,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: SizedBox(
          width: math.min(maxWidth, absoluteMaxWidth),
          height: panelHeight,
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            identifier: listboxId,
            label: semanticsLabel,
            child: ListView.builder(
              padding: const EdgeInsets.all(4),
              itemCount: entries.length,
              itemBuilder: (BuildContext context, int index) {
                final HeaderSearchSuggestion entry = entries[index];
                if (entry.isSectionHeader) {
                  return HeaderSearchSectionHeader(entry: entry);
                }
                return HeaderSearchSuggestionOption(
                  key: ValueKey<String>('$listboxId-opt-$index'),
                  entry: entry,
                  isSelected: index == selectedIndex,
                  touchPrimary: touchPrimary,
                  onTap: () => onEntrySelected(entry),
                  onHover: () => onEntryHover(index),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
