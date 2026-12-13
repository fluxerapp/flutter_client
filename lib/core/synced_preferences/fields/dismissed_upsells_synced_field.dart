import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/synced_preferences/engine/proto_synced_field_adapter.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/generated/fluxer/user/preferences/v1/preferences.pb.dart'
    as pb;
import 'package:fluxer_app/features/favorites/providers/intro_provider.dart';

class DismissedUpsellsSyncedField
    extends ProtoSyncedFieldAdapter<FavoritesIntroState, pb.DismissedUpsells> {
  DismissedUpsellsSyncedField(this._ref);

  final Ref _ref;

  @override
  SyncedPreferenceField get field => SyncedPreferenceField.dismissedUpsells;

  @override
  FavoritesIntroState readLocal() => _ref.read(favoritesIntroProvider);

  @override
  Future<void> applyRemote(FavoritesIntroState value) async {
    _ref
        .read(favoritesIntroProvider.notifier)
        .applySynced(
          seen: value.seen,
          pickerPremiumDismissed: value.pickerPremiumDismissed,
        );
  }

  @override
  bool hasField(pb.SyncedPreferences message) => message.hasDismissedUpsells();

  @override
  pb.DismissedUpsells readSubMessage(pb.SyncedPreferences message) =>
      message.dismissedUpsells;

  @override
  FavoritesIntroState fromProto(pb.DismissedUpsells proto) =>
      FavoritesIntroState(
        seen: proto.favoritesIntro,
        pickerPremiumDismissed: proto.pickerPremium,
      );

  @override
  void writeProto(pb.DismissedUpsells proto, FavoritesIntroState local) {
    proto
      ..favoritesIntro = local.seen
      ..pickerPremium = local.pickerPremiumDismissed;
  }

  @override
  pb.DismissedUpsells createEmptyProto() => pb.DismissedUpsells();

  @override
  pb.SyncedPreferences wrapProto(pb.DismissedUpsells proto) =>
      pb.SyncedPreferences(dismissedUpsells: proto);

  @override
  bool statesEqual(FavoritesIntroState a, FavoritesIntroState b) =>
      a.seen == b.seen && a.pickerPremiumDismissed == b.pickerPremiumDismissed;
}
