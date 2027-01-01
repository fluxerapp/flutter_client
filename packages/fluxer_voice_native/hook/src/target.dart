import 'dart:io';
import 'dart:math';

import 'package:code_assets/code_assets.dart';

const int _macosVersion = 13;

final class RustTarget {
  const RustTarget._(this.code, this.triple);

  factory RustTarget.of(CodeConfig code) {
    final Architecture arch = code.targetArchitecture;
    final String? triple = switch (code.targetOS) {
      OS.android => switch (arch) {
        Architecture.arm64 => 'aarch64-linux-android',
        Architecture.arm => 'armv7-linux-androideabi',
        Architecture.x64 => 'x86_64-linux-android',
        _ => null,
      },
      OS.iOS => switch ((arch, code.iOS.targetSdk)) {
        (Architecture.arm64, IOSSdk.iPhoneOS) => 'aarch64-apple-ios',
        (Architecture.arm64, _) => 'aarch64-apple-ios-sim',
        (Architecture.x64, _) => 'x86_64-apple-ios',
        _ => null,
      },
      OS.macOS => switch (arch) {
        Architecture.arm64 => 'aarch64-apple-darwin',
        Architecture.x64 => 'x86_64-apple-darwin',
        _ => null,
      },
      OS.linux => switch (arch) {
        Architecture.arm64 => 'aarch64-unknown-linux-gnu',
        Architecture.x64 => 'x86_64-unknown-linux-gnu',
        _ => null,
      },
      OS.windows => switch (arch) {
        Architecture.arm64 => 'aarch64-pc-windows-msvc',
        Architecture.x64 => 'x86_64-pc-windows-msvc',
        _ => null,
      },
      _ => null,
    };
    if (triple == null) {
      throw UnsupportedError('No Rust triple for ${code.targetOS}/$arch');
    }
    return RustTarget._(code, triple);
  }

  final CodeConfig code;
  final String triple;

  bool get isAndroid => code.targetOS == OS.android;

  bool get isIOS => code.targetOS == OS.iOS;

  bool get isIOSSimulator =>
      isIOS && code.iOS.targetSdk == IOSSdk.iPhoneSimulator;

  bool get isMacOS => code.targetOS == OS.macOS;

  bool get isWindows => code.targetOS == OS.windows;

  bool get isLinux => code.targetOS == OS.linux;

  String? get features {
    if (isAndroid) {
      return null;
    }
    if (isIOS) {
      return 'vpx';
    }
    if (isMacOS) {
      return 'dav1d,vpx';
    }
    return isLinux ? 'ffmpeg' : 'desktop-video';
  }

  Uri cargoTarget(Uri shared) => isWindows
      ? Directory.systemTemp.uri.resolve('fluxer_voice/')
      : shared.resolve('cargo-target/');

  int get androidApi => code.android.targetNdkApi;

  String get macosVersion =>
      '${max(_macosVersion, code.macOS.deploymentVersion.major)}.0';

  String get iosVersion => '${code.iOS.deploymentVersion.major}.0';

  Directory get ndkToolchain {
    final Uri? compiler = code.cCompiler?.compiler;
    if (compiler == null) {
      throw StateError('The Android build gave no NDK compiler');
    }
    return File.fromUri(compiler).parent;
  }

  Directory get ndkRoot => ndkToolchain.parent.parent.parent.parent.parent;

  String get _clangTriple => code.targetArchitecture == Architecture.arm
      ? 'armv7a-linux-androideabi'
      : triple;

  String ndkClang({bool cpp = false}) {
    final String extension = Platform.isWindows ? '.cmd' : '';
    return '${ndkToolchain.path}/$_clangTriple$androidApi-'
        'clang${cpp ? '++' : ''}$extension';
  }

  Map<String, String> environment(Uri shared) {
    final String name = triple.replaceAll('-', '_');
    final String upper = name.toUpperCase();
    if (isMacOS) {
      return <String, String>{
        'MACOSX_DEPLOYMENT_TARGET': macosVersion,
        ..._appleCompilers(name),
      };
    }
    if (isIOS) {
      return <String, String>{
        'IPHONEOS_DEPLOYMENT_TARGET': iosVersion,
        ..._appleCompilers(name),
        'CMAKE_TOOLCHAIN_FILE_$name': _writeIOSToolchain(shared),
      };
    }
    if (isAndroid) {
      final String bin = ndkToolchain.path;
      final String ndk = ndkRoot.path;
      return <String, String>{
        'ANDROID_NDK_ROOT': ndk,
        'ANDROID_NDK_HOME': ndk,
        'ANDROID_NDK': ndk,
        'ANDROID_PLATFORM': 'android-$androidApi',
        'CC_$name': ndkClang(),
        'CXX_$name': ndkClang(cpp: true),
        'AR_$name': '$bin/llvm-ar',
        'BINDGEN_EXTRA_CLANG_ARGS_$name':
            '--sysroot=${ndkToolchain.parent.path}/sysroot',
        'CARGO_TARGET_${upper}_LINKER': ndkClang(),
        'CARGO_TARGET_${upper}_RUSTFLAGS':
            '-C link-arg=-Wl,-z,max-page-size=16384',
      };
    }
    return const <String, String>{};
  }

  Map<String, String> _appleCompilers(String name) => <String, String>{
    'CC_$name': '/usr/bin/clang',
    'CXX_$name': '/usr/bin/clang++',
  };

  String _writeIOSToolchain(Uri shared) {
    final String arch = code.targetArchitecture == Architecture.arm64
        ? 'arm64'
        : 'x86_64';
    final String sysroot = isIOSSimulator ? 'iphonesimulator' : 'iphoneos';
    final File file = File.fromUri(shared.resolve('$triple.cmake'));
    final String content =
        '''
set(CMAKE_SYSTEM_NAME iOS)
set(CMAKE_OSX_SYSROOT $sysroot)
set(CMAKE_OSX_ARCHITECTURES $arch)
set(CMAKE_OSX_DEPLOYMENT_TARGET $iosVersion)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE BOTH)
''';
    if (!file.existsSync() || file.readAsStringSync() != content) {
      file.writeAsStringSync(content);
    }
    return file.path;
  }
}

Future<void> runTool(
  String executable,
  List<String> arguments, {
  required Uri workingDirectory,
  Map<String, String> environment = const <String, String>{},
}) async {
  final ProcessResult result;
  try {
    result = await Process.run(
      executable,
      arguments,
      workingDirectory: workingDirectory.toFilePath(),
      environment: environment,
    );
  } on ProcessException catch (error) {
    throw ProcessException(
      executable,
      arguments,
      'Could not start $executable, which the voice engine build needs. '
      'Run tool/setup_native_builds.sh. (${error.message})',
      error.errorCode,
    );
  }
  if (result.exitCode != 0) {
    throw ProcessException(
      executable,
      arguments,
      '$executable failed:\n${result.stderr}\n${result.stdout}',
      result.exitCode,
    );
  }
}
