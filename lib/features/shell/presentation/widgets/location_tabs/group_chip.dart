import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/activity_mark.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/shell/utils/tab_group_labels.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class TabGroupChip extends ConsumerWidget {
  const TabGroupChip({
    required this.group,
    required this.count,
    required this.height,
    required this.focusNode,
    this.semanticsActions,
    this.isDropTarget = false,
    super.key,
  });

  static const double _kHeight = 22;
  static const double _kMaxWidth = 136;
  static const double _kGap = 4;
  static const double _kDot = 10;
  static const double _kCaret = 10;
  static const double _kEnd = 6;
  static const double _kNamedStart = 8;
  static const double _kMinCount = 16;
  static const double _kCountPadding = 8;
  static const TextStyle _kNameStyle = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
  );

  final TabGroup group;
  final int count;
  final double height;
  final FocusNode focusNode;
  final Map<CustomSemanticsAction, VoidCallback>? semanticsActions;
  final bool isDropTarget;

  static double widthOf(
    BuildContext context,
    TabGroup group,
    LocationTabActivity activity,
  ) {
    final TextStyle base = DefaultTextStyle.of(context).style;
    double measure(String text, TextStyle style) {
      final TextPainter painter = TextPainter(
        text: TextSpan(text: text, style: base.merge(style)),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      final double width = painter.width.ceilToDouble();
      painter.dispose();
      return width;
    }

    final double name = group.name.isEmpty
        ? _kEnd + _kDot
        : _kNamedStart + measure(group.name, _kNameStyle);
    final double mark = activity.mentions > 0
        ? _kGap +
              math.max(
                _kMinCount,
                _kCountPadding +
                    measure(
                      formatBadgeCount(activity.mentions),
                      const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        fontFeatures: <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
              )
        : activity.unread
        ? _kGap + LocationTabUnreadDot.kSize
        : 0;
    return math.min(_kMaxWidth, name + mark + _kGap + _kCaret + _kEnd);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final LocationTabActivity activity = ref.watch(
      tabGroupActivityProvider(group.id),
    );
    final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
    final Color color = group.color.color;
    final Color primary = context.colors.textPrimary;
    final Color foreground = Color.lerp(primary, color, 0.5)!;
    final double collapsedTurn = Directionality.of(context) == TextDirection.rtl
        ? 0.25
        : -0.25;
    return FluxerTappable(
      focusNode: focusNode,
      onTap: () => tabs.toggleGroupCollapsed(group.id),
      onSecondaryTapUp: (TapUpDetails details) => unawaited(
        showTabGroupMenu(ref, group.id, position: details.globalPosition),
      ),
      container: true,
      expanded: !group.collapsed,
      showFocusRing: false,
      customSemanticsActions: semanticsActions,
      excludeChildSemantics: true,
      semanticLabel: tabGroupSemanticLabel(
        group,
        l10n,
        count: count,
        mentions: activity.mentions,
        unread: activity.unread,
      ),
      builder: (BuildContext context, Set<WidgetState> states) => SizedBox(
        height: height,
        child: Center(
          child: FluxerFocusRing(
            focused: states.contains(WidgetState.focused),
            borderRadius: BorderRadius.circular(6),
            child: Container(
              height: _kHeight,
              padding: EdgeInsetsDirectional.only(
                start: group.name.isEmpty ? _kEnd : _kNamedStart,
                end: _kEnd,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: color.withValues(
                  alpha: isDropTarget || states.contains(WidgetState.hovered)
                      ? 0.32
                      : 0.22,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: _kGap,
                children: <Widget>[
                  if (group.name.isEmpty)
                    Container(
                      width: _kDot,
                      height: _kDot,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.lerp(primary, color, 0.85),
                      ),
                    )
                  else
                    Flexible(
                      child: Text(
                        group.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textScaler: TextScaler.noScaling,
                        style: _kNameStyle.copyWith(color: foreground),
                      ),
                    ),
                  if (activity.mentions > 0)
                    LocationTabMentionCount(mentions: activity.mentions)
                  else if (activity.unread)
                    const LocationTabUnreadDot(),
                  AnimatedRotation(
                    turns: group.collapsed ? collapsedTurn : 0,
                    duration: context.motion.normal,
                    curve: Curves.ease,
                    child: PhosphorIcon(
                      PhosphorIconsBold.caretDown,
                      size: _kCaret,
                      color: foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
