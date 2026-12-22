import 'dart:convert';
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/email_code_result.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/domain/sent_email_code.dart';
import 'package:fluxer_app/features/auth/domain/sign_up_profile.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_device_database.dart';

const InstanceConfigSnapshot _otherInstance = InstanceConfigSnapshot(
  apiBaseUrl: 'https://a.example/api',
  gatewayUrl: 'wss://a.example/gateway',
  displayDomain: 'a.example',
);

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.response, {this.statusCode = 200});

  final Map<String, Object?> response;
  final int statusCode;
  late String path;
  late Map<String, dynamic> body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    path = options.uri.path;
    final List<int> bytes = <int>[
      await for (final Uint8List chunk in requestStream!) ...chunk,
    ];
    body = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    return ResponseBody.fromString(
      jsonEncode(response),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

SentEmailCode _sent({bool signUp = false}) => SentEmailCode(
  email: 'anna@example.com',
  ticket: 'ticket-1',
  signUp: signUp,
  resendAvailableAt: DateTime.utc(2030),
);

void main() {
  late DeviceDatabase db;
  late MapAuthTokenStorage storage;

  setUp(() {
    db = openTestDeviceDatabase();
    storage = MapAuthTokenStorage();
  });

  AuthRepository repositoryWith(_RecordingAdapter adapter) => AuthRepository(
    FluxerClient(
      Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
        ..httpClientAdapter = adapter,
    ),
    db,
    storage,
    readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
  );

  Future<void> storeAccount({
    required String userId,
    InstanceConfigSnapshot? instance,
  }) async {
    await db.accountDao.saveTestAccount(
      userId: userId,
      instanceSnapshotJson: instance?.toJson(),
    );
    await db.accountDao.updateProfile(
      userId: userId,
      username: 'anna',
      globalName: null,
      discriminator: '0001',
      avatar: null,
      email: 'Anna@Example.com',
    );
    await storage.saveDeviceProof(userId: userId, deviceProof: 'proof-$userId');
  }

  group('createInstantAccount', () {
    test('sends the name with consent and keeps the device proof', () async {
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'token': 'token-1',
        'user_id': '9',
        'device_proof': 'proof-1',
      });

      final RegistrationResult result = await repositoryWith(
        adapter,
      ).createInstantAccount(displayName: ' Anna ', inviteCode: 'invite');

      expect(adapter.path, '/v1/auth/register');
      expect(adapter.body, <String, Object?>{
        'global_name': 'Anna',
        'consent': true,
        'invite_code': 'invite',
      });
      expect((result as RegistrationSuccess).session.userId, '9');
      expect(await storage.readDeviceProof('9'), 'proof-1');
    });

    test('reads an account that waits for approval', () async {
      final RegistrationResult result = await repositoryWith(
        _RecordingAdapter(<String, Object?>{
          'registration_pending_approval': true,
          'user_id': '9',
        }),
      ).createInstantAccount(displayName: 'Anna');

      expect(result, isA<RegistrationPendingApproval>());
    });
  });

  group('identify', () {
    test('reads an existing account that signs in with a code', () async {
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'ticket': 'ticket-1',
        'account': 'existing',
        'sign_in_method': 'code',
        'registration': null,
      });

      final IdentifiedAccount account = await repositoryWith(
        adapter,
      ).identify(email: ' anna@example.com ');

      expect(adapter.path, '/v1/auth/identify');
      expect(adapter.body, <String, Object?>{'email': 'anna@example.com'});
      expect(account.ticket, 'ticket-1');
      expect(account.exists, isTrue);
      expect(account.signsInWithCode, isTrue);
    });

    test('reads the sign-up rules for a new address', () async {
      final IdentifiedAccount account = await repositoryWith(
        _RecordingAdapter(<String, Object?>{
          'ticket': 'ticket-1',
          'account': 'new',
          'sign_in_method': null,
          'registration': <String, Object?>{
            'mode': 'closed',
            'consent_required': true,
            'requires_password': true,
          },
        }),
      ).identify(email: 'anna@example.com');

      expect(account.exists, isFalse);
      expect(account.registrationClosed, isTrue);
      expect(account.requiresPassword, isTrue);
    });

    test('sends the device proof of the same address and instance', () async {
      await storeAccount(userId: 'other', instance: _otherInstance);
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'ticket': 'ticket-1',
        'account': 'existing',
        'sign_in_method': 'code',
        'registration': null,
      });
      final AuthRepository repository = repositoryWith(adapter);

      await repository.identify(email: 'anna@example.com');
      expect(adapter.body.containsKey('device_proof'), isFalse);

      await storeAccount(userId: 'mine');
      await repository.identify(email: 'anna@example.com');
      expect(adapter.body['device_proof'], 'proof-mine');
    });
  });

  group('sendEmailCode', () {
    test('reads the purpose and the resend time', () async {
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'purpose': 'sign_up',
        'code_expires_at': '2030-01-01T00:10:00.000Z',
        'resend_available_at': '2030-01-01T00:00:30.000Z',
      });

      final SentEmailCode sent = await repositoryWith(adapter).sendEmailCode(
        email: 'anna@example.com',
        ticket: 'ticket-1',
        registrationUrlCode: 'reg',
      );

      expect(adapter.path, '/v1/auth/email-code/send');
      expect(adapter.body, <String, Object?>{
        'ticket': 'ticket-1',
        'registration_url_code': 'reg',
      });
      expect(sent.signUp, isTrue);
      expect(sent.resendAvailableAt, DateTime.utc(2030, 1, 1, 0, 0, 30));
    });

    test('waits 30 seconds when the server names no resend time', () async {
      final DateTime now = DateTime.utc(2030);
      final SentEmailCode sent = await withClock(
        Clock.fixed(now),
        () => repositoryWith(
          _RecordingAdapter(<String, Object?>{'purpose': 'sign_in'}),
        ).sendEmailCode(email: 'anna@example.com', ticket: 'ticket-1'),
      );

      expect(sent.resendAvailableAt, now.add(const Duration(seconds: 30)));
    });

    test('tells apart an account that needs its password', () async {
      await expectLater(
        repositoryWith(
          _RecordingAdapter(<String, Object?>{
            'code': 'PASSWORD_SIGN_IN_REQUIRED',
            'message': 'Use your password.',
          }, statusCode: 400),
        ).sendEmailCode(email: 'anna@example.com', ticket: 'ticket-1'),
        throwsA(
          isA<AuthFailure>().having(
            (AuthFailure failure) => failure.kind,
            'kind',
            AuthFailureKind.passwordSignInRequired,
          ),
        ),
      );
    });
  });

  group('verifyEmailCode', () {
    test('signs in and keeps the session and device proof', () async {
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'token': 'token-1',
        'user_id': '1',
        'user': <String, Object?>{},
        'device_proof': 'proof-1',
      });

      final EmailCodeResult result = await repositoryWith(adapter)
          .verifyEmailCode(
            sent: _sent(),
            code: '123456',
            profile: const SignUpProfile(displayName: 'Anna', username: 'anna'),
          );

      expect(adapter.path, '/v1/auth/email-code/verify');
      expect(adapter.body, <String, Object?>{
        'ticket': 'ticket-1',
        'code': '123456',
      });
      expect((result as EmailCodeSignedIn).session.token, 'token-1');
      expect(await storage.readToken('1'), 'token-1');
      expect(await storage.readDeviceProof('1'), 'proof-1');
      expect(await db.accountDao.getAccount('1'), isNotNull);

      await repositoryWith(adapter).removeStoredAccount('1');
      expect(await storage.readDeviceProof('1'), isNull);
    });

    test('sends the profile, consent and codes for a sign-up', () async {
      final _RecordingAdapter adapter = _RecordingAdapter(<String, Object?>{
        'registration_pending_approval': true,
        'user_id': '2',
      });

      final EmailCodeResult result = await repositoryWith(adapter)
          .verifyEmailCode(
            sent: _sent(signUp: true),
            code: '123456',
            profile: const SignUpProfile(displayName: 'Anna', username: 'anna'),
            inviteCode: 'invite',
            registrationUrlCode: 'reg',
          );

      expect(adapter.body, <String, Object?>{
        'ticket': 'ticket-1',
        'code': '123456',
        'consent': true,
        'global_name': 'Anna',
        'username': 'anna',
        'invite_code': 'invite',
        'registration_url_code': 'reg',
      });
      expect(result, isA<EmailCodePendingApproval>());
    });

    test('asks for a second factor', () async {
      final EmailCodeResult result = await repositoryWith(
        _RecordingAdapter(<String, Object?>{
          'mfa': true,
          'ticket': 'mfa-1',
          'allowed_methods': <String>['totp'],
          'totp': true,
          'webauthn': false,
          'backup_codes': true,
        }),
      ).verifyEmailCode(sent: _sent(), code: '123456');

      expect((result as EmailCodeMfaRequired).challenge.ticket, 'mfa-1');
      expect(result.challenge.totp, isTrue);
    });
  });
}
