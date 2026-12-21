import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_candidates_provider.dart';

typedef SplitPair = ({TabSplit split, LocationTab right});

final Provider<SplitPair?> splitPairProvider = Provider<SplitPair?>((Ref ref) {
  final ({TabSplit? split, LocationTab? right}) raw = ref.watch(
    locationTabsProvider.select((LocationTabsState state) {
      final TabSplit? split = state.pairedSplit;
      return (
        split: split,
        right: split == null ? null : state.tabWithId(split.rightId),
      );
    }),
  );
  final TabSplit? split = raw.split;
  final LocationTab? right = raw.right;
  if (split == null ||
      right == null ||
      !ref.watch(splitCandidateTabIdsProvider).contains(right.id)) {
    return null;
  }
  return (split: split, right: right);
});
