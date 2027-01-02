import 'package:livekit_client/livekit_client.dart';

const VideoQuality kVoiceCameraSubscribeQuality = VideoQuality.LOW;

const Duration kVoiceVideoUnsubscribeGrace = Duration(milliseconds: 750);

bool shouldSubscribeRemoteCamera({
  required bool tileVisible,
  required bool omitVideoTrack,
  bool windowShown = true,
}) {
  return windowShown && tileVisible && !omitVideoTrack;
}

bool shouldSubscribeRemoteScreenShare({required bool isActiveScreenShare}) {
  return isActiveScreenShare;
}

bool shouldPauseRemoteCamerasForScreenShareFullscreen({
  required bool isWatchingScreenShare,
  required bool screenShareExpanded,
  bool participantsShown = false,
}) {
  return isWatchingScreenShare && screenShareExpanded && !participantsShown;
}

VideoQuality voiceCameraSubscribeQuality({
  required bool isFilmstrip,
  required bool isFocusMain,
  double tileWidth = 0,
  double tileHeight = 0,
  double devicePixelRatio = 1,
}) {
  if (isFilmstrip) {
    return VideoQuality.LOW;
  }
  if (isFocusMain) {
    return VideoQuality.HIGH;
  }
  final double width = tileWidth.isFinite ? tileWidth * devicePixelRatio : 0;
  final double height = tileHeight.isFinite ? tileHeight * devicePixelRatio : 0;
  if (width > 640 && height > 360) {
    return VideoQuality.HIGH;
  }
  if (width > 320 && height > 180) {
    return VideoQuality.MEDIUM;
  }
  return VideoQuality.LOW;
}
