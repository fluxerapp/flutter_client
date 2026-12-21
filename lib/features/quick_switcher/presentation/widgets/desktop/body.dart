import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/scope.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/footer.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/results.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/results_empty_state.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/quick_switcher/utils/announcements.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_context_menu.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_navigation.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherDesktopBody extends ConsumerStatefulWidget {
  const QuickSwitcherDesktopBody({required this.onClose, super.key});

  static const double kWidth = 576;
  static const double _kHeight = 432;
  static const double _kViewportFraction = 0.7;

  final VoidCallback onClose;

  @override
  ConsumerState<QuickSwitcherDesktopBody> createState() =>
      _QuickSwitcherDesktopBodyState();
}

class _QuickSwitcherDesktopBodyState
    extends ConsumerState<QuickSwitcherDesktopBody> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final Map<int, GlobalKey> _rowKeys = <int, GlobalKey>{};
  bool _keyboardNavigating = false;
  Timer? _resultCountAnnounceTimer;

  QuickSwitcher get _notifier => ref.read(quickSwitcherProvider.notifier);

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleQueryChanged);
  }

  @override
  void dispose() {
    _resultCountAnnounceTimer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleQueryChanged() {
    _notifier.setQuery(_controller.text);
  }

  KeyEventResult _handleInputKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.enter &&
        FluxerKeyModifiers.current().controlOrMeta) {
      _confirmSelection(inNewTab: true);
      return KeyEventResult.handled;
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    final bool ctrlOnly =
        keyboard.isControlPressed &&
        !keyboard.isMetaPressed &&
        !keyboard.isAltPressed &&
        !keyboard.isShiftPressed;
    final int delta = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => 1,
      LogicalKeyboardKey.arrowUp => -1,
      LogicalKeyboardKey.keyN when ctrlOnly => 1,
      LogicalKeyboardKey.keyP when ctrlOnly => -1,
      _ => 0,
    };
    if (delta == 0) {
      return KeyEventResult.ignored;
    }
    _keyboardNavigating = true;
    _notifier.moveSelection(delta);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealSelected();
      _announceSelected();
    });
    return KeyEventResult.handled;
  }

  KeyEventResult _handleBodyKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      if (event is KeyDownEvent && _controller.text.isNotEmpty) {
        _controller.clear();
        _focusNode.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (_focusNode.hasFocus) {
      return KeyEventResult.ignored;
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isAltPressed) {
      return KeyEventResult.ignored;
    }
    final String? character = event.character;
    if (character == null ||
        character.isEmpty ||
        character.runes.any((int rune) => rune < 0x20 || rune == 0x7f)) {
      return KeyEventResult.ignored;
    }
    final String text = _controller.text + character;
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _focusNode.requestFocus();
    return KeyEventResult.handled;
  }

  void _announceSelected() {
    if (!mounted) {
      return;
    }
    final String? announcement = quickSwitcherSelectionAnnouncement(
      FluxerLocalizations.of(context),
      ref.read(quickSwitcherProvider),
    );
    if (announcement != null) {
      announceForScreenReader(context, announcement);
    }
  }

  void _scheduleResultCountAnnouncement() {
    _resultCountAnnounceTimer?.cancel();
    _resultCountAnnounceTimer = scheduleQuickSwitcherResultCountAnnouncement(
      context,
      () => ref.read(quickSwitcherProvider),
    );
  }

  void _revealSelected() {
    if (!mounted) {
      return;
    }
    final int index = ref.read(quickSwitcherProvider).selectedIndex;
    final BuildContext? rowContext = _rowKeys[index]?.currentContext;
    if (rowContext == null) {
      return;
    }
    Scrollable.ensureVisible(
      rowContext,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
    Scrollable.ensureVisible(
      rowContext,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    );
  }

  void _execute(QuickSwitcherResult result, {bool inNewTab = false}) {
    if (!isQuickSwitcherExecutable(result)) {
      return;
    }
    unawaited(
      executeQuickSwitcherResult(
        context: context,
        ref: ref,
        result: result,
        onClose: widget.onClose,
        inNewTab: inNewTab,
      ),
    );
  }

  void _confirmSelection({bool inNewTab = false}) {
    final QuickSwitcherState state = ref.read(quickSwitcherProvider);
    if (state.selectedIndex < 0 ||
        state.selectedIndex >= state.results.length) {
      return;
    }
    _execute(state.results[state.selectedIndex], inNewTab: inNewTab);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (
      List<QuickSwitcherResult> results,
      bool hasQuery,
      Map<String, QuickSwitcherUnreadChannel> unreadByChannelId,
      bool isLoading,
      bool otherAccounts,
    ) = ref.watch(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) => (
          s.results,
          s.query.trim().isNotEmpty,
          s.unreadByChannelId,
          s.scope == QuickSwitcherScope.all && s.candidateSets == null,
          s.scope == QuickSwitcherScope.otherAccounts,
        ),
      ),
    );
    ref.listen(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) =>
            (s.query, s.results.length, s.isLoadingMembers),
      ),
      (_, _) => _scheduleResultCountAnnouncement(),
    );
    _rowKeys.removeWhere((int index, GlobalKey _) => index >= results.length);
    return Focus(
      onKeyEvent: _handleBodyKey,
      canRequestFocus: false,
      skipTraversal: true,
      child: SizedBox(
        height: math.min(
          QuickSwitcherDesktopBody._kHeight,
          MediaQuery.sizeOf(context).height *
              QuickSwitcherDesktopBody._kViewportFraction,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(12),
              child: Focus(
                onKeyEvent: _handleInputKey,
                canRequestFocus: false,
                skipTraversal: true,
                child: FluxerInput(
                  controller: _controller,
                  focusNode: _focusNode,
                  hint: l10n.quickSwitcherSearchPlaceholder,
                  autofocus: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  onSubmitted: (_) => _confirmSelection(),
                  desktopFillColor:
                      Theme.of(context).brightness == Brightness.light
                      ? context.colors.backgroundSecondary
                      : context.colors.backgroundPrimary,
                ),
              ),
            ),
            Expanded(
              child: results.isNotEmpty
                  ? QuickSwitcherDesktopResults(
                      results: results,
                      unreadByChannelId: unreadByChannelId,
                      scrollController: _scrollController,
                      rowKey: (int index) =>
                          _rowKeys.putIfAbsent(index, GlobalKey.new),
                      onPointerEnter: (int index) {
                        if (!_keyboardNavigating) {
                          _notifier.setSelectedIndex(index);
                        }
                      },
                      onPointerMove: (int index) {
                        _keyboardNavigating = false;
                        _notifier.setSelectedIndex(index);
                      },
                      onExecute: _execute,
                      onExecuteInNewTab: (QuickSwitcherResult result) =>
                          _execute(result, inNewTab: true),
                      onContextMenu:
                          (QuickSwitcherResult result, Offset position) =>
                              unawaited(
                                showResultContextMenu(
                                  context,
                                  ref,
                                  result: result,
                                  position: position,
                                ),
                              ),
                    )
                  : isLoading
                  ? const Center(child: FluxerLoadingSpinner())
                  : QuickSwitcherResultsEmptyState(
                      hasQuery: hasQuery,
                      otherAccounts: otherAccounts,
                    ),
            ),
            const QuickSwitcherDesktopFooter(),
          ],
        ),
      ),
    );
  }
}
