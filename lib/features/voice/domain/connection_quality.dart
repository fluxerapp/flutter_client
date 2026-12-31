import 'dart:math' as math;

import 'package:flutter/foundation.dart';

const int _kBaselineSamples = 30;
const int _kSmoothedSamples = 5;
const List<(double, int)> _kLossLevels = <(double, int)>[
  (10, 1),
  (5, 2),
  (2, 3),
];
const List<(int, int)> _kDelayLevels = <(int, int)>[
  (300, 1),
  (160, 2),
  (70, 3),
];

const int kBestConnectionLevel = 4;

enum ConnectionQualityCause { latency, loss }

@immutable
class ConnectionQuality {
  const ConnectionQuality({
    required this.level,
    required this.pingMs,
    this.cause,
    this.lossPercent,
  });

  static ConnectionQuality? measure({
    required int? latencyMs,
    required List<int> history,
    required double? lossPercent,
  }) {
    if (latencyMs == null) {
      return null;
    }
    final int delay = math.max(
      0,
      latencyMs - (_median(_last(history, _kBaselineSamples)) ?? latencyMs),
    );
    final int fromLatency = _level(_kDelayLevels, delay);
    final int fromLoss = _level(_kLossLevels, lossPercent ?? 0);
    final int level = math.min(fromLatency, fromLoss);
    final ConnectionQualityCause? cause = level == kBestConnectionLevel
        ? null
        : fromLoss <= fromLatency
        ? ConnectionQualityCause.loss
        : ConnectionQualityCause.latency;
    return ConnectionQuality(
      level: level,
      cause: cause,
      pingMs: cause == ConnectionQualityCause.latency
          ? latencyMs
          : _median(_last(history, _kSmoothedSamples)) ?? latencyMs,
      lossPercent: lossPercent,
    );
  }

  final int level;
  final ConnectionQualityCause? cause;
  final int pingMs;
  final double? lossPercent;

  bool get isLossy => level <= 2 && cause == ConnectionQualityCause.loss;

  bool get isSlow => level <= 2 && cause == ConnectionQualityCause.latency;

  static int _level(List<(num, int)> floors, num value) =>
      floors.where(((num, int) floor) => value >= floor.$1).firstOrNull?.$2 ??
      kBestConnectionLevel;

  static Iterable<int> _last(List<int> history, int count) => history
      .skip(math.max(0, history.length - count))
      .where((int sample) => sample > 0);

  static int? _median(Iterable<int> samples) {
    final List<int> sorted = samples.toList()..sort();
    if (sorted.isEmpty) {
      return null;
    }
    final int middle = sorted.length ~/ 2;
    return sorted.length.isOdd
        ? sorted[middle]
        : ((sorted[middle - 1] + sorted[middle]) / 2).round();
  }

  @override
  bool operator ==(Object other) =>
      other is ConnectionQuality &&
      other.level == level &&
      other.cause == cause &&
      other.pingMs == pingMs &&
      other.lossPercent == lossPercent;

  @override
  int get hashCode => Object.hash(level, cause, pingMs, lossPercent);
}
