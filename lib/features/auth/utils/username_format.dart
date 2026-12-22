const int kUsernameMaxLength = 32;

final RegExp _kUsernamePattern = RegExp(r'^[a-zA-Z0-9_]+$');

bool isValidUsername(String username) =>
    username.length <= kUsernameMaxLength &&
    _kUsernamePattern.hasMatch(username);
