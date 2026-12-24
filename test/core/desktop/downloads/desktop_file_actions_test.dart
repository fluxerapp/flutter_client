import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/downloads/desktop_file_actions.dart';

void main() {
  group('revealLinuxFileWithFallbacks', () {
    test('prefers OpenURI portal and skips FileManager1 on success', () async {
      final List<String> calls = <String>[];
      final bool revealed = await revealLinuxFileWithFallbacks(
        '/tmp/example.png',
        openDirectoryPortal: (String path) async {
          calls.add('portal:$path');
          return true;
        },
        fileManagerShowItems: (String path) async {
          calls.add('fm:$path');
          return true;
        },
      );
      expect(revealed, isTrue);
      expect(calls, <String>['portal:/tmp/example.png']);
    });

    test('falls back to FileManager1 when OpenURI portal fails', () async {
      final List<String> calls = <String>[];
      final bool revealed = await revealLinuxFileWithFallbacks(
        '/tmp/example.png',
        openDirectoryPortal: (String path) async {
          calls.add('portal:$path');
          return false;
        },
        fileManagerShowItems: (String path) async {
          calls.add('fm:$path');
          return true;
        },
      );
      expect(revealed, isTrue);
      expect(calls, <String>[
        'portal:/tmp/example.png',
        'fm:/tmp/example.png',
      ]);
    });
  });
}
