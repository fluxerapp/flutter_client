import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/test_l10n.dart';

Widget buildTestApp(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('applies horizontal padding to both sides', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildTestApp(
        PickerSearchInput(
          controller: controller,
          hintText: 'Search GIFs',
          horizontalPadding: 20,
        ),
      ),
    );

    final hasSymmetricPadding = tester
        .widgetList<Padding>(find.byType(Padding))
        .any(
          (padding) =>
              padding.padding ==
              const EdgeInsetsDirectional.only(
                start: 20,
                end: 20,
                top: 12,
                bottom: 12,
              ),
        );

    expect(hasSymmetricPadding, isTrue);
  });

  testWidgets('enforces the configured max length', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      buildTestApp(
        PickerSearchInput(
          controller: controller,
          hintText: 'Search GIFs',
          maxLength: 3,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'abcdef');
    await tester.pump();

    expect(controller.text, 'abc');
  });

  testWidgets('keeps keyboard suggestions enabled for glide typing', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(const PickerSearchInput.inline(hintText: 'Search')),
    );

    final TextField field = tester.widget(find.byType(TextField));
    expect(field.enableSuggestions, isTrue);
    expect(field.autocorrect, isFalse);
  });

  testWidgets('does not autofocus inside bottom sheets', (tester) async {
    await tester.pumpWidget(
      buildTestApp(
        Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                unawaited(
                  FluxerBottomSheet.show(
                    context,
                    builder: (context, close) {
                      return const PickerSearchInput.inline(
                        hintText: 'Search',
                        autofocus: true,
                      );
                    },
                  ),
                );
              },
              child: const Text('Open'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final TextField field = tester.widget(find.byType(TextField));
    expect(field.autofocus, isFalse);
    expect(field.focusNode?.hasFocus, isFalse);
  });

  testWidgets('exposes a single text field named by the hint', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      buildTestApp(const PickerSearchInput(hintText: 'Search GIFs')),
    );

    final SemanticsFinder textField = find.semantics.byFlag(
      SemanticsFlag.isTextField,
    );
    expect(textField, findsOne);
    final SemanticsData data = textField.evaluate().single.getSemanticsData();
    expect('${data.label} ${data.hint}', contains('Search GIFs'));
    expect(data.hasAction(SemanticsAction.tap), isTrue);
    handle.dispose();
  });

  testWidgets('trailing addon is a labelled menu button inside the field', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final List<Rect> anchors = <Rect>[];
    Widget field({required bool active}) => buildTestApp(
      PickerSearchInput(
        hintText: testL10n.favoriteItemsSearchPlaceholder,
        trailingAddon: PickerSearchAddonButton(
          icon: PhosphorIconsBold.slidersHorizontal,
          label: testL10n.favoriteItemsOptions,
          hasPopup: true,
          active: active,
          onPressed: anchors.add,
        ),
      ),
    );

    await tester.pumpWidget(field(active: false));

    final Finder addon = find.bySemanticsLabel(testL10n.favoriteItemsOptions);
    expect(
      tester.getSemantics(addon),
      isSemantics(
        label: testL10n.favoriteItemsOptions,
        hint: testL10n.a11yOpensMenu,
        isButton: true,
        hasExpandedState: true,
        isExpanded: false,
        hasTapAction: true,
      ),
    );
    final Rect fieldRect = tester.getRect(find.byType(TextField));
    final Rect addonRect = tester.getRect(find.byType(PickerSearchAddonButton));
    expect(fieldRect.contains(addonRect.center), isTrue);

    await tester.tap(find.byType(PickerSearchAddonButton));
    await tester.pump();

    expect(anchors, hasLength(1));
    expect(anchors.single.size, const Size(28, 28));

    await tester.pumpWidget(field(active: true));

    expect(
      tester.getSemantics(addon),
      isSemantics(
        label: testL10n.favoriteItemsOptions,
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
