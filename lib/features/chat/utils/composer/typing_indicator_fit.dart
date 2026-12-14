import 'package:fluxer_app/material_ui.dart';

const String kTypingIndicatorNameEllipsis = '…';

double? typingNameWidthCap(List<double> nameWidths, double budget) {
  final List<double> sorted = List<double>.of(nameWidths)..sort();
  double remaining = budget;
  for (int index = 0; index < sorted.length; index++) {
    final double share = remaining / (sorted.length - index);
    if (sorted[index] > share) {
      return share.floorToDouble();
    }
    remaining -= sorted[index];
  }
  return null;
}

double? fitTypingNameWidthCap({
  required List<double> nameWidths,
  required double fixedWidth,
  required double availableWidth,
  required double minWidth,
}) {
  if (nameWidths.isEmpty) {
    return fixedWidth > availableWidth ? null : double.infinity;
  }
  final double? nameWidthCap = typingNameWidthCap(
    nameWidths,
    availableWidth - fixedWidth,
  );
  if (nameWidthCap == null) {
    return double.infinity;
  }
  return nameWidthCap < minWidth ? null : nameWidthCap;
}

String truncateTypingNameToWidth(
  String name,
  double maxWidth,
  double Function(String text) measure,
) {
  if (measure(name) <= maxWidth) {
    return name;
  }
  final List<String> graphemes = name.characters.toList(growable: false);
  int low = 1;
  int high = graphemes.length - 1;
  String best =
      '${graphemes.isEmpty ? '' : graphemes.first}$kTypingIndicatorNameEllipsis';
  while (low <= high) {
    final int middle = (low + high) ~/ 2;
    final String candidate =
        '${graphemes.take(middle).join().trimRight()}$kTypingIndicatorNameEllipsis';
    if (measure(candidate) <= maxWidth) {
      best = candidate;
      low = middle + 1;
    } else {
      high = middle - 1;
    }
  }
  return best;
}
