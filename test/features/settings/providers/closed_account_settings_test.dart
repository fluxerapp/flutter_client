import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';

import '../../../helpers/open_test_database.dart';

void main() {
  test('a setting being saved survives its account closing', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWithValue('me'),
      ],
    );
    final AdvancedPreferences preferences = container.read(
      advancedPreferencesProvider.notifier,
    );
    await preferences.load('me');
    final Future<void> saving = preferences.setShowGifButton(value: false);
    container.dispose();

    await expectLater(saving, completes);
  });
}
