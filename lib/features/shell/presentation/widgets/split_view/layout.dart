import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/sidebar_width.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/concealed.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/conversation.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/drop_preview.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/focus_outline.dart';
import 'package:fluxer_app/features/shell/providers/layout/sidebar_width_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_candidates_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_drop_provider.dart';
import 'package:fluxer_app/features/threads/data/threads_repository.dart';
import 'package:fluxer_app/features/ui/resizable_pane/fluxer_pane_resize_handle.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef SplitMainBuilder =
    Widget Function(BuildContext context, {required bool mainHidden});

typedef _SplitView = ({TabSplit? split, LocationTab? right, SplitSide focus});

typedef _PaneSync = ({
  String? channelId,
  String? guildId,
  bool sideHidden,
  bool mainHidden,
  ChatPaneRole focus,
});

class SplitViewLayout extends ConsumerStatefulWidget {
  const SplitViewLayout({
    required this.builder,
    this.enabled = true,
    super.key,
  });

  static const double kPaneMinWidth = 360;

  final SplitMainBuilder builder;
  final bool enabled;

  static double rightWidth(double ratio, double available) => math.min(
    available - kPaneMinWidth,
    math.max(kPaneMinWidth, ratio * available),
  );

  @override
  ConsumerState<SplitViewLayout> createState() => _SplitViewLayoutState();
}

class _SplitViewLayoutState extends ConsumerState<SplitViewLayout> {
  static const double _kDropInset = 8;
  static const double _kDropGap = 12;
  static final Map<ChatPanes, List<_SplitViewLayoutState>> _owners =
      <ChatPanes, List<_SplitViewLayoutState>>{};

