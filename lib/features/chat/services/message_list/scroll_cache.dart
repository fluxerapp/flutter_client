import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message_window.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/services/message_list/context.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListScrollCache {
  MessageListScrollCache(this._ctx);

  final MessageListContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  MessageList get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  bool useCompactScrollCache = true;

  int lastMessageCount = 0;

  bool scrollCacheExpansionPending = false;

  void _expandScrollCacheNow() {
    if (!useCompactScrollCache) {
      return;
    }
    useCompactScrollCache = false;
    scrollCacheExpansionPending = false;
  }

  void expandScrollCacheAfterFrame() {
    if (!useCompactScrollCache || scrollCacheExpansionPending) {
      return;
    }
    scrollCacheExpansionPending = true;
    scheduleScrollCacheExpansionWhenIdle();
  }

  void scheduleScrollCacheExpansion(int messageCount) {
    if (_ctx.anchorResolved && messageCount >= kTrimmedMessageWindowSize) {
      _expandScrollCacheNow();
    }
    if (messageCount == 0 || !useCompactScrollCache) {
      return;
    }
    if (lastMessageCount == messageCount) {
      if (!scrollCacheExpansionPending) {
        scrollCacheExpansionPending = true;
        scheduleScrollCacheExpansionWhenIdle();
      }
      return;
    }
    lastMessageCount = messageCount;
    scrollCacheExpansionPending = true;
    scheduleScrollCacheExpansionWhenIdle();
  }

  void scheduleScrollCacheExpansionWhenIdle() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !scrollCacheExpansionPending || !useCompactScrollCache) {
        return;
      }
      if (_ctx.scroll.isUserDrivenScroll) {
        scheduleScrollCacheExpansionWhenIdle();
        return;
      }
      maybeExpandScrollCache();
    });
  }

  void maybeExpandScrollCache() {
    if (!scrollCacheExpansionPending || !useCompactScrollCache) {
      return;
    }
    scrollCacheExpansionPending = false;
    setState(() => useCompactScrollCache = false);
  }
}
