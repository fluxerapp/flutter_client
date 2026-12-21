import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_provider.g.dart';

@riverpod
class GiftInventory extends _$GiftInventory {
  @override
  Future<List<GiftCodeMetadataResponse>> build() {
    return fetchUserGifts(ref.read(fluxerClientProvider));
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final AsyncValue<List<GiftCodeMetadataResponse>> loaded =
        await AsyncValue.guard(
          () => fetchUserGifts(ref.read(fluxerClientProvider)),
        );
    if (ref.mounted) {
      state = loaded;
    }
  }

  Future<void> reload() async {
    final AsyncValue<List<GiftCodeMetadataResponse>> next =
        await AsyncValue.guard(
          () => fetchUserGifts(ref.read(fluxerClientProvider)),
        );
    if (!ref.mounted) {
      return;
    }
    if (next.hasValue || !state.hasValue) {
      state = next;
    }
  }
}

@Riverpod(keepAlive: true)
class GiftInventoryFocus extends _$GiftInventoryFocus {
  @override
  String? build() => null;

  String? get shareCode => state;

  set shareCode(String? value) => state = value;
}
