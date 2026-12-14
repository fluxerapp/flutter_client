import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/domain/filter_eligibility.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/selection.dart';

const SearchFilterEligibility _dm = SearchFilterEligibility(
  isInGuildChannel: false,
);

({HeaderSearchSelection selection, List<String> users, int channels}) _resolve(
  String word, {
  bool focused = true,
  SearchFilterEligibility eligibility = _dm,
}) {
  final HeaderSearchSelection selection = HeaderSearchSelection();
  final List<String> users = <String>[];
  int channels = 0;
  selection.resolve(
    focused: focused,
    word: word,
    eligibility: eligibility,
    onUserQuery: users.add,
    onChannels: () => channels++,
  );
  return (selection: selection, users: users, channels: channels);
}

void main() {
  test('picks the mode from the word at the caret', () {
    expect(_resolve('').selection.mode, SearchAutocompleteMode.history);
    expect(_resolve('fr').selection.mode, SearchAutocompleteMode.filters);
    expect(
      _resolve('has:').selection.mode,
      SearchAutocompleteMode.filterValues,
    );
    expect(_resolve('before:').selection.mode, SearchAutocompleteMode.dates);
    expect(
      _resolve('', focused: false).selection.mode,
      SearchAutocompleteMode.none,
    );
  });

  test('loads users and channels for the modes that need them', () {
    final users = _resolve('from:ad');
    expect(users.selection.mode, SearchAutocompleteMode.users);
    expect(users.users, <String>['ad']);

    final channels = _resolve('in:');
    expect(channels.selection.mode, SearchAutocompleteMode.channels);
    expect(channels.channels, 1);

    final plain = _resolve('zzzz');
    expect(plain.selection.mode, SearchAutocompleteMode.plaintext);
    expect(plain.users, <String>['zzzz']);
    expect(plain.channels, 1);
  });

  test('hides the channel filter in dms for streamer mode', () {
    final result = _resolve(
      'in:',
      eligibility: const SearchFilterEligibility(
        isInGuildChannel: false,
        hidePersonalInformation: true,
      ),
    );
    expect(result.selection.mode, SearchAutocompleteMode.none);
  });

  test('value modes preselect the first row and keep the filter term', () {
    final HeaderSearchSelection selection = _resolve('before:ye').selection;
    expect(selection.showsKeyboardFocus, isTrue);
    expect(selection.highlightedIndex(<int>[1, 2, 3]), 1);
    expect(selection.activeFilterTerm('before:ye'), 'ye');
  });

  test('clamps the position to the selectable rows', () {
    final HeaderSearchSelection selection = _resolve('fr').selection;
    expect(selection.highlightedIndex(<int>[1, 2]), -1);
    selection.moveTo(5);
    expect(selection.highlightedIndex(<int>[1, 2]), 2);
  });
}
