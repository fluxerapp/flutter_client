import 'package:flutter/foundation.dart';

enum StreamAudio { none, shared, muted }

enum StreamSource { screen, window }

@immutable
class LocalStreams {
  const LocalStreams({
    this.camera = false,
    this.screen = false,
    this.audio = StreamAudio.none,
    this.source = StreamSource.screen,
    this.sourceName,
  });

  final bool camera;
  final bool screen;
  final StreamAudio audio;
  final StreamSource source;
  final String? sourceName;

  bool get isEmpty => !camera && !screen;

  @override
  bool operator ==(Object other) =>
      other is LocalStreams &&
      other.camera == camera &&
      other.screen == screen &&
      other.audio == audio &&
      other.source == source &&
      other.sourceName == sourceName;

  @override
  int get hashCode => Object.hash(camera, screen, audio, source, sourceName);
}
