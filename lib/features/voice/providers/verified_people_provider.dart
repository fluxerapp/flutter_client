import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/verified_people.dart';
import 'package:fluxer_app/features/voice/providers/identity_store_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/identity_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'verified_people_provider.g.dart';

@Riverpod(keepAlive: true)
class VerifiedPeople extends _$VerifiedPeople {
  EngineTransport? _engine;

  bool get _isSaved => _engine?.call.grant.identity != null;

  @override
  VerifiedKeys build() {
    _engine = ref.watch(
      voiceSessionProvider.select((VoiceSessionState state) => state.engine),
    );
    return _isSaved
        ? ref.watch(identityStoreProvider).verifiedKeys(readAccountUserId(ref))
        : const <String, List<String>>{};
  }

  Future<void> verify({
    required String userId,
    required String publicKey,
  }) async {
    final EngineTransport? engine = _engine;
    final String fingerprint = IdentityStore.fingerprint(publicKey);
    if (_isSaved) {
      await ref
          .read(identityStoreProvider)
          .saveVerified(
            readAccountUserId(ref),
            userId: userId,
            fingerprint: fingerprint,
          );
    }
    if (ref.mounted && identical(engine, _engine)) {
      state = <String, List<String>>{
        ...state,
        userId: <String>[...?state[userId], fingerprint],
      };
    }
  }
}

@Riverpod(keepAlive: true)
class UnsavedIdentity extends _$UnsavedIdentity {
  @override
  String? build() => null;

  void report(String connectionId, {required bool isSaved}) {
    if (!isSaved) {
      state = connectionId;
    } else if (state == connectionId) {
      state = null;
    }
  }
}
