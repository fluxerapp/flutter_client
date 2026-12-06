import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

typedef FluxerHoverPopoutBuilder =
    Widget Function(BuildContext context, VoidCallback hide);

class FluxerHoverPopout extends StatefulWidget {
  const FluxerHoverPopout({
    required this.child,
    required this.popoutBuilder,
    required this.targetAnchor,
    required this.followerAnchor,
    this.offset = Offset.zero,
    this.enabled = true,
    this.forceOpen = false,
    this.openDelay = Duration.zero,
    this.closeDelay = const Duration(milliseconds: 200),
    super.key,
  });

  final Widget child;
  final FluxerHoverPopoutBuilder popoutBuilder;
  final Alignment targetAnchor;
  final Alignment followerAnchor;
  final Offset offset;
  final bool enabled;
  final bool forceOpen;
  final Duration openDelay;
  final Duration closeDelay;

  @override
  State<FluxerHoverPopout> createState() => _FluxerHoverPopoutState();
}

class _FluxerHoverPopoutState extends State<FluxerHoverPopout> {
  final OverlayPortalController _portal = OverlayPortalController();
  final LayerLink _link = LayerLink();
  Timer? _timer;
  bool _overTarget = false;
  bool _overPopout = false;
  bool _pinned = false;

  bool get _wanted =>
      widget.enabled &&
      (widget.forceOpen || _overTarget || _overPopout || _pinned);

  void _togglePinned() {
    setState(() => _pinned = !_pinned);
    _sync(immediate: true);
  }

  @override
  void didUpdateWidget(covariant FluxerHoverPopout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enabled != widget.enabled ||
        oldWidget.forceOpen != widget.forceOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _sync(immediate: widget.forceOpen || !widget.enabled);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _sync({bool immediate = false}) {
    _timer?.cancel();
    final bool wanted = _wanted;
    if (wanted == _portal.isShowing) {
      return;
    }
    void apply() {
      if (!mounted) {
        return;
      }
      if (_wanted) {
        _portal.show();
      } else {
        _portal.hide();
      }
    }

    if (immediate) {
      apply();
      return;
    }
    _timer = Timer(wanted ? widget.openDelay : widget.closeDelay, apply);
  }

  void _hide() {
    _timer?.cancel();
    _overTarget = false;
    _overPopout = false;
    _pinned = false;
    _portal.hide();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: MouseRegion(
        onEnter: (_) {
          _overTarget = true;
          _sync();
        },
        onExit: (_) {
          _overTarget = false;
          _sync();
        },
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (BuildContext overlayContext) => Positioned(
            left: 0,
            top: 0,
            child: CompositedTransformFollower(
              link: _link,
              targetAnchor: widget.targetAnchor,
              followerAnchor: widget.followerAnchor,
              offset: widget.offset,
              child: MouseRegion(
                onEnter: (_) {
                  _overPopout = true;
                  _sync();
                },
                onExit: (_) {
                  _overPopout = false;
                  _sync();
                },
                child: widget.popoutBuilder(overlayContext, _hide),
              ),
            ),
          ),
          child: MergeSemantics(
            child: Semantics(
              customSemanticsActions: widget.enabled
                  ? <CustomSemanticsAction, VoidCallback>{
                      CustomSemanticsAction(
                        label: FluxerLocalizations.of(
                          context,
                        ).uiA11yShowDetails,
                      ): _togglePinned,
                    }
                  : null,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
