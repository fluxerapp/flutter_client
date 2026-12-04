import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_icon_peek_gesture_host.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_icon_peek_menu.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_long_press_menu_host.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_rail_item_semantics.dart';
import 'package:fluxer_app/features/guilds/providers/guild_drag_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/features/guilds/utils/guild_folder_icon.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_acronym.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class GuildDragData {
  const GuildDragData({required this.itemId, required this.isFolder});

  final String itemId;
  final bool isFolder;
}

const Duration _kTouchReorderSpringDuration = Duration(milliseconds: 320);
const Curve _kTouchReorderSpringCurve = FluxerSpringCurve(
  stiffness: 420,
  damping: 32,
  duration: _kTouchReorderSpringDuration,
);
const double _kGuildIconSize = 48;
const double _kGuildIconInnerSize = 44;

int _guildDragIconMemCache(BuildContext context, double logicalSize) =>
    (logicalSize * MediaQuery.devicePixelRatioOf(context)).round();
const double _kGuildIconBorderRadius = 15;
const double _kTouchDragFeedbackScale = 1.06;

class GuildDragFeedback extends StatelessWidget {
  const GuildDragFeedback({
    required this.label,
    this.iconUrl,
    this.isUnavailable = false,
    super.key,
  });

  final String label;
  final String? iconUrl;
  final bool isUnavailable;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bool hasImage = iconUrl != null && !isUnavailable;
    final Color bgColor = isUnavailable
        ? colors.statusDanger
        : hasImage
        ? Colors.transparent
        : colors.serverIconBackground;
    final Color acronymColor = isUnavailable
        ? colors.textOnBrandPrimary
        : colors.textPrimary;
    return _FloatingDragIcon(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(_kGuildIconBorderRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_kGuildIconBorderRadius),
          child: SizedBox(
            width: _kGuildIconInnerSize,
            height: _kGuildIconInnerSize,
            child: isUnavailable
                ? Center(
                    child: PhosphorIcon(
                      PhosphorIconsBold.exclamationMark,
                      color: colors.textOnBrandPrimary,
                      size: 28,
                    ),
                  )
                : iconUrl != null
                ? CachedNetworkImage(
                    imageUrl: iconUrl!,
                    fit: BoxFit.cover,
                    memCacheWidth: _guildDragIconMemCache(
                      context,
                      _kGuildIconInnerSize,
                    ),
                    memCacheHeight: _guildDragIconMemCache(
                      context,
                      _kGuildIconInnerSize,
                    ),
                    errorBuilder: (context, url, error) =>
                        FluxerGuildAcronym(name: label, color: acronymColor),
                  )
                : FluxerGuildAcronym(name: label, color: acronymColor),
          ),
        ),
      ),
    );
  }
}

class GuildFolderDragFeedback extends StatelessWidget {
  const GuildFolderDragFeedback({
    required this.guilds,
    this.folderIcon,
    this.showIconWhenCollapsed = false,
    super.key,
  });

  final List<Guild> guilds;
  final String? folderIcon;
  final bool showIconWhenCollapsed;

  @override
  Widget build(BuildContext context) {
    return _FloatingDragIcon(
      backgroundColor: context.colors.serverIconBackground,
      child: showIconWhenCollapsed && folderIcon != null
          ? Center(
              child: PhosphorIcon(
                guildFolderIconForName(folderIcon),
                color: context.colors.textPrimary,
                size: 24,
              ),
            )
          : _FolderMiniGrid(guilds: guilds),
    );
  }
}

class GuildDragWrapper extends ConsumerStatefulWidget {
  const GuildDragWrapper({
    required this.itemId,
    required this.isFolder,
    required this.dragFeedback,
    required this.child,
    this.enabled = true,
    this.allowCombine = true,
    this.allowsGuildMergeAsSource = true,
    this.parentFolderId,
    this.longPressMenu,
    this.peekMenu,
    this.folderPeekMenu,
    this.onPeekOpened,
    this.suppressInsertionGapAfter = false,
    super.key,
  });

  final String itemId;
  final bool isFolder;
  final bool enabled;
  final bool allowCombine;
  final bool allowsGuildMergeAsSource;
  final String? parentFolderId;
  final bool suppressInsertionGapAfter;
  final Widget dragFeedback;
  final Widget child;
  final ValueGetter<GuildLongPressMenu?>? longPressMenu;
  final SidebarPeekContent? peekMenu;
  final SidebarPeekContent? folderPeekMenu;
  final VoidCallback? onPeekOpened;

  @override
  ConsumerState<GuildDragWrapper> createState() => _GuildDragWrapperState();
}

