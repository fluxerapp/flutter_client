import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/api/transient_network_error.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/local_send_codec.dart';
import 'package:fluxer_app/features/chat/providers/core/local_sends.dart';
import 'package:fluxer_app/features/chat/providers/core/message_sender.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/abandoned_message_sends_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_system_message.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class Outbox {
  Outbox(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  late final LocalSends _sends = ref.read(localSendsProvider);

  Map<String, Message> get inFlightOptimisticMessages =>
      _sends.inFlightOptimisticMessages;

  Set<String> get _queuedSends => _sends.queuedSends;

  Map<String, List<String>> get _maybeCreatedSends => _sends.maybeCreatedSends;

  Map<String, Future<MaybeCreatedLookup>> get _maybeCreatedLookups =>
      _sends.maybeCreatedLookups;

  Set<String> get _maybeCreatedResolvers => _sends.maybeCreatedResolvers;

  Map<String, Message> get localSends => _sends.localSends;

  Map<String, RetrySendOptions> get retrySendOptions => _sends.retrySendOptions;

  void Function() attachPeer() => _sends.addPeer(
    this,
    LocalSendPeer(
      changed: _applyPeerChange,
      discarded: _applyPeerDiscard,
      holds: _holds,
      flush: flushQueuedSends,
    ),
  );

  bool _holds(String channelId) =>
      state.channelId == channelId ||
      _ctx.parked.parkedWindows.containsKey(channelId);

  bool channelHeldElsewhere(String channelId) =>
      _sends.heldElsewhere(this, channelId);

  void announceChanged(Message message) =>
      _sends.announceChanged(this, message);

  void announceDiscarded(Message message) =>
      _sends.announceDiscarded(this, message);

  void _applyPeerChange(Message message) {
    if (state.channelId != message.channelId) {
      return;
    }
    final int index = state.messages.indexWhere(
      (Message m) => m.id == message.id,
    );
    if (index == -1) {
      return;
    }
    final Message current = state.messages[index];
    if (current.deliveryState == message.deliveryState &&
        current.sendError == message.sendError) {
      return;
    }
    final List<Message> next = List<Message>.from(state.messages);
    next[index] = current.copyWith(
      deliveryState: message.deliveryState,
      sendError: message.sendError,
    );
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  void _applyPeerDiscard(Message message) {
    if (state.channelId != message.channelId) {
      return;
    }
    final List<Message>? next = _ctx.removeIds(state.messages, {message.id});
    if (next == null) {
      return;
    }
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  void trackLocalSend(Message local) {
    final String? nonce = local.clientNonce;
    if (nonce == null) {
      return;
    }
    localSends[nonce] = local;
    persistLocalSend(nonce);
  }

  void persistLocalSend(String nonce) {
    final Message? local = localSends[nonce];
    if (local == null) {
      return;
    }
    announceChanged(local);
    final String payload = encodeLocalSend(
      local,
      retrySendOptions[local.id],
      maybeCreated: local.isSending || _maybeCreatedSends.containsKey(local.id),
    );
    unawaited(
      ref
          .read(fluxerDatabaseProvider)
          .localMessageSendsDao
          .upsert(
            clientNonce: nonce,
            channelId: local.channelId,
            authorId: local.authorId,
            payloadJson: payload,
          )
          .catchError((Object error) {
            talker.warning('[ChatViewModel] local send save failed: $error');
          }),
    );
  }

  void untrackLocalSend(String? nonce) {
    if (nonce == null) {
      return;
    }
    localSends.remove(nonce);
    _maybeCreatedSends.remove(nonce);
    unawaited(
      ref
          .read(fluxerDatabaseProvider)
          .localMessageSendsDao
          .remove(nonce)
          .catchError((Object error) {
            talker.warning('[ChatViewModel] local send forget failed: $error');
          }),
    );
  }

  Future<void> restoreLocalSends(String userId) async {
    if (_sends.restoredFor == userId) {
      return;
    }
    _sends.restoredFor = userId;
    final List<db.LocalMessageSend> rows;
    try {
      rows = await ref
          .read(fluxerDatabaseProvider)
          .localMessageSendsDao
          .getForAuthor(userId);
    } on Object catch (error) {
      talker.warning('[ChatViewModel] local send restore failed: $error');
      if (_sends.restoredFor == userId) {
        _sends.restoredFor = null;
      }
      return;
    }
    if (!ref.mounted || ref.read(currentUserIdProvider) != userId) {
      return;
    }
    final String sendError = ref
        .read(appLocalizationsProvider)
        .chatMessageFailedToSend;
    final List<String> maybeCreated = <String>[];
    var restoredHere = false;
    for (final db.LocalMessageSend row in rows) {
      if (localSends.containsKey(row.clientNonce)) {
        continue;
      }
      final StoredLocalSend? stored = decodeLocalSend(
        row,
        sendError: sendError,
      );
      if (stored == null) {
        unawaited(
          ref
              .read(fluxerDatabaseProvider)
              .localMessageSendsDao
              .remove(row.clientNonce),
        );
        continue;
      }
      final Message message = stored.message;
      localSends[row.clientNonce] = message;
      final RetrySendOptions? options = stored.options;
      if (options != null) {
        retrySendOptions[message.id] = options;
      }
      if (stored.maybeCreated) {
        _maybeCreatedSends[message.id] = const <String>[];
        maybeCreated.add(message.id);
      }
      restoredHere = restoredHere || message.channelId == state.channelId;
    }
    if (restoredHere) {
      state = state.copyWith(
        write: (
          messages: mergeInFlightSends(state.channelId, state.messages),
          origin: MessagesOrigin.localMutation,
        ),
      );
    }
    for (final String id in maybeCreated) {
      unawaited(_resolveMaybeCreatedSend(id));
    }
  }

  void registerInFlightOptimisticSend(Message message) {
    final String? nonce = message.clientNonce;
    if (nonce == null) {
      return;
    }
    inFlightOptimisticMessages[nonce] = message;
  }

  void clearInFlightOptimisticSend(String clientNonce) {
    inFlightOptimisticMessages.remove(clientNonce);
  }

  void finishAttachmentUploadSession(
    String clientNonce,
    CloudUploadController uploadNotifier,
  ) {
    uploadNotifier.removeMessageUpload(clientNonce);
    clearInFlightOptimisticSend(clientNonce);
  }

  bool isMessageUploadSessionActive(String clientNonce) {
    return ref
        .read(messageUploadSessionsProvider(readAccountUserId(ref)))
        .containsKey(clientNonce);
  }

  void commitDeliveredOptimisticSend({
    required String channelId,
    required String optimisticMessageId,
    required Message sent,
  }) {
    untrackLocalSend(optimisticMessageId);
    if (state.channelId != channelId) {
      return;
    }
    final int optimisticIndex = state.messages.indexWhere(
      (Message m) => m.id == optimisticMessageId,
    );
    final List<Message> nextMessages = _ctx.sender
        .replaceOptimisticWithDelivered(
          messages: state.messages,
          optimisticId: optimisticIndex == -1 ? null : optimisticMessageId,
          delivered: sent.copyWith(
            deliveryState: MessageDeliveryState.sent,
            sendError: null,
          ),
        );
    _ctx.reads.followLiveTailAppend(nextMessages);
    state = state.copyWith(
      write: (messages: nextMessages, origin: MessagesOrigin.localMutation),
      pendingAutoAckMessageId: _ctx.reads.pendingAutoAckCovering(sent.id),
    );
  }

  List<Message> mergeInFlightSends(String channelId, List<Message> messages) {
    if (inFlightOptimisticMessages.isEmpty && localSends.isEmpty) {
      return messages;
    }
    final Set<String> existingIds = messages.map((Message m) => m.id).toSet();
    final sessions = ref.read(
      messageUploadSessionsProvider(readAccountUserId(ref)),
    );
    final List<Message> inFlight = <Message>[];
    final List<String> staleNonces = <String>[];
    for (final MapEntry<String, Message> entry
        in inFlightOptimisticMessages.entries) {
      if (!sessions.containsKey(entry.key)) {
        staleNonces.add(entry.key);
        continue;
      }
      final Message message = entry.value;
      if (message.channelId != channelId) {
        continue;
      }
      if (existingIds.contains(message.id)) {
        continue;
      }
      if (deliveredMatchForLocalSend(messages, message) != null) {
        continue;
      }
      inFlight.add(message);
    }
    for (final String nonce in staleNonces) {
      inFlightOptimisticMessages.remove(nonce);
    }
    final List<String> delivered = <String>[];
    for (final MapEntry<String, Message> entry in localSends.entries) {
      final Message message = entry.value;
      if (message.channelId != channelId || existingIds.contains(message.id)) {
        continue;
      }
      if (deliveredMatchForLocalSend(messages, message) != null) {
        delivered.add(entry.key);
        continue;
      }
      inFlight.add(message);
    }
    delivered.forEach(untrackLocalSend);
    if (inFlight.isEmpty) {
      return messages;
    }
    return mergeMessagesSorted(messages, inFlight);
  }

  bool shouldQueueSend(String channelId) =>
      ref.read(gatewayDeviceOfflineProvider) || _sends.hasQueueFor(channelId);

  void queueSend(Message local) {
    _queuedSends.add(local.id);
    _sends.scheduleFlush();
  }

  bool queueAfterNetworkFailure(Message local, Object error) {
    final bool isForward = retrySendOptions[local.id]?.forward != null;
    if (!isNetworkFailure(error) ||
        local.attachments.isNotEmpty ||
        !localSends.containsKey(local.clientNonce) ||
        !ref.read(gatewayHasAuthTokenProvider) ||
        (isForward && sendMaybeCreated(error))) {
      return false;
    }
    queueSend(local);
    return true;
  }

  void flushQueuedSendsNow() {
    _sends.resetFlushBackoff();
    flushQueuedSends();
  }

  void flushQueuedSends() {
    if (_queuedSends.isEmpty) {
      return;
    }
    if (ref.read(gatewayDeviceOfflineProvider)) {
      _sends.scheduleFlush();
      return;
    }
    _queuedSends.removeWhere((String id) => !localSends.containsKey(id));
    final Set<String> channelIds = <String>{
      for (final String id in _queuedSends) localSends[id]!.channelId,
    };
    for (final String channelId in channelIds) {
      unawaited(_flushChannel(channelId));
    }
  }

  Future<void> _flushChannel(String channelId) async {
    if (!_sends.flushingChannels.add(channelId)) {
      return;
    }
    try {
      while (ref.mounted) {
        final Message? next = _sends.nextQueuedFor(channelId);
        if (next == null) {
          break;
        }
        _queuedSends.remove(next.id);
        if (_adoptDeliveredMatch(next)) {
          continue;
        }
        await _resendLocalMessage(next);
        if (!ref.mounted && localSends.containsKey(next.id)) {
          _maybeCreatedSends.putIfAbsent(next.id, () => const <String>[]);
          _queuedSends.add(next.id);
        }
        if (_queuedSends.contains(next.id)) {
          break;
        }
      }
    } finally {
      _sends.flushingChannels.remove(channelId);
      _sends.scheduleFlush();
    }
  }

  void insertClientSystemMessage(String content) {
    if (state.channelId.isEmpty) {
      return;
    }
    final List<Message> nextMessages = List<Message>.from(state.messages)
      ..add(
        createClientSystemMessage(
          channelId: state.channelId,
          content: content,
          productName: ref.read(instanceRuntimeConfigProvider).productName,
        ),
      );
    state = state.copyWith(
      write: (messages: nextMessages, origin: MessagesOrigin.localMutation),
    );
  }

  bool insertLocalMessage(Message message) {
    if (state.channelId != message.channelId ||
        state.isLoading ||
        state.hasMoreNewerMessages ||
        state.messages.any((Message m) => m.id == message.id)) {
      return false;
    }
    state = state.copyWith(
      write: (
        messages: <Message>[...state.messages, message],
        origin: MessagesOrigin.localMutation,
      ),
    );
    return true;
  }

  void removeLocalMessage(String channelId, String messageId) {
    if (state.channelId != channelId) {
      return;
    }
    final List<Message>? next = _ctx.removeIds(state.messages, {messageId});
    if (next == null) {
      return;
    }
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  void dismissClientSystemMessage(String messageId) {
    final int messageIndex = state.messages.indexWhere(
      (Message m) => m.id == messageId,
    );
    if (messageIndex == -1 ||
        !state.messages[messageIndex].isClientSystemMessage) {
      return;
    }
    final List<Message>? next = _ctx.removeIds(state.messages, {messageId});
    if (next == null) {
      return;
    }
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  void cancelSendingMessage(String messageId) {
    final int messageIndex = state.messages.indexWhere(
      (Message m) => m.id == messageId,
    );
    if (messageIndex == -1) {
      return;
    }
    final Message message = state.messages[messageIndex];
    if (!message.isSending && !message.hasFailed) {
      return;
    }
    discardLocalSend(message);
  }

  void discardLocalSend(Message message) {
    final String? nonce = message.clientNonce;
    final List<String>? maybeCreatedFilenames = _maybeCreatedSends.remove(
      message.id,
    );
    if (nonce != null && maybeCreatedFilenames != null) {
      unawaited(
        ref
            .read(abandonedMessageSendsProvider.notifier)
            .reclaimUnseen(
              nonce: nonce,
              channelId: message.channelId,
              content: message.content,
              attachmentFilenames: maybeCreatedFilenames,
            ),
      );
    }
    if (nonce != null) {
      clearInFlightOptimisticSend(nonce);
      untrackLocalSend(nonce);
      ref
          .read(
            cloudUploadControllerProvider(
              readAccountUserId(ref),
              message.channelId,
            ).notifier,
          )
          .cancelMessageUpload(nonce);
    }
    retrySendOptions.remove(message.id);
    _queuedSends.remove(message.id);
    announceDiscarded(message);
    final List<Message>? next = _ctx.removeIds(state.messages, {message.id});
    if (next == null) {
      return;
    }
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  Future<void> retryMessageSend(String messageId) async {
    final int messageIndex = state.messages.indexWhere(
      (m) => m.id == messageId,
    );
    if (messageIndex == -1) {
      return;
    }
    final Message message = state.messages[messageIndex];
    if (!message.hasFailed || _adoptDeliveredMatch(message)) {
      return;
    }
    final Message pending = message.copyWith(
      deliveryState: MessageDeliveryState.sending,
      sendError: null,
    );
    final List<Message> pendingMessages = List<Message>.from(state.messages);
    pendingMessages[messageIndex] = pending;
    state = state.copyWith(
      write: (messages: pendingMessages, origin: MessagesOrigin.localMutation),
      errorMessage: null,
    );
    await _resendLocalMessage(message);
  }

  bool _adoptDeliveredMatch(Message message) {
    final Message? alreadyDelivered = deliveredMatchForLocalSend(
      state.messages,
      message,
    );
    if (alreadyDelivered == null) {
      return false;
    }
    retrySendOptions.remove(message.id);
    untrackLocalSend(message.clientNonce);
    state = state.copyWith(
      write: (
        messages: _ctx.sender.replaceOptimisticWithDelivered(
          messages: state.messages,
          optimisticId: message.id,
          delivered: alreadyDelivered,
        ),
        origin: MessagesOrigin.localMutation,
      ),
      errorMessage: null,
    );
    return true;
  }

  Future<bool> adoptMaybeCreatedSend(
    String optimisticMessageId,
    Object error,
    List<String> attachmentFilenames,
  ) async {
    if (!sendMaybeCreated(error)) {
      return false;
    }
    _maybeCreatedSends[optimisticMessageId] = attachmentFilenames;
    if (error is DioException &&
        error.response == null &&
        error.type != DioExceptionType.receiveTimeout) {
      return false;
    }
    return await _resolveMaybeCreatedSend(optimisticMessageId);
  }

  Future<bool> _resolveMaybeCreatedSend(String optimisticMessageId) async {
    final MaybeCreatedLookup lookup = await _lookupMaybeCreatedSend(
      optimisticMessageId,
    );
    if (lookup.error != null) {
      unawaited(_retryMaybeCreatedLookup(optimisticMessageId));
    }
    return lookup.adopted;
  }

  Future<void> _retryMaybeCreatedLookup(String optimisticMessageId) async {
    if (!_maybeCreatedResolvers.add(optimisticMessageId)) {
      return;
    }
    try {
      for (final Duration delay in _kMaybeCreatedLookupBackoff) {
        await Future<void>.delayed(delay);
        if (!ref.mounted ||
            !_maybeCreatedSends.containsKey(optimisticMessageId)) {
          return;
        }
        final MaybeCreatedLookup lookup = await _lookupMaybeCreatedSend(
          optimisticMessageId,
        );
        if (lookup.error == null) {
          return;
        }
      }
    } finally {
      _maybeCreatedResolvers.remove(optimisticMessageId);
    }
  }

  Future<MaybeCreatedLookup> _lookupMaybeCreatedSend(
    String optimisticMessageId,
  ) {
    final Future<MaybeCreatedLookup>? running =
        _maybeCreatedLookups[optimisticMessageId];
    if (running != null) {
      return running;
    }
    final Future<MaybeCreatedLookup> lookup = _runMaybeCreatedLookup(
      optimisticMessageId,
    );
    _maybeCreatedLookups[optimisticMessageId] = lookup;
    unawaited(
      lookup.whenComplete(() {
        if (identical(_maybeCreatedLookups[optimisticMessageId], lookup)) {
          unawaited(_maybeCreatedLookups.remove(optimisticMessageId));
        }
      }),
    );
    return lookup;
  }

  Message? _unsentLocalMessage(String optimisticMessageId) {
    for (final Message message in state.messages) {
      if (message.id == optimisticMessageId) {
        return message;
      }
    }
    return localSends[optimisticMessageId] ??
        inFlightOptimisticMessages[optimisticMessageId];
  }

  Future<MaybeCreatedLookup> _runMaybeCreatedLookup(
    String optimisticMessageId,
  ) async {
    const MaybeCreatedLookup absent = (adopted: false, error: null);
    final List<String>? attachmentFilenames =
        _maybeCreatedSends[optimisticMessageId];
    final Message? local = _unsentLocalMessage(optimisticMessageId);
    final String? nonce = local?.clientNonce;
    if (attachmentFilenames == null || local == null || nonce == null) {
      return absent;
    }
    final MessageRepository repository = ref.read(messageRepositoryProvider);
    try {
      final String? messageId = await repository.findUnseenOwnSend(
        channelId: local.channelId,
        clientNonce: nonce,
        content: local.content,
        attachmentFilenames: attachmentFilenames,
      );
      if (messageId == null) {
        return absent;
      }
      final Message sent = await repository.fetchMessage(
        channelId: local.channelId,
        messageId: messageId,
      );
      if (!ref.mounted ||
          _maybeCreatedSends.remove(optimisticMessageId) == null) {
        return absent;
      }
      retrySendOptions.remove(optimisticMessageId);
      _queuedSends.remove(optimisticMessageId);
      ref
          .read(
            cloudUploadControllerProvider(
              readAccountUserId(ref),
              local.channelId,
            ).notifier,
          )
          .removeMessageUpload(nonce);
      clearInFlightOptimisticSend(nonce);
      commitDeliveredOptimisticSend(
        channelId: local.channelId,
        optimisticMessageId: optimisticMessageId,
        sent: sent,
      );
      return (adopted: true, error: null);
    } on Object catch (error) {
      talker.warning('[ChatViewModel] maybe-created lookup failed: $error');
      return (adopted: false, error: error);
    }
  }

  bool _insideSendNonceDedupeWindow(Message message) {
    final int? sentAtMs = snowflakeTimestampMsOrNull(message.clientNonce);
    return sentAtMs != null &&
        DateTime.now().millisecondsSinceEpoch - sentAtMs <
            _kSendNonceDedupeWindow.inMilliseconds;
  }

  Future<void> _resendLocalMessage(Message message) async {
    if (_maybeCreatedSends.containsKey(message.id) &&
        !_insideSendNonceDedupeWindow(message)) {
      final MaybeCreatedLookup lookup = await _lookupMaybeCreatedSend(
        message.id,
      );
      if (!ref.mounted ||
          lookup.adopted ||
          !_maybeCreatedSends.containsKey(message.id)) {
        return;
      }
      final Object? error = lookup.error;
      if (error != null) {
        if (queueAfterNetworkFailure(message, error)) {
          return;
        }
        _ctx.sender.handleSendFailure(message.id, error);
        _ctx.sender.recordLocalSendFailure(message);
        return;
      }
    }
    final RetrySendOptions? options = retrySendOptions[message.id];
    final String? uploadNonce = message.clientNonce;
    if (uploadNonce != null && isMessageUploadSessionActive(uploadNonce)) {
      registerInFlightOptimisticSend(
        message.copyWith(
          deliveryState: MessageDeliveryState.sending,
          sendError: null,
        ),
      );
      await _ctx.sender.completeSendWithAttachments(
        channelId: message.channelId,
        outgoingText: message.content,
        replyToId: message.replyToId,
        replyMention: options?.replyMention ?? true,
        clientNonce: uploadNonce,
        stickerIds: message.stickers.map((MessageSticker s) => s.id).toList(),
        favoriteItemId: options?.favoriteItemId,
        optimisticMessageId: message.id,
        uploadNotifier: ref.read(
          cloudUploadControllerProvider(
            readAccountUserId(ref),
            message.channelId,
          ).notifier,
        ),
        messageFlags: message.flags,
        tts: options?.tts ?? false,
      );
      return;
    }
    final String? trackedNonce = localSends.containsKey(message.clientNonce)
        ? message.clientNonce
        : null;
    if (trackedNonce != null) {
      localSends[trackedNonce] = message.copyWith(
        deliveryState: MessageDeliveryState.sending,
        sendError: null,
      );
      persistLocalSend(trackedNonce);
    }
    final ForwardSource? forward = options?.forward;
    try {
      final String clientNonce =
          message.clientNonce ?? clientNonceGenerator.next();
      final DateTime sendStartedAt = DateTime.now();
      final Message sent = forward != null
          ? await _ctx.sender.sendForward(message, forward)
          : await sendWithRateLimitRetry(
              () => ref
                  .read(messageRepositoryProvider)
                  .sendMessage(
                    channelId: message.channelId,
                    content: message.content,
                    replyToId: message.replyToId,
                    replyMention: options?.replyMention ?? true,
                    clientNonce: clientNonce,
                    stickerIds: message.stickers
                        .map((MessageSticker s) => s.id)
                        .toList(),
                    favoriteItemId: options?.favoriteItemId,
                    messageFlags: message.flags,
                    tts: options?.tts ?? false,
                    poll: options?.poll,
                  ),
            );
      if (!ref.mounted) {
        return;
      }
      retrySendOptions.remove(message.id);
      if (forward == null) {
        _ctx.sender.recordSentExpressions(
          content: message.content,
          stickerIds: message.stickers.map((MessageSticker s) => s.id).toList(),
        );
      }
      commitDeliveredOptimisticSend(
        channelId: message.channelId,
        optimisticMessageId: message.id,
        sent: sent,
      );
      unawaited(
        _ctx.sender.recordSlowmodeSendOnSuccess(
          message.channelId,
          sent.timestamp,
          sendStartedAt,
        ),
      );
    } on Object catch (e) {
      debugPrint('[ChatViewModel] Retry failed: $e');
      if (!ref.mounted) {
        return;
      }
      if (forward == null &&
          await adoptMaybeCreatedSend(message.id, e, const <String>[])) {
        return;
      }
      if (!ref.mounted || queueAfterNetworkFailure(message, e)) {
        return;
      }
      _ctx.sender.handleSendFailure(message.id, e);
      _ctx.sender.recordLocalSendFailure(message);
    }
  }

  void reset() => _sends.resetFor(ref.read(currentUserIdProvider));
}

const List<Duration> _kMaybeCreatedLookupBackoff = <Duration>[
  Duration(seconds: 2),
  Duration(seconds: 5),
  Duration(seconds: 15),
  Duration(seconds: 30),
  Duration(minutes: 1),
];

const Duration _kSendNonceDedupeWindow = Duration(minutes: 4);
