import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/loaded_limit.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/account_sessions/session_hooks.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';

import '../../helpers/open_test_device_database.dart';
import '../../helpers/well_known_fixture.dart';

class _Hooks implements SessionHooks {
  _Hooks({this.suspendsInactive = false});

  @override
  final bool suspendsInactive;

  final Set<String> inCall = <String>{};
  final List<String> flushed = <String>[];
  final List<(String?, String)> opened = <(String?, String)>[];

  @override
  void started(AccountSessionsController controller, AccountSession session) {}

  @override
  void leaving(AccountSession previous, AccountSession next) {}

  @override
  void entered(AccountSession session) {}

  final List<String?> settingsChanged = <String?>[];

  @override
  void deviceSettingsChanged(AccountSession session) =>
      settingsChanged.add(session.accountId);

  @override
  void useInstance(AccountSession session, InstanceConfigSnapshot instance) {}

  @override
  void openPath(AccountSession session, String path) =>
      opened.add((session.accountId, path));

  @override
  bool holdsCall(AccountSession session) => inCall.contains(session.accountId);

  bool refusesToLeave = false;

  @override
  Future<void> leaveCall(AccountSession session) async {
    if (!refusesToLeave) {
      inCall.remove(session.accountId);
    }
  }

  @override
  Future<void> whenLoaded(AccountSession session) async {}

  @override
  Future<void> flush(AccountSession session) async =>
      flushed.add(session.accountId!);

  @override
  Future<void> trim(AccountSession session) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DeviceDatabase device;
  late List<String> removed;

  setUp(() async {
    device = openTestDeviceDatabase();
    removed = <String>[];
    for (final String userId in <String>['a', 'b', 'c', 'd']) {
      await device.accountDao.saveTestAccount(userId: userId, active: false);
    }
  });

  AccountSessionsController controllerWith(_Hooks hooks, {int limit = 3}) {
    final AccountSessionsController controller = AccountSessionsController(
      device: device,
      settings: LocalSettingsStore(() => device)
        ..write(LocalSettingKeys.accountTabsEnabled, limit > 1),
      hooks: hooks,
      loadedLimit: () => limit,
      openDatabase: (String? accountId) => FluxerDatabase.forTesting(
        NativeDatabase.memory(),
        ownerUserId: accountId,
      ),
      removeAccountData: (String accountId) async => removed.add(accountId),
      afterFrame: () async {},
    );
    addTearDown(() async {
      for (final AccountSession session in controller.loaded) {
        await session.dispose();
      }
    });
    return controller;
  }

  List<String?> loaded(AccountSessionsController controller) =>
      controller.loaded.map((AccountSession s) => s.accountId).toList();

  SessionVisibility visibility(AccountSessionsController c, String id) =>
      c.sessionFor(id)!.container.read(sessionVisibilityProvider);

  test('two accounts never share state or storage', () async {
    {
      final AccountSessionsController controller = controllerWith(_Hooks())
        ..open('a');
      final AccountSession first = controller.active;
      final AccountSession second = await controller.activate('b');

      first.container.read(currentUserIdProvider.notifier).set('a');
      second.container.read(currentUserIdProvider.notifier).set('b');
      await first.database.composerDraftDao.upsertDraft(
        channelId: '1',
        content: 'from a',
      );

      expect(first.container.read(currentUserIdProvider), 'a');
      expect(second.container.read(currentUserIdProvider), 'b');
      expect(await second.database.composerDraftDao.getDraft('1'), isNull);
      expect(first.container.read(sessionAccountIdProvider), 'a');
      expect(second.container.read(sessionAccountIdProvider), 'b');
      expect(
        first.container.read(fluxerRouterProvider),
        isNot(same(second.container.read(fluxerRouterProvider))),
      );
      expect(rootNavigatorKey, same(second.navigatorKeys.root));
      expect(await device.accountDao.getActiveUserId(), 'b');
    }
  });

