import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_input_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/material_ui.dart';

TextStyle _composerInputHintStyle(
  BuildContext context, {
  required bool enabled,
}) {
  final TextStyle base = context.textStyles.inputHint;
  final double fontSize = base.fontSize ?? 16;
  return base.copyWith(
    color: enabled
        ? context.colors.textTertiaryMuted
        : context.colors.textTertiary,
    fontSize: enabled ? fontSize : fontSize * 0.875,
    overflow: TextOverflow.ellipsis,
  );
}

InputDecoration composerDesktopInputDecoration({
  required BuildContext context,
  required String hintText,
  required bool enabled,
  required bool touchPrimary,
}) {
  return InputDecoration(
    hintText: hintText,
    hintMaxLines: 1,
    hintStyle: _composerInputHintStyle(context, enabled: enabled),
    hintFadeDuration: context.motion.panel,
    filled: false,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(
      vertical: touchPrimary
          ? 2
          : math.max(
              0,
              (WideComposerLayout.actionButtonExtent -
                      composerLineHeight(context)) /
                  2,
            ),
    ),
    isDense: true,
    visualDensity: VisualDensity.standard,
  );
}

InputDecoration mobileComposerInputDecoration({
  required BuildContext context,
  required String hintText,
  required bool enabled,
}) {
  return InputDecoration(
    hintText: hintText,
    hintMaxLines: 1,
    hintStyle: _composerInputHintStyle(context, enabled: enabled),
    hintFadeDuration: Duration.zero,
    filled: false,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: MobileComposerLayout.textInsetX,
      vertical: MobileComposerLayout.textInsetY,
    ),
    isDense: true,
  );
}
