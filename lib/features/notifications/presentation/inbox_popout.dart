import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/inbox_tab.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/mention_filters_sheet.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/mentions_body.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/section.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/unreads_body.dart';
import 'package:fluxer_app/features/notifications/providers/inbox_tab_request_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef InboxPopoutAnchorBuilder =
    Widget Function(
      BuildContext context, {
      required bool isOpen,
      required VoidCallback toggle,
    });

class InboxPopoutButton extends ConsumerStatefulWidget {
  const InboxPopoutButton({required this.anchorBuilder, super.key});

  final InboxPopoutAnchorBuilder anchorBuilder;

  @override
  ConsumerState<InboxPopoutButton> createState() => _InboxPopoutButtonState();
}

class _InboxPopoutButtonState extends ConsumerState<InboxPopoutButton>
    with SingleTickerProviderStateMixin {
  static const double _kDefaultHeight = 900;
  static const double _kDefaultWidth = 600;
  static const double _kMinHeight = 400;
  static const double _kViewportPadding = 16;
  static const double _kAnchorGap = 8;

  final OverlayPortalController _overlayController = OverlayPortalController();
  InboxTab? _initialTab;
  int _openCount = 0;

  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: FluxerMotionTheme.normalDuration,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _openRequestedTab());
  }

  void _openRequestedTab() {
    if (!mounted || !TickerMode.valuesOf(context).enabled) {
      return;
    }
    final InboxTab? tab = ref.read(inboxTabRequestProvider.notifier).consume();
    if (tab == null) {
      return;
    }
    setState(() {
      _initialTab = tab;
      _openCount++;
      if (!_overlayController.isShowing) {
        _overlayController.show();
      }
    });
    _animationController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animationController.duration = context.motion.normal;
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_overlayController.isShowing) {
      _close();
      return;
    }
    setState(() {
      _initialTab = null;
      _openCount++;
      _overlayController.show();
    });
    _animationController.forward();
  }

  void _close() {
    unawaited(
      _animationController.reverse().then((_) {
        if (mounted && _overlayController.isShowing) {
          setState(_overlayController.hide);
        }
      }),
    );
  }

  Widget _buildOverlay(BuildContext context, OverlayChildLayoutInfo info) {
    final FluxerColorTheme colors = context.colors;
    final FluxerLayoutTheme layout = context.layout;
    final bool desktop = usesDesktopPointerUi(context);
    final EdgeInsets insets = MediaQuery.paddingOf(context);
    final Size overlay = info.overlaySize;
    final Rect anchor = MatrixUtils.transformRect(
      info.childPaintTransform,
      Offset.zero & info.childSize,
    );

    final double minLeft = insets.left + _kViewportPadding;
    final double maxRight = overlay.width - insets.right - _kViewportPadding;
    final double minTop = insets.top + _kViewportPadding;
    final double maxBottom = overlay.height - insets.bottom - _kViewportPadding;

    final double width = math.max(
      0,
      math.min(_kDefaultWidth, maxRight - minLeft),
    );
    final double desiredHeight = math.max(
      0,
      math.min(_kDefaultHeight, maxBottom - minTop),
    );
    final double spaceBelow = maxBottom - anchor.bottom - _kAnchorGap;
    final double spaceAbove = anchor.top - _kAnchorGap - minTop;
    final bool openUpward =
        spaceBelow < math.min(desiredHeight, _kMinHeight) &&
        spaceAbove > spaceBelow;
    final double height = math.max(
      0,
      math.min(desiredHeight, openUpward ? spaceAbove : spaceBelow),
    );
    final double preferredLeft = Directionality.of(context) == TextDirection.rtl
        ? anchor.left
        : anchor.right - width;
    final double left = math.max(
      minLeft,
      math.min(preferredLeft, maxRight - width),
    );
    final double top = openUpward
        ? anchor.top - _kAnchorGap - height
        : anchor.bottom + _kAnchorGap;

    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: FluxerGestureDetector(
            onTap: _close,
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            child: const ColoredBox(color: Colors.transparent),
          ),
        ),
        Positioned(
          left: left,
          top: top,
          width: width,
          height: height,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: desktop
                    ? fluxerFormSurfaceBackground(context)
                    : colors.backgroundSecondary,
                borderRadius: layout.radiusLg,
                border: Border.all(color: colors.backgroundModifierAccent),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.2),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: layout.radiusLg,
                child: InboxPopout(
                  key: ValueKey<int>(_openCount),
                  initialTab: _initialTab,
                  onClose: _close,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<InboxTab?>(inboxTabRequestProvider, (_, InboxTab? next) {
      if (next != null) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _openRequestedTab(),
        );
      }
    });
    final bool isOpen = _overlayController.isShowing;
    return OverlayPortal.overlayChildLayoutBuilder(
      controller: _overlayController,
      overlayChildBuilder:
          (BuildContext context, OverlayChildLayoutInfo info) => FluxerLayer(
            onClose: _close,
            semanticLabel: FluxerLocalizations.of(context).channelHeaderInbox,
            trapFocus: usesDesktopPointerUi(context),
            child: _buildOverlay(context, info),
          ),
      child: widget.anchorBuilder(context, isOpen: isOpen, toggle: _toggle),
    );
  }
}

