import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_confirm_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_p2p_sheets.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_mode_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:go_router/go_router.dart';

typedef StartDirectVoiceCallResult = ({
  bool ok,
  bool microphoneDenied,
  bool cameraDenied,
  bool notEligible,
  bool joinAttemptFailed,
});

Future<StartDirectVoiceCallResult> startDirectVoiceCall(
  WidgetRef ref,
  BuildContext context,
  String channelId, {
  List<String>? outboundRingRecipients,
  bool startWithVideo = false,
}) async {
  final dm = findDmById(ref.read(dmViewModelProvider).conversations, channelId);
  if (dm != null && !canStartDmCall(dm)) {
    return (
      ok: false,
      microphoneDenied: false,
      cameraDenied: false,
      notEligible: true,
      joinAttemptFailed: false,
    );
  }
  final bool offerP2p =
      ref.read(voiceP2pEnabledProvider) &&
      ref.read(
            voiceChannelModeForProvider(guildId: null, channelId: channelId),
          ) ==
          VoiceChannelMode.empty &&
      (dm == null ||
          dm.recipientCount <= ref.read(voiceP2pMaxParticipantsProvider));
  bool startP2p = false;
  final bool confirmBeforeStartingCalls = ref
      .read(appearancePreferencesProvider)
      .confirmBeforeStartingCalls;
  if (offerP2p) {
    final VoiceP2pStartChoice? choice = await showVoiceP2pStartSheet(
      context,
      allowStandard: true,
    );
    if (choice == null) {
      return (
        ok: false,
        microphoneDenied: false,
        cameraDenied: false,
        notEligible: false,
        joinAttemptFailed: false,
      );
    }
    startP2p = choice == VoiceP2pStartChoice.p2p;
  } else if (confirmBeforeStartingCalls) {
    final l10n = FluxerLocalizations.of(context);
    final bool? confirmed = await showFluxerSettingsConfirmSheet(
      context,
      title: l10n.accessibilityConfirmStartCallTitle,
      description: l10n.accessibilityConfirmStartCallDescription,
      confirmLabel: l10n.accessibilityConfirmStartCallConfirmLabel,
    );
    if (confirmed != true) {
      return (
        ok: false,
        microphoneDenied: false,
        cameraDenied: false,
        notEligible: false,
        joinAttemptFailed: false,
      );
    }
    if (!context.mounted) {
      return (
        ok: false,
        microphoneDenied: false,
        cameraDenied: false,
        notEligible: false,
        joinAttemptFailed: false,
      );
    }
  }
  if (!context.mounted) {
    return (
      ok: false,
      microphoneDenied: false,
      cameraDenied: false,
      notEligible: false,
      joinAttemptFailed: false,
    );
  }
  try {
    final VoiceJoinResult result = await joinVoiceChannelWithConfirmation(
      ref: ref,
      context: context,
      guildId: null,
      channelId: channelId,
      startOutgoingCall: true,
      outboundRingRecipients: outboundRingRecipients,
      initialSelfVideo: startWithVideo,
      startP2p: startP2p,
    );
    if (result != VoiceJoinResult.succeeded) {
      return (
        ok: false,
        microphoneDenied: false,
        cameraDenied: false,
        notEligible: false,
        joinAttemptFailed: result == VoiceJoinResult.failed,
      );
    }
  } on Object {
    return (
      ok: false,
      microphoneDenied: false,
      cameraDenied: false,
      notEligible: false,
      joinAttemptFailed: true,
    );
  }
  if (context.mounted) {
    unawaited(context.push(RoutePaths.dmChannelCall(channelId)));
  }
  return (
    ok: true,
    microphoneDenied: false,
    cameraDenied: false,
    notEligible: false,
    joinAttemptFailed: false,
  );
}

Future<void> startOutboundDmCall(
  WidgetRef ref,
  BuildContext context,
  DmConversation dm, {
  bool startWithVideo = false,
}) async {
  final String? selfId = ref.read(currentUserIdProvider);
  final List<String> ringTargets = dm.remoteRecipientIds
      .where((String id) => selfId == null || id != selfId)
      .toList();
  final StartDirectVoiceCallResult result = await startDirectVoiceCall(
    ref,
    context,
    dm.id,
    outboundRingRecipients: ringTargets.isEmpty ? null : ringTargets,
    startWithVideo: startWithVideo,
  );
  if (context.mounted) {
    await explainDirectCallFailure(context, result);
  }
}

Future<void> explainDirectCallFailure(
  BuildContext context,
  StartDirectVoiceCallResult result,
) async {
  if (result.ok || result.microphoneDenied || result.cameraDenied) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String? message = result.notEligible
      ? l10n.directVoiceCallNotEligible
      : result.joinAttemptFailed
      ? l10n.voiceJoinCallFailed
      : null;
  if (message == null) {
    return;
  }
  await showErrorDialog(
    context,
    title: l10n.voiceJoinFailedTitle,
    body: message,
  );
}
