import 'package:flutter/widgets.dart';
import 'package:fluxer_markdown/src/utils/ansi_palette.dart';
import 'package:material_ui/material_ui.dart';

enum FluxerGuildNavigationType { roles }

FluxerGuildNavigationType? parseFluxerGuildNavigationType(String raw) {
  return switch (raw) {
    'roles' => FluxerGuildNavigationType.roles,
    _ => null,
  };
}

enum FluxerAlertType { note, tip, important, warning, caution }

FluxerAlertType? tryParseFluxerAlertType(String raw) {
  return switch (raw.toUpperCase()) {
    'NOTE' => FluxerAlertType.note,
    'TIP' => FluxerAlertType.tip,
    'IMPORTANT' => FluxerAlertType.important,
    'WARNING' => FluxerAlertType.warning,
    'CAUTION' => FluxerAlertType.caution,
    _ => null,
  };
}

typedef FluxerUnicodeEmojiUrlBuilder = String? Function(String unicode);
typedef FluxerCustomEmojiUrlBuilder =
    String Function({
      required String id,
      required bool animated,
      required int size,
    });
typedef FluxerMentionBuilder =
    Widget Function(BuildContext context, String id, TextStyle style);
typedef FluxerEveryoneMentionBuilder =
    Widget Function(BuildContext context, String label, TextStyle style);
typedef FluxerCommandMentionBuilder =
    Widget Function(
      BuildContext context,
      String command,
      String applicationId,
      TextStyle style,
    );
typedef FluxerGuildNavigationMentionBuilder =
    Widget Function(
      BuildContext context,
      FluxerGuildNavigationType type,
      TextStyle style,
    );
typedef FluxerLinkWidgetBuilder =
    Widget? Function(BuildContext context, String href, TextStyle style);
typedef FluxerLinkTapHandler =
    Future<void> Function(BuildContext context, String href);
typedef FluxerMaskedLinkHoverHandler =
    void Function(
      BuildContext context,
      String href,
      PointerEvent event, {
      required bool entered,
    });
typedef FluxerAlertBuilder =
    Widget Function(
      BuildContext context,
      FluxerAlertType type,
      Widget body,
      TextStyle baseStyle,
    );
typedef FluxerSpoilerSyncKeyNormalizer = String? Function(String raw);
typedef FluxerCodeCopyHandler =
    void Function(BuildContext context, String code);
typedef FluxerTimestampFormatter =
    String Function(DateTime localDateTime, String style);
typedef FluxerSelectionContextMenuBuilder =
    Widget Function(
      BuildContext context,
      SelectableRegionState selectableRegionState,
    );

class FluxerMarkdownEmoji {
  const FluxerMarkdownEmoji({
    required this.name,
    this.id,
    this.animated = false,
  });

  final String? id;
  final String name;
  final bool animated;
}

typedef FluxerEmojiInteractionBuilder =
    Widget Function(
      BuildContext context,
      FluxerMarkdownEmoji emoji,
      Widget child, {
      required bool inlinePreview,
    });

class FluxerSpoilerSyncController extends ChangeNotifier {
  final Set<String> _revealedKeys = <String>{};
  var _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  bool isRevealed(Iterable<String> keys) {
    if (_isDisposed) {
      return false;
    }
    return keys.any(_revealedKeys.contains);
  }

  void reveal(Iterable<String> keys) {
    if (_isDisposed) {
      return;
    }
    var changed = false;
    for (final key in keys) {
      if (key.isEmpty) {
        continue;
      }
      changed = _revealedKeys.add(key) || changed;
    }
    if (changed) {
      notifyListeners();
    }
  }
}

