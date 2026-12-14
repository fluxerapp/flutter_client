import 'dart:math' as math;
import 'dart:ui';

Color fluxerCssColorMix(Color a, Color b, double weightA) {
  final double wB = 1 - weightA;
  final double alpha = a.a * weightA + b.a * wB;
  if (alpha <= 0) {
    return const Color(0x00000000);
  }
  double channel(double ca, double cb) =>
      ((ca * a.a * weightA + cb * b.a * wB) / alpha).clamp(0.0, 1.0);
  return Color.from(
    alpha: alpha.clamp(0.0, 1.0),
    red: channel(a.r, b.r),
    green: channel(a.g, b.g),
    blue: channel(a.b, b.b),
  );
}

Color fluxerCssColorMixOklab(Color a, Color b, double weightA) {
  final double wB = 1 - weightA;
  final double alpha = a.a * weightA + b.a * wB;
  if (alpha <= 0) {
    return const Color(0x00000000);
  }
  final List<double> labA = _srgbToOklab(a);
  final List<double> labB = _srgbToOklab(b);
  final List<double> mixed = <double>[
    for (var i = 0; i < 3; i++)
      (labA[i] * a.a * weightA + labB[i] * b.a * wB) / alpha,
  ];
  final List<double> rgb = _oklabToSrgb(mixed[0], mixed[1], mixed[2]);
  return Color.from(
    alpha: alpha.clamp(0.0, 1.0),
    red: rgb[0].clamp(0.0, 1.0),
    green: rgb[1].clamp(0.0, 1.0),
    blue: rgb[2].clamp(0.0, 1.0),
  );
}

double _srgbToLinear(double c) =>
    c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _linearToSrgb(double c) => c <= 0.0031308
    ? c * 12.92
    : 1.055 * math.pow(c, 1 / 2.4).toDouble() - 0.055;

double _cbrt(double x) =>
    x < 0 ? -math.pow(-x, 1 / 3).toDouble() : math.pow(x, 1 / 3).toDouble();

List<double> _srgbToOklab(Color color) {
  final double r = _srgbToLinear(color.r);
  final double g = _srgbToLinear(color.g);
  final double b = _srgbToLinear(color.b);
  final double l = _cbrt(
    0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b,
  );
  final double m = _cbrt(
    0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b,
  );
  final double s = _cbrt(
    0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b,
  );
  return <double>[
    0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
    1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
    0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s,
  ];
}

List<double> _oklabToSrgb(double lightness, double a, double b) {
  final double l = math
      .pow(lightness + 0.3963377774 * a + 0.2158037573 * b, 3)
      .toDouble();
  final double m = math
      .pow(lightness - 0.1055613458 * a - 0.0638541728 * b, 3)
      .toDouble();
  final double s = math
      .pow(lightness - 0.0894841775 * a - 1.2914855480 * b, 3)
      .toDouble();
  return <double>[
    _linearToSrgb(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s),
    _linearToSrgb(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s),
    _linearToSrgb(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s),
  ];
}
