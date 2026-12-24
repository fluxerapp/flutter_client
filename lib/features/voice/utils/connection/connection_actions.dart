import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/mature_content/utils/channel_gate_navigator.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_confirm_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/p2p_sheets.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_confirm_modal.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/p2p_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_limit.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/gateway.dart';

const Duration _kOtherDeviceDisconnectTimeout = Duration(seconds: 3);
const Duration _kOtherDeviceDisconnectPollInterval = Duration(
  milliseconds: 100,
);

final Expando<Set<String>> _joinsInFlight = Expando<Set<String>>();

enum VoiceJoinResult {
  cancelled,
  succeeded,
  failed,
  gated;

  bool get shouldOpenChannel => switch (this) {
    succeeded || gated => true,
    cancelled || failed => false,
  };
}

void sendVoiceStateDisconnect(
  ProviderContainer container, {
  required String? guildId,
  required String connectionId,
}) {
  container
      .read(gatewayConnectionProvider)
      .updateVoiceState(
        GatewayVoiceStateUpdate(
          guildId: guildId,
          selfMute: true,
          selfDeaf: true,
          selfVideo: false,
          selfStream: false,
          connectionId: connectionId,
          isMobile: isFluxerNativeMobileOs,
        ),
      );
}

BuildContext? _modalContext(BuildContext? context) {
  if (context != null && context.mounted) {
    return context;
  }
  return rootNavigatorKey.currentContext;
}

ProviderContainer? _providerContainer(BuildContext? context) {
  final BuildContext? scopeContext = _modalContext(context);
  if (scopeContext == null) {
    return null;
  }
  return ProviderScope.containerOf(scopeContext, listen: false);
}

Future<void> _showVoiceJoinFailedModal(
  BuildContext? context, {
  required String message,
}) async {
  final BuildContext? modalContext = _modalContext(context);
  if (modalContext == null) {
    return;
  }
  await showErrorDialog(
    modalContext,
    title: FluxerLocalizations.of(modalContext).voiceJoinFailedTitle,
    body: message,
  );
}

Future<bool> _disconnectSelfConnections({
  required ProviderContainer container,
  required String? guildId,
  required String channelId,
  required String currentUserId,
  required List<VoiceState> connections,
}) async {
  final Set<String> connectionIdsToClear = <String>{};
  for (final VoiceState vs in connections) {
    final String? connectionId = vs.connectionId;
    if (connectionId == null) {
      continue;
    }
    connectionIdsToClear.add(connectionId);
    sendVoiceStateDisconnect(
      container,
      guildId: guildId,
      connectionId: connectionId,
    );
  }
  if (connectionIdsToClear.isEmpty) {
    return true;
  }
  return await _waitForOtherConnectionsCleared(
    container: container,
    guildId: guildId,
    channelId: channelId,
    currentUserId: currentUserId,
    connectionIdsToClear: connectionIdsToClear,
  );
}

Future<bool> _waitForOtherConnectionsCleared({
  required ProviderContainer container,
  required String? guildId,
  required String channelId,
  required String currentUserId,
  required Set<String> connectionIdsToClear,
}) async {
  final DateTime deadline = DateTime.now().add(_kOtherDeviceDisconnectTimeout);
  while (DateTime.now().isBefore(deadline)) {
    final Map<String, VoiceState> voiceStates = container.read(
      voiceStatesMapProvider(readAccountUserId(container)),
    );
    final String? localConnectionId = container
        .read(voiceSessionProvider)
        .activeConnectionId;
    final List<VoiceState> others = otherUserConnectionsInChannel(
      voiceStates: voiceStates,
      guildId: guildId,
      channelId: channelId,
      currentUserId: currentUserId,
      localConnectionId: localConnectionId,
    );
    final bool stillPresent = others.any(
      (VoiceState vs) =>
          vs.connectionId != null &&
          connectionIdsToClear.contains(vs.connectionId),
    );
    if (!stillPresent) {
      return true;
    }
    await Future<void>.delayed(_kOtherDeviceDisconnectPollInterval);
  }
  return false;
}

Future<void> _prepareForVoiceJoinAfterDeviceSwitch({
  required ProviderContainer container,
  required String? guildId,
}) async {
  final VoiceSession notifier = container.read(voiceSessionProvider.notifier);
  final VoiceSessionState session = container.read(voiceSessionProvider);
  if (session.isInVoice || session.isConnecting) {
    await notifier.leaveVoice(endCall: false);
  }
}

