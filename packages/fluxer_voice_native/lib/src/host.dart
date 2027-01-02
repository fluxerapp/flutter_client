import 'dart:async';
import 'dart:io';

import 'package:fluxer_voice_native/src/host_api.g.dart';
import 'package:fluxer_voice_native/src/screen_picker_api.g.dart';

export 'package:fluxer_voice_native/src/host_api.g.dart'
    show CaptureSettings, VideoSnapshot;

abstract interface class EngineHostListener {
  void onViewSize(int viewId, int width, int height);

  void onCaptureEnded(int connection);

  void onAudioActive({required bool active});

  void onCaptureStalled(int connection);

  void onCaptureLocked(int connection);

  void onCaptureVisible(int connection, {required bool visible});

  void onMicrophoneSession(int session);
}

abstract interface class EngineHost {
  void setListener(EngineHostListener? listener);

  Future<bool> prepare();

  Future<void> attach(int engine);

  Future<void> detach();

  bool get hasAudioSession;

  Future<bool> startAudio({required bool speaker});

  Future<void> stopAudio();

  Future<int> createView(int connection, String sessionId);

  Future<void> disposeView(int viewId);

  Future<void> startTrack(
    int connection,
    String trackId,
    CaptureSettings settings,
  );

  Future<bool> capturesScreen();

  Future<bool> requestScreen();

  Future<void> startScreen(int connection, CaptureSettings settings);

  Future<void> updateCapture(int connection, CaptureSettings settings);

  Future<void> moveCapture(int from, int to);

  Future<void> stopCapture(int connection);

  Future<VideoSnapshot?> snapshotScreen(
    int connection, {
    required int maxLongEdge,
  });
}

class NativeHost implements EngineHost, EngineFlutterApi {
  NativeHost() {
    EngineFlutterApi.setUp(this);
  }

  final EngineHostApi _api = EngineHostApi();
  EngineHostListener? _listener;

  @override
  void setListener(EngineHostListener? listener) => _listener = listener;

  @override
  Future<bool> prepare() => _api.prepare();

  @override
  Future<void> attach(int engine) => _api.attach(engine);

  @override
  Future<void> detach() => _api.detach();

  @override
  bool get hasAudioSession => Platform.isIOS;

  @override
  Future<bool> startAudio({required bool speaker}) => _api.startAudio(speaker);

  @override
  Future<void> stopAudio() => _api.stopAudio();

  @override
  Future<int> createView(int connection, String sessionId) =>
      _api.createView(connection, sessionId);

  @override
  Future<void> disposeView(int viewId) => _api.disposeView(viewId);

  @override
  Future<void> startTrack(
    int connection,
    String trackId,
    CaptureSettings settings,
  ) => _api.startTrack(connection, trackId, settings);

  @override
  Future<bool> capturesScreen() async =>
      Platform.isAndroid ||
      (Platform.isIOS && await ScreenPickerHostApi().isSupported());

  @override
  Future<bool> requestScreen() => _api.requestScreen();

  @override
  Future<void> startScreen(int connection, CaptureSettings settings) =>
      _api.startScreen(connection, settings);

  @override
  Future<void> updateCapture(int connection, CaptureSettings settings) =>
      _api.updateCapture(connection, settings);

  @override
  Future<void> moveCapture(int from, int to) => _api.moveCapture(from, to);

  @override
  Future<void> stopCapture(int connection) => _api.stopCapture(connection);

  @override
  Future<VideoSnapshot?> snapshotScreen(
    int connection, {
    required int maxLongEdge,
  }) => _api.snapshotScreen(connection, maxLongEdge);

  @override
  void onViewSize(int viewId, int width, int height) =>
      _listener?.onViewSize(viewId, width, height);

  @override
  void onCaptureEnded(int connection) => _listener?.onCaptureEnded(connection);

  @override
  void onAudioActive(bool active) => _listener?.onAudioActive(active: active);

  @override
  void onCaptureStalled(int connection) =>
      _listener?.onCaptureStalled(connection);

  @override
  void onCaptureLocked(int connection) =>
      _listener?.onCaptureLocked(connection);

  @override
  void onCaptureVisible(int connection, bool visible) =>
      _listener?.onCaptureVisible(connection, visible: visible);

  @override
  void onMicrophoneSession(int session) =>
      _listener?.onMicrophoneSession(session);
}
