import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';

const Map<String, List<String>> _kMacKeyNames = <String, List<String>>{
  '⌘': <String>['cmd', 'command'],
  '⌥': <String>['alt', 'option', 'opt'],
  '⇧': <String>['shift'],
  '⌃': <String>['ctrl', 'control'],
};

List<KeybindCheatsheetSectionData> searchCheatsheet(
  List<KeybindCheatsheetSectionData> sections,
  String query,
) {
  final String needle = query.trim().toLowerCase();
  if (needle.isEmpty) {
    return sections;
  }
  final List<String> keys = needle
      .split(RegExp(r'[\s+]+'))
      .where((String key) => key.isNotEmpty)
      .toList();
  return <KeybindCheatsheetSectionData>[
    for (final KeybindCheatsheetSectionData section in sections)
      if (section.rows
              .where(
                (KeybindCheatsheetRowData row) => _matches(row, needle, keys),
              )
              .toList()
          case final List<KeybindCheatsheetRowData> rows when rows.isNotEmpty)
        KeybindCheatsheetSectionData(title: section.title, rows: rows),
  ];
}

bool _matches(KeybindCheatsheetRowData row, String needle, List<String> keys) =>
    row.label.toLowerCase().contains(needle) ||
    keys.isNotEmpty &&
        row.groups.any((List<String> chips) {
          final Set<String> names = <String>{
            for (final String chip in chips) ...<String>[
              chip.toLowerCase(),
              ...?_kMacKeyNames[chip],
            ],
          };
          return keys.every(names.contains);
        });
