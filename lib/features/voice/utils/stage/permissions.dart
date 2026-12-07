import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';

bool isStageModerator(int bits) {
  bool has(Permission permission) => hasPermission(bits, permission);
  return has(Permission.administrator) ||
      has(Permission.moderateStage) ||
      (has(Permission.manageChannels) &&
          has(Permission.muteMembers) &&
          has(Permission.moveMembers));
}

StagePermissions resolveStagePermissions(int? bits) {
  if (bits == null) {
    return StagePermissions.none;
  }
  final bool admin = hasPermission(bits, Permission.administrator);
  bool can(Permission permission) => admin || hasPermission(bits, permission);
  final bool moderator = isStageModerator(bits);
  return StagePermissions(
    canModerate: moderator,
    canManageSpeakers: moderator || can(Permission.muteMembers),
    canRequestToSpeak: can(Permission.requestToSpeak),
    canMentionEveryone: can(Permission.mentionEveryone),
    canConnect: can(Permission.connect),
    canStream: can(Permission.stream),
    canEditRequestAccess:
        can(Permission.manageChannels) && can(Permission.manageRoles),
  );
}
