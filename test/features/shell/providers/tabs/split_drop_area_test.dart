import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/layout.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_drop_provider.dart';

void main() {
  SplitDropArea area({bool rtl = false}) => SplitDropArea()
    ..reader = () =>
        (rect: const Rect.fromLTWH(0, 40, 1072, 600), startInset: 72, rtl: rtl);

  test('the outer quarters of the content are drop zones', () {
    final SplitDropArea drop = area();
    expect(
      drop.sideAt(const Offset(1000, 300), stripBottom: 36),
      SplitSide.right,
    );
    expect(
      drop.sideAt(const Offset(200, 300), stripBottom: 36),
      SplitSide.left,
    );
    expect(drop.sideAt(const Offset(560, 300), stripBottom: 36), isNull);
  });

  test('the community list is not part of the drop area', () {
    expect(area().sideAt(const Offset(40, 300), stripBottom: 36), isNull);
  });

  test('a drag still near the strip does not split', () {
    expect(area().sideAt(const Offset(1000, 45), stripBottom: 36), isNull);
  });

  test('right to left mirrors the sides', () {
    final SplitDropArea drop = area(rtl: true);
    expect(
      drop.sideAt(const Offset(40, 300), stripBottom: 36),
      SplitSide.right,
    );
    expect(
      drop.sideAt(const Offset(800, 300), stripBottom: 36),
      SplitSide.left,
    );
    expect(drop.sideAt(const Offset(1040, 300), stripBottom: 36), isNull);
  });

  test('an unregistered area never splits', () {
    final SplitDropArea drop = SplitDropArea();
    SplitDropBounds? read() => null;
    drop
      ..reader = read
      ..unregister(read);
    expect(drop.sideAt(const Offset(1000, 300), stripBottom: 36), isNull);
  });

  test('each side keeps at least 360 pixels', () {
    expect(SplitViewLayout.rightWidth(0.5, 1000), 500);
    expect(SplitViewLayout.rightWidth(0.2, 1000), 360);
    expect(SplitViewLayout.rightWidth(0.8, 1000), 640);
  });
}
