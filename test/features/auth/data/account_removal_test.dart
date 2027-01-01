import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_device_database.dart';

void main() {
  test('removing an account also removes what other parts keep', () async {
    final MapAuthTokenStorage tokens = MapAuthTokenStorage();
    await tokens.saveToken(userId: 'user', token: 'token');
    final List<String> removed = <String>[];
    final AuthRepository repository = AuthRepository(
      FluxerClient(Dio()),
      openTestDeviceDatabase(),
      tokens,
      readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
      onAccountRemoved: (String userId) async => removed.add(userId),
    );
    await repository.removeStoredAccount('user');
    expect(removed, <String>['user']);
    expect(await tokens.readToken('user'), isNull);
  });
}
