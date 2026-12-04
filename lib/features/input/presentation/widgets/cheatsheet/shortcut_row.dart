import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/cheatsheet_style.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/chip_groups.dart';
import 'package:fluxer_app/material_ui.dart';

class KeybindCheatsheetRow extends StatelessWidget {
  const KeybindCheatsheetRow({required this.row, super.key});

  final KeybindCheatsheetRowData row;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: kKeybindCheatsheetRowMinHeight,
        ),
        child: Padding(
          padding: kKeybindCheatsheetRowPadding,
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  row.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: keybindCheatsheetLabelStyle(context),
                ),
              ),
              const SizedBox(width: kKeybindCheatsheetRowGap),
              Flexible(child: KeybindCheatsheetChipGroups(groups: row.groups)),
            ],
          ),
        ),
      ),
    );
  }
}
