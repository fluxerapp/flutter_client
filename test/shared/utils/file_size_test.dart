import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/utils/file_size.dart';

import '../../helpers/test_l10n.dart';

void main() {
  test('whole sizes drop the fraction only when asked', () {
    final String unit = testL10n.favoriteItemsSizeUnitMegabyte;
    expect(fileSizeLabel(testL10n, 250 << 20), '250.0 $unit');
    expect(
      fileSizeLabel(testL10n, 250 << 20, alwaysShowFraction: false),
      '250 $unit',
    );
    expect(
      fileSizeLabel(testL10n, 5 << 19, alwaysShowFraction: false),
      '2.5 $unit',
    );
  });
}
