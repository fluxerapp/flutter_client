import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/activity_mark.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/call_timer.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon_button.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_labels.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_layout.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LocationTabView extends ConsumerStatefulWidget {
  const LocationTabView({
    required this.tab,
    required this.position,
    required this.count,
    required this.width,
    required this.focusNode,
    required this.onClosedFromKeyboard,
    this.height = kLocationTabHeight,
    this.tint,
    this.isDragged = false,
    this.semanticsActions,
    this.splitHalf,
    this.splitShown = false,
    super.key,
  });

  final LocationTab tab;
  final int position;
  final int count;
  final double width;
  final double height;
  final FocusNode focusNode;
  final VoidCallback onClosedFromKeyboard;
  final Color? tint;
  final bool isDragged;
  final Map<CustomSemanticsAction, VoidCallback>? semanticsActions;
  final SplitSide? splitHalf;
  final bool splitShown;

  @override
  ConsumerState<LocationTabView> createState() => _LocationTabViewState();
}

class _LocationTabViewState extends ConsumerState<LocationTabView> {
  static const double _kSlot = 20;
  static const double _kRadius = 6;
  static const double _kGap = 6;
  static const double _kSplitMarkSize = 12;
  static const double _kSplitDividerInset = 7;
  static const double _kPartnerAlpha = 0.45;

  LocationTab get _tab => widget.tab;

  bool get _iconOnly => widget.width <= kLocationTabIconOnlyWidth;

  Size get _slotHitArea => widget.height > kLocationTabHeight
      ? Size(_kSlot + 16, widget.height)
      : const Size.square(_kSlot);

  LocationTabs get _tabs => ref.read(locationTabsProvider.notifier);

  void _openMenu(Offset position) =>
      unawaited(showLocationTabMenu(ref, _tab, position: position));

  void _openMenuBelow() => _openMenu(stripMenuPosition(context));

  BorderRadiusDirectional get _radius {
    const Radius round = Radius.circular(_kRadius);
    return switch (widget.splitHalf) {
      SplitSide.left => const BorderRadiusDirectional.horizontal(start: round),
      SplitSide.right => const BorderRadiusDirectional.horizontal(end: round),
      null => const BorderRadiusDirectional.all(round),
    };
  }

