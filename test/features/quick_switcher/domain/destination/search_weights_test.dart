import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_item.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_kind.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_weights.dart';

void main() {
  test('buildDestinationSearchWeights scales frequent items by heat', () {
    final DestinationSearchWeights weights = buildDestinationSearchWeights(
      dmUserIds: const <String>['7'],
      frequent: const <DestinationFrequentItem>[
        DestinationFrequentItem(
          id: '100',
          kind: DestinationFrequentKind.dm,
          recipientId: '7',
          score: 50,
        ),
        DestinationFrequentItem(
          id: '10',
          kind: DestinationFrequentKind.text,
          score: 100,
        ),
        DestinationFrequentItem(
          id: 'g1',
          kind: DestinationFrequentKind.guild,
          score: 25,
        ),
      ],
      friendIds: const <String>[],
    );

    expect(weights.textChannels['10'], 2);
    expect(weights.users['7'], closeTo(1.6, 1e-9));
    expect(weights.guilds['g1'], 1.25);
  });
}
