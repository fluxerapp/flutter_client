import 'dart:async';

import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_semantics.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

String? quickSwitcherSelectionAnnouncement(
  FluxerLocalizations l10n,
  QuickSwitcherState state,
) {
  final int index = state.selectedIndex;
  if (index < 0 || index >= state.results.length) {
    return null;
  }
  final QuickSwitcherResult result = state.results[index];
  if (!isQuickSwitcherExecutable(result)) {
    return null;
  }
  int position = 0;
  int count = 0;
  for (int i = 0; i < state.results.length; i++) {
    if (!isQuickSwitcherExecutable(state.results[i])) {
      continue;
    }
    count++;
    if (i == index) {
      position = count;
    }
  }
  final String label = quickSwitcherResultSemanticLabel(
    l10n,
    result,
    unreadState: quickSwitcherUnreadStateForResult(
      result: result,
      unreadByChannelId: state.unreadByChannelId,
      isActive: false,
    ),
  );
  final String query = state.query.trim();
  return query.isEmpty
      ? l10n.quickSwitcherSuggestion(label, position, count)
      : l10n.quickSwitcherSuggestionForQuery(query, label, position, count);
}

const Duration _kResultCountAnnounceDelay = Duration(milliseconds: 600);

Timer scheduleQuickSwitcherResultCountAnnouncement(
  BuildContext context,
  QuickSwitcherState Function() readState,
) => Timer(_kResultCountAnnounceDelay, () {
  if (!context.mounted) {
    return;
  }
  final QuickSwitcherState state = readState();
  if (state.query.trim().isEmpty) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (state.isLoadingMembers) {
    announceForScreenReader(context, l10n.quickSwitcherSearchingPeople);
    return;
  }
  final int count = state.results
      .where((QuickSwitcherResult r) => r is! QuickSwitcherHeaderResult)
      .length;
  final String? suggestion = quickSwitcherSelectionAnnouncement(l10n, state);
  announceForScreenReader(
    context,
    count == 0
        ? l10n.quickSwitcherNoMatchesFound
        : <String>[
            l10n.navA11yQuickSwitcherResultCount(count),
            ?suggestion,
          ].join('. '),
  );
});