class _GuildDragWrapperState extends ConsumerState<GuildDragWrapper>
    with AutomaticKeepAliveClientMixin {
  final GlobalKey _dragTargetKey = GlobalKey();
  bool _isDragSource = false;

  @override
  bool get wantKeepAlive => _isDragSource;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _registerDragTarget());
  }

  @override
  void didUpdateWidget(GuildDragWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemId != widget.itemId ||
        oldWidget.isFolder != widget.isFolder ||
        oldWidget.allowCombine != widget.allowCombine ||
        oldWidget.parentFolderId != widget.parentFolderId ||
        oldWidget.suppressInsertionGapAfter !=
            widget.suppressInsertionGapAfter) {
      ref
          .read(guildDragProvider.notifier)
          .unregisterDragTarget(oldWidget.itemId);
      _registerDragTarget();
    }
  }

  @override
  void deactivate() {
    ref.read(guildDragProvider.notifier).unregisterDragTarget(widget.itemId);
    super.deactivate();
  }

  void _registerDragTarget() {
    if (!mounted) {
      return;
    }
    ref
        .read(guildDragProvider.notifier)
        .registerDragTarget(
          RegisteredGuildDragTarget(
            itemId: widget.itemId,
            isFolder: widget.isFolder,
            allowCombine: widget.allowCombine,
            boundsKey: _dragTargetKey,
            parentFolderId: widget.parentFolderId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDragSource = ref.watch(
      guildDragProvider.select(
        (DragState state) => state.dragItemId == widget.itemId,
      ),
    );
    if (isDragSource != _isDragSource) {
      _isDragSource = isDragSource;
      updateKeepAlive();
    }
    super.build(context);
    final bool useTouchDrag = isTouchPrimaryInput(ref);
    final Color brandPrimary = context.colors.brandPrimary;
    final GuildDragItemVisualState dragVisual = ref.watch(
      guildDragProvider.select(
        (DragState state) => guildDragVisualStateForItem(
          state: state,
          itemId: widget.itemId,
          useTouchDrag: useTouchDrag,
        ),
      ),
    );
    final bool collapseSource = dragVisual.collapseSource;
    final DropPosition? dropPosition = dragVisual.dropPosition;
    final bool showOriginInsertionSlot = collapseSource && dropPosition != null;
    final Widget dragTargetChild = collapseSource
        ? const SizedBox.shrink()
        : widget.child;

    final Widget dragTarget = KeyedSubtree(
      key: _dragTargetKey,
      child: DragTarget<GuildDragData>(
        onWillAcceptWithDetails: (details) =>
            details.data.itemId != widget.itemId,
        onMove: (details) => _handleDragMove(
          context: context,
          details: details,
          useTouchDrag: useTouchDrag,
        ),
        onLeave: (_) {
          if (useTouchDrag && ref.read(guildDragProvider).isDragging) {
            return;
          }
          ref.read(guildDragProvider.notifier).clearHover();
        },
        onAcceptWithDetails: (details) {
          if (useTouchDrag) {
            return;
          }
          _handleDrop(sourceId: details.data.itemId);
        },
        builder: (context, candidateData, rejectedData) {
          final String? combineSourceId =
              !widget.isFolder && dropPosition == DropPosition.combine
              ? ref.read(guildDragProvider).dragItemId
              : null;
          return _DragTargetContent(
            dropPosition: dropPosition,
            color: brandPrimary,
            combinePreview: combineSourceId == null
                ? null
                : _GuildCombinePreview(
                    targetGuildId: widget.itemId,
                    sourceGuildId: combineSourceId,
                  ),
            useTouchInsertionGaps: useTouchDrag,
            suppressInsertionGapBefore: widget.isFolder,
            suppressInsertionGapAfter: widget.suppressInsertionGapAfter,
            touchInsertionSingleSlot: showOriginInsertionSlot,
            child: dragTargetChild,
          );
        },
      ),
    );

    final Widget peekHostChild = !widget.enabled
        ? dragTarget
        : _GuildDraggable(
            useTouchDrag: useTouchDrag,
            data: GuildDragData(
              itemId: widget.itemId,
              isFolder: widget.isFolder,
            ),
            dragFeedback: widget.dragFeedback,
            childWhenDragging: useTouchDrag
                ? collapseSource
                      ? AnimatedSize(
                          duration: _kTouchReorderSpringDuration,
                          curve: _kTouchReorderSpringCurve,
                          alignment: Alignment.topCenter,
                          child: showOriginInsertionSlot
                              ? SizedBox(
                                  width: kGuildNavbarWidth,
                                  child: dragTarget,
                                )
                              : const SizedBox.shrink(),
                        )
                      : IgnorePointer(child: dragTarget)
                : IgnorePointer(
                    child: Visibility(
                      visible: false,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: widget.child,
                    ),
                  ),
            onDragStarted: (double? anchorGlobalCenterX) {
              final bool hasLongPressOverlayHost =
                  widget.longPressMenu != null ||
                  widget.peekMenu != null ||
                  widget.folderPeekMenu != null;
              if (useTouchDrag && !hasLongPressOverlayHost) {
                FluxerHaptics.medium();
              }
              _startDragWithCapturedSlot(
                anchorGlobalCenterX: anchorGlobalCenterX,
              );
            },
            onDragUpdate: useTouchDrag
                ? (Offset globalPosition) {
                    final bool didChangeDropPreview = ref
                        .read(guildDragProvider.notifier)
                        .updateDragMovement(globalPosition);
                    if (didChangeDropPreview) {
                      FluxerHaptics.selection();
                    }
                  }
                : null,
            onPrepareRelease: _commitPendingDropIfNeeded,
            onDragEnded: _finishPointerDrag,
            child: dragTarget,
          );

    final Map<CustomSemanticsAction, VoidCallback> semanticsActions =
        _reorderSemanticsActions(context);
    final SidebarPeekContent? peekContent =
        widget.folderPeekMenu ?? widget.peekMenu;
    if (peekContent != null && useTouchDrag) {
      return GuildRailItemSemantics(
        actions: semanticsActions,
        child: GuildIconPeekGestureHost(
          itemId: widget.itemId,
          content: peekContent,
          onPeekOpened: widget.onPeekOpened,
          child: peekHostChild,
        ),
      );
    }
    final ValueGetter<GuildLongPressMenu?>? longPressMenu =
        widget.longPressMenu;
    if (longPressMenu != null && useTouchDrag) {
      return GuildRailItemSemantics(
        actions: semanticsActions,
        openMenu: _openLongPressMenu,
        child: GuildLongPressMenuHost(
          itemId: widget.itemId,
          menu: longPressMenu,
          child: peekHostChild,
        ),
      );
    }
    return GuildRailItemSemantics(
      actions: semanticsActions,
      child: peekHostChild,
    );
  }

  Map<CustomSemanticsAction, VoidCallback> _reorderSemanticsActions(
    BuildContext context,
  ) {
    if (!widget.enabled ||
        !ref.watch(screenReaderActiveProvider) ||
        !ref.watch(organizedGuildListProvider.exists)) {
      return const <CustomSemanticsAction, VoidCallback>{};
    }
    final GuildRailMoveTargets targets = ref.watch(
      organizedGuildListProvider.select(_currentMoveTargets),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? parentFolderId = widget.parentFolderId;
    return <CustomSemanticsAction, VoidCallback>{
      if (targets.previous != null)
        CustomSemanticsAction(label: l10n.navA11yMoveUp): _moveEarlier,
      if (targets.next != null)
        CustomSemanticsAction(label: l10n.navA11yMoveDown): _moveLater,
      if (!widget.isFolder && parentFolderId == null && targets.folderCount > 0)
        CustomSemanticsAction(label: l10n.navA11yAddToFolder): _chooseFolder,
      if (!widget.isFolder && parentFolderId != null)
        CustomSemanticsAction(label: l10n.navA11yRemoveFromFolder):
            _removeFromFolder,
    };
  }

  GuildRailMoveTargets _currentMoveTargets(List<GuildNavbarItem> items) =>
      guildRailMoveTargets(
        items,
        itemId: widget.itemId,
        parentFolderId: widget.parentFolderId,
      );

  void _moveEarlier() {
    final GuildRailSibling? previous = _currentMoveTargets(
      ref.read(organizedGuildListProvider),
    ).previous;
    if (previous == null) {
      return;
    }
    _applyDragDrop(
      sourceId: widget.itemId,
      targetId: previous.id,
      targetIsFolder: previous.isFolder,
      position: DropPosition.before,
    );
  }

  void _moveLater() {
    final GuildRailSibling? next = _currentMoveTargets(
      ref.read(organizedGuildListProvider),
    ).next;
    if (next == null) {
      return;
    }
    _applyDragDrop(
      sourceId: widget.itemId,
      targetId: next.id,
      targetIsFolder: next.isFolder,
      position: DropPosition.after,
    );
  }

  void _removeFromFolder() {
    final String? parentFolderId = widget.parentFolderId;
    if (parentFolderId == null) {
      return;
    }
    ref
        .read(organizedGuildListProvider.notifier)
        .reorder(
          sourceId: widget.itemId,
          targetId: parentFolderId,
          insertAfter: true,
        );
  }

  void _openLongPressMenu() {
    widget.longPressMenu?.call()
      ?..prepareMenu()
      ..openMenu();
  }

  void _moveIntoFolder(int folderId) {
    ref
        .read(organizedGuildListProvider.notifier)
        .moveIntoFolder(guildId: widget.itemId, folderId: folderId);
  }

  void _chooseFolder() {
    final List<GuildNavbarFolder> folders = ref
        .read(organizedGuildListProvider)
        .whereType<GuildNavbarFolder>()
        .toList();
    final String title = FluxerLocalizations.of(context).navA11yChooseFolder;
    if (usesDesktopPointerUi(context)) {
      unawaited(_chooseFolderFromMenu(folders, title));
      return;
    }
    unawaited(
      FluxerBottomSheet.show<void>(
        context,
        title: title,
        builder: (BuildContext sheetContext, VoidCallback close) =>
            FluxerMenuGroup(
              roundedRows: true,
              children: <Widget>[
                for (final GuildNavbarFolder folder in folders)
                  FluxerBottomSheetMenuItem(
                    label: guildRailFolderName(folder),
                    icon: guildFolderIconForName(folder.icon),
                    onTap: () {
                      close();
                      _moveIntoFolder(folder.id);
                    },
                  ),
              ],
            ),
      ),
    );
  }

  Future<void> _chooseFolderFromMenu(
    List<GuildNavbarFolder> folders,
    String title,
  ) async {
    final int? folderId = await pushFluxerDesktopMenu<int>(
      context,
      position: contextMenuPositionAtCenter(context),
      builder: (BuildContext menuContext, VoidCallback _) =>
          FluxerDesktopMenuPanel.fitContent(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  FluxerDesktopMenuGroupLabel(label: title),
                  for (final GuildNavbarFolder folder in folders)
                    ContextMenuItem(
                      label: guildRailFolderName(folder),
                      icon: guildFolderIconForName(folder.icon),
                      onTap: () => Navigator.of(menuContext).pop(folder.id),
                    ),
                ],
              ),
            ),
          ),
    );
    if (folderId != null && mounted) {
      _moveIntoFolder(folderId);
    }
  }

  void _startDragWithCapturedSlot({required double? anchorGlobalCenterX}) {
    double? slotTop;
    double? slotBottom;
    double? slotCenterX;
    double? slotCenterY;
    final RenderObject? renderObject = _dragTargetKey.currentContext
        ?.findRenderObject();
    if (renderObject is RenderBox && renderObject.hasSize) {
      final Offset topLeft = renderObject.localToGlobal(Offset.zero);
      slotTop = topLeft.dy;
      slotBottom = topLeft.dy + renderObject.size.height;
      slotCenterX = topLeft.dx + renderObject.size.width / 2;
      slotCenterY = topLeft.dy + renderObject.size.height / 2;
    }
    ref
        .read(guildDragProvider.notifier)
        .startDrag(
          widget.itemId,
          sourceIsFolder: widget.isFolder,
          anchorGlobalCenterX: anchorGlobalCenterX,
          allowGuildMerge: widget.allowsGuildMergeAsSource,
          slotTop: slotTop,
          slotBottom: slotBottom,
          slotCenterX: slotCenterX,
          slotCenterY: slotCenterY,
        );
  }

  void _handleDragMove({
    required BuildContext context,
    required DragTargetDetails<GuildDragData> details,
    required bool useTouchDrag,
  }) {
    if (useTouchDrag) {
      return;
    }
    final RenderBox renderBox = context.findRenderObject()! as RenderBox;
    final double ratio = globalVerticalDropRatio(renderBox, details.offset);
    final DragState dragState = ref.read(guildDragProvider);
    final DropPosition? currentPosition =
        dragState.hoverTargetId == widget.itemId
        ? dragState.dropPosition
        : null;
    final DropPosition position = resolveGuildDropPosition(
      ratio: ratio,
      sourceIsFolder: details.data.isFolder,
      targetIsFolder: widget.isFolder,
      allowCombine: widget.allowCombine,
      sourceAllowGuildMerge: dragState.dragSourceAllowGuildMerge,
      currentPosition: currentPosition,
    );
    ref
        .read(guildDragProvider.notifier)
        .updateHover(
          targetId: widget.itemId,
          isFolder: widget.isFolder,
          position: position,
          pointerGlobalY: details.offset.dy,
        );
  }

  void _finishPointerDrag() {
    _commitPendingDropIfNeeded();
    ref.read(guildDragProvider.notifier).endDrag();
  }

  void _commitPendingDropIfNeeded() {
    final DragState dragState = ref.read(guildDragProvider);
    final String? sourceId = dragState.dragItemId;
    final GuildDropHoverIntent? dropIntent = ref
        .read(guildDragProvider.notifier)
        .resolvedDropIntentForCommit();
    if (sourceId == null || dropIntent == null) {
      return;
    }
    if (sourceId == dropIntent.targetId) {
      return;
    }
    _applyDragDrop(
      sourceId: sourceId,
      targetId: dropIntent.targetId,
      targetIsFolder: dropIntent.isFolder,
      position: dropIntent.position,
    );
  }

  void _handleDrop({required String sourceId}) {
    final DropPosition? position = ref.read(guildDragProvider).dropPosition;
    if (position == null) {
      return;
    }
    _applyDragDrop(
      sourceId: sourceId,
      targetId: widget.itemId,
      targetIsFolder: widget.isFolder,
      position: position,
    );
  }

  void _applyDragDrop({
    required String sourceId,
    required String targetId,
    required bool targetIsFolder,
    required DropPosition position,
  }) {
    ref
        .read(organizedGuildListProvider.notifier)
        .applyDragDrop(
          sourceId: sourceId,
          targetId: targetId,
          targetIsFolder: targetIsFolder,
          position: position,
        );
  }
}

