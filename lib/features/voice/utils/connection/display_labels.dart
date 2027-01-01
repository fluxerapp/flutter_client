import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:intl/intl.dart';

String connectionPanelStatus(
  FluxerLocalizations l10n,
  ConnectionDisplay display,
) => switch (display.status) {
  ConnectionStatus.connecting => l10n.voicePanelConnecting,
  ConnectionStatus.securing => l10n.voicePanelSecuring,
  ConnectionStatus.reconnecting => l10n.voicePanelReconnecting,
  ConnectionStatus.failed => connectFailureTitle(l10n, display.failure),
  ConnectionStatus.connected when display.tone == ConnectionTone.poor =>
    l10n.voicePanelPoorConnection,
  ConnectionStatus.connected => switch (display.stageRole) {
    null => l10n.voicePanelConnected,
    StageRole.speaker => l10n.stageInStageStatus,
    StageRole.audience => l10n.stageRoleListening,
    StageRole.requesting => l10n.stageRoleHandRaised,
    StageRole.invited => l10n.stageInvitedStatus,
  },
};

String connectionHeadline(
  FluxerLocalizations l10n,
  ConnectionDisplay display,
) => switch (display.status) {
  ConnectionStatus.connected => switch (display.quality?.level) {
    null => l10n.voicePanelConnected,
    1 => l10n.voicePanelPoorConnection,
    2 => l10n.voiceDetailsUnstable,
    3 => l10n.voiceDetailsGood,
    _ => l10n.voiceDetailsExcellent,
  },
  _ => connectionPanelStatus(l10n, display),
};

String connectionHint(FluxerLocalizations l10n, ConnectionDisplay display) {
  final ConnectionQuality? quality = display.quality;
  return switch (display.status) {
    ConnectionStatus.connecting => l10n.voiceDetailsConnectingHint,
    ConnectionStatus.securing => l10n.voiceDetailsSecuringHint,
    ConnectionStatus.reconnecting => l10n.voiceDetailsReconnectingHint,
    ConnectionStatus.failed => connectFailureReason(l10n, display.failure),
    ConnectionStatus.connected when quality == null =>
      l10n.voiceDetailsMeasuringHint,
    ConnectionStatus.connected => switch (quality) {
      ConnectionQuality(
        cause: ConnectionQualityCause.loss,
        :final double lossPercent?,
      ) =>
        l10n.voiceDetailsLossHint(formatLossPercent(l10n, lossPercent)),
      ConnectionQuality(isSlow: true, :final int pingMs) =>
        l10n.voiceDetailsLatencyHint(l10n.voiceConnectionLatencyMs(pingMs)),
      _ => l10n.voiceDetailsSmoothHint(
        l10n.voiceConnectionLatencyMs(quality!.pingMs),
      ),
    },
  };
}

String formatLossPercent(FluxerLocalizations l10n, double percent) =>
    l10n.voiceStatsPercent(
      NumberFormat.decimalPatternDigits(
        locale: l10n.localeName,
        decimalDigits: 1,
      ).format(percent),
    );

String connectFailureTitle(
  FluxerLocalizations l10n,
  VoiceConnectFailure? failure,
) => switch (failure) {
  VoiceConnectFailure.connectTimeout => l10n.voicePanelFailedTimeout,
  VoiceConnectFailure.gatewayTimeout => l10n.voicePanelFailedNoReply,
  VoiceConnectFailure.refused => l10n.voicePanelFailedRefused,
  VoiceConnectFailure.mediaUnreachable => l10n.voicePanelFailedNoRoute,
  VoiceConnectFailure.engineUnavailable => l10n.voicePanelFailedUnavailable,
  VoiceConnectFailure.transportLost => l10n.voicePanelFailedLost,
  VoiceConnectFailure.engine => l10n.voicePanelFailedEngine,
  VoiceConnectFailure.transport || null => l10n.voiceConnectionFailed,
};

String connectFailureReason(
  FluxerLocalizations l10n,
  VoiceConnectFailure? failure,
) => switch (failure) {
  VoiceConnectFailure.connectTimeout => l10n.voicePanelReasonTimeout,
  VoiceConnectFailure.gatewayTimeout => l10n.voicePanelReasonNoReply,
  VoiceConnectFailure.refused => l10n.voicePanelReasonRefused,
  VoiceConnectFailure.mediaUnreachable => l10n.voicePanelReasonNoRoute,
  VoiceConnectFailure.engineUnavailable => l10n.voicePanelReasonUnavailable,
  VoiceConnectFailure.transportLost => l10n.voicePanelReasonLost,
  VoiceConnectFailure.engine => l10n.voicePanelReasonEngine,
  VoiceConnectFailure.transport || null => l10n.voicePanelReasonTransport,
};

String connectFailureAdvice(
  FluxerLocalizations l10n,
  VoiceConnectFailure? failure,
) => switch (failure) {
  VoiceConnectFailure.connectTimeout => l10n.voiceDetailsAdviceTimeout,
  VoiceConnectFailure.refused => l10n.voiceDetailsAdviceRefused,
  VoiceConnectFailure.mediaUnreachable => l10n.voiceDetailsAdviceNoRoute,
  VoiceConnectFailure.engineUnavailable => l10n.voiceDetailsAdviceUnavailable,
  VoiceConnectFailure.transportLost => l10n.voiceDetailsAdviceLost,
  VoiceConnectFailure.engine => l10n.voiceDetailsAdviceEngine,
  VoiceConnectFailure.gatewayTimeout ||
  VoiceConnectFailure.transport ||
  null => l10n.voiceDetailsAdviceCheckConnection,
};

String panelStreamLabel(FluxerLocalizations l10n, LocalStreams streams) {
  final String source =
      streams.sourceName ??
      switch (streams.source) {
        StreamSource.screen => l10n.voicePanelYourScreen,
        StreamSource.window => l10n.voicePanelWindow,
      };
  return streams.camera ? l10n.voicePanelSourceAndCamera(source) : source;
}

String detailsStreamLabel(FluxerLocalizations l10n, LocalStreams streams) =>
    switch (streams.sourceName) {
      final String name => l10n.voiceDetailsStreamingSource(name),
      null => switch (streams.source) {
        StreamSource.screen => l10n.voiceDetailsStreamingScreen,
        StreamSource.window => l10n.voiceDetailsStreamingWindow,
      },
    };
