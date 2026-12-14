import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/chip.dart';
import 'package:fluxer_app/features/search/domain/query_token.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/features/search/utils/query/quoting.dart';
import 'package:fluxer_app/features/search/utils/query/tokenizer.dart';
import 'package:fluxer_app/features/search/utils/text_edit.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchQueryController extends TextEditingController {
  ChannelSearchQueryController({super.text});

  static const double _kExcludeFillWeight = 0.92;

  int get caret => selection.isValid ? selection.baseOffset : text.length;

  String get currentWord => resolveSearchCurrentWord(text, caret);

  bool get showsCounter =>
      kChannelSearchInputMaxLength - text.length <=
      kChannelSearchInputMaxLength ~/ 10;

  void setClamped(String next, int cursor) {
    final String clamped = next.length > kChannelSearchInputMaxLength
        ? next.substring(0, kChannelSearchInputMaxLength)
        : next;
    value = TextEditingValue(
      text: clamped,
      selection: TextSelection.collapsed(
        offset: cursor.clamp(0, clamped.length),
      ),
    );
  }

  void replaceToken({
    required String syntax,
    required String tokenValue,
    required bool addSpaceAfter,
  }) {
    final SearchTokenReplacement replacement = replaceSearchTokenAtCursor(
      value: text,
      cursor: caret,
      syntax: syntax,
      tokenValue: tokenValue,
      addSpaceAfter: addSpaceAfter,
    );
    setClamped(replacement.text, replacement.cursor);
  }

  bool deleteChipAtCaret({required bool isForward}) {
    if (!selection.isValid ||
        !selection.isCollapsed ||
        value.isComposingRangeValid) {
      return false;
    }
    final SearchChip? chip = resolveSearchChipDeletion(
      text,
      selection.baseOffset,
      isForward: isForward,
    );
    if (chip == null) {
      return false;
    }
    final String current = text;
    value = TextEditingValue(
      text: current.substring(0, chip.start) + current.substring(chip.end),
      selection: TextSelection.collapsed(offset: chip.start),
    );
    return true;
  }

  void insertChannelFilter(
    String name, {
    required bool Function(String existingName) isSameChannel,
  }) {
    final String display = 'in:${quoteSearchTokenValue(name)}';
    final String current = text;
    SearchQueryToken? existing;
    for (final SearchQueryToken token in tokenizeSearchQuery(current).tokens) {
      if (token.key == 'in' && !token.exclude) {
        existing = token;
        break;
      }
    }
    if (existing == null) {
      final String next = current.isEmpty ? '$display ' : '$display $current';
      setClamped(next, next.length);
      return;
    }
    if (isSameChannel(splitSearchCsv(existing.value).firstOrNull ?? '')) {
      setClamped(current, current.length);
      return;
    }
    final String next =
        current.substring(0, existing.start) +
        display +
        current.substring(existing.end);
    setClamped(next, next.length);
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    required bool withComposing,
    TextStyle? style,
  }) {
    if (text.isEmpty || (withComposing && value.isComposingRangeValid)) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final List<SearchChip> chips = tokenizeSearchQuery(text).chips;
    if (chips.isEmpty) {
      return TextSpan(style: style, text: text);
    }
    final List<InlineSpan> children = <InlineSpan>[];
    int position = 0;
    for (final SearchChip chip in chips) {
      if (chip.start > position) {
        children.add(TextSpan(text: text.substring(position, chip.start)));
      }
      children.add(
        TextSpan(
          text: text.substring(chip.start, chip.end),
          style: _chipStyle(context, chip),
        ),
      );
      position = chip.end;
    }
    if (position < text.length) {
      children.add(TextSpan(text: text.substring(position)));
    }
    return TextSpan(style: style, children: children);
  }

  TextStyle _chipStyle(BuildContext context, SearchChip chip) {
    final colors = context.colors;
    final Color background = chip.exclude
        ? fluxerCssColorMix(
            colors.buttonDangerFill,
            colors.backgroundPrimary,
            _kExcludeFillWeight,
          )
        : colors.backgroundModifierSelected;
    final Color foreground = chip.exclude
        ? colors.buttonDangerText
        : colors.textPrimary;
    return switch (chip.role) {
      SearchChipRole.key => TextStyle(
        backgroundColor: background,
        color: foreground,
        fontWeight: FontWeight.w600,
      ),
      SearchChipRole.value => TextStyle(
        backgroundColor: background,
        color: foreground,
      ),
      SearchChipRole.unappliedValue => TextStyle(
        backgroundColor: background,
        color: chip.exclude ? foreground : colors.textWarning,
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.wavy,
        decorationColor: colors.statusWarning,
      ),
    };
  }
}
