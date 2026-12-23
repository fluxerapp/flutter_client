import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/mfa_challenge.dart';

sealed class EmailCodeResult {
  const EmailCodeResult();
}

class EmailCodeSignedIn extends EmailCodeResult {
  const EmailCodeSignedIn(this.session);

  final AuthSession session;
}

class EmailCodeMfaRequired extends EmailCodeResult {
  const EmailCodeMfaRequired(this.challenge);

  final MfaChallenge challenge;
}

class EmailCodePendingApproval extends EmailCodeResult {
  const EmailCodePendingApproval();
}
