import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_sheet_motion.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/verified_people.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/copy_code_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_tab.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/verification_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/profile_button.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/verification_code_provider.dart';
import 'package:fluxer_app/features/voice/providers/verified_people_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

const String _code = '10001 10002 10003 10004 10005 10006 10007 10008 10009';

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(isConnected: true);
}

class _People extends VerifiedPeople {
  _People({required this.fails});

  bool fails;

  @override
  VerifiedKeys build() => const <String, List<String>>{};

  @override
  Future<void> verify({
    required String userId,
    required String publicKey,
  }) async {
    if (fails) {
      throw StateError('disk full');
    }
    state = <String, List<String>>{
      userId: <String>[publicKey],
    };
  }
}

void main() {
  late _People people;

  Future<void> pump(
    WidgetTester tester, {
    String? code = _code,
    bool onlyThisCall = false,
    bool fails = false,
    bool touch = false,
    Widget child = const SizedBox(width: 320, child: CallPrivacyTab()),
  }) async {
    people = _People(fails: fails);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          inputModalityOverride(touch: touch),
          voiceSessionProvider.overrideWith(_Session.new),
          verifiedPeopleProvider.overrideWith(() => people),
          callPrivacyProvider.overrideWith(
            (Ref ref) => CallPrivacy(
              onlyThisCall: onlyThisCall,
              people: <PersonPrivacy>[
                PersonPrivacy(
                  connectionId: 'phone',
                  userId: '10',
                  publicKey: 'key',
                  isVerified: ref
                      .watch(verifiedPeopleProvider)
                      .isVerified('10', 'key'),
                ),
              ],
            ),
          ),
          verificationCodeProvider(
            userId: '10',
            connectionId: 'phone',
          ).overrideWith((_) => Future<String?>.value(code)),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQueryData.fromView(
              View.of(context),
            ).copyWith(disableAnimations: true),
            child: Scaffold(body: Center(child: child)),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Finder button(String label) => find.byWidgetPredicate(
    (Widget widget) => widget is FluxerButton && widget.label == label,
  );

  bool isEnabled(WidgetTester tester, String label) {
    final FluxerButton widget = tester.widget(button(label));
    return widget.onPressed != null || widget.onPressedAsync != null;
  }

  Future<void> open(WidgetTester tester) async {
    await tester.tap(find.text(testL10n.voiceVerifyAction));
    await tester.pumpAndSettle();
  }

  testWidgets('comparing the code marks a person as verified', (
    WidgetTester tester,
  ) async {
    await pump(tester);
    expect(find.text(testL10n.voicePrivacyPeople), findsOneWidget);
    await open(tester);
    expect(find.text(testL10n.voiceVerifyEncryption), findsOneWidget);
    expect(
      find.text(testL10n.voiceVerifyCompare(testL10n.voicePrivacyCallMember)),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(_code.split(' ').join(', ')), findsOneWidget);
    expect(find.text(testL10n.voiceVerifyRotationNote), findsOneWidget);
    await tester.tap(button(testL10n.voiceVerifyMark));
    await tester.pumpAndSettle();
    expect(people.state, isNotEmpty);
    expect(isEnabled(tester, testL10n.voiceVerified), isFalse);
    expect(find.semantics.byLabel(testL10n.voiceVerifyMark), findsNothing);
    await tester.tap(find.bySemanticsLabel(testL10n.uiClose));
    await tester.pumpAndSettle();
    expect(find.semantics.byLabel(testL10n.voiceVerifyAction), findsNothing);
    expect(
      find.semantics.byLabel(
        '${testL10n.voicePrivacyCallMember}\n${testL10n.voiceVerified}',
      ),
      findsOne,
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('waits for the code before anyone can be verified', (
    WidgetTester tester,
  ) async {
    await pump(tester, code: null);
    await open(tester);
    expect(find.text(testL10n.voicePrivacySettingUp), findsNWidgets(2));
    expect(isEnabled(tester, testL10n.voiceVerifyMark), isFalse);
    expect(find.bySemanticsLabel(testL10n.voicePrivacyCopyCode), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says when saving fails and lets you try again', (
    WidgetTester tester,
  ) async {
    await pump(tester, fails: true);
    await open(tester);
    await tester.tap(button(testL10n.voiceVerifyMark));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceVerifyFailed), findsOneWidget);
    people.fails = false;
    await tester.tap(button(testL10n.voiceVerifyMark));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceVerifyFailed), findsNothing);
    expect(people.state, isNotEmpty);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('says when a verification only holds for this call', (
    WidgetTester tester,
  ) async {
    await pump(tester, onlyThisCall: true);
    await open(tester);
    expect(find.text(testL10n.voiceVerifyRotationNote), findsOneWidget);
    await tester.tap(button(testL10n.voiceVerifyMark));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceVerifyOnlyThisCall), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('fits a phone with large text', (WidgetTester tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 640);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pump(tester, touch: true);
    await open(tester);
    expect(
      ModalRoute.of(tester.element(find.text(testL10n.voiceVerifyMark))),
      isA<FluxerSheetRoute<dynamic>>(),
    );
    final Rect copy = tester.getRect(
      find.descendant(
        of: find.byType(CopyCodeButton),
        matching: find.byType(PhosphorIcon),
      ),
    );
    for (final String group in _code.split(' ')) {
      expect(tester.getRect(find.text(group)).overlaps(copy), isFalse);
    }
    expect(tester.takeException(), isNull);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a profile offers it for someone in the call', (
    WidgetTester tester,
  ) async {
    int closed = 0;
    await pump(
      tester,
      child: Column(
        children: <Widget>[
          VerifyEncryptionProfileButton(
            userId: '10',
            displayName: 'Robin',
            onOpen: () => closed++,
          ),
          VerifyEncryptionProfileButton(
            userId: '11',
            displayName: 'Sam',
            onOpen: () {},
          ),
        ],
      ),
    );
    await tester.tap(find.text(testL10n.voiceVerifyEncryption));
    await tester.pumpAndSettle();
    expect(closed, 1);
    expect(find.text(testL10n.voiceVerifyCompare('Robin')), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the menu offers it for the device that was opened', (
    WidgetTester tester,
  ) async {
    int closed = 0;
    late List<Widget?> items;
    await pump(
      tester,
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, _) {
          items = <Widget?>[
            for (final String connectionId in <String>['phone', 'laptop'])
              voiceVerificationItem(
                testL10n,
                ref,
                hostContext: context,
                close: () => closed++,
                userId: '10',
                connectionId: connectionId,
                displayName: 'Robin',
              ),
          ];
          return const SizedBox.shrink();
        },
      ),
    );
    expect(items.last, isNull);
    unawaited(
      Future<void>.sync(() => (items.first! as FluxerMenuItem).onPressed!()),
    );
    await tester.pumpAndSettle();
    expect(closed, 1);
    expect(find.text(testL10n.voiceVerifyCompare('Robin')), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });
}
