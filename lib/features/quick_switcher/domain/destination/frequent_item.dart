import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_kind.dart';

class DestinationFrequentItem {
  const DestinationFrequentItem({
    required this.id,
    required this.kind,
    required this.score,
    this.recipientId,
  });

  final String id;
  final DestinationFrequentKind kind;
  final double score;
  final String? recipientId;
}
