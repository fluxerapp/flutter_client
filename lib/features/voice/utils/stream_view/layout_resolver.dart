import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/features/voice/domain/stream_call_bar_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_controls_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';

const double _kTabletSide = 600;
const double _kRailWidthMin = 1100;
const double _kRailWidth = 272;
const double _kPhoneRailWidth = 200;
const double _kPhoneChatWidth = 280;
const double _kChatWidth = 320;
const double _kWideChatWidth = 340;
const double _kStripHeight = 150;
const double _kFullCallBarWidth = 760;
const double _kTallStageAspect = 16 / 9;
const double _kStageHeightFactor = 0.75;
const double _kPillHeight = 56;
const double _kTypingHeight = 144;
const double _kTypingStageMin = 80;

bool streamIsTall(double aspect) => aspect < 1;

Rect _contain(Rect stage, double aspect) {
  final double width = math.min(stage.width, stage.height * aspect);
  return Rect.fromCenter(
    center: stage.center,
    width: width,
    height: width / aspect,
  );
}

StreamViewLayout resolveStreamViewLayout({
  required Size size,
  required EdgeInsets insets,
  required double callBarExtent,
  required StreamViewMode mode,
  required StreamViewPanel panel,
  required double streamAspect,
  double keyboardHeight = 0,
  bool chatSupported = true,
  DeviceFoldPosture posture = const DeviceFoldPosture.flat(),
}) {
  if (!chatSupported && panel == StreamViewPanel.chat) {
    return resolveStreamViewLayout(
      size: size,
      insets: insets,
      callBarExtent: callBarExtent,
      mode: mode,
      panel: StreamViewPanel.none,
      streamAspect: streamAspect,
      chatSupported: false,
      posture: posture,
    );
  }
  final double aspect = streamAspect.isFinite && streamAspect > 0
      ? streamAspect
      : _kTallStageAspect;
  final Rect? hinge = posture.hingeBounds;
  if (hinge != null && !hinge.isEmpty) {
    return posture.isTabletop
        ? _tabletop(
            size,
            insets,
            callBarExtent,
            panel,
            aspect,
            hinge,
            isTyping: keyboardHeight > 0,
          )
        : _book(size, insets, callBarExtent, aspect, hinge, chatSupported);
  }
  final bool wide = size.width >= size.height;
  final bool phone = size.shortestSide < _kTabletSide;
  if (mode == StreamViewMode.full || (wide && phone)) {
    return _full(
      size,
      insets,
      mode == StreamViewMode.full
          ? panel
          : panel == StreamViewPanel.none
          ? StreamViewPanel.participants
          : panel,
      aspect,
      phone: phone,
    );
  }
  if (!wide) {
    return _stacked(
      column: Offset.zero & size,
      insets: insets,
      callBarExtent: callBarExtent,
      aspect: aspect,
      chatBelow: panel == StreamViewPanel.chat,
      keyboardHeight: keyboardHeight,
    );
  }
  return panel == StreamViewPanel.chat
      ? _wideWithChat(size, insets, callBarExtent, aspect)
      : size.width >= _kRailWidthMin
      ? _wideWithRail(size, insets, aspect)
      : _wideWithStrip(size, insets, aspect);
}

StreamViewLayout _stacked({
  required Rect column,
  required EdgeInsets insets,
  required double callBarExtent,
  required double aspect,
  double keyboardHeight = 0,
  bool chatBelow = false,
  bool controlsBesideCallBar = false,
  bool canFullscreen = true,
}) {
  const double side = StreamViewLayout.kSide;
  final Rect header = Rect.fromLTWH(
    column.left + insets.left + side,
    column.top + insets.top + StreamViewLayout.kGap,
    math.max(0, column.width - insets.horizontal - side * 2),
    StreamViewLayout.kHeaderHeight,
  );
  final double stageTop = header.bottom + StreamViewLayout.kGap;
  final double stageWidth = math.max(0, column.width - insets.horizontal);
  final double bottom = column.bottom - callBarExtent;
  final double wanted = streamIsTall(aspect)
      ? stageWidth / _kTallStageAspect
      : math.min(stageWidth / aspect, stageWidth * _kStageHeightFactor);
  final double roomy = math.max(
    0,
    math.min(wanted, math.max(0, bottom - stageTop) * _kStageHeightFactor),
  );
  final double stageHeight = chatBelow && keyboardHeight > 0
      ? math.min(
          roomy,
          math.max(
            _kTypingStageMin,
            column.bottom - keyboardHeight - _kTypingHeight - stageTop,
          ),
        )
      : roomy;
  final Rect stage = Rect.fromLTWH(
    column.left + insets.left,
    stageTop,
    stageWidth,
    stageHeight,
  );
  final Rect below = Rect.fromLTRB(
    column.left + insets.left,
    stage.bottom,
    column.right - insets.right,
    chatBelow ? column.bottom : math.max(stage.bottom, bottom),
  );
  return StreamViewLayout(
    stage: stage,
    video: _contain(stage, aspect),
    header: header,
    controls: controlsBesideCallBar ? column : stage.deflate(side),
    controlsPlacement: controlsBesideCallBar
        ? StreamControlsPlacement.besideCallBar
        : StreamControlsPlacement.overVideo,
    callColumn: column,
    callBar: controlsBesideCallBar
        ? StreamCallBarPlacement.start
        : StreamCallBarPlacement.center,
    canFullscreen: canFullscreen,
    participants: chatBelow ? null : below.deflate(side),
    chat: chatBelow ? below : null,
    chatHidesCallBar: chatBelow,
  );
}

