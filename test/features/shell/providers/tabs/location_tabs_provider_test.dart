import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/open_test_device_database.dart';

class _Location extends Notifier<String> {
  @override
  String build() => '/channels/@me';

  void visit(String route) {
    if (route != state) {
      state = route;
    }
  }
}

final NotifierProvider<_Location, String> _location =
    NotifierProvider<_Location, String>(_Location.new);

class _Router extends GoRouter {
  _Router(this._go)
    : super.routingConfig(
        routingConfig: ValueNotifier<RoutingConfig>(
          RoutingConfig(
            routes: <RouteBase>[
              GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
            ],
          ),
        ),
      );

  final void Function(String route) _go;

  @override
  void go(String location, {Object? extra}) => _go(switch (location) {
    RoutePaths.me => '/channels/@me/last-dm',
    RoutePaths.meFriends => RoutePaths.me,
    _ => location,
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DeviceDatabase device;
  late LocalSettingsStore settings;

  setUp(() {
    device = openTestDeviceDatabase();
    settings = LocalSettingsStore(() => device);
    addTearDown(settings.dispose);
  });

  ProviderContainer open({String account = 'a'}) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        sessionAccountIdProvider.overrideWithValue(account),
        localSettingsStoreProvider.overrideWithValue(settings),
        currentLocationProvider.overrideWith((Ref ref) => ref.watch(_location)),
        fluxerRouterProvider.overrideWith(
          (Ref ref) => _Router(ref.read(_location.notifier).visit),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(locationTabsProvider, (_, _) {});
    return container;
  }

  LocationTabs tabs(ProviderContainer c) =>
      c.read(locationTabsProvider.notifier);
  LocationTabsState state(ProviderContainer c) => c.read(locationTabsProvider);
  List<String> routes(ProviderContainer c) =>
      state(c).tabs.map((LocationTab tab) => tab.route).toList();

  Future<void> visit(ProviderContainer c, String route) async {
    c.read(_location.notifier).visit(route);
    await pumpEventQueue();
  }

  test('starts with one tab that follows navigation', () async {
    final ProviderContainer c = open();
    expect(routes(c), <String>['/channels/@me']);

    await visit(c, '/channels/1/2');
    await visit(c, '/channels/1/3');

    expect(routes(c), <String>['/channels/1/3']);
    expect(state(c).activeTab!.back, <String>[
      '/channels/@me',
      '/channels/1/2',
    ]);
  });

  test('goes back and forward inside a tab', () async {
    final ProviderContainer c = open();
    await visit(c, '/channels/1/2');

    tabs(c).goBack();
    await pumpEventQueue();
    expect(c.read(_location), '/channels/@me');
    expect(state(c).canGoBack, isFalse);
    expect(state(c).canGoForward, isTrue);

    tabs(c).goForward();
    await pumpEventQueue();
    expect(c.read(_location), '/channels/1/2');
    expect(state(c).canGoForward, isFalse);
  });

  test('keeps at most 20 history entries', () async {
    final ProviderContainer c = open();
    for (int i = 0; i < 30; i++) {
      await visit(c, '/channels/1/$i');
    }
    expect(state(c).activeTab!.back, hasLength(kLocationTabHistoryLimit));
    expect(state(c).activeTab!.back.last, '/channels/1/28');
  });

  test('opens next to the active tab and reuses an open route', () {
    final ProviderContainer c = open();
    tabs(c)
      ..openInBackground('/channels/1/2')
      ..openInBackground('/channels/1/3');
    expect(routes(c), <String>[
      '/channels/@me',
      '/channels/1/3',
      '/channels/1/2',
    ]);
    expect(state(c).activeIndex, 0);

    expect(tabs(c).openInBackground('/channels/1/2'), OpenTabResult.opened);
    expect(state(c).tabs, hasLength(3));
  });

  test('refuses a tenth tab', () {
    final ProviderContainer c = open();
    for (int i = 0; i < 8; i++) {
      expect(tabs(c).openInBackground('/channels/1/$i'), OpenTabResult.opened);
    }
    expect(
      tabs(c).openInBackground('/channels/1/99'),
      OpenTabResult.limitReached,
    );
    expect(state(c).tabs, hasLength(kMaxLocationTabs));
  });

  test('leaving a pinned tab opens another one', () async {
    final ProviderContainer c = open();
    await visit(c, '/channels/1/2');
    final String pinned = state(c).activeId!;
    tabs(c).togglePin(pinned);

    await visit(c, '/channels/1/2/900');
    expect(state(c).tabs, hasLength(1));

    await visit(c, '/channels/1/3');
    expect(routes(c), <String>['/channels/1/2/900', '/channels/1/3']);
    expect(state(c).activeId, isNot(pinned));
  });

  test('closing moves to the neighbor and keeps the last tab', () async {
    final ProviderContainer c = open();
    tabs(c)
      ..openInBackground('/channels/1/2')
      ..goTo(2);
    await pumpEventQueue();

    tabs(c).close(state(c).activeId!, evenIfPinned: false);
    await pumpEventQueue();
    expect(c.read(_location), '/channels/@me');

    tabs(c).close(state(c).activeId!, evenIfPinned: true);
    expect(state(c).tabs, hasLength(1));
  });

  test('a pinned tab survives close, close others and close right', () {
    final ProviderContainer c = open();
    tabs(c)
      ..openInBackground('/channels/1/2')
      ..openInBackground('/channels/1/3');
    final List<LocationTab> all = state(c).tabs;
    tabs(c)
      ..togglePin(all[2].id)
      ..close(all[2].id, evenIfPinned: false)
      ..closeToRight(all[0].id);

    expect(routes(c), <String>['/channels/@me', '/channels/1/2']);
    tabs(c).closeOthers(all[0].id);
    expect(state(c).tabs, hasLength(2));
  });

  test('cycles and jumps by position', () {
    final ProviderContainer c = open();
    tabs(c).openInBackground('/channels/1/2');
    tabs(c).cycle(-1);
    expect(state(c).activeIndex, 1);
    tabs(c).cycle(1);
    expect(state(c).activeIndex, 0);
    tabs(c).goTo(2);
    expect(state(c).activeIndex, 1);
    tabs(c).goTo(9);
    expect(state(c).activeIndex, 1);
  });

  test('the friends tab reopens on friends, not on the last message', () async {
    final ProviderContainer c = open();
    tabs(c)
      ..openInBackground('/channels/1/2')
      ..goTo(2);
    await pumpEventQueue();

    tabs(c).goTo(1);
    await pumpEventQueue();

    expect(c.read(_location), '/channels/@me');
    expect(routes(c), <String>['/channels/@me', '/channels/1/2']);
  });

  test('a refused tab returns to the pinned one', () async {
    final ProviderContainer c = open();
    await visit(c, '/channels/1/2');
    tabs(c).togglePin(state(c).activeId!);
    for (int i = 0; i < 8; i++) {
      tabs(c).openInBackground('/channels/2/$i');
    }

    await visit(c, '/channels/3/1');

    expect(c.read(_location), '/channels/1/2');
    expect(state(c).limitRefusals, 1);
    expect(state(c).tabs, hasLength(kMaxLocationTabs));
  });

  test('settings pages never become tabs', () async {
    final ProviderContainer c = open();
    await visit(c, '/settings/guild/1');
    expect(routes(c), <String>['/channels/@me']);
  });

  test('restores tabs per account', () {
    final ProviderContainer first = open();
    tabs(first).openInBackground('/channels/1/2');

    expect(routes(open()), <String>['/channels/@me', '/channels/1/2']);
    expect(routes(open(account: 'b')), <String>['/channels/@me']);
  });

  test('a new tab waits for a route that lands later', () async {
    final ProviderContainer c = open();
    final Future<void> opening = tabs(c).openingNewTab(() {
      Timer(
        const Duration(milliseconds: 40),
        () => c.read(_location.notifier).visit('/channels/1/2'),
      );
      return Future<void>.value();
    });
    await opening;
    await pumpEventQueue();
    expect(routes(c), <String>['/channels/@me', '/channels/1/2']);

    await visit(c, '/channels/1/3');
    expect(routes(c), <String>['/channels/@me', '/channels/1/3']);
  });

  test('a new tab that never navigates does not catch a later visit', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer c = open();
      unawaited(tabs(c).openingNewTab(Future<void>.value));
      async.elapse(const Duration(seconds: 2));
      c.read(_location.notifier).visit('/channels/1/2');
      async.elapse(const Duration(seconds: 1));
      expect(routes(c), <String>['/channels/1/2']);
    });
  });
}
