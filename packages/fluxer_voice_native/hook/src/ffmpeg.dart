import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

import 'target.dart';

final class FfmpegBuild {
  FfmpegBuild({required Uri crate, required Uri voice})
    : _script = File.fromUri(crate.resolve('codecs/build/ffmpeg.sh')),
      _upstream = File.fromUri(
        voice.resolve('desktop/third-party/build-ffmpeg.sh'),
      ),
      _pins = File.fromUri(voice.resolve('desktop/third-party/tarballs.lock'));

  final File _script;
  final File _upstream;
  final File _pins;

  List<Uri> get dependencies => <Uri>[_script.uri, _upstream.uri, _pins.uri];

  Future<Uri> prefixFor(RustTarget target, {required Uri shared}) async {
    final String key = sha256
        .convert(<int>[
          for (final File file in <File>[_script, _upstream, _pins])
            ...file.readAsBytesSync(),
        ])
        .toString()
        .substring(0, 12);
    final Uri prefix = shared.resolve('ffmpeg-${target.triple}-$key/');
    final File stamp = File.fromUri(prefix.resolve('.complete'));
    if (!stamp.existsSync()) {
      await runTool('bash', <String>[
        _script.path,
        _upstream.path,
        target.triple,
        p.fromUri(shared),
        p.fromUri(prefix),
      ], workingDirectory: shared);
      stamp.createSync();
    }
    return prefix;
  }
}
