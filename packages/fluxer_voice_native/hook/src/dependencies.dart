import 'dart:io';

import 'package:path/path.dart' as p;

const Set<String> _manifests = <String>{
  'Cargo.toml',
  'Cargo.lock',
  'cpal/Cargo.toml',
};
final RegExp _separator = RegExp(r'(?<!\\) ');

Future<Set<Uri>> buildDependencies({
  required Uri crate,
  required Uri fluxer,
  required Uri voice,
  required File depInfo,
  required List<Uri> generated,
}) async => <Uri>{
  for (final String name in _manifests) crate.resolve(name),
  fluxer.resolve('rust-toolchain.toml'),
  await for (final File file in _filesUnder(Directory.fromUri(voice)))
    if (file.uri.pathSegments.last == 'Cargo.toml') file.uri,
  for (final String path in _sources(await depInfo.readAsString()))
    if (!generated.any((Uri root) => p.isWithin(p.fromUri(root), path)))
      if (FileSystemEntity.isDirectorySync(path))
        await for (final File file in _filesUnder(Directory(path)))
          file.uri.normalizePath()
      else
        Uri.file(path).normalizePath(),
};

Iterable<String> _sources(String depInfo) {
  final String rule = depInfo.split('\n').first;
  return rule
      .substring(rule.indexOf(': ') + 2)
      .split(_separator)
      .where((String path) => path.isNotEmpty)
      .map((String path) => path.replaceAll(r'\ ', ' '));
}

Stream<File> _filesUnder(Directory directory) => directory
    .list(recursive: true)
    .where((FileSystemEntity entity) => entity is File)
    .cast<File>();