int _otherVoiceConnectionCount({
  required ProviderContainer container,
  required String? guildId,
  required String channelId,
}) {
  return occupiedVoiceConnectionsForJoinLimit(
    voiceStates: voiceStatesForChannel(
      voiceStates: container.read(
        voiceStatesMapProvider(readAccountUserId(container)),
      ),
      channelId: channelId,
      guildId: guildId == null || guildId.isEmpty ? null : guildId,
    ),
    currentConnectionId: container
        .read(voiceSessionProvider)
        .activeConnectionId,
  );
}

Future<bool?> _resolveJoinP2p({
  required ProviderContainer container,
  required BuildContext? context,
  required String? guildId,
  required String channelId,
  required Channel? channel,
  required bool startP2p,
}) async {
  if (startP2p) {
    return true;
  }
  final VoiceChannelMode mode = container.read(
    voiceChannelModeForProvider(guildId: guildId, channelId: channelId),
  );
  final bool pinned = channel?.rtcP2p ?? false;
  final bool needsAgreement =
      mode == VoiceChannelMode.p2p ||
      (mode == VoiceChannelMode.empty &&
          pinned &&
          container.read(voiceP2pEnabledProvider));
  if (!needsAgreement) {
    return false;
  }
  final BuildContext? modalContext = _modalContext(context);
  if (modalContext == null) {
    return null;
  }
  if (mode == VoiceChannelMode.p2p &&
      _otherVoiceConnectionCount(
            container: container,
            guildId: guildId,
            channelId: channelId,
          ) >=
          container.read(voiceP2pMaxParticipantsProvider)) {
    await _showVoiceJoinFailedModal(
      modalContext,
      message: FluxerLocalizations.of(modalContext).voiceChannelFullError,
    );
    return null;
  }
  final bool agreed = await confirmVoiceP2pJoin(modalContext, pinned: pinned);
  return agreed ? true : null;
}

Future<Channel?> _storedGuildChannel(
  ProviderContainer container,
  String channelId,
) async {
  final db.Channel? row = await container
      .read(fluxerDatabaseProvider)
      .channelDao
      .getChannelById(channelId);
  return row == null ? null : Channel.fromRow(row);
}

Future<VoiceJoinResult> joinVoiceChannelWithConfirmation({
  required WidgetRef ref,
  required String? guildId,
  required String channelId,
  BuildContext? context,
  Channel? channel,
  bool startOutgoingCall = false,
  bool ringSilently = false,
  List<String>? outboundRingRecipients,
  bool initialSelfMute = false,
  bool initialSelfDeaf = false,
  bool initialSelfVideo = false,
  bool startP2p = false,
  bool skipConfirmation = false,
}) async {
  final ProviderContainer? container = _providerContainer(context);
  if (container == null) {
    talker.warning(
      '[Voice] Join aborted: no provider scope '
      '(channelId=$channelId).',
    );
    return VoiceJoinResult.failed;
  }
  final Set<String> joining = _joinsInFlight[container] ??= <String>{};
  if (!joining.add(channelId)) {
    talker.info(
      '[Voice] Join ignored: already pending (channelId=$channelId).',
    );
    return VoiceJoinResult.cancelled;
  }
  try {
    return await _confirmAndJoinVoiceChannel(
      container: container,
      guildId: guildId,
      channelId: channelId,
      context: context,
      channel: channel,
      startOutgoingCall: startOutgoingCall,
      ringSilently: ringSilently,
      outboundRingRecipients: outboundRingRecipients,
      initialSelfMute: initialSelfMute,
      initialSelfDeaf: initialSelfDeaf,
      initialSelfVideo: initialSelfVideo,
      startP2p: startP2p,
      skipConfirmation: skipConfirmation,
    );
  } finally {
    joining.remove(channelId);
  }
}

