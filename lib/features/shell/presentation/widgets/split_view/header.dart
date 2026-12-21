import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/header_icon_button.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SplitPaneHeader extends ConsumerWidget {
  const SplitPaneHeader({
    required this.tabId,
    required this.description,
    required this.label,
    super.key,
  });

  static const double _kPadding = 16;
  static const double _kIconSize = 24;
  static const double _kNameGap = 12;
  static const double _kActionsGap = 8;

  final String tabId;
  final LocationTabDescription description;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
    return Container(
      height: context.layout.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: _kPadding),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.userAreaDividerColor),
        ),
      ),
      child: Row(
        children: <Widget>[
          LocationTabIcon(
            description: description,
            color: context.colors.textPrimaryMuted,
            size: _kIconSize,
          ),
          const SizedBox(width: _kNameGap),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(width: _kNameGap),
          ChannelHeaderIconButton(
            icon: PhosphorIconsRegular.arrowsOutSimple,
            label: l10n.tabsSplitOpenAsMain,
            onPressed: tabs.openRightAsMain,
          ),
          const SizedBox(width: _kActionsGap),
          Builder(
            builder: (BuildContext anchor) => ChannelHeaderIconButton(
              icon: PhosphorIconsBold.dotsThree,
              label: l10n.tabsSplitOptions,
              expanded: false,
              onPressed: () => unawaited(
                showSplitViewMenu(
                  ref,
                  tabId,
                  position: stripMenuPosition(anchor),
                ),
              ),
            ),
          ),
          const SizedBox(width: _kActionsGap),
          ChannelHeaderIconButton(
            icon: PhosphorIconsBold.x,
            label: l10n.tabsSplitExit,
            keybindAction: KeybindAction.tabsToggleSplit,
            onPressed: tabs.exitSplit,
          ),
        ],
      ),
    );
  }
}
