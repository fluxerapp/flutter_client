import 'package:fluxer_app/features/quick_switcher/domain/destination/result_type.dart';

const double kDestinationScoreScale = 1000;

class DestinationSearchResult {
  const DestinationSearchResult({
    required this.matchedText,
    required this.id,
    required this.score,
    required this.type,
  });

  final String matchedText;
  final String id;
  final double score;
  final DestinationResultType type;

  DestinationSearchResult scaled(double factor) => DestinationSearchResult(
    matchedText: matchedText,
    id: id,
    score: score * factor,
    type: type,
  );
}

int compareDestinationSearchResults(
  DestinationSearchResult left,
  DestinationSearchResult right,
) {
  if (left.score == right.score && left.type == DestinationResultType.user) {
    final int byName = left.matchedText.toLowerCase().compareTo(
      right.matchedText.toLowerCase(),
    );
    if (byName != 0) {
      return byName;
    }
  }
  return right.score.compareTo(left.score);
}
