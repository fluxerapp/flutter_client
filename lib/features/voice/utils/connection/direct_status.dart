import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

bool showsDirectStatus(EngineDirect? direct) => switch (direct) {
  null => false,
  EngineDirect(notice: EngineDirectNotice.unsupported) => direct.consent,
  _ => direct.mode != EngineDirectMode.hosted || direct.notice != null,
};

bool isDirectBroken(EngineDirect direct) =>
    direct.mode == EngineDirectMode.mesh &&
    (!direct.consent || direct.unreachable.isNotEmpty);

String directStatusLabel(FluxerLocalizations l10n, EngineDirect direct) {
  if (!direct.isConnected) {
    return l10n.voiceDirectHostedStatus;
  }
  return direct.relayed ?? false
      ? l10n.voiceDirectRelayStatus
      : l10n.voiceDirectConnectedStatus;
}

List<String> directStatusDetails(
  FluxerLocalizations l10n,
  EngineDirect direct, {
  required String Function(String userId) displayName,
}) => <String>[
  ?_noticeText(l10n, direct),
  for (final EngineDirectLink link in direct.unreachable)
    l10n.voiceDirectUnreachable(displayName(link.userId)),
  if (direct.screenHosted) l10n.voiceDirectScreenHosted,
];

String? _noticeText(FluxerLocalizations l10n, EngineDirect direct) {
  if (direct.mode == EngineDirectMode.mesh && !direct.consent) {
    return l10n.voiceDirectMeshConsentOff;
  }
  return switch (direct.notice) {
    null => null,
    EngineDirectNotice.unsupported => l10n.voiceDirectNoticeUnsupported,
    EngineDirectNotice.peerWeb ||
    EngineDirectNotice.peerUnsupported => l10n.voiceDirectNoticePeerUnsupported,
    EngineDirectNotice.disabled => l10n.voiceDirectNoticeDisabled,
    EngineDirectNotice.thirdMember => l10n.voiceDirectNoticeThirdMember,
    EngineDirectNotice.failed => l10n.voiceDirectNoticeFailed,
    EngineDirectNotice.lost => l10n.voiceDirectNoticeLost,
    EngineDirectNotice.moving => l10n.voiceDirectNoticeMoving,
    EngineDirectNotice.consent => l10n.voiceDirectNoticeConsent,
    EngineDirectNotice.grant => l10n.voiceDirectNoticeGrant,
  };
}
