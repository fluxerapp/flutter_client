import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/age_blocked_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/flow_content.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/forgot_password_screen.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/flow.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/login_form.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/register_screen.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sso_button.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/bidi_isolate.dart';

import '../../../../../helpers/fake_email_sign_in_repository.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/open_test_device_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../../../helpers/well_known_fixture.dart';

const String _email = 'anna@example.com';

InstanceConfigSnapshot _instance({
  bool identifierFirst = true,
  bool instantAccounts = false,
  String? tagStyle,
}) => InstanceConfigSnapshot(
  apiBaseUrl: 'https://chat.example/api',
  gatewayUrl: 'wss://chat.example/gateway',
  displayDomain: 'chat.example',
  wellKnown: wellKnownFixture(
    media: 'https://chat.example/media',
    staticCdn: 'https://chat.example/static',
    tagStyle: tagStyle,
    identifierFirst: identifierFirst,
    emailCodes: identifierFirst,
    instantAccounts: instantAccounts,
  ),
);

void main() {
  late FakeEmailSignInRepository repository;

  setUp(() => repository = FakeEmailSignInRepository());

  Future<ProviderContainer> pumpFlow(
    WidgetTester tester, {
    InstanceConfigSnapshot? instance,
    bool ssoEnforced = false,
  }) async {
    final InstanceConfigSnapshot snapshot = instance ?? _instance();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authRepositoryProvider.overrideWithValue(repository),
          authInstanceSnapshotProvider.overrideWith((ref) => snapshot),
          isAuthInstanceSsoEnforcedProvider.overrideWithValue(ssoEnforced),
          authInstanceLegalSnapshotProvider.overrideWith((ref) => snapshot),
        ],
        child: const Scaffold(
          body: SingleChildScrollView(child: AuthFlowContent()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(AuthFlowContent)),
    );
  }

  Future<void> submitEmail(WidgetTester tester) async {
    await tester.enterText(find.byType(TextFormField), _email);
    await tester.pump();
    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();
  }

  FocusNode focusOf(WidgetTester tester, int index) => tester
      .widget<EditableText>(
        find.descendant(
          of: find.byType(TextFormField).at(index),
          matching: find.byType(EditableText),
        ),
      )
      .focusNode;

  bool enabled(WidgetTester tester, String label) =>
      tester
          .widget<FluxerButton>(find.widgetWithText(FluxerButton, label))
          .onPressed !=
      null;

  bool quietEnabled(WidgetTester tester, String label) =>
      tester
          .widget<FluxerTextButton>(
            find.widgetWithText(FluxerTextButton, label),
          )
          .onPressed !=
      null;

  testWidgets('older instances keep the password form', (tester) async {
    await pumpFlow(tester, instance: _instance(identifierFirst: false));

    expect(find.byType(LoginForm), findsOneWidget);
    expect(find.byType(IdentifierSignInFlow), findsNothing);
  });

  testWidgets('asks for the email first', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpFlow(tester);

    expect(find.byType(TextFormField), findsOneWidget);
    expect(
      tester.getSemantics(find.text(testL10n.signInOrCreateHeading)),
      isSemantics(isHeader: true),
    );
    expect(enabled(tester, testL10n.continueAction), isFalse);

    await tester.enterText(find.byType(TextFormField), 'anna');
    await tester.pump();
    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.emailInvalid), findsOneWidget);
    expect(focusOf(tester, 0).hasFocus, isTrue);

    await tester.enterText(find.byType(TextFormField), _email);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.emailInvalid), findsNothing);
    semantics.dispose();
  });

  testWidgets('signs in as soon as the code is complete', (tester) async {
    await pumpFlow(tester);
    await submitEmail(tester);

    expect(find.text(testL10n.ipAuthCheckEmail), findsOneWidget);
    expect(
      find.text(testL10n.signInCodeSentTo(isolateBidi(_email))),
      findsOneWidget,
    );
    expect(focusOf(tester, 0).hasFocus, isTrue);
    expect(enabled(tester, testL10n.logIn), isFalse);

    repository.verifyFailure = const AuthFailure('Wrong code');
    await tester.enterText(find.byType(TextFormField), '123456');
    await tester.pumpAndSettle();

    expect(repository.verified.single.code, '123456');
    expect(find.text('Wrong code'), findsOneWidget);
    expect(focusOf(tester, 0).hasFocus, isTrue);
    expect(
      tester
          .widget<TextFormField>(find.byType(TextFormField))
          .controller!
          .selection,
      const TextSelection(baseOffset: 0, extentOffset: 6),
    );
    expect(enabled(tester, testL10n.logIn), isTrue);
  });

  testWidgets('counts down before another code can be sent', (tester) async {
    final DateTime start = clock.now();
    repository.resendAvailableAt = start.add(const Duration(seconds: 30));
    await pumpFlow(tester);
    await submitEmail(tester);

    final Finder waiting = find.textContaining(
      RegExp(testL10n.signInCodeResendIn(0).replaceFirst('0', '(29|30)')),
    );
    expect(waiting, findsOneWidget);
    expect(find.text(testL10n.sudoEmailCodeResend), findsNothing);

    await tester.pump(const Duration(seconds: 31));
    expect(quietEnabled(tester, testL10n.sudoEmailCodeResend), isTrue);

    await tester.enterText(find.byType(TextFormField), '12');
    await tester.tap(find.text(testL10n.sudoEmailCodeResend));
    await tester.pumpAndSettle();

    expect(repository.sentTickets, hasLength(2));
    expect(find.text(testL10n.signInCodeResent), findsOneWidget);
    expect(
      tester.widget<TextFormField>(find.byType(TextFormField)).controller!.text,
      isEmpty,
    );
  });

  testWidgets('a password account signs in with its password', (tester) async {
    repository.account = const IdentifiedAccount(ticket: 't', exists: true);
    await pumpFlow(tester);
    await submitEmail(tester);

    expect(find.text(testL10n.signInPasswordHeading), findsOneWidget);
    expect(find.text(isolateBidi(_email)), findsOneWidget);
    expect(focusOf(tester, 0).hasFocus, isTrue);

    await tester.enterText(find.byType(TextFormField), 'secret');
    await tester.pump();
    await tester.tap(find.text(testL10n.logIn));
    await tester.pumpAndSettle();
    expect(repository.logins.single.email, _email);
    expect(find.text(testL10n.errorInvalidEmailOrPassword), findsOneWidget);

    await tester.tap(find.text(testL10n.forgotPassword));
    await tester.pumpAndSettle();
    expect(find.byType(ForgotPasswordScreen), findsOneWidget);
    expect(find.text(_email), findsOneWidget);
    expect(find.text(testL10n.errorInvalidEmailOrPassword), findsNothing);
  });

  testWidgets('a different email starts over with the address kept', (
    tester,
  ) async {
    await pumpFlow(tester);
    await submitEmail(tester);
    await tester.tap(find.text(testL10n.signInUseDifferentEmail));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.signInOrCreateHeading), findsOneWidget);
    expect(find.text(_email), findsOneWidget);
  });

  testWidgets('a new address picks a name and then confirms the code', (
    tester,
  ) async {
    repository
      ..signUp = true
      ..suggestions = const <String>['anna_b'];
    await pumpFlow(tester);
    await submitEmail(tester);

    expect(find.text(testL10n.signUpProfileHeading), findsOneWidget);
    expect(
      find.text(testL10n.signUpCodeNote(isolateBidi(_email))),
      findsOneWidget,
    );
    expect(
      find.text(
        testL10n.signUpUsernameTagHint(
          isolateBidi('${testL10n.signUpUsernameSample}#1234'),
        ),
      ),
      findsOneWidget,
    );
    expect(enabled(tester, testL10n.continueAction), isFalse);

    await tester.enterText(find.byType(TextFormField).first, 'Anna');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text('anna_b'), findsOneWidget);
    expect(
      find.text(testL10n.signUpUsernameTagHint(isolateBidi('anna_b#1234'))),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextFormField).last, 'an na');
    await tester.pump();
    expect(find.text(testL10n.applicationsUsernameInvalid), findsOneWidget);
    expect(enabled(tester, testL10n.continueAction), isFalse);

    await tester.enterText(find.byType(TextFormField).last, 'anna');
    await tester.pump();
    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.signInCreateAccountHeading), findsOneWidget);
    expect(find.text(testL10n.signUpBuiltInRulesNotice), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '123456');
    await tester.pump();
    expect(repository.verified, isEmpty);

    await tester.tap(find.text(testL10n.registerSubmit));
    await tester.pumpAndSettle();
    expect(repository.verified.single.profile.displayName, 'Anna');
    expect(repository.verified.single.profile.username, 'anna');
    expect(find.text(testL10n.registerPendingApproval), findsOneWidget);
  });

  testWidgets('a taken username cannot be picked where they are unique', (
    tester,
  ) async {
    repository
      ..signUp = true
      ..usernameAvailable = false;
    await pumpFlow(tester, instance: _instance(tagStyle: 'none'));
    await submitEmail(tester);
    expect(find.text(testL10n.signUpUsernameUniqueHint), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Anna');
    await tester.enterText(find.byType(TextFormField).last, 'anna');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.registerUsernameTaken), findsOneWidget);
    expect(enabled(tester, testL10n.continueAction), isFalse);
  });

  testWidgets('a rejected username returns to the profile with focus', (
    tester,
  ) async {
    repository
      ..signUp = true
      ..verifyFailure = const AuthFailure(
        'Invalid form body.',
        fieldErrors: <String, String>{'username': 'Not this one'},
      );
    await pumpFlow(tester);
    await submitEmail(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Anna');
    await tester.enterText(find.byType(TextFormField).last, 'anna');
    await tester.pump();
    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '123456');
    await tester.pump();
    await tester.tap(find.text(testL10n.registerSubmit));
    await tester.pumpAndSettle();

    expect(find.text('Not this one'), findsOneWidget);
    expect(find.text('Anna'), findsOneWidget);
    expect(focusOf(tester, 1).hasFocus, isTrue);

    await tester.enterText(find.byType(TextFormField).last, 'anna2');
    await tester.pump();
    expect(find.text('Not this one'), findsNothing);
    expect(enabled(tester, testL10n.continueAction), isTrue);

    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();
    expect(find.text('123456'), findsOneWidget);
    expect(enabled(tester, testL10n.registerSubmit), isTrue);
  });

  testWidgets('password sign-up opens with the address filled in', (
    tester,
  ) async {
    repository.account = const IdentifiedAccount(
      ticket: 't',
      exists: false,
      requiresPassword: true,
    );
    await pumpFlow(tester);
    await submitEmail(tester);

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.text(_email), findsOneWidget);
  });

  testWidgets('an outage offers the status page instead of a field error', (
    tester,
  ) async {
    final ProviderContainer container = await pumpFlow(tester);
    await submitEmail(tester);
    repository.verifyFailure = const AuthFailure(
      'Unavailable',
      kind: AuthFailureKind.serviceUnavailable,
    );
    await tester.enterText(find.byType(TextFormField), '123456');
    await tester.pumpAndSettle();

    expect(find.text(testL10n.errorServiceUnavailable), findsOneWidget);
    expect(container.read(loginViewModelProvider).fieldErrors, isEmpty);
  });

  testWidgets('steps meet the tap target and label guidelines', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpFlow(tester);
    await submitEmail(tester);

    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    semantics.dispose();
  });

  testWidgets('hides sign-up without an email where it is off', (tester) async {
    await pumpFlow(tester);
    expect(find.text(testL10n.signInWithoutEmail), findsNothing);
  });

  testWidgets('creates an account from a name alone', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpFlow(tester, instance: _instance(instantAccounts: true));
    await tester.tap(find.text(testL10n.signInWithoutEmail));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.signUpNameHeading), findsOneWidget);
    expect(find.text(testL10n.signUpBuiltInRulesNotice), findsOneWidget);
    expect(focusOf(tester, 0).hasFocus, isTrue);
    expect(enabled(tester, testL10n.registerSubmit), isFalse);
    expect(
      tester.getSemantics(find.text(testL10n.registerSubmit)),
      isSemantics(
        isButton: true,
        hint: testL10n.missingFieldsTooltip(testL10n.displayNameLabel),
      ),
    );
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));

    repository.createFailure = const AuthFailure('Too many accounts.');
    await tester.enterText(find.byType(TextFormField), 'Anna');
    await tester.pump();
    await tester.tap(find.text(testL10n.registerSubmit));
    await tester.pumpAndSettle();
    expect(find.text('Too many accounts.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Anna B');
    await tester.pumpAndSettle();
    expect(find.text('Too many accounts.'), findsNothing);

    await tester.tap(find.text(testL10n.signInUseEmailInstead));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.signInOrCreateHeading), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('explains an age block and still lets people sign in', (
    tester,
  ) async {
    final InstanceConfigSnapshot instance = _instance(instantAccounts: true);
    final ProviderContainer container = await pumpFlow(
      tester,
      instance: instance,
    );
    container.read(ageBlocksProvider.notifier).blockAfterRemoval(instance);
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.ageBlockedAccountDeletedDescription),
      findsOneWidget,
    );
    expect(find.byType(TextFormField), findsNothing);

    await tester.tap(find.text(testL10n.ageBlockedSignInExisting));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.signInOrCreateHeading), findsOneWidget);

    await tester.tap(find.text(testL10n.signInWithoutEmail));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.ageBlockedDescription), findsOneWidget);
    expect(find.text(testL10n.signUpNameHeading), findsNothing);
  });

  testWidgets('the password form explains a removed account once', (
    tester,
  ) async {
    final InstanceConfigSnapshot instance = _instance(identifierFirst: false);
    final ProviderContainer container = await pumpFlow(
      tester,
      instance: instance,
    );
    container.read(ageBlocksProvider.notifier).blockAfterRemoval(instance);
    await tester.pumpAndSettle();
    expect(find.byType(LoginForm), findsNothing);

    await tester.tap(find.text(testL10n.ageBlockedSignInExisting));
    await tester.pumpAndSettle();
    expect(find.byType(LoginForm), findsOneWidget);
  });

  testWidgets('single sign-on only explains a removed account', (tester) async {
    final InstanceConfigSnapshot instance = _instance();
    final ProviderContainer container = await pumpFlow(
      tester,
      instance: instance,
      ssoEnforced: true,
    );
    final AgeBlocks blocks = container.read(ageBlocksProvider.notifier)
      ..blockAfterRemoval(instance);
    await tester.pumpAndSettle();
    expect(find.byType(AgeBlockedNotice), findsOneWidget);

    blocks.acknowledgeRemoval(instance);
    await tester.pumpAndSettle();
    expect(find.byType(AgeBlockedNotice), findsNothing);
    expect(find.byType(SsoLoginPanel), findsOneWidget);
  });
}
