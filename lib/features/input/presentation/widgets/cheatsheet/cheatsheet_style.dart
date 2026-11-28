import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

const double kKeybindCheatsheetColumnWidth = 288;
const double kKeybindCheatsheetColumnGap = 12;
const double kKeybindCheatsheetPadding = 14;

const EdgeInsets kKeybindCheatsheetTitlePadding = EdgeInsets.symmetric(
  horizontal: 10,
  vertical: 8,
);
const double kKeybindCheatsheetTitleHeight = 33;

const double kKeybindCheatsheetRowMinHeight = 32;
const EdgeInsets kKeybindCheatsheetRowPadding = EdgeInsets.symmetric(
  horizontal: 10,
  vertical: 5,
);
const double kKeybindCheatsheetRowGap = 10;

const double kKeybindCheatsheetChipGroupGap = 4;

double keybindCheatsheetSectionHeight(int rowCount) =>
    kKeybindCheatsheetTitleHeight +
    rowCount * (kKeybindCheatsheetRowMinHeight + 1) +
    kKeybindCheatsheetColumnGap;

TextStyle keybindCheatsheetTitleStyle(BuildContext context) =>
    context.textStyles.smallText.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      color: context.colors.textPrimary,
    );

TextStyle keybindCheatsheetLabelStyle(BuildContext context) =>
    context.textStyles.bodySmall.copyWith(
      fontSize: 13,
      height: 18.4 / 13,
      color: context.colors.textPrimary,
    );
