import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/voice/audio_output_button.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/test_l10n.dart';

void main() {
  final FluxerColorTheme colorTheme = buildDarkColorTheme();

  Future<ProviderContainer> pumpButton(WidgetTester tester) async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        voiceAvailableOutputRoutesProvider.overrideWith(
          _BluetoothAvailableRoutes.new,
        ),
        voiceOutputDevicesProvider.overrideWith(_OutputDevices.new),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: Center(child: AudioOutputButton())),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('shows a labelled headphones button', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final SemanticsHandle semantics = tester.ensureSemantics();

    await pumpButton(tester);

    expect(
      find.descendant(
        of: find.byKey(kAudioOutputButtonKey),
        matching: find.byWidgetPredicate(
          (Widget w) =>
              w is PhosphorIcon && w.icon == PhosphorIconsFill.headphones,
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(testL10n.voiceChangeAudioOutputLabel),
      findsOneWidget,
    );

    semantics.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('tapping opens the output sheet and selects a device', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final ProviderContainer container = await pumpButton(tester);

    await tester.tap(find.byKey(kAudioOutputButtonKey));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.voiceChangeAudioOutputLabel), findsOneWidget);
    expect(find.text(testL10n.voiceOutputRouteSpeaker), findsOneWidget);
    expect(find.text(testL10n.voiceOutputRouteBluetooth), findsOneWidget);

    await tester.tap(find.text(testL10n.voiceOutputRouteSpeaker));
    await tester.pumpAndSettle();

    expect(
      container.read(voiceSettingsProvider).outputRouteOverride,
      VoiceOutputRoute.speaker,
    );
    expect(find.text(testL10n.voiceOutputRouteBluetooth), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    debugDefaultTargetPlatformOverride = null;
  });
}

class _BluetoothAvailableRoutes extends VoiceAvailableOutputRoutes {
  @override
  Set<VoiceOutputRoute> build() => <VoiceOutputRoute>{
    ...kPhoneVoiceOutputRoutes,
    VoiceOutputRoute.bluetooth,
  };
}

class _OutputDevices extends VoiceOutputDevices {
  @override
  List<VoiceOutputDevice> build() => const <VoiceOutputDevice>[
    VoiceOutputDevice(
      kind: VoiceOutputDeviceKind.speaker,
      id: 1,
      name: 'Test Phone',
    ),
    VoiceOutputDevice(
      kind: VoiceOutputDeviceKind.bluetooth,
      id: 3,
      name: 'Car Audio',
      active: true,
    ),
  ];

  @override
  Future<void> refresh() async {}
}