  final GlobalKey _paneKey = GlobalKey(debugLabel: 'SplitPane');
  late final SplitDropArea _dropArea = ref.read(splitDropAreaProvider);
  late final ChatPanes _panes = ref.read(chatPanesProvider.notifier);
  final Set<String> _threadFetches = <String>{};
  final FocusNode _mainNode = FocusNode(
    debugLabel: 'SplitMain',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final FocusNode _paneNode = FocusNode(
    debugLabel: 'SplitPane',
    canRequestFocus: false,
    skipTraversal: true,
  );
  double _startInset = 0;
  _PaneSync? _synced;
  double? _dragRatio;
  Widget? _main;
  SplitViewLayout? _mainFor;
  bool? _mainHiddenFor;
  bool _wasShowing = false;
  SplitSide? _shownFocus;

  @override
  void initState() {
    super.initState();
    _owners.putIfAbsent(_panes, () => <_SplitViewLayoutState>[]).add(this);
    if (_ownsPane) {
      _dropArea.reader = _bounds;
    }
  }

  @override
  void dispose() {
    final bool wasOwner = _ownsPane;
    final List<_SplitViewLayoutState> siblings = _owners[_panes]!..remove(this);
    _mainNode.dispose();
    _paneNode.dispose();
    if (siblings.isEmpty) {
      _owners.remove(_panes);
      _dropArea.unregister(_bounds);
      final ChatPanes panes = _panes;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_owners.containsKey(panes) && panes.alive) {
          panes
            ..hideSide()
            ..setMainHidden(hidden: false);
        }
      });
    } else if (wasOwner) {
      final _SplitViewLayoutState next = siblings.first;
      _dropArea.reader = next._bounds;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (next.mounted) {
          next.setState(() {});
        }
      });
    }
    super.dispose();
  }

  bool get _ownsPane => identical(_owners[_panes]?.firstOrNull, this);

  SplitDropBounds? _bounds() {
    if (!mounted) {
      return null;
    }
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) {
      return null;
    }
    return (
      rect: box.localToGlobal(Offset.zero) & box.size,
      startInset: _startInset,
      rtl: Directionality.of(context) == TextDirection.rtl,
    );
  }

  void _sync(_PaneSync next) {
    if (_synced == next) {
      return;
    }
    _synced = next;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !identical(_synced, next)) {
        return;
      }
      final String? channelId = next.channelId;
      if (channelId == null) {
        _panes.hideSide();
      } else {
        _panes.showSide(
          channelId: channelId,
          guildId: next.guildId,
          hidden: next.sideHidden,
        );
      }
      _panes
        ..setMainHidden(hidden: next.mainHidden)
        ..focus(next.focus);
    });
  }

  void _fetchThread(LocationTab right) {
    final String path = Uri.parse(right.route).path;
    final String? guildId = extractGuildId(path);
    final String? threadId = extractChannelId(path);
    if (guildId == null || threadId == null) {
      return;
    }
    final String key = '$guildId:$threadId';
    if (!_threadFetches.add(key)) {
      return;
    }
    unawaited(
      ref
          .read(threadsRepositoryProvider)
          .ensureThreadInDatabase(guildId: guildId, threadId: threadId)
          .then<void>(
            (_) {},
            onError: (Object _) => _threadFetches.remove(key),
          ),
    );
  }

  Widget _mainSide(BuildContext context, {required bool mainHidden}) {
    if (_main == null ||
        !identical(_mainFor, widget) ||
        _mainHiddenFor != mainHidden) {
      _main = widget.builder(context, mainHidden: mainHidden);
      _mainFor = widget;
      _mainHiddenFor = mainHidden;
    }
    return _main!;
  }

  void _resize(double width, double available) => setState(
    () => _dragRatio =
        SplitViewLayout.rightWidth(width / available, available) / available,
  );

  void _endResize() {
    final double? ratio = _dragRatio;
    if (ratio == null) {
      return;
    }
    setState(() => _dragRatio = null);
    ref.read(locationTabsProvider.notifier)
      ..setSplitRatio(ratio)
      ..saveSplit();
  }

  void _focus(SplitSide side) =>
      ref.read(locationTabsProvider.notifier).focusSplitSide(side);

  void _followFocus({required bool showing, required SplitSide focus}) {
    final SplitSide? before = _wasShowing ? _shownFocus : null;
    _wasShowing = showing;
    _shownFocus = focus;
    if (!showing ||
        !_ownsPane ||
        before == focus ||
        (before == null && focus == SplitSide.left)) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final FocusNode node = focus == SplitSide.right ? _paneNode : _mainNode;
      if (!mounted || node.hasFocus) {
        return;
      }
      final ProviderContainer chat = focus == SplitSide.right
          ? _panes.side
          : _panes.main;
      chat.read(composerFocusCoordinatorProvider).requestComposerFocus();
    });
  }

  Widget _tracked(SplitSide side, Widget child) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (_) => _focus(side),
    child: Focus(
      focusNode: side == SplitSide.right ? _paneNode : _mainNode,
      onFocusChange: (bool focused) {
        if (focused) {
          _focus(side);
        }
      },
      child: child,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerLayoutTheme layout = context.layout;
    final bool enabled =
        widget.enabled && _ownsPane && ref.watch(locationTabsEnabledProvider);
    final _SplitView view = ref.watch(
      locationTabsProvider.select((LocationTabsState state) {
        final TabSplit? shown = state.shownSplit;
        return (
          split: shown,
          right: shown == null ? null : state.tabWithId(shown.rightId),
          focus: state.splitFocus,
        );
      }),
    );
    final Set<String> candidates = ref.watch(splitCandidateTabIdsProvider);
    final TabSplit? split = enabled ? view.split : null;
    final LocationTab? right = split == null ? null : view.right;
    final bool conversation = right != null && candidates.contains(right.id);
    if (right != null && !conversation) {
      _fetchThread(right);
    }
    final String? channelId = conversation
        ? locationTabChannelId(right.route)
        : null;
    final bool showing = split != null && channelId != null;
    final SplitSide focus = view.focus;
    _followFocus(showing: showing, focus: focus);
    ref.listen<ChatPaneRole>(
      chatPanesProvider.select((ChatPanesState state) => state.focus),
      (ChatPaneRole? previous, ChatPaneRole next) {
        if (previous != next && _ownsPane) {
          _focus(next == ChatPaneRole.side ? SplitSide.right : SplitSide.left);
        }
      },
    );
    final SplitSide? drop = enabled
        ? ref.watch(splitDropPreviewProvider)
        : null;
    final double leftPanel = resolveShellLeftPanelWidth(
      context: context,
      windowSize: MediaQuery.sizeOf(context),
      layout: layout,
      userPreference: ref.watch(shellSidebarWidthProvider),
      desktop: usesDesktopPointerUi(context),
    );
    _startInset = layout.guildListWidth;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double available = constraints.maxWidth - leftPanel;
        final bool narrow = available < SplitViewLayout.kPaneMinWidth * 2;
        final bool rightVisible =
            showing && (!narrow || focus == SplitSide.right);
        final bool mainHidden = showing && narrow && focus == SplitSide.right;
        final double rightWidth = showing && !narrow
            ? SplitViewLayout.rightWidth(_dragRatio ?? split.ratio, available)
            : 0;
        if (_ownsPane) {
          _sync((
            channelId: channelId,
            guildId: showing
                ? extractGuildId(Uri.parse(right!.route).path)
                : null,
            sideHidden: !rightVisible,
            mainHidden: mainHidden,
            focus: showing && focus == SplitSide.right
                ? ChatPaneRole.side
                : ChatPaneRole.main,
          ));
        }
        final Widget main = _tracked(
          SplitSide.left,
          Semantics(
            container: showing,
            explicitChildNodes: showing,
            label: showing ? l10n.tabsSplitMainView : null,
            child: _mainSide(context, mainHidden: mainHidden),
          ),
        );
        final Widget? pane = showing
            ? _tracked(
                SplitSide.right,
                KeyedSubtree(
                  key: _paneKey,
                  child: SplitConversationPane(
                    tab: right!,
                    channelId: channelId,
                    outlined: !narrow && focus == SplitSide.right,
                  ),
                ),
              )
            : null;
        final double dropRight = narrow
            ? 0
            : SplitViewLayout.rightWidth(TabSplit.kDefaultRatio, available);
        return Stack(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(child: main),
                if (pane != null && !narrow)
                  SizedBox(
                    width: rightWidth,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: <Widget>[
                        Positioned.fill(child: pane),
                        PositionedDirectional(
                          start: -FluxerPaneResizeHandle.kHitWidth / 2,
                          top: 0,
                          bottom: 0,
                          child: FluxerPaneResizeHandle(
                            width: rightWidth,
                            label: l10n.tabsSplitResize,
                            percentOf: (double width) =>
                                (SplitViewLayout.rightWidth(
                                          width / available,
                                          available,
                                        ) /
                                        available *
                                        100)
                                    .round(),
                            onResize: (double width) =>
                                _resize(width, available),
                            onResizeEnd: _endResize,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (showing && !narrow && focus == SplitSide.left)
              PositionedDirectional(
                start: leftPanel + 1,
                top: 0,
                bottom: 0,
                end: rightWidth,
                child: const SplitFocusOutline(),
              ),
            if (pane != null && narrow)
              PositionedDirectional(
                start: layout.guildListWidth,
                top: 0,
                bottom: 0,
                end: 0,
                child: Offstage(
                  offstage: !rightVisible,
                  child: SplitConcealed(hidden: !rightVisible, child: pane),
                ),
              ),
            if (drop != null)
              PositionedDirectional(
                start: narrow || drop == SplitSide.left
                    ? layout.guildListWidth + _kDropInset
                    : null,
                end: narrow || drop == SplitSide.right ? _kDropInset : null,
                top: _kDropInset,
                bottom: _kDropInset,
                width: narrow
                    ? null
                    : drop == SplitSide.right
                    ? dropRight - _kDropGap
                    : constraints.maxWidth -
                          layout.guildListWidth -
                          dropRight -
                          _kDropGap,
                child: const SplitDropCard(),
              ),
          ],
        );
      },
    );
  }
}
