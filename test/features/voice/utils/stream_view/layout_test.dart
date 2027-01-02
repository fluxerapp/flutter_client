import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/features/voice/domain/stream_call_bar_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_controls_placement.dart';
import 'package:fluxer_app/features/voice/domain/stream_participants_shape.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/layout_resolver.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/participants_grid.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/watch_layout.dart';

const double _wide = 16 / 9;
const double _tall = 390 / 844;

StreamViewLayout _layout(
  Size size, {
  EdgeInsets insets = const EdgeInsets.only(top: 47, bottom: 34),
  StreamViewMode mode = StreamViewMode.beside,
  StreamViewPanel panel = StreamViewPanel.none,
  double aspect = _wide,
  Rect? hinge,
}) {
  return resolveStreamViewLayout(
    size: size,
    insets: insets,
    callBarExtent: 102 + insets.bottom,
    mode: mode,
    panel: panel,
    streamAspect: aspect,
    posture: hinge == null
        ? const DeviceFoldPosture.flat()
        : DeviceFoldPosture(
            kind: hinge.width > hinge.height
                ? FoldPostureKind.tabletop
                : FoldPostureKind.book,
            hingeBounds: hinge,
          ),
  );
}

void _expectSound(StreamViewLayout layout, Size size) {
  final Rect bounds = (Offset.zero & size).inflate(0.5);
  for (final Rect? rect in <Rect?>[
    layout.stage,
    layout.video,
    layout.header,
    layout.controls,
    layout.participants,
    layout.chat,
  ]) {
    if (rect == null) {
      continue;
    }
    expect(rect.width, greaterThan(0));
    expect(rect.height, greaterThan(0));
    expect(bounds.expandToInclude(rect), bounds);
  }
  for (final Rect? pane in <Rect?>[layout.participants, layout.chat]) {
    if (pane != null) {
      expect(pane.deflate(0.5).overlaps(layout.video), isFalse);
    }
  }
  if (layout.participants != null && layout.chat != null) {
    expect(layout.participants!.deflate(0.5).overlaps(layout.chat!), isFalse);
  }
}

