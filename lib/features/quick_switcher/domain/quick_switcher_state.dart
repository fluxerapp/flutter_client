import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/query_mode.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/scope.dart';
import 'package:fluxer_app/features/quick_switcher/domain/sheet_tab.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

class QuickSwitcherState {
  const QuickSwitcherState({
    this.isOpen = false,
    this.query = '',
    this.queryMode,
    this.results = const <QuickSwitcherResult>[],
    this.selectedIndex = -1,
    this.isLoadingMembers = false,
    this.candidateSets,
    this.activeTab = QuickSwitcherSheetTab.search,
    this.friendsSearchQuery = '',
    this.l10n,
    this.unreadByChannelId = const <String, QuickSwitcherUnreadChannel>{},
    this.scope = QuickSwitcherScope.all,
  });

  final bool isOpen;
  final String query;
  final QuickSwitcherQueryMode? queryMode;
  final List<QuickSwitcherResult> results;
  final int selectedIndex;
  final bool isLoadingMembers;
  final QuickSwitcherCandidateSets? candidateSets;
  final QuickSwitcherSheetTab activeTab;
  final String friendsSearchQuery;
  final FluxerLocalizations? l10n;
  final Map<String, QuickSwitcherUnreadChannel> unreadByChannelId;
  final QuickSwitcherScope scope;

  QuickSwitcherState copyWith({
    bool? isOpen,
    String? query,
    QuickSwitcherQueryMode? queryMode,
    bool clearQueryMode = false,
    List<QuickSwitcherResult>? results,
    int? selectedIndex,
    bool? isLoadingMembers,
    QuickSwitcherCandidateSets? candidateSets,
    bool clearCandidateSets = false,
    QuickSwitcherSheetTab? activeTab,
    String? friendsSearchQuery,
    FluxerLocalizations? l10n,
    Map<String, QuickSwitcherUnreadChannel>? unreadByChannelId,
    QuickSwitcherScope? scope,
  }) {
    return QuickSwitcherState(
      isOpen: isOpen ?? this.isOpen,
      query: query ?? this.query,
      queryMode: clearQueryMode ? null : (queryMode ?? this.queryMode),
      results: results ?? this.results,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isLoadingMembers: isLoadingMembers ?? this.isLoadingMembers,
      candidateSets: clearCandidateSets
          ? null
          : (candidateSets ?? this.candidateSets),
      activeTab: activeTab ?? this.activeTab,
      friendsSearchQuery: friendsSearchQuery ?? this.friendsSearchQuery,
      l10n: l10n ?? this.l10n,
      unreadByChannelId: unreadByChannelId ?? this.unreadByChannelId,
      scope: scope ?? this.scope,
    );
  }
}