class _GuildDraggable extends ConsumerStatefulWidget {
  const _GuildDraggable({
    required this.useTouchDrag,
    required this.data,
    required this.dragFeedback,
    required this.childWhenDragging,
    required this.onDragStarted,
    required this.onPrepareRelease,
    required this.onDragEnded,
    required this.child,
    this.onDragUpdate,
  });

  final bool useTouchDrag;
  final GuildDragData data;
  final Widget dragFeedback;
  final Widget childWhenDragging;
  final void Function(double? anchorGlobalCenterX) onDragStarted;
  final VoidCallback onPrepareRelease;
  final VoidCallback onDragEnded;
  final void Function(Offset globalPosition)? onDragUpdate;
  final Widget child;

  @override
  ConsumerState<_GuildDraggable> createState() => _GuildDraggableState();
}

class _GuildDraggableState extends ConsumerState<_GuildDraggable>
    with TickerProviderStateMixin {
  OverlayEntry? _feedbackOverlay;
  bool _isFeedbackOverlayInserted = false;
  bool _isReleasing = false;
  double? _overlayCenterX;
  double? _overlayGlobalY;
  Offset? _releaseStart;
  Offset? _releaseEnd;
  late final AnimationController _liftController;
  late final AnimationController _releaseController;
  bool _animationControllersDisposed = false;
  GuildDrag? _dragNotifier;

  @override
  void initState() {
    super.initState();
    _liftController = AnimationController(
      vsync: this,
      duration: _kTouchReorderSpringDuration,
    );
    _releaseController = AnimationController(
      vsync: this,
      duration: _kTouchReorderSpringDuration,
    );
  }

  @override
  void dispose() {
    _animationControllersDisposed = true;
    _feedbackOverlay
      ?..remove()
      ..dispose();
    _feedbackOverlay = null;
    _liftController.dispose();
    _releaseController.dispose();
    super.dispose();
  }

  void _removeFeedbackOverlay() {
    _feedbackOverlay
      ?..remove()
      ..dispose();
    _feedbackOverlay = null;
    _isFeedbackOverlayInserted = false;
    _overlayCenterX = null;
    _overlayGlobalY = null;
    if (_animationControllersDisposed) {
      return;
    }
    _liftController.reset();
    _releaseController.reset();
  }

  void _syncFeedbackOverlay() {
    if (!widget.useTouchDrag) {
      return;
    }
    final DragState dragState = ref.read(guildDragProvider);
    final bool isActiveDrag =
        dragState.dragItemId == widget.data.itemId &&
        dragState.showTouchDragFeedback;
    if (!isActiveDrag) {
      _removeFeedbackOverlay();
      return;
    }
    final double? centerX = dragState.dragAnchorGlobalCenterX;
    final double? globalY = dragState.dragFeedbackGlobalY;
    if (centerX == null || globalY == null) {
      _removeFeedbackOverlay();
      return;
    }
    _overlayCenterX = centerX;
    _overlayGlobalY = globalY;
    _feedbackOverlay ??= OverlayEntry(builder: (_) => _buildFeedbackOverlay());
    if (!_isFeedbackOverlayInserted) {
      Overlay.of(context, rootOverlay: true).insert(_feedbackOverlay!);
      _isFeedbackOverlayInserted = true;
      _liftController.forward(from: 0);
    }
    _feedbackOverlay!.markNeedsBuild();
  }

  Widget _buildFeedbackOverlay() {
    final Offset? releaseStart = _releaseStart;
    final Offset? releaseEnd = _releaseEnd;
    final bool isReleasing =
        _isReleasing && releaseStart != null && releaseEnd != null;

    if (!isReleasing && (_overlayCenterX == null || _overlayGlobalY == null)) {
      return const SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        _liftController,
        _releaseController,
      ]),
      builder: (context, child) {
        final double liftT = _kTouchReorderSpringCurve.transform(
          _liftController.value,
        );
        final double releaseT = _kTouchReorderSpringCurve.transform(
          _releaseController.value,
        );
        final double centerX;
        final double centerY;
        final double scale;
        if (isReleasing) {
          centerX = lerpDouble(releaseStart.dx, releaseEnd.dx, releaseT)!;
          centerY = lerpDouble(releaseStart.dy, releaseEnd.dy, releaseT)!;
          scale = lerpDouble(_kTouchDragFeedbackScale, 1, releaseT)!;
        } else {
          centerX = _overlayCenterX!;
          centerY = _overlayGlobalY!;
          scale = lerpDouble(1, _kTouchDragFeedbackScale, liftT)!;
        }
        final double fadeT = isReleasing
            ? ((releaseT - 0.75) / 0.25).clamp(0.0, 1.0)
            : 0;
        final double opacity = lerpDouble(1, 0, fadeT)!;
        return Positioned(
          left: centerX - _kGuildIconSize / 2,
          top: centerY - _kGuildIconSize / 2,
          child: IgnorePointer(
            child: Opacity(
              opacity: opacity,
              child: Transform.scale(scale: scale, child: widget.dragFeedback),
            ),
          ),
        );
      },
    );
  }

  double? _anchorGlobalCenterX(BuildContext context) {
    RenderObject? renderObject = context.findRenderObject();
    while (renderObject != null) {
      if (renderObject is RenderBox) {
        if ((renderObject.size.width - kGuildNavbarWidth).abs() < 1) {
          return renderObject
              .localToGlobal(Offset(renderObject.size.width / 2, 0))
              .dx;
        }
      }
      final RenderObject? parent = renderObject.parent;
      renderObject = parent;
    }
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    if (box == null) {
      return null;
    }
    return box.localToGlobal(Offset(box.size.width / 2, 0)).dx;
  }

  void _handleDragStarted() {
    _dragNotifier = ref.read(guildDragProvider.notifier);
    widget.onDragStarted(_anchorGlobalCenterX(context));
  }

  void _handleDragEnded() {
    if (!mounted) {
      _dragNotifier?.endDrag();
      _dragNotifier = null;
      return;
    }
    _dragNotifier = null;
    if (!widget.useTouchDrag) {
      _removeFeedbackOverlay();
      widget.onDragEnded();
      return;
    }
    unawaited(_runReleaseAnimation());
  }

  Future<void> _waitForReleaseLayout() async {
    await WidgetsBinding.instance.endOfFrame;
    await WidgetsBinding.instance.endOfFrame;
  }

  Future<void> _runReleaseAnimation() async {
    final GuildDrag notifier = ref.read(guildDragProvider.notifier);
    if (!mounted) {
      notifier.endDrag();
      return;
    }
    final DragState dragState = ref.read(guildDragProvider);
    final double? centerX = dragState.dragAnchorGlobalCenterX;
    final double? globalY = dragState.dragFeedbackGlobalY;
    if (centerX == null || globalY == null) {
      _removeFeedbackOverlay();
      notifier.endDrag();
      return;
    }

    notifier.finalizeHoverForDrop();
    final Offset? hoverLanding = notifier.landingGlobalCenter();
    final Offset? originLanding = notifier.dragSourceGlobalCenter();

    widget.onPrepareRelease();
    notifier.endDrag();
    if (mounted) {
      await _waitForReleaseLayout();
    }

    if (!mounted) {
      return;
    }

    _isReleasing = true;
    _releaseStart = Offset(centerX, globalY);
    _releaseEnd =
        notifier.releaseLandingCenter(widget.data.itemId) ??
        hoverLanding ??
        originLanding;
    _overlayCenterX = centerX;
    _overlayGlobalY = globalY;
    _feedbackOverlay ??= OverlayEntry(builder: (_) => _buildFeedbackOverlay());
    if (!_isFeedbackOverlayInserted) {
      Overlay.of(context, rootOverlay: true).insert(_feedbackOverlay!);
      _isFeedbackOverlayInserted = true;
    }
    _feedbackOverlay!.markNeedsBuild();

    if (_releaseEnd == null) {
      _isReleasing = false;
      _removeFeedbackOverlay();
      return;
    }

    _releaseController.reset();
    await _releaseController.forward();
    if (!mounted) {
      return;
    }
    _isReleasing = false;
    _releaseStart = null;
    _releaseEnd = null;
    _removeFeedbackOverlay();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.useTouchDrag) {
      return LongPressDraggable<GuildDragData>(
        data: widget.data,
        onDragStarted: _handleDragStarted,
        onDragUpdate: widget.onDragUpdate == null
            ? null
            : (details) {
                widget.onDragUpdate!(details.globalPosition);
                _syncFeedbackOverlay();
              },
        onDragCompleted: _handleDragEnded,
        onDraggableCanceled: (_, _) => _handleDragEnded(),
        feedback: const SizedBox.shrink(),
        childWhenDragging: widget.childWhenDragging,
        child: widget.child,
      );
    }
    return Draggable<GuildDragData>(
      data: widget.data,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      onDragStarted: _handleDragStarted,
      onDragUpdate: (DragUpdateDetails details) {
        ref
            .read(guildDragProvider.notifier)
            .updateDragMovement(details.globalPosition, updateHover: false);
      },
      onDragCompleted: _handleDragEnded,
      onDraggableCanceled: (_, _) => _handleDragEnded(),
      feedback: Transform.scale(scale: 0.9, child: widget.dragFeedback),
      childWhenDragging: widget.childWhenDragging,
      child: widget.child,
    );
  }
}

