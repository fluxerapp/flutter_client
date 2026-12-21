import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/api/retry_after.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/push/apns/apns_mobile_device_registration.dart';
import 'package:fluxer_app/core/push/notification/permission.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/message_mention_resolver.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show isThreadChannelType;
import 'package:fluxer_app/features/channels/providers/read_state_repository_provider.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/api_attachment_metadata.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/domain/message_upload_send_cancelled_exception.dart';
import 'package:fluxer_app/features/chat/domain/message_upload_session.dart';
import 'package:fluxer_app/features/chat/domain/pending_attachment.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/local_send_codec.dart';
import 'package:fluxer_app/features/chat/providers/core/local_sends.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/messages/abandoned_message_sends_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sent_expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/indicator_shake_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/rate_limited_alert_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/services/upload_keep_alive.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/attachments/uploading_attachment_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_constants.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_command.dart';
import 'package:fluxer_app/features/chat/utils/composer/guild_composer_barrier_l10n.dart';
import 'package:fluxer_app/features/chat/utils/composer/slowmode_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_system_message.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/chat/utils/messages/send_failure_messages.dart';
import 'package:fluxer_app/features/chat/utils/messages/url_sanitization_utils.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/synced_extras_preferences_provider.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_app/shared/utils/emoji/emoticon_conversion.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MessageSender {
  MessageSender(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Future<void> _sendPreparation = Future<void>.value();

  final UploadKeepAlive _uploadKeepAlive = UploadKeepAlive();

  final Set<String> _preparingSendKeys = <String>{};

  Future<void> sendMessage({
    String? text,
    bool tts = false,
    List<String> stickerIds = const <String>[],
  }) async {
    await _sendContent(
      text ?? state.messageText.trim(),
      clearMessageText: true,
      tts: tts,
      stickerIds: stickerIds,
    );
  }

  Future<void> sendStickerMessage(StickerEntry sticker) => _sendContent(
    state.messageText.trim(),
    clearMessageText: true,
    stickerIds: [sticker.id],
  );

  Future<void> sendFavoriteMemeMessage(FavoriteMeme meme) =>
      _sendContent('', clearMessageText: true, favoriteMemeId: meme.id);

  Future<void> sendFavoriteItemMessage(FavoriteItem item) =>
      _sendContent('', clearMessageText: true, favoriteItemId: item.id);

  Future<void> sendStandaloneMessage(String content) =>
      _sendContent(content.trim(), clearMessageText: false);

  Future<void> sendPoll({
    required String channelId,
    required PollCreateRequest poll,
  }) => _afterPreparingSends(() async {
    if (state.channelId != channelId) {
      _notifySendBlocked(_SendBlockReason.channelNotReady);
      return;
    }
    final bool sent = await _sendContentInner(
      '',
      claimNonce: null,
      clearMessageText: false,
      poll: poll,
    );
    if (sent) {
      unawaited(_askForPushPermissionAfterSend());
    }
  });

  Future<void> forwardMessage({
    required String sourceChannelId,
    required String sourceMessageId,
    required List<String> destinationChannelIds,
    String? sourceGuildId,
    List<String>? attachmentIds,
    List<int>? embedIndices,
    String? comment,
  }) async {
    final ForwardSource source = ForwardSource(
      channelId: sourceChannelId,
      messageId: sourceMessageId,
      guildId: sourceGuildId,
      attachmentIds: attachmentIds,
      embedIndices: embedIndices,
    );
    final ({String content, int flags})? normalizedComment = comment == null
        ? null
        : _normalizeOutgoing(comment);
    final int flags = normalizedComment?.flags ?? 0;
    final Message? sourceMessage = await _loadForwardSource(
      sourceChannelId,
      sourceMessageId,
    );
    final MessageSnapshot? snapshot = sourceMessage?.toForwardSnapshot(
      attachmentIds: attachmentIds,
      embedIndices: embedIndices,
    );
    final String? currentUserId = ref.read(currentUserIdProvider);
    final db.User? currentUser = currentUserId == null
        ? null
        : await ref
              .read(fluxerDatabaseProvider)
              .userDao
              .getUserById(currentUserId);
    if (!ref.mounted) {
      return;
    }
    final bool hasGlobalName =
        currentUser?.globalName?.trim().isNotEmpty ?? false;
    final String authorName = hasGlobalName
        ? currentUser!.globalName!
        : currentUser?.username ?? 'You';
    Message optimistic(String channelId, String content) =>
        _buildOptimisticMessage(
          channelId: channelId,
          content: content,
          replyToId: null,
          stickerIds: const <String>[],
          currentUserId: currentUserId,
          authorName: authorName,
          authorAvatar: currentUser?.avatar,
          authorAvatarColor: currentUser?.avatarColor,
          authorIsBot: currentUser?.bot ?? false,
          authorIsSystem: currentUser?.system ?? false,
          clientNonce: clientNonceGenerator.next(),
          flags: flags,
        );
    final List<Message> shownHere = <Message>[];
    for (final String channelId in destinationChannelIds) {
      final Message forward = optimistic(channelId, '').copyWith(
        messageReference: MessageReference(
          channelId: sourceChannelId,
          messageId: sourceMessageId,
          guildId: sourceGuildId,
          type: MessageReferenceType.forward,
        ),
        messageSnapshots: snapshot == null
            ? const <MessageSnapshot>[]
            : <MessageSnapshot>[snapshot],
      );
      final String commentText = normalizedComment?.content ?? '';
      final Message? commentMessage = commentText.isEmpty
          ? null
          : optimistic(channelId, commentText);
      _ctx.outbox.retrySendOptions[forward.id] = RetrySendOptions(
        replyMention: false,
        forward: source,
      );
      for (final Message local in <Message>[forward, ?commentMessage]) {
        _ctx.outbox.trackLocalSend(local);
        if (state.channelId == channelId) {
          shownHere.add(local);
        }
      }
      unawaited(
        _deliverForward(
          forward: forward,
          comment: commentMessage,
          source: source,
        ),
      );
    }
    if (shownHere.isEmpty) {
      return;
    }
    state = state.copyWith(
      write: (
        messages: [...state.messages, ...shownHere],
        origin: MessagesOrigin.ownSend,
      ),
      errorMessage: null,
      scrollToBottomSignal: _ctx.navigation.scrollToBottomSignalAfterSend(),
      stickyUnreadMessageId: null,
      pendingAutoAckMessageId: _ctx.reads.pendingAutoAckCovering(
        shownHere.last.id,
      ),
    );
  }

  Future<Message?> _loadForwardSource(
    String channelId,
    String messageId,
  ) async {
    for (final Message message in state.messages) {
      if (message.channelId == channelId && message.id == messageId) {
        return message;
      }
    }
    final db.Message? row = await ref
        .read(fluxerDatabaseProvider)
        .messageDao
        .getMessage(channelId, messageId);
    return row == null ? null : Message.fromRow(row);
  }

  Future<Message> sendForward(Message forward, ForwardSource source) {
    return sendWithRateLimitRetry(
      () => ref
          .read(messageRepositoryProvider)
          .sendForward(
            channelId: forward.channelId,
            sourceChannelId: source.channelId,
            sourceMessageId: source.messageId,
            sourceGuildId: source.guildId,
            attachmentIds: source.attachmentIds,
            embedIndices: source.embedIndices,
            clientNonce: forward.clientNonce!,
            messageFlags: forward.flags,
          ),
    );
  }

  Future<void> _deliverForward({
    required Message forward,
    required Message? comment,
    required ForwardSource source,
  }) async {
    final String channelId = forward.channelId;
    final DateTime sendStartedAt = DateTime.now();
    try {
      final Message sent = await sendForward(forward, source);
      if (!ref.mounted) {
        return;
      }
      _settleLocalSend(forward, sent);
      unawaited(
        recordSlowmodeSendOnSuccess(channelId, sent.timestamp, sendStartedAt),
      );
    } on Object catch (error, st) {
      talker.error(
        '[ChatViewModel] forward api_error channelId=$channelId',
        error,
        st,
      );
      if (!ref.mounted) {
        return;
      }
      _failLocalSend(forward, error);
      if (comment != null) {
        _markLocalSendFailed(comment);
      }
      return;
    }
    if (comment == null ||
        !_ctx.outbox.localSends.containsKey(comment.clientNonce)) {
      return;
    }
    try {
      final Message sent = await sendWithRateLimitRetry(
        () => ref
            .read(messageRepositoryProvider)
            .sendMessage(
              channelId: channelId,
              content: comment.content,
              clientNonce: comment.clientNonce,
              messageFlags: comment.flags,
            ),
      );
      if (!ref.mounted) {
        return;
      }
      _settleLocalSend(comment, sent);
    } on Object catch (error, st) {
      talker.error(
        '[ChatViewModel] forward comment api_error channelId=$channelId',
        error,
        st,
      );
      if (!ref.mounted) {
        return;
      }
      _failLocalSend(comment, error);
    }
  }

  void _settleLocalSend(Message local, Message sent) {
    _ctx.outbox.retrySendOptions.remove(local.id);
    _ctx.outbox.commitDeliveredOptimisticSend(
      channelId: local.channelId,
      optimisticMessageId: local.id,
      sent: sent,
    );
  }

  void _failLocalSend(Message local, Object error) {
    if (!_ctx.outbox.localSends.containsKey(local.clientNonce)) {
      return;
    }
    if (state.channelId != local.channelId) {
      _markLocalSendFailed(local);
      _syncSlowmodeFromSendError(error, local.channelId);
      _showUnexpectedSendError();
      return;
    }
    handleSendFailure(local.id, error);
    recordLocalSendFailure(local);
  }

  void recordLocalSendFailure(Message local) {
    final String? nonce = local.clientNonce;
    if (nonce == null || !_ctx.outbox.localSends.containsKey(nonce)) {
      return;
    }
    final int index = state.messages.indexWhere(
      (Message m) => m.id == local.id,
    );
    _ctx.outbox.localSends[nonce] = index == -1
        ? _failedLocalSend(local)
        : state.messages[index];
    _ctx.outbox.persistLocalSend(nonce);
  }

  void _markLocalSendFailed(Message local) {
    final String? nonce = local.clientNonce;
    if (nonce == null || !_ctx.outbox.localSends.containsKey(nonce)) {
      return;
    }
    final Message failed = _failedLocalSend(local);
    _ctx.outbox.localSends[nonce] = failed;
    _ctx.outbox.persistLocalSend(nonce);
    if (state.channelId != local.channelId) {
      return;
    }
    final int index = state.messages.indexWhere(
      (Message m) => m.id == local.id,
    );
    if (index == -1) {
      return;
    }
    final List<Message> nextMessages = List<Message>.from(state.messages);
    nextMessages[index] = failed;
    state = state.copyWith(
      write: (messages: nextMessages, origin: MessagesOrigin.localMutation),
    );
  }

  Message _failedLocalSend(Message local) => local.copyWith(
    deliveryState: MessageDeliveryState.failed,
    sendError: ref.read(appLocalizationsProvider).chatMessageFailedToSend,
  );

  Future<void> sendVoiceMessage({
    required String filePath,
    required int duration,
    required String waveform,
  }) => _afterPreparingSends(
    () => _sendVoiceMessageInner(
      filePath: filePath,
      duration: duration,
      waveform: waveform,
    ),
  );

  String maybeSanitizeOutgoing(String text) {
    if (text.isEmpty) {
      return text;
    }
    final String converted =
        ref.read(syncedExtrasPreferencesProvider).convertEmoticons
        ? convertEmoticonsToEmoji(text)
        : text;
    if (!ref.read(chatPreferencesProvider).sanitizeUrls) {
      return converted;
    }
    return sanitizeUrlsInContent(converted);
  }

  ({String content, int flags}) _normalizeOutgoing(String text) {
    final ({String content, int flags}) silent = stripSilentPrefix(text);
    final String sanitized = maybeSanitizeOutgoing(silent.content);
    return (
      content: hasVisibleContent(sanitized) ? sanitized : '',
      flags: silent.flags,
    );
  }

  Future<void> _sendContent(
    String text, {
    required bool clearMessageText,
    List<String> stickerIds = const [],
    String? favoriteMemeId,
    String? favoriteItemId,
    bool tts = false,
  }) async {
    if (state.editingMessage != null) {
      try {
        await _ctx.edits.saveEditedMessage(text: text);
      } on Object catch (error, st) {
        talker.error('[ChatViewModel] edit failed unexpectedly', error, st);
        _showUnexpectedSendError();
      }
      return;
    }
    final String? claimNonce = _claimComposerFiles();
    final String key = <String?>[
      text,
      favoriteMemeId,
      favoriteItemId,
      ...stickerIds,
    ].join('\u0000');
    if (claimNonce == null && _preparingSendKeys.contains(key)) {
      return;
    }
    _preparingSendKeys.add(key);
    try {
      await _afterPreparingSends(() async {
        bool consumed = false;
        try {
          consumed = await _sendContentInner(
            text,
            claimNonce: claimNonce,
            clearMessageText: clearMessageText,
            stickerIds: stickerIds,
            favoriteMemeId: favoriteMemeId,
            favoriteItemId: favoriteItemId,
            tts: tts,
          );
          if (consumed) {
            unawaited(_askForPushPermissionAfterSend());
          }
        } finally {
          if (!consumed && claimNonce != null) {
            _returnClaim(claimNonce);
          }
        }
      });
    } finally {
      _preparingSendKeys.remove(key);
    }
  }

  Future<void> _askForPushPermissionAfterSend() async {
    final bool asked;
    try {
      asked = await requestPushNotificationPermissionAfterFirstSend();
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[ChatViewModel] push permission after send failed',
        error,
        stackTrace,
      );
      return;
    }
    if (!asked || !ref.mounted) {
      return;
    }
    ref
      ..invalidate(pushNotificationPermissionGrantedProvider)
      ..invalidate(pushNotificationRequiresSystemSettingsProvider);
    unawaited(ref.read(apnsMobileDeviceRegistrationProvider.notifier).sync());
  }

  Future<void> _afterPreparingSends(Future<void> Function() prepare) {
    final Future<void> previous = _sendPreparation;
    final Future<void> next = previous.then((_) async {
      try {
        await prepare();
      } on Object catch (error, st) {
        talker.error('[ChatViewModel] send failed unexpectedly', error, st);
        _showUnexpectedSendError();
      }
    });
    _sendPreparation = next;
    return next;
  }

  String? _claimComposerFiles() {
    final String channelId = state.channelId;
    if (channelId.isEmpty || state.editingMessage != null) {
      return null;
    }
    final CloudUploadController uploads = ref.read(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
    );
    final String nonce = clientNonceGenerator.next();
    return uploads.claimForMessage(nonce).isEmpty ? null : nonce;
  }

  void _returnClaim(String nonce) {
    final MessageUploadSession? session = ref.read(
      messageUploadSessionsProvider(readAccountUserId(ref)),
    )[nonce];
    if (session == null) {
      return;
    }
    ref
        .read(
          cloudUploadControllerProvider(
            readAccountUserId(ref),
            session.channelId,
          ).notifier,
        )
        .returnClaim(nonce);
  }

  Future<void> _sendVoiceMessageInner({
    required String filePath,
    required int duration,
    required String waveform,
  }) async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      _notifySendBlocked(_SendBlockReason.channelNotReady);
      return;
    }
    if (state.editingMessage != null) {
      return;
    }
    final GuildComposerAccess? guildBlock = await _ctx.drafts
        .resolveGuildComposerBlock(channelId);
    if (guildBlock != null) {
      _notifySendBlocked(_SendBlockReason.guildAccess, guildBlock: guildBlock);
      return;
    }
    final db.Channel? channelRow = await ref
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(channelId);
    final String guildId = channelRow?.guildId ?? '';
    ChannelPermissionBitsOutcome? permissionOutcome;
    if (guildId.isNotEmpty) {
      permissionOutcome =
          await computeEffectiveGuildChannelPermissionBitsOutcome(
            ref: ref,
            channelId: channelId,
          );
    }
    final int rateLimit = channelRow?.rateLimitPerUser ?? 0;
    final Duration? slowmodeRemaining = _activeSlowmodeRemaining(
      channelId: channelId,
      rateLimit: rateLimit,
      permissionOutcome: permissionOutcome,
    );
    if (slowmodeRemaining != null) {
      _notifySendBlocked(
        _SendBlockReason.slowmode,
        remaining: slowmodeRemaining,
      );
      return;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    final db.User? currentUser = currentUserId == null
        ? null
        : await ref
              .read(fluxerDatabaseProvider)
              .userDao
              .getUserById(currentUserId);
    final bool hasGlobalName =
        currentUser?.globalName?.trim().isNotEmpty ?? false;
    final String authorName = hasGlobalName
        ? currentUser!.globalName!
        : currentUser?.username ?? 'You';
    final CloudUploadController uploadNotifier = ref.read(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
    );
    final String clientNonce = clientNonceGenerator.next();
    final FileUploadValidationResult validation = await uploadNotifier
        .claimVoiceMessage(
          nonce: clientNonce,
          file: XFile(filePath, name: kVoiceMessageFilename),
          duration: duration,
          waveform: waveform,
        );
    if (!validation.isValid) {
      _showUnexpectedSendError();
      return;
    }
    final String? replyToId = state.replyingTo?.id;
    final bool replyMention = state.replyMentioning;
    final List<PendingAttachment> claimed =
        ref
            .read(
              messageUploadSessionsProvider(readAccountUserId(ref)),
            )[clientNonce]
            ?.attachments ??
        const <PendingAttachment>[];
    if (claimed.isEmpty) {
      return;
    }
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final List<Attachment> optimisticAttachments =
        buildUploadingPlaceholderAttachments(
          claimed: claimed,
          labelForMultiple: l10n.chatUploadingAttachmentsSummary,
        );
    final Message optimisticMessage = _buildOptimisticMessage(
      channelId: channelId,
      content: '',
      replyToId: replyToId,
      stickerIds: const <String>[],
      currentUserId: currentUserId,
      authorName: authorName,
      authorAvatar: currentUser?.avatar,
      authorAvatarColor: currentUser?.avatarColor,
      authorIsBot: currentUser?.bot ?? false,
      authorIsSystem: currentUser?.system ?? false,
      clientNonce: clientNonce,
      attachments: optimisticAttachments,
      mentionedUserIds: replyMention && state.replyingTo != null
          ? <String>[state.replyingTo!.authorId]
          : const <String>[],
      flags: MessageFlagBits.voiceMessage,
    );
    _ctx.outbox.retrySendOptions[optimisticMessage.id] = RetrySendOptions(
      replyMention: replyMention,
    );
    state = state.copyWith(
      replyingTo: null,
      replyMentioning: false,
      write: (
        messages: [...state.messages, optimisticMessage],
        origin: MessagesOrigin.ownSend,
      ),
      errorMessage: null,
      scrollToBottomSignal: _ctx.navigation.scrollToBottomSignalAfterSend(),
      stickyUnreadMessageId: null,
      pendingAutoAckMessageId: _ctx.reads.pendingAutoAckCovering(
        optimisticMessage.id,
      ),
    );
    unawaited(ref.read(readStateRepositoryProvider).clearSticky(channelId));
    _ctx.outbox.registerInFlightOptimisticSend(optimisticMessage);
    unawaited(
      completeSendWithAttachments(
        channelId: channelId,
        outgoingText: '',
        replyToId: replyToId,
        replyMention: replyMention,
        clientNonce: clientNonce,
        stickerIds: const <String>[],
        favoriteMemeId: null,
        favoriteItemId: null,
        optimisticMessageId: optimisticMessage.id,
        uploadNotifier: uploadNotifier,
        messageFlags: MessageFlagBits.voiceMessage,
      ),
    );
  }

  Future<bool> _sendContentInner(
    String text, {
    required String? claimNonce,
    required bool clearMessageText,
    List<String> stickerIds = const [],
    String? favoriteMemeId,
    String? favoriteItemId,
    bool tts = false,
    PollCreateRequest? poll,
  }) async {
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      talker.debug('[ChatViewModel] send blocked: channel_not_ready');
      _notifySendBlocked(_SendBlockReason.channelNotReady);
      return false;
    }
    if (claimNonce != null &&
        ref
                .read(
                  messageUploadSessionsProvider(readAccountUserId(ref)),
                )[claimNonce]
                ?.channelId !=
            channelId) {
      return false;
    }
    final GuildComposerAccess? guildBlock = await _ctx.drafts
        .resolveGuildComposerBlock(channelId);
    if (guildBlock != null) {
      talker.debug(
        '[ChatViewModel] send blocked: guild_access channelId=$channelId',
      );
      _notifySendBlocked(_SendBlockReason.guildAccess, guildBlock: guildBlock);
      return false;
    }
    final String? currentUserId = ref.read(currentUserIdProvider);
    final List<PendingAttachment> pendingAttachments = claimNonce == null
        ? const <PendingAttachment>[]
        : ref
                  .read(
                    messageUploadSessionsProvider(readAccountUserId(ref)),
                  )[claimNonce]
                  ?.attachments ??
              const <PendingAttachment>[];
    if (!hasVisibleContent(text) &&
        stickerIds.isEmpty &&
        favoriteMemeId == null &&
        favoriteItemId == null &&
        poll == null &&
        pendingAttachments.isEmpty) {
      talker.debug('[ChatViewModel] send blocked: empty channelId=$channelId');
      _notifySendBlocked(_SendBlockReason.empty);
      return false;
    }
    final ({String content, int flags}) normalized = _normalizeOutgoing(text);
    final String outgoingText = normalized.content;
    final int messageFlags = normalized.flags;
    final channelRow = await ref
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(channelId);
    final guildId = channelRow?.guildId ?? '';
    ChannelPermissionBitsOutcome? permissionOutcome;
    if (guildId.isNotEmpty) {
      permissionOutcome =
          await computeEffectiveGuildChannelPermissionBitsOutcome(
            ref: ref,
            channelId: channelId,
          );
      if (permissionOutcome.shouldCache) {
        ref
            .read(
              channelPermissionCacheProvider(readAccountUserId(ref)).notifier,
            )
            .cacheEffectiveBits(
              channelId: channelId,
              outcome: permissionOutcome,
            );
        final bool canSendMessages = hasPermission(
          permissionOutcome.value,
          PermissionBits.sendMessages,
        );
        final bool lockedThread =
            channelRow != null &&
            isThreadChannelType(channelRow.type) &&
            (channelRow.threadLocked ?? false) &&
            !isThreadModerator(
              withImplicitThreadBits(permissionOutcome.value),
              isOwner: false,
              timedOut: false,
            );
        if (!canSendMessages || lockedThread) {
          talker.debug(
            '[ChatViewModel] send blocked: no_permission channelId=$channelId',
          );
          _notifySendBlocked(_SendBlockReason.noPermission);
          return false;
        }
      } else {
        talker.debug(
          '[ChatViewModel] send blocked: permissions_unresolved channelId=$channelId',
        );
        _notifySendBlocked(_SendBlockReason.channelNotReady);
        return false;
      }
    }
    final rateLimit = channelRow?.rateLimitPerUser ?? 0;
    final Duration? slowmodeRemaining = _activeSlowmodeRemaining(
      channelId: channelId,
      rateLimit: rateLimit,
      permissionOutcome: permissionOutcome,
    );
    if (slowmodeRemaining != null) {
      talker.debug(
        '[ChatViewModel] send blocked: slowmode channelId=$channelId',
      );
      _notifySendBlocked(
        _SendBlockReason.slowmode,
        remaining: slowmodeRemaining,
      );
      return false;
    }

    final replyToId = state.replyingTo?.id;
    final bool replyMention = state.replyMentioning;
    final db.User? currentUser = currentUserId == null
        ? null
        : await ref
              .read(fluxerDatabaseProvider)
              .userDao
              .getUserById(currentUserId);
    final bool hasGlobalName =
        currentUser?.globalName?.trim().isNotEmpty ?? false;
    final String authorName = hasGlobalName
        ? currentUser!.globalName!
        : currentUser?.username ?? 'You';
    final String clientNonce = claimNonce ?? clientNonceGenerator.next();
    final CloudUploadController uploadNotifier = ref.read(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
    );
    final bool hasPendingAttachments = pendingAttachments.isNotEmpty;
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final List<Attachment> optimisticAttachments = hasPendingAttachments
        ? buildUploadingPlaceholderAttachments(
            claimed: pendingAttachments,
            labelForMultiple: l10n.chatUploadingAttachmentsSummary,
          )
        : const <Attachment>[];
    final Message optimisticMessage = _buildOptimisticMessage(
      channelId: channelId,
      content: outgoingText,
      replyToId: replyToId,
      stickerIds: stickerIds,
      currentUserId: currentUserId,
      authorName: authorName,
      authorAvatar: currentUser?.avatar,
      authorAvatarColor: currentUser?.avatarColor,
      authorIsBot: currentUser?.bot ?? false,
      authorIsSystem: currentUser?.system ?? false,
      clientNonce: clientNonce,
      attachments: optimisticAttachments,
      mentionedUserIds: replyMention && state.replyingTo != null
          ? <String>[state.replyingTo!.authorId]
          : const <String>[],
      flags: messageFlags,
      poll: poll,
    );
    _ctx.outbox.retrySendOptions[optimisticMessage.id] = RetrySendOptions(
      replyMention: replyMention,
      favoriteMemeId: favoriteMemeId,
      favoriteItemId: favoriteItemId,
      tts: tts,
      poll: poll,
    );

    talker.debug('[ChatViewModel] send optimistic channelId=$channelId');
    if (state.channelId == channelId) {
      state = state.copyWith(
        replyingTo: null,
        replyMentioning: false,
        messageText: clearMessageText ? '' : state.messageText,
        write: (
          messages: [...state.messages, optimisticMessage],
          origin: MessagesOrigin.ownSend,
        ),
        errorMessage: null,
        scrollToBottomSignal: _ctx.navigation.scrollToBottomSignalAfterSend(),
        stickyUnreadMessageId: null,
        pendingAutoAckMessageId: _ctx.reads.pendingAutoAckCovering(
          optimisticMessage.id,
        ),
      );
    }
    if (clearMessageText) {
      _ctx.drafts.draftMemo.remove(channelId);
      unawaited(
        ref
            .read(fluxerDatabaseProvider)
            .composerDraftDao
            .deleteDraft(channelId),
      );
    }
    unawaited(ref.read(readStateRepositoryProvider).clearSticky(channelId));

    if (!hasPendingAttachments) {
      _ctx.outbox.trackLocalSend(optimisticMessage);
      unawaited(
        _completeSendWithoutAttachments(
          channelId: channelId,
          outgoingText: outgoingText,
          replyToId: replyToId,
          replyMention: replyMention,
          clientNonce: clientNonce,
          stickerIds: stickerIds,
          favoriteMemeId: favoriteMemeId,
          favoriteItemId: favoriteItemId,
          optimisticMessageId: optimisticMessage.id,
          messageFlags: messageFlags,
          tts: tts,
          poll: poll,
        ),
      );
      return true;
    }

    _ctx.outbox.registerInFlightOptimisticSend(optimisticMessage);
    unawaited(
      completeSendWithAttachments(
        channelId: channelId,
        outgoingText: outgoingText,
        replyToId: replyToId,
        replyMention: replyMention,
        clientNonce: clientNonce,
        stickerIds: stickerIds,
        favoriteMemeId: favoriteMemeId,
        favoriteItemId: favoriteItemId,
        optimisticMessageId: optimisticMessage.id,
        uploadNotifier: uploadNotifier,
        messageFlags: messageFlags,
        tts: tts,
      ),
    );
    return true;
  }

  void recordSentExpressions({
    required String content,
    required List<String> stickerIds,
    required String? favoriteMemeId,
  }) {
    unawaited(
      ref
          .read(sentExpressionUsageProvider)
          .recordMessage(
            content: content,
            stickerIds: stickerIds,
            favoriteMemeId: favoriteMemeId,
          ),
    );
  }

  Future<void> _completeSendWithoutAttachments({
    required String channelId,
    required String outgoingText,
    required String? replyToId,
    required bool replyMention,
    required String clientNonce,
    required List<String> stickerIds,
    required String? favoriteMemeId,
    required String? favoriteItemId,
    required String optimisticMessageId,
    int? messageFlags,
    bool tts = false,
    PollCreateRequest? poll,
  }) async {
    final DateTime sendStartedAt = DateTime.now();
    try {
      final Message sent = await sendWithRateLimitRetry(
        () => ref
            .read(messageRepositoryProvider)
            .sendMessage(
              channelId: channelId,
              content: outgoingText,
              replyToId: replyToId,
              replyMention: replyMention,
              clientNonce: clientNonce,
              stickerIds: stickerIds,
              favoriteMemeId: favoriteMemeId,
              favoriteItemId: favoriteItemId,
              messageFlags: messageFlags,
              tts: tts,
              poll: poll,
            ),
      );
      _ctx.outbox.retrySendOptions.remove(optimisticMessageId);
      recordSentExpressions(
        content: outgoingText,
        stickerIds: stickerIds,
        favoriteMemeId: favoriteMemeId,
      );
      unawaited(
        recordSlowmodeSendOnSuccess(channelId, sent.timestamp, sendStartedAt),
      );
      _ctx.outbox.commitDeliveredOptimisticSend(
        channelId: channelId,
        optimisticMessageId: optimisticMessageId,
        sent: sent,
      );
    } on Object catch (error, st) {
      talker.error(
        '[ChatViewModel] send api_error channelId=$channelId',
        error,
        st,
      );
      final Message? local = _ctx.outbox.localSends[clientNonce];
      if (local == null) {
        return;
      }
      if (await _ctx.outbox.adoptMaybeCreatedSend(
            optimisticMessageId,
            error,
            const <String>[],
          ) ||
          !ref.mounted) {
        return;
      }
      _failLocalSend(local, error);
    }
  }

  Map<String, Future<void>> get _orderedAttachmentSends =>
      ref.read(localSendsProvider).orderedAttachmentSends;

  ({Future<void> ready, Completer<void> done}) _reserveOrderedAttachmentSend(
    String channelId,
  ) {
    final Completer<void> done = Completer<void>();
    if (!ref.read(
      interfaceExtrasPreferencesProvider,
    )[InterfaceExtraFlag.sequentialFileSend]) {
      return (ready: Future<void>.value(), done: done);
    }
    final Future<void> ready =
        _orderedAttachmentSends[channelId] ?? Future<void>.value();
    _orderedAttachmentSends[channelId] = done.future;
    return (ready: ready, done: done);
  }

  void _releaseOrderedAttachmentSend(String channelId, Completer<void> done) {
    done.complete();
    if (identical(_orderedAttachmentSends[channelId], done.future)) {
      _orderedAttachmentSends.remove(channelId)?.ignore();
    }
  }

  Future<void> completeSendWithAttachments({
    required String channelId,
    required String outgoingText,
    required String? replyToId,
    required bool replyMention,
    required String clientNonce,
    required List<String> stickerIds,
    required String? favoriteMemeId,
    required String? favoriteItemId,
    required String optimisticMessageId,
    required CloudUploadController uploadNotifier,
    int? messageFlags,
    bool tts = false,
  }) async {
    final ({Future<void> ready, Completer<void> done}) orderedSlot =
        _reserveOrderedAttachmentSend(channelId);
    final int fileCount =
        ref
            .read(
              messageUploadSessionsProvider(readAccountUserId(ref)),
            )[clientNonce]
            ?.attachments
            .length ??
        1;
    List<String> attachmentFilenames = const <String>[];
    _uploadKeepAlive.begin(
      notificationTitle: ref
          .read(appLocalizationsProvider)
          .chatUploadingAttachmentsSummary(fileCount),
    );
    try {
      final prepared = await uploadNotifier.prepareSessionForSend(
        nonce: clientNonce,
        favoriteMemePayload: favoriteMemeId != null || favoriteItemId != null,
      );
      if (!_ctx.outbox.isMessageUploadSessionActive(clientNonce)) {
        _dropLocalSend(optimisticMessageId, clientNonce);
        return;
      }
      if (prepared.isEmpty &&
          outgoingText.isEmpty &&
          stickerIds.isEmpty &&
          favoriteMemeId == null &&
          favoriteItemId == null) {
        _ctx.outbox.finishAttachmentUploadSession(clientNonce, uploadNotifier);
        return;
      }
      attachmentFilenames = <String>[
        for (final ApiAttachmentMetadata attachment
            in prepared.attachmentMetadata ?? const <ApiAttachmentMetadata>[])
          attachment.filename,
      ];
      await orderedSlot.ready;
      final DateTime sendStartedAt = DateTime.now();
      final Message sent = await sendWithRateLimitRetry(
        () => ref
            .read(messageRepositoryProvider)
            .sendMessage(
              channelId: channelId,
              content: outgoingText,
              replyToId: replyToId,
              replyMention: replyMention,
              clientNonce: clientNonce,
              stickerIds: stickerIds,
              favoriteMemeId: favoriteMemeId,
              favoriteItemId: favoriteItemId,
              attachmentMetadata: prepared.attachmentMetadata,
              attachmentFiles: prepared.attachmentFiles,
              messageFlags: messageFlags,
              tts: tts,
              cancelToken: uploadNotifier.sendCancelToken(clientNonce),
              onSendProgress: (int sent, int total) =>
                  uploadNotifier.reportSendProgress(
                    clientNonce,
                    sent,
                    total,
                    showProgress: prepared.attachmentFiles != null,
                  ),
            ),
        isStillSending: () =>
            _ctx.outbox.isMessageUploadSessionActive(clientNonce),
      );
      final AbandonedMessageSends abandoned = ref.read(
        abandonedMessageSendsProvider.notifier,
      );
      if (abandoned.isAbandoned(clientNonce)) {
        await abandoned.reclaim(
          nonce: clientNonce,
          channelId: channelId,
          messageId: sent.id,
        );
        return;
      }
      _ctx.outbox.retrySendOptions.remove(optimisticMessageId);
      recordSentExpressions(
        content: outgoingText,
        stickerIds: stickerIds,
        favoriteMemeId: favoriteMemeId,
      );
      _ctx.outbox.finishAttachmentUploadSession(clientNonce, uploadNotifier);
      unawaited(
        recordSlowmodeSendOnSuccess(channelId, sent.timestamp, sendStartedAt),
      );
      _ctx.outbox.commitDeliveredOptimisticSend(
        channelId: channelId,
        optimisticMessageId: optimisticMessageId,
        sent: sent,
      );
    } on MessageUploadSendCancelledException {
      _dropLocalSend(optimisticMessageId, clientNonce);
    } on Object catch (error, st) {
      talker.error(
        '[ChatViewModel] send api_error channelId=$channelId',
        error,
        st,
      );
      final AbandonedMessageSends abandoned = ref.read(
        abandonedMessageSendsProvider.notifier,
      );
      if (abandoned.isAbandoned(clientNonce)) {
        if (sendMaybeCreated(error)) {
          unawaited(
            abandoned.reclaimUnseen(
              nonce: clientNonce,
              channelId: channelId,
              content: outgoingText,
              attachmentFilenames: attachmentFilenames,
            ),
          );
        }
        return;
      }
      if (await _ctx.outbox.adoptMaybeCreatedSend(
            optimisticMessageId,
            error,
            attachmentFilenames,
          ) ||
          !ref.mounted) {
        return;
      }
      handleSendFailure(optimisticMessageId, error);
      _parkFailedLocalSend(optimisticMessageId, clientNonce);
    } finally {
      _releaseOrderedAttachmentSend(channelId, orderedSlot.done);
      _uploadKeepAlive.end();
    }
  }

  void _dropLocalSend(String optimisticMessageId, String clientNonce) {
    final Message? inFlight =
        _ctx.outbox.inFlightOptimisticMessages[clientNonce];
    if (inFlight != null) {
      _ctx.outbox.announceDiscarded(inFlight);
    }
    _ctx.outbox.clearInFlightOptimisticSend(clientNonce);
    _ctx.outbox.retrySendOptions.remove(optimisticMessageId);
    final List<Message>? next = _ctx.removeIds(state.messages, {
      optimisticMessageId,
    });
    if (next == null) {
      return;
    }
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  void _parkFailedLocalSend(String optimisticMessageId, String clientNonce) {
    final Message? inFlight =
        _ctx.outbox.inFlightOptimisticMessages[clientNonce];
    if (inFlight == null) {
      return;
    }
    final Message failed = inFlight.copyWith(
      deliveryState: MessageDeliveryState.failed,
      sendError: ref.read(appLocalizationsProvider).chatMessageFailedToSend,
    );
    _ctx.outbox.inFlightOptimisticMessages[clientNonce] = failed;
    _ctx.outbox.announceChanged(failed);
  }

  void settleDeliveredLocalSend(MessageRealtimeEvent ev) {
    if (ev is! MessageCreated) {
      return;
    }
    final String? nonce = ev.event.message.nonce;
    if (nonce == null ||
        ev.event.message.author.id != ref.read(currentUserIdProvider)) {
      return;
    }
    _ctx.outbox.untrackLocalSend(nonce);
    final Message? local = _ctx.outbox.inFlightOptimisticMessages.remove(nonce);
    if (local == null) {
      return;
    }
    _ctx.outbox.retrySendOptions.remove(local.id);
    ref
        .read(
          cloudUploadControllerProvider(
            readAccountUserId(ref),
            local.channelId,
          ).notifier,
        )
        .removeMessageUpload(nonce);
  }

  void _syncSlowmodeFromSendError(Object error, String channelId) {
    final SlowmodeTracker tracker = ref.read(slowmodeTrackerProvider.notifier);
    applySlowmodeRateLimitError(
      tracker: tracker,
      channelId: channelId,
      error: error,
    );
    if (!isSlowmodeRateLimitedError(error)) {
      return;
    }
    final int? retryAfterMs = slowmodeRetryAfterMsFromError(error);
    if (retryAfterMs != null) {
      ref
          .read(slowmodeRateLimitedAlertProvider.notifier)
          .show(Duration(milliseconds: retryAfterMs));
    }
    ref.read(slowmodeIndicatorShakeProvider.notifier).requestShake();
  }

  Duration? _activeSlowmodeRemaining({
    required String channelId,
    required int rateLimit,
    ChannelPermissionBitsOutcome? permissionOutcome,
  }) {
    if (rateLimit <= 0 || bypassesChannelSlowmode(permissionOutcome)) {
      return null;
    }
    final Duration remaining = ref
        .read(slowmodeTrackerProvider.notifier)
        .remainingFor(channelId, rateLimit);
    return remaining > Duration.zero ? remaining : null;
  }

  Future<void> recordSlowmodeSendOnSuccess(
    String channelId,
    DateTime serverSentAt,
    DateTime sendStartedAt,
  ) async {
    // One-off snapshot; read does not retain the autoDispose family.
    // ignore: riverpod_lint/only_use_keep_alive_inside_keep_alive
    if (await ref.read(isSlowmodeImmuneProvider(channelId).future)) {
      return;
    }
    ref
        .read(slowmodeTrackerProvider.notifier)
        .updateSendTimestamp(
          channelId,
          serverSentAt.isAfter(sendStartedAt) ? serverSentAt : sendStartedAt,
        );
  }

  void _notifySendBlocked(
    _SendBlockReason reason, {
    GuildComposerAccess? guildBlock,
    Duration? remaining,
  }) {
    switch (reason) {
      case _SendBlockReason.empty:
        return;
      case _SendBlockReason.noPermission:
        final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.channelNoSendPermissionHint,
                variant: FluxerToastVariant.warning,
              ),
            );
      case _SendBlockReason.guildAccess:
        final GuildComposerBlockReason? blockReason = guildBlock?.reason;
        if (blockReason == null) {
          return;
        }
        final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: guildComposerBarrierMessage(l10n, blockReason),
                variant: FluxerToastVariant.warning,
              ),
            );
      case _SendBlockReason.slowmode:
        if (remaining != null && remaining > Duration.zero) {
          ref.read(slowmodeRateLimitedAlertProvider.notifier).show(remaining);
        }
        ref.read(slowmodeIndicatorShakeProvider.notifier).requestShake();
      case _SendBlockReason.channelNotReady:
        final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
        ref
            .read(toastProvider.notifier)
            .show(
              FluxerToast(
                message: l10n.chatChannelNotReady,
                variant: FluxerToastVariant.warning,
              ),
            );
    }
  }

  void _showUnexpectedSendError() {
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.chatMessageFailedToSend,
            variant: FluxerToastVariant.danger,
          ),
        );
  }

  void handleSendFailure(String optimisticMessageId, Object error) {
    final int optimisticIndex = state.messages.indexWhere(
      (Message m) => m.id == optimisticMessageId,
    );
    if (optimisticIndex == -1) {
      return;
    }
    final Message local = state.messages[optimisticIndex];
    if (deliveredMatchForLocalSend(state.messages, local) != null) {
      return;
    }
    if (local.attachments.isEmpty && _shouldAwaitReconnect(error)) {
      _ctx.outbox.sendsAwaitingReconnect[optimisticMessageId] = ref.read(
        gatewaySessionRecoveryProvider,
      );
      return;
    }
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final String failedMessage = l10n.chatMessageFailedToSend;
    final List<Message> nextMessages = List<Message>.from(state.messages);
    nextMessages[optimisticIndex] = nextMessages[optimisticIndex].copyWith(
      deliveryState: MessageDeliveryState.failed,
      sendError: failedMessage,
    );
    final String? apiErrorCode = error is DioException
        ? apiErrorCodeFromDioException(error)
        : null;
    _syncSlowmodeFromSendError(error, state.channelId);
    if (apiErrorCode == apiErrorCodePollsUnavailable) {
      ref.read(experimentsProvider.notifier).refreshNow();
    }
    final String? systemMessageContent = clientSystemMessageForSendError(
      apiErrorCode: apiErrorCode,
      apiMessage: error is DioException
          ? apiMessageFromDioException(error)
          : null,
      l10n: l10n,
      selfHosted: ref.read(instanceRuntimeConfigProvider).selfHosted,
    );
    if (systemMessageContent != null) {
      nextMessages.add(
        createClientSystemMessage(
          channelId: state.channelId,
          content: systemMessageContent,
          productName: ref.read(instanceRuntimeConfigProvider).productName,
        ),
      );
      state = state.copyWith(
        write: (messages: nextMessages, origin: MessagesOrigin.localMutation),
      );
      return;
    }
    state = state.copyWith(
      write: (messages: nextMessages, origin: MessagesOrigin.localMutation),
    );
    if (!isSlowmodeRateLimitedError(error)) {
      unawaited(_showSendFailureDialog(error, apiErrorCode));
    }
  }

  Future<void> _showSendFailureDialog(
    Object error,
    String? apiErrorCode,
  ) async {
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final ApiErrorChannelKind channelKind = await _channelKindFor(
      state.channelId,
    );
    final String? subject = switch (apiErrorCode) {
      'EXPLICIT_CONTENT_CANNOT_BE_SENT' =>
        '${l10n.quickSwitcherUserSettingsLabel} > '
            '${l10n.userSettingsNavPrivacyDashboard} > '
            '${l10n.privacyDashboardSensitiveContentSection}',
      'FILE_SIZE_TOO_LARGE' => formatAttachmentByteSize(
        ref.read(maxAttachmentFileBytesProvider),
      ),
      _ => null,
    };
    await showApiErrorFromRoot(
      ApiErrorAction.sendMessage,
      error,
      details: ApiErrorDetails(channelKind: channelKind, subject: subject),
    );
  }

  Future<ApiErrorChannelKind> _channelKindFor(String channelId) async {
    final database = ref.read(fluxerDatabaseProvider);
    if (await database.channelDao.getChannelById(channelId) != null) {
      return ApiErrorChannelKind.guild;
    }
    final db.DmChannel? dm = await database.dmChannelDao.getDmChannelById(
      channelId,
    );
    return dm != null && isDmGroupType(dm.type)
        ? ApiErrorChannelKind.groupDm
        : ApiErrorChannelKind.dm;
  }

  bool isAlreadyDeleted(Object error) {
    return error is DioException &&
        (error.response?.statusCode == 404 ||
            apiErrorCodeFromDioException(error) == 'UNKNOWN_MESSAGE');
  }

  bool _shouldAwaitReconnect(Object error) {
    if (error is! DioException || !isTransientConnectionError(error)) {
      return false;
    }
    if (!ref.read(gatewayHasAuthTokenProvider)) {
      return false;
    }
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    return connection.state != GatewayState.connected ||
        connection.isLikelyStale;
  }

  Message _buildOptimisticMessage({
    required String channelId,
    required String content,
    required String? replyToId,
    required List<String> stickerIds,
    required String? currentUserId,
    required String authorName,
    required String? authorAvatar,
    required int? authorAvatarColor,
    required String clientNonce,
    bool authorIsBot = false,
    bool authorIsSystem = false,
    List<Attachment> attachments = const <Attachment>[],
    List<String> mentionedUserIds = const <String>[],
    int flags = 0,
    PollCreateRequest? poll,
  }) {
    final DateTime now = DateTime.now();
    return Message(
      id: clientNonce,
      channelId: channelId,
      authorId: currentUserId ?? '',
      authorName: authorName,
      authorAvatar: authorAvatar,
      authorAvatarColor: authorAvatarColor,
      authorIsBot: authorIsBot,
      authorIsSystem: authorIsSystem,
      content: content,
      timestamp: now,
      replyToId: replyToId,
      mentionedUserIds: mentionedUserIds,
      attachments: attachments,
      stickers: stickerIds
          .map(
            (String stickerId) =>
                MessageSticker(id: stickerId, name: '', animated: false),
          )
          .toList(),
      deliveryState: MessageDeliveryState.sending,
      clientNonce: clientNonce,
      flags: flags,
      poll: poll == null
          ? null
          : MessagePoll.fromRequest(
              poll,
              createdAt: now,
              moderatorsSeeVotes: ref
                  .read(pollChannelContextProvider(channelId))
                  .moderatorsSeeVotes,
            ),
    );
  }

  List<Message> replaceOptimisticWithDelivered({
    required List<Message> messages,
    required String? optimisticId,
    required Message delivered,
  }) {
    final List<Message> updated = List<Message>.from(messages);
    final int optimisticIndex = optimisticId == null
        ? -1
        : updated.indexWhere((Message m) => m.id == optimisticId);
    final int deliveredIndex = updated.indexWhere(
      (Message m) => m.id == delivered.id,
    );
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (deliveredIndex != -1 &&
        (optimisticIndex == -1 || optimisticIndex == deliveredIndex)) {
      updated[deliveredIndex] = mergeMentionHighlightFlag(
        incoming: delivered,
        previous: updated[deliveredIndex],
        currentUserId: currentUserId,
      );
      return updated;
    }
    final Message? previous = optimisticIndex == -1
        ? null
        : updated[optimisticIndex];
    int slot = optimisticIndex == -1 ? updated.length : optimisticIndex;
    if (deliveredIndex != -1) {
      updated.removeAt(deliveredIndex);
      if (deliveredIndex < slot) {
        slot -= 1;
      }
    }
    if (optimisticIndex != -1) {
      updated.removeAt(slot);
    }
    updated.insert(
      _deliveredMessageSlot(updated, delivered.id, slot),
      mergeMentionHighlightFlag(
        incoming: delivered,
        previous: previous,
        currentUserId: currentUserId,
      ),
    );
    return updated;
  }

  int _deliveredMessageSlot(
    List<Message> messages,
    String deliveredId,
    int preferred,
  ) {
    bool isServerOrdered(Message m) =>
        m.deliveryState == MessageDeliveryState.sent &&
        !m.isClientSystemMessage;
    int lowest = 0;
    for (int i = 0; i < messages.length; i++) {
      if (isServerOrdered(messages[i]) &&
          compareSnowflakeIds(messages[i].id, deliveredId) < 0) {
        lowest = i + 1;
      }
    }
    int highest = messages.length;
    for (int i = lowest; i < messages.length; i++) {
      if (isServerOrdered(messages[i])) {
        highest = i;
        break;
      }
    }
    return preferred.clamp(lowest, highest);
  }
}

const int _kMaxAutomaticSendRetries = 2;

const int _kMaxAutomaticSendRetryDelayMs = 30000;

Future<Message> sendWithRateLimitRetry(
  Future<Message> Function() send, {
  bool Function()? isStillSending,
}) async {
  int retries = 0;
  while (true) {
    try {
      return await send();
    } on DioException catch (error) {
      final Response<dynamic>? response = error.response;
      if (response?.statusCode != 429 ||
          isSlowmodeRateLimitedError(error) ||
          retryAfterMsFromDioException(error) == null) {
        rethrow;
      }
      final int delayMs = transportRateLimitDelayMs(
        headers: response?.headers,
        data: response?.data,
      );
      if (delayMs > _kMaxAutomaticSendRetryDelayMs ||
          retries >= _kMaxAutomaticSendRetries) {
        rethrow;
      }
      retries++;
      await Future<void>.delayed(Duration(milliseconds: delayMs));
      if (isStillSending != null && !isStillSending()) {
        throw const MessageUploadSendCancelledException();
      }
    }
  }
}

enum _SendBlockReason {
  empty,
  noPermission,
  slowmode,
  channelNotReady,
  guildAccess,
}
