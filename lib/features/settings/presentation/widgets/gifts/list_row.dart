import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

FluxerButtonSize giftRowButtonSize(BuildContext context) {
  return usesDesktopPointerUi(context)
      ? FluxerButtonSize.compact
      : FluxerButtonSize.small;
}

class GiftListRow extends StatelessWidget {
  const GiftListRow({
    required this.title,
    this.claimed = false,
    this.aside,
    this.meta = const <String>[],
    this.focused = false,
    this.actions = const <Widget>[],
    super.key,
  });

  static const double _kMinHeight = 52;
  static const double _kIconSize = 32;
  static const double _kIconGlyphSize = 16;
  static const double _kFocusBarWidth = 3;
  static const double _kStackBelowWidth = 320;

  final String title;
  final bool claimed;
  final String? aside;
  final List<String> meta;
  final bool focused;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle metaStyle = textStyles.bodySmall.copyWith(
      fontSize: 13,
      height: 20 / 13,
      color: colors.textPrimaryMuted,
    );
    final Widget info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: layout.s2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            Text(
              title,
              style: textStyles.bodySmall.copyWith(
                fontSize: 14,
                height: 20 / 14,
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
            if (aside != null)
              Text(
                aside!,
                style: metaStyle.copyWith(
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
          ],
        ),
        for (final String line in meta) Text(line, style: metaStyle),
      ],
    );
    final Widget icon = Container(
      width: _kIconSize,
      height: _kIconSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: claimed ? colors.backgroundTertiary : null,
        gradient: claimed
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  colors.brandPrimary,
                  Color.lerp(colors.brandPrimary, Colors.black, 0.25)!,
                ],
              ),
      ),
      child: Center(
        child: PhosphorIcon(
          PhosphorIconsFill.gift,
          size: _kIconGlyphSize,
          color: claimed ? colors.textTertiary : colors.textOnBrandPrimary,
        ),
      ),
    );
    final Widget actionRow = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: layout.s2,
      children: actions,
    );
    return AnimatedContainer(
      duration: context.motion.normal,
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      padding: EdgeInsets.symmetric(horizontal: layout.s3, vertical: layout.s2),
      color: focused ? colors.backgroundModifierSelected : Colors.transparent,
      foregroundDecoration: focused
          ? BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: colors.brandPrimary,
                  width: _kFocusBarWidth,
                ),
              ),
            )
          : null,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool stack =
              actions.isNotEmpty && constraints.maxWidth < _kStackBelowWidth;
          final Widget head = Row(
            spacing: layout.s3,
            children: <Widget>[
              icon,
              Expanded(child: info),
              if (actions.isNotEmpty && !stack) actionRow,
            ],
          );
          if (!stack) {
            return head;
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            spacing: layout.s2,
            children: <Widget>[head, actionRow],
          );
        },
      ),
    );
  }
}