class _DragTargetContent extends StatelessWidget {
  const _DragTargetContent({
    required this.dropPosition,
    required this.color,
    required this.useTouchInsertionGaps,
    required this.suppressInsertionGapBefore,
    required this.touchInsertionSingleSlot,
    required this.child,
    this.suppressInsertionGapAfter = false,
    this.combinePreview,
  });

  final DropPosition? dropPosition;
  final Color color;
  final Widget? combinePreview;
  final bool useTouchInsertionGaps;
  final bool suppressInsertionGapBefore;
  final bool touchInsertionSingleSlot;
  final bool suppressInsertionGapAfter;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!useTouchInsertionGaps) {
      return _DesktopDragTargetContent(
        dropPosition: dropPosition,
        color: color,
        combinePreview: combinePreview,
        child: child,
      );
    }

    return _TouchInsertionDragTargetContent(
      dropPosition: dropPosition,
      suppressInsertionGapBefore: suppressInsertionGapBefore,
      suppressInsertionGapAfter: suppressInsertionGapAfter,
      singleSlot: touchInsertionSingleSlot,
      child: child,
    );
  }
}

class GuildTouchInsertionGap extends StatelessWidget {
  const GuildTouchInsertionGap({required this.isOpen, super.key});

  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: _kTouchReorderSpringDuration,
      curve: _kTouchReorderSpringCurve,
      alignment: Alignment.topCenter,
      child: isOpen
          ? const SizedBox(
              width: double.infinity,
              height: kGuildTouchInsertionSlotHeight,
            )
          : const SizedBox(width: double.infinity, height: 0),
    );
  }
}

