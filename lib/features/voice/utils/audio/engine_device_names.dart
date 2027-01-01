import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/utils/audio/route_recovery.dart';
import 'package:livekit_client/livekit_client.dart';

Future<String?> engineInputDeviceName(String? deviceId) =>
    _nameFor(deviceId, Hardware.instance.audioInputs);

Future<String?> engineOutputDeviceName(String? deviceId) =>
    _nameFor(deviceId, Hardware.instance.audioOutputs);

Future<String?> _nameFor(
  String? deviceId,
  Future<List<MediaDevice>> Function() list,
) async {
  if (!isFluxerDesktopOs ||
      deviceId == null ||
      !isExplicitVoiceDeviceId(deviceId)) {
    return null;
  }
  for (final MediaDevice device in await list()) {
    if (device.deviceId == deviceId) {
      return device.label;
    }
  }
  return null;
}
