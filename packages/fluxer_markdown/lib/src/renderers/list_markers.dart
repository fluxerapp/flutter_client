import 'dart:ui' as ui;

import 'package:fluxer_markdown/src/utils/markup_spacing.dart';
import 'package:material_ui/material_ui.dart';

String unorderedListMarkerForDepth(int depth) {
  return switch (depth % 3) {
    0 => '\u2022',
    1 => '\u25E6',
    2 => '\u25AA',
    _ => '\u2022',
  };
}

String orderedListMarkerForDepth(int index, int depth) {
  return switch (depth % 3) {
    0 => '$index.',
    1 => '${_toAlphaListMarker(index)}.',
    2 => '${_toRomanListMarker(index)}.',
    _ => '$index.',
  };
}

String _toAlphaListMarker(int index) {
  var value = index;
  final StringBuffer buffer = StringBuffer();
  while (value > 0) {
    value--;
    buffer.writeCharCode(97 + (value % 26));
    value ~/= 26;
  }
  return buffer.toString().split('').reversed.join();
}

String _toRomanListMarker(int index) {
  const List<(int, String)> numerals = <(int, String)>[
    (1000, 'm'),
    (900, 'cm'),
    (500, 'd'),
    (400, 'cd'),
    (100, 'c'),
    (90, 'xc'),
    (50, 'l'),
    (40, 'xl'),
    (10, 'x'),
    (9, 'ix'),
    (5, 'v'),
    (4, 'iv'),
    (1, 'i'),
  ];
  var value = index;
  final StringBuffer buffer = StringBuffer();
  for (final (int amount, String symbol) in numerals) {
    while (value >= amount) {
      buffer.write(symbol);
      value -= amount;
    }
  }
  return buffer.toString();
}

double listMarkerColumnWidth({
  required Iterable<String> markers,
  required TextStyle style,
  required TextScaler textScaler,
  required ui.TextDirection textDirection,
}) {
  final TextPainter painter = TextPainter(
    textDirection: textDirection,
    maxLines: 1,
    textScaler: textScaler,
  );
  var maxWidth = 0.0;
  for (final String marker in markers) {
    painter
      ..text = TextSpan(text: marker, style: style)
      ..layout();
    if (painter.width > maxWidth) {
      maxWidth = painter.width;
    }
  }
  painter.dispose();
  return maxWidth + listMarkerGap(style: style, textScaler: textScaler);
}

double listMarkerGap({
  required TextStyle style,
  required TextScaler textScaler,
}) {
  final double fontSize = style.fontSize ?? FluxerMarkupSpacing.rootFontSize;
  return textScaler.scale(fontSize) * 0.25;
}
