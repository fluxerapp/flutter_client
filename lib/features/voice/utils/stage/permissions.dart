import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';

StagePermissions resolveStagePermissions(int? bits) {
  if (bits == null) {
    return StagePermissions.none;
  }
  final bool admin = hasPermission(bits, Permission.administrator);
  bool can(Permission permission) => admin || hasPermission(bits, permission);
  return StagePermissions(
    canModerate:
        can(Permission.manageChannels) &&
        can(Permission.muteMembers) &&
        can(Permission.moveMembers),
    canManageSpeakers: can(Permission.muteMembers),
    canRequestToSpeak: can(Permission.requestToSpeak),
    canMoveMembers: can(Permission.moveMembers),
    canMentionEveryone: can(Permission.mentionEveryone),
    canConnect: can(Permission.connect),
    canStream: can(Permission.stream),
    canEditRequestAccess:
        can(Permission.manageChannels) && can(Permission.manageRoles),
  );
}
