import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';

StageLiveCardCandidate? pickStageLiveCard({
  required Iterable<StageLiveCardCandidate> candidates,
  required String? connectedChannelId,
  required Set<String> dismissedInstanceIds,
  required bool Function(String channelId) canView,
}) {
  StageLiveCardCandidate? best;
  for (final StageLiveCardCandidate candidate in candidates) {
    final StageInstance instance = candidate.instance;
    if (instance.channelId == connectedChannelId ||
        dismissedInstanceIds.contains(instance.id) ||
        !canView(instance.channelId)) {
      continue;
    }
    if (best == null || _isBetter(candidate, best)) {
      best = candidate;
    }
  }
  return best;
}

bool _isBetter(StageLiveCardCandidate a, StageLiveCardCandidate b) {
  final int aTotal = a.counts.listeners + a.counts.speakers;
  final int bTotal = b.counts.listeners + b.counts.speakers;
  if (aTotal != bTotal) {
    return aTotal > bTotal;
  }
  return a.position < b.position;
}
