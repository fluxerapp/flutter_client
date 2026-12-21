import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/jump_button.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_item.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchResultMessageCard extends StatefulWidget {
  const ChannelSearchResultMessageCard({
    required this.message,
    required this.guildId,
    required this.onJump,
    super.key,
  });

  static const double _kRadius = 6;
  static const double _kGap = 8;

  final Message message;
  final String? guildId;
  final VoidCallback onJump;

  @override
  State<ChannelSearchResultMessageCard> createState() =>
      _ChannelSearchResultMessageCardState();
}

class _ChannelSearchResultMessageCardState
    extends State<ChannelSearchResultMessageCard> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool showJump = _hovered || _focused;
    return Padding(
      padding: const EdgeInsets.only(
        bottom: ChannelSearchResultMessageCard._kGap,
      ),
      child: NewTabClickArea.resolved(
        resolve: () => messageTabRoute(
          ProviderScope.containerOf(context, listen: false),
          widget.message,
          guildId: widget.guildId,
        ),
        child: FluxerRovingFocusItem(
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: Material(
              color: context.colors.backgroundSecondaryLighter,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ChannelSearchResultMessageCard._kRadius,
                ),
                side: BorderSide(
                  color: context.colors.backgroundHeaderSecondary,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Semantics(
                container: true,
                onTapHint: l10n.channelDetailsJumpToMessage,
                child: InkWell(
                  onTap: widget.onJump,
                  onFocusChange: (bool focused) =>
                      setState(() => _focused = focused),
                  child: Stack(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: MessageItem(
                          message: widget.message,
                          inboxPreviewMode: true,
                          hideMentionHighlight: true,
                          previewRoleGuildId: widget.guildId,
                          hoverTint: false,
                        ),
                      ),
                      if (showJump)
                        PositionedDirectional(
                          top: 6,
                          end: 6,
                          child: ChannelSearchJumpButton(onTap: widget.onJump),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
