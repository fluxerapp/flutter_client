import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/video.dart';

const int kFullQuality = 100;
const Duration kWantsDelay = Duration(milliseconds: 100);
const int _kGalleryFramerate = 30;

@immutable
class EngineVideoWant {
  const EngineVideoWant({
    required this.userId,
    required this.sessionId,
    required this.quality,
    this.pixelCount,
    this.maxFramerate,
  });

  final String userId;
  final String sessionId;
  final int quality;
  final int? pixelCount;
  final int? maxFramerate;

  @override
  bool operator ==(Object other) =>
      other is EngineVideoWant &&
      other.userId == userId &&
      other.sessionId == sessionId &&
      other.quality == quality &&
      other.pixelCount == pixelCount &&
      other.maxFramerate == maxFramerate;

  @override
  int get hashCode =>
      Object.hash(userId, sessionId, quality, pixelCount, maxFramerate);

  Map<String, Object?> toJson() => <String, Object?>{
    'user_id': userId,
    'session_id': sessionId,
    'quality': quality,
    'pixel_count': ?pixelCount,
    'max_framerate': ?maxFramerate,
  };
}

EngineVideoWant wantFor(
  EngineVideo? video, {
  required String userId,
  required String sessionId,
  required int quality,
  required bool focused,
}) {
  final EngineViewExtent? extent = quality == 0 ? null : video?.extent.value;
  return EngineVideoWant(
    userId: userId,
    sessionId: sessionId,
    quality: quality,
    pixelCount: extent?.pixels,
    maxFramerate: switch (extent) {
      null || EngineViewExtent(framerate: 0) => null,
      _ when !focused => _kGalleryFramerate,
      final EngineViewExtent shown => shown.framerate,
    },
  );
}
