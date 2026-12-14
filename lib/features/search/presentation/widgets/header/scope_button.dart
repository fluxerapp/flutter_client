import 'dart:async';

import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/field_colors.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/icon_pressable.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchScopeButton extends StatefulWidget {
  const HeaderSearchScopeButton({
    required this.colors,
    required this.scope,
    required this.isGuildChannel,
    required this.onOpenMenu,
    super.key,
  });

  final HeaderSearchFieldColors colors;
  final MessageSearchScopeFilter scope;
  final bool isGuildChannel;
  final Future<void> Function(Rect anchorRect) onOpenMenu;

  @override
  State<HeaderSearchScopeButton> createState() =>
      _HeaderSearchScopeButtonState();
}

class _HeaderSearchScopeButtonState extends State<HeaderSearchScopeButton> {
  static const double _kIconSize = 16;
  static const double _kBadgeSize = 12;

  final GlobalKey _iconKey = GlobalKey();
  bool _hovered = false;
  bool _menuOpen = false;

  Future<void> _openMenu() async {
    final RenderObject? icon = _iconKey.currentContext?.findRenderObject();
    if (_menuOpen || icon is! RenderBox || !icon.hasSize) {
      return;
    }
    setState(() => _menuOpen = true);
    try {
      await widget.onOpenMenu(icon.localToGlobal(Offset.zero) & icon.size);
    } finally {
      if (mounted) {
        setState(() => _menuOpen = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final HeaderSearchFieldColors colors = widget.colors;
    final bool active = _hovered || _menuOpen;
    final String label = l10n.channelHeaderSearchScopeButtonLabel(
      searchScopeLabel(
        l10n,
        widget.scope,
        isGuildChannel: widget.isGuildChannel,
      ),
    );
    return Semantics(
      button: true,
      label: label,
      expanded: _menuOpen,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: HeaderSearchIconPressable(
          focusColor: colors.clearHoverBackground,
          onTap: () => unawaited(_openMenu()),
          onHover: (bool hovered) => setState(() => _hovered = hovered),
          child: SizedBox.square(
            key: _iconKey,
            dimension: _kIconSize,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                PhosphorIcon(
                  PhosphorIconsFill.magnifyingGlass,
                  size: _kIconSize,
                  color: active ? colors.clearHover : colors.icon,
                ),
                if (widget.scope != MessageSearchScopeFilter.current)
                  PositionedDirectional(
                    start: -4,
                    bottom: -4,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.badgeBackground,
                        border: Border.all(color: colors.badgeBorder),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: SizedBox.square(
                        dimension: _kBadgeSize,
                        child: Center(
                          child: PhosphorIcon(
                            searchScopeIcon(widget.scope),
                            size: 8,
                            color: active
                                ? colors.clearHover
                                : colors.badgeIcon,
                          ),
                        ),
                      ),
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
