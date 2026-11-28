import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/cheatsheet_style.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/material_ui.dart';

class KeybindCheatsheetChipGroups extends StatelessWidget {
  const KeybindCheatsheetChipGroups({required this.groups, super.key});

  final List<List<String>> groups;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: kKeybindCheatsheetChipGroupGap,
      runSpacing: kKeybindCheatsheetChipGroupGap,
      children: <Widget>[
        for (final List<String> group in groups)
          FluxerKeybindHint(
            keys: group,
            style: FluxerKeybindHintStyle.cheatsheet,
          ),
      ],
    );
  }
}
