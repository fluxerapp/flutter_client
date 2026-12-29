part of 'fluxer_desktop_surface.dart';

class FluxerDesktopAnchoredLayoutDelegate extends SingleChildLayoutDelegate {
  FluxerDesktopAnchoredLayoutDelegate({
    required this.posture,
    this.position,
    this.anchor,
    this.placement = FluxerDesktopPlacement.belowStart,
    this.positionGap = 0,
  });

  final DeviceFoldPosture posture;
  final Offset? position;
  final double positionGap;
  final Rect? anchor;
  final FluxerDesktopPlacement placement;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    return constraints.deflate(const EdgeInsets.all(_kEdgePadding)).loosen();
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    const double edge = _kEdgePadding;
    final Rect? anchorRect = anchor;
    final Offset point =
        position ?? size.center(Offset.zero) - childSize.center(Offset.zero);
    double x;
    double y;
    if (anchorRect != null) {
      final double gap = switch (placement) {
        FluxerDesktopPlacement.belowCenter => _kPopoutAnchorGap,
        FluxerDesktopPlacement.aboveCenter => _kPopoutAboveGap,
        _ => _kAnchorGap,
      };
      final double above = anchorRect.top - gap - childSize.height;
      final double below = anchorRect.bottom + gap;
      switch (placement) {
        case FluxerDesktopPlacement.rightStart:
          x = anchorRect.right + _kPopoutSideGap;
          if (x + childSize.width > size.width - edge) {
            x = anchorRect.left - _kPopoutSideGap - childSize.width;
          }
          y = anchorRect.top;
        case FluxerDesktopPlacement.leftStart:
          x = anchorRect.left - _kPopoutSideGap - childSize.width;
          if (x < edge) {
            x = anchorRect.right + _kPopoutSideGap;
          }
          y = anchorRect.top - _kAnchorGap;
        case FluxerDesktopPlacement.aboveStart:
          x = anchorRect.left;
          y = above >= edge ? above : below;
        case FluxerDesktopPlacement.aboveCenter:
          x = anchorRect.center.dx - childSize.width / 2;
          y = above >= edge ? above : below;
        case FluxerDesktopPlacement.aboveEnd:
          x = anchorRect.right - childSize.width;
          y = above >= edge ? above : below;
        case FluxerDesktopPlacement.belowStart:
        case FluxerDesktopPlacement.belowCenter:
        case FluxerDesktopPlacement.belowEnd:
          x = switch (placement) {
            FluxerDesktopPlacement.belowEnd =>
              anchorRect.right - childSize.width,
            FluxerDesktopPlacement.belowCenter =>
              anchorRect.center.dx - childSize.width / 2,
            _ => anchorRect.left,
          };
          y = below + childSize.height > size.height - edge && above >= edge
              ? above
              : below;
      }
    } else {
      final double gap = position == null ? 0 : positionGap;
      x = point.dx;
      y = point.dy + gap;
      if (x + childSize.width > size.width - edge &&
          x - childSize.width >= edge) {
        x -= childSize.width;
      }
      if (y + childSize.height > size.height - edge &&
          point.dy - gap - childSize.height >= edge) {
        y = point.dy - gap - childSize.height;
      }
    }
    Offset resolved = Offset(
      x.clamp(edge, _upperBound(size.width, childSize.width)),
      y.clamp(edge, _upperBound(size.height, childSize.height)),
    );
    final Rect? hinge = posture.hingeBounds;
    if (hinge != null) {
      resolved += shiftOffHingeForPoint(
        window: size,
        hinge: hinge,
        point: resolved,
        childSize: childSize,
      );
    }
    return resolved;
  }

  double _upperBound(double extent, double child) {
    final double upper = extent - child - _kEdgePadding;
    return upper < _kEdgePadding ? _kEdgePadding : upper;
  }

  @override
  bool shouldRelayout(FluxerDesktopAnchoredLayoutDelegate oldDelegate) {
    return position != oldDelegate.position ||
        positionGap != oldDelegate.positionGap ||
        anchor != oldDelegate.anchor ||
        placement != oldDelegate.placement ||
        posture != oldDelegate.posture;
  }
}

