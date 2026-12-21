import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_unread_review.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'read_viewport_provider.g.dart';

@immutable
class ChatReadViewportState {
  const ChatReadViewportState({
    this.channelId = '',
    this.viewportActive = false,
    this.nearLoadedTail = false,
    this.distanceFromBottom = 0,
    this.foreground = false,
    this.sampledTailId,
    this.followsLiveTail = false,
  });

  final String channelId;
  final bool viewportActive;
  final bool nearLoadedTail;
  final double distanceFromBottom;
  final bool foreground;

  final String? sampledTailId;
  final bool followsLiveTail;

  bool get canAutoAck => viewportActive && foreground;

  @override
  bool operator ==(Object other) =>
      other is ChatReadViewportState &&
      other.channelId == channelId &&
      other.viewportActive == viewportActive &&
      other.nearLoadedTail == nearLoadedTail &&
      other.distanceFromBottom == distanceFromBottom &&
      other.foreground == foreground &&
      other.sampledTailId == sampledTailId &&
      other.followsLiveTail == followsLiveTail;

  @override
  int get hashCode => Object.hash(
    channelId,
    viewportActive,
    nearLoadedTail,
    distanceFromBottom,
    foreground,
    sampledTailId,
    followsLiveTail,
  );
}

@Riverpod(keepAlive: true)
class ChatReadViewport extends _$ChatReadViewport {
  String _channelId = '';
  String? _visibleChannelId;
  bool _nearLoadedTail = false;
  double _distanceFromBottom = 0;
  String? _sampledTailId;
  bool _followsLiveTail = false;
  int _pendingViewportUpdates = 0;

  @override
  ChatReadViewportState build() {
    final ChatPaneRole role = ref.watch(chatPaneRoleProvider);
    final bool hidden = ref.watch(
      chatPanesProvider.select((ChatPanesState state) => state.hidden(role)),
    );
    return _snapshot(foreground: ref.watch(appUiForegroundProvider) && !hidden);
  }

  bool get _foreground =>
      ref.read(appUiForegroundProvider) &&
      !ref.read(chatPanesProvider).hidden(ref.read(chatPaneRoleProvider));

  void setActiveChannel(String channelId) {
    unawaited(
      Future<void>.microtask(() {
        if (_channelId == channelId) {
          return;
        }
        _channelId = channelId;
        _nearLoadedTail = false;
        _distanceFromBottom = 0;
        _sampledTailId = null;
        _followsLiveTail = false;
        _emit();
      }),
    );
  }

  void setViewportActive({required String channelId, required bool isActive}) {
    unawaited(
      Future<void>.microtask(() {
        if (isActive) {
          if (_visibleChannelId == channelId) {
            return;
          }
          _visibleChannelId = channelId;
        } else {
          if (_visibleChannelId != channelId) {
            return;
          }
          _visibleChannelId = null;
        }
        _emit();
      }),
    );
  }

  void updateViewport({
    required String channelId,
    required bool nearLoadedTail,
    required double distanceFromBottom,
    required String? sampledTailId,
    bool followsLiveTail = false,
  }) {
    final double quantizedDistance = quantizeReadViewportDistance(
      distanceFromBottom,
    );
    if (_pendingViewportUpdates == 0 &&
        _channelId == channelId &&
        _nearLoadedTail == nearLoadedTail &&
        _distanceFromBottom == quantizedDistance &&
        _sampledTailId == sampledTailId &&
        _followsLiveTail == followsLiveTail) {
      return;
    }
    _pendingViewportUpdates += 1;
    unawaited(
      Future<void>.microtask(() {
        _pendingViewportUpdates -= 1;
        if (_channelId != channelId) {
          return;
        }
        if (_nearLoadedTail == nearLoadedTail &&
            _distanceFromBottom == quantizedDistance &&
            _sampledTailId == sampledTailId &&
            _followsLiveTail == followsLiveTail) {
          return;
        }
        _nearLoadedTail = nearLoadedTail;
        _distanceFromBottom = quantizedDistance;
        _sampledTailId = sampledTailId;
        _followsLiveTail = followsLiveTail;
        _emit();
      }),
    );
  }

  void followLiveTail({
    required String channelId,
    required String? previousTailId,
    required String nextTailId,
  }) {
    if (_channelId != channelId ||
        !_nearLoadedTail ||
        !_followsLiveTail ||
        _sampledTailId != previousTailId) {
      return;
    }
    _sampledTailId = nextTailId;
    _emit();
  }

  ChatReadViewportState _snapshot({required bool foreground}) =>
      ChatReadViewportState(
        channelId: _channelId,
        viewportActive:
            _channelId.isNotEmpty && _visibleChannelId == _channelId,
        nearLoadedTail: _nearLoadedTail,
        distanceFromBottom: _distanceFromBottom,
        foreground: foreground,
        sampledTailId: _sampledTailId,
        followsLiveTail: _followsLiveTail,
      );

  void _emit() {
    if (!ref.mounted) {
      return;
    }
    final next = _snapshot(foreground: _foreground);
    if (next != state) {
      state = next;
    }
  }
}

bool isAtLiveTail({
  required ChatReadViewportState viewport,
  required String channelId,
  required bool hasMoreNewerMessages,
  required String? currentTailId,
}) =>
    channelId.isNotEmpty &&
    viewport.channelId == channelId &&
    viewport.nearLoadedTail &&
    viewport.sampledTailId == currentTailId &&
    !hasMoreNewerMessages;

String? ackTargetForLiveTail({
  required bool eligible,
  required String? loadedTailId,
}) {
  if (!eligible || loadedTailId == null || loadedTailId.isEmpty) {
    return null;
  }
  return loadedTailId;
}

bool isAutoAckEligible({
  required ChatReadViewportState viewport,
  required String channelId,
  required bool hasMoreNewerMessages,
  required String? currentTailId,
}) =>
    isAtLiveTail(
      viewport: viewport,
      channelId: channelId,
      hasMoreNewerMessages: hasMoreNewerMessages,
      currentTailId: currentTailId,
    ) &&
    viewport.canAutoAck;
