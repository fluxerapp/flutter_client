class KeybindCheatsheetRowData {
  const KeybindCheatsheetRowData({required this.label, required this.groups});

  final String label;
  final List<List<String>> groups;
}

class KeybindCheatsheetSectionData {
  const KeybindCheatsheetSectionData({required this.title, required this.rows});

  final String title;
  final List<KeybindCheatsheetRowData> rows;
}
