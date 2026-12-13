import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/generated/limit_defaults.dart';
import 'package:fluxer_app/core/limits/limit_evaluator.dart';
import 'package:fluxer_app/core/limits/limit_types.dart';
import 'package:fluxer_app/core/limits/wire_format.dart';
import 'package:fluxer_dart/export.dart';

const String kPremiumTrait = 'premium';

@immutable
class PremiumTierLimits {
  PremiumTierLimits(WellKnownFluxerResponseLimits? limits)
    : _evaluator = limits == null
          ? null
          : LimitEvaluator(expandLimitWireFormat(limits));

  final LimitEvaluator? _evaluator;

  static const LimitMatchContext _free = LimitMatchContext(
    traits: <String>{},
    guildFeatures: <String>{},
  );
  static const LimitMatchContext _premium = LimitMatchContext(
    traits: <String>{kPremiumTrait},
    guildFeatures: <String>{},
  );

  int free(String key) =>
      _resolve(_free, key, RestrictedLimitDefaults.values[key] ?? -1);

  int premium(String key) =>
      _resolve(_premium, key, StockLimitDefaults.values[key] ?? -1);

  bool freeHas(String key) => free(key) > 0;

  bool premiumHas(String key) => premium(key) > 0;

  int _resolve(LimitMatchContext context, String key, int fallback) {
    final LimitEvaluator? evaluator = _evaluator;
    if (evaluator == null) {
      return fallback;
    }
    final int resolved = evaluator.resolveOne(context, key);
    return resolved < 0 ? fallback : resolved;
  }
}
