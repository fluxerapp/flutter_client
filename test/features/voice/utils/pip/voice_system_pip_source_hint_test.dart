import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/pip/system_pip_source_hint.dart';

void main() {
  const Size view = Size(952, 426.7);

  test('keeps a hint inside the view', () {
    expect(
      voiceSystemPipSourceHint(
        rect: const Rect.fromLTRB(197, 52, 807, 400),
        viewSize: view,
      ),
      const Rect.fromLTRB(197, 52, 807, 400),
    );
  });

  test('snaps a full-height hint inward so it never exceeds the view', () {
    expect(
      voiceSystemPipSourceHint(
        rect: const Rect.fromLTRB(155.2, 0, 849.4, 426.7),
        viewSize: view,
      ),
      const Rect.fromLTRB(156, 0, 849, 426),
    );
  });

  test('drops a hint that extends past the view', () {
    expect(
      voiceSystemPipSourceHint(
        rect: const Rect.fromLTRB(155, 52, 849, 479),
        viewSize: view,
      ),
      isNull,
    );
    expect(
      voiceSystemPipSourceHint(
        rect: const Rect.fromLTRB(-200, 0, 700, 400),
        viewSize: view,
      ),
      isNull,
    );
  });

  test('drops a hint without a rect or view size', () {
    expect(voiceSystemPipSourceHint(rect: null, viewSize: view), isNull);
    expect(
      voiceSystemPipSourceHint(
        rect: const Rect.fromLTRB(0, 0, 10, 10),
        viewSize: null,
      ),
      isNull,
    );
    expect(voiceSystemPipSourceHint(rect: Rect.zero, viewSize: view), isNull);
  });
}
