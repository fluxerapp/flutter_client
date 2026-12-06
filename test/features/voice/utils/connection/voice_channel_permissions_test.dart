import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_permissions.dart';

void main() {
  group('resolveVoiceChannelPermissions', () {
    test('includes priority speaker when bit is set', () {
      final VoiceChannelPermissions permissions =
          resolveVoiceChannelPermissions(Permission.prioritySpeaker.value);

      expect(permissions.canPrioritySpeaker, isTrue);
      expect(permissions.canSpeak, isFalse);
    });

    test('defaults canPrioritySpeaker to false without bit', () {
      final VoiceChannelPermissions permissions =
          resolveVoiceChannelPermissions(
            Permission.speak.value | Permission.connect.value,
          );

      expect(permissions.canPrioritySpeaker, isFalse);
      expect(permissions.canSpeak, isTrue);
      expect(permissions.canConnect, isTrue);
    });
  });

  group('resolveVoiceChannelPermissionsForChannel', () {
    test('returns null when channel or bits are missing', () {
      expect(
        resolveVoiceChannelPermissionsForChannel(
          channelId: null,
          permissionBits: Permission.speak.value,
        ),
        isNull,
      );
      expect(
        resolveVoiceChannelPermissionsForChannel(
          channelId: 'voice-1',
          permissionBits: null,
        ),
        isNull,
      );
    });
  });

  group('resolveSelfCanStream', () {
    bool resolve({
      bool isStage = false,
      int? bits,
      bool stageSpeaker = true,
      bool stageVideoAllowed = true,
    }) => resolveSelfCanStream(
      isStage: isStage,
      permissionBits: bits,
      stageSpeaker: stageSpeaker,
      stageVideoAllowed: stageVideoAllowed,
    );

    test('voice channels need the stream bit', () {
      expect(resolve(bits: Permission.connect.value), isFalse);
      expect(resolve(bits: Permission.stream.value), isTrue);
    });

    test('voice channels allow streaming while bits are loading', () {
      expect(resolve(), isTrue);
    });

    test('stages need a speaker with the stream bit under the video limit', () {
      final int bits = Permission.stream.value;
      expect(resolve(isStage: true, bits: bits), isTrue);
      expect(resolve(isStage: true, bits: bits, stageSpeaker: false), isFalse);
      expect(
        resolve(isStage: true, bits: bits, stageVideoAllowed: false),
        isFalse,
      );
      expect(resolve(isStage: true, bits: Permission.speak.value), isFalse);
      expect(resolve(isStage: true), isFalse);
    });
  });
}