  test('every account starts on its own instance', () async {
    addTearDown(InstanceEndpoints.resetToDefaults);
    final InstanceConfigSnapshot hosted = selfHostedInstanceSnapshot();
    for (final String accountId in <String>['b', 'c']) {
      await device.accountDao.updateInstance(
        userId: accountId,
        instanceSnapshotJson: hosted.toJson(),
      );
    }
    String apiOf(AccountSession session) =>
        session.container.read(activeInstanceProvider).apiBaseUrl;
    final AccountSessionsController controller = controllerWith(_Hooks())
      ..open('a');
    final String official = apiOf(controller.active);
    await controller.warmBackgroundAccounts();

    expect(
      controller.loaded
          .where((AccountSession s) => s.accountId != 'a')
          .map((AccountSession s) => (s.accountId, apiOf(s))),
      contains(('c', hosted.apiBaseUrl)),
    );
    expect(InstanceEndpoints.media, InstanceEndpoints.defaultMedia);

    expect(apiOf(await controller.activate('b')), hosted.apiBaseUrl);
    expect(InstanceEndpoints.media, hosted.mediaBaseUrl);

    expect(apiOf(await controller.activate('a')), official);
    expect(InstanceEndpoints.media, InstanceEndpoints.defaultMedia);
  });

  test('keeps the limit and unloads the least recent', () async {
    final _Hooks hooks = _Hooks();
    final AccountSessionsController controller = controllerWith(hooks)
      ..open('a');
    await controller.activate('b');
    await controller.activate('c');
    await controller.activate('d');
    await pumpEventQueue();

    expect(loaded(controller), <String>['b', 'c', 'd']);
    expect(hooks.flushed, <String>['a']);
  });

  test('never unloads the account in a call', () async {
    final _Hooks hooks = _Hooks()..inCall.add('a');
    final AccountSessionsController controller = controllerWith(hooks, limit: 1)
      ..open('a');
    await controller.activate('b');
    await pumpEventQueue();

    expect(loaded(controller), <String>['a', 'b']);
  });

  test('on phones only the open account wakes on resume', () async {
    final AccountSessionsController controller = controllerWith(
      _Hooks(suspendsInactive: true),
      limit: 2,
    )..open('a');
    await controller.activate('b');
    expect(visibility(controller, 'a'), SessionVisibility.warm);

    controller.setForeground(foreground: false);
    expect(visibility(controller, 'a'), SessionVisibility.suspended);

    controller.setForeground(foreground: true);
    expect(visibility(controller, 'a'), SessionVisibility.suspended);

    controller.preconnect();
    expect(visibility(controller, 'a'), SessionVisibility.warm);
  });

  test('phones start with only the open account', () async {
    final AccountSessionsController controller = controllerWith(
      _Hooks(suspendsInactive: true),
      limit: 2,
    )..open('a');
    await controller.warmBackgroundAccounts();

    expect(loaded(controller), <String>['a']);
  });

  test('on phones looking at other accounts loads one that fits', () async {
    final AccountSessionsController controller = controllerWith(
      _Hooks(suspendsInactive: true),
      limit: 2,
    )..open('a');
    await controller.wakeAccounts(<String>['c', 'b']);

    expect(loaded(controller), <String>['a', 'c']);
    expect(visibility(controller, 'c'), SessionVisibility.warm);
    expect(controller.active.accountId, 'a');

    controller.setForeground(foreground: false);
    await controller.wakeAccounts(<String>['c']);
    expect(visibility(controller, 'c'), SessionVisibility.suspended);
  });

  test('on desktop looking at other accounts loads nothing', () async {
    final AccountSessionsController controller = controllerWith(_Hooks())
      ..open('a');
    await controller.wakeAccounts(<String>['b']);

    expect(loaded(controller), <String>['a']);
  });

  test('desktop loads the other accounts up to the limit', () async {
    final AccountSessionsController controller = controllerWith(_Hooks())
      ..open('a');
    await controller.warmBackgroundAccounts();

    expect(loaded(controller), hasLength(3));
    expect(controller.active.accountId, 'a');
  });

  test('memory pressure drops the warm account first', () async {
    final AccountSessionsController controller = controllerWith(
      _Hooks(suspendsInactive: true),
      limit: 2,
    )..open('a');
    await controller.activate('b');
    controller.handleMemoryPressure();
    await pumpEventQueue();

    expect(loaded(controller), <String>['b']);
  });

  test('signing out removes the data and opens the next account', () async {
    final AccountSessionsController controller = controllerWith(_Hooks())
      ..open('a');
    await controller.closeAccount('a', remove: true);

    expect(removed, <String>['a']);
    expect(controller.active.accountId, isNot('a'));
    expect(controller.active.accountId, isNotNull);
  });

  test('signing out leaves the call first', () async {
    final _Hooks hooks = _Hooks()..inCall.add('a');
    final AccountSessionsController controller = controllerWith(hooks)
      ..open('a');
    await controller.closeAccount('a', remove: true);

    expect(hooks.inCall, isEmpty);
    expect(controller.sessionFor('a'), isNull);
  });

