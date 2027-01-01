import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/permission_spec.dart';
import 'package:fluxer_dart/constants.dart';

import '../../../../../helpers/test_l10n.dart';

void main() {
  final FluxerLocalizations l10n = testL10n;

  test('generateGuildPermissionSpec returns five categories', () {
    final List<GuildPermissionCategorySpec> specs = generateGuildPermissionSpec(
      l10n,
    );
    expect(specs, hasLength(5));
    expect(specs.first.title, l10n.permissionCategoryCommunityWide);
    expect(
      specs.last.permissions.map((entry) => entry.flag),
      contains(PermissionBits.updateRtcRegion),
    );
  });

  test('soundboard permissions follow video once sounds are active', () {
    List<int> flags({required bool soundboard}) => generateGuildPermissionSpec(
      l10n,
      soundboard: soundboard,
    ).expand((spec) => spec.permissions).map((entry) => entry.flag).toList();
    final List<int> active = flags(soundboard: true);
    expect(
      active.skip(active.indexOf(PermissionBits.stream) + 1).take(2),
      <int>[PermissionBits.useSoundboard, PermissionBits.useExternalSounds],
    );
    expect(
      flags(soundboard: false),
      isNot(contains(PermissionBits.useSoundboard)),
    );
  });

  test('thread permissions are listed', () {
    final List<int> threaded = generateGuildPermissionSpec(
      l10n,
    ).expand((spec) => spec.permissions).map((entry) => entry.flag).toList();
    expect(
      threaded.where(threadPermissionOrder.contains).toList(),
      threadPermissionOrder,
    );
  });

  test('filterGuildPermissionSpec matches permission titles', () {
    final List<GuildPermissionCategorySpec> specs = generateGuildPermissionSpec(
      l10n,
    );
    final List<GuildPermissionCategorySpec> filtered =
        filterGuildPermissionSpec(specs: specs, query: 'pin');
    expect(filtered, isNotEmpty);
    expect(
      filtered
          .expand((spec) => spec.permissions)
          .any((entry) => entry.flag == PermissionBits.pinMessages),
      isTrue,
    );
  });
}
