final RegExp _kSnowflakePattern = RegExp(r'^\d{17,20}$');

bool isProbablySnowflake(String value) => _kSnowflakePattern.hasMatch(value);
