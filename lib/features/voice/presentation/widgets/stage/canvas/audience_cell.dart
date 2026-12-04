import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/stage_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/status_disc.dart';
import 'package:fluxer_app/features/voice/utils/menu_anchor.dart';
import 'package:fluxer_app/features/voice/utils/stage/semantics.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageAudienceCell extends ConsumerWidget {
  const VoiceStageAudienceCell({
    required this.guildId,
    required this.channelId,
    required this.row,
    required this.isSelf,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageAudienceRow row;
  final bool isSelf;

  static const double _kAvatarSize = 56;
  static const double _kBadgeSize = 20;
  static const double _kBadgeIconSize = 12;
  static const double _kBadgeOffset = -2;
  static const double _kNameSize = 14;
  static const double _kNameInset = 8;

  Future<void> _menu(BuildContext context, WidgetRef ref, Offset position) =>
      showVoiceStageAudienceMenu(
        context,
        ref,
        guildId: guildId,
        channelId: channelId,
        row: row,
        isSelf: isSelf,
        position: position,
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final String name = row.displayName;
    final bool hand =
        row.role == StageRole.requesting || row.role == StageRole.invited;
    final bool invited = row.role == StageRole.invited;
    return FluxerTappable(
      container: true,
      excludeChildSemantics: true,
      semanticLabel: stageAudienceSemanticsLabel(
        l10n,
        name: name,
        role: row.role,
        isSelf: isSelf,
      ),
      customSemanticsActions: voiceStageSemanticActions(
        l10n,
        ref,
        guildId: guildId,
        channelId: channelId,
        userId: row.userId,
        name: name,
        role: row.role,
        isSelf: isSelf,
      ),
      contextMenuSemanticLabel: l10n.a11yMoreOptionsFor(name),
      focusRingRadius: context.layout.radiusLg,
      onTap: () => unawaited(
        FluxerUserProfileSheet.show(
          context,
          userId: row.userId,
          guildId: guildId,
        ),
      ),
      onLongPress: () =>
          unawaited(_menu(context, ref, voiceMenuAnchor(context))),
      onSecondaryTapUp: (TapUpDetails details) =>
          unawaited(_menu(context, ref, details.globalPosition)),
      builder: (BuildContext context, Set<WidgetState> states) =>
          AnimatedContainer(
            duration: context.motion.fast,
            decoration: BoxDecoration(
              color: states.contains(WidgetState.hovered)
                  ? context.colors.backgroundModifierHover
                  : Colors.transparent,
              borderRadius: context.layout.radiusLg,
            ),
            padding: EdgeInsets.only(top: context.layout.s2),
            child: Column(
              spacing: context.layout.s2,
              children: <Widget>[
                SizedBox.square(
                  dimension: _kAvatarSize,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      FluxerAvatar.user(
                        userId: row.userId,
                        imageUrl: resolveGuildMemberAvatarUrl(
                          guildId: guildId,
                          userId: row.userId,
                          memberAvatar: row.memberAvatar,
                          userAvatarHash: row.userAvatar,
                        ),
                        fallbackText: name,
                        avatarColor: row.avatarColor,
                        size: _kAvatarSize,
                        showStatus: false,
                      ),
                      if (hand)
                        PositionedDirectional(
                          top: _kBadgeOffset,
                          end: _kBadgeOffset,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0.6, end: 1),
                            duration: context.motion.normal,
                            builder:
                                (
                                  BuildContext context,
                                  double scale,
                                  Widget? child,
                                ) => Opacity(
                                  opacity: (scale - 0.6) / 0.4,
                                  child: Transform.scale(
                                    scale: scale,
                                    child: child,
                                  ),
                                ),
                            child: VoiceStageStatusDisc(
                              icon: PhosphorIconsFill.handPalm,
                              size: _kBadgeSize,
                              iconSize: _kBadgeIconSize,
                              color: invited
                                  ? context.colors.statusOnline
                                  : context.colors.textOnBrandPrimary,
                              background: invited
                                  ? (light
                                        ? context.colors.backgroundSecondary
                                        : context.colors.backgroundTertiary)
                                  : context.colors.brandPrimary,
                              ring: context.colors.backgroundPrimary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: _kNameInset / 2,
                  ),
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                      fontSize: _kNameSize,
                      fontWeight: FontWeight.w400,
                      height: 18 / _kNameSize,
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
