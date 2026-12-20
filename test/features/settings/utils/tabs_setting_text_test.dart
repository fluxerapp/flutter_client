import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/tabs_setting_text.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  void useScreen(WidgetTester tester, Size size) {
    debugSetFluxerRuntimeMobileFormFactor(value: true);
    tester.view
      ..devicePixelRatio = 3
      ..physicalSize = size * 3;
    addTearDown(() {
      debugSetFluxerRuntimeMobileFormFactor(value: null);
      tester.view.reset();
    });
  }

  List<String> search(String query) => <String>[
    for (final UserSettingsSearchHit hit in searchUserSettings(
      l10n: testL10n,
      query: query,
      visibleSections: <UserSettingsSection>{UserSettingsSection.advanced},
      isTouchPrimary: true,
    ))
      hit.label,
  ];

  testWidgets('phones only offer fast account switching', (tester) async {
    useScreen(tester, const Size(390, 844));
    expect(accountsSettingLabel(testL10n), testL10n.tabsSettingLabelPhone);
    expect(
      accountsSettingDescription(testL10n),
      testL10n.tabsSettingDescriptionPhone,
    );
    for (final String term in <String>[
      testL10n.accountsSettingLabel,
      testL10n.tabsSettingLabelPhone,
    ]) {
      expect(search(term), contains(testL10n.tabsSettingLabelPhone));
    }
    expect(
      search(testL10n.tabsSettingLabel),
      isNot(contains(testL10n.tabsSettingLabel)),
    );
    expect(
      search(testL10n.navigationButtonsSettingLabel),
      isNot(contains(testL10n.navigationButtonsSettingLabel)),
    );
  });

  testWidgets('tablets find every setting in both orientations', (
    tester,
  ) async {
    for (final Size size in const <Size>[Size(834, 1194), Size(1194, 834)]) {
      useScreen(tester, size);
      for (final String label in <String>[
        testL10n.accountsSettingLabel,
        testL10n.accountBarSettingLabel,
        testL10n.tabsSettingLabel,
        testL10n.navigationButtonsSettingLabel,
      ]) {
        expect(search(label), contains(label));
      }
    }
    expect(
      search(testL10n.tabsSettingLabelPhone),
      contains(testL10n.accountsSettingLabel),
    );
  });

  test('desktop speaks of the title bar', () {
    expect(accountsSettingLabel(testL10n), testL10n.accountsSettingLabel);
    expect(
      tabsSettingDescription(testL10n),
      testL10n.tabsSettingTitleBarDescription,
    );
    expect(
      navigationButtonsSettingDescription(testL10n),
      testL10n.navigationButtonsSettingTitleBarDescription,
    );
  });
}
