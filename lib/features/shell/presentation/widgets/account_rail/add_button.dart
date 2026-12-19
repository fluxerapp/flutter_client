import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_item.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountRailAddButton extends StatelessWidget {
  const AccountRailAddButton({
    required this.tone,
    required this.onTap,
    required this.onHint,
    super.key,
  });

  static const double _kSize = 36;

  final AccountRailTone tone;
  final VoidCallback onTap;
  final void Function(BuildContext context, {required bool visible}) onHint;

  @override
  Widget build(BuildContext context) => FluxerRovingFocusItem(
    child: FluxerTappable(
      onTap: onTap,
      semanticLabel: FluxerLocalizations.of(context).accountAdd,
      excludeChildSemantics: true,
      container: true,
      focusRingRadius: BorderRadius.circular(_kSize / 2),
      onHoverChange: (bool hovered) => onHint(context, visible: hovered),
      onFocusChange: (bool focused) => onHint(context, visible: focused),
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        width: _kSize,
        height: _kSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: tone.hover),
        child: PhosphorIcon(
          PhosphorIconsBold.plus,
          size: 18,
          color: states.contains(WidgetState.hovered) ? tone.text : tone.muted,
        ),
      ),
    ),
  );
}
