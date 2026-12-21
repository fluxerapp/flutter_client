import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/bookmarks/data/saved_messages_repository.dart';

final Provider<SavedMessagesRepository> savedMessagesRepositoryProvider =
    Provider<SavedMessagesRepository>(
      (Ref ref) => SavedMessagesRepository(
        database: ref.watch(fluxerDatabaseProvider),
        client: ref.watch(fluxerClientProvider),
      ),
    );
