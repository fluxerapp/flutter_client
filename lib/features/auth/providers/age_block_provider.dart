import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'age_block_provider.g.dart';

@riverpod
AgeBlockStatus authInstanceAgeBlock(Ref ref) {
  ref.watch(ageBlocksProvider);
  return ref
      .read(ageBlocksProvider.notifier)
      .statusFor(ref.watch(authInstanceSnapshotProvider));
}
