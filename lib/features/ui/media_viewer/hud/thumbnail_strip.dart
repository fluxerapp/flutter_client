import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/hidden_items.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/thumbnail_image.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerThumbnailStrip extends ConsumerWidget {
  const MediaViewerThumbnailStrip({
    required this.items,
    required this.currentIndex,
    required this.onSelectIndex,
    this.channelId,
    super.key,
  });

  static const double kHeight = 70;
  static const double _kThumbnailSide = 56;

  final List<AttachmentMediaViewerItem> items;
  final int currentIndex;
  final String? channelId;
  final ValueChanged<int> onSelectIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Set<int> hiddenIndexes = watchHiddenMediaViewerItems(
      ref,
      items: items,
      channelId: channelId,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return SizedBox(
      height: kHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemBuilder: (BuildContext context, int index) {
          final bool isSelected = index == currentIndex;
          final AttachmentMediaViewerItem item = items[index];
          final bool hideMatureThumbnail = hiddenIndexes.contains(index);
          return Semantics(
            button: true,
            selected: isSelected,
            label: l10n.mediaViewerAttachmentThumbnail(index + 1),
            onTap: () => onSelectIndex(index),
            child: ExcludeSemantics(
              child: FluxerGestureDetector(
                onTap: () => onSelectIndex(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: _kThumbnailSide,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? context.colors.brandPrimary
                          : context.colors.backgroundModifierAccent,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: hideMatureThumbnail
                        ? ColoredBox(
                            color: context.colors.spoilerBackground,
                            child: const SizedBox.expand(),
                          )
                        : MediaViewerThumbnailImage(
                            item: item,
                            side: _kThumbnailSide,
                          ),
                  ),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: items.length,
      ),
    );
  }
}
