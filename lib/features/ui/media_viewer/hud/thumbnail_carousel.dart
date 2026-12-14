import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/hidden_items.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/thumbnail_image.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerThumbnailCarousel extends ConsumerWidget {
  const MediaViewerThumbnailCarousel({
    required this.items,
    required this.currentIndex,
    required this.onSelectIndex,
    required this.availableWidth,
    this.channelId,
    super.key,
  });

  static const double _kThumbnailSize = 44;
  static const double _kSpacing = 1;
  static const double _kInnerPadding = 2;
  static const double _kMaxWidth = 760;
  static const double _kVerticalPadding = 5.6;
  static const EdgeInsets _kPadding = EdgeInsets.symmetric(
    horizontal: 6.4,
    vertical: _kVerticalPadding,
  );
  static const double kExtent =
      _kThumbnailSize + _kInnerPadding * 2 + _kVerticalPadding * 2;

  final List<AttachmentMediaViewerItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelectIndex;
  final double availableWidth;
  final String? channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Set<int> hiddenIndexes = watchHiddenMediaViewerItems(
      ref,
      items: items,
      channelId: channelId,
    );
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: math.max(0, math.min(_kMaxWidth, availableWidth)),
      ),
      child: Padding(
        padding: _kPadding,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.all(_kInnerPadding),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: _kSpacing,
              children: <Widget>[
                for (int index = 0; index < items.length; index++)
                  _CarouselThumbnail(
                    item: items[index],
                    index: index,
                    selected: index == currentIndex,
                    isFirst: index == 0,
                    isLast: index == items.length - 1,
                    hideMature: hiddenIndexes.contains(index),
                    onSelect: () => onSelectIndex(index),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarouselThumbnail extends StatefulWidget {
  const _CarouselThumbnail({
    required this.item,
    required this.index,
    required this.selected,
    required this.isFirst,
    required this.isLast,
    required this.hideMature,
    required this.onSelect,
  });

  final AttachmentMediaViewerItem item;
  final int index;
  final bool selected;
  final bool isFirst;
  final bool isLast;
  final bool hideMature;
  final VoidCallback onSelect;

  @override
  State<_CarouselThumbnail> createState() => _CarouselThumbnailState();
}

class _CarouselThumbnailState extends State<_CarouselThumbnail> {
  static const double _kRadius = 6;
  static const double _kFocusRingOutset = 2;
  static const double _kIdleOpacity = 0.55;
  static const double _kIdleGrayscale = 0.25;
  static const double _kIdleBrightness = 0.7;

  bool _focused = false;

  static List<double> _idleFilter(double amount) {
    final double s = 1 - _kIdleGrayscale * amount;
    final double b = 1 - (1 - _kIdleBrightness) * amount;
    return <double>[
      (0.2126 + 0.7874 * s) * b,
      (0.7152 - 0.7152 * s) * b,
      (0.0722 - 0.0722 * s) * b,
      0,
      0,
      (0.2126 - 0.2126 * s) * b,
      (0.7152 + 0.2848 * s) * b,
      (0.0722 - 0.0722 * s) * b,
      0,
      0,
      (0.2126 - 0.2126 * s) * b,
      (0.7152 - 0.7152 * s) * b,
      (0.0722 + 0.9278 * s) * b,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    const Radius corner = Radius.circular(_kRadius);
    final BorderRadius radius = BorderRadius.only(
      topLeft: widget.isFirst ? corner : Radius.zero,
      bottomLeft: widget.isFirst ? corner : Radius.zero,
      topRight: widget.isLast ? corner : Radius.zero,
      bottomRight: widget.isLast ? corner : Radius.zero,
    );
    return Semantics(
      button: true,
      selected: widget.selected,
      label: l10n.mediaViewerAttachmentThumbnail(widget.index + 1),
      onTap: widget.onSelect,
      child: ExcludeSemantics(
        child: FocusableActionDetector(
          mouseCursor: SystemMouseCursors.click,
          onShowFocusHighlight: (bool value) {
            if (_focused != value) {
              setState(() => _focused = value);
            }
          },
          actions: <Type, Action<Intent>>{
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (ActivateIntent intent) {
                widget.onSelect();
                return null;
              },
            ),
          },
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onSelect,
            child: FluxerFocusRing(
              focused: _focused,
              borderRadius: radius,
              outset: _kFocusRingOutset,
              child: TweenAnimationBuilder<double>(
                duration: context.motion.normal,
                curve: Curves.ease,
                tween: Tween<double>(end: widget.selected ? 0 : 1),
                child: widget.hideMature
                    ? ColoredBox(
                        color: context.colors.spoilerBackground,
                        child: const SizedBox.expand(),
                      )
                    : MediaViewerThumbnailImage(
                        item: widget.item,
                        side: MediaViewerThumbnailCarousel._kThumbnailSize,
                      ),
                builder: (BuildContext context, double idle, Widget? child) {
                  return Opacity(
                    opacity: 1 - (1 - _kIdleOpacity) * idle,
                    child: ClipRRect(
                      borderRadius: radius,
                      child: ColorFiltered(
                        colorFilter: ColorFilter.matrix(_idleFilter(idle)),
                        child: ColoredBox(
                          color: context.colors.backgroundSecondary,
                          child: SizedBox.square(
                            dimension:
                                MediaViewerThumbnailCarousel._kThumbnailSize,
                            child: child,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
