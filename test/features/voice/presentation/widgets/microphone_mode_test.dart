import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_options.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/microphone_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/test_l10n.dart';

class _Devices extends VoiceMediaDevices {
  @override
  VoiceMediaDevicesState build() => const VoiceMediaDevicesState();

  @override
  Future<void> refresh() async {}
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

void main() {
  const String picker =
      'dev.flutter.pigeon.fluxer_voice_native.MicrophoneModeHostApi.showPicker';
  final List<String> opened = <String>[];

  setUp(() {
    opened.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(picker, (ByteData? _) async {
          opened.add('picker');
          return const StandardMessageCodec().encodeMessage(<Object?>[null]);
        });
  });

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    required MicrophoneMode? mode,
    Size size = const Size(900, 900),
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          voiceMediaDevicesProvider.overrideWith(_Devices.new),
          voiceSessionProvider.overrideWith(_Session.new),
          microphoneModeProvider.overrideWith(
            (_) => Stream<MicrophoneMode?>.value(mode),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(body: SingleChildScrollView(child: child)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final Size size in const <Size>[Size(390, 844), Size(1280, 900)]) {
    testWidgets('settings show and open the mic mode at $size', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pump(
        tester,
        const VoiceAudioProcessingOptions(),
        mode: MicrophoneMode.voiceIsolation,
        size: size,
      );
      expect(find.text(testL10n.voiceMicrophoneMode), findsOneWidget);
      expect(
        find.text(testL10n.voiceMicrophoneModeVoiceIsolation),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp(testL10n.voiceMicrophoneMode)),
        findsWidgets,
      );
      await tester.tap(find.text(testL10n.voiceMicrophoneMode));
      await tester.pumpAndSettle();
      expect(opened, <String>['picker']);
      semantics.dispose();
    });
  }

  testWidgets('without Apple processing there is no mic mode', (
    WidgetTester tester,
  ) async {
    await pump(tester, const VoiceAudioProcessingOptions(), mode: null);
    expect(find.text(testL10n.voiceMicrophoneMode), findsNothing);
  });

  testWidgets('the input menu closes and opens the mic modes', (
    WidgetTester tester,
  ) async {
    bool closed = false;
    await pump(
      tester,
      Consumer(
        builder: (BuildContext context, WidgetRef ref, _) =>
            VoiceDeviceSettingsMenu(
              kind: VoiceMenuDeviceKind.input,
              hostContext: context,
              hostRef: ref,
              close: () => closed = true,
            ),
      ),
      mode: MicrophoneMode.wideSpectrum,
    );
    expect(find.text(testL10n.voiceMicrophoneModeWideSpectrum), findsOneWidget);
    await tester.tap(find.text(testL10n.voiceMicrophoneMode));
    await tester.pumpAndSettle();
    expect(closed, isTrue);
    expect(opened, <String>['picker']);
  });
}
