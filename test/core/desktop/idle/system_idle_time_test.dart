import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/idle/system_idle_time.dart';

void main() {
  test('reads how long the Mac has been without input', () async {
    final Duration? idle = await readSystemIdleTime();
    expect(idle, isNotNull);
    expect(idle!.isNegative, isFalse);
  }, skip: !Platform.isMacOS);
}
