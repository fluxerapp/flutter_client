import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/skip_auth_interceptor.dart';

void main() {
  test('email sign-in requests go out without a session token', () {
    for (final String path in <String>[
      '/auth/identify',
      '/auth/email-code/send',
      '/auth/email-code/verify',
    ]) {
      expect(isPublicAuthPath(path), isTrue, reason: path);
    }
    expect(isPublicAuthPath('/users/@me'), isFalse);
  });
}
