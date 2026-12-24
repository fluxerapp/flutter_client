import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_permissions.dart';
import 'package:fluxer_dart/constants.dart';

void main() {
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
      expect(resolve(bits: PermissionBits.connect), isFalse);
      expect(resolve(bits: PermissionBits.stream), isTrue);
    });

    test('voice channels allow streaming while bits are loading', () {
      expect(resolve(), isTrue);
    });

    test('stages need a speaker with the stream bit under the video limit', () {
      const int bits = PermissionBits.stream;
      expect(resolve(isStage: true, bits: bits), isTrue);
      expect(resolve(isStage: true, bits: bits, stageSpeaker: false), isFalse);
      expect(
        resolve(isStage: true, bits: bits, stageVideoAllowed: false),
        isFalse,
      );
      expect(resolve(isStage: true, bits: PermissionBits.speak), isFalse);
      expect(resolve(isStage: true), isFalse);
    });
  });
}
