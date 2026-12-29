import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/guild/settings_tab.dart';
import 'package:fluxer_dart/constants.dart';

void main() {
  test('the soundboard tab needs a soundboard and a sound permission', () {
    bool visible({required int permissions, required bool hasSoundboard}) =>
        visibleGuildSettingsTabs(
          permissions: permissions,
          guild: null,
          isTouchPrimary: false,
          hasSoundboard: hasSoundboard,
        ).contains(GuildSettingsTab.soundboard);
    for (final int permission in <int>[
      PermissionBits.createExpressions,
      PermissionBits.manageExpressions,
    ]) {
      expect(visible(permissions: permission, hasSoundboard: true), isTrue);
      expect(visible(permissions: permission, hasSoundboard: false), isFalse);
    }
    expect(
      visible(permissions: PermissionBits.manageRoles, hasSoundboard: true),
      isFalse,
    );
  });

  test('the soundboard tab survives a round trip through the url', () {
    expect(
      guildSettingsTabFromQuery(
        guildSettingsTabQuery(GuildSettingsTab.soundboard),
      ),
      GuildSettingsTab.soundboard,
    );
  });
}
