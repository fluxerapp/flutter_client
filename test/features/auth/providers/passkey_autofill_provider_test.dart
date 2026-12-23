import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/features/auth/data/webauthn_service.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/passkey_autofill_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:passkeys/authenticator.dart';
import 'package:passkeys/types.dart';

import '../../../helpers/fake_email_sign_in_repository.dart';
import '../../../helpers/test_l10n.dart';

class _Authenticator implements PasskeyAuthenticator {
  final Completer<AuthenticateResponseType> picked =
      Completer<AuthenticateResponseType>();
  final List<MediationType> mediations = <MediationType>[];
  int cancelled = 0;

  @override
  Future<AuthenticateResponseType> authenticate(
    AuthenticateRequestType request,
  ) {
    mediations.add(request.mediation);
    return picked.future;
  }

  @override
  Future<void> cancelCurrentAuthenticatorOperation() async => cancelled++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeEmailSignInRepository repository;
  late _Authenticator authenticator;

  Future<ProviderSubscription<void>> start(TargetPlatform platform) async {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        passkeyAuthenticatorProvider.overrideWithValue(authenticator),
        authInstanceSnapshotProvider.overrideWithValue(
          const InstanceConfigSnapshot(
            apiBaseUrl: 'https://chat.example/api',
            gatewayUrl: 'wss://chat.example/gateway',
            displayDomain: 'chat.example',
          ),
        ),
        authInstanceSupportsPasskeysProvider.overrideWith((ref) => true),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    );
    addTearDown(container.dispose);
    final ProviderSubscription<void> subscription = container.listen(
      passkeyAutofillProvider,
      (_, _) {},
    );
    await pumpEventQueue();
    return subscription;
  }

  setUp(() {
    repository = FakeEmailSignInRepository();
    authenticator = _Authenticator();
  });

  test('signs in with the passkey picked from the keyboard', () async {
    await start(TargetPlatform.iOS);
    expect(authenticator.mediations, <MediationType>[
      MediationType.Conditional,
    ]);

    authenticator.picked.complete(
      const AuthenticateResponseType(
        id: 'id',
        rawId: 'id',
        clientDataJSON: 'data',
        authenticatorData: 'auth',
        signature: 'signature',
        userHandle: 'user',
      ),
    );
    await pumpEventQueue();
    expect(repository.passkeyChallenges, <String>['challenge-1']);
  });

  test('stops waiting when the email step goes away', () async {
    final ProviderSubscription<void> subscription = await start(
      TargetPlatform.iOS,
    );
    subscription.close();
    await pumpEventQueue();
    expect(authenticator.cancelled, 1);
  });

  test('stays off where it would open a dialog', () async {
    await start(TargetPlatform.macOS);
    await start(TargetPlatform.android);
    expect(authenticator.mediations, isEmpty);
  });
}
