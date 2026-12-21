import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/presentation/allow_image_frame_animation.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/media_options_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/mobile_media_options_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/load_error_placeholder.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/network_image.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/download_service.dart';
import 'package:fluxer_app/features/chat/utils/media/favorite_media_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/hdr_aware_image_url.dart';
import 'package:fluxer_app/features/chat/utils/media/save_message_media_favorite.dart';
import 'package:fluxer_app/features/forum/providers/media_download_policy_provider.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/mature_media_overlay.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/shell/foldable/tabletop_hinge_column.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';
import 'package:fluxer_app/features/ui/media_viewer/drag_recognizers.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/action_bar.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/control_button.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/info_bar.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/layout.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/nav_button.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/region.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/thumbnail_carousel.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/thumbnail_strip.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/touch_top_bar.dart';
import 'package:fluxer_app/features/ui/media_viewer/media_viewer_dismiss.dart';
import 'package:fluxer_app/features/ui/media_viewer/touch_media_viewer_page.dart';
import 'package:fluxer_app/features/ui/overlay/opener_scope.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:intl/intl.dart' show NumberFormat;

export 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';

const double _kDesktopMinZoom = 1;
const double _kDesktopMaxZoom = 5;
const double _kDesktopZoomStep = 1.25;
const double _kDesktopZoomEpsilon = 0.015;

