import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/host_api.g.dart',
    dartPackageName: 'fluxer_voice_native',
    kotlinOut: 'android/src/main/kotlin/com/fluxer/voice/engine/HostApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.fluxer.voice.engine'),
    swiftOut:
        'darwin/fluxer_voice_native/Sources/fluxer_voice_native/HostApi.g.swift',
    cppHeaderOut: 'windows/host_api.g.h',
    cppSourceOut: 'windows/host_api.g.cpp',
    cppOptions: CppOptions(namespace: 'fluxer_voice_native'),
    gobjectHeaderOut: 'linux/host_api.g.h',
    gobjectSourceOut: 'linux/host_api.g.cc',
    gobjectOptions: GObjectOptions(module: 'FluxerVoiceNative'),
  ),
)
class CaptureSettings {
  CaptureSettings({
    required this.maxLongEdge,
    required this.maxFramerate,
    required this.bitrate,
    required this.shareAudio,
    required this.screen,
    this.audioTrackId,
  });

  int maxLongEdge;
  int maxFramerate;
  int bitrate;
  bool shareAudio;
  bool screen;
  String? audioTrackId;
}

class VideoSnapshot {
  VideoSnapshot({
    required this.width,
    required this.height,
    required this.rotation,
    required this.pixels,
  });

  int width;
  int height;
  int rotation;
  Uint8List pixels;
}

class VideoCodecSupport {
  VideoCodecSupport({
    required this.codec,
    required this.hardwareEncoder,
    required this.softwareEncoder,
    required this.hardwareDecoder,
    required this.softwareDecoder,
  });

  int codec;
  bool hardwareEncoder;
  bool softwareEncoder;
  bool hardwareDecoder;
  bool softwareDecoder;
}

@HostApi()
abstract class EngineHostApi {
  bool prepare();

  @async
  List<VideoCodecSupport> videoCodecs();

  void attach(int engine);

  void detach();

  @async
  bool startAudio(bool speaker);

  @async
  void stopAudio();

  int createView(int connection, String sessionId);

  void disposeView(int viewId);

  void startTrack(int connection, String trackId, CaptureSettings settings);

  @async
  bool requestScreen();

  void startScreen(int connection, CaptureSettings settings);

  void updateCapture(int connection, CaptureSettings settings);

  void moveCapture(int from, int to);

  void stopCapture(int connection);

  @async
  VideoSnapshot? snapshotTrack(String trackId, int maxLongEdge);

  @async
  VideoSnapshot? snapshotScreen(int connection, int maxLongEdge);
}

@FlutterApi()
abstract class EngineFlutterApi {
  void onViewSize(int viewId, int width, int height);

  void onCaptureEnded(int connection);

  void onAudioActive(bool active);

  void onCaptureStalled(int connection);

  void onCaptureLocked(int connection);

  void onCaptureVisible(int connection, bool visible);

  void onMicrophoneSession(int session);
}
