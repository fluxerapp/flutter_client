import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

const String _authorizationUrl = 'https://sso.example/authorize?state=s-1';

Future<void> _pumpRootNavigator(WidgetTester tester) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      child: Navigator(
        key: rootNavigatorKey,
        onGenerateRoute: (_) =>
            MaterialPageRoute<void>(builder: (_) => const SizedBox.shrink()),
      ),
    ),
  );
}

void main() {
  group('SsoAuthService', () {
    testWidgets(
      'signs in through the system browser and its fluxer callback when the web view sandbox is unavailable',
      (tester) async {
        await _pumpRootNavigator(tester);
        final StreamController<Uri> links = StreamController<Uri>.broadcast();
        addTearDown(links.close);
        final List<Uri> launched = <Uri>[];
        final SsoAuthService service = SsoAuthService(
          webViewAvailable: () async => false,
          links: links.stream,
          launchBrowser: (Uri url) async {
            launched.add(url);
            return true;
          },
        );

        final Future<Uri> result = service.authenticate(
          authorizationUrl: _authorizationUrl,
        );
        await pumpFluxerFrames(tester);
        links
          ..add(Uri.parse('https://sso.example/elsewhere'))
          ..add(Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'));
        await pumpFluxerFrames(tester);

        expect(launched, <Uri>[Uri.parse(_authorizationUrl)]);
        expect(
          await result,
          Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'),
        );
        expect(find.text(testL10n.signInFinishInBrowser), findsNothing);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'cancelling the browser wait reports a cancelled sign-in instead of waiting forever',
      (tester) async {
        await _pumpRootNavigator(tester);
        final SsoAuthService service = SsoAuthService(
          webViewAvailable: () async => false,
          links: const Stream<Uri>.empty(),
          launchBrowser: (Uri url) async => true,
        );

        final Future<void> cancelled = expectLater(
          service.authenticate(authorizationUrl: _authorizationUrl),
          throwsA(isA<SsoAuthCancelledException>()),
        );
        await pumpFluxerFrames(tester);
        await tester.tap(find.text(testL10n.cancel));
        await pumpFluxerFrames(tester);

        await cancelled;
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'signs in through the system browser on Windows without the WebView2 Runtime',
      (tester) async {
        await _pumpRootNavigator(tester);
        final StreamController<Uri> links = StreamController<Uri>.broadcast();
        addTearDown(links.close);
        final List<Uri> launched = <Uri>[];
        final SsoAuthService service = SsoAuthService(
          webViewAvailable: () async => false,
          links: links.stream,
          launchBrowser: (Uri url) async {
            launched.add(url);
            return true;
          },
        );

        final Future<Uri> result = service.authenticate(
          authorizationUrl: _authorizationUrl,
        );
        await pumpFluxerFrames(tester);
        links.add(Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'));
        await pumpFluxerFrames(tester);

        expect(launched, <Uri>[
          Uri.parse(_authorizationUrl),
        ], reason: 'WebView2 is missing, so the system browser opens the page');
        expect(
          await result,
          Uri.parse('fluxer://auth/sso/callback?code=c-1&state=s-1'),
          reason: 'The browser hands the callback back through the app link',
        );
        await releaseTestWidgetTree(tester);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.windows),
    );

    testWidgets(
      'a browser launch that throws ends the wait with a launch error',
      (tester) async {
        await _pumpRootNavigator(tester);
        final SsoAuthService service = SsoAuthService(
          webViewAvailable: () async => false,
          links: const Stream<Uri>.empty(),
          launchBrowser: (Uri url) =>
              Future<bool>.error(PlatformException(code: 'Launch Error')),
        );

        final Future<void> failed = expectLater(
          service.authenticate(authorizationUrl: _authorizationUrl),
          throwsA(isA<SignInBrowserLaunchException>()),
          reason: 'url_launcher_linux throws when no browser can open the URL',
        );
        await pumpFluxerFrames(tester);
        await failed;

        expect(
          find.text(testL10n.signInFinishInBrowser),
          findsNothing,
          reason: 'Nothing will ever call back, so the dialog must close',
        );
        await releaseTestWidgetTree(tester);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'a browser launch that reports failure ends the wait with a launch error',
      (tester) async {
        await _pumpRootNavigator(tester);
        final SsoAuthService service = SsoAuthService(
          webViewAvailable: () async => false,
          links: const Stream<Uri>.empty(),
          launchBrowser: (Uri url) async => false,
        );

        final Future<void> failed = expectLater(
          service.authenticate(authorizationUrl: _authorizationUrl),
          throwsA(isA<SignInBrowserLaunchException>()),
          reason: 'A browser that did not open is an error, not a cancel',
        );
        await pumpFluxerFrames(tester);
        await failed;

        expect(
          find.text(testL10n.signInFinishInBrowser),
          findsNothing,
          reason: 'Nothing will ever call back, so the dialog must close',
        );
        await releaseTestWidgetTree(tester);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );
  });
}
