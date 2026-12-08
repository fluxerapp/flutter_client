import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_dart/constants.dart';

void main() {
  int bits(List<int> permissions) =>
      permissions.fold(0, (int value, int permission) => value | permission);

  test('stage moderators need manage channels, mute and move members', () {
    final StagePermissions partial = resolveStagePermissions(
      bits(<int>[PermissionBits.manageChannels, PermissionBits.muteMembers]),
    );
    expect(partial.canModerate, isFalse);
    expect(partial.canManageSpeakers, isTrue);
    final StagePermissions full = resolveStagePermissions(
      bits(<int>[
        PermissionBits.manageChannels,
        PermissionBits.muteMembers,
        PermissionBits.moveMembers,
      ]),
    );
    expect(full.canModerate, isTrue);
  });

  test('moderate stage alone makes a stage moderator', () {
    final StagePermissions moderator = resolveStagePermissions(
      PermissionBits.moderateStage,
    );
    expect(moderator.canModerate, isTrue);
    expect(moderator.canManageSpeakers, isTrue);
    expect(moderator.canEditRequestAccess, isFalse);
  });

  test('administrators can do everything on a stage', () {
    final StagePermissions admin = resolveStagePermissions(
      PermissionBits.administrator,
    );
    expect(admin.canModerate, isTrue);
    expect(admin.canRequestToSpeak, isTrue);
  });
}
