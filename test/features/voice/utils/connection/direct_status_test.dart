import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/connection/direct_status.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../../helpers/test_l10n.dart';

void main() {
  List<String> details(EngineDirect direct) => directStatusDetails(
    testL10n,
    direct,
    displayName: (String userId) => 'name-$userId',
  );

  test('names the path a call takes', () {
    const EngineDirect direct = EngineDirect(
      mode: EngineDirectMode.direct,
      relayed: false,
    );
    expect(
      directStatusLabel(testL10n, direct),
      testL10n.voiceDirectConnectedStatus,
    );
    expect(details(direct), isEmpty);
    expect(
      directStatusLabel(
        testL10n,
        const EngineDirect(mode: EngineDirectMode.mesh, relayed: true),
      ),
      testL10n.voiceDirectRelayStatus,
    );
    expect(
      directStatusLabel(
        testL10n,
        const EngineDirect(mode: EngineDirectMode.mesh),
      ),
      testL10n.voiceDirectHostedStatus,
    );
  });

  test('every reason has its own words', () {
    final Set<String> texts = <String>{
      for (final EngineDirectNotice notice in EngineDirectNotice.values)
        details(
          EngineDirect(mode: EngineDirectMode.hosted, notice: notice),
        ).single,
    };
    expect(texts, hasLength(EngineDirectNotice.values.length - 1));
  });

  test('an ordinary call says nothing about direct connections', () {
    expect(showsDirectStatus(null), isFalse);
    expect(
      showsDirectStatus(const EngineDirect(mode: EngineDirectMode.hosted)),
      isFalse,
    );
    const EngineDirect unsupported = EngineDirect(
      mode: EngineDirectMode.hosted,
      notice: EngineDirectNotice.unsupported,
    );
    expect(showsDirectStatus(unsupported), isFalse);
    expect(
      showsDirectStatus(
        const EngineDirect(
          mode: EngineDirectMode.hosted,
          notice: EngineDirectNotice.unsupported,
          consent: true,
        ),
      ),
      isTrue,
    );
  });

  test('a mesh names who cannot be reached', () {
    const EngineDirect mesh = EngineDirect(
      mode: EngineDirectMode.mesh,
      relayed: false,
      consent: true,
      links: <EngineDirectLink>[
        EngineDirectLink(
          userId: '10',
          sessionId: 'a',
          state: EngineDirectLinkState.unreachable,
        ),
        EngineDirectLink(
          userId: '11',
          sessionId: 'b',
          state: EngineDirectLinkState.up,
        ),
      ],
    );
    expect(isDirectBroken(mesh), isTrue);
    expect(details(mesh), <String>[testL10n.voiceDirectUnreachable('name-10')]);
    const EngineDirect withdrawn = EngineDirect(mode: EngineDirectMode.mesh);
    expect(isDirectBroken(withdrawn), isTrue);
    expect(details(withdrawn), <String>[testL10n.voiceDirectMeshConsentOff]);
  });
}
