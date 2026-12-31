import 'package:flutter/foundation.dart';

@immutable
class DiskImageCacheLimits {
  const DiskImageCacheLimits({
    this.maxBytes = kAutomaticBytes,
    this.maxIdleDays = kDefaultIdleDays,
  });

  static const int kAutomaticBytes = 0;
  static const int kDefaultIdleDays = 30;

  final int maxBytes;
  final int maxIdleDays;

  bool get isAutomatic => maxBytes <= kAutomaticBytes;

  @override
  bool operator ==(Object other) =>
      other is DiskImageCacheLimits &&
      other.maxBytes == maxBytes &&
      other.maxIdleDays == maxIdleDays;

  @override
  int get hashCode => Object.hash(maxBytes, maxIdleDays);
}
