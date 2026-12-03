import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/members/domain/member_list_range_utils.dart';
import 'package:fluxer_app/features/members/domain/ordered_list.dart';
import 'package:fluxer_dart/gateway.dart';

typedef OrderedListPublish =
    void Function(
      GuildMemberListUpdateEvent event, {
      required bool animate,
      required bool anchor,
    });

typedef OrderedListResend = bool Function(String guildId, String channelId);

class MemberListOrderedPlayer {
  MemberListOrderedPlayer({
    required this.publish,
    required this.resend,
    required this.isForeground,
    required this.currentUserId,
  });

  static const int _kResyncBaseMs = 1000;
  static const int _kResyncMaxMs = 30000;
  static const double _kFrameGapInitialMs = 1000;
  static const int _kFrameGapSampleMaxMs = 2000;
  static const double _kFrameGapWeight = 0.25;
  static const double _kPlaybackShare = 0.75;
  static const double _kPlaybackMaxMs = 1000;
  static const double _kStepMinMs = 50;
  static const double _kStepMaxMs = 300;
  static const Duration _kScrollQuiet = Duration(milliseconds: 150);

  final OrderedListPublish publish;
  final OrderedListResend resend;
  final bool Function() isForeground;
  final String? Function() currentUserId;

  final Map<String, _OrderedListTracker> _trackers =
      <String, _OrderedListTracker>{};
  final Map<String, MemberListOrderedView> _views =
      <String, MemberListOrderedView>{};

  void handle(GuildMemberListUpdateEvent event) {
    final String? channelId = event.channelId;
    if (channelId == null || channelId.isEmpty) {
      return;
    }
    final _OrderedTarget target = (
      guildId: event.guildId,
      listId: event.id,
      channelId: channelId,
      memberCount: event.memberCount,
      onlineCount: event.onlineCount,
    );
    final String key = _key(event.guildId, channelId);
    final _OrderedListTracker tracker = _trackers.putIfAbsent(
      key,
      () => _OrderedListTracker(event.guildId, channelId),
    )..recordFrame();
    final _OrderedPlayback? interrupted = tracker.takePlayback();
    final OrderedWindow? previous = tracker.window;
    switch (applyOrderedFrame(previous, event, userId: currentUserId())) {
      case OrderedFrameRejected(:final OrderedFrameFailure reason):
        talker.warning(
          '[MemberList] Ordered frame rejected for ${event.guildId}/'
          '$channelId (${reason.name}), requesting a resync',
        );
        tracker.window = null;
        if (interrupted != null) {
          _publishFinal(interrupted, animate: false);
        }
        _scheduleResync(tracker);
      case final OrderedFrameApplied result:
        tracker
          ..window = result.window
          ..cancelResync();
        if (result.diff) {
          tracker.resyncAttempts = 0;
        }
        if (!result.diff || result.steps.isEmpty || _shouldApplyAtOnce(key)) {
          _publish(
            target,
            result.window.ranges,
            result.window.entries,
            result.window.groups,
            animate: false,
            anchor: result.diff,
          );
          return;
        }
        _startPlayback(key, tracker, target, previous!, result);
    }
  }

  MemberListOrderedView attachView({
    required String guildId,
    required String channelId,
  }) {
    final String key = _key(guildId, channelId);
    return _views[key] = MemberListOrderedView._(this, key);
  }

  void settle({required String guildId, required String channelId}) {
    final _OrderedPlayback? playback = _forget(guildId, channelId);
    if (playback != null) {
      _publishFinal(playback, animate: false, anchor: false);
    }
  }

  void forget({required String guildId, required String channelId}) =>
      _forget(guildId, channelId);

  _OrderedPlayback? _forget(String guildId, String channelId) {
    final _OrderedListTracker? tracker = _trackers.remove(
      _key(guildId, channelId),
    );
    tracker?.cancelResync();
    return tracker?.takePlayback();
  }

  void clearAll() {
    for (final _OrderedListTracker tracker in _trackers.values) {
      tracker
        ..takePlayback()
        ..cancelResync();
    }
    _trackers.clear();
  }

  void _startPlayback(
    String key,
    _OrderedListTracker tracker,
    _OrderedTarget target,
    OrderedWindow previous,
    OrderedFrameApplied result,
  ) {
    final int firstSteps = math.max(1, result.lastStepForUser + 1);
    final double budgetMs = math.min(
      _kPlaybackShare * tracker.frameGapMs,
      _kPlaybackMaxMs,
    );
    final int remaining = math.max(1, result.steps.length - firstSteps);
    tracker.playback = _OrderedPlayback(
      key: key,
      target: target,
      finalWindow: result.window,
      entries: List<OrderedEntry>.of(previous.entries),
      groups: previous.groups,
      steps: ListQueue<OrderedStep>.of(result.steps),
      interval: Duration(
        milliseconds: (budgetMs / remaining)
            .clamp(_kStepMinMs, _kStepMaxMs)
            .round(),
      ),
    );
    _playSteps(tracker, firstSteps);
  }

