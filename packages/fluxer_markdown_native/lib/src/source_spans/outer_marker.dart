import 'package:fluxer_markdown_native/src/source_spans/align_context.dart';
import 'package:fluxer_markdown_native/src/source_spans/source_span.dart';

final class OuterMarker {
  const OuterMarker({
    required this.marker,
    required this.closer,
    required this.format,
  });

  final String marker;
  final String closer;
  final int format;
}

const Map<String, int> _runFormats = <String, int>{
  '*': MdSpanFormat.italic,
  '**': MdSpanFormat.bold,
  '***': MdSpanFormat.italic | MdSpanFormat.bold,
  '_': MdSpanFormat.italic,
  '__': MdSpanFormat.underline,
  '___': MdSpanFormat.italic | MdSpanFormat.bold,
  '~~': MdSpanFormat.strike,
};

final RegExp _trailingLineSpaceRe = RegExp(r'[ \t\r]+$');
final RegExp _markerRe = RegExp('^[*_~|]+');
final RegExp _runRe = RegExp(r'\*+|_+|~+');
final RegExp _openingGapRe = RegExp(r'^[ \t\r\x00]');
final RegExp _closingGapRe = RegExp(r'[ \t\r\x00\\]$');

OuterMarker? findOuterMarker(String source) {
  final lines = source.split('\n');
  final first = lines.indexWhere((line) => line.trim().isNotEmpty);
  final last = lines.lastIndexWhere((line) => line.trim().isNotEmpty);
  if (first < 0 || first == last) {
    return null;
  }
  final opening = lines[first].substring(skipLineSpace(lines[first], 0));
  final marker = _markerRe.firstMatch(opening)?.group(0);
  if (marker == null ||
      marker.contains('|') ||
      _openingGapRe.hasMatch(opening.substring(marker.length))) {
    return null;
  }
  var format = MdSpanFormat.none;
  for (final run in _runRe.allMatches(marker)) {
    final runFormat = _runFormats[run.group(0)];
    if (runFormat == null || format & runFormat != 0) {
      return null;
    }
    format |= runFormat;
  }
  final closer = marker.split('').reversed.join();
  final closing = lines[last].replaceFirst(_trailingLineSpaceRe, '');
  if (!closing.endsWith(closer) ||
      _closingGapRe.hasMatch(
        closing.substring(0, closing.length - closer.length),
      )) {
    return null;
  }
  return OuterMarker(marker: marker, closer: closer, format: format);
}