void main() {
  const Size phone = Size(390, 844);
  const Size duoClosed = Size(466, 678);
  const Size duoOpen = Size(951, 669);
  const EdgeInsets duoInsets = EdgeInsets.only(right: 84, bottom: 20);
  const EdgeInsets tabletInsets = EdgeInsets.only(top: 24, bottom: 20);

  test('phone portrait puts participants or chat under the stream', () {
    final StreamViewLayout participants = _layout(phone);
    _expectSound(participants, phone);
    expect(participants.video.width, 390);
    expect(
      participants.video.top,
      greaterThanOrEqualTo(participants.header.bottom),
    );
    expect(participants.callBar, StreamCallBarPlacement.center);
    expect(participants.participants!.bottom, lessThanOrEqualTo(844 - 136));

    final StreamViewLayout chat = _layout(phone, panel: StreamViewPanel.chat);
    _expectSound(chat, phone);
    expect(chat.stage, participants.stage);
    expect(chat.participants, isNull);
    expect(chat.chat!.bottom, 844);
    expect(chat.chatHidesCallBar, isTrue);
  });

  test('a tall stream fills a portrait phone in full screen', () {
    final StreamViewLayout layout = _layout(
      phone,
      mode: StreamViewMode.full,
      aspect: _tall,
    );
    _expectSound(layout, phone);
    expect(layout.video.height, closeTo(844, 1));
    expect(layout.controlsPlacement, StreamControlsPlacement.stretched);
    expect(layout.callBar, StreamCallBarPlacement.behindMore);
  });

  test('phone landscape shrinks the stream beside a panel', () {
    const Size size = Size(844, 390);
    const EdgeInsets insets = EdgeInsets.only(left: 47, right: 47, bottom: 21);
    StreamViewLayout full(StreamViewPanel panel) =>
        _layout(size, insets: insets, mode: StreamViewMode.full, panel: panel);
    final StreamViewLayout plain = full(StreamViewPanel.none);
    final StreamViewLayout participants = full(StreamViewPanel.participants);
    final StreamViewLayout chat = full(StreamViewPanel.chat);
    for (final StreamViewLayout layout in <StreamViewLayout>[
      plain,
      participants,
      chat,
    ]) {
      _expectSound(layout, size);
      expect(layout.header.left, greaterThanOrEqualTo(47));
      expect(layout.callBar, StreamCallBarPlacement.behindMore);
    }
    expect(plain.video.height, 390);
    expect(participants.video.width, lessThan(plain.video.width));
    expect(chat.video.width, lessThan(participants.video.width));
    expect(participants.participantsInColumn, isTrue);
  });

  test(
    'a phone turned sideways without full screen still shows participants',
    () {
      final StreamViewLayout layout = _layout(const Size(844, 390));
      expect(layout.participants, isNotNull);
    },
  );

  test('the closed Duo scrolls sideways once participants stop fitting', () {
    final StreamViewLayout layout = _layout(duoClosed);
    _expectSound(layout, duoClosed);
    expect(
      resolveStreamParticipantsGrid(
        area: layout.participants!.size,
        count: 12,
      ).shape,
      StreamParticipantsShape.strip,
    );
  });

  test('the open Duo keeps its side strip clear', () {
    for (final StreamViewPanel panel in StreamViewPanel.values) {
      for (final StreamViewMode mode in <StreamViewMode>[
        StreamViewMode.beside,
        StreamViewMode.full,
      ]) {
        final StreamViewLayout layout = _layout(
          duoOpen,
          insets: duoInsets,
          panel: panel,
          mode: mode,
        );
        _expectSound(layout, duoOpen);
        expect(layout.stage.right, lessThanOrEqualTo(951 - 84));
        expect(layout.header.right, lessThanOrEqualTo(951 - 84));
        expect(layout.chat?.right ?? 0, lessThanOrEqualTo(951 - 84));
      }
    }
    final StreamViewLayout chat = _layout(
      duoOpen,
      insets: duoInsets,
      panel: StreamViewPanel.chat,
    );
    expect(chat.participants, isNotNull);
    expect(chat.chat, isNotNull);
  });

  test('nothing crosses a fold, and full screen is off', () {
    const Size upright = Size(669, 951);
    const Rect across = Rect.fromLTWH(0, 470, 669, 12);
    const Size flip = Size(412, 919);
    const Rect flipAcross = Rect.fromLTWH(0, 460, 412, 1);
    const Rect down = Rect.fromLTWH(470, 0, 12, 669);
    for (final (Size size, Rect hinge, EdgeInsets insets)
        in <(Size, Rect, EdgeInsets)>[
          (upright, across, const EdgeInsets.only(top: 47, bottom: 20)),
          (flip, flipAcross, const EdgeInsets.only(top: 30, bottom: 24)),
          (duoOpen, down, duoInsets),
        ]) {
      for (final StreamViewPanel panel in StreamViewPanel.values) {
        for (final StreamViewMode mode in <StreamViewMode>[
          StreamViewMode.beside,
          StreamViewMode.full,
        ]) {
          final StreamViewLayout layout = _layout(
            size,
            insets: insets,
            hinge: hinge,
            panel: panel,
            mode: mode,
          );
          _expectSound(layout, size);
          expect(layout.canFullscreen, isFalse);
          for (final Rect? rect in <Rect?>[
            layout.stage,
            layout.header,
            layout.controls,
            layout.participants,
            layout.chat,
          ]) {
            expect(rect?.deflate(0.5).overlaps(hinge) ?? false, isFalse);
          }
        }
      }
    }
  });

  test('a book without chat moves the participants to the other page', () {
    final StreamViewLayout layout = resolveStreamViewLayout(
      size: duoOpen,
      insets: duoInsets,
      callBarExtent: 122,
      mode: StreamViewMode.beside,
      panel: StreamViewPanel.chat,
      streamAspect: _wide,
      chatSupported: false,
      posture: const DeviceFoldPosture(
        kind: FoldPostureKind.book,
        hingeBounds: Rect.fromLTWH(470, 0, 12, 669),
      ),
    );
    _expectSound(layout, duoOpen);
    expect(layout.chat, isNull);
    expect(layout.participants!.left, greaterThan(482));
  });

  test('tablets keep controls off a wide stream', () {
    const Size size = Size(1194, 834);
    final StreamViewLayout participants = _layout(size, insets: tabletInsets);
    _expectSound(participants, size);
    expect(
      participants.participants!.left,
      greaterThan(participants.stage.right),
    );
    expect(participants.video.top, greaterThan(participants.header.bottom));
    expect(participants.video.bottom, lessThan(834 - 102));
    final StreamViewLayout chat = _layout(
      size,
      insets: tabletInsets,
      panel: StreamViewPanel.chat,
    );
    _expectSound(chat, size);
    expect(chat.participants, isNotNull);
    expect(chat.controlsPlacement, StreamControlsPlacement.besideCallBar);

    const Size upright = Size(834, 1194);
    _expectSound(_layout(upright, insets: tabletInsets), upright);
  });

  test('every shape of stream stays inside its stage', () {
    for (final Size size in <Size>[phone, duoClosed, duoOpen]) {
      for (final double aspect in <double>[_tall, 1, 4 / 3, 21 / 9, 0]) {
        _expectSound(_layout(size, aspect: aspect), size);
      }
    }
  });

  test('right to left mirrors every part', () {
    final StreamViewLayout layout = _layout(
      duoOpen,
      panel: StreamViewPanel.chat,
    );
    final StreamViewLayout mirrored = layout.mirrored(951);
    expect(mirrored.chat!.left, closeTo(951 - layout.chat!.right, 0.01));
    expect(mirrored.video.width, layout.video.width);
    expect(mirrored.mirrored(951).stage, layout.stage);
  });

  test('participants get the biggest cells that fit', () {
    final StreamParticipantsGrid four = resolveStreamParticipantsGrid(
      area: const Size(366, 340),
      count: 4,
    );
    expect(four.shape, StreamParticipantsShape.grid);
    expect(four.columns, 2);
    final StreamParticipantsGrid many = resolveStreamParticipantsGrid(
      area: const Size(366, 340),
      count: 40,
    );
    expect(many.shape, StreamParticipantsShape.grid);
    expect(many.cell.height, greaterThanOrEqualTo(96));
  });

  test('a side strip the shell already took is not taken twice', () {
    const EdgeInsets strip = EdgeInsets.only(right: 84, bottom: 34);
    expect(
      unclaimedStreamInsets(
        padding: const EdgeInsets.only(bottom: 34),
        viewPadding: strip,
      ),
      const EdgeInsets.only(bottom: 34),
    );
    expect(unclaimedStreamInsets(padding: strip, viewPadding: strip), strip);
  });
}
