import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/search/domain/autocomplete_mode.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/bar.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/count_announcer.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/field_colors.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/host.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/popup.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/popup_follower.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/popup_placement.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/scope_menu.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const double kChannelHeaderSearchFieldWidth = 244;

class ChannelHeaderSearchField extends ConsumerStatefulWidget {
  const ChannelHeaderSearchField({
    required this.channelId,
    required this.guildId,
    this.dm,
    this.highContrast = false,
    this.width = kChannelHeaderSearchFieldWidth,
    this.focusNode,
    super.key,
  });

  final String channelId;
  final String? guildId;
  final DmConversation? dm;
  final bool highContrast;
  final double width;
  final FocusNode? focusNode;

  @override
  ConsumerState<ChannelHeaderSearchField> createState() =>
      _ChannelHeaderSearchFieldState();
}

class _ChannelHeaderSearchFieldState
    extends ConsumerState<ChannelHeaderSearchField>
    with SingleTickerProviderStateMixin
    implements HeaderSearchFieldHost {
  late final HeaderSearchFieldController _controller;
  FocusNode? _ownedFocusNode;
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _anchorKey = GlobalKey();
  final OverlayPortalController _overlayController = OverlayPortalController();
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final String _listboxId;
  HeaderSearchPopupPlacement _placement = const HeaderSearchPopupPlacement();
  late final HeaderSearchCountAnnouncer _announcer = HeaderSearchCountAnnouncer(
    canAnnounce: () => _focusNode.hasFocus,
  );

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownedFocusNode ??= FocusNode());

  RenderBox? get _anchor =>
      _anchorKey.currentContext?.findRenderObject() as RenderBox?;

  @override
  String get channelId => widget.channelId;

  @override
  String? get guildId => widget.guildId;

  @override
  DmConversation? get dm => widget.dm;

  @override
  bool get hasFocus => _focusNode.hasFocus;

  @override
  bool get suggestionsVisible => _overlayController.isShowing;

  @override
  void initState() {
    super.initState();
    _listboxId = 'channel-search-listbox-${widget.channelId}';
    _animationController = AnimationController(
      vsync: this,
      duration: FluxerMotionTheme.normalDuration,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _controller = HeaderSearchFieldController(ref, this);
    _attachFocusNode(_focusNode);
    _bindAfterFrame();
  }

  @override
  void didUpdateWidget(ChannelHeaderSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _detachFocusNode(oldWidget.focusNode ?? _ownedFocusNode);
      _attachFocusNode(_focusNode);
    }
    if (oldWidget.channelId != widget.channelId ||
        oldWidget.guildId != widget.guildId) {
      _controller.sources.resetChannels();
      _bindAfterFrame();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animationController.duration = context.motion.normal;
  }

  @override
  void dispose() {
    _announcer.dispose();
    _controller.dispose();
    _detachFocusNode(_focusNode);
    _ownedFocusNode?.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _bindAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _controller.bindContext();
      unawaited(_controller.sources.loadGuildThreads());
    });
  }

  void _attachFocusNode(FocusNode node) {
    node
      ..addListener(_onFocusChanged)
      ..onKeyEvent = _controller.keyboard.handleKey;
  }

  void _detachFocusNode(FocusNode? node) {
    if (node == null) {
      return;
    }
    node.removeListener(_onFocusChanged);
    if (node.onKeyEvent == _controller.keyboard.handleKey) {
      node.onKeyEvent = null;
    }
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      _controller.reopen();
      return;
    }
    _controller.onFocusLost();
  }

  @override
  void refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void unfocus() => _focusNode.unfocus();

  @override
  void showSuggestions() {
    if (!mounted) {
      return;
    }
    final List<HeaderSearchSuggestion> entries = _controller.entries();
    if (entries.isEmpty) {
      hideSuggestions();
      _announcer.schedule(context, 0);
      return;
    }
    _updatePlacement();
    if (!_overlayController.isShowing) {
      _overlayController.show();
      _animationController.forward(from: 0);
    } else if (!_animationController.isForwardOrCompleted) {
      _animationController.forward();
    }
    _announcer.schedule(
      context,
      HeaderSearchFieldController.selectableIndices(entries).length,
    );
    setState(() {});
  }

  @override
  void hideSuggestions() {
    if (_overlayController.isShowing) {
      unawaited(
        _animationController.reverse().then((_) {
          if (mounted &&
              _overlayController.isShowing &&
              _animationController.isDismissed) {
            _overlayController.hide();
          }
        }),
      );
    }
  }

  void _updatePlacement() {
    _placement = HeaderSearchPopupPlacement.resolve(
      MediaQuery.of(context),
      _anchor,
    );
  }

  void _handleOpenRequest() {
    if (!mounted) {
      return;
    }
    _focusNode.requestFocus();
    _controller.insertCurrentChannel();
  }

  Future<void> _openScopeMenu(Rect anchorRect) async {
    final MessageSearchScopeFilter? selected = await showHeaderSearchScopeMenu(
      context,
      anchorRect: anchorRect,
      isGuildChannel: widget.guildId != null,
      current: ref.read(channelHeaderSearchProvider).scope,
    );
    if (selected != null && mounted) {
      _controller.changeScope(selected);
    }
  }

  void _listenForOpenRequests() {
    ref.listen<int>(
      channelHeaderSearchProvider.select(
        (ChannelHeaderSearchState state) => state.openRequest,
      ),
      (int? previous, int next) {
        final ChannelHeaderSearchState state = ref.read(
          channelHeaderSearchProvider,
        );
        if (previous != next &&
            state.channelId == widget.channelId &&
            state.guildId == widget.guildId) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _handleOpenRequest(),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final MessageSearchScopeFilter scope = ref.watch(
      channelHeaderSearchProvider.select(
        (ChannelHeaderSearchState state) => state.scope,
      ),
    );
    ref.watch(
      streamerModeProvider.select(
        (StreamerModeState state) => state.shouldHidePersonalInformation,
      ),
    );
    _listenForOpenRequests();
    if (_controller.selection.mode == SearchAutocompleteMode.history) {
      ref.watch(searchHistoryRepositoryProvider);
    }
    if (widget.guildId != null) {
      ref.watch(channelByIdProvider(widget.channelId));
    }
    final List<HeaderSearchSuggestion> entries = _controller.entries();
    final List<int> selectable = HeaderSearchFieldController.selectableIndices(
      entries,
    );
    if (entries.isNotEmpty && _focusNode.hasFocus) {
      _updatePlacement();
    }
    final MediaQueryData media = MediaQuery.of(context);
    final Widget popup = HeaderSearchSuggestionPopup(
      entries: entries,
      selectedIndex: _controller.selection.highlightedIndex(selectable),
      listboxId: _listboxId,
      semanticsLabel: FluxerLocalizations.of(
        context,
      ).channelHeaderSearchSuggestionsLabel,
      touchPrimary: isTouchPrimaryInput(ref),
      maxHeight: _placement.maxHeight(media, _anchor),
      maxWidth: _placement.maxWidth(media, _anchor),
      onEntrySelected: _controller.applyEntry,
      onEntryHover: (int index) => _controller.hover(index, selectable),
    );
    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: (BuildContext context) {
        if (entries.isEmpty) {
          return const SizedBox.shrink();
        }
        return HeaderSearchPopupFollower(
          link: _layerLink,
          placement: _placement,
          opacity: _fadeAnimation,
          tapGroupId: this,
          onTapOutside: hideSuggestions,
          child: popup,
        );
      },
      child: TapRegion(
        groupId: this,
        child: CompositedTransformTarget(
          key: _anchorKey,
          link: _layerLink,
          child: HeaderSearchBar(
            width: widget.width,
            colors: HeaderSearchFieldColors.of(
              context,
              highContrast: widget.highContrast,
            ),
            controller: _controller.query,
            focusNode: _focusNode,
            scope: scope,
            isGuildChannel: widget.guildId != null,
            onOpenScopeMenu: _openScopeMenu,
            onInputTap: _controller.reopenFromTap,
            onSubmitted: () => unawaited(_controller.submit()),
            onClear: _controller.clear,
          ),
        ),
      ),
    );
  }
}
