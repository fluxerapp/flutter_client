import 'package:fluxer_dart/constants.dart';

const List<int> membersPagePermissions = <int>[
  PermissionBits.manageGuild,
  PermissionBits.manageRoles,
  PermissionBits.manageNicknames,
  PermissionBits.banMembers,
  PermissionBits.moderateMembers,
  PermissionBits.kickMembers,
];

int get membersPagePermissionsMask => membersPagePermissions.fold<int>(
  0,
  (int mask, int permission) => mask | permission,
);

bool hasMembersPagePermission(int permissions) {
  return (permissions & membersPagePermissionsMask) != 0;
}
