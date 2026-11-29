import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/region_items.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

void main() {
  final FluxerLocalizations l10n = lookupFluxerLocalizations(
    const Locale('en'),
  );

  test('automatic region uses the localized label', () {
    expect(
      voiceRegionDisplayName(l10n, kAutomaticVoiceRegionId, ''),
      l10n.channelSettingsVoiceRegionAutomatic,
    );
  });

  test('server-provided names win over ids', () {
    expect(voiceRegionDisplayName(l10n, 'us-east', 'US East'), 'US East');
  });

  test('ids are formatted when no name is provided', () {
    expect(voiceRegionDisplayName(l10n, 'us-east', ''), 'US East');
    expect(
      voiceRegionDisplayName(l10n, 'eu-central', 'eu-central'),
      'EU Central',
    );
    expect(voiceRegionDisplayName(l10n, 'singapore', ''), 'Singapore');
  });
}
