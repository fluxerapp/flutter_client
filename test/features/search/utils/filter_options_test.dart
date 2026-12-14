import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/domain/filter_option.dart';
import 'package:fluxer_app/features/search/utils/filter_options.dart';

const SearchFilterEligibility _guild = SearchFilterEligibility(
  isInGuildChannel: true,
);

List<String> _keys(List<SearchFilterOption> options) => <String>[
  for (final SearchFilterOption option in options) option.key,
];

void main() {
  group('filter options', () {
    test('uses the upstream filter keys', () {
      expect(searchFilterOptionForKey('has')?.values, contains('forward'));
      for (final String key in <String>['link', 'filename', 'ext', '-ext']) {
        expect(searchFilterOptionForKey(key), isNotNull);
      }
      for (final String key in <String>[
        'link-from',
        'file-name',
        'file-type',
      ]) {
        expect(searchFilterOptionForKey(key), isNull);
      }
    });

    test('ranks typed filters and caps them at fifteen', () {
      expect(_keys(typedSearchFilterOptions('in', _guild)).first, 'in');
      expect(_keys(typedSearchFilterOptions('e', _guild)).first, 'ext');
      expect(_keys(typedSearchFilterOptions('fi', _guild)), <String>[
        'filename',
      ]);
      expect(typedSearchFilterOptions(':', _guild), hasLength(15));
    });

    test('lists negated filters only after a dash', () {
      expect(
        _keys(typedSearchFilterOptions('-', _guild)),
        everyElement(startsWith('-')),
      );
      expect(_keys(typedSearchFilterOptions('-fr', _guild)), <String>['-from']);
      expect(
        _keys(typedSearchFilterOptions('fr', _guild)),
        isNot(contains('-from')),
      );
    });

    test('offers in: in DMs unless personal information is hidden', () {
      const SearchFilterEligibility dm = SearchFilterEligibility(
        isInGuildChannel: false,
      );
      const SearchFilterEligibility streamer = SearchFilterEligibility(
        isInGuildChannel: false,
        hidePersonalInformation: true,
      );
      expect(_keys(historySearchFilterOptions(dm)), contains('in'));
      expect(
        _keys(historySearchFilterOptions(streamer)),
        isNot(contains('in')),
      );
    });

    test('promotes from, in, has and mentions in the history list', () {
      expect(_keys(historySearchFilterOptions(_guild)).take(4), <String>[
        'from',
        'in',
        'has',
        'mentions',
      ]);
      expect(
        _keys(historySearchFilterOptions(_guild)),
        everyElement(isNot(startsWith('-'))),
      );
    });
  });
}
