import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_circle_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerPaginationPageInput extends StatelessWidget {
  const FluxerPaginationPageInput({
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.hintText,
    required this.fontSize,
    required this.onSubmitted,
    super.key,
  });

  static const double _kWidth = 56;

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final String hintText;
  final double fontSize;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(FluxerPaginationCircleButton.kSize),
      borderSide: BorderSide(color: context.colors.backgroundModifierAccent),
    );
    return SizedBox(
      width: _kWidth,
      height: FluxerPaginationCircleButton.kSize,
      child: Semantics(
        label: FluxerLocalizations.of(context).uiPaginationPageInputLabel,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          keyboardType: TextInputType.number,
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly,
          ],
          textAlign: TextAlign.center,
          textInputAction: TextInputAction.go,
          onSubmitted: onSubmitted,
          style: context.textStyles.bodySmall.copyWith(
            fontSize: fontSize,
            color: context.colors.textPrimary,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: context.colors.backgroundTertiary,
            hintText: hintText,
            hintStyle: context.textStyles.bodySmall.copyWith(
              fontSize: fontSize,
              color: context.colors.textPrimaryMuted,
            ),
            contentPadding: EdgeInsets.zero,
            border: border,
            enabledBorder: border,
          ),
        ),
      ),
    );
  }
}
