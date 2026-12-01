import 'package:flutter/foundation.dart';

@immutable
class StageCounts {
  const StageCounts({
    required this.listenerCount,
    required this.speakerCount,
    required this.requestCount,
    this.videoEnabled,
  });

  static const StageCounts empty = StageCounts(
    listenerCount: 0,
    speakerCount: 0,
    requestCount: 0,
  );

  final int listenerCount;
  final int speakerCount;
  final int requestCount;
  final bool? videoEnabled;

  @override
  bool operator ==(Object other) =>
      other is StageCounts &&
      other.listenerCount == listenerCount &&
      other.speakerCount == speakerCount &&
      other.requestCount == requestCount &&
      other.videoEnabled == videoEnabled;

  @override
  int get hashCode =>
      Object.hash(listenerCount, speakerCount, requestCount, videoEnabled);
}
