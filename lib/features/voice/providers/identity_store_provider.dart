import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/voice/services/identity_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'identity_store_provider.g.dart';

@Riverpod(keepAlive: true)
IdentityStore identityStore(Ref ref) =>
    IdentityStore(ref.watch(localSettingsStoreProvider));
