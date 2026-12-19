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

  testWidgets('phones name what the switch does there', (tester) async {
    useScreen(tester, const Size(390, 844));
    expect(tabsSettingLabel(testL10n), testL10n.tabsSettingLabelPhone);
    expect(
      tabsSettingDescription(testL10n),
      testL10n.tabsSettingDescriptionPhone,
    );
    for (final String term in <String>[
      testL10n.tabsSettingLabel,
      testL10n.tabsSettingLabelPhone,
      testL10n.tabsSettingSearchMultipleAccounts,
    ]) {
      expect(search(term), contains(testL10n.tabsSettingLabelPhone));
    }
  });

  testWidgets('tablets keep the tabs name in both orientations', (
    tester,
  ) async {
    for (final Size size in const <Size>[Size(834, 1194), Size(1194, 834)]) {
      useScreen(tester, size);
      expect(tabsSettingLabel(testL10n), testL10n.tabsSettingLabel);
    }
    expect(
      search(testL10n.tabsSettingLabelPhone),
      contains(testL10n.tabsSettingLabel),
    );
  });

  test('desktop keeps the tabs name', () {
    expect(tabsSettingLabel(testL10n), testL10n.tabsSettingLabel);
    expect(tabsSettingDescription(testL10n), testL10n.tabsSettingDescription);
  });
}
