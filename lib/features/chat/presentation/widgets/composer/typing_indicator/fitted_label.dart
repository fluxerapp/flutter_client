import 'dart:math' as math;

import 'package:fluxer_app/features/chat/utils/composer/typing_indicator_fit.dart';
import 'package:fluxer_app/features/chat/utils/composer/typing_indicator_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:material_ui/material_ui.dart' as material;

typedef TypingLabelName = ({String text, Color color});

class TypingIndicatorFittedLabel extends StatelessWidget {
  const TypingIndicatorFittedLabel({
    required this.total,
    required this.names,
    required this.style,
    super.key,
  });

  static const double _kNameMaxWidth = 256;
  static const double _kNameMinWidth = 64;
  static const double _kSingleNameMinWidth = 24;
  static const double _kOverflowSlack = 2;

  final int total;
  final List<TypingLabelName> names;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextDirection textDirection = Directionality.of(context);
    final TextStyle baseStyle = DefaultTextStyle.of(context).style.merge(style);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double available = constraints.maxWidth - _kOverflowSlack;
        double measure(InlineSpan span) {
          final TextPainter painter = TextPainter(
            text: span,
            textDirection: textDirection,
            textScaler: TextScaler.noScaling,
            maxLines: 1,
          )..layout();
          final double width = painter.width;
          painter.dispose();
          return width;
        }

        final String? bulkText = resolveTypingIndicatorBulkText(l10n, total);
        if (bulkText != null) {
          final bool fits =
              measure(TextSpan(text: bulkText, style: baseStyle)) <= available;
          return _text(
            TextSpan(
              text: fits ? bulkText : l10n.typingIndicatorPeopleCount(total),
              style: style,
            ),
          );
        }
        final TextStyle nameStyle = baseStyle.copyWith(
          fontWeight: FontWeight.w600,
        );
        double measureName(String text) =>
            measure(TextSpan(text: text, style: nameStyle));
        final List<String> parts = typingIndicatorNamedTemplate(
          l10n,
          total,
        ).split(kTypingIndicatorNamePlaceholder);
        final double fixedWidth = measure(
          TextSpan(text: parts.join(), style: baseStyle),
        );
        final List<double> nameWidths = <double>[
          for (final TypingLabelName name in names)
            math.min(measureName(name.text), _kNameMaxWidth),
        ];
        final double? fit = fitTypingNameWidthCap(
          nameWidths: nameWidths,
          fixedWidth: fixedWidth,
          availableWidth: available,
          minWidth: total == 1 ? _kSingleNameMinWidth : _kNameMinWidth,
        );
        final double? cap = fit != null
            ? math.min(_kNameMaxWidth, fit)
            : total == 1
            ? _kSingleNameMinWidth
            : null;
        if (cap == null) {
          return _text(
            TextSpan(
              text: l10n.typingIndicatorPeopleCount(total),
              style: style,
            ),
          );
        }
        final List<InlineSpan> spans = <InlineSpan>[];
        for (int i = 0; i < parts.length; i++) {
          if (parts[i].isNotEmpty) {
            spans.add(TextSpan(text: parts[i]));
          }
          if (i < names.length) {
            spans.add(
              TextSpan(
                text: truncateTypingNameToWidth(
                  names[i].text,
                  cap,
                  measureName,
                ),
                style: nameStyle.copyWith(color: names[i].color),
              ),
            );
          }
        }
        return _text(TextSpan(style: style, children: spans));
      },
    );
  }

  Widget _text(InlineSpan span) {
    return material.Text.rich(
      span,
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textScaler: TextScaler.noScaling,
    );
  }
}
