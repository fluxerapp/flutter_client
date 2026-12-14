import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_grid_navigation.dart';
import 'package:fluxer_app/material_ui.dart';

KeyDownEvent _down(LogicalKeyboardKey key) => KeyDownEvent(
  physicalKey: PhysicalKeyboardKey.keyA,
  logicalKey: key,
  timeStamp: Duration.zero,
);

void main() {
  ExpressionGridNavigator<String> navigator() =>
      ExpressionGridNavigator<String>()
        ..rows = chunkExpressionGridRows<String>(
          <String>['a', 'b', 'c', 'd', 'e'],
          columns: 3,
          top: 0,
          rowHeight: 48,
        );

  group('applyDefaultSelection', () {
    test('selects the first item once per key', () {
      final ExpressionGridNavigator<String> nav = navigator();

      expect(nav.applyDefaultSelection(''), 'a');
      expect(nav.position, const ExpressionGridPosition(0, 0));
      expect(nav.applyDefaultSelection(''), isNull);
      expect(nav.applyDefaultSelection('smile'), 'a');
    });

    test('reapplies after the rows were empty', () {
      final ExpressionGridNavigator<String> nav = navigator();
      final List<ExpressionGridRow<String>> rows = nav.rows;

      expect(nav.applyDefaultSelection('x'), 'a');
      nav.rows = const [];
      expect(nav.applyDefaultSelection('x'), isNull);
      nav.rows = rows;
      expect(nav.applyDefaultSelection('x'), 'a');
    });
  });

  test('keyboard movement continues from the hovered item', () {
    final ExpressionGridNavigator<String> nav = navigator()..hoveredItem = 'b';
    final ScrollController controller = ScrollController();
    addTearDown(controller.dispose);
    String? highlighted;

    final KeyEventResult result = nav.handleKey(
      _down(LogicalKeyboardKey.arrowRight),
      scrollController: controller,
      onHighlight: (String item) => highlighted = item,
      onPick: (_) {},
    );

    expect(result, KeyEventResult.handled);
    expect(highlighted, 'c');
    expect(nav.position, const ExpressionGridPosition(0, 2));
  });
}
