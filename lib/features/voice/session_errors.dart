import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart';

const String kVoiceSessionErrorCameraPermission = 'VOICE_ERR_CAMERA_PERM';

const String kVoiceSessionErrorScreenShareToggle =
    'VOICE_ERR_SCREEN_SHARE_TOGGLE';

const String kVoiceSessionErrorScreenSharePermissionDenied =
    'VOICE_ERR_SCREEN_SHARE_PERM';

const String kVoiceSessionErrorScreenShareUnsupported =
    'VOICE_ERR_SCREEN_SHARE_UNSUPPORTED';

const String kVoiceSessionErrorE2eeRequired = 'VOICE_ERR_E2EE_REQUIRED';

const String kVoiceSessionErrorP2pConsentRequired =
    'VOICE_ERR_P2P_CONSENT_REQUIRED';

const String kVoiceSessionErrorP2pUnavailable = 'VOICE_ERR_P2P_UNAVAILABLE';

const String kVoiceSessionErrorP2pNativeRequired =
    'VOICE_ERR_P2P_NATIVE_REQUIRED';

const String kVoiceSessionErrorDirectUnavailable =
    'VOICE_ERR_DIRECT_UNAVAILABLE';

const String kVoiceSessionErrorChannelFull = 'VOICE_ERR_CHANNEL_FULL';

const String kVoiceSessionErrorP2pScreenShareUnavailable =
    'VOICE_ERR_P2P_SCREEN_SHARE_UNAVAILABLE';

const String kVoiceSessionErrorTimedOut = 'VOICE_ERR_TIMED_OUT';

const String kVoiceSessionErrorUnclaimed = 'VOICE_ERR_UNCLAIMED';

const String kVoiceSessionErrorUnclaimedDirectCall =
    'VOICE_ERR_UNCLAIMED_DIRECT_CALL';

const String kVoiceSessionErrorUserLimit = 'VOICE_ERR_USER_LIMIT';

const String kVoiceSessionErrorConnectionLimit = 'VOICE_ERR_CONNECTION_LIMIT';

const String kVoiceSessionErrorChannelUnavailable =
    'VOICE_ERR_CHANNEL_UNAVAILABLE';

const String kVoiceSessionErrorStageFull = 'VOICE_ERR_STAGE_FULL';

const String kVoiceSessionErrorStageClientUnsupported =
    'VOICE_ERR_STAGE_CLIENT_UNSUPPORTED';

const String kVoiceSessionErrorStageUnavailable = 'VOICE_ERR_STAGE_UNAVAILABLE';

const String kVoiceSessionErrorEngineUnsupported =
    'VOICE_ERR_ENGINE_UNSUPPORTED';

const String kVoiceSessionErrorEngineUnavailable =
    'VOICE_ERR_ENGINE_UNAVAILABLE';

const String kVoiceSessionErrorUdpBlocked = 'VOICE_ERR_UDP_BLOCKED';

const String kVoiceSessionErrorOverLimit = 'VOICE_ERR_OVER_LIMIT';

String? resolveVoiceGatewayJoinError(String code, {required bool fluxerVoice}) {
  if (fluxerVoice && code == GatewayErrorCodes.voiceE2eeRequired) {
    return kVoiceSessionErrorEngineUnsupported;
  }
  return kVoiceGatewayJoinErrors[code];
}

const Map<String, String> kVoiceGatewayJoinErrors = <String, String>{
  GatewayErrorCodes.stageFull: kVoiceSessionErrorStageFull,
  GatewayErrorCodes.stageClientUnsupported:
      kVoiceSessionErrorStageClientUnsupported,
  GatewayErrorCodes.stageChannelsUnavailable:
      kVoiceSessionErrorStageUnavailable,
  GatewayErrorCodes.voiceE2eeRequired: kVoiceSessionErrorE2eeRequired,
  GatewayErrorCodes.voiceEngineUnavailable: kVoiceSessionErrorEngineUnavailable,
  GatewayErrorCodes.voiceP2pConsentRequired:
      kVoiceSessionErrorP2pConsentRequired,
  GatewayErrorCodes.voiceP2pUnavailable: kVoiceSessionErrorP2pUnavailable,
  GatewayErrorCodes.voiceP2pNativeRequired: kVoiceSessionErrorP2pNativeRequired,
  GatewayErrorCodes.voiceChannelFull: kVoiceSessionErrorChannelFull,
  GatewayErrorCodes.voiceMemberTimedOut: kVoiceSessionErrorTimedOut,
  GatewayErrorCodes.voiceConnectionLimitReached:
      kVoiceSessionErrorConnectionLimit,
  GatewayErrorCodes.voiceUnclaimedAccount: kVoiceSessionErrorUnclaimed,
  GatewayErrorCodes.voicePermissionDenied:
      kVoiceSessionErrorNoConnectPermission,
  GatewayErrorCodes.voiceChannelNotFound: kVoiceSessionErrorChannelUnavailable,
  GatewayErrorCodes.voiceInvalidChannelType:
      kVoiceSessionErrorChannelUnavailable,
  GatewayErrorCodes.voiceGuildNotFound: kVoiceSessionErrorChannelUnavailable,
};

