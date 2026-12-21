import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_dirty.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/picker_request_provider.dart';

class FavoritesIntroState {
  const FavoritesIntroState({
    this.seen = false,
    this.pickerPremiumDismissed = false,
    this.pendingItemId,
    this.shownItemId,
  });

  final bool seen;
  final bool pickerPremiumDismissed;
  final String? pendingItemId;
  final String? shownItemId;

  FavoritesIntroState copyWith({
    bool? seen,
    bool? pickerPremiumDismissed,
    String? Function()? pendingItemId,
    String? Function()? shownItemId,
  }) => FavoritesIntroState(
    seen: seen ?? this.seen,
    pickerPremiumDismissed:
        pickerPremiumDismissed ?? this.pickerPremiumDismissed,
    pendingItemId: pendingItemId == null ? this.pendingItemId : pendingItemId(),
    shownItemId: shownItemId == null ? this.shownItemId : shownItemId(),
  );
}

final NotifierProvider<FavoritesIntroNotifier, FavoritesIntroState>
favoritesIntroProvider =
    NotifierProvider<FavoritesIntroNotifier, FavoritesIntroState>(
      FavoritesIntroNotifier.new,
    );

class FavoritesIntroNotifier extends Notifier<FavoritesIntroState> {
  @override
  FavoritesIntroState build() {
    ref.watch(currentUserIdProvider);
    return const FavoritesIntroState();
  }

  bool get seen => state.seen;

  void applySynced({required bool seen, required bool pickerPremiumDismissed}) {
    if (state.seen == seen &&
        state.pickerPremiumDismissed == pickerPremiumDismissed) {
      return;
    }
    state = state.copyWith(
      seen: seen,
      pickerPremiumDismissed: pickerPremiumDismissed,
    );
  }

  void noteConfirmedAdd(String itemId) {
    if (state.seen ||
        state.pendingItemId != null ||
        state.shownItemId != null) {
      return;
    }
    state = state.copyWith(pendingItemId: () => itemId);
    ref
        .read(chatPanesProvider.notifier)
        .focused
        .read(favoritesPickerRequestProvider.notifier)
        .request();
  }

  void noteRemoved(List<String> itemIds) {
    String? pending = state.pendingItemId;
    String? shown = state.shownItemId;
    if (pending != null && itemIds.contains(pending)) {
      pending = null;
    }
    if (shown != null && itemIds.contains(shown)) {
      shown = null;
    }
    if (pending == state.pendingItemId && shown == state.shownItemId) {
      return;
    }
    state = state.copyWith(
      pendingItemId: () => pending,
      shownItemId: () => shown,
    );
  }

  String? claimForPicker() {
    final String? itemId = state.pendingItemId;
    if (itemId == null || state.seen) {
      return null;
    }
    if (ref.read(favoriteItemsProvider).get(itemId) == null) {
      state = state.copyWith(pendingItemId: () => null);
      return null;
    }
    state = state.copyWith(
      seen: true,
      pendingItemId: () => null,
      shownItemId: () => itemId,
    );
    ref.markSyncedDirty(SyncedPreferenceField.dismissedUpsells);
    return itemId;
  }

  void dismiss() {
    if (state.shownItemId == null) {
      return;
    }
    state = state.copyWith(shownItemId: () => null);
  }
}
