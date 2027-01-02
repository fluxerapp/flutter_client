import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/voice/controls_scrim.dart';
import 'package:fluxer_app/features/ui/voice/overlay_fade.dart';
import 'package:fluxer_app/features/voice/domain/stream_call_bar_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_controls_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/glide.dart';
import 'package:fluxer_app/features/voice/providers/stream_view_provider.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamControlLayer extends ConsumerWidget {
  const VoiceStreamControlLayer({
    required this.layout,
    required this.mode,
    required this.size,
    required this.channelId,
    required this.streamKey,
    required this.header,
    required this.onToggleFullscreen,
    super.key,
  });

  final StreamViewLayout layout;
  final StreamViewMode mode;
  final Size size;
  final String channelId;
  final String? streamKey;
  final Widget header;
  final VoidCallback? onToggleFullscreen;

  static const double _kVolumeOpenWidth = 700;
  static const double _kTravel = 8;
  static const double _kScrimTop = 96;
  static const double _kScrimBottom = 120;
  static const double _kBarRowHeight = 70;
  static const double _kBarRowBottom = 10;
  static const double _kBarRowEnd = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool full = mode == StreamViewMode.full;
    final bool stretched =
        !full && layout.controlsPlacement == StreamControlsPlacement.stretched;
    final bool besideBar =
        layout.controlsPlacement == StreamControlsPlacement.besideCallBar;
    final bool behindMore = layout.callBar == StreamCallBarPlacement.behindMore;
    final Widget controls = VoiceStreamControls(
      channelId: channelId,
      streamKey: streamKey,
      isFullscreen: full,
      showsParticipantsButton:
          full && size.width >= size.height && layout.canFullscreen,
      stretches: stretched,
      showsChatButton: !layout.chatIsFixed,
      keepsVolumeOpen: layout.controls.width >= _kVolumeOpenWidth,
      onToggleFullscreen: onToggleFullscreen,
    );
    final Widget? callPill = behindMore || layout.chatHidesCallBar
        ? VoiceStreamCallPill(
            onMore: behindMore
                ? () => ref.read(streamViewProvider.notifier).toggleCallBar()
                : null,
          )
        : null;
    final Rect row = besideBar ? _besideCallBar(context) : layout.controls;
    return Stack(
      children: <Widget>[
        if (full)
          Positioned.fromRect(
            rect: layout.stage,
            child: const VoiceControlsScrim(
              topHeight: _kScrimTop,
              bottomHeight: _kScrimBottom,
            ),
          ),
        Positioned.fromRect(
          rect: layout.header,
          child: VoiceOverlayFade(
            followsOverlay: full || layout.header.overlaps(layout.video),
            travel: -_kTravel,
            child: header,
          ),
        ),
        Positioned.fromRect(
          rect: row,
          child: stretched
              ? Row(
                  spacing: StreamViewLayout.kGap,
                  children: <Widget>[
                    ?callPill,
                    Expanded(child: controls),
                  ],
                )
              : VoiceOverlayFade(
                  followsOverlay:
                      full || !besideBar || layout.callBarFollowsControls,
                  travel: _kTravel,
                  child: _BottomRow(
                    rect: row,
                    space: size,
                    start: callPill,
                    end: controls,
                  ),
                ),
        ),
      ],
    );
  }

  Rect _besideCallBar(BuildContext context) {
    final Rect column = layout.callColumn;
    final double inset = math.max(
      StreamViewLayout.kSide,
      column.bottom >= size.height
          ? MediaQuery.viewPaddingOf(context).bottom
          : 0,
    );
    final double bottom = column.bottom - inset - _kBarRowBottom;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return Rect.fromLTRB(
      column.left + (rtl ? _kBarRowEnd : 0),
      bottom - _kBarRowHeight,
      column.right - (rtl ? 0 : _kBarRowEnd),
      bottom,
    );
  }
}

class _BottomRow extends StatelessWidget {
  const _BottomRow({
    required this.rect,
    required this.space,
    required this.start,
    required this.end,
  });

  final Rect rect;
  final Size space;
  final Widget? start;
  final Widget end;

  static const double _kNarrowWidth = 400;
  static const double _kNarrowGap = 6;
  static const double _kGap = 12;

  @override
  Widget build(BuildContext context) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final Widget? start = this.start;
    final Widget end = VoiceStreamGlide(
      anchor: rtl ? rect.bottomLeft : rect.bottomRight,
      space: space,
      child: this.end,
    );
    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: start == null
          ? end
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: rect.width < _kNarrowWidth ? _kNarrowGap : _kGap,
              children: <Widget>[
                VoiceStreamGlide(
                  anchor: rtl ? rect.bottomRight : rect.bottomLeft,
                  space: space,
                  child: start,
                ),
                Flexible(child: end),
              ],
            ),
    );
  }
}
