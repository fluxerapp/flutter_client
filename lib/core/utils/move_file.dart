import 'dart:io';

Future<File> moveFile(File source, String destinationPath) async {
  try {
    return await source.rename(destinationPath);
  } on FileSystemException {
    final File staged = File('$destinationPath.partial');
    try {
      await source.copy(staged.path);
      final File moved = await staged.rename(destinationPath);
      await source.delete();
      return moved;
    } on Object {
      if (staged.existsSync()) {
        await staged.delete();
      }
      rethrow;
    }
  }
}

Future<void> deleteDirectoryIfEmpty(Directory directory) async {
  try {
    if (directory.existsSync() && directory.listSync().isEmpty) {
      await directory.delete();
    }
  } on FileSystemException {
    return;
  }
}