class InboxPopout extends ConsumerStatefulWidget {
  const InboxPopout({this.onClose, this.initialTab, super.key});

  final VoidCallback? onClose;
  final InboxTab? initialTab;

  @override
  ConsumerState<InboxPopout> createState() => _InboxPopoutState();
}

class _InboxPopoutState extends ConsumerState<InboxPopout> {
  static const double _kSidebarWidth = 46;
  static const double _kOtherAccountsMaxHeight = 0.45;

  late InboxTab _activeTab = widget.initialTab ?? InboxTab.unreads;

  void _jumpToBookmark(BookmarkItem item) {
    final ProviderContainer container = ref.container;
    widget.onClose?.call();
    jumpToBookmark(container, item);
  }

  Future<void> _confirmAndMarkAllAsRead() async {
    final bool skipConfirmation = ref.read(
      advancedPreferencesProvider.select(
        (state) => state.skipMarkAllAsReadConfirmation,
      ),
    );
    if (!skipConfirmation) {
      final bool? confirmed = await showFluxerSettingsConfirmSheet(
        context,
        title: FluxerLocalizations.of(context).notificationsMarkAsRead,
        description: FluxerLocalizations.of(
          context,
        ).advancedSettingSkipMarkAllAsReadDescription,
        confirmLabel: FluxerLocalizations.of(context).notificationsMarkAsRead,
      );
      if (confirmed != true || !mounted) {
        return;
      }
    }
    await _markAllAsRead();
  }

