import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';

final Provider<String> _nameProvider = Provider<String>((Ref ref) => '');

void main() {
  test('streams stop while the account is not shown', () async {
    int paused = 0;
    final StreamController<int> relay = StreamController<int>(
      onPause: () => paused++,
      onResume: () => paused--,
    );
    final List<int> seen = <int>[];
    final StreamSubscription<int> subscription = relay.stream.listen(seen.add);
    final ProviderContainer container = ProviderContainer.test();
    final Provider<int> owner = Provider<int>((Ref ref) {
      pauseWhileInactive(
        ref,
        () => <StreamSubscription<Object?>?>[subscription, null],
      );
      return 0;
    });
    container.listen(owner, (_, _) {});
    final SessionVisibilityNotifier visibility = container.read(
      sessionVisibilityProvider.notifier,
    );

    relay.add(1);
    await pumpEventQueue();
    visibility.show(SessionVisibility.warm);
    await pumpEventQueue();
    visibility.show(SessionVisibility.suspended);
    await pumpEventQueue();
    expect(paused, 1);

    visibility.show(SessionVisibility.active);
    await pumpEventQueue();
    relay.add(2);
    await pumpEventQueue();
    expect(paused, 0);
    expect(seen, <int>[1, 2]);

    await subscription.cancel();
    await relay.close();
  });

  test('shared state is written by the shown account only', () {
    final ProviderContainer container = ProviderContainer.test(
      overrides: [
        sessionVisibilityProvider.overrideWith(
          () => SessionVisibilityNotifier(SessionVisibility.warm),
        ),
      ],
    );
    int applied = 0;
    final Provider<int> owner = Provider<int>((Ref ref) {
      applyWhenActive(ref, () => applied++);
      return 0;
    });
    container.read(owner);
    expect(applied, 0);

    container
        .read(sessionVisibilityProvider.notifier)
        .show(SessionVisibility.active);
    expect(applied, 1);

    container
        .read(sessionVisibilityProvider.notifier)
        .show(SessionVisibility.warm);
    expect(applied, 1);
  });

  for (final bool watched in <bool>[true, false]) {
    test(
      'device hooks follow the open account (${watched ? 'watched' : 'only read'})',
      () {
        final List<String> log = <String>[];
        final Provider<int> binding = Provider<int>((Ref ref) {
          final String name = ref.read(_nameProvider);
          whileActive(ref, () {
            log.add('attach $name');
            return () => log.add('detach $name');
          });
          return 0;
        });
        ProviderContainer session(String name, SessionVisibility visibility) {
          final ProviderContainer container = ProviderContainer(
            overrides: [
              _nameProvider.overrideWithValue(name),
              sessionVisibilityProvider.overrideWith(
                () => SessionVisibilityNotifier(visibility),
              ),
            ],
          );
          if (watched) {
            container.listen(binding, (_, _) {});
          } else {
            container.read(binding);
          }
          return container;
        }

        void show(ProviderContainer container, SessionVisibility visibility) =>
            container.read(sessionVisibilityProvider.notifier).show(visibility);

        final ProviderContainer a = session('a', SessionVisibility.active);
        final ProviderContainer b = session('b', SessionVisibility.warm);
        show(a, SessionVisibility.warm);
        show(b, SessionVisibility.active);
        show(a, SessionVisibility.suspended);
        show(b, SessionVisibility.warm);
        show(a, SessionVisibility.active);
        b.dispose();
        expect(log, <String>[
          'attach a',
          'detach a',
          'attach b',
          'detach b',
          'attach a',
        ]);

        a.dispose();
        expect(log.last, 'detach a');
        expect(log, hasLength(6));
      },
    );
  }

  testWidgets('only the open account counts as in the foreground', (
    tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        sessionVisibilityProvider.overrideWith(
          () => SessionVisibilityNotifier(SessionVisibility.warm),
        ),
      ],
    );
    addTearDown(container.dispose);
    final SessionVisibilityNotifier visibility = container.read(
      sessionVisibilityProvider.notifier,
    );
    expect(container.read(appUiForegroundProvider), isFalse);

    visibility.show(SessionVisibility.active);
    expect(container.read(appUiForegroundProvider), isTrue);

    visibility.show(SessionVisibility.warm);
    expect(container.read(appUiForegroundProvider), isFalse);
  });
}
