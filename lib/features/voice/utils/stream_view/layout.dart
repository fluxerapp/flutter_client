import 'dart:ui' show Rect;

import 'package:fluxer_app/features/voice/domain/stream_call_bar_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_controls_placement.dart';

class StreamViewLayout {
  const StreamViewLayout({
    required this.stage,
    required this.video,
    required this.header,
    required this.controls,
    required this.controlsPlacement,
    required this.callColumn,
    required this.callBar,
    required this.canFullscreen,
    this.participants,
    this.participantsInColumn = false,
    this.chat,
    this.chatHidesCallBar = false,
    this.chatIsFixed = false,
    this.headerOverVideo = false,
  });

  final Rect stage;
  final Rect video;
  final Rect header;
  final bool headerOverVideo;
  final Rect controls;
  final StreamControlsPlacement controlsPlacement;
  final Rect callColumn;
  final StreamCallBarPlacement callBar;
  final bool canFullscreen;
  final Rect? participants;
  final bool participantsInColumn;
  final Rect? chat;
  final bool chatHidesCallBar;
  final bool chatIsFixed;

  static const double kCallBarHeight = 102;

  bool get callBarFollowsControls =>
      callBar == StreamCallBarPlacement.start &&
      video.bottom > callColumn.bottom - kCallBarHeight;

  static const double kHeaderHeight = 48;
  static const double kSide = 12;
  static const double kGap = 8;

  StreamViewLayout mirrored(double width) {
    Rect flip(Rect rect) => Rect.fromLTRB(
      width - rect.right,
      rect.top,
      width - rect.left,
      rect.bottom,
    );
    return StreamViewLayout(
      stage: flip(stage),
      video: flip(video),
      header: flip(header),
      headerOverVideo: headerOverVideo,
      controls: flip(controls),
      controlsPlacement: controlsPlacement,
      callColumn: flip(callColumn),
      callBar: callBar,
      canFullscreen: canFullscreen,
      participants: participants == null ? null : flip(participants!),
      participantsInColumn: participantsInColumn,
      chat: chat == null ? null : flip(chat!),
      chatHidesCallBar: chatHidesCallBar,
      chatIsFixed: chatIsFixed,
    );
  }
}
