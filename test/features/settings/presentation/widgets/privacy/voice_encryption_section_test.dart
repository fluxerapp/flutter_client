import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/privacy/voice_encryption_section.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  Future<void> pump(WidgetTester tester, {required bool supported}) =>
      tester.pumpWidget(
        pumpFluxerApp(
          overrides: [engineSupportedProvider.overrideWithValue(supported)],
          child: const Scaffold(body: PrivacyVoiceEncryptionSection()),
        ),
      );

  testWidgets('a saved identity is off until it is switched on', (
    WidgetTester tester,
  ) async {
    await pump(tester, supported: true);
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(PrivacyVoiceEncryptionSection)),
    );
    bool isOn() => container
        .read(localSettingsStoreProvider)
        .read(LocalSettingKeys.voiceSavedIdentity);
    expect(find.text(testL10n.privacyVoiceEncryptionTitle), findsOneWidget);
    expect(
      find.text(
        testL10n.privacySavedIdentityDescription(
          InstanceRuntimeConfig.defaults.productName,
        ),
      ),
      findsOneWidget,
    );
    expect(isOn(), isFalse);
    await tester.tap(find.text(testL10n.privacySavedIdentityLabel));
    await tester.pumpAndSettle();
    expect(isOn(), isTrue);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('is hidden where the voice engine cannot run', (
    WidgetTester tester,
  ) async {
    await pump(tester, supported: false);
    expect(find.text(testL10n.privacyVoiceEncryptionTitle), findsNothing);
  });
}
