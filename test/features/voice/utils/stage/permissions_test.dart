import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';

void main() {
  int bits(List<Permission> permissions) => permissions.fold(
    0,
    (int value, Permission permission) => value | permission.value,
  );

  test('stage moderators need manage channels, mute and move members', () {
    final StagePermissions partial = resolveStagePermissions(
      bits(<Permission>[Permission.manageChannels, Permission.muteMembers]),
    );
    expect(partial.canModerate, isFalse);
    expect(partial.canManageSpeakers, isTrue);
    final StagePermissions full = resolveStagePermissions(
      bits(<Permission>[
        Permission.manageChannels,
        Permission.muteMembers,
        Permission.moveMembers,
      ]),
    );
    expect(full.canModerate, isTrue);
  });

  test('moderate stage alone makes a stage moderator', () {
    final StagePermissions moderator = resolveStagePermissions(
      Permission.moderateStage.value,
    );
    expect(moderator.canModerate, isTrue);
    expect(moderator.canManageSpeakers, isTrue);
    expect(moderator.canEditRequestAccess, isFalse);
  });

  test('administrators can do everything on a stage', () {
    final StagePermissions admin = resolveStagePermissions(
      Permission.administrator.value,
    );
    expect(admin.canModerate, isTrue);
    expect(admin.canRequestToSpeak, isTrue);
  });
}
