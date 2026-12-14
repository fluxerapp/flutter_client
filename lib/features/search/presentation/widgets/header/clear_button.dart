import 'package:fluxer_app/features/search/presentation/widgets/header/field_colors.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/icon_pressable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchClearButton extends StatefulWidget {
  const HeaderSearchClearButton({
    required this.colors,
    required this.onPressed,
    super.key,
  });

  final HeaderSearchFieldColors colors;
  final VoidCallback onPressed;

  @override
  State<HeaderSearchClearButton> createState() =>
      _HeaderSearchClearButtonState();
}

class _HeaderSearchClearButtonState extends State<HeaderSearchClearButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: FluxerLocalizations.of(context).userSettingsSearchClear,
      child: HeaderSearchIconPressable(
        color: _hovered
            ? widget.colors.clearHoverBackground
            : Colors.transparent,
        focusColor: widget.colors.clearHoverBackground,
        onTap: widget.onPressed,
        onHover: (bool hovered) => setState(() => _hovered = hovered),
        child: PhosphorIcon(
          PhosphorIconsBold.x,
          size: 14,
          color: _hovered ? widget.colors.clearHover : widget.colors.clear,
        ),
      ),
    );
  }
}
