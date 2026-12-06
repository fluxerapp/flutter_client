import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/cheatsheet_style.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/shortcut_row.dart';
import 'package:fluxer_app/material_ui.dart';

class KeybindCheatsheetSectionCard extends StatelessWidget {
  const KeybindCheatsheetSectionCard({required this.section, super.key});

  final KeybindCheatsheetSectionData section;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderSide divider = BorderSide(
      color: colors.backgroundModifierAccent,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondaryAlt,
        borderRadius: context.layout.radiusMd,
        border: Border.fromBorderSide(divider),
      ),
      child: ClipRRect(
        borderRadius: context.layout.radiusMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DecoratedBox(
              decoration: BoxDecoration(border: Border(bottom: divider)),
              child: Padding(
                padding: kKeybindCheatsheetTitlePadding,
                child: Semantics(
                  header: true,
                  child: Text(
                    section.title,
                    style: keybindCheatsheetTitleStyle(context),
                  ),
                ),
              ),
            ),
            for (int i = 0; i < section.rows.length; i++)
              DecoratedBox(
                decoration: BoxDecoration(
                  border: i < section.rows.length - 1
                      ? Border(bottom: divider)
                      : null,
                ),
                child: KeybindCheatsheetRow(row: section.rows[i]),
              ),
          ],
        ),
      ),
    );
  }
}
