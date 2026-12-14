import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_dart/constants.dart';

const String _guildId = '100';

MemberRole _role(String id, {int position = 1, int permissions = 0}) =>
    MemberRole(
      id: id,
      name: 'Role $id',
      color: 0,
      position: position,
      permissions: permissions,
    );

SelfAssignableRoleContext _context(
  List<MemberRole> roles, {
  List<({String roleId, int allow})> overwrites =
      const <({String roleId, int allow})>[],
}) => buildSelfAssignableRoleContext(
  roles: roles,
  everyoneRoleId: _guildId,
  roleOverwrites: overwrites,
);

void main() {
  group('selfAssignableRoleBlock', () {
    test('allows a plain role below every moderator role', () {
      final MemberRole member = _role('201');
      final MemberRole moderator = _role(
        '202',
        position: 5,
        permissions: PermissionBits.kickMembers,
      );
      expect(
        selfAssignableRoleBlock(
          member,
          _context(<MemberRole>[member, moderator]),
        ),
        isNull,
      );
    });

    test('blocks roles with moderation permissions', () {
      final MemberRole role = _role(
        '201',
        permissions: PermissionBits.manageMessages,
      );
      expect(
        selfAssignableRoleBlock(role, _context(<MemberRole>[role])),
        SelfAssignableRoleBlock.elevatedPermissions,
      );
    });

    test('blocks roles granted elevated permissions in a channel', () {
      final MemberRole role = _role('201');
      expect(
        selfAssignableRoleBlock(
          role,
          _context(
            <MemberRole>[role],
            overwrites: <({String roleId, int allow})>[
              (roleId: '201', allow: PermissionBits.manageChannels),
            ],
          ),
        ),
        SelfAssignableRoleBlock.elevatedPermissions,
      );
    });

    test('blocks roles at or above the lowest moderator role', () {
      final MemberRole moderator = _role(
        '202',
        position: 3,
        permissions: PermissionBits.banMembers,
      );
      final MemberRole above = _role('201', position: 4);
      final MemberRole tiedOlder = _role('199', position: 3);
      final MemberRole tiedNewer = _role('203', position: 3);
      final SelfAssignableRoleContext context = _context(<MemberRole>[
        moderator,
        above,
        tiedOlder,
        tiedNewer,
      ]);
      expect(
        selfAssignableRoleBlock(above, context),
        SelfAssignableRoleBlock.aboveModeratorRoles,
      );
      expect(
        selfAssignableRoleBlock(tiedOlder, context),
        SelfAssignableRoleBlock.aboveModeratorRoles,
      );
      expect(selfAssignableRoleBlock(tiedNewer, context), isNull);
    });

    test('ignores the everyone role when finding moderators', () {
      final MemberRole everyone = _role(
        _guildId,
        position: 0,
        permissions: PermissionBits.kickMembers,
      );
      final MemberRole role = _role('201', position: 2);
      expect(
        selfAssignableRoleBlock(role, _context(<MemberRole>[everyone, role])),
        isNull,
      );
    });
  });

  group('evaluateSelfAssignableRolePick', () {
    test('swaps the held role when only one is allowed', () {
      final SelfAssignableRolePick pick = evaluateSelfAssignableRolePick(
        sectionRoleIds: <String>['1', '2'],
        maxRoles: 1,
        roleId: '2',
        hasRole: (String id) => id == '1',
      );
      expect(pick, isA<SelfAssignableRolePickAllowed>());
      expect((pick as SelfAssignableRolePickAllowed).replacedRoleIds, <String>[
        '1',
      ]);
    });

    test('denies a pick past the limit', () {
      final SelfAssignableRolePick pick = evaluateSelfAssignableRolePick(
        sectionRoleIds: <String>['1', '2', '3'],
        maxRoles: 2,
        roleId: '3',
        hasRole: (String id) => id != '3',
      );
      expect(pick, isA<SelfAssignableRolePickDenied>());
    });

    test('lets members drop a role when at the limit', () {
      final SelfAssignableRolePick pick = evaluateSelfAssignableRolePick(
        sectionRoleIds: <String>['1', '2'],
        maxRoles: 2,
        roleId: '1',
        hasRole: (_) => true,
      );
      expect(pick, isA<SelfAssignableRolePickAllowed>());
    });
  });

  test('canUseSelfAssignableRoleSection needs one required role', () {
    expect(canUseSelfAssignableRoleSection(<String>[], <String>{}), isTrue);
    expect(
      canUseSelfAssignableRoleSection(<String>['5'], <String>{'4'}),
      isFalse,
    );
    expect(
      canUseSelfAssignableRoleSection(<String>['5', '6'], <String>{'6'}),
      isTrue,
    );
  });

  test('visible sections hide locked sections and blocked roles', () {
    final MemberRole open = _role('201');
    final MemberRole elevated = _role(
      '202',
      position: 5,
      permissions: PermissionBits.administrator,
    );
    final Map<String, MemberRole> rolesById = <String, MemberRole>{
      for (final MemberRole role in <MemberRole>[open, elevated]) role.id: role,
    };
    final List<ResolvedSelfAssignableRoleSection> sections =
        resolveSelfAssignableRoleSections(
          guildId: _guildId,
          rolesById: rolesById,
          sections: const <SelfAssignableRoleSection>[
            SelfAssignableRoleSection(
              id: 's1',
              roles: <SelfAssignableRole>[
                SelfAssignableRole(id: '201'),
                SelfAssignableRole(id: '202'),
                SelfAssignableRole(id: 'deleted'),
              ],
            ),
            SelfAssignableRoleSection(
              id: 's2',
              roles: <SelfAssignableRole>[SelfAssignableRole(id: '201')],
              requiredRoleIds: <String>['300'],
            ),
          ],
        );
    final List<ResolvedSelfAssignableRoleSection> visible =
        visibleSelfAssignableRoleSections(
          sections: sections,
          memberRoleIds: <String>{},
          context: _context(rolesById.values.toList()),
        );
    expect(visible, hasLength(1));
    expect(visible.single.section.id, 's1');
    expect(
      visible.single.roles.map((ResolvedSelfAssignableRole r) => r.role.id),
      <String>['201'],
    );
  });

  test('sections survive a JSON round trip', () {
    const SelfAssignableRoleSection section = SelfAssignableRoleSection(
      id: 's1',
      content: 'Pick a colour',
      roles: <SelfAssignableRole>[
        SelfAssignableRole(id: '201', description: 'Red'),
      ],
      maxRoles: 1,
      requiredRoleIds: <String>['300'],
    );
    final List<SelfAssignableRoleSection> decoded =
        decodeSelfAssignableRoleSections(
          jsonEncode(<Map<String, Object?>>[section.toJson()]),
        );
    expect(decoded, <SelfAssignableRoleSection>[section]);
    expect(decodeSelfAssignableRoleSections('not json'), isEmpty);
  });
}
