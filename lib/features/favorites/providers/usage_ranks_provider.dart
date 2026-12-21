import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:riverpod/riverpod.dart';

final FutureProvider<Map<String, int>> favoriteUsageRanksProvider =
    FutureProvider<Map<String, int>>((Ref ref) async {
      final Map<String, UsageEntry> usage = await ref.watch(
        expressionUsageProvider(ExpressionUsageKind.meme).future,
      );
      return rankUsageMap(
        usage,
        refreshUsageRankingHourly(ref),
        UsageRankFormula.general,
        normalizePlainUsageKey,
      ).rankByIdentity;
    });
