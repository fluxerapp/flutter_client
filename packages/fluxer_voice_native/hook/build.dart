import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:path/path.dart' as p;

import 'src/dependencies.dart';
import 'src/ffmpeg.dart';
import 'src/nasm.dart';
import 'src/openssl.dart';
import 'src/target.dart';

const String _libraryBaseName = 'fluxer_voice_native';

void main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) {
      return;
    }
    final RustTarget target = RustTarget.of(input.config.code);
    final Uri crate = input.packageRoot.resolve('rust/');
    final Uri fluxer = input.packageRoot.resolve('../../fluxer/');
    final Uri voice = fluxer.resolve('fluxer_voice/');
    final Uri cargoTarget = target.cargoTarget(input.outputDirectoryShared);
    final Uri openssl = await opensslFor(
      target: target,
      voice: voice,
      shared: input.outputDirectoryShared,
    );

    final FfmpegBuild? ffmpeg = target.isLinux
        ? FfmpegBuild(crate: crate, voice: voice)
        : null;

    await runTool(
      'cargo',
      <String>[
        'build',
        '--release',
        '--locked',
        '--lib',
        if (target.features case final String features) ...<String>[
          '--features',
          features,
        ],
        '--manifest-path',
        crate.resolve('Cargo.toml').toFilePath(),
        '--target',
        target.triple,
      ],
      workingDirectory: fluxer,
      environment: <String, String>{
        ...target.environment(input.outputDirectoryShared),
        'CARGO_TARGET_DIR': cargoTarget.toFilePath(),
        'OPENSSL_ROOT_DIR': p.fromUri(openssl),
        'FLUXER_VOICE_DAVE_STATIC': '1',
        'FLUXER_FFMPEG_DIR': ?await ffmpeg
            ?.prefixFor(target, shared: input.outputDirectoryShared)
            .then(p.fromUri),
        'NASM': ?await nasmFor(target, workingDirectory: fluxer),
      },
    );

    final String libraryName = input.config.code.targetOS.dylibFileName(
      _libraryBaseName,
    );
    final Uri library = input.outputDirectory.resolve(libraryName);
    await File.fromUri(
      cargoTarget.resolve('${target.triple}/release/$libraryName'),
    ).copy(library.toFilePath());
    output.assets.code.add(
      CodeAsset(
        package: input.packageName,
        name: 'src/native/bindings.dart',
        linkMode: DynamicLoadingBundled(),
        file: library,
      ),
    );
    output.dependencies.addAll(<Uri>{
      ...?ffmpeg?.dependencies,
      ...await buildDependencies(
        crate: crate,
        fluxer: fluxer,
        voice: voice,
        depInfo: File.fromUri(
          cargoTarget.resolve(
            '${target.triple}/release/${p.setExtension(libraryName, '.d')}',
          ),
        ),
        generated: <Uri>[cargoTarget, input.outputDirectoryShared],
      ),
    });
  });
}
