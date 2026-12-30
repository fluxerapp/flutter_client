import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/connection/ping_scale.dart';

void main() {
  test('the graph leaves room above the highest ping', () {
    expect(pingScale(<int>[20, 40]), 100);
    expect(pingScale(<int>[86]), 100);
    expect(pingScale(<int>[90]), 150);
    expect(pingScale(<int>[900]), 1500);
    expect(pingScale(<int>[6000]), 7000);
  });
}
