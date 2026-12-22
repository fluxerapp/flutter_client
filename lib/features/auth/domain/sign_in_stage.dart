import 'package:fluxer_app/features/auth/domain/sent_email_code.dart';

sealed class SignInStage {
  const SignInStage();
}

class EmailStage extends SignInStage {
  const EmailStage();
}

class PasswordStage extends SignInStage {
  const PasswordStage(this.email);

  final String email;
}

class NameStage extends SignInStage {
  const NameStage();
}

class ProfileStage extends SignInStage {
  const ProfileStage(this.code, {this.enteredCode = ''});

  final SentEmailCode code;
  final String enteredCode;
}

class CodeStage extends SignInStage {
  const CodeStage(this.code, {this.enteredCode = '', this.resent = false});

  final SentEmailCode code;
  final String enteredCode;
  final bool resent;
}

class PendingApprovalStage extends SignInStage {
  const PendingApprovalStage();
}
