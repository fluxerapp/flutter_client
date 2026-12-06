import 'package:flutter/foundation.dart';

@immutable
class StageLiveCardDismissalState {
  const StageLiveCardDismissalState({
    this.remembered = const <String>[],
    this.session = const <String>[],
    this.onCard = const <String, int>{},
  });

  static const StageLiveCardDismissalState empty =
      StageLiveCardDismissalState();

  final List<String> remembered;
  final List<String> session;
  final Map<String, int> onCard;

  bool isDismissed(String key) =>
      remembered.contains(key) || session.contains(key);

  bool isOnCard(String channelId) => (onCard[channelId] ?? 0) > 0;

  StageLiveCardDismissalState copyWith({
    List<String>? remembered,
    List<String>? session,
    Map<String, int>? onCard,
  }) => StageLiveCardDismissalState(
    remembered: remembered ?? this.remembered,
    session: session ?? this.session,
    onCard: onCard ?? this.onCard,
  );

  @override
  bool operator ==(Object other) =>
      other is StageLiveCardDismissalState &&
      listEquals(other.remembered, remembered) &&
      listEquals(other.session, session) &&
      mapEquals(other.onCard, onCard);

  @override
  int get hashCode => Object.hash(
    Object.hashAll(remembered),
    Object.hashAll(session),
    Object.hashAll(
      onCard.entries.map(
        (MapEntry<String, int> e) => Object.hash(e.key, e.value),
      ),
    ),
  );
}