  Future<void> _markAllAsRead() async {
    final List<UnreadInboxEntry> entries = await ref.read(
      unreadInboxChannelListProvider.future,
    );
    if (entries.isEmpty || !mounted) {
      return;
    }
    final NotificationsRepository repo = ref.read(
      notificationsRepositoryProvider,
    );
    await repo.markAllInboxChannelsAsRead(entries);
    ref.invalidate(unreadInboxChannelListProvider);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AsyncValue<List<UnreadInboxEntry>> unreadAsync = ref.watch(
      unreadInboxChannelListProvider,
    );
    final bool canMarkAllRead = unreadAsync.maybeWhen(
      data: (List<UnreadInboxEntry> list) => list.isNotEmpty,
      orElse: () => false,
    );
    final bool desktop = usesDesktopPointerUi(context);
    final bool bookmarks = ref.watch(favoritesEnabledProvider);

    final Widget tabs = Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        DecoratedBox(
          decoration: BoxDecoration(
            color: desktop
                ? fluxerFormSurfaceBackground(context)
                : colors.backgroundSecondary,
            border: BorderDirectional(
              end: BorderSide(color: colors.backgroundModifierAccent),
            ),
          ),
          child: SizedBox(
            width: _kSidebarWidth,
            child: Column(
              children: <Widget>[
                const SizedBox(height: 8),
                _InboxSidebarTab(
                  tooltip: l10n.notificationsFilterUnreads,
                  icon: PhosphorIconsFill.bell,
                  isActive: _activeTab == InboxTab.unreads,
                  onTap: () => setState(() => _activeTab = InboxTab.unreads),
                ),
                const SizedBox(height: 8),
                _InboxSidebarTab(
                  tooltip: l10n.notificationsBookmarksTooltip,
                  icon: bookmarks
                      ? PhosphorIconsFill.bookmarkSimple
                      : desktop
                      ? PhosphorIconsRegular.bookmarkSimple
                      : PhosphorIconsBold.bookmarkSimple,
                  isActive: _activeTab == InboxTab.bookmarks,
                  onTap: () => setState(() => _activeTab = InboxTab.bookmarks),
                ),
                const SizedBox(height: 8),
                _InboxSidebarTab(
                  tooltip: l10n.notificationsFilterMentions,
                  icon: desktop ? PhosphorIconsBold.at : PhosphorIconsFill.at,
                  isActive: _activeTab == InboxTab.mentions,
                  onTap: () => setState(() => _activeTab = InboxTab.mentions),
                ),
                const Spacer(),
                if (_activeTab == InboxTab.mentions)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FluxerTooltip(
                      message: l10n.notificationsMentionFilterTooltip,
                      position: FluxerTooltipPosition.right,
                      excludeFromSemantics: true,
                      child: _InboxSidebarActionButton(
                        icon: PhosphorIconsBold.funnel,
                        label: l10n.notificationsMentionFilterTooltip,
                        onPressed: () => unawaited(
                          showMentionFiltersSheet(
                            context,
                            title: l10n.notificationsMentionFiltersTitle,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_activeTab == InboxTab.unreads)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FluxerTooltip(
                      message: l10n.notificationsMarkAsRead,
                      position: FluxerTooltipPosition.right,
                      excludeFromSemantics: true,
                      child: _InboxSidebarActionButton(
                        icon: PhosphorIconsBold.check,
                        label: l10n.notificationsMarkAsRead,
                        onPressed: canMarkAllRead
                            ? () => unawaited(_confirmAndMarkAllAsRead())
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Expanded(
          child: switch (_activeTab) {
            InboxTab.unreads => const NotificationsUnreadsBody(),
            InboxTab.bookmarks when bookmarks => BookmarksList(
              mobile: !desktop,
              onJump: _jumpToBookmark,
            ),
            InboxTab.bookmarks => SavedMessagesBody(onClose: widget.onClose),
            InboxTab.mentions => const NotificationsMentionsBody(),
          },
        ),
      ],
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OtherAccountsInboxSection(
            maxHeight: constraints.maxHeight * _kOtherAccountsMaxHeight,
            onClose: widget.onClose,
          ),
          Expanded(child: tabs),
        ],
      ),
    );
  }
}

class _InboxSidebarTab extends StatelessWidget {
  const _InboxSidebarTab({
    required this.tooltip,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    if (!usesDesktopPointerUi(context)) {
      return FluxerTooltip(
        message: tooltip,
        position: FluxerTooltipPosition.right,
        excludeFromSemantics: true,
        child: Semantics(
          container: true,
          button: true,
          selected: isActive,
          label: tooltip,
          onTap: onTap,
          excludeSemantics: true,
          child: _InboxTouchIconButton(
            icon: icon,
            onTap: onTap,
            isActive: isActive,
          ),
        ),
      );
    }
    return FluxerTooltip(
      message: tooltip,
      position: FluxerTooltipPosition.right,
      excludeFromSemantics: true,
      child: FluxerTappable(
        selected: isActive,
        onTap: onTap,
        semanticLabel: tooltip,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return AnimatedContainer(
            duration: context.motion.fast,
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isActive
                  ? colors.backgroundModifierSelected
                  : hovered
                  ? colors.backgroundModifierHover
                  : Colors.transparent,
              borderRadius: context.layout.radiusMd,
            ),
            child: PhosphorIcon(
              icon,
              size: 16,
              color: isActive || hovered
                  ? colors.textPrimary
                  : colors.textPrimaryMuted,
            ),
          );
        },
      ),
    );
  }
}

class _InboxSidebarActionButton extends StatelessWidget {
  const _InboxSidebarActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    if (usesDesktopPointerUi(context)) {
      return FluxerButton.desktop(
        icon: icon,
        semanticLabel: label,
        extent: 30,
        borderRadius: 6,
        duration: Duration.zero,
        onPressed: onPressed,
      );
    }
    return Semantics(
      container: true,
      button: true,
      label: label,
      enabled: onPressed != null,
      onTap: onPressed,
      excludeSemantics: true,
      child: _InboxTouchIconButton(icon: icon, onTap: onPressed),
    );
  }
}

class _InboxTouchIconButton extends StatelessWidget {
  const _InboxTouchIconButton({
    required this.icon,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final bool enabled = onTap != null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        hoverColor: enabled ? colors.backgroundModifierHover : null,
        onTap: onTap,
        child: Opacity(
          opacity: enabled ? 1 : 0.5,
          child: Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isActive
                  ? colors.backgroundModifierSelected
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: PhosphorIcon(
              icon,
              size: 16,
              color: isActive ? colors.textPrimary : colors.textPrimaryMuted,
            ),
          ),
        ),
      ),
    );
  }
}
