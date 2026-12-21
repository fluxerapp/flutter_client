import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_names.dart' show RoutePaths;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/confirmation_sheet.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

Future<bool> _confirmBlockedDm(
  BuildContext context,
  String? blockedDisplayName,
) async {
  if (blockedDisplayName == null) {
    return true;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return await UserProfileConfirmationSheet.show(
    context,
    title: l10n.userProfileOpenBlockedDmTitle,
    description: l10n.userProfileOpenBlockedDmDescription(blockedDisplayName),
    primaryLabel: l10n.userProfileOpenDm,
    primaryVariant: FluxerButtonVariant.primary,
  );
}

Future<String?> _ensureDmChannel(
  BuildContext context,
  WidgetRef ref,
  String userId,
) async {
  try {
    return await ref.read(dmRepositoryProvider).ensureDmChannel(userId);
  } on Object catch (error, stackTrace) {
    talker.error('[UserActions] open DM failed: $error', error, stackTrace);
    if (context.mounted) {
      await showApiError(context, ApiErrorAction.openDm, error);
    }
    return null;
  }
}

Future<void> openDirectMessageWithUser(
  BuildContext context,
  WidgetRef ref,
  String userId, {
  String? blockedDisplayName,
  VoidCallback? onOpened,
}) async {
  if (!await _confirmBlockedDm(context, blockedDisplayName) ||
      !context.mounted) {
    return;
  }
  final String? channelId = await _ensureDmChannel(context, ref, userId);
  if (channelId == null || !context.mounted) {
    return;
  }
  onOpened?.call();
  navigateToContent(context, RoutePaths.dmChannel(channelId));
}

Future<void> openDirectMessageInNewTab(
  BuildContext context,
  WidgetRef ref,
  String userId, {
  String? blockedDisplayName,
}) async {
  if (!await _confirmBlockedDm(context, blockedDisplayName) ||
      !context.mounted) {
    return;
  }
  final String? channelId = await _ensureDmChannel(context, ref, userId);
  if (channelId != null && context.mounted) {
    openRouteInBackgroundTab(ref.container, RoutePaths.dmChannel(channelId));
  }
}

Future<void> startDirectCallWithUser(
  BuildContext context,
  WidgetRef ref,
  String userId, {
  bool startWithVideo = false,
  String? blockedDisplayName,
}) async {
  if (!await _confirmBlockedDm(context, blockedDisplayName) ||
      !context.mounted) {
    return;
  }
  final String? channelId = await _ensureDmChannel(context, ref, userId);
  if (channelId == null || !context.mounted) {
    return;
  }
  try {
    final String? selfId = ref.read(currentUserIdProvider);
    final StartDirectVoiceCallResult result = await startDirectVoiceCall(
      ref,
      context,
      channelId,
      outboundRingRecipients: selfId == userId ? null : <String>[userId],
      startWithVideo: startWithVideo,
    );
    if (context.mounted) {
      await explainDirectCallFailure(context, result);
    }
  } on Object catch (error, stackTrace) {
    talker.error('[UserActions] start call failed: $error', error, stackTrace);
    if (context.mounted) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      await showErrorDialog(
        context,
        title: l10n.voiceJoinFailedTitle,
        body: l10n.voiceJoinCallFailed,
      );
    }
  }
}
