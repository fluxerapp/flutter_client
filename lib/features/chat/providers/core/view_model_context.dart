import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_translation.dart';
import 'package:fluxer_app/features/chat/providers/core/channel_switcher.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/draft_store.dart';
import 'package:fluxer_app/features/chat/providers/core/local_mutations.dart';
import 'package:fluxer_app/features/chat/providers/core/message_edits.dart';
import 'package:fluxer_app/features/chat/providers/core/message_navigation.dart';
import 'package:fluxer_app/features/chat/providers/core/message_sender.dart';
import 'package:fluxer_app/features/chat/providers/core/message_sync.dart';
import 'package:fluxer_app/features/chat/providers/core/outbox.dart';
import 'package:fluxer_app/features/chat/providers/core/pagination.dart';
import 'package:fluxer_app/features/chat/providers/core/parked_windows.dart';
import 'package:fluxer_app/features/chat/providers/core/read_tracker.dart';
import 'package:fluxer_app/features/chat/providers/core/realtime_sync.dart';
import 'package:fluxer_app/features/chat/providers/core/view_state.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ViewModelContext {
  ViewModelContext({
    required this._read,
    required this._write,
    required this._ref,
  });

  final ChatViewState Function() _read;
  final void Function(ChatViewState) _write;
  final Ref Function() _ref;

  ChatViewState get state => _read();

  set state(ChatViewState value) => _write(value);

  Ref get ref => _ref();

  final WindowContiguity contiguity = WindowContiguity();

  bool contiguityTrusted = false;

  int channelSwitchGeneration = 0;

  int windowGeneration = 0;

  int windowWrites = 0;

  final GuildUserDisplayWarmer displayWarmer = GuildUserDisplayWarmer();

  Message toDomain(MessageResponseSchema schema) =>
      Message.fromSdk(schema, currentUserId: ref.read(currentUserIdProvider));

  bool isMessageInLoadedWindow(String messageId) {
    if (state.messages.isEmpty) {
      return false;
    }
    final String oldestId = state.messages.first.id;
    final String newestId = state.messages.last.id;
    return compareSnowflakeIds(messageId, oldestId) >= 0 &&
        compareSnowflakeIds(messageId, newestId) <= 0;
  }

  void applyMessageTranslation({
    required String messageId,
    required MessageTranslation? translation,
  }) {
    final int idx = state.messages.indexWhere(
      (Message message) => message.id == messageId,
    );
    if (idx == -1) {
      return;
    }
    final Message existing = state.messages[idx];
    final List<Message> next = List<Message>.from(state.messages);
    next[idx] = existing.copyWith(translation: translation);
    state = state.copyWith(
      write: (messages: next, origin: MessagesOrigin.localMutation),
    );
  }

  List<Message>? replaceById(List<Message> list, Message msg) {
    final idx = list.indexWhere((m) => m.id == msg.id);
    if (idx == -1) {
      return null;
    }
    final updated = List<Message>.from(list);
    updated[idx] = msg;
    return updated;
  }

  List<Message>? removeIds(List<Message> list, Set<String> ids) {
    if (ids.isEmpty) {
      return null;
    }
    final filtered = list.where((m) => !ids.contains(m.id)).toList();
    return filtered.length == list.length ? null : filtered;
  }

  late final ReadTracker reads = ReadTracker(this);
  late final DraftStore drafts = DraftStore(this);
  late final MessageNavigation navigation = MessageNavigation(this);
  late final MessageSync sync = MessageSync(this);
  late final MessageSender sender = MessageSender(this);
  late final ChannelSwitcher switcher = ChannelSwitcher(this);
  late final ParkedWindows parked = ParkedWindows(this);
  late final Pagination pagination = Pagination(this);
  late final RealtimeSync realtime = RealtimeSync(this);
  late final LocalMutations mutations = LocalMutations(this);
  late final Outbox outbox = Outbox(this);
  late final MessageEdits edits = MessageEdits(this);
}

class WindowContiguity {
  String? channelId;
  String? oldestId;
  String? newestId;
  bool verified = false;

  void setVerified(String channel, List<Message> page) {
    channelId = channel;
    if (page.isEmpty) {
      oldestId = null;
      newestId = null;
    } else {
      oldestId = page.first.id;
      newestId = page.last.id;
    }
    verified = true;
  }

  void extendOlder(String currentChannelId, String id) {
    if (channelId != currentChannelId) {
      return;
    }
    if (oldestId == null || compareSnowflakeIds(id, oldestId) < 0) {
      oldestId = id;
    }
  }

  void extendNewer(String currentChannelId, String id) {
    if (channelId != currentChannelId) {
      return;
    }
    if (newestId == null || compareSnowflakeIds(id, newestId) > 0) {
      newestId = id;
    }
  }

  void invalidate() {
    verified = false;
  }
}
