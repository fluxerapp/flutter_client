import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/utils/conjunction_list.dart';

import '../../helpers/test_l10n.dart';

void main() {
  test('joins any number of items', () {
    expect(formatConjunctionList(testL10n, <String>[]), isEmpty);
    expect(formatConjunctionList(testL10n, <String>['a']), 'a');
    expect(
      formatConjunctionList(testL10n, <String>['a', 'b']),
      testL10n.listConjunctionPair('a', 'b'),
    );
    expect(
      formatConjunctionList(testL10n, <String>['a', 'b', 'c', 'd']),
      testL10n.listConjunctionLast(
        testL10n.listConjunctionMiddle(
          testL10n.listConjunctionMiddle('a', 'b'),
          'c',
        ),
        'd',
      ),
    );
  });
}
