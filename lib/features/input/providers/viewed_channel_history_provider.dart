import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';

const int kViewedChannelHistoryLimit = 50;

enum ViewedChannelScope { guild, directMessages, favorites }

@immutable
class ViewedChannelVisit {
  const ViewedChannelVisit({
    required this.scope,
    required this.channelId,
    this.guildId,
  });

  final ViewedChannelScope scope;
  final String channelId;
  final String? guildId;

  String get path => switch (scope) {
    ViewedChannelScope.guild => RoutePaths.guildChannel(guildId!, channelId),
    ViewedChannelScope.directMessages => RoutePaths.dmChannel(channelId),
    ViewedChannelScope.favorites => RoutePaths.favoritesChannel(channelId),
  };

  @override
  bool operator ==(Object other) =>
      other is ViewedChannelVisit &&
      other.scope == scope &&
      other.channelId == channelId &&
      other.guildId == guildId;

  @override
  int get hashCode => Object.hash(scope, channelId, guildId);
}

@immutable
class ViewedChannelHistoryState {
  const ViewedChannelHistoryState({
    this.entries = const <ViewedChannelVisit>[],
    this.index = -1,
  });

  final List<ViewedChannelVisit> entries;
  final int index;

  ViewedChannelVisit? get current =>
      index >= 0 && index < entries.length ? entries[index] : null;
}

ViewedChannelVisit? viewedChannelVisitForRoute(RouteState route) {
  final String location = route.effectiveShellLocation;
  final String? channelId = route.channelId;
  if (channelId == null || channelId.isEmpty) {
    return null;
  }
  if (location.startsWith(RoutePaths.favoritesBase)) {
    return ViewedChannelVisit(
      scope: ViewedChannelScope.favorites,
      channelId: channelId,
    );
  }
  if (location.startsWith(RoutePaths.me)) {
    return ViewedChannelVisit(
      scope: ViewedChannelScope.directMessages,
      channelId: channelId,
    );
  }
  final String? guildId = route.guildId;
  if (guildId == null || guildId.isEmpty) {
    return null;
  }
  return ViewedChannelVisit(
    scope: ViewedChannelScope.guild,
    channelId: channelId,
    guildId: guildId,
  );
}

class ViewedChannelHistoryNotifier extends Notifier<ViewedChannelHistoryState> {
  @override
  ViewedChannelHistoryState build() {
    ref
      ..watch(currentUserIdProvider)
      ..listen<RouteState>(
        routeStateProvider,
        (RouteState? previous, RouteState next) => _record(next),
      );
    final ViewedChannelVisit? initial = viewedChannelVisitForRoute(
      ref.read(routeStateProvider),
    );
    if (initial == null) {
      return const ViewedChannelHistoryState();
    }
    return ViewedChannelHistoryState(
      entries: <ViewedChannelVisit>[initial],
      index: 0,
    );
  }

  void _record(RouteState route) {
    final ViewedChannelVisit? visit = viewedChannelVisitForRoute(route);
    if (visit == null || state.current == visit) {
      return;
    }
    final List<ViewedChannelVisit> entries = <ViewedChannelVisit>[
      ...state.entries.take(state.index + 1),
      visit,
    ];
    final int overflow = entries.length - kViewedChannelHistoryLimit;
    if (overflow > 0) {
      entries.removeRange(0, overflow);
    }
    state = ViewedChannelHistoryState(
      entries: entries,
      index: entries.length - 1,
    );
  }

  ViewedChannelVisit? step(
    int direction, {
    required bool Function(ViewedChannelVisit visit) isNavigable,
  }) {
    int nextIndex = state.index + direction;
    while (nextIndex >= 0 && nextIndex < state.entries.length) {
      final ViewedChannelVisit candidate = state.entries[nextIndex];
      if (isNavigable(candidate)) {
        state = ViewedChannelHistoryState(
          entries: state.entries,
          index: nextIndex,
        );
        return candidate;
      }
      nextIndex += direction;
    }
    return null;
  }
}

final NotifierProvider<ViewedChannelHistoryNotifier, ViewedChannelHistoryState>
viewedChannelHistoryProvider =
    NotifierProvider<ViewedChannelHistoryNotifier, ViewedChannelHistoryState>(
      ViewedChannelHistoryNotifier.new,
    );
