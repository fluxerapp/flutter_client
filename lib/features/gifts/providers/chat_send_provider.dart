import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_intent.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_offer.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_send_provider.g.dart';

@Riverpod(keepAlive: true)
class GiftChatSend extends _$GiftChatSend {
  bool _detecting = false;

  @override
  Map<String, GiftChatSendOffer> build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    if (userId == null) {
      return const <String, GiftChatSendOffer>{};
    }
    final AppLifecycleListener lifecycle = AppLifecycleListener(
      onResume: () => unawaited(detect()),
    );
    ref.onDispose(lifecycle.dispose);
    scheduleMicrotask(() {
      if (ref.mounted) {
        unawaited(detect());
      }
    });
    final LocalSettingJson stored = _store.readAccount(
      LocalSettingKeys.giftChatSendOffers,
      userId: userId,
    );
    return <String, GiftChatSendOffer>{
      for (final MapEntry<String, Object?> entry in stored.entries)
        if (entry.value case final Map<String, Object?> json)
          if (GiftChatSendOffer.fromJson(json) case final GiftChatSendOffer o
              when o.codes.isNotEmpty)
            entry.key: o,
    };
  }

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  GiftChatSendIntent? get intent {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return null;
    }
    final GiftChatSendIntent? stored = GiftChatSendIntent.fromJson(
      _store.readAccount(LocalSettingKeys.giftChatSendIntent, userId: userId),
    );
    if (stored == null) {
      return null;
    }
    if (DateTime.now().difference(stored.startedAt) >
        kGiftChatSendIntentMaxAge) {
      _store.removeAccount(LocalSettingKeys.giftChatSendIntent, userId: userId);
      return null;
    }
    return stored;
  }

  void _writeIntent(GiftChatSendIntent? value) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return;
    }
    if (value == null) {
      _store.removeAccount(LocalSettingKeys.giftChatSendIntent, userId: userId);
      return;
    }
    _store.writeAccount(
      LocalSettingKeys.giftChatSendIntent,
      value.toJson(),
      userId: userId,
    );
  }

  void _writeOffers(Map<String, GiftChatSendOffer> offers) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId != null) {
      if (offers.isEmpty) {
        _store.removeAccount(
          LocalSettingKeys.giftChatSendOffers,
          userId: userId,
        );
      } else {
        _store.writeAccount(
          LocalSettingKeys.giftChatSendOffers,
          <String, Object?>{
            for (final MapEntry<String, GiftChatSendOffer> entry
                in offers.entries)
              entry.key: entry.value.toJson(),
          },
          userId: userId,
        );
      }
    }
    state = offers;
  }

  Future<void> begin(String channelId) async {
    final DateTime startedAt = DateTime.now();
    _writeIntent(
      GiftChatSendIntent(
        channelId: channelId,
        startedAt: startedAt,
        knownCodes: const <String>[],
      ),
    );
    try {
      final List<GiftCodeMetadataResponse> gifts = await fetchUserGifts(
        ref.read(fluxerClientProvider),
      );
      if (!ref.mounted || intent?.startedAt != startedAt) {
        return;
      }
      _writeIntent(
        GiftChatSendIntent(
          channelId: channelId,
          startedAt: startedAt,
          knownCodes: <String>[
            for (final GiftCodeMetadataResponse gift in gifts) gift.code,
          ],
        ),
      );
    } on Object {
      return;
    }
  }

  void clear() => _writeIntent(null);

  Future<bool> detect() async {
    final GiftChatSendIntent? pending = intent;
    final String? userId = accountUserIdOrNull(ref);
    if (pending == null || userId == null || _detecting) {
      return false;
    }
    _detecting = true;
    try {
      final Set<String> known = pending.knownCodes.toSet();
      final DateTime earliest = pending.startedAt.subtract(
        kGiftChatSendCreatedAtSkew,
      );
      final List<GiftCodeMetadataResponse> purchased =
          (await fetchUserGifts(ref.read(fluxerClientProvider)))
              .where(
                (GiftCodeMetadataResponse gift) =>
                    !known.contains(gift.code) &&
                    (gift.state == GiftShareStateSchema.held ||
                        gift.state == GiftShareStateSchema.shared) &&
                    gift.createdBy.id == userId &&
                    !gift.createdAt.isBefore(earliest),
              )
              .toList();
      if (!ref.mounted ||
          purchased.isEmpty ||
          intent?.startedAt != pending.startedAt) {
        return false;
      }
      _writeIntent(null);
      final GiftCodeMetadataResponse first = purchased.first;
      _writeOffers(<String, GiftChatSendOffer>{
        ...state,
        pending.channelId: GiftChatSendOffer(
          codes: <String>[
            for (final GiftCodeMetadataResponse gift in purchased) gift.code,
          ],
          durationType: first.durationType,
          durationQuantity: first.durationQuantity,
        ),
      });
      return true;
    } on Object {
      return false;
    } finally {
      _detecting = false;
    }
  }

  void dismiss(String channelId) {
    if (!state.containsKey(channelId)) {
      return;
    }
    _writeOffers(<String, GiftChatSendOffer>{...state}..remove(channelId));
  }

  Future<List<String>> takeHeldCodes(String channelId) async {
    final GiftChatSendOffer? offer = state[channelId];
    if (offer == null) {
      return const <String>[];
    }
    final List<GiftCodeMetadataResponse> gifts = await fetchUserGifts(
      ref.read(fluxerClientProvider),
    );
    final Set<String> held = <String>{
      for (final GiftCodeMetadataResponse gift in gifts)
        if (gift.state == GiftShareStateSchema.held) gift.code,
    };
    if (ref.mounted) {
      dismiss(channelId);
    }
    return offer.codes.where(held.contains).toList();
  }
}
