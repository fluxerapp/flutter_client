import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/result_row.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/section_header.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_context_menu.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherDesktopResults extends StatelessWidget {
  const QuickSwitcherDesktopResults({
    required this.results,
    required this.unreadByChannelId,
    required this.scrollController,
    required this.rowKey,
    required this.onPointerEnter,
    required this.onPointerMove,
    required this.onExecute,
    required this.onExecuteInNewTab,
    required this.onContextMenu,
    super.key,
  });

  static const double _kRowGap = 2;
  static const double _kSectionInset = 12;
  static const double _kSectionGap = 8;

  final List<QuickSwitcherResult> results;
  final Map<String, QuickSwitcherUnreadChannel> unreadByChannelId;
  final ScrollController scrollController;
  final GlobalKey Function(int index) rowKey;
  final ValueChanged<int> onPointerEnter;
  final ValueChanged<int> onPointerMove;
  final ValueChanged<QuickSwitcherResult> onExecute;
  final ValueChanged<QuickSwitcherResult> onExecuteInNewTab;
  final void Function(QuickSwitcherResult result, Offset position)
  onContextMenu;

  @override
  Widget build(BuildContext context) {
    final List<int> selectableIndices = <int>[
      for (int i = 0; i < results.length; i++)
        if (isQuickSwitcherExecutable(results[i])) i,
    ];
    final List<List<int>> sections = <List<int>>[];
    for (int i = 0; i < results.length; i++) {
      if (sections.isEmpty || results[i] is QuickSwitcherHeaderResult) {
        sections.add(<int>[]);
      }
      sections.last.add(i);
    }
    return ListView(
      controller: scrollController,
      padding: EdgeInsets.zero,
      children: <Widget>[
        for (int s = 0; s < sections.length; s++)
          Padding(
            padding: EdgeInsets.fromLTRB(
              _kSectionInset,
              s == 0 ? 0 : _kSectionGap,
              _kSectionInset,
              s == sections.length - 1 ? _kSectionGap : 0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _buildSection(sections[s], selectableIndices),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildSection(List<int> indices, List<int> selectableIndices) {
    final List<Widget> children = <Widget>[];
    bool previousWasRow = false;
    for (final int index in indices) {
      final QuickSwitcherResult result = results[index];
      if (result is QuickSwitcherHeaderResult) {
        children.add(QuickSwitcherDesktopSectionHeader(title: result.title));
        previousWasRow = false;
        continue;
      }
      if (previousWasRow) {
        children.add(const SizedBox(height: _kRowGap));
      }
      children.add(
        QuickSwitcherDesktopResultRow(
          key: rowKey(index),
          index: index,
          result: result,
          position: selectableIndices.indexOf(index) + 1,
          resultCount: selectableIndices.length,
          onContextMenu: hasResultContextMenu(result)
              ? (Offset position) => onContextMenu(result, position)
              : null,
          unreadState: quickSwitcherUnreadStateForResult(
            result: result,
            unreadByChannelId: unreadByChannelId,
            isActive: false,
          ),
          onPointerEnter: () => onPointerEnter(index),
          onPointerMove: () => onPointerMove(index),
          onTap: () => onExecute(result),
          onOpenInNewTab: () => onExecuteInNewTab(result),
        ),
      );
      previousWasRow = true;
    }
    return children;
  }
}
