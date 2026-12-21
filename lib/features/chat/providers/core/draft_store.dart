import 'dart:async';

import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/shared_drafts.dart';
import 'package:fluxer_app/features/chat/providers/core/view_model_context.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/features/chat/providers/guild/composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/typing_sender.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/ui/input/inline_token_clipboard.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class DraftStore {
  DraftStore(this._ctx);

  final ViewModelContext _ctx;

  ChatViewState get state => _ctx.state;

  set state(ChatViewState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Timer? draftSaveTimer;

  late final SharedDrafts _shared = ref.read(sharedDraftsProvider);

  Map<String, Future<void>> get _pendingDraftWrites => _shared.pendingWrites;

  Map<String, ComposerDraftMemo> get draftMemo => _shared.memo;

  Future<void> flushPendingWrite(String channelId) async {
    await _pendingDraftWrites[channelId];
  }

  ({String channelId, ComposerDraftMemo draft})? boundDraft;

  Future<void> flushComposerDraftSave() async {
    draftSaveTimer?.cancel();
    draftSaveTimer = null;
    await _persistComposerDraft();
  }

  void _scheduleComposerDraftSave() {
    if (state.editingMessage != null || state.channelId.isEmpty) {
      return;
    }
    draftSaveTimer?.cancel();
    draftSaveTimer = Timer(_kDraftSaveDebounce, () {
      unawaited(_persistComposerDraft());
    });
  }

  Future<void> _persistComposerDraft() async {
    if (state.editingMessage != null || state.channelId.isEmpty) {
      return;
    }
    await persistComposerDraftForChannel(
      channelId: state.channelId,
      content: state.messageText,
      reply: state.replyingTo,
      replyMentioning: state.replyingTo == null ? null : state.replyMentioning,
    );
  }

  Future<void> persistComposerDraftForChannel({
    required String channelId,
    required String content,
    Message? reply,
    bool? replyMentioning,
  }) async {
    if (channelId.isEmpty) {
      return;
    }
    final Future<void> write = _writeComposerDraft(
      channelId: channelId,
      content: content,
      reply: reply,
      replyMentioning: replyMentioning,
    );
    _pendingDraftWrites[channelId] = write;
    try {
      await write;
    } finally {
      _pendingDraftWrites.removeWhere(
        (_, Future<void> pending) => identical(pending, write),
      );
    }
  }

  Future<void> _writeComposerDraft({
    required String channelId,
    required String content,
    required Message? reply,
    required bool? replyMentioning,
  }) async {
    final String sanitizedContent = stripPrivateUseCharacters(content);
    final String? replyId = reply?.id;
    final bool hasDraft =
        hasVisibleContent(sanitizedContent) || replyId != null;
    final dao = ref.read(fluxerDatabaseProvider).composerDraftDao;
    if (!hasDraft) {
      await dao.deleteDraft(channelId);
      return;
    }
    await dao.upsertDraft(
      channelId: channelId,
      content: sanitizedContent,
      replyToMessageId: replyId,
      replyMentioning: replyId == null ? null : replyMentioning,
    );
  }

  Future<void> applyReadComposerDraft({
    required String channelId,
    required Future<ComposerDraftMemo> draftFuture,
    required bool Function() isCurrentSwitch,
    required void Function(String name) mark,
  }) async {
    final ComposerDraftMemo loaded;
    try {
      loaded = await draftFuture;
    } on Object catch (error, stack) {
      talker.warning('[ChatViewModel] draft read failed', error, stack);
      return;
    }
    if (!ref.mounted || !isCurrentSwitch()) {
      return;
    }
    draftMemo[channelId] = loaded;
    final ({String channelId, ComposerDraftMemo draft})? bound = boundDraft;
    if (bound != null &&
        bound.channelId == channelId &&
        state.channelId == channelId &&
        (state.messageText != bound.draft.text ||
            state.replyingTo?.id != bound.draft.reply?.id)) {
      return;
    }
    mark('draft');
    boundDraft = null;
    if (state.messageText == loaded.text &&
        state.replyingTo?.id == loaded.reply?.id &&
        state.replyMentioning == loaded.replyMentioning) {
      return;
    }
    applyComposerDraftIfCurrent(
      channelId: channelId,
      draft: (text: loaded.text, reply: loaded.reply),
      replyMentioning: loaded.replyMentioning,
    );
  }

  void applyComposerDraftIfCurrent({
    required String channelId,
    required ({String text, Message? reply}) draft,
    required bool replyMentioning,
  }) {
    if (!ref.mounted || state.channelId != channelId) {
      return;
    }
    state = state.copyWith(
      messageText: draft.text,
      replyingTo: draft.reply,
      replyMentioning: replyMentioning,
    );
  }

  Future<ComposerDraftMemo> readComposerDraft(String channelId) async {
    final ({String text, Message? reply, bool? replyMentioning}) draft =
        await loadComposerDraft(channelId);
    return (
      text: draft.text,
      reply: draft.reply,
      replyMentioning: await _resolvedReplyMentioning(
        reply: draft.reply,
        storedMentioning: draft.replyMentioning,
        channelId: channelId,
      ),
    );
  }

  Future<({String text, Message? reply, bool? replyMentioning})>
  loadComposerDraft(String channelId) async {
    await _pendingDraftWrites[channelId];
    final row = await ref
        .read(fluxerDatabaseProvider)
        .composerDraftDao
        .getDraft(channelId);
    if (row == null) {
      return (text: '', reply: null, replyMentioning: null);
    }
    final messageDao = ref.read(fluxerDatabaseProvider).messageDao;
    Message? reply;
    if (row.replyToMessageId != null) {
      final db.Message? dbMsg = await messageDao.getMessage(
        channelId,
        row.replyToMessageId!,
      );
      reply = dbMsg == null ? null : Message.fromRow(dbMsg);
    }
    return (
      text: stripPrivateUseCharacters(row.content),
      reply: reply,
      replyMentioning: row.replyMentioning,
    );
  }

  Future<bool> _resolvedReplyMentioning({
    required Message? reply,
    required bool? storedMentioning,
    required String channelId,
  }) async {
    if (reply == null) {
      return false;
    }
    if (storedMentioning != null) {
      return storedMentioning;
    }
    return await _ctx.navigation.defaultReplyMentionFor(
      message: reply,
      channelId: channelId,
    );
  }

  Future<bool> endEditRestoringDraft(Message editing) async {
    _ctx.edits.endingEdit = editing;
    final String channelId = state.channelId;
    if (channelId.isEmpty) {
      state = state.copyWith(editingMessage: null, messageText: '');
      return true;
    }
    final draft = await loadComposerDraft(channelId);
    final bool replyMentioning = await _resolvedReplyMentioning(
      reply: draft.reply,
      storedMentioning: draft.replyMentioning,
      channelId: channelId,
    );
    if (state.channelId != channelId ||
        !identical(state.editingMessage, editing)) {
      return false;
    }
    state = state.copyWith(
      editingMessage: null,
      messageText: draft.text,
      replyingTo: draft.reply,
      replyMentioning: replyMentioning,
    );
    return true;
  }

  void updateMessageText(String text) {
    final previous = state.messageText;
    state = state.copyWith(messageText: text);
    if (state.editingMessage == null && state.channelId.isNotEmpty) {
      if (text != previous) {
        _scheduleComposerDraftSave();
      }
    }
    if (text.isEmpty || text == previous) {
      return;
    }
    final channelId = state.channelId;
    if (channelId.isEmpty) {
      return;
    }
    // One-off snapshot; read does not retain the autoDispose family.
    // ignore: riverpod_lint/only_use_keep_alive_inside_keep_alive
    final GuildComposerAccess? access = ref
        .read(guildComposerAccessProvider(channelId))
        .value;
    if (access != null && !access.canAccess) {
      return;
    }
    // One-off snapshot; read does not retain the autoDispose family.
    // ignore: riverpod_lint/only_use_keep_alive_inside_keep_alive
    final ChannelMessagePermissions? perms = ref
        .read(channelMessagePermissionsProvider(channelId))
        .value;
    if (perms != null && perms.isResolved && !perms.canSendMessages) {
      return;
    }
    unawaited(
      ref.read(typingSenderProvider.notifier).notifyUserTyping(channelId),
    );
  }

  Future<GuildComposerAccess?> resolveGuildComposerBlock(
    String channelId,
  ) async {
    final String? guildId = await _ctx.navigation.guildIdForChannel(channelId);
    if (guildId == null) {
      return null;
    }
    final GuildComposerAccess access = await ref.read(
      guildMemberComposerAccessProvider(guildId).future,
    );
    if (!access.canAccess) {
      return access;
    }
    return null;
  }

  void reset() {
    draftMemo.clear();
    boundDraft = null;
  }
}

const _kDraftSaveDebounce = Duration(milliseconds: 400);

typedef ComposerDraftMemo = ({
  String text,
  Message? reply,
  bool replyMentioning,
});

const ComposerDraftMemo kEmptyComposerDraft = (
  text: '',
  reply: null,
  replyMentioning: false,
);
