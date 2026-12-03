import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';
import 'package:fluxer_app/material_ui.dart';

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
  });
}