Future<void> showAttachmentMediaViewer(
  BuildContext context, {
  required List<AttachmentMediaViewerItem> items,
  int initialIndex = 0,
  String? channelId,
  void Function(int index)? onForward,
  MessageMediaActionScope? actionScope,
  bool downloadsHidden = false,
  VoidCallback? onViewPost,
}) async {
  if (items.isEmpty) {
    return;
  }
  final int clampedInitialIndex = initialIndex.clamp(0, items.length - 1);
  final ProviderContainer? opener = openerContainer(context);
  await showGeneralDialog<void>(
    context: context,
    barrierLabel: FluxerLocalizations.of(context).mediaViewerImagePreview,
    barrierColor: Colors.transparent,
    pageBuilder: (BuildContext dialogContext, _, _) => inOpenerScope(
      opener,
      dialogContext,
      (_) => AttachmentMediaViewerShell(
        items: items,
        initialIndex: clampedInitialIndex,
        channelId: channelId,
        onForward: onForward,
        actionScope: actionScope,
        downloadsHidden: downloadsHidden,
        onViewPost: onViewPost,
      ),
    ),
    transitionBuilder: (_, animation, _, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

class AttachmentMediaViewerShell extends ConsumerStatefulWidget {
  const AttachmentMediaViewerShell({
    required this.items,
    required this.initialIndex,
    this.channelId,
    this.onForward,
    this.actionScope,
    this.downloadsHidden = false,
    this.onViewPost,
    super.key,
  });

  final List<AttachmentMediaViewerItem> items;
  final int initialIndex;
  final String? channelId;

  final void Function(int index)? onForward;

  final MessageMediaActionScope? actionScope;

  final bool downloadsHidden;

  final VoidCallback? onViewPost;

  @override
  ConsumerState<AttachmentMediaViewerShell> createState() =>
      _AttachmentMediaViewerShellState();
}

class _AttachmentMediaViewerShellState
    extends ConsumerState<AttachmentMediaViewerShell> {
  static const double _desktopZoomScale = 2.5;
  static const double _pageDecodeScreenFactor = 2;
  static const double _kCompactNavHeight = 48;
  static const double _kCompactNavBottomPadding = 8;
  static const double _kNavButtonInset = 6;
  static const double _kDesktopBackdropOpacity = 0.78;
  static const double _kDesktopBackdropBlur = 5;
  static const double _kCompactBackdropOpacity = 0.9;
  static const double _kCompactBackdropBlur = 8;
  static const Duration _kZoomDuration = Duration(milliseconds: 220);
  static const Duration _kRotationDuration = Duration(milliseconds: 250);
  static const Curve _kRotationCurve = Cubic(0.22, 1, 0.36, 1);
  late final PageController _pageController;
  late final List<TransformationController> _touchControllers;
  final GlobalKey _desktopContentKey = GlobalKey();
  late int _currentIndex;
  double _desktopScale = _kDesktopMinZoom;
  int _rotationDegrees = 0;
  Offset _desktopPanOffset = Offset.zero;
  Offset? _desktopDragOrigin;
  bool _animateDesktopTransform = false;
  double _panZoomScale = 1;
  bool _isPointerDownInsideContent = false;
  bool _hudHovered = false;
  double _touchDismissProgress = 0;
  bool _isTouchZoomed = false;
  ScrollHoldController? _touchPageHold;
  Drag? _touchPageDrag;

  int? _pageDecodeCap;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    _touchControllers = widget.items
        .map((AttachmentMediaViewerItem _) => TransformationController())
        .toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (final TransformationController controller in _touchControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _executeClose() {
    Navigator.of(context).pop();
  }

  void _executeOpenInBrowser() {
    final AttachmentMediaViewerItem item = widget.items[_currentIndex];
    if (item.url.isEmpty) {
      return;
    }
    unawaited(openAttachmentInBrowser(context, item.url));
  }

  void _executeForward() {
    final void Function(int index)? onForward = widget.onForward;
    if (onForward == null) {
      return;
    }
    final int index = _currentIndex;
    Navigator.of(context).pop();
    onForward(index);
  }

  void _executeViewPost() {
    final VoidCallback? onViewPost = widget.onViewPost;
    if (onViewPost == null) {
      return;
    }
    Navigator.of(context).pop();
    onViewPost();
  }

  void _executeSelectIndex(int index, {bool animate = true}) {
    if (index == _currentIndex) {
      return;
    }
    _resetZoomState();
    if (!animate) {
      _pageController.jumpToPage(index);
      return;
    }
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
    );
  }

  void _executeNext() {
    if (_currentIndex >= widget.items.length - 1) {
      return;
    }
    _executeSelectIndex(_currentIndex + 1);
  }

  void _executePrevious() {
    if (_currentIndex <= 0) {
      return;
    }
    _executeSelectIndex(_currentIndex - 1);
  }

  void _executeStepWrapping(int delta) {
    final int count = widget.items.length;
    if (count < 2) {
      return;
    }
    _executeSelectIndex(
      (_currentIndex + delta + count) % count,
      animate: false,
    );
  }

  bool get _isDesktopZoomed =>
      _desktopScale > _kDesktopMinZoom + _kDesktopZoomEpsilon;

  bool get _isDesktopTransformDefault =>
      !_isDesktopZoomed &&
      _desktopPanOffset.dx.abs() <= _kDesktopZoomEpsilon &&
      _desktopPanOffset.dy.abs() <= _kDesktopZoomEpsilon;

  bool get _canDesktopZoomIn =>
      _desktopScale < _kDesktopMaxZoom - _kDesktopZoomEpsilon;

  bool get _canDesktopZoomOut =>
      _desktopScale > _kDesktopMinZoom + _kDesktopZoomEpsilon;

  bool get _hasCustomRotation => _rotationDegrees % 360 != 0;

  bool get _isRotationSideways => _rotationDegrees % 180 != 0;

  bool get _canDesktopReset =>
      !_isDesktopTransformDefault || _hasCustomRotation;

  Offset _clampDesktopPan(Offset offset, double scale) {
    final Size viewportSize = MediaQuery.sizeOf(context);
    final double maxPanX = math.max(
      0,
      viewportSize.width * (scale - _kDesktopMinZoom) / 2,
    );
    final double maxPanY = math.max(
      0,
      viewportSize.height * (scale - _kDesktopMinZoom) / 2,
    );
    return Offset(
      offset.dx.clamp(-maxPanX, maxPanX),
      offset.dy.clamp(-maxPanY, maxPanY),
    );
  }

  void _desktopZoomTo(double target, {Offset? focal, bool animate = true}) {
    final double next = target.clamp(_kDesktopMinZoom, _kDesktopMaxZoom);
    if ((next - _desktopScale).abs() < 0.0001) {
      return;
    }
    setState(() {
      _animateDesktopTransform = animate;
      if (next <= _kDesktopMinZoom + _kDesktopZoomEpsilon) {
        _desktopScale = _kDesktopMinZoom;
        _desktopPanOffset = Offset.zero;
        return;
      }
      final Offset anchor = focal ?? Offset.zero;
      final Offset pan =
          anchor -
          (anchor - _desktopPanOffset) *
              (next / math.max(_desktopScale, _kDesktopMinZoom));
      _desktopScale = next;
      _desktopPanOffset = _clampDesktopPan(pan, next);
    });
  }

  void _panDesktopBy(Offset delta) {
    if (!_isDesktopZoomed) {
      return;
    }
    setState(() {
      _animateDesktopTransform = false;
      _desktopPanOffset = _clampDesktopPan(
        _desktopPanOffset + delta,
        _desktopScale,
      );
    });
  }

  void _executeDesktopZoomIn() =>
      _desktopZoomTo(_desktopScale * _kDesktopZoomStep);

  void _executeDesktopZoomOut() =>
      _desktopZoomTo(_desktopScale / _kDesktopZoomStep);

  void _executeDesktopResetPosition() {
    setState(() {
      _animateDesktopTransform = true;
      _desktopScale = _kDesktopMinZoom;
      _desktopPanOffset = Offset.zero;
      final int normalized = _rotationDegrees % 360;
      if (normalized != 0) {
        _rotationDegrees += normalized <= 180 ? -normalized : 360 - normalized;
      }
    });
  }

  void _executeRotate(int delta) {
    setState(() {
      _rotationDegrees += delta * 90;
    });
  }

  void _setHudHovered(bool hovered) {
    if (_hudHovered == hovered) {
      return;
    }
    setState(() {
      _hudHovered = hovered;
    });
  }

  void _handleDesktopPointerSignal(PointerSignalEvent event, Size pageSize) {
    final Offset focal = event.localPosition - pageSize.center(Offset.zero);
    if (event is PointerScaleEvent) {
      GestureBinding.instance.pointerSignalResolver.register(
        event,
        (_) => _desktopZoomTo(
          _desktopScale * event.scale,
          focal: focal,
          animate: false,
        ),
      );
      return;
    }
    if (event is! PointerScrollEvent) {
      return;
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed || keyboard.isMetaPressed) {
      if (event.scrollDelta.dy == 0) {
        return;
      }
      GestureBinding.instance.pointerSignalResolver.register(
        event,
        (_) => _desktopZoomTo(
          event.scrollDelta.dy < 0
              ? _desktopScale * _kDesktopZoomStep
              : _desktopScale / _kDesktopZoomStep,
          focal: focal,
        ),
      );
      return;
    }
    if (!_isDesktopZoomed) {
      return;
    }
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (_) => _panDesktopBy(-event.scrollDelta),
    );
  }

  void _handleDesktopPanZoomUpdate(
    PointerPanZoomUpdateEvent event,
    Size pageSize,
  ) {
    final double ratio = event.scale / _panZoomScale;
    _panZoomScale = event.scale;
    if ((ratio - 1).abs() > 0.0001) {
      _desktopZoomTo(
        _desktopScale * ratio,
        focal: event.localPosition - pageSize.center(Offset.zero),
        animate: false,
      );
      return;
    }
    _panDesktopBy(event.panDelta);
  }

  bool _isOnDesktopContent(Offset globalPosition) {
    final RenderObject? renderObject = _desktopContentKey.currentContext
        ?.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return false;
    }
    final Offset local = renderObject.globalToLocal(globalPosition);
    return (Offset.zero & renderObject.size).contains(local);
  }

  void _handleDesktopTap(TapUpDetails details, Size pageSize) {
    if (!_isOnDesktopContent(details.globalPosition)) {
      _executeClose();
      return;
    }
    if (_isDesktopZoomed) {
      setState(() {
        _animateDesktopTransform = true;
        _desktopScale = _kDesktopMinZoom;
        _desktopPanOffset = Offset.zero;
      });
      return;
    }
    _desktopZoomTo(
      _desktopZoomScale,
      focal: details.localPosition - pageSize.center(Offset.zero),
    );
  }

  void _executeCopyLink() {
    final AttachmentMediaViewerItem item = widget.items[_currentIndex];
    final String link = item.shareableUrl.trim();
    if (link.isEmpty) {
      return;
    }
    unawaited(copyToClipboard(context: context, value: link));
  }

  void _executeDownload() {
    final AttachmentMediaViewerItem item = widget.items[_currentIndex];
    final String url = (item.downloadUrl ?? item.url).trim();
    if (url.isEmpty) {
      return;
    }
    unawaited(
      downloadChatAttachmentMedia(
        context: context,
        ref: ref,
        url: url,
        filename: item.filename,
      ),
    );
  }

  void _executeDeleteAttachment(Attachment attachment) {
    final ValueChanged<Attachment>? onDelete =
        widget.actionScope?.callbacks.onDeleteAttachment;
    if (onDelete == null) {
      return;
    }
    Navigator.of(context).pop();
    onDelete(attachment);
  }

  void _resetZoomState() {
    final bool hasTouchZoom = _touchControllers.any(
      (TransformationController controller) =>
          (controller.value.getMaxScaleOnAxis() - 1).abs() >= 0.01,
    );
    if (_isDesktopTransformDefault &&
        _rotationDegrees == 0 &&
        !hasTouchZoom &&
        !_isTouchZoomed) {
      return;
    }
    setState(() {
      _animateDesktopTransform = false;
      _desktopScale = _kDesktopMinZoom;
      _rotationDegrees = 0;
      _desktopPanOffset = Offset.zero;
      _desktopDragOrigin = null;
      _isTouchZoomed = false;
      _touchDismissProgress = 0;
      for (final TransformationController controller in _touchControllers) {
        controller.value = Matrix4.identity();
      }
    });
  }

  void _handleTouchDismissProgress(double progress) {
    if (_touchDismissProgress == progress) {
      return;
    }
    setState(() {
      _touchDismissProgress = progress;
    });
  }

  void _handleTouchPageDragDown(DragDownDetails details) {
    _touchPageHold = _pageController.position.hold(() {
      _touchPageHold = null;
    });
  }

  void _handleTouchPageDragStart(DragStartDetails details) {
    _touchPageDrag = _pageController.position.drag(details, () {
      _touchPageDrag = null;
    });
  }

  void _handleTouchPageDragUpdate(DragUpdateDetails details) {
    _touchPageDrag?.update(details);
  }

  void _handleTouchPageDragEnd(DragEndDetails details) {
    _touchPageDrag?.end(details);
  }

  void _handleTouchPageDragCancel() {
    _touchPageHold?.cancel();
    _touchPageDrag?.cancel();
  }

  void _handleTouchZoomChanged(bool isZoomed) {
    if (_isTouchZoomed == isZoomed) {
      return;
    }
    setState(() {
      _isTouchZoomed = isZoomed;
    });
  }

  double _readCurrentTouchScale() {
    final Matrix4 matrix = _touchControllers[_currentIndex].value;
    return matrix.getMaxScaleOnAxis();
  }

  bool _canDismissBackdrop({required bool useTouchGestures}) {
    if (useTouchGestures) {
      return (_readCurrentTouchScale() - 1).abs() < 0.01 &&
          _touchDismissProgress < 0.01 &&
          !_isTouchZoomed;
    }
    return true;
  }

  bool _hasOptionsMenu(AttachmentMediaViewerItem item) =>
      MediaOptionsLaunchContext.fromImageViewerItem(
        item,
        actionScope: widget.actionScope,
      ).hasOptionsMenu;

  Future<void> _openOptions() async {
    final AttachmentMediaViewerItem currentItem = widget.items[_currentIndex];
    await showMobileMediaOptionsSheet(
      context: context,
      ref: ref,
      launchContext: MediaOptionsLaunchContext.fromImageViewerItem(
        currentItem,
        actionScope: widget.actionScope,
        downloadsHidden: widget.downloadsHidden,
        onViewPost: widget.onViewPost,
      ),
      onCloseViewer: _executeClose,
    );
  }

  Widget _buildMediaPageView({
    required bool useTouchGestures,
    required Size fitSize,
  }) {
    final ScrollBehavior scrollBehavior = ScrollConfiguration.of(context);
    final DeviceGestureSettings? gestureSettings =
        MediaQuery.maybeGestureSettingsOf(context);
    return Listener(
      onPointerDown: (_) => _isPointerDownInsideContent = true,
      onPointerUp: (_) => _isPointerDownInsideContent = false,
      onPointerCancel: (_) => _isPointerDownInsideContent = false,
      child: RawGestureDetector(
        gestures: <Type, GestureRecognizerFactory>{
          if (useTouchGestures && !_isTouchZoomed)
            MediaViewerHorizontalDragGestureRecognizer:
                GestureRecognizerFactoryWithHandlers<
                  MediaViewerHorizontalDragGestureRecognizer
                >(
                  () => MediaViewerHorizontalDragGestureRecognizer(
                    debugOwner: this,
                    supportedDevices: scrollBehavior.dragDevices,
                  ),
                  (MediaViewerHorizontalDragGestureRecognizer instance) {
                    instance
                      ..onDown = _handleTouchPageDragDown
                      ..onStart = _handleTouchPageDragStart
                      ..onUpdate = _handleTouchPageDragUpdate
                      ..onEnd = _handleTouchPageDragEnd
                      ..onCancel = _handleTouchPageDragCancel
                      ..velocityTrackerBuilder = scrollBehavior
                          .velocityTrackerBuilder(context)
                      ..multitouchDragStrategy = scrollBehavior
                          .getMultitouchDragStrategy(context)
                      ..gestureSettings = gestureSettings;
                  },
                ),
        },
        child: PageView.builder(
          clipBehavior: Clip.none,
          controller: _pageController,
          physics: useTouchGestures
              ? const _ExternallyDraggedPagePhysics()
              : (_isDesktopZoomed
                    ? const NeverScrollableScrollPhysics()
                    : const ClampingScrollPhysics()),
          onPageChanged: (int index) {
            setState(() {
              _currentIndex = index;
              _desktopDragOrigin = null;
            });
            _resetZoomState();
          },
          itemCount: widget.items.length,
          itemBuilder: (BuildContext context, int index) {
            return _buildMediaPage(
              context: context,
              item: widget.items[index],
              useTouchGestures: useTouchGestures,
              index: index,
              fitSize: fitSize,
            );
          },
        ),
      ),
    );
  }

  bool _resolveDownloadsHidden({required bool matureMediaHidden}) {
    final MessageMediaActionScope? actionScope = widget.actionScope;
    return widget.downloadsHidden ||
        matureMediaHidden ||
        (actionScope != null &&
            ref.watch(
              mediaDownloadHiddenProvider(actionScope.message.channelId),
            ));
  }

  bool _canDeleteAttachment(Attachment? attachment) =>
      attachment != null && (widget.actionScope?.canDeleteAttachments ?? false);

  List<Widget> _buildDesktopHud({
    required FluxerLocalizations l10n,
    required MediaViewerHudLayout layout,
    required Size viewportSize,
    required AttachmentMediaViewerItem currentItem,
    required bool matureMediaHidden,
    MessageMediaFavoriteTarget? favoriteTarget,
    Attachment? attachment,
  }) {
    final bool hidden = !_isDesktopTransformDefault && !_hudHovered;
    final bool hasMultiple = widget.items.length > 1;
    final bool downloadsHidden = _resolveDownloadsHidden(
      matureMediaHidden: matureMediaHidden,
    );
    final bool hasDownloadUrl = (currentItem.downloadUrl ?? currentItem.url)
        .trim()
        .isNotEmpty;
    final MessageMediaActionScope? actionScope = widget.actionScope;
    final EdgeInsets safeArea = layout.safeArea;
    final String? sizeLabel = formatAttachmentByteSize(currentItem.size);
    final String? dimensions = _buildDimensionsLabel(currentItem);
    return <Widget>[
      if (hasMultiple) ...[
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(
                left: math.max(_kNavButtonInset, safeArea.left),
              ),
              child: MediaViewerHudRegion(
                hidden: hidden,
                onHoverChanged: _setHudHovered,
                child: MediaViewerNavButton(
                  icon: PhosphorIconsBold.caretLeft,
                  tooltip: l10n.mediaViewerPreviousAttachment,
                  tooltipPosition: FluxerTooltipPosition.right,
                  onPressed: () => _executeStepWrapping(-1),
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(
                right: math.max(_kNavButtonInset, safeArea.right),
              ),
              child: MediaViewerHudRegion(
                hidden: hidden,
                onHoverChanged: _setHudHovered,
                child: MediaViewerNavButton(
                  icon: PhosphorIconsBold.caretRight,
                  tooltip: l10n.mediaViewerNextAttachment,
                  tooltipPosition: FluxerTooltipPosition.left,
                  onPressed: () => _executeStepWrapping(1),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: layout.safeTop,
          left: 0,
          right: 0,
          child: Center(
            child: MediaViewerHudRegion(
              hidden: hidden,
              onHoverChanged: _setHudHovered,
              child: MediaViewerThumbnailCarousel(
                items: widget.items,
                currentIndex: _currentIndex,
                channelId: widget.channelId,
                availableWidth:
                    viewportSize.width - layout.safeLeft - layout.safeRight,
                onSelectIndex: (int index) =>
                    _executeSelectIndex(index, animate: false),
              ),
            ),
          ),
        ),
      ],
      Positioned(
        right: layout.safeRight,
        bottom: layout.safeBottom,
        child: MediaViewerHudRegion(
          hidden: hidden,
          child: MediaViewerInfoBar(
            viewportWidth: viewportSize.width,
            parts: <String>[
              currentItem.filename,
              ?dimensions,
              ?sizeLabel,
              NumberFormat.percentPattern(
                l10n.localeName,
              ).format((_desktopScale * 100).round() / 100),
            ],
          ),
        ),
      ),
      Positioned(
        left: layout.safeLeft,
        bottom: layout.safeBottom,
        child: MediaViewerHudRegion(
          hidden: hidden,
          onHoverChanged: _setHudHovered,
          child: MediaViewerActionBar(
            onClose: _executeClose,
            onOpenInBrowser: downloadsHidden ? null : _executeOpenInBrowser,
            onCopyLink: downloadsHidden ? null : _executeCopyLink,
            favoriteMessage: actionScope?.message,
            favoriteTarget: favoriteTarget,
            onDownload: !downloadsHidden && hasDownloadUrl
                ? _executeDownload
                : null,
            onDeleteAttachment: _canDeleteAttachment(attachment)
                ? () => _executeDeleteAttachment(attachment!)
                : null,
            onRotateCounterclockwise: () => _executeRotate(-1),
            onRotateClockwise: () => _executeRotate(1),
            onReset: _canDesktopReset ? _executeDesktopResetPosition : null,
            onZoomIn: _canDesktopZoomIn ? _executeDesktopZoomIn : null,
            onZoomOut: _canDesktopZoomOut ? _executeDesktopZoomOut : null,
            onViewPost: widget.onViewPost == null ? null : _executeViewPost,
            onForward: widget.onForward == null ? null : _executeForward,
          ),
        ),
      ),
    ];
  }

  Widget _buildCompactHud({
    required FluxerLocalizations l10n,
    required MediaViewerHudLayout layout,
    required bool isMobile,
    required bool useTouchGestures,
    required AttachmentMediaViewerItem currentItem,
    required String indexLabel,
    required double dismissChromeOpacity,
    required bool showOptionsButton,
    MessageMediaFavoriteTarget? favoriteTarget,
    Attachment? attachment,
  }) {
    final MessageMediaActionScope? actionScope = widget.actionScope;
    final bool canDelete = !isMobile && _canDeleteAttachment(attachment);
    final Widget topBar = MediaViewerTouchTopBar(
      onClose: _executeClose,
      onOptions: showOptionsButton ? _openOptions : null,
      trailing: <Widget>[
        if (widget.onViewPost != null)
          MediaViewerTouchTopBar.item(
            MediaViewerControlButton(
              icon: PhosphorIconsBold.chatCircle,
              tooltip: l10n.forumOpenPost,
              onPressed: _executeViewPost,
              tooltipPosition: FluxerTooltipPosition.below,
              surface: true,
            ),
          ),
        if (!isMobile && widget.onForward != null)
          MediaViewerTouchTopBar.item(
            MediaViewerControlButton(
              icon: PhosphorIconsBold.arrowBendUpRight,
              tooltip: l10n.mediaViewerForward,
              onPressed: _executeForward,
              tooltipPosition: FluxerTooltipPosition.below,
              surface: true,
            ),
          ),
        if (canDelete)
          MediaViewerTouchTopBar.item(
            MediaViewerControlButton(
              icon: PhosphorIconsBold.trash,
              tooltip: l10n.chatMessageDeleteAttachment,
              onPressed: () => _executeDeleteAttachment(attachment!),
              tooltipPosition: FluxerTooltipPosition.below,
              surface: true,
            ),
          ),
        if (favoriteTarget != null && actionScope != null)
          SavedMediaFavoriteToolbarButton(
            message: actionScope.message,
            target: favoriteTarget,
            builder:
                (
                  BuildContext context, {
                  required IconData icon,
                  required String tooltip,
                  required bool favorited,
                  required VoidCallback onPressed,
                }) => MediaViewerTouchTopBar.item(
                  MediaViewerControlButton(
                    icon: icon,
                    tooltip: tooltip,
                    active: favorited,
                    onPressed: onPressed,
                    tooltipPosition: FluxerTooltipPosition.below,
                    surface: true,
                  ),
                ),
          ),
      ],
    );
    return Opacity(
      opacity: useTouchGestures ? dismissChromeOpacity : 1,
      child: SafeArea(
        child: TabletopHingeColumn(
          upper: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                layout.inlineOffset,
                layout.topOffset,
                layout.inlineOffset,
                0,
              ),
              child: topBar,
            ),
          ),
          lower: _buildCompactBottom(
            l10n: l10n,
            indexLabel: indexLabel,
            currentItem: currentItem,
          ),
        ),
      ),
    );
  }

  Widget _buildCompactBottom({
    required FluxerLocalizations l10n,
    required String indexLabel,
    required AttachmentMediaViewerItem currentItem,
  }) {
    final String? altText = currentItem.description?.trim();
    final bool hasMultiple = widget.items.length > 1;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (altText != null && altText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: IgnorePointer(
              child: Align(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.backgroundTextarea.withValues(
                        alpha: 0.92,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: Text(
                        altText,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: context.textStyles.smallText.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (hasMultiple) ...[
          MediaViewerThumbnailStrip(
            items: widget.items,
            currentIndex: _currentIndex,
            channelId: widget.channelId,
            onSelectIndex: _executeSelectIndex,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: _kCompactNavBottomPadding),
            child: SizedBox(
              height: _kCompactNavHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: _currentIndex > 0 ? _executePrevious : null,
                    tooltip: l10n.mediaViewerPreviousAttachment,
                    icon: const Icon(PhosphorIconsBold.caretLeft),
                  ),
                  Text(
                    indexLabel,
                    style: context.textStyles.smallText.copyWith(
                      color: context.colors.textPrimaryMuted,
                    ),
                  ),
                  IconButton(
                    onPressed: _currentIndex < widget.items.length - 1
                        ? _executeNext
                        : null,
                    tooltip: l10n.mediaViewerNextAttachment,
                    icon: const Icon(PhosphorIconsBold.caretRight),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  KeyEventResult _handleKeyEvent(KeyEvent event, {required bool desktopHud}) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _executeClose();
      return KeyEventResult.handled;
    }
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final bool left = event.logicalKey == LogicalKeyboardKey.arrowLeft;
    final bool right = event.logicalKey == LogicalKeyboardKey.arrowRight;
    if (!left && !right) {
      return KeyEventResult.ignored;
    }
    if (desktopHud) {
      _executeStepWrapping(left ? -1 : 1);
      return KeyEventResult.handled;
    }
    if (left != isRtl) {
      _executePrevious();
    } else {
      _executeNext();
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isMobile = isMobileLayout(context);
    final bool useTouchGestures = isTouchPrimaryInput(ref);
    final bool desktopHud = !useTouchGestures && !isMobile;
    final Size viewportSize = MediaQuery.sizeOf(context);
    final EdgeInsets safeArea = MediaQuery.paddingOf(context);
    final bool hasMultiple = widget.items.length > 1;
    final MediaViewerHudLayout hudLayout = desktopHud
        ? MediaViewerHudLayout.desktop(
            size: viewportSize,
            safeArea: safeArea,
            hasCarousel: hasMultiple,
            hasSideNav: hasMultiple,
          )
        : MediaViewerHudLayout.compact(
            size: viewportSize,
            safeArea: safeArea,
            bottomReserve: hasMultiple
                ? MediaViewerThumbnailStrip.kHeight +
                      _kCompactNavHeight +
                      _kCompactNavBottomPadding
                : 0,
          );
    final AttachmentMediaViewerItem currentItem = widget.items[_currentIndex];
    final String indexLabel = l10n.mediaViewerAttachmentIndex(
      _currentIndex + 1,
      widget.items.length,
    );
    final Attachment? resolvedAttachment = widget.actionScope == null
        ? null
        : resolveMessageAttachment(
            widget.actionScope!.message,
            currentItem.attachmentId,
          );
    final String? viewerChannelId =
        widget.channelId ?? widget.actionScope?.message.channelId;
    final bool matureMediaHidden =
        viewerChannelId != null &&
        watchMatureMediaHidden(
          ref,
          channelId: viewerChannelId,
          isMatureMedia: currentItem.isMatureMedia,
        );
    final MessageMediaFavoriteTarget? favoriteTarget = matureMediaHidden
        ? null
        : favoriteTargetForMessageMedia(
            actionScope: widget.actionScope,
            attachmentId: currentItem.attachmentId,
            embedIndex: currentItem.embedIndex,
            filename: currentItem.filename,
            fallbackContentHash: currentItem.contentHash,
            attachment: resolvedAttachment,
            forMediaViewerToolbar: true,
          );
    final double backdropBaseOpacity = isMobile
        ? _kCompactBackdropOpacity
        : _kDesktopBackdropOpacity;
    final double backdropBlur = isMobile
        ? _kCompactBackdropBlur
        : _kDesktopBackdropBlur;
    final double backdropOpacity = useTouchGestures
        ? mediaViewerDismissBackdropOpacity(
            baseOpacity: backdropBaseOpacity,
            dismissProgress: _touchDismissProgress,
          )
        : backdropBaseOpacity;
    final double dismissChromeOpacity = mediaViewerDismissChromeOpacity(
      dismissProgress: _touchDismissProgress,
    );
    return Focus(
      autofocus: true,
      onKeyEvent: (_, KeyEvent event) =>
          _handleKeyEvent(event, desktopHud: desktopHud),
      child: Material(
        color: Colors.transparent,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FluxerGestureDetector(
              onTap: () {
                if (_canDismissBackdrop(useTouchGestures: useTouchGestures) &&
                    !_isPointerDownInsideContent) {
                  _executeClose();
                }
              },
              child: Semantics(
                button: true,
                label: l10n.mediaViewerDismissBackdrop,
                child: ExcludeSemantics(
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: backdropOpacity),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: backdropBlur,
                        sigmaY: backdropBlur,
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: _buildMediaPageView(
                useTouchGestures: useTouchGestures,
                fitSize: hudLayout.fitSize,
              ),
            ),
            if (desktopHud)
              ..._buildDesktopHud(
                l10n: l10n,
                layout: hudLayout,
                viewportSize: viewportSize,
                currentItem: currentItem,
                matureMediaHidden: matureMediaHidden,
                favoriteTarget: favoriteTarget,
                attachment: resolvedAttachment,
              )
            else
              Positioned.fill(
                child: _buildCompactHud(
                  l10n: l10n,
                  layout: hudLayout,
                  isMobile: isMobile,
                  useTouchGestures: useTouchGestures,
                  currentItem: currentItem,
                  indexLabel: indexLabel,
                  dismissChromeOpacity: dismissChromeOpacity,
                  showOptionsButton: _hasOptionsMenu(currentItem),
                  favoriteTarget: favoriteTarget,
                  attachment: resolvedAttachment,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Size? _itemSize(AttachmentMediaViewerItem item) {
    final int? width = item.width;
    final int? height = item.height;
    if (width == null || height == null || width <= 0 || height <= 0) {
      return null;
    }
    return Size(width.toDouble(), height.toDouble());
  }

  String? _buildDimensionsLabel(AttachmentMediaViewerItem item) {
    final int? width = item.width;
    final int? height = item.height;
    if (width == null || height == null || width <= 0 || height <= 0) {
      return null;
    }
    return '$width×$height';
  }

  Widget _buildMediaPage({
    required BuildContext context,
    required AttachmentMediaViewerItem item,
    required bool useTouchGestures,
    required int index,
    required Size fitSize,
  }) {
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
      animated: item.animated,
    );
    const Widget errorPlaceholder = MediaLoadErrorPlaceholder();
    final int? decodeCap = item.mayBeAnimated
        ? null
        : _pageDecodeCap ??=
              (MediaQuery.sizeOf(context).longestSide *
                      MediaQuery.devicePixelRatioOf(context) *
                      _pageDecodeScreenFactor)
                  .ceil();
    final bool isPortrait = (item.height ?? 0) > (item.width ?? 0);
    final String? localPath = item.localPath;
    final Widget image = localPath != null
        ? Image.file(
            File(localPath),
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => errorPlaceholder,
          )
        : imageUrl.isEmpty
        ? errorPlaceholder
        : AllowImageFrameAnimation(
            child: ChatNetworkImage(
              imageUrl: imageUrl,
              filename: item.filename,
              contentType: item.contentType,
              memCacheWidth: isPortrait ? null : decodeCap,
              memCacheHeight: isPortrait ? decodeCap : null,
              errorPlaceholder: errorPlaceholder,
            ),
          );
    final Widget media = MatureMediaOverlay(
      channelId: widget.channelId,
      isMatureMedia: item.isMatureMedia,
      mediaUrl: item.effectiveUrl,
      placeholderSize: _itemSize(item),
      thumbHash: item.thumbHash,
      child: image,
    );
    if (useTouchGestures) {
      return TouchMediaViewerPage(
        transformationController: _touchControllers[index],
        isCurrentPage: index == _currentIndex,
        onDismissProgress: _handleTouchDismissProgress,
        onClose: _executeClose,
        onZoomChanged: _handleTouchZoomChanged,
        onLongPress: _hasOptionsMenu(item) ? _openOptions : null,
        child: ConstrainedBox(
          constraints: BoxConstraints.loose(fitSize),
          child: media,
        ),
      );
    }
    return _buildDesktopMediaPage(
      item: item,
      index: index,
      fitSize: fitSize,
      media: media,
    );
  }

  Widget _buildDesktopMediaPage({
    required AttachmentMediaViewerItem item,
    required int index,
    required Size fitSize,
    required Widget media,
  }) {
    final bool isCurrent = index == _currentIndex;
    final bool sideways = isCurrent && _isRotationSideways;
    final double scale = isCurrent ? _desktopScale : _kDesktopMinZoom;
    final Offset pan = isCurrent ? _desktopPanOffset : Offset.zero;
    final Widget content = ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: sideways ? fitSize.height : fitSize.width,
        maxHeight: sideways ? fitSize.width : fitSize.height,
      ),
      child: MouseRegion(
        cursor: isCurrent
            ? (_isDesktopZoomed
                  ? SystemMouseCursors.zoomOut
                  : SystemMouseCursors.zoomIn)
            : MouseCursor.defer,
        child: KeyedSubtree(
          key: isCurrent ? _desktopContentKey : null,
          child: media,
        ),
      ),
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size pageSize = constraints.biggest;
        return Listener(
          onPointerSignal: isCurrent
              ? (PointerSignalEvent event) =>
                    _handleDesktopPointerSignal(event, pageSize)
              : null,
          onPointerPanZoomStart: isCurrent ? (_) => _panZoomScale = 1 : null,
          onPointerPanZoomUpdate: isCurrent
              ? (PointerPanZoomUpdateEvent event) =>
                    _handleDesktopPanZoomUpdate(event, pageSize)
              : null,
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: isCurrent
                ? (TapUpDetails details) => _handleDesktopTap(details, pageSize)
                : null,
            onSecondaryTapUp: isCurrent && _hasOptionsMenu(item)
                ? (_) => unawaited(_openOptions())
                : null,
            onPanStart: isCurrent && _isDesktopZoomed
                ? (DragStartDetails details) {
                    _desktopDragOrigin =
                        details.localPosition - _desktopPanOffset;
                  }
                : null,
            onPanUpdate: isCurrent && _isDesktopZoomed
                ? (DragUpdateDetails details) {
                    final Offset? dragOrigin = _desktopDragOrigin;
                    if (dragOrigin == null) {
                      return;
                    }
                    setState(() {
                      _animateDesktopTransform = false;
                      _desktopPanOffset = _clampDesktopPan(
                        details.localPosition - dragOrigin,
                        _desktopScale,
                      );
                    });
                  }
                : null,
            onPanEnd: isCurrent && _isDesktopZoomed
                ? (_) => _desktopDragOrigin = null
                : null,
            onPanCancel: isCurrent && _isDesktopZoomed
                ? () => _desktopDragOrigin = null
                : null,
            child: Center(
              child: AnimatedContainer(
                duration: _animateDesktopTransform
                    ? _kZoomDuration
                    : Duration.zero,
                curve: Curves.easeOutCubic,
                transformAlignment: Alignment.center,
                transform: Matrix4.translationValues(pan.dx, pan.dy, 0)
                  ..scaleByDouble(scale, scale, 1, 1),
                child: AnimatedRotation(
                  turns: isCurrent ? _rotationDegrees / 360 : 0,
                  duration: _kRotationDuration,
                  curve: _kRotationCurve,
                  child: content,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ExternallyDraggedPagePhysics extends ClampingScrollPhysics {
  const _ExternallyDraggedPagePhysics({super.parent});

  @override
  _ExternallyDraggedPagePhysics applyTo(ScrollPhysics? ancestor) {
    return _ExternallyDraggedPagePhysics(parent: buildParent(ancestor));
  }

  @override
  bool shouldAcceptUserOffset(ScrollMetrics position) => false;
}
