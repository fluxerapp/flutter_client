import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/core/age/date_of_birth_required_lock.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/date_of_birth_field.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';

const InstanceConfigSnapshot _instance = InstanceConfigSnapshot(
  apiBaseUrl: 'https://a.example/api',
  gatewayUrl: 'wss://a.example/gateway',
  displayDomain: 'a.example',
);

class _User extends Fake implements UserPrivateResponse {
  @override
  bool? get dateOfBirthRequired => true;
}

class _PrivateRead extends CurrentUserPrivateRead {
  @override
  UserPrivateResponse? build(String accountUserId) => _User();
}

class _ActiveInstance extends ActiveInstance {
  @override
  InstanceConfigSnapshot build() => _instance;
}

class _Accounts extends AccountManager {
  final List<({String userId, AgeBlockStatus status})> signedOut =
      <({String userId, AgeBlockStatus status})>[];

  @override
  Future<void> signOut(String userId, {bool keepInstance = false}) async {
    signedOut.add((
      userId: userId,
      status: ref.read(ageBlocksProvider.notifier).statusFor(_instance),
    ));
  }
}

class _RejectingAdapter implements HttpClientAdapter {
  _RejectingAdapter(this.code);

  final String code;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode(<String, String>{'code': code, 'message': 'Rejected'}),
    400,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  Future<_Accounts> submit(WidgetTester tester, String code) async {
    final _Accounts accounts = _Accounts();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          activeInstanceProvider.overrideWith(_ActiveInstance.new),
          accountManagerProvider.overrideWith(() => accounts),
          currentUserPrivateReadProvider(
            kTestAccountUserId,
          ).overrideWith(_PrivateRead.new),
          fluxerClientProvider.overrideWithValue(
            FluxerClient(
              Dio(BaseOptions(baseUrl: 'https://a.example/api'))
                ..httpClientAdapter = _RejectingAdapter(code),
            ),
          ),
        ],
        child: const DateOfBirthRequiredLock(child: SizedBox()),
      ),
    );
    await tester.pumpAndSettle();
    tester
        .widget<DateOfBirthField>(find.byType(DateOfBirthField))
        .onChanged(2020, 1, 2);
    await tester.pump();
    await tester.tap(find.text(testL10n.continueAction));
    await tester.pumpAndSettle();
    return accounts;
  }

  AgeBlockStatus status(WidgetTester tester) => ProviderScope.containerOf(
    tester.element(find.byType(DateOfBirthRequiredLock)),
  ).read(ageBlocksProvider.notifier).statusFor(_instance);

  testWidgets('blocks the instance before signing out an account under age', (
    tester,
  ) async {
    final _Accounts accounts = await submit(
      tester,
      'ACCOUNT_BELOW_MINIMUM_AGE',
    );

    expect(accounts.signedOut.single, (
      userId: kTestAccountUserId,
      status: AgeBlockStatus.accountRemoved,
    ));
  });

  testWidgets('other failures keep the account and set no block', (
    tester,
  ) async {
    final _Accounts accounts = await submit(tester, 'INVALID_FORM_BODY');

    expect(accounts.signedOut, isEmpty);
    expect(status(tester), AgeBlockStatus.none);
  });
}
