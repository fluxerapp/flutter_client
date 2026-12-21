import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/material_ui.dart';

enum AccountRailTone {
  dark(
    titlebar: Color(0xFF1A181E),
    background: Color(0xFF121116),
    hover: Color(0x0FFFFFFF),
    text: Color(0xFFF2F2F4),
    muted: Color(0xFFA8A6AE),
    badge: Color(0xFF3A3842),
    voice: Color(0xFF7FCF9A),
    stopped: Color(0xFFF2D39B),
    accent: Color(0xFFB0ADFF),
    avatar: Color(0xFF2E2C36),
    hint: Color(0xFF2A2832),
  ),
  light(
    titlebar: Color(0xFFEBECEF),
    background: Color(0xFFDCDEE3),
    hover: Color(0x0F000000),
    text: Color(0xFF1A181E),
    muted: Color(0xFF55535C),
    badge: Color(0xFFFFFFFF),
    voice: Color(0xFF23784A),
    stopped: Color(0xFFA8741F),
    accent: Color(0xFF4641D9),
    avatar: Color(0xFFC7C9D0),
    hint: Color(0xFFFFFFFF),
  ),
  coal(
    titlebar: Color(0xFF020203),
    background: Color(0xFF000000),
    hover: Color(0x12FFFFFF),
    text: Color(0xFFF2F2F4),
    muted: Color(0xFFA8A6AE),
    badge: Color(0xFF2A2930),
    voice: Color(0xFF7FCF9A),
    stopped: Color(0xFFF2D39B),
    accent: Color(0xFFB0ADFF),
    avatar: Color(0xFF1F1E24),
    hint: Color(0xFF2A2832),
  ),
  darkLegacy(
    titlebar: Color(0xFF191B20),
    background: Color(0xFF121317),
    hover: Color(0x0FFFFFFF),
    text: Color(0xFFF2F3F5),
    muted: Color(0xFFA9ADB6),
    badge: Color(0xFF3A3C43),
    voice: Color(0xFF7FCF9A),
    stopped: Color(0xFFF2D39B),
    accent: Color(0xFFB0ADFF),
    avatar: Color(0xFF2B2D33),
    hint: Color(0xFF2B2D33),
  );

  const AccountRailTone({
    required this.titlebar,
    required this.background,
    required this.hover,
    required this.text,
    required this.muted,
    required this.badge,
    required this.voice,
    required this.stopped,
    required this.accent,
    required this.avatar,
    required this.hint,
  });

  factory AccountRailTone.of(BuildContext context, FluxerThemeMode mode) =>
      switch (mode) {
        FluxerThemeMode.coal => coal,
        FluxerThemeMode.darkLegacy => darkLegacy,
        FluxerThemeMode.light => light,
        FluxerThemeMode.dark => dark,
        FluxerThemeMode.system =>
          Theme.of(context).brightness == Brightness.light ? light : dark,
      };

  final Color titlebar;
  final Color background;
  final Color hover;
  final Color text;
  final Color muted;
  final Color badge;
  final Color voice;
  final Color stopped;
  final Color accent;
  final Color avatar;
  final Color hint;
}
