import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/chat_network_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/media_load_error_placeholder.dart';
import 'package:fluxer_app/features/chat/utils/media/hdr_aware_image_url.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerThumbnailImage extends ConsumerWidget {
  const MediaViewerThumbnailImage({
    required this.item,
    required this.side,
    super.key,
  });

  final AttachmentMediaViewerItem item;
  final double side;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final HdrDisplayMode hdrDisplayMode = ref.watch(
      appearancePreferencesProvider.select(
        (AppearancePreferencesState state) => state.hdrDisplayMode,
      ),
    );
    final String imageUrl = buildHdrAwareDisplayImageUrl(
      url: item.url,
      proxyUrl: item.proxyUrl,
      mode: hdrDisplayMode,
      contentType: item.contentType,
    );
    const Widget errorPlaceholder = MediaLoadErrorPlaceholder(showLabel: false);
    final String? localPath = item.localPath;
    if (localPath != null) {
      return Image.file(
        File(localPath),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, _, _) => errorPlaceholder,
      );
    }
    if (imageUrl.isEmpty) {
      return errorPlaceholder;
    }
    final int? decodeCap = item.mayBeAnimated
        ? null
        : (side * MediaQuery.devicePixelRatioOf(context)).ceil();
    final bool isLandscape = (item.width ?? 0) > (item.height ?? 0);
    return ChatNetworkImage(
      imageUrl: imageUrl,
      filename: item.filename,
      contentType: item.contentType,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      memCacheWidth: isLandscape ? null : decodeCap,
      memCacheHeight: isLandscape ? decodeCap : null,
      errorPlaceholder: errorPlaceholder,
    );
  }
}
