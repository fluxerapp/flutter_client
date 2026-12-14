// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/fluxer_animated_image.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/ui/media/gif_tile_media.dart';
import 'package:fluxer_app/material_ui.dart';

class _AnimatePicker extends InterfaceExtrasPreferences {
  _AnimatePicker({required this.animate});

  final bool animate;

  @override
  InterfaceExtrasState build() => InterfaceExtrasState(
    <InterfaceExtraFlag, bool>{InterfaceExtraFlag.animateGifPicker: animate},
  );
}

Widget _app({required bool animate, required Widget child}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [
      interfaceExtrasPreferencesProvider.overrideWith(
        () => _AnimatePicker(animate: animate),
      ),
    ],
    child: MaterialApp(
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(
        body: Center(child: SizedBox(width: 120, height: 90, child: child)),
      ),
    ),
  );
}

FluxerAnimatedImage _image(WidgetTester tester) =>
    tester.widget<FluxerAnimatedImage>(find.byType(FluxerAnimatedImage));

void main() {
  const String proxy = 'https://media.example/gif.webp';

  testWidgets('shows a still frame until hovered when animation is off', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(animate: false, child: const FluxerGifTileMedia(proxySrc: proxy)),
    );

    expect(_image(tester).playing, isFalse);
    expect(_image(tester).staticUrl, contains('animated=false'));

    await tester.pumpWidget(
      _app(
        animate: false,
        child: const FluxerGifTileMedia(proxySrc: proxy, hovered: true),
      ),
    );

    expect(_image(tester).playing, isTrue);
    expect(_image(tester).staticUrl, contains('animated=false'));
  });

  testWidgets('keyboard focus animates the tile', (tester) async {
    await tester.pumpWidget(
      _app(
        animate: false,
        child: const FluxerGifTileMedia(proxySrc: proxy, focused: true),
      ),
    );

    expect(_image(tester).playing, isTrue);
  });

  testWidgets('animates without a still frame when animation is on', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(animate: true, child: const FluxerGifTileMedia(proxySrc: proxy)),
    );

    expect(_image(tester).playing, isTrue);
    expect(_image(tester).staticUrl, isNull);
    expect(_image(tester).fadeInDuration, const Duration(milliseconds: 100));
  });

  testWidgets('stays paused outside the viewport', (tester) async {
    await tester.pumpWidget(
      _app(
        animate: true,
        child: const FluxerGifTileMedia(
          proxySrc: proxy,
          hovered: true,
          inViewport: false,
        ),
      ),
    );

    expect(_image(tester).playing, isFalse);
  });

  testWidgets('falls back to the placeholder without a source', (tester) async {
    await tester.pumpWidget(
      _app(animate: true, child: const FluxerGifTileMedia(proxySrc: '')),
    );

    expect(find.byType(FluxerAnimatedImage), findsNothing);
  });
}