class _TouchInsertionDragTargetContent extends StatelessWidget {
  const _TouchInsertionDragTargetContent({
    required this.dropPosition,
    required this.suppressInsertionGapBefore,
    required this.suppressInsertionGapAfter,
    required this.singleSlot,
    required this.child,
  });

  final DropPosition? dropPosition;
  final bool suppressInsertionGapBefore;
  final bool suppressInsertionGapAfter;
  final bool singleSlot;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (singleSlot) {
      return const GuildTouchInsertionGap(isOpen: true);
    }

    final bool openBefore =
        dropPosition == DropPosition.before && !suppressInsertionGapBefore;
    final bool openAfter =
        dropPosition == DropPosition.after && !suppressInsertionGapAfter;
    final bool isCombine = dropPosition == DropPosition.combine;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GuildTouchInsertionGap(isOpen: openBefore),
        AnimatedScale(
          scale: isCombine ? 0.9 : 1,
          duration: _kTouchReorderSpringDuration,
          curve: _kTouchReorderSpringCurve,
          child: child,
        ),
        GuildTouchInsertionGap(isOpen: openAfter),
      ],
    );
  }
}

class _DesktopDragTargetContent extends StatelessWidget {
  const _DesktopDragTargetContent({
    required this.dropPosition,
    required this.color,
    required this.child,
    this.combinePreview,
  });

