import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/inspector.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/tab.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/tile.dart';
import 'package:fluxer_app/features/favorites/providers/intro_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/test_l10n.dart';
import '../../../support/favorite_fixtures.dart';
import '../../../support/picker_harness.dart';

List<FavoriteItemWire> _items() => <FavoriteItemWire>[
  favoritePickerWire('1', 'image', 'Sunset', tags: <String>['sky']),
  favoritePickerWire('2', 'gif', 'Cat typing'),
  favoritePickerWire('3', 'video', 'Launch clip', duration: 12),
  favoritePickerWire('4', 'gif', 'Thumbs up'),
];

Finder _tileNamed(String name) =>
    find.bySemanticsLabel(testL10n.favoriteItemsSendItem(name));

Widget _desktopPicker({ValueChanged<FavoriteItemSelection>? onSelect}) =>
    ExpressionPicker(
      onClose: () {},
      desktopPopout: true,
      initialTab: ExpressionPickerTab.memes,
      onFavoriteItemSelect: onSelect,
    );

Widget _touchPicker({ValueChanged<FavoriteItemSelection>? onSelect}) =>
    FavoritesPickerTab(touch: true, onSelect: onSelect);

Future<void> _settleToasts(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 8));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  testWidgets('desktop empty state offers import', (WidgetTester tester) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: <FavoriteItemWire>[],
      child: _desktopPicker,
    );
    expect(find.text(testL10n.favoriteItemsEmptyTitle), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsEmptyHintDesktop), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsImport), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsTab), findsWidgets);
  });

  testWidgets('touch empty state uses the touch hint', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: true,
      items: <FavoriteItemWire>[],
      child: _touchPicker,
    );
    expect(find.text(testL10n.favoriteItemsEmptyHintTouch), findsOneWidget);
  });

  testWidgets('touch first favorite hint is an inline card', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: true,
      items: _items(),
      child: _touchPicker,
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(FavoritesPickerTab)),
    );
    await tester.runAsync(
      () => container.read(favoriteItemsProvider.notifier).ensureLoaded(),
    );
    container.read(favoritesIntroProvider.notifier).noteConfirmedAdd('1');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(testL10n.favoriteItemsFirstTextTouch), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsFirstText), findsNothing);
    final double cardTop = tester
        .getTopLeft(find.text(testL10n.favoriteItemsFirstTitle))
        .dy;
    expect(tester.getTopLeft(_tileNamed('Sunset')).dy, greaterThan(cardTop));
    await tester.tap(find.text(testL10n.favoriteItemsGotIt));
    await tester.pump();
    expect(find.text(testL10n.favoriteItemsFirstTitle), findsNothing);
    expect(container.read(favoritesIntroProvider).seen, isTrue);
  });

  testWidgets('grid shows every favorite as a tile', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    expect(find.byType(FavoriteTile), findsNWidgets(4));
    for (final String name in <String>[
      'Sunset',
      'Cat typing',
      'Launch clip',
      'Thumbs up',
    ]) {
      expect(_tileNamed(name), findsOneWidget);
    }
  });

  testWidgets('search filters by name and tags and shows the result line', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    await tester.enterText(find.byType(EditableText).first, 'sky');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(FavoriteTile), findsOneWidget);
    expect(_tileNamed('Sunset'), findsOneWidget);
    expect(
      find.text(testL10n.favoriteItemsResultsFor(1, 'sky')),
      findsOneWidget,
    );
    await tester.enterText(find.byType(EditableText).first, 'zzz');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(testL10n.favoriteItemsNoResults), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsTryAnotherWord), findsOneWidget);
  });

  testWidgets('the rail filters by kind', (WidgetTester tester) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    await tester.tap(
      find.bySemanticsLabel(testL10n.favoriteItemsFilterGifs).last,
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(FavoriteTile), findsNWidgets(2));
    expect(_tileNamed('Cat typing'), findsOneWidget);
    expect(_tileNamed('Sunset'), findsNothing);
  });

  testWidgets('the inspector follows the hovered and focused tile', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    Finder inspecting(String name) => find.descendant(
      of: find.byType(FavoritesInspector),
      matching: find.text(name),
    );
    expect(inspecting('Thumbs up'), findsOneWidget);
    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(_tileNamed('Launch clip')));
    await tester.pump();
    expect(inspecting('Launch clip'), findsOneWidget);
    tester
        .widget<FavoriteTile>(
          find.byWidgetPredicate(
            (Widget widget) =>
                widget is FavoriteTile && widget.item.name == 'Sunset',
          ),
        )
        .focusNode
        .requestFocus();
    await tester.pump();
    await tester.pump();
    expect(inspecting('Sunset'), findsOneWidget);
  });

  testWidgets('selecting a tile sends it, shift inserts it', (
    WidgetTester tester,
  ) async {
    final List<FavoriteItemSelection> selections = <FavoriteItemSelection>[];
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: () => _desktopPicker(onSelect: selections.add),
    );
    await tester.tap(_tileNamed('Sunset'));
    await tester.pump();
    expect(selections.single.item.id, '1');
    expect(selections.single.autoSend, isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.tap(_tileNamed('Cat typing'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(selections.last.item.id, '2');
    expect(selections.last.autoSend, isFalse);
  });

  testWidgets('arrow keys in the search box pick a tile and Enter sends it', (
    WidgetTester tester,
  ) async {
    final List<FavoriteItemSelection> selections = <FavoriteItemSelection>[];
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: () => _desktopPicker(onSelect: selections.add),
    );
    await tester.showKeyboard(find.byType(EditableText).first);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(
      tester
          .widget<FavoriteTile>(
            find.byWidgetPredicate(
              (Widget widget) =>
                  widget is FavoriteTile && widget.item.name == 'Thumbs up',
            ),
          )
          .highlighted,
      isTrue,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(selections.single.item.id, '4');
    expect(selections.single.autoSend, isTrue);
  });

  testWidgets('Enter in the tag editor saves tags and does not send', (
    WidgetTester tester,
  ) async {
    final List<FavoriteItemSelection> selections = <FavoriteItemSelection>[];
    final FakeFavoriteItemsRepository repository = await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: () => _desktopPicker(onSelect: selections.add),
    );
    await tester.tap(_tileNamed('Sunset'), buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(testL10n.favoriteItemsEditTags));
    await tester.pump(const Duration(milliseconds: 300));
    final Finder field = find.descendant(
      of: find.bySemanticsLabel(testL10n.favoriteItemsEditTags),
      matching: find.byType(EditableText),
    );
    await tester.enterText(field, 'sky, dusk');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(selections, isEmpty);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 300));
    expect(repository.edits.single.id, '1');
    expect(selections, isEmpty);
    await _settleToasts(tester);
  });

  testWidgets('hidden provider GIFs explain themselves and can come back', (
    WidgetTester tester,
  ) async {
    Map<String, Object?> klipy(String slug) => <String, Object?>{
      'type': 'provider',
      'channel_id': null,
      'message_id': null,
      'attachment_id': null,
      'embed_index': null,
      'embed_media': null,
      'provider': 'klipy',
      'slug': slug,
      'url': 'https://klipy.com/gifs/$slug',
    };
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: <FavoriteItemWire>[
        favoritePickerWire('1', 'gif', 'Wave', source: klipy('wave')),
        favoritePickerWire('2', 'gif', 'Nod', source: klipy('nod')),
      ],
      overrides: <Override>[
        activeGifProviderProvider.overrideWith(
          (Ref ref) => GifProviderKind.klipy,
        ),
      ],
      child: _desktopPicker,
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(FavoritesPickerTab)),
    );
    final provider = deviceFlagProvider(
      LocalSettingKeys.favoritesPickerShowProviderGifs,
    );
    container.read(provider.notifier).set(value: false);
    await tester.pump();
    await tester.pump();
    final String name = GifProviderKind.klipy.displayName;
    expect(find.byType(FavoriteTile), findsNothing);
    expect(
      find.text(testL10n.favoriteItemsProviderGifsHidden(name)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.favoriteItemsAllProviderGifs(name)),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.favoriteItemsShowProviderGifs(name)));
    await tester.pump();
    await tester.pump();
    expect(container.read(provider), isTrue);
    expect(find.byType(FavoriteTile), findsNWidgets(2));
  });

  testWidgets('remove from the item menu unfavorites the item', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository = await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    await tester.tap(_tileNamed('Sunset'), buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(testL10n.favoriteItemsRemoveFromFavorites));
    await tester.pump(const Duration(milliseconds: 300));
    expect(repository.unfavorited, <String>['1']);
    expect(_tileNamed('Sunset'), findsNothing);
    await _settleToasts(tester);
  });

  testWidgets('a missing file offers upload again instead of send', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: <FavoriteItemWire>[
        favoritePickerWire('1', 'gif', 'Gone', status: 'unavailable'),
      ],
      child: _desktopPicker,
    );
    await tester.tap(
      find.bySemanticsLabel(testL10n.favoriteItemsNamedFileMissing('Gone')),
      buttons: kSecondaryButton,
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(testL10n.favoriteItemsUploadAgain), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsSend), findsNothing);
    expect(find.text(testL10n.favoriteItemsRestore), findsNothing);
  });

  testWidgets('an available file does not offer upload again', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    await tester.tap(_tileNamed('Sunset'), buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(testL10n.favoriteItemsUploadAgain), findsNothing);
  });

  testWidgets('inline rename saves the new name', (WidgetTester tester) async {
    final FakeFavoriteItemsRepository repository = await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: _desktopPicker,
    );
    await tester.tap(_tileNamed('Sunset'), buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(testL10n.favoriteItemsRename));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.byType(EditableText).last, 'Evening sky');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 300));
    expect(repository.edits.single.id, '1');
    expect(repository.edits.single.name, 'Evening sky');
  });

  testWidgets('a click that ends a rename does not send', (
    WidgetTester tester,
  ) async {
    final List<FavoriteItemSelection> selections = <FavoriteItemSelection>[];
    await pumpFavoritesPicker(
      tester,
      touch: false,
      items: _items(),
      child: () => _desktopPicker(onSelect: selections.add),
    );
    await tester.tap(_tileNamed('Sunset'), buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(testL10n.favoriteItemsRename));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(_tileNamed('Cat typing'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(selections, isEmpty);
    expect(find.byType(EditableText), findsOneWidget);
    await tester.tap(_tileNamed('Cat typing'));
    await tester.pump();
    expect(selections.single.item.id, '2');
  });

  testWidgets('the touch editor of a missing file offers upload again', (
    WidgetTester tester,
  ) async {
    await pumpFavoritesPicker(
      tester,
      touch: true,
      items: <FavoriteItemWire>[
        favoritePickerWire('1', 'gif', 'Gone', status: 'unavailable'),
      ],
      child: _touchPicker,
    );
    await tester.longPress(
      find.bySemanticsLabel(testL10n.favoriteItemsNamedFileMissing('Gone')),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text(testL10n.favoriteItemsEditTags));
    await tester.pump(const Duration(milliseconds: 600));
    expect(
      find.widgetWithText(FluxerButton, testL10n.favoriteItemsUploadAgain),
      findsOneWidget,
    );
  });

  testWidgets('the touch editor saves tags', (WidgetTester tester) async {
    final FakeFavoriteItemsRepository repository = await pumpFavoritesPicker(
      tester,
      touch: true,
      items: _items(),
      child: _touchPicker,
    );
    await tester.longPress(_tileNamed('Sunset'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text(testL10n.favoriteItemsEditTags));
    await tester.pump(const Duration(milliseconds: 600));
    final Finder tagsField = find.ancestor(
      of: find.text(testL10n.favoriteItemsTags),
      matching: find.byType(Column),
    );
    expect(tagsField, findsWidgets);
    await tester.enterText(
      find.descendant(of: tagsField.first, matching: find.byType(EditableText)),
      'sky, beach',
    );
    await tester.pump(const Duration(milliseconds: 700));
    expect(repository.edits.single.id, '1');
    expect(repository.edits.single.tags, <String>['sky', 'beach']);
  });
}