  Color _background({required bool active, required bool hovered}) {
    final Color tint =
        widget.tint?.withValues(alpha: 0.12) ?? Colors.transparent;
    final Color base = widget.isDragged
        ? Color.alphaBlend(tint, context.colors.backgroundSecondary)
        : tint;
    return Color.alphaBlend(
      active || widget.isDragged
          ? context.colors.backgroundModifierSelected
          : widget.splitShown
          ? context.colors.backgroundModifierSelected.withValues(
              alpha:
                  context.colors.backgroundModifierSelected.a * _kPartnerAlpha,
            )
          : hovered
          ? context.colors.backgroundModifierHover
          : Colors.transparent,
      base,
    );
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !node.hasPrimaryFocus) {
      return KeyEventResult.ignored;
    }
    final bool closes =
        event.logicalKey == LogicalKeyboardKey.delete ||
        event.logicalKey == LogicalKeyboardKey.backspace;
    if (!closes ||
        !ref
            .read(locationTabsProvider)
            .canClose(_tab.id, evenIfPinned: false)) {
      return KeyEventResult.ignored;
    }
    _tabs.close(_tab.id, evenIfPinned: false);
    widget.onClosedFromKeyboard();
    return KeyEventResult.handled;
  }

  String _splitLabel(FluxerLocalizations l10n, String name) =>
      widget.splitHalf == null ? name : l10n.tabsSplitPane(name);

  Widget? _action(FluxerLocalizations l10n, {required bool revealed}) {
    final bool closable = ref.watch(
      locationTabsProvider.select(
        (LocationTabsState state) =>
            state.canClose(_tab.id, evenIfPinned: false),
      ),
    );
    if (_tab.pinned) {
      return SizedBox.fromSize(
        size: _slotHitArea,
        child: revealed
            ? ExcludeFocus(
                child: LocationTabIconButton(
                  icon: PhosphorIconsBold.dotsThree,
                  label: l10n.tabsOptions,
                  size: _kSlot,
                  iconSize: 12,
                  radius: 4,
                  hitArea: _slotHitArea,
                  onTap: _openMenuBelow,
                ),
              )
            : Center(
                child: PhosphorIcon(
                  PhosphorIconsFill.pushPin,
                  size: 12,
                  color: context.colors.textPrimaryMuted,
                ),
              ),
      );
    }
    if (!closable || !revealed) {
      return null;
    }
    return ExcludeFocus(
      child: LocationTabIconButton(
        icon: PhosphorIconsBold.x,
        label: l10n.tabsClose,
        size: _kSlot,
        iconSize: 12,
        radius: 4,
        hitArea: _slotHitArea,
        onTap: () => _tabs.close(_tab.id, evenIfPinned: false),
      ),
    );
  }

  DateTime? _callSince() {
    final String? channelId = locationTabChannelId(_tab.route);
    final bool inCall =
        channelId != null &&
        ref.watch(
          voiceSessionProvider.select(
            (state) => state.isInVoice && state.channelId == channelId,
          ),
        );
    if (!inCall) {
      return null;
    }
    ref.watch(accountSessionsRevisionProvider);
    final String? accountId = ref.read(sessionAccountIdProvider);
    return accountId == null
        ? null
        : ref.read(accountSessionsProvider)?.sessionFor(accountId)?.callSince;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool active = ref.watch(
      locationTabsProvider.select((state) => state.focusedTabId == _tab.id),
    );
    final bool onScreen = active || widget.splitShown;
    final LocationTabDescription description = ref.watch(
      locationTabDescriptionProvider(_tab.route),
    );
    final String label = locationTabLabel(
      description,
      l10n,
      productName: ref.watch(
        instanceRuntimeConfigProvider.select((config) => config.productName),
      ),
    );
    final LocationTabActivity activity = onScreen
        ? kNoTabActivity
        : ref.watch(locationTabUnreadProvider(_tab.route));
    final DateTime? callSince = _callSince();
    final bool showUnread = activity.unread && activity.mentions == 0;
    return Listener(
      onPointerDown: (PointerDownEvent event) {
        if (event.buttons == kMiddleMouseButton) {
          _tabs.close(_tab.id, evenIfPinned: false);
        }
      },
      child: FluxerTooltip(
        message: label,
        position: FluxerTooltipPosition.below,
        excludeFromSemantics: true,
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: (_, KeyEvent event) => _onKey(widget.focusNode, event),
          child: FluxerTappable(
            focusNode: widget.focusNode,
            onTap: () => _tabs.selectTab(_tab.id),
            onSecondaryTapUp: (TapUpDetails details) =>
                _openMenu(details.globalPosition),
            customSemanticsActions: widget.semanticsActions,
            selected: active,
            container: true,
            showFocusRing: false,
            semanticLabel: _splitLabel(
              l10n,
              locationTabSemanticLabel(
                label,
                l10n,
                mentions: activity.mentions,
                unread: showUnread,
                inCall: callSince != null,
              ),
            ),
            semanticValue: l10n.quickSwitcherResultPosition(
              widget.position,
              widget.count,
            ),
            builder: (BuildContext context, Set<WidgetState> states) {
              final bool hovered = states.contains(WidgetState.hovered);
              final BorderRadius radius = _radius.resolve(
                Directionality.of(context),
              );
              final bool revealed =
                  active || hovered || states.contains(WidgetState.focused);
              final Color foreground =
                  active || hovered || widget.isDragged || widget.splitShown
                  ? context.colors.textPrimary
                  : context.colors.textSecondary;
              final Widget? action = _action(l10n, revealed: revealed);
              final Widget icon = LocationTabIcon(
                description: description,
                color: _iconOnly && callSince != null
                    ? Color.lerp(
                        context.colors.textSecondary,
                        context.colors.statusOnline,
                        0.8,
                      )!
                    : foreground,
              );
              return SizedBox(
                width: widget.width,
                height: widget.height,
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    FluxerFocusRing(
                      focused: states.contains(WidgetState.focused),
                      borderRadius: radius,
                      child: Container(
                        width: widget.width,
                        height: kLocationTabHeight,
                        padding: EdgeInsets.symmetric(
                          horizontal: _iconOnly ? 0 : 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: radius,
                          color: _background(active: active, hovered: hovered),
                        ),
                        child: _iconOnly
                            ? ExcludeSemantics(
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: <Widget>[
                                    icon,
                                    if (activity.mentions > 0)
                                      PositionedDirectional(
                                        top: 2,
                                        end: 2,
                                        child: LocationTabMentionCount(
                                          mentions: activity.mentions,
                                          corner: true,
                                        ),
                                      )
                                    else if (showUnread)
                                      const PositionedDirectional(
                                        top: 6,
                                        end: 6,
                                        child: LocationTabUnreadDot(),
                                      ),
                                  ],
                                ),
                              )
                            : Row(
                                children: <Widget>[
                                  icon,
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: ExcludeSemantics(
                                      child: Row(
                                        children: <Widget>[
                                          Flexible(
                                            child: Text(
                                              label,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textScaler: TextScaler.noScaling,
                                              style: TextStyle(
                                                color: foreground,
                                                fontSize: 13,
                                                height: 16 / 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          if (widget.splitHalf ==
                                              SplitSide.left) ...<Widget>[
                                            const SizedBox(width: _kGap),
                                            PhosphorIcon(
                                              PhosphorIconsFill
                                                  .squareSplitHorizontal,
                                              size: _kSplitMarkSize,
                                              color: context
                                                  .colors
                                                  .textPrimaryMuted,
                                            ),
                                          ],
                                          if (!active &&
                                              callSince != null) ...<Widget>[
                                            const SizedBox(width: 6),
                                            LocationTabCallTimer(
                                              since: callSince,
                                            ),
                                          ],
                                          if (activity.mentions >
                                              0) ...<Widget>[
                                            const SizedBox(width: 6),
                                            LocationTabMentionCount(
                                              mentions: activity.mentions,
                                            ),
                                          ],
                                          if (showUnread) ...<Widget>[
                                            const SizedBox(width: 6),
                                            const LocationTabUnreadDot(),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (action != null)
                                    const SizedBox(width: _kSlot + 4),
                                ],
                              ),
                      ),
                    ),
                    if (widget.splitHalf == SplitSide.right)
                      PositionedDirectional(
                        start: 0,
                        width: 1,
                        height: kLocationTabHeight - _kSplitDividerInset * 2,
                        child: ColoredBox(
                          color: context.colors.backgroundModifierAccent,
                        ),
                      ),
                    if (action != null && !_iconOnly)
                      PositionedDirectional(
                        end: 0,
                        top: 0,
                        bottom: 0,
                        width: _kSlot + 16,
                        child: Center(child: action),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
