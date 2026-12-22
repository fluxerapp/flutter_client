enum IdentifiedStep { sendCode, password, createPassword, registrationClosed }

class IdentifiedAccount {
  const IdentifiedAccount({
    required this.ticket,
    required this.exists,
    this.signsInWithCode = false,
    this.registrationClosed = false,
    this.requiresPassword = false,
  });

  final String ticket;
  final bool exists;
  final bool signsInWithCode;
  final bool registrationClosed;
  final bool requiresPassword;

  IdentifiedStep nextStep({
    required bool emailCodes,
    required bool hasRegistrationUrlCode,
  }) {
    if (exists) {
      return emailCodes && signsInWithCode
          ? IdentifiedStep.sendCode
          : IdentifiedStep.password;
    }
    if (registrationClosed && !hasRegistrationUrlCode) {
      return IdentifiedStep.registrationClosed;
    }
    return !emailCodes || requiresPassword
        ? IdentifiedStep.createPassword
        : IdentifiedStep.sendCode;
  }
}
