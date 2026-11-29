import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/utils/move_file.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('fluxer_move_file_');
  });

  tearDown(() {
    root.deleteSync(recursive: true);
  });

  test('moves a file and leaves no staging copy', () async {
    final File source = File(p.join(root.path, 'a.bin'))
      ..writeAsBytesSync(<int>[1, 2]);
    final String destination = p.join(root.path, 'b.bin');

    final File moved = await moveFile(source, destination);

    expect(moved.readAsBytesSync(), <int>[1, 2]);
    expect(source.existsSync(), isFalse);
    expect(File('$destination.partial').existsSync(), isFalse);
  });

  test('deletes only empty directories', () async {
    final Directory empty = Directory(p.join(root.path, 'empty'))..createSync();
    final Directory full = Directory(p.join(root.path, 'full'))..createSync();
    File(p.join(full.path, 'keep')).writeAsStringSync('x');

    await deleteDirectoryIfEmpty(empty);
    await deleteDirectoryIfEmpty(full);
    await deleteDirectoryIfEmpty(Directory(p.join(root.path, 'missing')));

    expect(empty.existsSync(), isFalse);
    expect(full.existsSync(), isTrue);
  });
}
