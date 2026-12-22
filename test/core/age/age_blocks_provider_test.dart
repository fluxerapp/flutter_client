import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';

const InstanceConfigSnapshot _instance = InstanceConfigSnapshot(
  apiBaseUrl: 'https://a.example/api',
  gatewayUrl: 'wss://a.example/gateway',
  displayDomain: 'a.example',
);
const InstanceConfigSnapshot _other = InstanceConfigSnapshot(
  apiBaseUrl: 'https://b.example/api',
  gatewayUrl: 'wss://b.example/gateway',
  displayDomain: 'b.example',
);

void main() {
  final DateTime start = DateTime.utc(2030);
  late LocalSettingsStore store;

  ProviderContainer openContainer() {
    final ProviderContainer container = ProviderContainer(
      overrides: [localSettingsStoreProvider.overrideWithValue(store)],
    );
    addTearDown(container.dispose);
    return container;
  }

  AgeBlockStatus statusAt(
    ProviderContainer container,
    Duration elapsed, [
    InstanceConfigSnapshot instance = _instance,
  ]) => withClock(
    Clock.fixed(start.add(elapsed)),
    () => container.read(ageBlocksProvider.notifier).statusFor(instance),
  );

  setUp(() {
    store = LocalSettingsStore(() => throw StateError('no database'));
    addTearDown(store.dispose);
  });

  test('lasts a day and only on that instance', () {
    final ProviderContainer container = openContainer();
    withClock(
      Clock.fixed(start),
      () => container
          .read(ageBlocksProvider.notifier)
          .blockAfterRemoval(_instance),
    );

    expect(statusAt(container, Duration.zero), AgeBlockStatus.accountRemoved);
    expect(
      statusAt(container, const Duration(hours: 23)),
      AgeBlockStatus.accountRemoved,
    );
    expect(statusAt(container, const Duration(hours: 24)), AgeBlockStatus.none);
    expect(statusAt(container, Duration.zero, _other), AgeBlockStatus.none);
  });

  test('is shared with the other account containers', () {
    final ProviderContainer signedIn = openContainer();
    final ProviderContainer signIn = openContainer();
    expect(statusAt(signIn, Duration.zero), AgeBlockStatus.none);

    withClock(
      Clock.fixed(start),
      () => signedIn
          .read(ageBlocksProvider.notifier)
          .blockAfterRemoval(_instance),
    );
    expect(statusAt(signIn, Duration.zero), AgeBlockStatus.accountRemoved);

    signIn.read(ageBlocksProvider.notifier).acknowledgeRemoval(_instance);
    expect(statusAt(signedIn, Duration.zero), AgeBlockStatus.blocked);
    expect(statusAt(signedIn, const Duration(hours: 24)), AgeBlockStatus.none);
  });
}