class FluxerDesktopRoute<T> extends PopupRoute<T> {
  FluxerDesktopRoute({
    required this.surface,
    required this.builder,
    required this.capturedThemes,
    required this.dismissible,
    required this.dismissLabel,
    required this.duration,
    this.reverseDuration,
    this.origin,
    this.barrierTint,
    this.semanticLabel,
  });

  final FluxerDesktopSurface surface;
  final WidgetBuilder builder;
  final CapturedThemes capturedThemes;
  final bool dismissible;
  final String dismissLabel;
  final Duration duration;
  final Duration? reverseDuration;
  final Route<dynamic>? origin;
  final Color? barrierTint;
  final String? semanticLabel;

  bool get _isModal => surface == FluxerDesktopSurface.modal;

  bool get isEntering => animation?.status == AnimationStatus.forward;

  @override
  Color? get barrierColor =>
      barrierTint ??
      (_isModal ? Colors.black.withValues(alpha: 0.85) : Colors.transparent);

  @override
  bool get barrierDismissible => dismissible;

  @override
  String? get barrierLabel => dismissLabel;

  @override
  Duration get transitionDuration => duration;

  @override
  Duration get reverseTransitionDuration => reverseDuration ?? duration;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final String? routeLabel =
        semanticLabel ??
        switch (surface) {
          FluxerDesktopSurface.menu => MaterialLocalizations.of(
            context,
          ).popupMenuLabel,
          FluxerDesktopSurface.popout => FluxerLocalizations.of(
            context,
          ).a11yPopup,
          FluxerDesktopSurface.modal => null,
        };
    final Widget page = FluxerRouteSemantics(
      label: routeLabel,
      child: Builder(builder: builder),
    );
    return capturedThemes.wrap(
      _isModal
          ? page
          : Stack(
              children: [
                Positioned.fill(
                  child: Listener(
                    behavior: HitTestBehavior.translucent,
                    onPointerDown: (PointerDownEvent event) {
                      if (dismissible && event.buttons == kSecondaryButton) {
                        navigator?.maybePop();
                      }
                    },
                  ),
                ),
                page,
              ],
            ),
    );
  }

  @override
  Curve get barrierCurve =>
      _isModal ? const Interval(0, 0.57, curve: Curves.easeOut) : Curves.ease;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (surface == FluxerDesktopSurface.menu) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    }
    if (!_isModal) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        child: child,
      );
    }
    final CurvedAnimation spring = CurvedAnimation(
      parent: animation,
      curve: FluxerMotionTheme.modalSpringCurve,
      reverseCurve: Curves.easeOut,
    );
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: animation,
        curve: const Interval(0, 0.57, curve: Curves.easeOut),
        reverseCurve: Curves.easeOut,
      ),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.95, end: 1).animate(spring),
        child: child,
      ),
    );
  }
}

Rect? fluxerDesktopPressAnchorOf(
  BuildContext context, {
  required NavigatorState navigator,
}) {
  final Rect? box = fluxerDesktopWidgetRectOf(context, navigator: navigator);
  final Offset? press = fluxerDesktopPressPosition(
    context,
    navigator: navigator,
  );
  final bool boxIsCompact =
      box != null &&
      box.width <= _kAnchorMaxWidth &&
      box.height <= _kAnchorMaxHeight;
  if (press == null) {
    return boxIsCompact ? box : null;
  }
  if (boxIsCompact && box.contains(press)) {
    return box;
  }
  return Rect.fromLTWH(press.dx, press.dy, 0, 0);
}

