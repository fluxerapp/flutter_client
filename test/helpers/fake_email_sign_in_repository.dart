import 'dart:async';

import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/email_code_result.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';
import 'package:fluxer_app/features/auth/domain/login_result.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/domain/sent_email_code.dart';
import 'package:fluxer_app/features/auth/domain/sign_up_profile.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';

typedef VerifiedCode = ({
  SentEmailCode sent,
  String code,
  SignUpProfile profile,
  String? inviteCode,
  String? registrationUrlCode,
});

typedef InstantAccount = ({
  String displayName,
  String? inviteCode,
  String? registrationUrlCode,
});

class FakeEmailSignInRepository implements AuthRepository {
  IdentifiedAccount account = const IdentifiedAccount(
    ticket: 'ticket-1',
    exists: true,
    signsInWithCode: true,
  );
  bool signUp = false;
  DateTime resendAvailableAt = DateTime.utc(2000);
  AuthFailure? identifyFailure;
  AuthFailure? sendFailure;
  AuthFailure? verifyFailure;
  AuthFailure loginFailure = const AuthFailure(
    'Invalid email or password.',
    kind: AuthFailureKind.invalidCredentials,
  );
  EmailCodeResult result = const EmailCodePendingApproval();
  Completer<void>? identifyGate;
  AuthFailure? createFailure;
  RegistrationResult created = const RegistrationPendingApproval('1');
  bool usernameAvailable = true;
  List<String> suggestions = const <String>[];
  final List<Future<List<String>>> suggestionAnswers = <Future<List<String>>>[];

  final List<String> identified = <String>[];
  final List<String> sentTickets = <String>[];
  final List<String> passkeyChallenges = <String>[];
  final List<InstantAccount> instantAccounts = <InstantAccount>[];
  final List<VerifiedCode> verified = <VerifiedCode>[];
  final List<({String email, String password})> logins =
      <({String email, String password})>[];

  @override
  Future<IdentifiedAccount> identify({required String email}) async {
    identified.add(email);
    await identifyGate?.future;
    if (identifyFailure case final AuthFailure failure) {
      throw failure;
    }
    return account;
  }

  @override
  Future<SentEmailCode> sendEmailCode({
    required String email,
    required String ticket,
    String? registrationUrlCode,
  }) async {
    sentTickets.add(ticket);
    if (sendFailure case final AuthFailure failure) {
      throw failure;
    }
    return SentEmailCode(
      email: email,
      ticket: ticket,
      signUp: signUp,
      resendAvailableAt: resendAvailableAt,
    );
  }

  @override
  Future<EmailCodeResult> verifyEmailCode({
    required SentEmailCode sent,
    required String code,
    SignUpProfile profile = const SignUpProfile(),
    String? inviteCode,
    String? registrationUrlCode,
  }) async {
    verified.add((
      sent: sent,
      code: code,
      profile: profile,
      inviteCode: inviteCode,
      registrationUrlCode: registrationUrlCode,
    ));
    if (verifyFailure case final AuthFailure failure) {
      throw failure;
    }
    return result;
  }

  @override
  Future<RegistrationResult> createInstantAccount({
    required String displayName,
    String? inviteCode,
    String? registrationUrlCode,
  }) async {
    instantAccounts.add((
      displayName: displayName,
      inviteCode: inviteCode,
      registrationUrlCode: registrationUrlCode,
    ));
    if (createFailure case final AuthFailure failure) {
      throw failure;
    }
    return created;
  }

  @override
  Future<Map<String, dynamic>> getPasskeyLoginOptions({String? rpId}) async =>
      <String, dynamic>{
        'challenge': 'challenge-1',
        'timeout': 60000,
        'rpId': 'chat.example',
        'allowCredentials': <Object?>[],
        'userVerification': 'required',
      };

  @override
  Future<LoginResult> loginWithPasskey({
    required dynamic response,
    required String challenge,
  }) {
    passkeyChallenges.add(challenge);
    return Future<LoginResult>.error(loginFailure);
  }

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
    String? inviteCode,
    bool usernameSignIn = false,
  }) {
    logins.add((email: email, password: password));
    return Future<LoginResult>.error(loginFailure);
  }

  @override
  Future<List<StoredAccount>> getStoredAccounts() async =>
      const <StoredAccount>[];

  @override
  Future<bool> isUsernameAvailable(String username) async => usernameAvailable;

  @override
  Future<List<String>> getUsernameSuggestions({required String globalName}) =>
      suggestionAnswers.isEmpty
      ? Future<List<String>>.value(suggestions)
      : suggestionAnswers.removeAt(0);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