Future<VoiceJoinResult> _confirmAndJoinVoiceChannel({
  required ProviderContainer container,
  required String? guildId,
  required String channelId,
  required BuildContext? context,
  required Channel? channel,
  required bool startOutgoingCall,
  required bool ringSilently,
  required List<String>? outboundRingRecipients,
  required bool initialSelfMute,
  required bool initialSelfDeaf,
  required bool initialSelfVideo,
  required bool startP2p,
  required bool skipConfirmation,
}) async {
  final AdvancedPreferencesState advancedPrefs = container.read(
    advancedPreferencesProvider,
  );
  if (advancedPrefs.confirmBeforeJoiningVoiceChannels && !skipConfirmation) {
    final BuildContext? modalContext = _modalContext(context);
    if (modalContext == null) {
      return VoiceJoinResult.failed;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(modalContext);
    final bool stage = channel?.type.isStage ?? false;
    final String connectLabel = l10n.voiceChannelJoinConnect;
    final bool? confirmed = await showFluxerSettingsConfirmSheet(
      modalContext,
      title: stage ? l10n.stageJoin : l10n.voiceChannelJoin,
      description: stage ? l10n.stageJoinConfirmBody : connectLabel,
      confirmLabel: stage ? l10n.stageJoin : connectLabel,
    );
    if (confirmed != true) {
      return VoiceJoinResult.cancelled;
    }
  }
  final bool blockedByGate = await isChannelGateBlocking(
    container: container,
    channelId: channelId,
    channel: channel,
  );
  if (blockedByGate) {
    return VoiceJoinResult.gated;
  }
  final bool? p2p = await _resolveJoinP2p(
    container: container,
    context: context != null && context.mounted ? context : null,
    guildId: guildId,
    channelId: channelId,
    channel: channel,
    startP2p: startP2p,
  );
  if (p2p == null) {
    return VoiceJoinResult.cancelled;
  }
  final String? currentUserId = container.read(currentUserIdProvider);
  if (currentUserId == null) {
    return await _connectAndResolveJoinResult(
      container: container,
      guildId: guildId,
      channelId: channelId,
      channel: channel,
      startOutgoingCall: startOutgoingCall,
      ringSilently: ringSilently,
      outboundRingRecipients: outboundRingRecipients,
      initialSelfMute: initialSelfMute,
      initialSelfDeaf: initialSelfDeaf,
      initialSelfVideo: initialSelfVideo,
      p2p: p2p,
    );
  }
  final VoiceSessionState session = container.read(voiceSessionProvider);
  final Map<String, VoiceState> voiceStates = container.read(
    voiceStatesMapProvider(readAccountUserId(container)),
  );
  final SelfVoiceConnectionsForJoin partitioned =
      partitionSelfVoiceConnectionsForJoin(
        voiceStates: voiceStates,
        guildId: guildId,
        channelId: channelId,
        currentUserId: currentUserId,
        gatewaySessionId: container.read(gatewayConnectionProvider).sessionId,
        session: session,
      );
  if (partitioned.stale.isNotEmpty) {
    final bool cleared = await _disconnectSelfConnections(
      container: container,
      guildId: guildId,
      channelId: channelId,
      currentUserId: currentUserId,
      connections: partitioned.stale,
    );
    if (!cleared) {
      talker.warning(
        '[Voice] Timed out clearing stale voice connections before join '
        '(channelId=$channelId, connections=${partitioned.stale.length}).',
      );
    }
  }
  final List<VoiceState> others = partitioned.otherDevices;
  if (others.isEmpty) {
    return await _connectAndResolveJoinResult(
      container: container,
      guildId: guildId,
      channelId: channelId,
      channel: channel,
      startOutgoingCall: startOutgoingCall,
      ringSilently: ringSilently,
      outboundRingRecipients: outboundRingRecipients,
      initialSelfMute: initialSelfMute,
      initialSelfDeaf: initialSelfDeaf,
      initialSelfVideo: initialSelfVideo,
      p2p: p2p,
    );
  }
  final Channel? target =
      channel ??
      (guildId == null
          ? null
          : await _storedGuildChannel(container, channelId));
  final int connectionLimit = resolveVoiceConnectionLimit(target);
  if (context == null || !context.mounted) {
    return VoiceJoinResult.failed;
  }
  final BuildContext? modalContext = _modalContext(context);
  if (modalContext == null) {
    talker.warning(
      '[Voice] Multi-device join modal skipped: no mounted context '
      '(channelId=$channelId, otherDevices=${others.length}).',
    );
    return VoiceJoinResult.failed;
  }
  final bool suppressNewDeviceAlerts = container.read(
    voiceSettingsProvider.select((state) => state.suppressNewDeviceAlerts),
  );
  VoiceConnectionConfirmResult? choice;
  if (suppressNewDeviceAlerts && others.length < connectionLimit) {
    choice = VoiceConnectionConfirmResult.justJoin;
  } else {
    if (!modalContext.mounted) {
      return VoiceJoinResult.failed;
    }
    choice = await showVoiceConnectionConfirmModal(
      modalContext,
      otherDeviceCount: others.length,
      connectionLimit: connectionLimit,
      stage: target?.type.isStage ?? false,
    );
  }
  if (choice == null) {
    talker.info(
      '[Voice] Join cancelled from multi-device modal '
      '(channelId=$channelId).',
    );
    return VoiceJoinResult.cancelled;
  }
  const bool forceJoin = true;
  if (choice == VoiceConnectionConfirmResult.switchToThisDevice) {
    final bool cleared = await _disconnectSelfConnections(
      container: container,
      guildId: guildId,
      channelId: channelId,
      currentUserId: currentUserId,
      connections: others,
    );
    if (!cleared) {
      talker.warning(
        '[Voice] Timed out waiting for other devices to disconnect '
        '(channelId=$channelId, devices=${others.length}).',
      );
      container
          .read(voiceSessionProvider.notifier)
          .reportJoinError(kVoiceSessionErrorMultiDeviceDisconnectFailed);
      await _showJoinFailure(container);
      return VoiceJoinResult.failed;
    }
    await _prepareForVoiceJoinAfterDeviceSwitch(
      container: container,
      guildId: guildId,
    );
  }
  return await _connectAndResolveJoinResult(
    container: container,
    guildId: guildId,
    channelId: channelId,
    channel: channel,
    startOutgoingCall: startOutgoingCall,
    ringSilently: ringSilently,
    outboundRingRecipients: outboundRingRecipients,
    initialSelfMute: initialSelfMute,
    initialSelfDeaf: initialSelfDeaf,
    initialSelfVideo: initialSelfVideo,
    forceJoin: forceJoin,
    p2p: p2p,
  );
}

Future<VoiceJoinResult> _connectAndResolveJoinResult({
  required ProviderContainer container,
  required String? guildId,
  required String channelId,
  Channel? channel,
  bool startOutgoingCall = false,
  bool ringSilently = false,
  List<String>? outboundRingRecipients,
  bool initialSelfMute = false,
  bool initialSelfDeaf = false,
  bool initialSelfVideo = false,
  bool forceJoin = false,
  bool p2p = false,
}) async {
  final bool joined = await container
      .read(voiceSessionProvider.notifier)
      .connectToVoiceChannel(
        guildId: guildId,
        channelId: channelId,
        startOutgoingCall: startOutgoingCall,
        ringSilently: ringSilently,
        outboundRingRecipients: outboundRingRecipients,
        initialSelfMute: initialSelfMute,
        initialSelfDeaf: initialSelfDeaf,
        initialSelfVideo: initialSelfVideo,
        forceJoin: forceJoin,
        p2p: p2p,
      );
  if (joined) {
    openHandheldImmersiveVoiceCallAfterJoin(
      container,
      guildId: guildId,
      channelId: channelId,
    );
    return VoiceJoinResult.succeeded;
  }
  if (await isChannelGateBlocking(
    container: container,
    channelId: channelId,
    channel: channel,
  )) {
    return VoiceJoinResult.gated;
  }
  final VoiceSessionState session = container.read(voiceSessionProvider);
  if (session.isInVoice &&
      session.channelId == channelId &&
      session.errorMessage == null) {
    return VoiceJoinResult.cancelled;
  }
  await _showJoinFailure(container);
  return VoiceJoinResult.failed;
}

Future<void> _showJoinFailure(ProviderContainer container) async {
  final String? errorMessage = container
      .read(voiceSessionProvider)
      .errorMessage;
  final BuildContext? modalContext = _modalContext(null);
  if (modalContext == null) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(modalContext);
  final String message = errorMessage == null
      ? l10n.voiceJoinCallFailed
      : resolveVoiceSessionErrorMessage(errorMessage, l10n);
  await _showVoiceJoinFailedModal(modalContext, message: message);
}
