import 'package:material_ui/material_ui.dart';

List<String> normalizeSearchHighlightTerms(Iterable<String> terms) {
  final Set<String> normalized = <String>{};
  for (final String term in terms) {
    final String clean = term.trim().toLowerCase();
    if (clean.isNotEmpty) {
      normalized.add(clean);
    }
  }
  return normalized.toList();
}

List<({int start, int end})> searchHighlightRanges(
  String text,
  List<String> terms,
) {
  if (text.isEmpty || terms.isEmpty) {
    return const <({int start, int end})>[];
  }
  final String lower = text.toLowerCase();
  if (lower.length != text.length) {
    return const <({int start, int end})>[];
  }
  final List<({int start, int end})> ranges = <({int start, int end})>[];
  for (final String term in normalizeSearchHighlightTerms(terms)) {
    int from = 0;
    while (from < lower.length) {
      final int index = lower.indexOf(term, from);
      if (index == -1) {
        break;
      }
      ranges.add((start: index, end: index + term.length));
      from = index + term.length;
    }
  }
  if (ranges.length < 2) {
    return ranges;
  }
  ranges.sort((a, b) => a.start.compareTo(b.start));
  final List<({int start, int end})> merged = <({int start, int end})>[
    ranges.first,
  ];
  for (final ({int start, int end}) range in ranges.skip(1)) {
    final ({int start, int end}) last = merged.last;
    if (range.start <= last.end) {
      if (range.end > last.end) {
        merged[merged.length - 1] = (start: last.start, end: range.end);
      }
      continue;
    }
    merged.add(range);
  }
  return merged;
}

InlineSpan highlightSearchTermsSpan(
  String text,
  TextStyle style, {
  required List<String> terms,
  required Color? backgroundColor,
}) {
  if (terms.isEmpty || backgroundColor == null) {
    return TextSpan(text: text, style: style);
  }
  final List<({int start, int end})> ranges = searchHighlightRanges(
    text,
    terms,
  );
  if (ranges.isEmpty) {
    return TextSpan(text: text, style: style);
  }
  final TextStyle highlighted = style.copyWith(
    backgroundColor: backgroundColor,
  );
  final List<InlineSpan> children = <InlineSpan>[];
  int cursor = 0;
  for (final ({int start, int end}) range in ranges) {
    if (range.start > cursor) {
      children.add(TextSpan(text: text.substring(cursor, range.start)));
    }
    children.add(
      TextSpan(
        text: text.substring(range.start, range.end),
        style: highlighted,
      ),
    );
    cursor = range.end;
  }
  if (cursor < text.length) {
    children.add(TextSpan(text: text.substring(cursor)));
  }
  return TextSpan(style: style, children: children);
}
