import 'package:fluxer_dart/constants.dart';

const int allPermissions = PermissionBits.all | ThreadPermissionBits.all;

const int defaultPermissions = PermissionBits.defaults;

int everyoneRolePermissionsFromString(String? raw) {
  if (raw == null || raw.isEmpty) {
    return defaultPermissions;
  }
  return int.tryParse(raw) ?? defaultPermissions;
}

bool hasPermission(int permissions, int permission) =>
    (permissions & permission) != 0;

bool bypassesSlowmode(int permissions) =>
    hasPermission(permissions, PermissionBits.bypassSlowmode);

const int elevatedPermissions =
    PermissionBits.elevated | ThreadPermissionBits.manageThreads;

const int guildMfaLevelElevated = 1;

bool isGuildMfaRestricted({
  required int guildMfaLevel,
  required bool isGuildOwner,
  required bool userLacksMfa,
}) => guildMfaLevel == guildMfaLevelElevated && !isGuildOwner && userLacksMfa;

int applyGuildMfaRestriction(int permissions, {required bool restricted}) =>
    restricted ? permissions & ~elevatedPermissions : permissions;
