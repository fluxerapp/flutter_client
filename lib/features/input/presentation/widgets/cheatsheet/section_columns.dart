import 'dart:math' as math;

import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/cheatsheet_style.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/section_card.dart';
import 'package:fluxer_app/material_ui.dart';

class KeybindCheatsheetSectionColumns extends StatelessWidget {
  const KeybindCheatsheetSectionColumns({required this.sections, super.key});

  final List<KeybindCheatsheetSectionData> sections;

  static double _estimatedHeight(KeybindCheatsheetSectionData section) =>
      keybindCheatsheetSectionHeight(section.rows.length);

  List<List<KeybindCheatsheetSectionData>> _balance(int columnCount) {
    final double total = sections.fold<double>(
      0,
      (double sum, KeybindCheatsheetSectionData s) => sum + _estimatedHeight(s),
    );
    final double target = total / columnCount;
    final List<List<KeybindCheatsheetSectionData>> columns =
        <List<KeybindCheatsheetSectionData>>[<KeybindCheatsheetSectionData>[]];
    double filled = 0;
    for (int i = 0; i < sections.length; i++) {
      final KeybindCheatsheetSectionData section = sections[i];
      final double height = _estimatedHeight(section);
      final int remainingSections = sections.length - i;
      final int remainingColumns = columnCount - columns.length;
      final bool overflow = filled > 0 && filled + height / 2 > target;
      if (columns.length < columnCount &&
          (overflow || remainingSections <= remainingColumns)) {
        columns.add(<KeybindCheatsheetSectionData>[]);
        filled = 0;
      }
      columns.last.add(section);
      filled += height;
    }
    return columns;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth - kKeybindCheatsheetPadding * 2;
        final int columnCount = math.max(
          1,
          math.min(
            sections.length,
            ((width + kKeybindCheatsheetColumnGap) /
                    (kKeybindCheatsheetColumnWidth +
                        kKeybindCheatsheetColumnGap))
                .floor(),
          ),
        );
        final List<List<KeybindCheatsheetSectionData>> columns = _balance(
          columnCount,
        );
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            kKeybindCheatsheetPadding,
            0,
            kKeybindCheatsheetPadding,
            kKeybindCheatsheetPadding,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int c = 0; c < columnCount; c++) ...<Widget>[
                if (c > 0) const SizedBox(width: kKeybindCheatsheetColumnGap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      if (c < columns.length)
                        for (int i = 0; i < columns[c].length; i++) ...<Widget>[
                          if (i > 0)
                            const SizedBox(height: kKeybindCheatsheetColumnGap),
                          KeybindCheatsheetSectionCard(section: columns[c][i]),
                        ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