class FluxerMarkdownConfig {
  const FluxerMarkdownConfig({
    required this.unicodeEmojiUrlBuilder,
    required this.customEmojiUrlBuilder,
    this.unicodeEmojiMatcher,
    this.animateCustomEmoji = true,
    this.linkColor,
    this.blockquoteBorderColor,
    this.blockquoteTextColor,
    this.subtextTextColor,
    this.inlineCodeBackgroundColor,
    this.inlineCodeTextColor,
    this.codeTextStyle,
    this.tableBorderColor,
    this.tableHeaderBackgroundColor,
    this.tableHeaderTextColor,
    this.tableRowOddBackgroundColor,
    this.tableRowEvenBackgroundColor,
    this.tableBorderRadius,
    this.spoilerBackgroundColor,
    this.internalLinkPattern,
    this.userMentionBuilder,
    this.channelMentionBuilder,
    this.roleMentionBuilder,
    this.everyoneMentionBuilder,
    this.commandMentionBuilder,
    this.guildNavigationMentionBuilder,
    this.linkWidgetBuilder,
    this.onTapLink,
    this.onMiddleClickLink,
    this.onMaskedLinkHover,
    this.alertBuilder,
    this.spoilersInitiallyRevealed = false,
    this.spoilerHiddenSemanticsLabel,
    this.spoilerSyncController,
    this.spoilerSyncKeyNormalizer,
    this.onCopyCode,
    this.timestampFormatter,
    this.selectionContextMenuBuilder,
    this.emojiInteractionBuilder,
    this.alwaysUnderlineLinks = false,
    this.dimStrikethroughText = true,
    this.disableInteractions = false,
    this.ansiPalette,
    this.highlightTerms = const <String>[],
    this.highlightBackgroundColor,
  });

  final FluxerUnicodeEmojiUrlBuilder unicodeEmojiUrlBuilder;
  final FluxerCustomEmojiUrlBuilder customEmojiUrlBuilder;
  final Object? unicodeEmojiMatcher;
  final bool animateCustomEmoji;
  final Color? linkColor;
  final Color? blockquoteBorderColor;
  final Color? blockquoteTextColor;
  final Color? subtextTextColor;
  final Color? inlineCodeBackgroundColor;
  final Color? inlineCodeTextColor;
  final TextStyle? codeTextStyle;
  final Color? tableBorderColor;
  final Color? tableHeaderBackgroundColor;
  final Color? tableHeaderTextColor;
  final Color? tableRowOddBackgroundColor;
  final Color? tableRowEvenBackgroundColor;
  final BorderRadius? tableBorderRadius;
  final Color? spoilerBackgroundColor;
  final RegExp? internalLinkPattern;
  final FluxerMentionBuilder? userMentionBuilder;
  final FluxerMentionBuilder? channelMentionBuilder;
  final FluxerMentionBuilder? roleMentionBuilder;
  final FluxerEveryoneMentionBuilder? everyoneMentionBuilder;
  final FluxerCommandMentionBuilder? commandMentionBuilder;
  final FluxerGuildNavigationMentionBuilder? guildNavigationMentionBuilder;
  final FluxerLinkWidgetBuilder? linkWidgetBuilder;
  final FluxerLinkTapHandler? onTapLink;
  final FluxerLinkTapHandler? onMiddleClickLink;
  final FluxerMaskedLinkHoverHandler? onMaskedLinkHover;
  final FluxerAlertBuilder? alertBuilder;
  final bool spoilersInitiallyRevealed;
  final String? spoilerHiddenSemanticsLabel;
  final FluxerSpoilerSyncController? spoilerSyncController;
  final FluxerSpoilerSyncKeyNormalizer? spoilerSyncKeyNormalizer;
  final FluxerCodeCopyHandler? onCopyCode;
  final FluxerTimestampFormatter? timestampFormatter;
  final FluxerSelectionContextMenuBuilder? selectionContextMenuBuilder;
  final FluxerEmojiInteractionBuilder? emojiInteractionBuilder;
  final bool alwaysUnderlineLinks;
  final bool dimStrikethroughText;
  final bool disableInteractions;
  final AnsiPalette? ansiPalette;
  final List<String> highlightTerms;
  final Color? highlightBackgroundColor;

  Object get layoutCacheKey => (
    animateCustomEmoji,
    linkColor,
    blockquoteBorderColor,
    blockquoteTextColor,
    subtextTextColor,
    inlineCodeBackgroundColor,
    inlineCodeTextColor,
    codeTextStyle,
    tableBorderColor,
    tableHeaderBackgroundColor,
    tableHeaderTextColor,
    tableRowOddBackgroundColor,
    tableRowEvenBackgroundColor,
    tableBorderRadius,
    spoilerBackgroundColor,
    spoilersInitiallyRevealed,
    spoilerHiddenSemanticsLabel,
    alwaysUnderlineLinks,
    dimStrikethroughText,
    disableInteractions,
    ansiPalette,
    spoilerSyncController,
    unicodeEmojiMatcher,
    internalLinkPattern,
    selectionContextMenuBuilder,
    highlightTerms.join('\u0000'),
    highlightBackgroundColor,
  );
}
