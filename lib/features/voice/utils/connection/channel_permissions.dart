import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_dart/constants.dart';

bool resolveSelfCanStream({
  required bool isStage,
  required int? permissionBits,
  required bool stageSpeaker,
  required bool stageVideoAllowed,
}) {
  if (isStage) {
    return stageSpeaker &&
        permissionBits != null &&
        hasPermission(permissionBits, PermissionBits.stream) &&
        stageVideoAllowed;
  }
  return permissionBits == null ||
      hasPermission(permissionBits, PermissionBits.stream);
}
