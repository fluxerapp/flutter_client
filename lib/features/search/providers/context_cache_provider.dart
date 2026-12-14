import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/search/domain/context_cache.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'context_cache_provider.g.dart';

@Riverpod(keepAlive: true)
SearchContextCache searchContextCache(Ref ref) {
  ref.watch(currentUserIdProvider);
  return SearchContextCache();
}
