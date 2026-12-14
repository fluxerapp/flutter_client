import 'package:fluxer_app/shared/utils/unicode_normalization_data.dart';

const int _kHangulBase = 0xAC00;
const int _kLeadBase = 0x1100;
const int _kVowelBase = 0x1161;
const int _kTrailBase = 0x11A7;
const int _kVowelCount = 21;
const int _kTrailCount = 28;
const int _kLeadCount = 19;
const int _kNounCount = _kVowelCount * _kTrailCount;
const int _kSyllableCount = _kLeadCount * _kNounCount;

final Map<int, List<int>> _decompositions = _decodeDecompositions();
final Map<int, int> _compositions = _decodeCompositions();
final List<(int, int, int)> _combiningClasses = _decodeCombiningClasses();

String unicodeNfd(String text) {
  if (_isAscii(text)) {
    return text;
  }
  return String.fromCharCodes(_decompose(text.runes));
}

String unicodeNfc(String text) {
  if (_isAscii(text)) {
    return text;
  }
  return String.fromCharCodes(_compose(_decompose(text.runes)));
}

int _combiningClass(int codePoint) {
  var low = 0;
  var high = _combiningClasses.length - 1;
  while (low <= high) {
    final mid = (low + high) >> 1;
    final (start, end, value) = _combiningClasses[mid];
    if (codePoint < start) {
      high = mid - 1;
    } else if (codePoint > end) {
      low = mid + 1;
    } else {
      return value;
    }
  }
  return 0;
}

bool _isAscii(String text) {
  for (var index = 0; index < text.length; index++) {
    if (text.codeUnitAt(index) > 0x7F) {
      return false;
    }
  }
  return true;
}

List<int> _decompose(Iterable<int> runes) {
  final result = <int>[];
  for (final rune in runes) {
    final syllableIndex = rune - _kHangulBase;
    if (syllableIndex >= 0 && syllableIndex < _kSyllableCount) {
      result
        ..add(_kLeadBase + syllableIndex ~/ _kNounCount)
        ..add(_kVowelBase + (syllableIndex % _kNounCount) ~/ _kTrailCount);
      final trail = syllableIndex % _kTrailCount;
      if (trail != 0) {
        result.add(_kTrailBase + trail);
      }
      continue;
    }
    final mapped = _decompositions[rune];
    if (mapped == null) {
      result.add(rune);
    } else {
      result.addAll(mapped);
    }
  }
  _reorder(result);
  return result;
}

void _reorder(List<int> runes) {
  for (var index = 1; index < runes.length; index++) {
    final current = runes[index];
    final currentClass = _combiningClass(current);
    if (currentClass == 0) {
      continue;
    }
    var position = index;
    while (position > 0) {
      final previousClass = _combiningClass(runes[position - 1]);
      if (previousClass == 0 || previousClass <= currentClass) {
        break;
      }
      runes[position] = runes[position - 1];
      position--;
    }
    runes[position] = current;
  }
}

List<int> _compose(List<int> runes) {
  final result = <int>[];
  var starterIndex = -1;
  var lastClass = 0;
  for (final rune in runes) {
    final runeClass = _combiningClass(rune);
    if (starterIndex >= 0) {
      final adjacent = result.length - 1 == starterIndex;
      if (adjacent || (lastClass != 0 && lastClass < runeClass)) {
        final composed = _composePair(result[starterIndex], rune);
        if (composed != null) {
          result[starterIndex] = composed;
          continue;
        }
      }
    }
    if (runeClass == 0) {
      starterIndex = result.length;
    }
    lastClass = runeClass;
    result.add(rune);
  }
  return result;
}

int? _composePair(int first, int second) {
  final leadIndex = first - _kLeadBase;
  if (leadIndex >= 0 && leadIndex < _kLeadCount) {
    final vowelIndex = second - _kVowelBase;
    if (vowelIndex >= 0 && vowelIndex < _kVowelCount) {
      return _kHangulBase +
          (leadIndex * _kVowelCount + vowelIndex) * _kTrailCount;
    }
  }
  final syllableIndex = first - _kHangulBase;
  if (syllableIndex >= 0 &&
      syllableIndex < _kSyllableCount &&
      syllableIndex % _kTrailCount == 0) {
    final trailIndex = second - _kTrailBase;
    if (trailIndex > 0 && trailIndex < _kTrailCount) {
      return first + trailIndex;
    }
  }
  return _compositions[first << 21 | second];
}

List<int> _parseCodePoints(String encoded) => [
  for (final part in encoded.split(' ')) int.parse(part, radix: 16),
];

Map<int, List<int>> _decodeDecompositions() {
  final result = <int, List<int>>{};
  for (final entry in kCanonicalDecompositions.split(',')) {
    final separator = entry.indexOf(':');
    result[int.parse(entry.substring(0, separator), radix: 16)] =
        _parseCodePoints(entry.substring(separator + 1));
  }
  return result;
}

Map<int, int> _decodeCompositions() {
  final result = <int, int>{};
  for (final entry in kCanonicalCompositions.split(',')) {
    final separator = entry.indexOf(':');
    final pair = _parseCodePoints(entry.substring(0, separator));
    result[pair[0] << 21 | pair[1]] = int.parse(
      entry.substring(separator + 1),
      radix: 16,
    );
  }
  return result;
}

List<(int, int, int)> _decodeCombiningClasses() {
  final result = <(int, int, int)>[];
  for (final entry in kCombiningClasses.split(',')) {
    final separator = entry.indexOf(':');
    final range = entry.substring(0, separator).split('-');
    final start = int.parse(range.first, radix: 16);
    final end = int.parse(range.last, radix: 16);
    result.add((start, end, int.parse(entry.substring(separator + 1))));
  }
  return result;
}