  final DropPosition? dropPosition;
  final Color color;
  final Widget? combinePreview;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool isCombine = dropPosition == DropPosition.combine;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (dropPosition == DropPosition.before)
          _DropIndicatorLine(color: color),
        if (isCombine && combinePreview != null)
          Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Opacity(opacity: 0, child: child),
              Positioned.fill(
                child: IgnorePointer(child: Center(child: combinePreview)),
              ),
            ],
          )
        else if (isCombine)
          DecoratedBox(
            decoration: _combineTargetDecoration(color),
            child: child,
          )
        else
          child,
        if (dropPosition == DropPosition.after)
          _DropIndicatorLine(color: color),
      ],
    );
  }
}

class _FloatingDragIcon extends StatelessWidget {
  const _FloatingDragIcon({required this.child, this.backgroundColor});

  final Widget child;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(_kGuildIconBorderRadius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(_kGuildIconBorderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: SizedBox(
          width: _kGuildIconSize,
          height: _kGuildIconSize,
          child: child,
        ),
      ),
    );
  }
}

class _FolderMiniGrid extends StatelessWidget {
  const _FolderMiniGrid({required this.guilds});

  final List<Guild> guilds;

  @override
  Widget build(BuildContext context) {
    final List<Guild> gridGuilds = guilds.take(4).toList();
    const double gridPadding = 4;
    const double gridGap = 2;
    return Padding(
      padding: const EdgeInsets.all(gridPadding),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double cellSize = (constraints.maxWidth - gridGap) / 2;
          return Wrap(
            spacing: gridGap,
            runSpacing: gridGap,
            children: [
              for (final Guild guild in gridGuilds)
                SizedBox.square(
                  dimension: cellSize,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(cellSize * 0.3),
                    child: guild.iconUrl != null
                        ? CachedNetworkImage(
                            imageUrl: guild.iconUrl!,
                            fit: BoxFit.cover,
                            memCacheWidth: _guildDragIconMemCache(
                              context,
                              cellSize,
                            ),
                            memCacheHeight: _guildDragIconMemCache(
                              context,
                              cellSize,
                            ),
                          )
                        : ColoredBox(
                            color: context.colors.serverIconBackground,
                            child: FluxerGuildAcronym(name: guild.name),
                          ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _GuildCombinePreview extends ConsumerWidget {
  const _GuildCombinePreview({
    required this.targetGuildId,
    required this.sourceGuildId,
  });

  final String targetGuildId;
  final String sourceGuildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Guild> guilds = ref.watch(
      guildListViewModelProvider.select((state) => state.guilds),
    );
    Guild? find(String id) {
      for (final Guild guild in guilds) {
        if (guild.id == id) {
          return guild;
        }
      }
      return null;
    }

    final List<Guild?> cells = <Guild?>[
      find(targetGuildId),
      find(sourceGuildId),
      null,
      null,
    ];
    final colors = context.colors;
    const double size = _kGuildIconInnerSize;
    const double padding = 4;
    const double gap = 2;
    const double cell = (size - padding * 2 - gap) / 2;
    return Container(
      width: size + 6,
      height: size + 6,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular((size + 6) * 0.3),
        border: Border.all(color: colors.brandPrimaryLight, width: 2),
      ),
      child: Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: Color.lerp(
            colors.backgroundSecondary,
            colors.brandPrimaryLight,
            0.08,
          ),
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: Wrap(
          spacing: gap,
          runSpacing: gap,
          children: <Widget>[
            for (final Guild? guild in cells)
              SizedBox.square(
                dimension: cell,
                child: guild == null
                    ? null
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(cell * 0.3),
                        child: guild.iconUrl != null
                            ? CachedNetworkImage(
                                imageUrl: guild.iconUrl!,
                                fit: BoxFit.cover,
                                memCacheWidth: _guildDragIconMemCache(
                                  context,
                                  cell,
                                ),
                                memCacheHeight: _guildDragIconMemCache(
                                  context,
                                  cell,
                                ),
                              )
                            : ColoredBox(
                                color: colors.backgroundSecondary,
                                child: FittedBox(
                                  child: Padding(
                                    padding: const EdgeInsets.all(2),
                                    child: FluxerGuildAcronym(name: guild.name),
                                  ),
                                ),
                              ),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DropIndicatorLine extends StatelessWidget {
  const _DropIndicatorLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        height: 2,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

BoxDecoration _combineTargetDecoration(Color color) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: color.withValues(alpha: 0.6),
        blurRadius: 8,
        spreadRadius: 1,
      ),
    ],
  );
}