StreamViewLayout _full(
  Size size,
  EdgeInsets insets,
  StreamViewPanel panel,
  double aspect, {
  required bool phone,
}) {
  const double side = StreamViewLayout.kSide;
  final bool sidePanelFits = size.width >= size.height;
  final double panelWidth = !sidePanelFits
      ? 0
      : switch (panel) {
          StreamViewPanel.none => 0,
          StreamViewPanel.participants =>
            phone ? _kPhoneRailWidth : _kRailWidth,
          StreamViewPanel.chat => phone ? _kPhoneChatWidth : _kWideChatWidth,
        };
  final bool hasPanel = panelWidth > 0;
  final Rect stage = Rect.fromLTRB(
    0,
    0,
    size.width -
        (hasPanel
            ? panelWidth + insets.right
            : phone
            ? 0
            : insets.right),
    size.height,
  );
  final Rect overlay = Rect.fromLTRB(
    insets.left + side,
    insets.top + side,
    hasPanel ? stage.right - side : size.width - insets.right - side,
    size.height - math.max(insets.bottom, side),
  );
  final Rect panelRect = Rect.fromLTRB(
    stage.right,
    0,
    size.width - insets.right,
    size.height,
  );
  final bool fullBar = stage.width >= _kFullCallBarWidth && !phone;
  return StreamViewLayout(
    stage: stage,
    video: _contain(stage, aspect),
    header: Rect.fromLTWH(
      overlay.left,
      overlay.top,
      math.max(0, overlay.width),
      StreamViewLayout.kHeaderHeight,
    ),
    headerOverVideo: true,
    controls: overlay,
    controlsPlacement: fullBar
        ? StreamControlsPlacement.besideCallBar
        : sidePanelFits
        ? StreamControlsPlacement.overVideo
        : StreamControlsPlacement.stretched,
    callColumn: Rect.fromLTRB(
      insets.left + (phone ? StreamViewLayout.kGap / 2 : side),
      0,
      stage.right,
      size.height,
    ),
    callBar: fullBar
        ? StreamCallBarPlacement.start
        : StreamCallBarPlacement.behindMore,
    canFullscreen: true,
    participants: hasPanel && panel == StreamViewPanel.participants
        ? Rect.fromLTRB(
            panelRect.left + side,
            insets.top + side,
            panelRect.right - side,
            size.height,
          )
        : null,
    participantsInColumn: true,
    chat: hasPanel && panel == StreamViewPanel.chat ? panelRect : null,
  );
}

StreamViewLayout _wideWithRail(Size size, EdgeInsets insets, double aspect) {
  const double side = StreamViewLayout.kSide * 2;
  final double right = size.width - insets.right;
  final Rect column = Rect.fromLTRB(
    insets.left,
    0,
    right - _kRailWidth,
    size.height,
  );
  return StreamViewLayout(
    stage: column,
    video: _contain(column, aspect),
    header: Rect.fromLTWH(
      column.left + side,
      insets.top + StreamViewLayout.kSide,
      column.width - side * 2,
      StreamViewLayout.kHeaderHeight,
    ),
    headerOverVideo: true,
    controls: column,
    controlsPlacement: StreamControlsPlacement.besideCallBar,
    callColumn: Rect.fromLTRB(
      column.left + StreamViewLayout.kSide,
      column.top,
      column.right,
      column.bottom,
    ),
    callBar: StreamCallBarPlacement.start,
    canFullscreen: true,
    participants: Rect.fromLTRB(
      column.right + StreamViewLayout.kSide,
      insets.top + StreamViewLayout.kSide,
      right - StreamViewLayout.kSide,
      size.height,
    ),
    participantsInColumn: true,
  );
}

StreamViewLayout _wideWithStrip(Size size, EdgeInsets insets, double aspect) {
  const double side = StreamViewLayout.kSide;
  final double stripBottom = size.height - math.max(insets.bottom, side);
  final Rect stage = Rect.fromLTRB(
    insets.left,
    0,
    size.width - insets.right,
    math.max(0, stripBottom - _kStripHeight - side),
  );
  return StreamViewLayout(
    stage: stage,
    video: _contain(stage, aspect),
    header: Rect.fromLTWH(
      stage.left + side,
      insets.top + side,
      math.max(0, stage.width - side * 2),
      StreamViewLayout.kHeaderHeight,
    ),
    headerOverVideo: true,
    controls: stage,
    controlsPlacement: StreamControlsPlacement.besideCallBar,
    callColumn: stage,
    callBar: StreamCallBarPlacement.start,
    canFullscreen: true,
    participants: Rect.fromLTRB(
      stage.left + side,
      stage.bottom + side,
      stage.right - side,
      stripBottom,
    ),
  );
}

