import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/domain/switcher_account_order.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/account_tile.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/add_tile.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/header.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/reorderable_tile.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/search_field.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/switcher_style.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_open_surface.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherOverlay extends ConsumerStatefulWidget {
  const AccountSwitcherOverlay({required this.onClose, super.key});

  final VoidCallback onClose;

  static final FluxerOpenSurface _surface = FluxerOpenSurface();

  static bool closeIfOpen() => _surface.closeIfOpen();

  static Future<void> toggle(BuildContext context) =>
      _surface.toggle(() => show(context));

  static Future<void> show(BuildContext context) {
    final BuildContext target = rootNavigatorKey.currentContext ?? context;
    return _surface.present(
      () => showGeneralDialog<void>(
        context: target,
        barrierColor: Colors.transparent,
        barrierLabel: FluxerLocalizations.of(target).accountSelectorTitle,
        transitionDuration: target.motion.normal,
        pageBuilder:
            (
              BuildContext dialogContext,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              void close() {
                if (Navigator.of(dialogContext).canPop()) {
                  Navigator.of(dialogContext).pop();
                }
              }

              _surface.activeClose = close;
              return AccountSwitcherOverlay(onClose: close);
            },
        transitionBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: child,
            ),
      ),
    );
  }

  @override
  ConsumerState<AccountSwitcherOverlay> createState() =>
      _AccountSwitcherOverlayState();
}

