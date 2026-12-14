import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchFieldColors {
  const HeaderSearchFieldColors({
    required this.border,
    required this.borderFocused,
    required this.background,
    required this.icon,
    required this.text,
    required this.placeholder,
    required this.badgeBackground,
    required this.badgeBorder,
    required this.badgeIcon,
    required this.clear,
    required this.clearHoverBackground,
    required this.clearHover,
  });

  factory HeaderSearchFieldColors.of(
    BuildContext context, {
    required bool highContrast,
  }) {
    if (highContrast) {
      return _kHighContrast;
    }
    return HeaderSearchFieldColors(
      border: context.colors.backgroundModifierAccent,
      borderFocused: context.colors.backgroundModifierAccentFocus,
      background: context.colors.backgroundTextarea,
      icon: context.colors.textTertiary,
      text: context.colors.textPrimary,
      placeholder: context.colors.textTertiary,
      badgeBackground: context.colors.backgroundSecondary,
      badgeBorder: context.colors.backgroundModifierAccent,
      badgeIcon: context.colors.textPrimaryMuted,
      clear: context.colors.textTertiary,
      clearHoverBackground: context.colors.backgroundModifierHover,
      clearHover: context.colors.textPrimary,
    );
  }

  static const HeaderSearchFieldColors _kHighContrast = HeaderSearchFieldColors(
    border: Color(0x73FFFFFF),
    borderFocused: Color(0xB8FFFFFF),
    background: Color(0x0FFFFFFF),
    icon: Colors.white,
    text: Colors.white,
    placeholder: Color(0xE6FFFFFF),
    badgeBackground: Color(0x29FFFFFF),
    badgeBorder: Color(0x6BFFFFFF),
    badgeIcon: Colors.white,
    clear: Colors.white,
    clearHoverBackground: Color(0x33FFFFFF),
    clearHover: Colors.white,
  );

  final Color border;
  final Color borderFocused;
  final Color background;
  final Color icon;
  final Color text;
  final Color placeholder;
  final Color badgeBackground;
  final Color badgeBorder;
  final Color badgeIcon;
  final Color clear;
  final Color clearHoverBackground;
  final Color clearHover;
}