StreamViewLayout _wideWithChat(
  Size size,
  EdgeInsets insets,
  double callBarExtent,
  double aspect,
) {
  final double chatWidth = size.width >= _kRailWidthMin
      ? _kWideChatWidth
      : _kChatWidth;
  final double right = size.width - insets.right;
  final Rect column = Rect.fromLTRB(0, 0, right - chatWidth, size.height);
  final StreamViewLayout stacked = _stacked(
    column: column,
    insets: insets.copyWith(right: 0),
    callBarExtent: callBarExtent,
    aspect: aspect,
    controlsBesideCallBar: column.width >= _kFullCallBarWidth,
  );
  return _withChat(stacked, Rect.fromLTRB(column.right, 0, right, size.height));
}

StreamViewLayout _book(
  Size size,
  EdgeInsets insets,
  double callBarExtent,
  double aspect,
  Rect hinge,
  bool chatSupported,
) {
  final StreamViewLayout stacked = _stacked(
    column: Rect.fromLTRB(0, 0, hinge.left, size.height),
    insets: insets.copyWith(right: 0),
    callBarExtent: callBarExtent,
    aspect: aspect,
    canFullscreen: false,
  );
  final Rect page = Rect.fromLTRB(
    hinge.right,
    0,
    size.width - insets.right,
    size.height,
  );
  if (chatSupported) {
    return _withChat(stacked, page, isFixed: true);
  }
  return StreamViewLayout(
    stage: stacked.stage,
    video: stacked.video,
    header: stacked.header,
    controls: stacked.controls,
    controlsPlacement: stacked.controlsPlacement,
    callColumn: stacked.callColumn,
    callBar: stacked.callBar,
    canFullscreen: false,
    participants: Rect.fromLTRB(
      page.left + StreamViewLayout.kSide,
      insets.top + StreamViewLayout.kSide,
      page.right - StreamViewLayout.kSide,
      page.bottom - math.max(insets.bottom, StreamViewLayout.kSide),
    ),
  );
}

StreamViewLayout _withChat(
  StreamViewLayout layout,
  Rect chat, {
  bool isFixed = false,
}) {
  return StreamViewLayout(
    stage: layout.stage,
    video: layout.video,
    header: layout.header,
    controls: layout.controls,
    controlsPlacement: layout.controlsPlacement,
    callColumn: layout.callColumn,
    callBar: layout.callBar,
    canFullscreen: layout.canFullscreen,
    participants: layout.participants,
    chat: chat,
    chatIsFixed: isFixed,
  );
}

StreamViewLayout _tabletop(
  Size size,
  EdgeInsets insets,
  double callBarExtent,
  StreamViewPanel panel,
  double aspect,
  Rect hinge, {
  required bool isTyping,
}) {
  const double side = StreamViewLayout.kSide;
  final bool chatBelow = panel == StreamViewPanel.chat;
  final bool overVideo = chatBelow && isTyping;
  final double left = insets.left + side;
  final double right = size.width - insets.right - side;
  final Rect stage = Rect.fromLTRB(
    insets.left,
    insets.top,
    size.width - insets.right,
    math.max(insets.top, hinge.top),
  );
  final Rect header = Rect.fromLTWH(
    left,
    (overVideo ? stage.top : hinge.bottom) + side,
    math.max(0, right - left),
    StreamViewLayout.kHeaderHeight,
  );
  final Rect controls = overVideo
      ? stage.deflate(side)
      : Rect.fromLTWH(
          left,
          header.bottom + StreamViewLayout.kGap,
          math.max(0, right - left),
          _kPillHeight,
        );
  final double top = overVideo ? hinge.bottom : controls.bottom + side;
  final Rect below = Rect.fromLTRB(
    chatBelow ? insets.left : left,
    top,
    chatBelow ? size.width - insets.right : right,
    math.max(top, chatBelow ? size.height : size.height - callBarExtent - side),
  );
  return StreamViewLayout(
    stage: stage,
    video: _contain(stage, aspect),
    header: header,
    headerOverVideo: overVideo,
    controls: controls,
    controlsPlacement: overVideo
        ? StreamControlsPlacement.overVideo
        : StreamControlsPlacement.stretched,
    callColumn: Rect.fromLTRB(0, hinge.bottom, size.width, size.height),
    callBar: StreamCallBarPlacement.center,
    canFullscreen: false,
    participants: chatBelow ? null : below,
    chat: chatBelow ? below : null,
    chatHidesCallBar: chatBelow,
  );
}
