import 'package:flutter/painting.dart';

Color generateTone({
  required double hue,
  required double saturation,
  required double lightness,
  double opacity = 1.0,
}) {
  return HSLColor.fromAHSL(
    opacity.clamp(0.0, 1.0),
    hue % 360,
    (saturation / 100).clamp(0.0, 1.0),
    (lightness / 100).clamp(0.0, 1.0),
  ).toColor();
}
