import 'package:fluxer_app/core/generated/limit_defaults.dart';

int resolveMaxMessageLength({required bool isPremium}) {
  return isPremium
      ? StockLimitDefaults.maxMessageLength
      : RestrictedLimitDefaults.maxMessageLength;
}