  test('with tabs off signing out returns to sign-in', () async {
    final AccountSessionsController controller = controllerWith(
      _Hooks(),
      limit: 1,
    )..open('a');
    await controller.closeAccount('a', remove: true);

    expect(controller.active.accountId, isNull);
    expect(await device.accountDao.getActiveUserId(), isNull);
  });

  test('opening a path reaches the account it belongs to', () async {
    final _Hooks hooks = _Hooks();
    final AccountSessionsController controller = controllerWith(hooks)
      ..open('a');
    await controller.activate('b', path: '/x');

    expect(hooks.opened, <(String?, String)>[('b', '/x')]);
  });

  group('one call across accounts', () {
    Future<(AccountSessionsController, _Hooks)> callOnA() async {
      final _Hooks hooks = _Hooks()..inCall.add('a');
      final AccountSessionsController controller = controllerWith(hooks)
        ..open('a');
      await controller.activate('b');
      return (controller, hooks);
    }

    test('a free line needs no question', () async {
      final AccountSessionsController controller = controllerWith(_Hooks())
        ..open('a');
      expect(
        await controller.callLease.acquire(
          'a',
          confirm: (_) async => fail('must not ask'),
        ),
        isTrue,
      );
    });

    test('switching hangs up the other call first', () async {
      final (AccountSessionsController controller, _Hooks hooks) =
          await callOnA();
      String? asked;
      final bool granted = await controller.callLease.acquire(
        'b',
        confirm: (AccountSession holder) async {
          asked = holder.accountId;
          return true;
        },
      );
      expect(asked, 'a');
      expect(granted, isTrue);
      expect(hooks.inCall, isEmpty);
    });

    test('declining keeps the current call', () async {
      final (AccountSessionsController controller, _Hooks hooks) =
          await callOnA();
      expect(
        await controller.callLease.acquire('b', confirm: (_) async => false),
        isFalse,
      );
      expect(hooks.inCall, <String>{'a'});
    });

    test('an account in the background cannot take the call', () async {
      final (AccountSessionsController controller, _) = await callOnA();
      expect(
        await controller.callLease.acquire(
          'c',
          confirm: (_) async => fail('must not ask'),
        ),
        isFalse,
      );
    });

    test('is refused when the other account does not hang up', () async {
      final (AccountSessionsController controller, _Hooks hooks) =
          await callOnA();
      hooks.refusesToLeave = true;
      expect(
        await controller.callLease.acquire('b', confirm: (_) async => true),
        isFalse,
      );
    });
  });

  test(
    'a call that ends in the background puts its account to sleep',
    () async {
      final _Hooks hooks = _Hooks(suspendsInactive: true);
      final AccountSessionsController controller = controllerWith(hooks)
        ..open('a');
      final AccountSession caller = controller.active;
      hooks.inCall.add('a');
      controller.noteCall(caller, inCall: true);
      await controller.activate('b');

      controller.setForeground(foreground: false);
      expect(visibility(controller, 'a'), SessionVisibility.warm);

      hooks.inCall.clear();
      controller.noteCall(caller, inCall: false);
      expect(visibility(controller, 'a'), SessionVisibility.suspended);
    },
  );

  test('an expired account at launch gives way to the next one', () async {
    final AccountSessionsController controller = controllerWith(_Hooks())
      ..open('a');
    await controller.closeAccount('a', remove: false, opensNext: true);
    expect(controller.active.accountId, isNotNull);
    expect(controller.active.accountId, isNot('a'));
    expect(removed, isEmpty);
  });

  test('a device setting reaches the accounts in the background', () async {
    final _Hooks hooks = _Hooks();
    final AccountSessionsController controller = controllerWith(hooks)
      ..open('a');
    await controller.activate('b');
    controller.settings.write(LocalSettingKeys.notificationsEnabled, false);
    expect(hooks.settingsChanged, <String?>['a']);

    controller.settings.write(LocalSettingKeys.notificationsEnabled, false);
    expect(hooks.settingsChanged, hasLength(1));
  });

  test('loads fewer accounts on phones and one with tabs off', () {
    int limit({bool tabs = true, bool mobile = false, bool low = false}) =>
        resolveLoadedAccountLimit(
          tabsEnabled: tabs,
          isMobile: mobile,
          isLowMemory: low,
        );

    expect(limit(), 3);
    expect(limit(mobile: true), 2);
    expect(limit(mobile: true, low: true), 1);
    expect(limit(tabs: false), 1);
  });
}