  void _playSteps(_OrderedListTracker tracker, int count) {
    final _OrderedPlayback? playback = tracker.playback;
    if (playback == null) {
      return;
    }
    final List<MemberListRange> ranges = playback.finalWindow.ranges;
    int pending = count;
    while (playback.steps.isNotEmpty) {
      applyOrderedStep(playback.entries, playback.steps.removeFirst(), ranges);
      pending -= 1;
      if (playback.steps.isEmpty) {
        break;
      }
      if (pending > 0) {
        continue;
      }
      final List<MemberListGroup>? groups = deriveStepGroups(
        playback.groups,
        playback.finalWindow.groups,
        playback.entries,
        ranges,
      );
      if (groups == null) {
        continue;
      }
      playback
        ..groups = groups
        ..timer = Timer(playback.interval, () {
          if (_shouldApplyAtOnce(playback.key)) {
            tracker.takePlayback();
            _publishFinal(playback, animate: false);
            return;
          }
          _playSteps(tracker, 1);
        });
      _publish(
        playback.target,
        ranges,
        playback.entries,
        groups,
        animate: true,
        anchor: true,
      );
      return;
    }
    tracker.playback = null;
    _publishFinal(playback, animate: true);
  }

  void _publishFinal(
    _OrderedPlayback playback, {
    required bool animate,
    bool anchor = true,
  }) {
    final OrderedWindow window = playback.finalWindow;
    _publish(
      playback.target,
      window.ranges,
      window.entries,
      window.groups,
      animate: animate,
      anchor: anchor,
    );
  }

  void _publish(
    _OrderedTarget target,
    List<MemberListRange> ranges,
    List<OrderedEntry> entries,
    List<MemberListGroup> groups, {
    required bool animate,
    required bool anchor,
  }) {
    publish(
      GuildMemberListUpdateEvent(
        guildId: target.guildId,
        id: target.listId,
        channelId: target.channelId,
        memberCount: target.memberCount,
        onlineCount: target.onlineCount,
        groups: groups,
        ops: buildOrderedSyncOps(ranges, entries, groups),
      ),
      animate: animate,
      anchor: anchor,
    );
  }

  bool _shouldApplyAtOnce(String key) {
    final MemberListOrderedView? view = _views[key];
    if (view == null || !view.animates || !isForeground()) {
      return true;
    }
    final DateTime? scrolledAt = view._scrolledAt;
    return scrolledAt != null &&
        DateTime.now().difference(scrolledAt) < _kScrollQuiet;
  }

  void _scheduleResync(_OrderedListTracker tracker) {
    if (tracker.resyncTimer != null) {
      return;
    }
    final int attempts = tracker.resyncAttempts;
    final int delayMs = attempts == 0
        ? 0
        : math.min(_kResyncMaxMs, _kResyncBaseMs << (attempts - 1));
    tracker.resyncTimer = Timer(Duration(milliseconds: delayMs), () {
      tracker.resyncTimer = null;
      if (tracker.window != null) {
        return;
      }
      tracker.resyncAttempts += 1;
      if (resend(tracker.guildId, tracker.channelId)) {
        _scheduleResync(tracker);
      }
    });
  }

  void _detach(MemberListOrderedView view) {
    if (identical(_views[view._key], view)) {
      _views.remove(view._key);
    }
  }

  String _key(String guildId, String channelId) => '$guildId:$channelId';
}

class MemberListOrderedView {
  MemberListOrderedView._(this._player, this._key);

  final MemberListOrderedPlayer _player;
  final String _key;
  DateTime? _scrolledAt;
  bool animates = true;

  void noteScroll() => _scrolledAt = DateTime.now();

  void detach() => _player._detach(this);
}

typedef _OrderedTarget = ({
  String guildId,
  String listId,
  String channelId,
  int memberCount,
  int onlineCount,
});

class _OrderedListTracker {
  _OrderedListTracker(this.guildId, this.channelId);

  final String guildId;
  final String channelId;
  OrderedWindow? window;
  int resyncAttempts = 0;
  Timer? resyncTimer;
  DateTime? _lastFrameAt;
  double frameGapMs = MemberListOrderedPlayer._kFrameGapInitialMs;
  _OrderedPlayback? playback;

  void recordFrame() {
    final DateTime now = DateTime.now();
    final DateTime? last = _lastFrameAt;
    if (last != null) {
      final int sample = now
          .difference(last)
          .inMilliseconds
          .clamp(0, MemberListOrderedPlayer._kFrameGapSampleMaxMs);
      frameGapMs +=
          (sample - frameGapMs) * MemberListOrderedPlayer._kFrameGapWeight;
    }
    _lastFrameAt = now;
  }

  _OrderedPlayback? takePlayback() {
    final _OrderedPlayback? taken = playback;
    playback = null;
    taken?.timer?.cancel();
    return taken;
  }

  void cancelResync() {
    resyncTimer?.cancel();
    resyncTimer = null;
  }
}

class _OrderedPlayback {
  _OrderedPlayback({
    required this.key,
    required this.target,
    required this.finalWindow,
    required this.entries,
    required this.groups,
    required this.steps,
    required this.interval,
  });

  final String key;
  final _OrderedTarget target;
  final OrderedWindow finalWindow;
  final List<OrderedEntry> entries;
  List<MemberListGroup> groups;
  final ListQueue<OrderedStep> steps;
  final Duration interval;
  Timer? timer;
}
