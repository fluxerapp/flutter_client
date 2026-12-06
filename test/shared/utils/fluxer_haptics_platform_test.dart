import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FluxerHaptics', () {
    late List<String> calls;

    setUp(() {
      calls = <String>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel('gaimon'), (
            MethodCall call,
          ) async {
            calls.add(call.method);
            return null;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel('gaimon'), null);
    });

    test('send does not call the gaimon channel on a desktop host', () async {
      FluxerHaptics.send();
      FluxerHaptics.soft();
      FluxerHaptics.selection();
      await Future<void>.delayed(Duration.zero);

      expect(
        calls,
        isEmpty,
        reason:
            'gaimon only implements iOS and Android, desktop has no handler',
      );
    });
  }, skip: !(Platform.isLinux || Platform.isWindows || Platform.isMacOS));
}
