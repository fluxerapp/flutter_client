enum SearchTokenKind {
  from('from'),
  mentions('mentions'),
  channel('in'),
  has('has'),
  before('before'),
  during('during'),
  after('after'),
  pinned('pinned'),
  authorType('author-type');

  const SearchTokenKind(this.key);

  final String key;

  bool get isUser => this == from || this == mentions;

  bool get isDate => this == before || this == during || this == after;

  static SearchTokenKind? fromKey(String key) {
    final String normalized = key.trim().toLowerCase();
    if (normalized == 'on') {
      return SearchTokenKind.during;
    }
    for (final SearchTokenKind kind in values) {
      if (kind.key == normalized) {
        return kind;
      }
    }
    return null;
  }
}
