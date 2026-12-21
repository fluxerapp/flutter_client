import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/other_account_call_bar.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/account_entries_override.dart';
import '../../../../helpers/fake_account_sessions.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/open_test_device_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

class _VoiceState extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();

  @override
  Future<void> toggleSelfMute() async =>
      state = state.copyWith(selfMute: !state.selfMute);
}

class _Call extends VoiceSession {
  int left = 0;

  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  Future<void> toggleSelfMute() =>
      ref.read(localVoiceStateProvider.notifier).toggleSelfMute();

  @override
  Future<void> leaveVoice({bool endCall = true}) async => left++;
}

class _Sessions extends FakeAccountSessions {
  _Sessions(super.device, this._other);

  final AccountSession _other;

  @override
  List<AccountSession> get loaded => <AccountSession>[_other];

  @override
  AccountSession? sessionFor(String accountId) =>
      accountId == _other.accountId ? _other : null;
}

void main() {
  late _Call call;

  Future<void> pump(WidgetTester tester, {required bool inCall}) async {
    final DeviceDatabase device = openTestDeviceDatabase();
    call = _Call();
    final AccountSession other = AccountSession(
      accountId: 'ben',
      container: ProviderContainer.test(
        overrides: [
          voiceSessionProvider.overrideWith(() => call),
          localVoiceStateProvider.overrideWith(_VoiceState.new),
        ],
      ),
      database: openTestDatabase(),
      navigatorKeys: ShellNavigatorKeys(),
    )..callSince = inCall ? DateTime.now() : null;
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          ...accountEntriesOverrides(<AccountEntry>[
            testAccountEntry('ada', name: 'Ada', current: true),
            testAccountEntry(
              'ben',
              name: 'Ben',
              callSince: inCall ? DateTime.now() : null,
            ),
          ]),
          accountSessionsProvider.overrideWithValue(_Sessions(device, other)),
        ],
        child: const Scaffold(body: OtherAccountCallBar()),
      ),
    );
    await tester.pump();
  }

  testWidgets('stays away while no other account is in a call', (tester) async {
    await pump(tester, inCall: false);
    expect(find.text(testL10n.callOtherAccount('Ben')), findsNothing);
  });

  testWidgets('mutes and leaves the call of the other account', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, inCall: true);
    expect(
      find.bySemanticsLabel(testL10n.callOtherAccount('Ben')),
      findsOneWidget,
    );

    await tester.tap(find.bySemanticsLabel(testL10n.desktopTrayMuteMic));
    await tester.pump();
    expect(
      find.bySemanticsLabel(testL10n.desktopTrayUnmuteMic),
      findsOneWidget,
    );

    await tester.tap(find.bySemanticsLabel(testL10n.callLeaveConfirm));
    await tester.pump();
    expect(call.left, 1);
    handle.dispose();
  });
}
