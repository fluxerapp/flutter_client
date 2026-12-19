const int kMaxLocationTabs = 9;

const int kLocationTabHistoryLimit = 20;

class LocationTab {
  const LocationTab({
    required this.id,
    required this.route,
    this.back = const <String>[],
    this.forward = const <String>[],
    this.pinned = false,
  });

  final String id;
  final String route;
  final List<String> back;
  final List<String> forward;
  final bool pinned;

  LocationTab copyWith({
    String? route,
    List<String>? back,
    List<String>? forward,
    bool? pinned,
  }) => LocationTab(
    id: id,
    route: route ?? this.route,
    back: back ?? this.back,
    forward: forward ?? this.forward,
    pinned: pinned ?? this.pinned,
  );

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'route': route,
    'back': back,
    'forward': forward,
    'pinned': pinned,
  };

  static LocationTab? tryFromJson(Object? json) {
    if (json is! Map) {
      return null;
    }
    final Object? id = json['id'];
    final Object? route = json['route'];
    if (id is! String || !isRestorableTabRoute(route)) {
      return null;
    }
    return LocationTab(
      id: id,
      route: route! as String,
      back: _readHistory(json['back']),
      forward: _readHistory(json['forward']),
      pinned: json['pinned'] == true,
    );
  }

  static List<String> _readHistory(Object? json) => boundedTabHistory(<String>[
    if (json is List)
      for (final Object? route in json)
        if (isRestorableTabRoute(route)) route! as String,
  ]);
}

bool isRestorableTabRoute(Object? route) =>
    route is String && route.startsWith('/') && !route.startsWith('//');

List<String> boundedTabHistory(List<String> history) =>
    history.length <= kLocationTabHistoryLimit
    ? history
    : history.sublist(history.length - kLocationTabHistoryLimit);

String locationTabPlace(String route) {
  final String path = route.split(RegExp('[?#]')).first;
  const String prefix = '/channels/';
  if (!path.startsWith(prefix)) {
    return path;
  }
  final List<String> segments = path.substring(prefix.length).split('/');
  return '$prefix${segments.take(2).join('/')}';
}

class LocationTabsState {
  const LocationTabsState({
    this.tabs = const <LocationTab>[],
    this.activeId,
    this.limitRefusals = 0,
  });

  final List<LocationTab> tabs;
  final String? activeId;
  final int limitRefusals;

  int get activeIndex =>
      tabs.indexWhere((LocationTab tab) => tab.id == activeId);

  LocationTab? get activeTab {
    final int index = activeIndex;
    return index < 0 ? null : tabs[index];
  }

  bool get atLimit => tabs.length >= kMaxLocationTabs;

  bool get canGoBack => activeTab?.back.isNotEmpty ?? false;

  bool get canGoForward => activeTab?.forward.isNotEmpty ?? false;

  bool canClose(String id, {required bool evenIfPinned}) =>
      tabs.length > 1 &&
      tabs.any(
        (LocationTab tab) => tab.id == id && (evenIfPinned || !tab.pinned),
      );

  LocationTabsState copyWith({
    List<LocationTab>? tabs,
    String? activeId,
    int? limitRefusals,
  }) => LocationTabsState(
    tabs: tabs ?? this.tabs,
    activeId: activeId ?? this.activeId,
    limitRefusals: limitRefusals ?? this.limitRefusals,
  );
}
