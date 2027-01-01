import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/theme_variable_mapping.dart';
import 'package:fluxer_app/material_ui.dart';

final RegExp _cssVarReferencePattern = RegExp(
  r'var\(\s*(--[a-zA-Z0-9_-]+)\s*\)',
  caseSensitive: false,
);

Color readThemeColorProperty(FluxerColorTheme theme, String propertyName) {
  return kThemePropertyColorReaders[propertyName]!(theme);
}

String themeColorToCssHex(Color color) {
  String channel(double component) =>
      (component * 255).round().toRadixString(16).padLeft(2, '0');
  final String alpha = channel(color.a);
  return '#${channel(color.r)}${channel(color.g)}${channel(color.b)}'
      '${alpha == 'ff' ? '' : alpha}';
}

int themeColorToPickerInt(Color color) =>
    ((color.r * 255).round() << 16) |
    ((color.g * 255).round() << 8) |
    (color.b * 255).round();

Color themeColorFromPickerInt(int value) => Color.fromARGB(
  255,
  (value >> 16) & 0xFF,
  (value >> 8) & 0xFF,
  value & 0xFF,
);

String resolveCssVariableReferences(
  String value,
  Map<String, String> overrides,
  FluxerColorTheme base,
) {
  return value.replaceAllMapped(_cssVarReferencePattern, (Match match) {
    final String varName = match.group(1)!;
    if (overrides.containsKey(varName)) {
      return overrides[varName]!;
    }
    final String? propertyName = kThemeCssVariableToProperty[varName];
    if (propertyName == null) {
      return match.group(0)!;
    }
    return themeColorToCssHex(readThemeColorProperty(base, propertyName));
  });
}

Map<String, String> resolveCssOverrideValues(
  Map<String, String> rawOverrides,
  FluxerColorTheme base,
) {
  final Map<String, String> resolved = Map<String, String>.from(rawOverrides);
  for (var pass = 0; pass < 8; pass++) {
    var changed = false;
    for (final String key in resolved.keys.toList()) {
      final String next = resolveCssVariableReferences(
        resolved[key]!,
        resolved,
        base,
      );
      if (next != resolved[key]) {
        resolved[key] = next;
        changed = true;
      }
    }
    if (!changed) {
      break;
    }
  }
  return resolved;
}
