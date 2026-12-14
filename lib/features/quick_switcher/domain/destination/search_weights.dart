import 'dart:math' as math;

import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_item.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_kind.dart';

const double _kFriendBoost = 0.2;
const double _kOpenDmBoost = 0.1;

class DestinationSearchWeights {
  const DestinationSearchWeights({
    this.users = const <String, double>{},
    this.groupDms = const <String, double>{},
    this.guilds = const <String, double>{},
    this.textChannels = const <String, double>{},
    this.voiceChannels = const <String, double>{},
  });

  final Map<String, double> users;
  final Map<String, double> groupDms;
  final Map<String, double> guilds;
  final Map<String, double> textChannels;
  final Map<String, double> voiceChannels;
}

DestinationSearchWeights buildDestinationSearchWeights({
  required Iterable<String> dmUserIds,
  required List<DestinationFrequentItem> frequent,
  required Iterable<String> friendIds,
}) {
  final double maxScore = frequent.fold<double>(
    0,
    (double max, DestinationFrequentItem item) => math.max(max, item.score),
  );
  final Map<String, double> users = <String, double>{};
  final Map<String, double> groupDms = <String, double>{};
  final Map<String, double> guilds = <String, double>{};
  final Map<String, double> textChannels = <String, double>{};
  final Map<String, double> voiceChannels = <String, double>{};
  for (final DestinationFrequentItem item in frequent) {
    final double weight = maxScore > 0 ? 1 + item.score / maxScore : 1;
    switch (item.kind) {
      case DestinationFrequentKind.dm:
        final String? recipientId = item.recipientId;
        if (recipientId != null) {
          users[recipientId] = weight;
        }
      case DestinationFrequentKind.groupDm:
        groupDms[item.id] = weight;
      case DestinationFrequentKind.guild:
        guilds[item.id] = weight;
      case DestinationFrequentKind.text:
        textChannels[item.id] = weight;
      case DestinationFrequentKind.voice:
        voiceChannels[item.id] = weight;
      case DestinationFrequentKind.other:
        break;
    }
  }
  for (final String friendId in friendIds) {
    users[friendId] = (users[friendId] ?? 1) + _kFriendBoost;
  }
  for (final String userId in dmUserIds) {
    users[userId] = (users[userId] ?? 1) + _kOpenDmBoost;
  }
  return DestinationSearchWeights(
    users: users,
    groupDms: groupDms,
    guilds: guilds,
    textChannels: textChannels,
    voiceChannels: voiceChannels,
  );
}
