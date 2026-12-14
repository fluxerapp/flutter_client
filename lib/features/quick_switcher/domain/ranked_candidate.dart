import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';

class QuickSwitcherRankedCandidate {
  const QuickSwitcherRankedCandidate({
    required this.candidate,
    required this.matchedText,
    required this.score,
  });

  final QuickSwitcherCandidate candidate;
  final String matchedText;
  final double score;
}
