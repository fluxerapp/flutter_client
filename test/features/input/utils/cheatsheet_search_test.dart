import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/utils/cheatsheet_search.dart';

void main() {
  const List<KeybindCheatsheetSectionData> sections =
      <KeybindCheatsheetSectionData>[
        KeybindCheatsheetSectionData(
          title: 'One',
          rows: <KeybindCheatsheetRowData>[
            KeybindCheatsheetRowData(
              label: 'Open new tab',
              groups: <List<String>>[
                <String>['⌘', 'T'],
              ],
            ),
            KeybindCheatsheetRowData(
              label: 'Mute',
              groups: <List<String>>[
                <String>['Ctrl', 'Shift', 'M'],
              ],
            ),
          ],
        ),
        KeybindCheatsheetSectionData(
          title: 'Two',
          rows: <KeybindCheatsheetRowData>[
            KeybindCheatsheetRowData(
              label: 'Search',
              groups: <List<String>>[
                <String>['⌘', 'K'],
              ],
            ),
          ],
        ),
      ];

  List<String> search(String query) => <String>[
    for (final KeybindCheatsheetSectionData section in searchCheatsheet(
      sections,
      query,
    ))
      for (final KeybindCheatsheetRowData row in section.rows) row.label,
  ];

  test('finds shortcuts by name', () {
    expect(search('NEW t'), <String>['Open new tab']);
    expect(search('  '), hasLength(3));
  });

  test('finds shortcuts by their keys, also by the name of a Mac key', () {
    expect(search('cmd+k'), <String>['Search']);
    expect(search('shift ctrl m'), <String>['Mute']);
    expect(search('command'), <String>['Open new tab', 'Search']);
  });

  test('drops sections without a match', () {
    expect(searchCheatsheet(sections, 'mute'), hasLength(1));
    expect(search('nothing'), isEmpty);
  });
}
