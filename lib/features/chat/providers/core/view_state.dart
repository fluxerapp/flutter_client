import 'package:fluxer_app/features/chat/domain/message.dart';

enum MessagesOrigin {
  liveCreate,

  realtimeEvent,

  olderPage,

  newerPage,

  windowSwap,

  boundaryFill,

  ownSend,

  localMutation,

  trim,
}

class _MessagesWriteAuthorization {
  const _MessagesWriteAuthorization({
    required this.origin,
    required this.before,
    required this.after,
  });

  final MessagesOrigin origin;
  final List<Message> before;
  final List<Message> after;
}

class ChatViewState {
  static const _unset = Object();

  final String channelId;
  final List<Message> messages;
  final Message? replyingTo;
  final bool replyMentioning;
  final Message? editingMessage;
  final String messageText;
  final int scrollToBottomSignal;
  final (String messageId, int version)? scrollToMessageSignal;
  final String? stickyUnreadMessageId;
  final String? pendingAutoAckMessageId;
  final String? highlightedMessageId;
  final int jumpHighlightSequence;
  final String? revealedCollapsedGroupKey;
  final bool isLoading;
  final bool isSyncingMessages;
  final bool isLoadingMore;
  final bool isLoadingNewer;
  final bool hasMoreMessages;
  final bool hasMoreNewerMessages;

  final int windowEpoch;
  final String? errorMessage;
  final bool messageLoadFailed;
  final _MessagesWriteAuthorization? _writeAuthorization;

  const ChatViewState({
    required this.channelId,
    required this.messages,
    required this.replyingTo,
    required this.replyMentioning,
    required this.editingMessage,
    required this.messageText,
    required this.scrollToBottomSignal,
    required this.isLoading,
    required this.isSyncingMessages,
    required this.isLoadingMore,
    required this.isLoadingNewer,
    required this.hasMoreMessages,
    required this.hasMoreNewerMessages,
    required this.errorMessage,
    this.windowEpoch = 0,
    this.messageLoadFailed = false,
    this.scrollToMessageSignal,
    this.stickyUnreadMessageId,
    this.pendingAutoAckMessageId,
    this.highlightedMessageId,
    this.jumpHighlightSequence = 0,
    this.revealedCollapsedGroupKey,
  }) : _writeAuthorization = null;

  static const ChatViewState empty = ChatViewState(
    channelId: '',
    messages: [],
    replyingTo: null,
    replyMentioning: false,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: true,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );

  const ChatViewState._(
    this._writeAuthorization, {
    required this.channelId,
    required this.messages,
    required this.replyingTo,
    required this.replyMentioning,
    required this.editingMessage,
    required this.messageText,
    required this.scrollToBottomSignal,
    required this.isLoading,
    required this.isSyncingMessages,
    required this.isLoadingMore,
    required this.isLoadingNewer,
    required this.hasMoreMessages,
    required this.hasMoreNewerMessages,
    required this.windowEpoch,
    required this.errorMessage,
    required this.messageLoadFailed,
    required this.scrollToMessageSignal,
    required this.stickyUnreadMessageId,
    required this.pendingAutoAckMessageId,
    required this.highlightedMessageId,
    required this.jumpHighlightSequence,
    required this.revealedCollapsedGroupKey,
  });

  MessagesOrigin? writeOriginFor({
    required List<Message>? previous,
    required List<Message> next,
  }) {
    final _MessagesWriteAuthorization? auth = _writeAuthorization;
    if (auth == null ||
        previous == null ||
        !identical(auth.before, previous) ||
        !identical(auth.after, next)) {
      return null;
    }
    return auth.origin;
  }

  ChatViewState copyWith({
    String? channelId,
    ({List<Message> messages, MessagesOrigin origin})? write,
    Object? replyingTo = _unset,
    bool? replyMentioning,
    Object? editingMessage = _unset,
    String? messageText,
    int? scrollToBottomSignal,
    Object? scrollToMessageSignal = _unset,
    Object? stickyUnreadMessageId = _unset,
    Object? pendingAutoAckMessageId = _unset,
    Object? highlightedMessageId = _unset,
    Object? revealedCollapsedGroupKey = _unset,
    int? jumpHighlightSequence,
    bool? isLoading,
    bool? isSyncingMessages,
    bool? isLoadingMore,
    bool? isLoadingNewer,
    bool? hasMoreMessages,
    bool? hasMoreNewerMessages,
    int? windowEpoch,
    Object? errorMessage = _unset,
    bool? messageLoadFailed,
  }) {
    return ChatViewState._(
      write == null
          ? _writeAuthorization
          : _MessagesWriteAuthorization(
              origin: write.origin,
              before: messages,
              after: write.messages,
            ),
      channelId: channelId ?? this.channelId,
      messages: write == null ? messages : write.messages,
      replyingTo: replyingTo == _unset
          ? this.replyingTo
          : replyingTo as Message?,
      replyMentioning: replyMentioning ?? this.replyMentioning,
      editingMessage: editingMessage == _unset
          ? this.editingMessage
          : editingMessage as Message?,
      messageText: messageText ?? this.messageText,
      scrollToBottomSignal: scrollToBottomSignal ?? this.scrollToBottomSignal,
      scrollToMessageSignal: scrollToMessageSignal == _unset
          ? this.scrollToMessageSignal
          : scrollToMessageSignal as (String, int)?,
      stickyUnreadMessageId: stickyUnreadMessageId == _unset
          ? this.stickyUnreadMessageId
          : stickyUnreadMessageId as String?,
      pendingAutoAckMessageId: pendingAutoAckMessageId == _unset
          ? this.pendingAutoAckMessageId
          : pendingAutoAckMessageId as String?,
      highlightedMessageId: highlightedMessageId == _unset
          ? this.highlightedMessageId
          : highlightedMessageId as String?,
      revealedCollapsedGroupKey: revealedCollapsedGroupKey == _unset
          ? this.revealedCollapsedGroupKey
          : revealedCollapsedGroupKey as String?,
      jumpHighlightSequence:
          jumpHighlightSequence ?? this.jumpHighlightSequence,
      isLoading: isLoading ?? this.isLoading,
      isSyncingMessages: isSyncingMessages ?? this.isSyncingMessages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isLoadingNewer: isLoadingNewer ?? this.isLoadingNewer,
      hasMoreMessages: hasMoreMessages ?? this.hasMoreMessages,
      hasMoreNewerMessages: hasMoreNewerMessages ?? this.hasMoreNewerMessages,
      windowEpoch: windowEpoch ?? this.windowEpoch,
      errorMessage: errorMessage == _unset
          ? this.errorMessage
          : errorMessage as String?,
      messageLoadFailed: messageLoadFailed ?? this.messageLoadFailed,
    );
  }
}

/// Reading position: the message's top at `fraction` of the viewport height,
/// scrolled by `offset` pixels when the message starts above the viewport.
typedef ChannelScrollAnchor = ({
  String messageId,
  double fraction,
  double offset,
});
