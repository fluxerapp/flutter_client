import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_dart/constants.dart';

bool isStageModerator(int bits) {
  bool has(int permission) => hasPermission(bits, permission);
  return has(PermissionBits.administrator) ||
      has(PermissionBits.moderateStage) ||
      (has(PermissionBits.manageChannels) &&
          has(PermissionBits.muteMembers) &&
          has(PermissionBits.moveMembers));
}

bool showsStageHandControl({
  required StageRole role,
  required bool canManageSpeakers,
}) =>
    canManageSpeakers &&
    (role == StageRole.audience || role == StageRole.requesting);

StagePermissions resolveStagePermissions(int? bits) {
  if (bits == null) {
    return StagePermissions.none;
  }
  final bool admin = hasPermission(bits, PermissionBits.administrator);
  bool can(int permission) => admin || hasPermission(bits, permission);
  final bool moderator = isStageModerator(bits);
  return StagePermissions(
    canModerate: moderator,
    canManageSpeakers: moderator || can(PermissionBits.muteMembers),
    canRequestToSpeak: can(PermissionBits.requestToSpeak),
    canMentionEveryone: can(PermissionBits.mentionEveryone),
    canConnect: can(PermissionBits.connect),
    canStream: can(PermissionBits.stream),
    canEditRequestAccess:
        can(PermissionBits.manageChannels) && can(PermissionBits.manageRoles),
  );
}
