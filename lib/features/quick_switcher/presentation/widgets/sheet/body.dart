import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/sheet_tab.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/friends_list.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/search_results.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/segmented_tabs.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/quick_switcher/utils/announcements.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_navigation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherSheetBody extends ConsumerStatefulWidget {
  const QuickSwitcherSheetBody({
    required this.scrollController,
    required this.onClose,
    super.key,
  });

  final ScrollController scrollController;
  final VoidCallback onClose;

  @override
  ConsumerState<QuickSwitcherSheetBody> createState() =>
      _QuickSwitcherSheetBodyState();
}

class _QuickSwitcherSheetBodyState
    extends ConsumerState<QuickSwitcherSheetBody> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _friendsSearchController =
      TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  Timer? _resultCountAnnounceTimer;

  QuickSwitcher get _notifier => ref.read(quickSwitcherProvider.notifier);

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_handleSearchChanged);
    _friendsSearchController.addListener(_handleFriendsSearchChanged);
  }

  @override
  void dispose() {
    _resultCountAnnounceTimer?.cancel();
    _searchController.dispose();
    _friendsSearchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _handleSearchChanged() {
    _notifier.setQuery(_searchController.text);
  }

  void _handleFriendsSearchChanged() {
    _notifier.setFriendsSearchQuery(_friendsSearchController.text);
  }

  void _scheduleResultCountAnnouncement() {
    _resultCountAnnounceTimer?.cancel();
    _resultCountAnnounceTimer = scheduleQuickSwitcherResultCountAnnouncement(
      context,
      () => ref.read(quickSwitcherProvider),
    );
  }

  void _syncController(TextEditingController controller, String text) {
    if (controller.text == text) {
      return;
    }
    controller.value = controller.value.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _confirmSelection() {
    final QuickSwitcherState state = ref.read(quickSwitcherProvider);
    if (state.selectedIndex < 0 ||
        state.selectedIndex >= state.results.length) {
      return;
    }
    final QuickSwitcherResult result = state.results[state.selectedIndex];
    if (!isQuickSwitcherExecutable(result)) {
      return;
    }
    unawaited(
      executeQuickSwitcherResult(
        context: context,
        ref: ref,
        result: result,
        onClose: widget.onClose,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (
      QuickSwitcherSheetTab activeTab,
      String query,
      String friendsQuery,
    ) = ref.watch(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) => (s.activeTab, s.query, s.friendsSearchQuery),
      ),
    );
    ref.listen(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) =>
            (s.query, s.results.length, s.isLoadingMembers),
      ),
      (_, _) => _scheduleResultCountAnnouncement(),
    );
    _syncController(_searchController, query);
    _syncController(_friendsSearchController, friendsQuery);
    final bool isSearchTab = activeTab == QuickSwitcherSheetTab.search;
    final layout = context.layout;
    return ColoredBox(
      color: context.colors.backgroundSecondaryAlt,
      child: Column(
        children: <Widget>[
          SizedBox(height: layout.s2),
          Padding(
            padding: EdgeInsets.fromLTRB(layout.s3, layout.s1, layout.s3, 0),
            child: QuickSwitcherSegmentedTabs(
              tabs: <String>[
                l10n.quickSwitcherTabSearch,
                l10n.quickSwitcherTabFriends,
              ],
              selectedIndex: isSearchTab ? 0 : 1,
              onChanged: (int index) => _notifier.setActiveTab(
                index == 0
                    ? QuickSwitcherSheetTab.search
                    : QuickSwitcherSheetTab.friends,
              ),
            ),
          ),
          SizedBox(height: layout.s3),
          if (isSearchTab) ...<Widget>[
            PickerSearchInput(
              controller: _searchController,
              focusNode: _searchFocusNode,
              hintText: l10n.quickSwitcherSearchPlaceholder,
              topPadding: 0,
              bottomPadding: 0,
              onSubmitted: (_) => _confirmSelection(),
            ),
            SizedBox(height: layout.s3),
            Expanded(
              child: QuickSwitcherSheetSearchResults(
                scrollController: widget.scrollController,
                onClose: widget.onClose,
              ),
            ),
          ] else ...<Widget>[
            PickerSearchInput(
              controller: _friendsSearchController,
              hintText: l10n.quickSwitcherSearchFriends,
              topPadding: 0,
              bottomPadding: 0,
              onSubmitted: (_) {},
            ),
            SizedBox(height: layout.s3),
            Expanded(
              child: QuickSwitcherFriendsList(
                searchQuery: friendsQuery,
                scrollController: widget.scrollController,
                onNavigatedAway: widget.onClose,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
