import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/wide_layout_test_sizes.dart';

Widget buildTestApp(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [inputModalityOverride(touch: false)],
    child: MaterialApp(
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: child),
    ),
  );
}

void useWideSurface(WidgetTester tester) {
  tester.view.physicalSize = kWideTestViewportSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void useMobileSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  group('FluxerActionMenu', () {
    testWidgets('shows menu items when FluxerActionMenu.show is called', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () {
                unawaited(
                  FluxerActionMenu.show(
                    context,
                    position: const Offset(100, 100),
                    builder: (context, close) => [
                      FluxerMenuItem(label: 'Edit', onPressed: () {}),
                      const FluxerMenuDivider(),
                      FluxerMenuItem(
                        label: 'Delete',
                        onPressed: () {},
                        icon: PhosphorIconsBold.trash,
                        isDanger: true,
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('wraps overlay items in Material at the given position', (
      tester,
    ) async {
      useWideSurface(tester);

      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () {
                unawaited(
                  FluxerActionMenu.show(
                    context,
                    position: const Offset(240, 180),
                    builder: (context, close) => [
                      FluxerMenuItem(label: 'Edit', onPressed: () {}),
                    ],
                  ),
                );
              },
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(
        find.ancestor(of: find.text('Edit'), matching: find.byType(Material)),
        findsWidgets,
      );

      final RenderParagraph paragraph = tester.renderObject(find.text('Edit'));
      expect(paragraph.text.style?.decoration, isNot(TextDecoration.underline));

      final Offset menuTopLeft = tester.getTopLeft(find.text('Edit'));
      expect(menuTopLeft.dx, closeTo(240, 48));
      expect(menuTopLeft.dy, closeTo(180, 48));
    });

    testWidgets('calls onPressed when menu item is tapped', (tester) async {
      var editPressed = false;

      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () {
                unawaited(
                  FluxerActionMenu.show(
                    context,
                    position: const Offset(100, 100),
                    builder: (context, close) => [
                      FluxerMenuItem(
                        label: 'Edit',
                        onPressed: () {
                          editPressed = true;
                          close();
                        },
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();

      expect(editPressed, isTrue);
    });

    testWidgets('dismisses when tapping outside the menu', (tester) async {
      useWideSurface(tester);

      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () {
                unawaited(
                  FluxerActionMenu.show(
                    context,
                    position: const Offset(100, 100),
                    builder: (context, close) => [
                      FluxerMenuItem(label: 'Edit', onPressed: () {}),
                    ],
                  ),
                );
              },
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsOneWidget);

      await tester.tapAt(const Offset(500, 500));
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsNothing);
    });

    testWidgets('mobile presentation groups items into titled sections', (
      tester,
    ) async {
      useMobileSurface(tester);

      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () {
                unawaited(
                  FluxerActionMenu.show(
                    context,
                    position: const Offset(100, 100),
                    builder: (context, close) => [
                      const FluxerMenuSectionHeader(label: 'Primary actions'),
                      FluxerMenuItem(
                        label: 'Edit',
                        hint: 'Quick action',
                        onPressed: () {},
                      ),
                      const FluxerMenuDivider(),
                      const FluxerMenuSectionHeader(label: 'Danger zone'),
                      FluxerMenuItem(
                        label: 'Delete',
                        onPressed: () {},
                        isDanger: true,
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Primary actions'), findsOneWidget);
      expect(find.text('Danger zone'), findsOneWidget);
      expect(find.text('Quick action'), findsOneWidget);
      expect(find.byType(FluxerMenuGroup), findsNWidgets(2));
    });

    testWidgets('mobile bottom sheet dismisses on swipe-down over the body', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      useMobileSurface(tester);

      try {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (context) => TextButton(
                onPressed: () {
                  unawaited(
                    FluxerActionMenu.show(
                      context,
                      position: const Offset(100, 100),
                      builder: (context, close) => [
                        FluxerMenuItem(label: 'Edit', onPressed: () {}),
                        FluxerMenuItem(
                          label: 'Delete',
                          onPressed: () {},
                          isDanger: true,
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Open Menu'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Menu'));
        await tester.pumpAndSettle();
        expect(find.text('Edit'), findsOneWidget);

        await tester.fling(find.text('Edit'), const Offset(0, 400), 1500);
        await tester.pumpAndSettle();

        expect(find.text('Edit'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('mobile presentation flattens submenus into touch rows', (
      tester,
    ) async {
      useMobileSurface(tester);
      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => unawaited(
                FluxerActionMenu.show(
                  context,
                  position: Offset.zero,
                  builder: (context, close) => [
                    FluxerMenuSubmenuItem(
                      label: 'Input device',
                      submenuBuilder: (_) => [
                        FluxerMenuRadioItem(
                          label: 'Built-in microphone',
                          isSelected: true,
                          onPressed: () {},
                        ),
                        FluxerMenuRadioItem(
                          label: 'USB microphone',
                          isSelected: false,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Input device'), findsOneWidget);
      expect(find.byType(FluxerBottomSheetMenuRadioItem), findsNWidgets(2));
    });

    testWidgets('mobile presentation keeps custom items', (tester) async {
      useMobileSurface(tester);
      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => unawaited(
                FluxerActionMenu.show(
                  context,
                  position: Offset.zero,
                  builder: (context, close) => const [
                    FluxerMenuCustomItem(child: Text('Level meter')),
                  ],
                ),
              ),
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Level meter'), findsOneWidget);
    });

    testWidgets('mobile presentation keeps plain widgets inside submenus', (
      tester,
    ) async {
      useMobileSurface(tester);
      await tester.pumpWidget(
        buildTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => unawaited(
                FluxerActionMenu.show(
                  context,
                  position: Offset.zero,
                  builder: (context, close) => [
                    FluxerMenuSubmenuItem(
                      label: 'Notifications',
                      submenuBuilder: (context) => const [
                        Text('Custom submenu content'),
                      ],
                    ),
                    const Text('Dropped top-level widget'),
                  ],
                ),
              ),
              child: const Text('Open Menu'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Menu'));
      await tester.pumpAndSettle();

      expect(find.text('Custom submenu content'), findsOneWidget);
      expect(find.text('Dropped top-level widget'), findsNothing);
    });

    for (final bool mobile in <bool>[false, true]) {
      testWidgets(
        'reactive menu rebuilds when watched state changes (mobile: $mobile)',
        (tester) async {
          if (mobile) {
            useMobileSurface(tester);
          } else {
            useWideSurface(tester);
          }
          await tester.pumpWidget(
            buildTestApp(
              Builder(
                builder: (context) => TextButton(
                  onPressed: () => unawaited(
                    FluxerActionMenu.showReactive(
                      context,
                      position: const Offset(100, 100),
                      builder: (context, ref, close) {
                        final bool checked = ref.watch(_testToggleProvider);
                        return [
                          FluxerMenuCheckboxItem(
                            label: checked ? 'Checked' : 'Unchecked',
                            isChecked: checked,
                            onPressed: () =>
                                ref.read(_testToggleProvider.notifier).flip(),
                          ),
                        ];
                      },
                    ),
                  ),
                  child: const Text('Open Menu'),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Open Menu'));
          await tester.pumpAndSettle();
          expect(find.text('Unchecked'), findsOneWidget);

          await tester.tap(find.text('Unchecked'));
          await tester.pumpAndSettle();
          expect(find.text('Checked'), findsOneWidget);
        },
      );
    }
  });
}

class _TestToggle extends Notifier<bool> {
  @override
  bool build() => false;

  void flip() => state = !state;
}

final NotifierProvider<_TestToggle, bool> _testToggleProvider =
    NotifierProvider<_TestToggle, bool>(_TestToggle.new);
