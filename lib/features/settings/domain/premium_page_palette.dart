import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

@immutable
class PremiumPagePalette {
  const PremiumPagePalette({
    required this.indigo0,
    required this.indigo1,
    required this.indigo2,
    required this.indigo3,
    required this.indigo8,
    required this.indigo9,
    required this.indigo10,
    required this.indigo12,
    required this.indigo13,
    required this.indigo15,
  });

  factory PremiumPagePalette.fromHex(String? hex) {
    final Color? base = _parseHex(hex);
    if (base == null) {
      return standard;
    }
    final HSLColor hsl = HSLColor.fromColor(base);
    Color match(Color stop) =>
        _matchLuminance(hsl.hue, hsl.saturation, _luminance(stop));
    return PremiumPagePalette(
      indigo0: match(standard.indigo0),
      indigo1: match(standard.indigo1),
      indigo2: match(standard.indigo2),
      indigo3: match(standard.indigo3),
      indigo8: match(standard.indigo8),
      indigo9: match(standard.indigo9),
      indigo10: match(standard.indigo10),
      indigo12: match(standard.indigo12),
      indigo13: match(standard.indigo13),
      indigo15: match(standard.indigo15),
    );
  }

  static const PremiumPagePalette standard = PremiumPagePalette(
    indigo0: Color(0xFFFFFFFF),
    indigo1: Color(0xFFE3E2FF),
    indigo2: Color(0xFFC9C7FF),
    indigo3: Color(0xFFB0ADFF),
    indigo8: Color(0xFF5352DF),
    indigo9: Color(0xFF4641D9),
    indigo10: Color(0xFF3D38C6),
    indigo12: Color(0xFF2E29A4),
    indigo13: Color(0xFF282394),
    indigo15: Color(0xFF1F1B76),
  );

  static const double _kMidLuminance = 0.18;

  final Color indigo0;
  final Color indigo1;
  final Color indigo2;
  final Color indigo3;
  final Color indigo8;
  final Color indigo9;
  final Color indigo10;
  final Color indigo12;
  final Color indigo13;
  final Color indigo15;

  Color icon(Brightness brightness) =>
      brightness == Brightness.light ? indigo9 : indigo3;

  Color bandTop(Brightness brightness) =>
      brightness == Brightness.light ? indigo9 : indigo10;

  Color bandBottom(Brightness brightness) =>
      brightness == Brightness.light ? indigo13 : indigo15;

  Color get bandStars => indigo2;

  Color get bandInk => indigo0;

  Color get bandInkMuted => indigo1;

  Color get buttonFace => indigo9;

  Color get buttonHover => indigo8;

  Color get buttonLedge => indigo12;

  Color get buttonInk => indigo0;

  static Color? _parseHex(String? hex) {
    final String? value = hex?.trim();
    if (value == null || !RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(value)) {
      return null;
    }
    return Color(0xFF000000 | int.parse(value.substring(1), radix: 16));
  }

  static double _luminance(Color color) {
    double linear(double channel) {
      final double value = (channel * 255).round() / 255;
      return value <= 0.04045
          ? value / 12.92
          : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
    }

    return 0.2126 * linear(color.r) +
        0.7152 * linear(color.g) +
        0.0722 * linear(color.b);
  }

  static Color _matchLuminance(double hue, double saturation, double target) {
    double low = 0;
    double high = 1;
    for (int step = 0; step < 32; step++) {
      final double middle = (low + high) / 2;
      final Color candidate = HSLColor.fromAHSL(
        1,
        hue,
        saturation,
        middle,
      ).toColor();
      if (_luminance(candidate) < target) {
        low = middle;
      } else {
        high = middle;
      }
    }
    return HSLColor.fromAHSL(
      1,
      hue,
      saturation,
      target >= _kMidLuminance ? high : low,
    ).toColor();
  }

  @override
  bool operator ==(Object other) {
    return other is PremiumPagePalette &&
        other.indigo0 == indigo0 &&
        other.indigo1 == indigo1 &&
        other.indigo2 == indigo2 &&
        other.indigo3 == indigo3 &&
        other.indigo8 == indigo8 &&
        other.indigo9 == indigo9 &&
        other.indigo10 == indigo10 &&
        other.indigo12 == indigo12 &&
        other.indigo13 == indigo13 &&
        other.indigo15 == indigo15;
  }

  @override
  int get hashCode => Object.hash(
    indigo0,
    indigo1,
    indigo2,
    indigo3,
    indigo8,
    indigo9,
    indigo10,
    indigo12,
    indigo13,
    indigo15,
  );
}
