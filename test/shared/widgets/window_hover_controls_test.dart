import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';

void main() {
  group('WindowHoverControls', () {
    testWidgets('blocks hover while the window is unfocused', (tester) async {
      final WindowHoverControls controls = WindowHoverControls(
        focused: true,
        stayInteractiveWhenUnfocused: false,
      );
      addTearDown(controls.dispose);
      expect(controls.value, isTrue);

      controls.setFocused(false);
      expect(controls.value, isFalse);
    });

    testWidgets('stays interactive when the preference is on', (tester) async {
      final WindowHoverControls controls = WindowHoverControls(
        focused: false,
        stayInteractiveWhenUnfocused: true,
      );
      addTearDown(controls.dispose);
      expect(controls.value, isTrue);

      controls.stayInteractive = false;
      expect(controls.value, isFalse);
    });

    testWidgets('guards hover briefly after the window regains focus', (
      tester,
    ) async {
      final WindowHoverControls controls = WindowHoverControls(
        focused: false,
        stayInteractiveWhenUnfocused: false,
      );
      addTearDown(controls.dispose);

      controls.setFocused(true);
      expect(controls.value, isFalse);

      await tester.pump(WindowHoverControls.guardTimeout);
      expect(controls.value, isTrue);
    });

    testWidgets('holds the guard until the activating click is released', (
      tester,
    ) async {
      final WindowHoverControls controls = WindowHoverControls(
        focused: false,
        stayInteractiveWhenUnfocused: false,
      );
      addTearDown(controls.dispose);

      controls
        ..handlePointerDown()
        ..setFocused(true);
      await tester.pump(WindowHoverControls.guardTimeout * 2);
      expect(controls.value, isFalse);

      controls.handlePointerUp();
      await tester.pump(const Duration(milliseconds: 49));
      expect(controls.value, isFalse);
      await tester.pump(const Duration(milliseconds: 1));
      expect(controls.value, isTrue);
    });

    testWidgets('releases a stuck guard after the safety timeout', (
      tester,
    ) async {
      final WindowHoverControls controls = WindowHoverControls(
        focused: false,
        stayInteractiveWhenUnfocused: false,
      );
      addTearDown(controls.dispose);

      controls
        ..handlePointerDown()
        ..setFocused(true);
      await tester.pump(WindowHoverControls.maxGuardTimeout);
      expect(controls.value, isTrue);
    });
  });

  testWidgets('FluxerTappable hides hover while hover controls are off', (
    tester,
  ) async {
    final ValueNotifier<bool> gate = ValueNotifier<bool>(false);
    addTearDown(gate.dispose);
    bool? lastHovered;
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      MaterialApp(
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: WindowHoverControlsHost(
          controls: gate,
          child: Center(
            child: FluxerTappable(
              onTap: () {},
              builder: (context, states) {
                lastHovered = states.contains(WidgetState.hovered);
                return const SizedBox(width: 100, height: 100);
              },
            ),
          ),
        ),
      ),
    );

    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await mouse.addPointer(location: tester.getCenter(find.byType(SizedBox)));
    addTearDown(mouse.removePointer);
    await tester.pump();
    expect(lastHovered, isFalse);

    gate.value = true;
    await tester.pump();
    expect(lastHovered, isTrue);

    gate.value = false;
    await tester.pump();
    expect(lastHovered, isFalse);
  });
}
