import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/data/search_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'repositories_provider.g.dart';

@Riverpod(keepAlive: true)
MessageSearchRepository messageSearchRepository(Ref ref) =>
    MessageSearchRepository(
      ref.watch(fluxerClientProvider),
      ref.watch(fluxerDatabaseProvider),
      ref.watch(currentUserIdProvider),
      workerApi: ref.watch(fluxerWorkerApiProvider),
      withSavedState: () => ref.read(favoritesEnabledProvider),
    );

@Riverpod(keepAlive: true)
Future<SearchHistoryRepository> searchHistoryRepository(Ref ref) async =>
    SearchHistoryRepository(await SharedPreferences.getInstance());
