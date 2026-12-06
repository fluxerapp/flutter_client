import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_dismissal_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_live_card_dismissals_provider.g.dart';

const int _kMaxDismissals = 50;

@Riverpod(keepAlive: true)
class StageLiveCardDismissals extends _$StageLiveCardDismissals {
  @override
  StageLiveCardDismissalState build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    if (userId == null) {
      return StageLiveCardDismissalState.empty;
    }
    return StageLiveCardDismissalState(
      remembered: List<String>.unmodifiable(
        _store.readAccount(
          LocalSettingKeys.stageLiveCardDismissed,
          userId: userId,
        ),
      ),
    );
  }

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  List<String> _capped(List<String> keys) => List<String>.unmodifiable(
    keys.length > _kMaxDismissals
        ? keys.sublist(keys.length - _kMaxDismissals)
        : keys,
  );

  void dismiss(String key, {bool remember = true}) {
    if (state.isDismissed(key)) {
      return;
    }
    if (!remember) {
      state = state.copyWith(session: _capped(<String>[...state.session, key]));
      return;
    }
    state = state.copyWith(
      remembered: _capped(<String>[...state.remembered, key]),
    );
    _persist();
  }

  void restore(String key) {
    final bool wasRemembered = state.remembered.contains(key);
    state = state.copyWith(
      session: List<String>.unmodifiable(
        state.session.where((String id) => id != key),
      ),
      remembered: List<String>.unmodifiable(
        state.remembered.where((String id) => id != key),
      ),
    );
    if (wasRemembered) {
      _persist();
    }
  }

  VoidCallback showOnCard(String channelId) {
    state = state.copyWith(
      onCard: <String, int>{
        ...state.onCard,
        channelId: (state.onCard[channelId] ?? 0) + 1,
      },
    );
    bool released = false;
    return () {
      if (released || !ref.mounted) {
        return;
      }
      released = true;
      final int count = state.onCard[channelId] ?? 0;
      if (count == 0) {
        return;
      }
      final Map<String, int> next = <String, int>{...state.onCard};
      if (count == 1) {
        next.remove(channelId);
      } else {
        next[channelId] = count - 1;
      }
      state = state.copyWith(onCard: next);
    };
  }

  void _persist() {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return;
    }
    _store.writeAccount(
      LocalSettingKeys.stageLiveCardDismissed,
      state.remembered,
      userId: userId,
    );
  }
}

@riverpod
bool stageLiveCardDismissed(Ref ref, String key) => ref.watch(
  stageLiveCardDismissalsProvider.select(
    (StageLiveCardDismissalState s) => s.isDismissed(key),
  ),
);

@riverpod
bool stageOnLiveCard(Ref ref, String channelId) => ref.watch(
  stageLiveCardDismissalsProvider.select(
    (StageLiveCardDismissalState s) => s.isOnCard(channelId),
  ),
);