class _AccountSwitcherOverlayState
    extends ConsumerState<AccountSwitcherOverlay> {
  static const int _kSearchThreshold = 13;

  final FocusNode _focusNode = FocusNode(debugLabel: 'AccountSwitcher');
  final FocusNode _searchFocus = FocusNode(debugLabel: 'AccountSwitcherSearch');
  final TextEditingController _searchController = TextEditingController();
  bool _managing = false;
  bool _showFocus = false;
  int? _focusedIndex;
  int _columns = 1;
  List<String>? _dragOrder;
  final Map<String, GlobalKey> _tileKeys = <String, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_handleQueryChanged);
    unawaited(ref.read(accountManagerProvider.notifier).loadAccounts());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleQueryChanged() {
    setState(() {
      _focusedIndex = null;
      _showFocus = false;
    });
  }

  String get _query => _searchController.text.trim().toLowerCase();

  List<StoredAccount> _ordered() => ref.read(switcherAccountsProvider);

  bool _showSearch(List<StoredAccount> ordered) =>
      ordered.length >= _kSearchThreshold;

  List<StoredAccount> _visible(List<StoredAccount> ordered) {
    final List<String>? dragOrder = _dragOrder;
    final List<StoredAccount> arranged = dragOrder == null
        ? ordered
        : switcherAccountOrder(ordered, savedOrder: dragOrder);
    final String query = _query;
    if (query.isEmpty || !_showSearch(ordered)) {
      return arranged;
    }
    return arranged
        .where((StoredAccount account) => account.matchesSearch(query))
        .toList(growable: false);
  }

  bool get _canReorder => _managing && _query.isEmpty;

  void _activateAccount(StoredAccount account, Rect anchor) {
    if (_managing) {
      unawaited(_showManageMenu(account, anchor));
      return;
    }
    final AccountSwitchActions actions = AccountSwitchActions(ref);
    widget.onClose();
    unawaited(actions.switchTo(account));
  }

  void _openAddAccount() {
    widget.onClose();
    unawaited(openAddAccountScreen());
  }

  void _commitOrder(List<String> order, {required String movedUserId}) {
    ref.read(accountSwitcherOrderProvider.notifier).setOrder(order);
    final int position = order.indexOf(movedUserId);
    final List<StoredAccount> ordered = _ordered();
    final StoredAccount? moved = ordered
        .where((StoredAccount a) => a.userId == movedUserId)
        .firstOrNull;
    setState(() {
      _dragOrder = null;
      if (_showFocus) {
        _focusedIndex = position;
      }
    });
    if (moved != null) {
      unawaited(
        SemanticsService.sendAnnouncement(
          View.of(context),
          FluxerLocalizations.of(
            context,
          ).accountSwitcherMoved(moved.displayName, position + 1, order.length),
          Directionality.of(context),
        ),
      );
    }
  }

  void _moveAccount(StoredAccount account, int delta) {
    final List<StoredAccount> ordered = _ordered();
    final int from = ordered.indexWhere(
      (StoredAccount a) => a.userId == account.userId,
    );
    final int to = from + delta;
    if (from < 0 || to < 0 || to >= ordered.length) {
      return;
    }
    _commitOrder(
      movedAccountOrder(ordered, userId: account.userId, toIndex: to),
      movedUserId: account.userId,
    );
  }

  void _previewDrop(String draggedUserId, String targetUserId) {
    final List<StoredAccount> ordered = _ordered();
    final List<String> base =
        _dragOrder ?? <String>[for (final StoredAccount a in ordered) a.userId];
    final int targetIndex = base.indexOf(targetUserId);
    if (targetIndex < 0) {
      return;
    }
    final List<String> next = List<String>.from(base)
      ..remove(draggedUserId)
      ..insert(targetIndex, draggedUserId);
    if (!listEquals(next, _dragOrder)) {
      setState(() => _dragOrder = next);
    }
  }

  void _commitDrag(String draggedUserId) {
    final List<String>? order = _dragOrder;
    if (order == null) {
      return;
    }
    _commitOrder(order, movedUserId: draggedUserId);
  }

  Future<void> _showManageMenu(StoredAccount account, Rect anchor) {
    final bool isCurrent = account.userId == ref.read(currentUserIdProvider);
    final List<StoredAccount> ordered = _ordered();
    final int index = ordered.indexWhere(
      (StoredAccount a) => a.userId == account.userId,
    );
    return FluxerActionMenu.show(
      context,
      position: anchor.bottomLeft,
      anchorRect: anchor,
      builder: (BuildContext menuContext, VoidCallback close) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
        return <Widget>[
          FluxerMenuItem(
            label: l10n.accountSwitcherMoveLeft,
            icon: PhosphorIconsBold.arrowLeft,
            enabled: _canReorder && index > 0,
            onPressed: () {
              close();
              _moveAccount(account, -1);
            },
          ),
          FluxerMenuItem(
            label: l10n.accountSwitcherMoveRight,
            icon: PhosphorIconsBold.arrowRight,
            enabled: _canReorder && index < ordered.length - 1,
            onPressed: () {
              close();
              _moveAccount(account, 1);
            },
          ),
          const FluxerMenuDivider(),
          FluxerMenuItem(
            label: l10n.signOut,
            isDanger: true,
            onPressed: () {
              close();
              unawaited(
                confirmAccountSignOut(
                  context,
                  ref,
                  account,
                  isCurrent: isCurrent,
                ),
              );
            },
          ),
        ];
      },
    );
  }

  void _moveFocus(int index, int itemCount) {
    setState(() {
      _showFocus = true;
      _focusedIndex = index.clamp(0, itemCount - 1);
    });
  }

  void _focusSearchWith(String character) {
    _searchFocus.requestFocus();
    final String text = _searchController.text + character;
    _searchController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  KeyEventResult _handleSearchKey(LogicalKeyboardKey key, KeyEvent event) {
    if (key == LogicalKeyboardKey.escape) {
      if (_searchController.text.isNotEmpty) {
        _searchController.clear();
      } else {
        _focusNode.requestFocus();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        ((key == LogicalKeyboardKey.enter ||
                key == LogicalKeyboardKey.numpadEnter) &&
            event is KeyDownEvent)) {
      final List<StoredAccount> visible = _visible(_ordered());
      if (visible.isEmpty) {
        return KeyEventResult.handled;
      }
      _focusNode.requestFocus();
      if (key == LogicalKeyboardKey.arrowDown) {
        _moveFocus(0, visible.length + 1);
      } else {
        _activateAccount(visible.first, Rect.zero);
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    if (_searchFocus.hasFocus) {
      return _handleSearchKey(key, event);
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    final List<StoredAccount> ordered = _ordered();
    final List<StoredAccount> visible = _visible(ordered);
    final int itemCount = visible.length + 1;
    final int current = _focusedIndex ?? _currentIndex(visible);
    if (key == LogicalKeyboardKey.escape) {
      if (_managing) {
        setState(() => _managing = false);
      } else {
        widget.onClose();
      }
      return KeyEventResult.handled;
    }
    if (keyboard.isAltPressed &&
        !keyboard.isControlPressed &&
        !keyboard.isMetaPressed &&
        _canReorder &&
        _showFocus &&
        current < visible.length &&
        (key == LogicalKeyboardKey.arrowLeft ||
            key == LogicalKeyboardKey.arrowRight)) {
      final bool rtl = Directionality.of(context) == TextDirection.rtl;
      final int delta = (key == LogicalKeyboardKey.arrowRight) != rtl ? 1 : -1;
      _moveAccount(visible[current], delta);
      return KeyEventResult.handled;
    }
    if (keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isAltPressed) {
      return KeyEventResult.ignored;
    }
    final String? character = event.character;
    final int? digit = character == null ? null : int.tryParse(character);
    if (!_managing &&
        event is KeyDownEvent &&
        digit != null &&
        digit >= 1 &&
        digit <= math.min(kAccountSwitcherSlotActions.length, ordered.length)) {
      _activateAccount(ordered[digit - 1], Rect.zero);
      return KeyEventResult.handled;
    }
    if (_showSearch(ordered) &&
        event is KeyDownEvent &&
        digit == null &&
        character != null &&
        character.trim().isNotEmpty &&
        character.runes.length == 1) {
      _focusSearchWith(character);
      return KeyEventResult.handled;
    }
    final int? target = switch (key) {
      LogicalKeyboardKey.arrowLeft => current - 1,
      LogicalKeyboardKey.arrowRight => current + 1,
      LogicalKeyboardKey.arrowUp => current - _columns,
      LogicalKeyboardKey.arrowDown => current + _columns,
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => itemCount - 1,
      _ => null,
    };
    if (target != null) {
      final bool vertical =
          key == LogicalKeyboardKey.arrowUp ||
          key == LogicalKeyboardKey.arrowDown;
      if (vertical && (target < 0 || target >= itemCount)) {
        if (key == LogicalKeyboardKey.arrowUp && _showSearch(ordered)) {
          _searchFocus.requestFocus();
          setState(() => _showFocus = false);
        } else {
          _moveFocus(current, itemCount);
        }
      } else {
        _moveFocus(target, itemCount);
      }
      return KeyEventResult.handled;
    }
    if ((key == LogicalKeyboardKey.enter ||
            key == LogicalKeyboardKey.numpadEnter ||
            key == LogicalKeyboardKey.space) &&
        event is KeyDownEvent &&
        _showFocus) {
      final int index = current.clamp(0, itemCount - 1);
      if (index == visible.length) {
        _openAddAccount();
      } else {
        _activateAccount(visible[index], _tileRect(visible[index].userId));
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  String _tileKeyId(String userId) =>
      '${_managing ? 'manage' : 'pick'}:$userId';

  Rect _tileRect(String userId) {
    final RenderObject? box = _tileKeys[_tileKeyId(userId)]?.currentContext
        ?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return Rect.zero;
    }
    return box.localToGlobal(Offset.zero) & box.size;
  }

  int _currentIndex(List<StoredAccount> accounts) {
    final String? currentUserId = ref.read(currentUserIdProvider);
    final int index = accounts.indexWhere(
      (StoredAccount account) => account.userId == currentUserId,
    );
    return index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<StoredAccount> ordered = ref.watch(switcherAccountsProvider);
    final List<StoredAccount> visible = _visible(ordered);
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final bool showInstance = accountsSpanSeveralInstances(ordered);
    final Size viewport = MediaQuery.sizeOf(context);
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: Material(
        color: accountSwitcherStage(context),
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: widget.onClose,
              ),
            ),
            Positioned.fill(
              child: SafeArea(
                child: Padding(
                  padding: accountSwitcherPadding(viewport),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: kAccountSwitcherMaxContentWidth,
                      ),
                      child: AnimatedSwitcher(
                        duration: context.motion.normal,
                        switchInCurve: context.motion.curve,
                        switchOutCurve: context.motion.curve,
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                              return FadeTransition(
                                opacity: animation,
                                child: AnimatedBuilder(
                                  animation: animation,
                                  builder:
                                      (BuildContext context, Widget? child) =>
                                          Transform.translate(
                                            offset: Offset(
                                              0,
                                              kAccountSwitcherViewRise *
                                                  (1 - animation.value),
                                            ),
                                            child: child,
                                          ),
                                  child: child,
                                ),
                              );
                            },
                        child: _buildView(
                          key: ValueKey<bool>(_managing),
                          l10n: l10n,
                          ordered: ordered,
                          visible: visible,
                          currentUserId: currentUserId,
                          showInstance: showInstance,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildView({
    required Key key,
    required FluxerLocalizations l10n,
    required List<StoredAccount> ordered,
    required List<StoredAccount> visible,
    required String? currentUserId,
    required bool showInstance,
  }) {
    final Size viewport = MediaQuery.sizeOf(context);
    final double stageGap = accountSwitcherStageGap(viewport);
    final double tileSize = accountSwitcherTileSize(viewport);
    final double columnGap = accountSwitcherColumnGap(viewport);
    final bool showSearch = _showSearch(ordered);
    final String query = _searchController.text.trim();
    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AccountSwitcherHeader(
          isManaging: _managing,
          showSlotHint: ordered.length > 1,
        ),
        if (showSearch) ...<Widget>[
          SizedBox(height: stageGap),
          AccountSwitcherSearchField(
            controller: _searchController,
            focusNode: _searchFocus,
          ),
        ],
        SizedBox(height: stageGap),
        Flexible(
          child: SingleChildScrollView(
            padding: kAccountSwitcherGridPadding,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double maxWidth = math.min(
                  constraints.maxWidth,
                  tileSize * kAccountSwitcherMaxColumns +
                      columnGap * (kAccountSwitcherMaxColumns - 1),
                );
                _columns = math.max(
                  1,
                  ((maxWidth + columnGap) / (tileSize + columnGap)).floor(),
                );
                if (visible.isEmpty && query.isNotEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: context.layout.s8,
                      horizontal: context.layout.s4,
                    ),
                    child: Text(
                      l10n.accountSwitcherNoMatches(query),
                      textAlign: TextAlign.center,
                      style: accountSwitcherSublineStyle(context),
                    ),
                  );
                }
                return Center(
                  child: SizedBox(
                    width: maxWidth,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: columnGap,
                      runSpacing: accountSwitcherRowGap(viewport),
                      children: <Widget>[
                        for (int i = 0; i < visible.length; i++)
                          AccountSwitcherReorderableTile(
                            key: _tileKeys.putIfAbsent(
                              _tileKeyId(visible[i].userId),
                              GlobalKey.new,
                            ),
                            userId: visible[i].userId,
                            enabled: _canReorder,
                            feedbackWidth: tileSize,
                            onHover: (String dragged) =>
                                _previewDrop(dragged, visible[i].userId),
                            onDrop: _commitDrag,
                            onCancel: () => setState(() => _dragOrder = null),
                            child: AccountSwitcherTile(
                              account: visible[i],
                              tileSize: tileSize,
                              isCurrent: visible[i].userId == currentUserId,
                              isFocused: _showFocus && _focusedIndex == i,
                              isManaging: _managing,
                              showInstance: showInstance,
                              slot: _slotFor(ordered, visible[i]),
                              semanticsActions: _canReorder
                                  ? <CustomSemanticsAction, VoidCallback>{
                                      if (i > 0)
                                        CustomSemanticsAction(
                                          label: l10n.accountSwitcherMoveLeft,
                                        ): () =>
                                            _moveAccount(visible[i], -1),
                                      if (i < visible.length - 1)
                                        CustomSemanticsAction(
                                          label: l10n.accountSwitcherMoveRight,
                                        ): () =>
                                            _moveAccount(visible[i], 1),
                                    }
                                  : null,
                              onTap: (Rect anchor) =>
                                  _activateAccount(visible[i], anchor),
                            ),
                          ),
                        if (query.isEmpty)
                          AccountSwitcherAddTile(
                            tileSize: tileSize,
                            isFocused:
                                _showFocus && _focusedIndex == visible.length,
                            onTap: _openAddAccount,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: stageGap),
        if (_managing)
          FluxerButton.primary(
            label: l10n.accountSwitcherDone,
            fitContent: true,
            onPressed: () => setState(() => _managing = false),
          )
        else
          FluxerButton.secondary(
            label: l10n.accountManageTitle,
            fitContent: true,
            onPressed: () => setState(() => _managing = true),
          ),
      ],
    );
  }

  int? _slotFor(List<StoredAccount> ordered, StoredAccount account) {
    final int index = ordered.indexWhere(
      (StoredAccount a) => a.userId == account.userId,
    );
    return index >= 0 && index < kAccountSwitcherSlotActions.length
        ? index + 1
        : null;
  }
}
