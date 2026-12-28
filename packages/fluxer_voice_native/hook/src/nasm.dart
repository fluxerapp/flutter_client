import 'dart:io';

import 'package:code_assets/code_assets.dart';

import 'target.dart';

const String _windowsNasm = r'C:\Program Files\NASM\nasm.exe';

Future<String?> nasmFor(
  RustTarget target, {
  required Uri workingDirectory,
}) async {
  if (target.code.targetArchitecture != Architecture.x64 ||
      !target.isWindows && !target.isLinux) {
    return null;
  }
  final String nasm = File(_windowsNasm).existsSync() ? _windowsNasm : 'nasm';
  await runTool(nasm, <String>['-v'], workingDirectory: workingDirectory);
  return nasm;
}
