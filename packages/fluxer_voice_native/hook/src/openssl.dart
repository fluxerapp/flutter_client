import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

import 'target.dart';

const String _version = '3.5.7';
const String _windowsPerl = r'C:\Strawberry\perl\bin\perl.exe';
const List<String> _options = <String>[
  'no-shared',
  'no-tests',
  'no-apps',
  'no-docs',
  'no-engine',
  'no-module',
  'no-legacy',
];

Future<Uri> opensslFor({
  required RustTarget target,
  required Uri voice,
  required Uri shared,
}) async {
  final File archive = File.fromUri(
    voice.resolve('dave/wasm/vendor/openssl-$_version.tar.gz'),
  );
  final String key = sha256
      .convert(
        '${target.triple} $_version ${_configuration(target)} '
                '${_environment(target)} ${_options.join(' ')}'
            .codeUnits,
      )
      .toString()
      .substring(0, 12);
  final Uri prefix = shared.resolve('openssl-${target.triple}-$key/');
  final File stamp = File.fromUri(prefix.resolve('.complete'));
  if (stamp.existsSync()) {
    return prefix;
  }
  final Directory work = Directory.fromUri(
    shared.resolve('openssl-build-${target.triple}/'),
  );
  if (work.existsSync()) {
    work.deleteSync(recursive: true);
  }
  work.createSync(recursive: true);
  try {
    if (target.isWindows) {
      await _buildOnWindows(target, archive, work.uri, prefix);
    } else {
      await _buildOnUnix(target, archive, work.uri, prefix);
    }
    stamp.createSync(recursive: true);
  } finally {
    work.deleteSync(recursive: true);
  }
  return prefix;
}

Future<void> _buildOnUnix(
  RustTarget target,
  File archive,
  Uri work,
  Uri prefix,
) async {
  await runTool('tar', <String>[
    'xzf',
    archive.path,
    '--strip-components=1',
  ], workingDirectory: work);
  final Map<String, String> environment = _environment(target);
  await runTool(
    'perl',
    <String>[
      'Configure',
      ..._configuration(target),
      ..._options,
      '--prefix=${p.fromUri(prefix)}',
      '--libdir=lib',
    ],
    workingDirectory: work,
    environment: environment,
  );
  await runTool(
    'make',
    <String>['-j${Platform.numberOfProcessors}', 'build_libs'],
    workingDirectory: work,
    environment: environment,
  );
  await runTool(
    'make',
    <String>['install_dev'],
    workingDirectory: work,
    environment: environment,
  );
}

Future<void> _buildOnWindows(
  RustTarget target,
  File archive,
  Uri work,
  Uri prefix,
) async {
  final DeveloperCommandPrompt? prompt =
      target.code.cCompiler?.windows.developerCommandPrompt;
  if (prompt == null) {
    throw StateError('The Windows build gave no Visual Studio environment');
  }
  final String perl = File(_windowsPerl).existsSync() ? _windowsPerl : 'perl';
  final String options = <String>[
    ..._configuration(target),
    ..._options,
    '"--prefix=${p.normalize(p.fromUri(prefix))}"',
    '--libdir=lib',
  ].join(' ');
  final List<String> commands = <String>[
    '@echo off',
    'call "${p.fromUri(prompt.script)}" ${prompt.arguments.join(' ')}',
    '"%SystemRoot%\\System32\\tar.exe" xzf "${archive.path}" --strip-components=1',
    '"$perl" Configure $options',
    'nmake /nologo build_libs',
    'nmake /nologo install_dev',
  ];
  final File script = File.fromUri(work.resolve('build.bat'))
    ..writeAsStringSync(commands.join(' || exit /b 1\r\n'));
  await runTool('cmd', <String>[
    '/d',
    '/c',
    script.path,
  ], workingDirectory: work);
}

List<String> _configuration(RustTarget target) {
  final Architecture arch = target.code.targetArchitecture;
  if (target.isAndroid) {
    final String name = switch (arch) {
      Architecture.arm64 => 'android-arm64',
      Architecture.arm => 'android-arm',
      _ => 'android-x86_64',
    };
    return <String>[name, '-D__ANDROID_API__=${target.androidApi}'];
  }
  if (target.isIOSSimulator) {
    return <String>[
      if (arch == Architecture.arm64)
        'iossimulator-arm64-xcrun'
      else
        'iossimulator-x86_64-xcrun',
      '-mios-simulator-version-min=${target.iosVersion}',
    ];
  }
  if (target.isIOS) {
    return <String>[
      'ios64-xcrun',
      '-mios-version-min=${target.iosVersion}',
    ];
  }
  if (target.isMacOS) {
    return <String>[
      if (arch == Architecture.arm64) 'darwin64-arm64' else 'darwin64-x86_64',
    ];
  }
  if (target.isWindows) {
    return <String>[
      if (arch == Architecture.arm64) 'VC-WIN64-ARM' else 'VC-WIN64A',
      'no-asm',
    ];
  }
  return <String>[
    if (arch == Architecture.arm64) 'linux-aarch64' else 'linux-x86_64',
    '-fPIC',
  ];
}

Map<String, String> _environment(RustTarget target) {
  if (target.isMacOS) {
    return <String, String>{
      'MACOSX_DEPLOYMENT_TARGET': target.macosVersion,
      'CC': '/usr/bin/clang',
    };
  }
  if (target.isAndroid) {
    final String separator = Platform.isWindows ? ';' : ':';
    return <String, String>{
      'ANDROID_NDK_ROOT': target.ndkRoot.path,
      'PATH':
          '${target.ndkToolchain.path}$separator'
          '${Platform.environment['PATH'] ?? ''}',
    };
  }
  return const <String, String>{};
}
