import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';

Set<int> watchHiddenMediaViewerItems(
  WidgetRef ref, {
  required List<AttachmentMediaViewerItem> items,
  required String? channelId,
}) {
  if (channelId == null) {
    return const <int>{};
  }
  return <int>{
    for (final (int index, AttachmentMediaViewerItem item) in items.indexed)
      if (item.isMatureMedia ||
          watchMatureMediaConcealed(
            ref,
            channelId: channelId,
            isMatureMedia: false,
            mediaUrl: item.effectiveUrl,
          ))
        index,
  };
}
