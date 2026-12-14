import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/host.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/selection.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchKeyboard {
  HeaderSearchKeyboard(this._ref, this._host, this._field);

  final WidgetRef _ref;
  final HeaderSearchFieldHost _host;
  final HeaderSearchFieldController _field;

  HeaderSearchSelection get _selection => _field.selection;

  void _escape() {
    if (_host.suggestionsVisible && _selection.isOpen) {
      _field.dismiss();
    } else if (_field.query.text.isNotEmpty) {
      _field
        ..clearText()
        ..dismiss();
    } else if (_ref.read(channelHeaderSearchProvider).isActive) {
      _field
        ..clear()
        ..dismiss();
    } else {
      _host.unfocus();
    }
  }

  KeyEventResult handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    if (key == LogicalKeyboardKey.backspace ||
        key == LogicalKeyboardKey.delete) {
      return _field.query.deleteChipAtCaret(
            isForward: key == LogicalKeyboardKey.delete,
          )
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.escape) {
      _escape();
      return KeyEventResult.handled;
    }
    final List<HeaderSearchSuggestion> all = _field.entries();
    final List<int> selectable = HeaderSearchFieldController.selectableIndices(
      all,
    );
    final int total = selectable.length;
    final bool enter =
        key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter;
    final bool closed = !_selection.isOpen || total == 0;
    if (enter &&
        (closed ||
            (_selection.mode == SearchAutocompleteMode.plaintext &&
                !_selection.hasNavigated) ||
            !_selection.showsKeyboardFocus)) {
      unawaited(_field.submit());
      return KeyEventResult.handled;
    }
    if (closed) {
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _moveSelection((_selection.position + 1) % total, total);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _moveSelection(
        _selection.position < 0
            ? total - 1
            : (_selection.position - 1 + total) % total,
        total,
      );
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.tab) {
      _selection.setMode(SearchAutocompleteMode.none);
      _host
        ..refresh()
        ..hideSuggestions();
      return KeyEventResult.ignored;
    }
    if (enter) {
      final int index = _selection.selectedIndex(selectable);
      if (index >= 0) {
        _field.applyEntry(all[index]);
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _moveSelection(int position, int total) {
    _selection.moveTo(position);
    _host.refresh();
    announceForScreenReader(
      _host.context,
      FluxerLocalizations.of(
        _host.context,
      ).channelHeaderSearchSuggestionPosition(position + 1, total),
    );
  }
}
