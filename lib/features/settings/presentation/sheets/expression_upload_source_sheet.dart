import 'package:fluxer_app/features/settings/utils/expressions/file_picker.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_upload_source_sheet.dart';
import 'package:fluxer_app/material_ui.dart';

Future<List<ExpressionPickResult>> pickGuildExpressionEmojis(
  BuildContext context,
) async {
  if (!isMobileLayout(context)) {
    return await ExpressionFilePicker.pickEmojis();
  }
  final FluxerUploadSource? source = await showFluxerUploadSourceSheet(context);
  if (source == null) {
    return const <ExpressionPickResult>[];
  }
  return await switch (source) {
    FluxerUploadSource.gallery => ExpressionFilePicker.pickEmojisFromGallery(),
    FluxerUploadSource.files => ExpressionFilePicker.pickEmojisFromFiles(),
  };
}

Future<List<ExpressionPickResult>> pickGuildExpressionSticker(
  BuildContext context,
) async {
  if (!isMobileLayout(context)) {
    return await ExpressionFilePicker.pickSticker();
  }
  final FluxerUploadSource? source = await showFluxerUploadSourceSheet(context);
  if (source == null) {
    return const <ExpressionPickResult>[];
  }
  return await switch (source) {
    FluxerUploadSource.gallery => ExpressionFilePicker.pickStickerFromGallery(),
    FluxerUploadSource.files => ExpressionFilePicker.pickStickerFromFiles(),
  };
}
