import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/clear_button.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/focusable_token.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/input.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchField extends StatefulWidget {
  const ChannelSearchField({
    required this.controller,
    required this.focusNode,
    required this.tokens,
    required this.guildId,
    required this.hintText,
    required this.isSearching,
    required this.onSubmitted,
    required this.onRemoveToken,
    required this.onClear,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final List<SearchToken> tokens;
  final String? guildId;
  final String hintText;
  final bool isSearching;
  final ValueChanged<String> onSubmitted;
  final ValueChanged<SearchToken> onRemoveToken;
  final VoidCallback onClear;

  @override
  State<ChannelSearchField> createState() => _ChannelSearchFieldState();
}

class _ChannelSearchFieldState extends State<ChannelSearchField> {
  static const double _kHeight = 42;
  static const double _kLeadingSize = 16;

  final ScrollController _tokenScroll = ScrollController();
  final Map<String, FocusNode> _chipFocusNodes = <String, FocusNode>{};

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(ChannelSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_onFocusChanged);
      widget.focusNode.addListener(_onFocusChanged);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    _tokenScroll.dispose();
    for (final FocusNode node in _chipFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _onFocusChanged() => setState(() {});

  FocusNode _chipFocusNode(SearchToken token) => _chipFocusNodes.putIfAbsent(
    token.signature,
    () => FocusNode(debugLabel: 'search-token-${token.signature}'),
  );

  void _pruneChipFocusNodes() {
    final Set<String> live = <String>{
      for (final SearchToken token in widget.tokens) token.signature,
    };
    final List<String> stale = <String>[
      for (final String key in _chipFocusNodes.keys)
        if (!live.contains(key)) key,
    ];
    for (final String key in stale) {
      final FocusNode node = _chipFocusNodes.remove(key)!;
      WidgetsBinding.instance.addPostFrameCallback((_) => node.dispose());
    }
  }

  bool get _caretAtStart {
    final TextSelection selection = widget.controller.selection;
    return widget.controller.text.isEmpty ||
        (selection.isValid && selection.isCollapsed && selection.start == 0);
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (widget.tokens.isEmpty || !_caretAtStart) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      widget.onRemoveToken(widget.tokens.last);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft &&
        Directionality.of(context) == TextDirection.ltr) {
      _chipFocusNode(widget.tokens.last).requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _focusChipAt(int index) {
    if (index < 0 || index >= widget.tokens.length) {
      widget.focusNode.requestFocus();
      return;
    }
    _chipFocusNode(widget.tokens[index]).requestFocus();
  }

  KeyEventResult _onChipKeyEvent(int index, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    if (key == LogicalKeyboardKey.backspace ||
        key == LogicalKeyboardKey.delete) {
      final SearchToken token = widget.tokens[index];
      final int next = key == LogicalKeyboardKey.backspace ? index - 1 : index;
      widget.onRemoveToken(token);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        if (next < 0 || next >= widget.tokens.length) {
          widget.focusNode.requestFocus();
        } else {
          _focusChipAt(next);
        }
      });
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      _focusChipAt(rtl ? index + 1 : index - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight) {
      _focusChipAt(rtl ? index - 1 : index + 1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    _pruneChipFocusNodes();
    final colors = context.colors;
    final layout = context.layout;
    final bool focused = widget.focusNode.hasFocus;
    final Color fill = Theme.of(context).brightness == Brightness.light
        ? Color.lerp(colors.backgroundPrimary, Colors.black, 0.06)!
        : Color.lerp(colors.backgroundSecondaryAlt, Colors.black, 0.12)!;
    return AnimatedContainer(
      duration: context.motion.fast,
      curve: context.motion.curve,
      height: _kHeight,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: layout.radiusLg,
        border: Border.all(
          color: focused
              ? colors.brandPrimary
              : colors.backgroundModifierAccent,
        ),
      ),
      child: Row(
        children: <Widget>[
          const SizedBox(width: 13),
          SizedBox.square(
            dimension: _kLeadingSize,
            child: widget.isSearching
                ? const FittedBox(
                    key: ValueKey<String>('search-field-spinner'),
                    child: FluxerLoadingSpinner(
                      size: FluxerLoadingSpinnerSize.small,
                    ),
                  )
                : PhosphorIcon(
                    PhosphorIconsBold.magnifyingGlass,
                    size: _kLeadingSize,
                    color: colors.textTertiary,
                  ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return Row(
                  children: <Widget>[
                    if (widget.tokens.isNotEmpty) ...<Widget>[
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: constraints.maxWidth * 0.7,
                        ),
                        child: SingleChildScrollView(
                          controller: _tokenScroll,
                          scrollDirection: Axis.horizontal,
                          reverse: true,
                          child: Row(
                            children: <Widget>[
                              for (final (int index, SearchToken token)
                                  in widget.tokens.indexed) ...<Widget>[
                                if (index > 0) const SizedBox(width: 4),
                                ChannelSearchFocusableToken(
                                  token: token,
                                  guildId: widget.guildId,
                                  focusNode: _chipFocusNode(token),
                                  onKeyEvent: (KeyEvent event) =>
                                      _onChipKeyEvent(index, event),
                                  onRemove: () => widget.onRemoveToken(token),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                    Expanded(
                      child: ChannelSearchInput(
                        controller: widget.controller,
                        focusNode: widget.focusNode,
                        hintText: widget.tokens.isEmpty
                            ? widget.hintText
                            : null,
                        onSubmitted: widget.onSubmitted,
                        onKeyEvent: _onKeyEvent,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          ChannelSearchClearButton(
            controller: widget.controller,
            hasTokens: widget.tokens.isNotEmpty,
            onClear: widget.onClear,
          ),
        ],
      ),
    );
  }
}
