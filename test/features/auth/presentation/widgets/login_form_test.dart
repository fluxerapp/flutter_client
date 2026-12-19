import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/desktop/web_view_available_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/login_form.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/open_test_device_database.dart';
import '../../../../helpers/test_l10n.dart';
import '../../../../helpers/well_known_fixture.dart';

Widget _app(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  late FluxerDatabase database;

  setUp(() {
    database = openTestDatabase();
  });

  testWidgets('entering email and password syncs to the view model', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(LoginForm)),
    );

    expect(container.read(loginViewModelProvider).canLogin, isFalse);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'secret-password');
    await tester.pump();

    final state = container.read(loginViewModelProvider);
    expect(state.email, 'user@example.com');
    expect(state.password, 'secret-password');
    expect(state.canLogin, isTrue);
  });

  testWidgets('names the instance in the heading and the account prompt', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sign in to Fluxer'), findsOneWidget);
    expect(find.text('New to Fluxer? '), findsOneWidget);
    expect(find.text('Create an account'), findsOneWidget);
    expect(find.text('Welcome back'), findsNothing);
    expect(find.text('Register'), findsNothing);
  });

  testWidgets('updating email in the view model syncs to the input field', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(LoginForm)),
    );
    container
        .read(loginViewModelProvider.notifier)
        .updateEmail('expired@example.com');
    await tester.pump();

    final TextFormField emailField = tester.widget(
      find.byType(TextFormField).at(0),
    );
    expect(emailField.controller?.text, 'expired@example.com');
  });

  testWidgets('context menu paste fills email and password', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(LoginForm)),
    );
    final Finder editables = find.byType(EditableText);

    _mockClipboardText('user@example.com');
    await _pasteViaToolbar(tester, editables.at(0));

    _mockClipboardText('secret-password');
    await _pasteViaToolbar(tester, editables.at(1));

    final state = container.read(loginViewModelProvider);
    expect(state.email, 'user@example.com');
    expect(state.password, 'secret-password');
  });

  testWidgets('context menu paste shows feedback when clipboard is empty', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    _mockClipboardText('');
    await _pasteViaToolbar(tester, find.byType(EditableText).first);

    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(LoginForm)),
    );
    expect(
      container.read(toastProvider).map((ToastEntry e) => e.toast.message),
      contains(testL10n.clipboardPasteFailed),
    );
  });

  testWidgets('restores email focus when app resumes from background', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    final EditableText editable = tester.widget<EditableText>(
      find.byType(EditableText).first,
    );
    final FocusNode focusNode = editable.focusNode..requestFocus();
    await tester.pumpAndSettle();
    expect(focusNode.hasFocus, isTrue);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
    focusNode.unfocus();
    await tester.pump();

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();

    expect(focusNode.hasFocus, isTrue);
  });

  testWidgets('exposes labeled email, password, and submit semantics', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => InstanceConfigSnapshot.officialDefault(),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel(testL10n.email), findsWidgets);
    expect(find.bySemanticsLabel(testL10n.password), findsWidgets);
    expect(find.bySemanticsLabel(testL10n.logIn), findsOneWidget);
    expect(find.bySemanticsLabel(testL10n.authShowPassword), findsOneWidget);
    handle.dispose();
  });

  testWidgets('hides the passkey button on a self-hosted instance on iOS', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => const InstanceConfigSnapshot(
              apiBaseUrl: 'https://chat.example.com/api',
              gatewayUrl: '',
              displayDomain: 'chat.example.com',
            ),
          ),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(testL10n.logIn), findsOneWidget);
    expect(find.text(testL10n.logInWithPasskey), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('offers no passkey sign-in on Linux', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          authInstanceSnapshotProvider.overrideWith(
            (ref) => selfHostedInstanceSnapshot(),
          ),
          webViewAvailableProvider.overrideWith((Ref ref) => true),
        ],
        child: _app(const LoginForm()),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.logInWithPasskey),
      findsNothing,
      reason: 'the passkeys plugin has no Linux implementation',
    );
    expect(
      find.text(testL10n.signInWithBrowser),
      findsNothing,
      reason: 'the Linux sign-in web view cannot use passkeys either',
    );
    debugDefaultTargetPlatformOverride = null;
  });
}

void _mockClipboardText(String text) {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(SystemChannels.platform, (
        MethodCall methodCall,
      ) async {
        if (methodCall.method == 'Clipboard.getData') {
          return <String, String>{'text': text};
        }
        if (methodCall.method == 'Clipboard.hasStrings') {
          return <String, bool>{'value': true};
        }
        return null;
      });
}

Future<void> _pasteViaToolbar(
  WidgetTester tester,
  Finder editableFinder,
) async {
  await tester.longPress(editableFinder);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Paste'));
  await tester.pumpAndSettle();
}
