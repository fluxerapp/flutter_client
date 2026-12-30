import 'dart:math' as math;

const int kPingGraphSamples = 30;
const double _kHeadroom = 1.15;
const int _kStep = 1000;
const List<int> _kScales = <int>[
  100,
  150,
  200,
  300,
  400,
  500,
  600,
  800,
  1000,
  1500,
  2000,
  3000,
  5000,
];

int pingScale(List<int> samples) {
  final double peak = samples.fold(0, math.max) * _kHeadroom;
  return _kScales.where((int scale) => scale >= peak).firstOrNull ??
      (peak / _kStep).ceil() * _kStep;
}
