enum SearchAutocompleteMode {
  none,
  filters,
  history,
  users,
  channels,
  filterValues,
  dates,
  plaintext;

  bool get isValueMode =>
      this == users ||
      this == channels ||
      this == filterValues ||
      this == dates;
}
