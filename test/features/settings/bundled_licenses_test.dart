import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/utils/bundled_licenses.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled licence assets load with text on every platform', () async {
    for (final TargetPlatform platform in TargetPlatform.values) {
      for (final BundledLicense license in bundledLicenses(platform)) {
        final String text = await rootBundle.loadString(license.asset);
        expect(text.trim(), isNotEmpty, reason: license.asset);
      }
    }
  });
}
