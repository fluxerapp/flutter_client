// ignore_for_file: document_ignores, one_member_abstracts

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'fluxer_voice',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut: 'android/src/main/kotlin/com/fluxer/voice/Messages.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.fluxer.voice',
      errorClassName: 'FluxerVoiceError',
    ),
    swiftOut: 'ios/fluxer_voice/Sources/fluxer_voice/Messages.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'FluxerVoiceError'),
  ),
)
enum NativeVoiceRoute { speaker, earpiece, headset, bluetooth }

enum NativeVoiceDeviceKind {
  earpiece,
  speaker,
  wired,
  usb,
  bluetooth,
  bluetoothLe,
  hearingAid,
}

class NativeVoiceDevice {
  NativeVoiceDevice({
    required this.id,
    required this.kind,
    required this.active,
    this.name,
  });

  int id;
  NativeVoiceDeviceKind kind;
  String? name;
  bool active;
}

class NativeVoiceSessionState {
  NativeVoiceSessionState({
    required this.type,
    required this.active,
    required this.route,
    required this.routes,
    required this.devices,
    required this.telecom,
    required this.micSilenced,
    this.activeDeviceId,
    this.inputMismatch,
    this.microphoneMuted,
    this.externalCall,
  });

  String type;
  bool active;
  NativeVoiceRoute route;
  List<NativeVoiceRoute> routes;
  List<NativeVoiceDevice> devices;
  int? activeDeviceId;
  bool telecom;
  bool micSilenced;
  bool? inputMismatch;
  bool? microphoneMuted;
  bool? externalCall;
}

enum NativeTelecomCallStatus { active, inactive, missing }

class NativeVoiceActiveRoute {
  NativeVoiceActiveRoute({required this.route, this.name});

  NativeVoiceRoute route;
  String? name;
}

enum NativePipVideoSourceKind { webRtcTrack, engineVideo }

class NativePipVideoSource {
  NativePipVideoSource({required this.kind, this.trackId});

  NativePipVideoSourceKind kind;
  String? trackId;
}

class NativePipRect {
  NativePipRect({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  double left;
  double top;
  double width;
  double height;
}

enum NativePipActionKind { mute, unmute, deafen, undeafen, disconnect }

class NativePipAction {
  NativePipAction({required this.kind, required this.label});

  NativePipActionKind kind;
  String label;
}

class NativePipConfig {
  NativePipConfig({
    required this.source,
    required this.aspectWidth,
    required this.aspectHeight,
    required this.mirror,
    this.sourceRect,
    this.actions,
  });

  NativePipVideoSource source;
  int aspectWidth;
  int aspectHeight;
  NativePipRect? sourceRect;
  bool mirror;
  List<NativePipAction>? actions;
}

class NativePipEvent {
  NativePipEvent({
    required this.active,
    required this.restoreRequested,
    this.width,
    this.height,
    this.action,
  });

  bool active;
  bool restoreRequested;
  double? width;
  double? height;
  NativePipActionKind? action;
}

@HostApi()
abstract class VoiceAudioSessionHostApi {
  @async
  void acquire(String owner);

  @async
  void release(String owner);

  @async
  void setMicrophoneSession(int? session);

  @async
  void clearMicrophoneMute();

  @async
  void setPreferredRoute(
    NativeVoiceRoute route, {
    required bool explicit,
    int? deviceId,
  });

  @async
  void refreshRoute();

  @async
  NativeVoiceSessionState state();

  @async
  String diagnostics();

  @async
  List<NativeVoiceRoute> availableRoutes();

  @async
  List<NativeVoiceDevice> outputDevices();

  @async
  NativeTelecomCallStatus ensureTelecomCallActive(String callId);
}

@HostApi()
abstract class VoiceActiveRouteHostApi {
  @async
  NativeVoiceActiveRoute? activeRoute();
}

@HostApi()
abstract class SystemVoiceCallGuardHostApi {
  @async
  bool isExternalCallActive({required bool fluxerOwnsVoice});
}

@HostApi()
abstract class VoicePipHostApi {
  bool isSupported();

  void arm(NativePipConfig config);

  void disarm();

  void stop();
}

@HostApi()
abstract class VoiceRoutePickerHostApi {
  void setValue(String? value);
}

@EventChannelApi()
abstract class VoiceAudioSessionEventApi {
  NativeVoiceSessionState voiceSessionStates();

  NativeVoiceActiveRoute voiceActiveRouteChanges();

  NativePipEvent voicePipEvents();
}
