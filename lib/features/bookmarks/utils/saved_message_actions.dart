import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/bookmarks/data/saved_messages_repository.dart';
import 'package:fluxer_app/features/bookmarks/providers/saved_messages_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/constants.dart';

Future<void> toggleSavedMessageBookmark({
  required WidgetRef ref,
  required FluxerLocalizations l10n,
  required String channelId,
  required String messageId,
}) async {
  final SavedMessagesRepository repository = ref.read(
    savedMessagesRepositoryProvider,
  );
  final FluxerDatabase database = ref.read(fluxerDatabaseProvider);
  if (_savedStateIsStale(database, messageId) ||
      _checksOf(database).refreshes.containsKey(messageId)) {
    await _refreshSavedState(ref, channelId: channelId, messageId: messageId);
  }
  if (await database.savedMessageDao.isSaved(messageId)) {
    await _unsaveMessageBookmark(ref: ref, l10n: l10n, messageId: messageId);
    return;
  }
  try {
    await repository.saveMessage(channelId: channelId, messageId: messageId);
  } on Object catch (error) {
    await _showBookmarkError(ref, error);
    return;
  }
  _showBookmarkToast(ref, l10n, added: true);
}

Future<void> _unsaveMessageBookmark({
  required WidgetRef ref,
  required FluxerLocalizations l10n,
  required String messageId,
}) async {
  try {
    await ref.read(savedMessagesRepositoryProvider).unsaveMessage(messageId);
  } on Object catch (error) {
    await _showBookmarkError(ref, error);
    return;
  }
  _showBookmarkToast(ref, l10n, added: false);
}

Future<void> _showBookmarkError(WidgetRef ref, Object error) {
  return showApiErrorFromRoot(
    ApiErrorAction.saveBookmark,
    error,
    details: ApiErrorDetails(
      count: ref.read(instanceLimitProvider(LimitKeys.maxBookmarks)),
    ),
  );
}

void _showBookmarkToast(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required bool added,
}) {
  ref
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: added
              ? l10n.savedMessagesAddedToast
              : l10n.savedMessagesRemovedToast,
          variant: FluxerToastVariant.success,
        ),
      );
}

const Duration _kSavedStateStaleAfter = Duration(minutes: 10);
const int _kSavedStateCheckLimit = 500;

class _SavedStateChecks {
  final Map<String, DateTime> checkedAt = <String, DateTime>{};
  final Map<String, Future<void>> refreshes = <String, Future<void>>{};
}

final Expando<_SavedStateChecks> _savedStateChecks =
    Expando<_SavedStateChecks>();

_SavedStateChecks _checksOf(FluxerDatabase database) =>
    _savedStateChecks[database] ??= _SavedStateChecks();

void forgetSavedStateChecks(FluxerDatabase database) =>
    _checksOf(database).checkedAt.clear();

bool _savedStateIsStale(FluxerDatabase database, String messageId) {
  final DateTime? checked = _checksOf(database).checkedAt[messageId];
  return checked == null ||
      DateTime.now().difference(checked) >= _kSavedStateStaleAfter;
}

void _noteSavedStateChecked(FluxerDatabase database, String messageId) {
  final Map<String, DateTime> checkedAt = _checksOf(database).checkedAt
    ..remove(messageId);
  if (checkedAt.length >= _kSavedStateCheckLimit) {
    checkedAt.remove(checkedAt.keys.first);
  }
  checkedAt[messageId] = DateTime.now();
}

Future<void> _refreshSavedState(
  WidgetRef ref, {
  required String channelId,
  required String messageId,
}) {
  final FluxerDatabase database = ref.read(fluxerDatabaseProvider);
  final Map<String, Future<void>> refreshes = _checksOf(database).refreshes;
  final Future<void>? inFlight = refreshes[messageId];
  if (inFlight != null) {
    return inFlight;
  }
  final Future<void> refresh = _requestSavedState(
    ref.read(savedMessagesRepositoryProvider),
    database,
    channelId: channelId,
    messageId: messageId,
  );
  refreshes[messageId] = refresh;
  unawaited(refresh.whenComplete(() => refreshes.remove(messageId)));
  return refresh;
}

Future<void> _requestSavedState(
  SavedMessagesRepository repository,
  FluxerDatabase database, {
  required String channelId,
  required String messageId,
}) async {
  try {
    final bool? saved = await repository.fetchSavedState(
      channelId: channelId,
      messageId: messageId,
    );
    if (saved == null) {
      return;
    }
    _noteSavedStateChecked(database, messageId);
    if (saved) {
      await database.savedMessageDao.addSavedMessage(messageId);
    } else {
      await database.savedMessageDao.removeSavedMessage(messageId);
    }
  } on Object catch (error) {
    talker.warning('[Bookmarks] Saved state refresh failed: $error');
  }
}

void refreshSavedStateIfStale(WidgetRef ref, Message message) {
  final FluxerDatabase database = ref.read(fluxerDatabaseProvider);
  if (message.deliveryState != MessageDeliveryState.sent ||
      !message.supportsInteractiveActions ||
      !_savedStateIsStale(database, message.id)) {
    return;
  }
  _noteSavedStateChecked(database, message.id);
  unawaited(
    _refreshSavedState(
      ref,
      channelId: message.channelId,
      messageId: message.id,
    ),
  );
}
