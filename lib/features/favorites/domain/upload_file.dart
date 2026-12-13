import 'package:cross_file/cross_file.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';

final RegExp _kMediaType = RegExp('^(image|video|audio)/');

class FavoriteUploadFile {
  const FavoriteUploadFile({
    required this.name,
    required this.length,
    required this.contentType,
    required this.open,
  });

  final String name;
  final int length;
  final String contentType;
  final Stream<List<int>> Function() open;

  bool get isCandidate =>
      contentType.isEmpty || _kMediaType.hasMatch(contentType);

  static Future<FavoriteUploadFile> fromXFile(
    XFile file, {
    String? name,
  }) async {
    final String filename = name ?? file.name;
    final String? declared = file.mimeType?.split(';').first.trim();
    return FavoriteUploadFile(
      name: filename,
      length: await file.length(),
      contentType: declared != null && declared.isNotEmpty
          ? declared.toLowerCase()
          : favoriteUploadContentType(filename) ?? '',
      open: file.openRead,
    );
  }
}