const String kVoiceSessionErrorMicPublish = 'VOICE_ERR_MIC_PUBLISH';

const String kVoiceSessionErrorNoConnectPermission =
    'VOICE_ERR_NO_CONNECT_PERM';

const String kVoiceSessionErrorDirectCallNotEligible =
    'VOICE_ERR_DIRECT_CALL_NOT_ELIGIBLE';

const String kVoiceSessionErrorMicPermission = 'VOICE_ERR_MIC_PERM';

const String kVoiceSessionErrorTransportFailed = 'VOICE_ERR_TRANSPORT';

const String kVoiceSessionErrorGatewayReconnecting =
    'VOICE_ERR_GATEWAY_RECONNECTING';

const String kVoiceSessionErrorMultiDeviceDisconnectFailed =
    'VOICE_ERR_MULTI_DEVICE_DISCONNECT';

String resolveVoiceSessionErrorMessage(
  String message,
  FluxerLocalizations l10n,
) {
  switch (message) {
    case kVoiceSessionErrorCameraPermission:
      return l10n.voiceCameraPermissionRequired;
    case kVoiceSessionErrorScreenShareToggle:
      return l10n.voiceErrorScreenShareToggle;
    case kVoiceSessionErrorScreenSharePermissionDenied:
      return l10n.voiceErrorScreenSharePermissionDenied;
    case kVoiceSessionErrorScreenShareUnsupported:
      return l10n.voiceErrorScreenShareUnsupported;
    case kVoiceSessionErrorE2eeRequired:
      return l10n.voiceE2eeUpdateRequired;
    case kVoiceSessionErrorEngineUnsupported:
      return l10n.voiceEngineUnsupportedError;
    case kVoiceSessionErrorEngineUnavailable:
      return l10n.voiceEngineUnavailableError;
    case kVoiceSessionErrorUdpBlocked:
      return l10n.voiceUdpBlockedError;
    case kVoiceSessionErrorOverLimit:
      return l10n.voiceOverLimitError;
    case kVoiceSessionErrorP2pConsentRequired:
      return l10n.voiceP2pConsentRequiredError;
    case kVoiceSessionErrorP2pUnavailable:
      return l10n.voiceP2pUnavailableError;
    case kVoiceSessionErrorDirectUnavailable:
      return l10n.voiceDirectUnavailableError;
    case kVoiceSessionErrorP2pNativeRequired:
      return l10n.voiceP2pNativeRequiredError;
    case kVoiceSessionErrorChannelFull:
      return l10n.voiceChannelFullError;
    case kVoiceSessionErrorP2pScreenShareUnavailable:
      return l10n.voiceP2pScreenShareUnavailable;
    case kVoiceSessionErrorMicPublish:
      return l10n.voiceMicPublishFailedStayConnected;
    case kVoiceSessionErrorNoConnectPermission:
      return l10n.voiceChannelNoConnectPermission;
    case kVoiceSessionErrorDirectCallNotEligible:
      return l10n.directVoiceCallNotEligible;
    case kVoiceSessionErrorMicPermission:
      return l10n.voiceMicPermissionRequired;
    case kVoiceSessionErrorTransportFailed:
      return l10n.voiceJoinCallFailed;
    case kVoiceSessionErrorGatewayReconnecting:
      return l10n.voiceErrorGatewayReconnecting;
    case kVoiceSessionErrorMultiDeviceDisconnectFailed:
      return l10n.voiceMultiDeviceDisconnectFailed;
    case kVoiceSessionErrorTimedOut:
      return l10n.voiceJoinTimedOut;
    case kVoiceSessionErrorUnclaimed:
      return l10n.voiceJoinClaimAccount;
    case kVoiceSessionErrorUnclaimedDirectCall:
      return l10n.voiceJoinClaimAccountDirectCall;
    case kVoiceSessionErrorUserLimit:
      return l10n.voiceJoinUserLimit;
    case kVoiceSessionErrorConnectionLimit:
      return l10n.voiceJoinConnectionLimit;
    case kVoiceSessionErrorChannelUnavailable:
      return l10n.voiceJoinChannelUnavailable;
    case kVoiceSessionErrorStageFull:
      return l10n.stageJoinFull;
    case kVoiceSessionErrorStageClientUnsupported:
      return l10n.stageJoinClientUnsupported;
    case kVoiceSessionErrorStageUnavailable:
      return l10n.stageUnavailable;
    default:
      return message;
  }
}
