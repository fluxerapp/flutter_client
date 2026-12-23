import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/domain/identified_account.dart';

void main() {
  IdentifiedStep stepFor(
    IdentifiedAccount account, {
    bool emailCodes = true,
    bool hasRegistrationUrlCode = false,
  }) => account.nextStep(
    emailCodes: emailCodes,
    hasRegistrationUrlCode: hasRegistrationUrlCode,
  );

  test('an account without a password gets a code', () {
    const IdentifiedAccount account = IdentifiedAccount(
      ticket: 't',
      exists: true,
      signsInWithCode: true,
    );
    expect(stepFor(account), IdentifiedStep.sendCode);
    expect(stepFor(account, emailCodes: false), IdentifiedStep.password);
  });

  test('an account with a password signs in with it', () {
    expect(
      stepFor(const IdentifiedAccount(ticket: 't', exists: true)),
      IdentifiedStep.password,
    );
  });

  test('a new address gets a code or a password sign-up', () {
    const IdentifiedAccount account = IdentifiedAccount(
      ticket: 't',
      exists: false,
    );
    expect(stepFor(account), IdentifiedStep.sendCode);
    expect(stepFor(account, emailCodes: false), IdentifiedStep.createPassword);
    expect(
      stepFor(
        const IdentifiedAccount(
          ticket: 't',
          exists: false,
          requiresPassword: true,
        ),
      ),
      IdentifiedStep.createPassword,
    );
  });

  test('closed registration needs a registration link', () {
    const IdentifiedAccount account = IdentifiedAccount(
      ticket: 't',
      exists: false,
      registrationClosed: true,
    );
    expect(stepFor(account), IdentifiedStep.registrationClosed);
    expect(
      stepFor(account, hasRegistrationUrlCode: true),
      IdentifiedStep.sendCode,
    );
  });
}