Rect? fluxerDesktopWidgetRectOf(
  BuildContext anchorContext, {
  required NavigatorState navigator,
}) {
  final RenderObject? anchor = anchorContext.findRenderObject();
  final RenderObject? overlay = navigator.overlay?.context.findRenderObject();
  if (anchor is! RenderBox || overlay is! RenderBox || !anchor.hasSize) {
    return null;
  }
  return anchor.localToGlobal(Offset.zero, ancestor: overlay) & anchor.size;
}

Offset? fluxerDesktopPressPosition(
  BuildContext context, {
  required NavigatorState navigator,
}) {
  final Offset? global = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(inputModalityProvider.notifier).lastPointerDownPosition;
  final RenderObject? overlay = navigator.overlay?.context.findRenderObject();
  if (global == null || overlay is! RenderBox) {
    return null;
  }
  return overlay.globalToLocal(global);
}

void closeFluxerDesktopRoute(
  BuildContext routeContext,
  NavigatorState navigator,
) {
  final ModalRoute<dynamic>? route = ModalRoute.of(routeContext);
  if (route == null || !route.isActive) {
    return;
  }
  if (route.isCurrent) {
    navigator.pop();
  } else {
    navigator.removeRoute(route);
  }
}

Future<T?> pushFluxerDesktopMenu<T>(
  BuildContext context, {
  required Offset position,
  required Widget Function(BuildContext menuContext, VoidCallback close)
  builder,
  Rect? anchorRect,
  FluxerDesktopPlacement placement = FluxerDesktopPlacement.leftStart,
}) {
  final NavigatorState navigator = Navigator.of(context, rootNavigator: true);
  final RenderObject? overlay = navigator.overlay?.context.findRenderObject();
  final RenderBox? box = overlay is RenderBox ? overlay : null;
  Offset toLocal(Offset global) => box?.globalToLocal(global) ?? global;
  final Rect? localAnchor = anchorRect == null
      ? null
      : Rect.fromPoints(
          toLocal(anchorRect.topLeft),
          toLocal(anchorRect.bottomRight),
        );
  final Offset localPosition = toLocal(position);
  return pushFluxerDesktopRoute<T>(
    context,
    navigator: navigator,
    surface: FluxerDesktopSurface.menu,
    builder: (BuildContext menuContext) {
      void close() => closeFluxerDesktopRoute(menuContext, navigator);

      return CustomSingleChildLayout(
        delegate: FluxerDesktopAnchoredLayoutDelegate(
          posture: deviceFoldPostureOf(menuContext),
          position: localAnchor == null ? localPosition : null,
          anchor: localAnchor,
          placement: placement,
          positionGap: kFluxerDesktopMenuPointerOffset,
        ),
        child: builder(menuContext, close),
      );
    },
  );
}

Future<T?> pushFluxerDesktopRoute<T>(
  BuildContext context, {
  required NavigatorState navigator,
  required FluxerDesktopSurface surface,
  required WidgetBuilder builder,
  bool dismissible = true,
  Route<dynamic>? origin,
  Color? barrierTint,
  Duration? duration,
  void Function(FluxerDesktopRoute<T> route)? onCreated,
  String? semanticLabel,
}) {
  final FluxerDesktopRoute<T> route = FluxerDesktopRoute<T>(
    surface: surface,
    semanticLabel: semanticLabel,
    origin: origin,
    dismissible: dismissible,
    barrierTint: barrierTint,
    dismissLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    duration:
        duration ??
        switch (surface) {
          FluxerDesktopSurface.modal => context.motion.modal,
          FluxerDesktopSurface.popout => context.motion.popout,
          FluxerDesktopSurface.menu => Duration.zero,
        },
    reverseDuration: surface == FluxerDesktopSurface.modal
        ? context.motion.normal
        : null,
    capturedThemes: InheritedTheme.capture(
      from: context,
      to: navigator.context,
    ),
    builder: keepOpenerScope(context, builder),
  );
  onCreated?.call(route);
  return navigator.push<T>(route);
}
