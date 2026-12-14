import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart' hide RichText, Text;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/obscuring_overlay_tracker_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/channel_details_jump_request.dart';
import 'package:fluxer_app/features/chat/utils/channel_details_jump.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_tab.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/body.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/filter_menu.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/tab_bar.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/top_bar.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';
import 'package:fluxer_app/features/shell/hosted_ui/background_bleed.dart';
import 'package:fluxer_app/features/shell/hosted_ui/root_scaffold.dart';
import 'package:fluxer_app/material_ui.dart';

Route<T> _route<T>(Widget page) {
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return CupertinoPageRoute<T>(builder: (_) => page);
  }
  return MaterialPageRoute<T>(builder: (_) => page);
}

Future<ChannelDetailsJumpRequest?> showChannelSearchPage(
  BuildContext context, {
  required String channelId,
  required String? guildId,
}) {
  final ProviderContainer container = ProviderScope.containerOf(context);
  container.read(obscuringOverlayTrackerProvider.notifier).push();
  return Navigator.of(context)
      .push<ChannelDetailsJumpRequest>(
        _route(ChannelSearchPage(channelId: channelId, guildId: guildId)),
      )
      .whenComplete(() {
        container.read(obscuringOverlayTrackerProvider.notifier).pop();
      });
}

Future<void> showChannelSearchPageAndJump(
  BuildContext context, {
  required ProviderContainer container,
  required String channelId,
  required String? guildId,
}) async {
  final ChannelDetailsJumpRequest? request = await showChannelSearchPage(
    context,
    channelId: channelId,
    guildId: guildId,
  );
  if (request == null) {
    return;
  }
  await executeChannelDetailsJumpRequest(
    container: container,
    request: request,
  );
}

class ChannelSearchPage extends ConsumerStatefulWidget {
  const ChannelSearchPage({
    required this.channelId,
    required this.guildId,
    super.key,
  });

  final String channelId;
  final String? guildId;

  @override
  ConsumerState<ChannelSearchPage> createState() => _ChannelSearchPageState();
}

class _ChannelSearchPageState extends ConsumerState<ChannelSearchPage> {
  static const double _kLoadMoreThreshold = 160;

  late final ChannelSearchMobileController _controller;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _controller = ChannelSearchMobileController(
      ref: ref,
      channelId: widget.channelId,
      guildId: widget.guildId,
      firstDayOfWeek: () => searchFirstDayOfWeek(context),
    )..addListener(_onControllerChanged);
    _scrollController = ScrollController()..addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _controller.focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _controller
      ..removeListener(_onControllerChanged)
      ..dispose();
    super.dispose();
  }

  void _onControllerChanged() => setState(() {});

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final ScrollPosition position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - _kLoadMoreThreshold) {
      unawaited(ref.read(_controller.provider.notifier).loadMore());
    }
  }

  void _selectTab(SearchResultTab tab) {
    if (!_controller.selectTab(tab)) {
      return;
    }
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    _controller.runSearch();
  }

  Future<void> _pickDate(SearchTokenKind kind) async {
    _controller.focusNode.unfocus();
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2015),
      lastDate: now,
    );
    if (!mounted || picked == null) {
      return;
    }
    _controller.addToken(
      SearchToken(kind: kind, value: formatSearchDate(picked)),
    );
  }

  void _openResult(MessageSearchResultEntry entry) {
    unawaited(_controller.remember());
    Navigator.of(context).pop(
      ChannelDetailsJumpRequest.searchResult(
        message: entry.message,
        guildId: entry.guildId,
        searchDm: entry.dm,
      ),
    );
  }

  Future<void> _openFilterMenu() => showChannelSearchFilterMenu(
    context,
    isGuildChannel: _controller.isGuild,
    hidePersonalInformation: _controller.hidesPersonalInformation,
    sort: _controller.sort,
    scope: _controller.scope,
    onFilter: _controller.startFilter,
    onSort: (MessageSearchSortFilter sort) =>
        _controller.setOptions(sort: sort),
    onScope: (MessageSearchScopeFilter scope) =>
        _controller.setOptions(scope: scope),
  );

  @override
  Widget build(BuildContext context) {
    final SearchResultsState state = ref.watch(_controller.provider);
    final Color background = context.colors.backgroundSecondary;
    final bool hasQuery = _controller.hasQuery;
    final bool isSearching =
        _controller.typingPending || state.isSearching || state.indexing;
    return HostedUiRootScaffold(
      child: HostedUiBackgroundBleed(
        color: background,
        child: Scaffold(
          backgroundColor: background,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: <Widget>[
                ChannelSearchTopBar(
                  controller: _controller.textController,
                  focusNode: _controller.focusNode,
                  tokens: _controller.tokens,
                  guildId: widget.guildId,
                  isSearching: isSearching && hasQuery,
                  onSubmitted: (_) => _controller.submit(),
                  onRemoveToken: _controller.removeToken,
                  onClear: _controller.clearAll,
                  onOpenFilters: () => unawaited(_openFilterMenu()),
                ),
                if (_controller.activeFilter == null && hasQuery)
                  ChannelSearchTabBar(
                    selected: _controller.tab,
                    total: _controller.isSettled(state) ? state.total : null,
                    onSelect: _selectTab,
                  ),
                Expanded(
                  child: ChannelSearchBody(
                    controller: _controller,
                    state: state,
                    scrollController: _scrollController,
                    onPickDate: (SearchTokenKind kind) =>
                        unawaited(_pickDate(kind)),
                    onOpenResult: _openResult,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
