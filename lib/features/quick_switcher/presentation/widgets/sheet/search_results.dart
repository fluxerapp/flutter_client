import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/scope.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/results_empty_state.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/result_row.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/section_header.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_context_menu.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_navigation.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherSheetSearchResults extends ConsumerWidget {
  const QuickSwitcherSheetSearchResults({
    required this.scrollController,
    required this.onClose,
    super.key,
  });

  final ScrollController scrollController;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final QuickSwitcherState state = ref.watch(quickSwitcherProvider);
    final List<QuickSwitcherResult> results = state.results;
    if (results.isEmpty) {
      final bool otherAccounts =
          state.scope == QuickSwitcherScope.otherAccounts;
      return CustomScrollView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: <Widget>[
          SliverPadding(
            padding: FluxerBottomSheet.scrollViewPadding(context),
            sliver: SliverFillRemaining(
              hasScrollBody: false,
              child: state.candidateSets == null && !otherAccounts
                  ? const Center(child: FluxerLoadingSpinner())
                  : QuickSwitcherResultsEmptyState(
                      hasQuery: state.query.trim().isNotEmpty,
                      otherAccounts: otherAccounts,
                      bottomPadding:
                          QuickSwitcherResultsEmptyState.kSheetBottomPadding,
                    ),
            ),
          ),
        ],
      );
    }
    final List<int> selectableIndices = <int>[
      for (int i = 0; i < results.length; i++)
        if (isQuickSwitcherExecutable(results[i])) i,
    ];
    return ListView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: FluxerBottomSheet.scrollViewPadding(context),
      children: <Widget>[
        for (int i = 0; i < results.length; i++)
          if (results[i] case final QuickSwitcherHeaderResult header)
            QuickSwitcherSheetSectionHeader(title: header.title)
          else
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.layout.s3),
              child: QuickSwitcherSheetResultRow(
                result: results[i],
                position: selectableIndices.indexOf(i) + 1,
                resultCount: selectableIndices.length,
                onContextMenu: hasResultContextMenu(results[i])
                    ? (Offset position) => unawaited(
                        showResultContextMenu(
                          context,
                          ref,
                          result: results[i],
                          position: position,
                        ),
                      )
                    : null,
                unreadState: quickSwitcherUnreadStateForResult(
                  result: results[i],
                  unreadByChannelId: state.unreadByChannelId,
                  isActive: i == state.selectedIndex,
                ),
                onTap: () => unawaited(
                  executeQuickSwitcherResult(
                    context: context,
                    ref: ref,
                    result: results[i],
                    onClose: onClose,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
