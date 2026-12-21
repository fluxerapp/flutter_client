import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/providers/core/draft_store.dart';

class SharedDrafts {
  final Map<String, Future<void>> pendingWrites = <String, Future<void>>{};

  final Map<String, ComposerDraftMemo> memo = <String, ComposerDraftMemo>{};
}

final Provider<SharedDrafts> sharedDraftsProvider = Provider<SharedDrafts>(
  (Ref ref) => SharedDrafts(),
);
