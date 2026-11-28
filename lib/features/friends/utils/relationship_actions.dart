import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

Future<void> confirmRemoveFriend(
  BuildContext context,
  WidgetRef ref, {
  required String userId,
  required String displayName,
  bool skipConfirm = false,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return _confirmRelationshipAction(
    context,
    ref,
    skipConfirm: skipConfirm,
    title: l10n.userProfileRemoveFriendConfirmTitle,
    description: l10n.userProfileRemoveFriendConfirmDescription(displayName),
    confirmLabel: l10n.userMenuRemoveFriend,
    isDanger: true,
    errorAction: ApiErrorAction.removeFriend,
    action: () => ref.read(friendRepositoryProvider).removeRelationship(userId),
  );
}

Future<void> confirmBlockUser(
  BuildContext context,
  WidgetRef ref, {
  required String userId,
  required String displayName,
  bool skipConfirm = false,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return _confirmRelationshipAction(
    context,
    ref,
    skipConfirm: skipConfirm,
    title: l10n.userProfileBlockConfirmTitle,
    description: l10n.userProfileBlockConfirmDescription(displayName),
    confirmLabel: l10n.userMenuBlock,
    isDanger: true,
    errorAction: ApiErrorAction.blockUser,
    action: () => ref.read(friendRepositoryProvider).blockUser(userId),
  );
}

Future<void> confirmUnblockUser(
  BuildContext context,
  WidgetRef ref, {
  required String userId,
  required String displayName,
  bool skipConfirm = false,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return _confirmRelationshipAction(
    context,
    ref,
    skipConfirm: skipConfirm,
    title: l10n.userProfileUnblockConfirmTitle,
    description: l10n.userProfileUnblockConfirmDescription(displayName),
    confirmLabel: l10n.userMenuUnblock,
    isDanger: false,
    errorAction: ApiErrorAction.unblockUser,
    action: () => ref.read(friendRepositoryProvider).removeRelationship(userId),
  );
}

Future<void> sendFriendRequestTo(
  WidgetRef ref,
  FluxerLocalizations l10n,
  String userId,
) async {
  try {
    await ref.read(friendRepositoryProvider).sendFriendRequest(userId);
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.dmFriendRequestSentToast,
            variant: FluxerToastVariant.success,
          ),
        );
  } on Object catch (error) {
    await showApiErrorFromRoot(ApiErrorAction.sendFriendRequest, error);
  }
}

Future<void> acceptFriendRequestFrom(WidgetRef ref, String userId) =>
    _runRelationshipAction(
      ref,
      ApiErrorAction.acceptFriendRequest,
      () => ref.read(friendRepositoryProvider).acceptFriendRequest(userId),
    );

Future<void> ignoreFriendRequestFrom(WidgetRef ref, String userId) =>
    _runRelationshipAction(
      ref,
      ApiErrorAction.ignoreFriendRequest,
      () => ref.read(friendRepositoryProvider).removeRelationship(userId),
    );

Future<void> cancelFriendRequestTo(WidgetRef ref, String userId) =>
    _runRelationshipAction(
      ref,
      ApiErrorAction.cancelFriendRequest,
      () => ref.read(friendRepositoryProvider).removeRelationship(userId),
    );

Future<void> _runRelationshipAction(
  WidgetRef ref,
  ApiErrorAction errorAction,
  Future<void> Function() action,
) async {
  try {
    await action();
    ref.invalidate(friendsListProvider);
  } on Object catch (error, stackTrace) {
    talker.error('[Relationship] action failed: $error', error, stackTrace);
    await showApiErrorFromRoot(errorAction, error);
  }
}

Future<void> _confirmRelationshipAction(
  BuildContext context,
  WidgetRef ref, {
  required bool skipConfirm,
  required String title,
  required String description,
  required String confirmLabel,
  required bool isDanger,
  required ApiErrorAction errorAction,
  required Future<void> Function() action,
}) async {
  if (skipConfirm) {
    await _runRelationshipAction(ref, errorAction, action);
    return;
  }
  await FluxerConfirmModal.show(
    context,
    title: title,
    description: description,
    confirmLabel: confirmLabel,
    isDanger: isDanger,
    useRootNavigator: true,
    body: usesDesktopPointerUi(context) ? const FluxerShiftSkipTip() : null,
    onConfirm: () =>
        unawaited(_runRelationshipAction(ref, errorAction, action)),
  );
}
