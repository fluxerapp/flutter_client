import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/accessibility/providers/effective_motion_preferences_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/animated_image_playback_controller.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_demand_source.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_live_value.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_pin.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_skeleton.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_tail_scroll_controller.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_viewport.dart';
import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/tile_cache.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/services/message_list/anchoring.dart';
import 'package:fluxer_app/features/chat/services/message_list/detached_trim.dart';
import 'package:fluxer_app/features/chat/services/message_list/keyboard_nav.dart';
import 'package:fluxer_app/features/chat/services/message_list/motion_tracker.dart';
import 'package:fluxer_app/features/chat/services/message_list/scroll_cache.dart';
import 'package:fluxer_app/features/chat/services/message_list/scroll_driver.dart';
import 'package:fluxer_app/features/chat/services/message_list/stream_cache.dart';
import 'package:fluxer_app/features/chat/services/message_list/unread_open.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/shell/presentation/sidebar_drawer.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListContext {
  MessageListContext({
    required this._context,
    required this._ref,
    required this._widget,
    required this._mounted,
    required this._setState,
  });

  final BuildContext Function() _context;
  final WidgetRef Function() _ref;
  final MessageList Function() _widget;
  final bool Function() _mounted;
  final void Function(VoidCallback fn) _setState;

  BuildContext get context => _context();

  WidgetRef get ref => _ref();

  MessageList get widget => _widget();

  bool get mounted => _mounted();

  void setState(VoidCallback fn) => _setState(fn);

  bool hideBlockedMessages = false;

  late final MessageListTailScrollController scrollController =
      MessageListTailScrollController(
        holdTrailingEdge: scroll.holdsLiveTailEdge,
      );

  final GlobalKey unreadCenterKey = GlobalKey();

  late final MessageListDemandSource demandSource;

  String? anchorId;

  double anchorFraction = 1;

  MessageListAnchorEdge anchorEdge = MessageListAnchorEdge.after;

  int anchorEpoch = 0;

  bool anchorResolved = false;

  final MessageListLiveValue<int> pendingOlderReveal =
      MessageListLiveValue<int>(0);

  bool olderRevealScheduled = false;

  String? olderRevealBoundaryId;

  ChannelStreamIndex builtStreamIndex = ChannelStreamIndex.empty;

  List<ChannelStreamItem>? tileCacheRetainedFor;

  MessageListViewport? builtViewport;

  final MessageListPin pin = MessageListPin();

  final AnimatedImagePlaybackController animatedImagePlaybackController =
      AnimatedImagePlaybackController(
        maxActiveVideos: kMaxActiveChatAnimatedImages,
      );

  final MessageTileCache tileCache = MessageTileCache();

  late final ChatViewModel chatViewModel;

  late final ChatReadViewport readViewport;

  late String viewportChannelId;

  bool? viewportVisible;

  String? pendingScrollTarget;

  String? pendingScrollTargetChannelId;

  int? pendingScrollTargetWindowEpoch;

  Timer? pendingScrollTargetTimer;

  bool landAtLatestTailPending = false;

  int jumpToLatestTicket = 0;

  bool jumpToLatestInFlight = false;

  String? lastChannelId;

  bool messagesWereLoading = false;

  double? lastViewportDimension;

  double? lastMinScrollExtent;

  double? lastMaxScrollExtent;

  bool userDragActive = false;

  int activePointers = 0;

  final ValueNotifier<bool> deferHorizontalWhileCoasting = ValueNotifier<bool>(
    false,
  );

  bool? deferHorizontalWhileCoastingAfterFrame;

  final MessageListLiveValue<double> openPad = MessageListLiveValue<double>(0);

  bool settleDeferredForHold = false;

  double leadingFillerExtent = 0;

  double trailingFillerExtent = 0;

  MessageListEdgeFiller? leadingFiller;

  MessageListEdgeFiller? trailingFiller;

  String? fillerChannelId;

  bool? fillerCompact;

  double? fillerGroupSpacing;

  double? fillerFontSize;

  bool followDisarmed = false;

  bool pinnedTailGlueScheduled = false;

  String? tailGlueRowId;

  bool pinnedTailGlueIgnorePin = false;

  bool tailEdgeHoldSuspended = false;

  bool liveTailFollowAnimated = false;

  int suppressPinnedTailReconcileExtentChanges = 0;

  int tailSettleGeneration = 0;

  void refreshLiveTailFollowAnimated(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      liveTailFollowAnimated = false;
      return;
    }
    liveTailFollowAnimated = !platformReducedMotionOf(ref, context);
  }

  int uiEpoch = 0;

  late final MessageKeyboardNavigationCoordinator messageKeyboardNavigation;

  ProviderSubscription<int>? chatKeybindEffectsSubscription;

  void leaveChannelReadSession() {
    chatViewModel
      ..clearCurrentManualUnread()
      ..clearStickyUnreadAfterBuildForCurrentChannel();
  }

  bool isViewportVisible() =>
      widget.visible && ChatOnScreenScope.onScreenOf(context);

  DateTime? messageTimestamp(List<Message> messages, String? messageId) {
    if (messageId == null) {
      return null;
    }
    for (final Message message in messages) {
      if (message.id == messageId) {
        return message.timestamp;
      }
    }
    return null;
  }

  late final MessageListKeyboardNav keyboard = MessageListKeyboardNav(this);
  late final MessageListAnchoring anchoring = MessageListAnchoring(this);
  late final MessageListUnreadOpen unreadOpen = MessageListUnreadOpen(this);
  late final MessageListMotionTracker motion = MessageListMotionTracker(this);
  late final MessageListScrollCache scrollCache = MessageListScrollCache(this);
  late final MessageListDetachedTrim trim = MessageListDetachedTrim(this);
  late final MessageListStreamCache streams = MessageListStreamCache(this);
  late final MessageListScrollDriver scroll = MessageListScrollDriver(this);
}
