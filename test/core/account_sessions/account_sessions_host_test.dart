import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/account_sessions_host.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/fake_account_sessions.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/open_test_device_database.dart';

class _Counter extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
}

final NotifierProvider<_Counter, int> _counter =
    NotifierProvider<_Counter, int>(_Counter.new);

final Provider<int> _doubled = Provider<int>((Ref ref) {
  return ref.watch(_counter) * 2;
});

class _Sessions extends FakeAccountSessions {
  _Sessions(super.device, this._loaded) : _shown = _loaded.first;

  final List<AccountSession> _loaded;
  AccountSession _shown;
  int memoryWarnings = 0;

  @override
  void handleMemoryPressure() => memoryWarnings++;

  @override
  AccountSession get active => _shown;

  @override
  List<AccountSession> get loaded => List<AccountSession>.unmodifiable(_loaded);

  void show(AccountSession session) {
    _shown = session;
    notifyListeners();
  }

  void drop(AccountSession session) {
    _loaded.remove(session);
    notifyListeners();
  }
}

AccountSession _session(String id) => AccountSession(
  accountId: id,
  container: ProviderContainer.test(),
  database: openTestDatabase(),
  navigatorKeys: ShellNavigatorKeys(),
);

class _Content extends ConsumerWidget {
  const _Content();

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      Text('${ref.watch(_doubled)}', textDirection: TextDirection.ltr);
}

void main() {
  late AccountSession first;
  late AccountSession second;
  late _Sessions sessions;

  Future<void> pump(WidgetTester tester) async {
    final DeviceDatabase device = openTestDeviceDatabase();
    first = _session('a');
    second = _session('b');
    sessions = _Sessions(device, <AccountSession>[first, second]);
    await tester.pumpWidget(
      AccountSessionsHost(controller: sessions, child: const _Content()),
    );
  }

  testWidgets('an account keeps updating after it is switched away from', (
    tester,
  ) async {
    await pump(tester);
    final List<int> seen = <int>[];
    first.container.listen<int>(_doubled, (_, int next) => seen.add(next));

    first.container.read(_counter.notifier).increment();
    sessions.show(second);
    await tester.pump();
    await tester.pump();
    expect(seen, <int>[2]);

    first.container.read(_counter.notifier).increment();
    await tester.pump();
    await tester.pump();
    expect(seen, <int>[2, 4]);
    expect(find.text('0'), findsOneWidget);

    sessions.show(first);
    await tester.pump();
    expect(find.text('4'), findsOneWidget);

    first.container.read(_counter.notifier).increment();
    await tester.pump();
    expect(find.text('6'), findsOneWidget);
  });

  testWidgets('an unloaded account leaves the tree before it is disposed', (
    tester,
  ) async {
    await pump(tester);
    sessions.drop(second);
    await tester.pump();
    second.container.dispose();
    await tester.pump();

    first.container.read(_counter.notifier).increment();
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('leaving the app is not taken for low memory', (tester) async {
    await pump(tester);
    final TestWidgetsFlutterBinding binding = tester.binding;
    addTearDown(
      () => binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed),
    );

    binding.handleMemoryPressure();
    expect(sessions.memoryWarnings, 1);

    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleMemoryPressure()
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.paused)
      ..handleMemoryPressure();
    expect(sessions.memoryWarnings, 1);

    await tester.pump(const Duration(seconds: 6));
    binding.handleMemoryPressure();
    expect(sessions.memoryWarnings, 2);
  });
}
