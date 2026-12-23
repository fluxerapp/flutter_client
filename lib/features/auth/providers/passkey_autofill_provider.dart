import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/passkey_relying_party.dart';
import 'package:fluxer_app/features/auth/data/webauthn_service.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'passkey_autofill_provider.g.dart';

@riverpod
void passkeyAutofill(Ref ref) {
  if (defaultTargetPlatform != TargetPlatform.iOS ||
      !ref.watch(authInstanceSupportsPasskeysProvider)) {
    return;
  }
  final AuthRepository repository = ref.watch(authRepositoryProvider);
  final String? rpId = preferredPasskeyRpId(
    ref.watch(authFluxerBaseUrlProvider),
  );
  final WebAuthnService webauthn = WebAuthnService(
    ref.watch(passkeyAuthenticatorProvider),
  );
  bool waiting = false;

  Future<void> start() async {
    final Map<String, dynamic> options = await repository
        .getPasskeyLoginOptions(rpId: rpId);
    if (!ref.mounted || ref.read(loginViewModelProvider).signInInFlight) {
      return;
    }
    waiting = true;
    final Map<String, dynamic> response = await webauthn
        .authenticate(options, autofill: true)
        .whenComplete(() => waiting = false);
    if (!ref.mounted) {
      return;
    }
    await ref
        .read(loginViewModelProvider.notifier)
        .completePasskeyAutofill(
          response: response,
          challenge: options['challenge'] as String,
        );
  }

  ref.onDispose(() {
    if (waiting) {
      unawaited(webauthn.cancel());
    }
  });
  unawaited(
    start().catchError((Object error) {
      talker.debug('[PasskeyAutofill] Ended: $error');
    }),
  );
}
