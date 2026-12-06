import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_view.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';

StageLiveCardCandidate? pickStageLiveCard({
  required Iterable<StageLiveCardCandidate> candidates,
  required String? connectedChannelId,
  required bool Function(String key) isDismissed,
  required bool Function(String channelId) canView,
}) {
  StageLiveCardCandidate? best;
  for (final StageLiveCardCandidate candidate in candidates) {
    final StageInstance instance = candidate.instance;
    if (isDismissed(instance.id) || !canView(instance.channelId)) {
      continue;
    }
    if (best == null || _isBetter(candidate, best, connectedChannelId)) {
      best = candidate;
    }
  }
  return best;
}

bool _isBetter(
  StageLiveCardCandidate a,
  StageLiveCardCandidate b,
  String? connectedChannelId,
) {
  final int aRank = a.instance.channelId == connectedChannelId ? 0 : 1;
  final int bRank = b.instance.channelId == connectedChannelId ? 0 : 1;
  if (aRank != bRank) {
    return aRank < bRank;
  }
  final int aTotal = a.counts.listeners + a.counts.speakers;
  final int bTotal = b.counts.listeners + b.counts.speakers;
  if (aTotal != bTotal) {
    return aTotal > bTotal;
  }
  return a.position < b.position;
}

StageLiveCardView stageLiveCardView(
  StageLiveCardKind kind,
  String channelId,
  String topic,
  String dismissKey, {
  bool rememberDismiss = true,
}) => (
  key: '${kind.name}:$channelId:$dismissKey',
  kind: kind,
  channelId: channelId,
  topic: topic,
  dismissKey: dismissKey,
  rememberDismiss: rememberDismiss,
);

({StageLiveCardView? desired, bool forgetRemembered}) resolveStageLiveCard({
  required StageLiveCardCandidate? live,
  required StageInstance? remembered,
  required String? connectedChannelId,
  required String? connectionId,
  required bool Function(String key) isDismissed,
  required bool Function(String channelId) canView,
  required bool Function(String channelId) hasEnded,
  required bool Function(String channelId) isLive,
}) {
  StageLiveCardView? desired;
  bool forget = false;
  if (live != null) {
    desired = stageLiveCardView(
      StageLiveCardKind.live,
      live.instance.channelId,
      live.instance.topic,
      live.instance.id,
    );
  }
  if (desired == null && remembered != null) {
    final String channelId = remembered.channelId;
    if (!canView(channelId) || isDismissed(remembered.id)) {
      forget = true;
    } else if (connectedChannelId == channelId) {
      desired = stageLiveCardView(
        StageLiveCardKind.waiting,
        channelId,
        '',
        remembered.id,
      );
    } else if (hasEnded(channelId)) {
      desired = stageLiveCardView(
        StageLiveCardKind.ended,
        channelId,
        remembered.topic,
        remembered.id,
      );
    } else {
      forget = true;
    }
  }
  final String? connected = connectedChannelId;
  if (desired == null && connected != null && !isLive(connected)) {
    final String dismissKey = '$connected:${connectionId ?? ''}';
    if (!isDismissed(dismissKey)) {
      desired = stageLiveCardView(
        StageLiveCardKind.waiting,
        connected,
        '',
        dismissKey,
        rememberDismiss: false,
      );
    }
  }
  return (desired: desired, forgetRemembered: forget);
}

StageLiveCardAction resolveStageLiveCardAction({
  required StageLiveCardKind kind,
  required bool hidden,
  required bool inStage,
  required StageRole role,
  required bool canConnect,
  required bool moderator,
  required bool pending,
  required bool viewing,
  required bool canManageSpeakers,
  required bool canRequestToSpeak,
}) {
  final bool live = kind == StageLiveCardKind.live;
  if (hidden) {
    return StageLiveCardAction.show;
  }
  if (!live &&
      moderator &&
      canConnect &&
      (kind == StageLiveCardKind.ended || inStage)) {
    return StageLiveCardAction.start;
  }
  if (live && canConnect && !inStage) {
    return pending ? StageLiveCardAction.joining : StageLiveCardAction.join;
  }
  if (!viewing) {
    return StageLiveCardAction.open;
  }
  if (live && inStage) {
    switch (role) {
      case StageRole.requesting:
        return StageLiveCardAction.cancelRequest;
      case StageRole.invited:
        return StageLiveCardAction.accept;
      case StageRole.audience when canManageSpeakers:
        return StageLiveCardAction.speak;
      case StageRole.audience when canRequestToSpeak:
        return StageLiveCardAction.request;
      case StageRole.audience:
      case StageRole.speaker:
        break;
    }
  }
  if (!inStage) {
    return StageLiveCardAction.viewing;
  }
  return role == StageRole.speaker
      ? StageLiveCardAction.onStage
      : StageLiveCardAction.listening;
}
