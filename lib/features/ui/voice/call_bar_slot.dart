import 'dart:math' as math;

import 'package:flutter/semantics.dart' show OrdinalSortKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stream_call_bar_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_state.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/watch_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceCallBarSlot extends ConsumerWidget {
  const VoiceCallBarSlot({
    required this.size,
    required this.streamMode,
    required this.persistent,
    required this.builder,
    super.key,
  });

  final Size size;
  final StreamViewMode streamMode;
  final bool persistent;
  final Widget Function(Size area, {required bool atStart}) builder;

  static const double _kStartWidth = 420;
  static const double _kAboveControls = 64;

  bool? _isShown(StreamViewLayout? layout) {
    if (layout == null) {
      return persistent ? true : null;
    }
    if (layout.chatHidesCallBar) {
      return false;
    }
    return switch (layout.callBar) {
      StreamCallBarPlacement.center => true,
      StreamCallBarPlacement.start =>
        streamMode == StreamViewMode.full || layout.callBarFollowsControls
            ? null
            : true,
      StreamCallBarPlacement.behindMore => null,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StreamViewLayout? layout = streamMode == StreamViewMode.call
        ? null
        : watchStreamViewLayout(context, ref, size: size, mode: streamMode);
    final Rect column = layout?.callColumn ?? Offset.zero & size;
    final StreamCallBarPlacement placement =
        layout?.callBar ?? StreamCallBarPlacement.center;
    final bool atStart = placement != StreamCallBarPlacement.center;
    final double width = atStart
        ? math.min(column.width, _kStartWidth)
        : column.width;
    final double bottom =
        size.height -
        column.bottom +
        (placement == StreamCallBarPlacement.behindMore
            ? _kAboveControls + MediaQuery.viewPaddingOf(context).bottom
            : 0);
    return PositionedDirectional(
      start: Directionality.of(context) == TextDirection.rtl
          ? size.width - column.right
          : column.left,
      width: width,
      bottom: bottom,
      child: _SlidingBar(
        shown: _isShown(layout),
        opensOnDemand: placement == StreamCallBarPlacement.behindMore,
        child: Semantics(
          container: true,
          sortKey: const OrdinalSortKey(0),
          child: _BarInsets(
            atStart: atStart,
            aboveEdge: bottom > 0,
            belowHeader: layout == null,
            child: builder(Size(width, size.height - bottom), atStart: atStart),
          ),
        ),
      ),
    );
  }
}

class _SlidingBar extends ConsumerWidget {
  const _SlidingBar({
    required this.shown,
    required this.opensOnDemand,
    required this.child,
  });

  final bool? shown;
  final bool opensOnDemand;
  final Widget child;

  static const Offset _kHidden = Offset(0, 1.2);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<bool>(
      voiceCallOverlayProvider.select(
        (VoiceCallOverlayState state) => state.showsOverlay,
      ),
      (_, bool shown) {
        if (!shown) {
          ref.read(streamViewProvider.notifier).hideCallBar();
        }
      },
    );
    final bool visible =
        shown ??
        (ref.watch(
              voiceCallOverlayProvider.select(
                (VoiceCallOverlayState state) => state.showsOverlay,
              ),
            ) &&
            (!opensOnDemand ||
                ref.watch(
                  streamViewProvider.select(
                    (StreamViewState state) => state.callBarOpen,
                  ),
                )));
    return AnimatedSlide(
      duration: context.motion.slow,
      curve: context.motion.pushCurve,
      offset: visible ? Offset.zero : _kHidden,
      child: AnimatedOpacity(
        duration: context.motion.panel,
        opacity: visible ? 1 : 0,
        child: IgnorePointer(
          ignoring: !visible,
          child: ExcludeSemantics(
            excluding: !visible,
            child: RepaintBoundary(child: child),
          ),
        ),
      ),
    );
  }
}

class _BarInsets extends StatelessWidget {
  const _BarInsets({
    required this.atStart,
    required this.aboveEdge,
    required this.belowHeader,
    required this.child,
  });

  final bool atStart;
  final bool aboveEdge;
  final bool belowHeader;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(
          top: belowHeader ? null : media.viewPadding.top,
          left: atStart ? 0 : null,
          right: atStart ? 0 : null,
          bottom: aboveEdge ? 0 : null,
        ),
        viewPadding: media.viewPadding.copyWith(
          left: atStart ? 0 : null,
          right: atStart ? 0 : null,
          bottom: aboveEdge ? 0 : null,
        ),
      ),
      child: child,
    );
  }
}
