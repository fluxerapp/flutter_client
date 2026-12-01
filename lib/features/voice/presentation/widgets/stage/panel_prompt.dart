import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/meta_item.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePanelPrompt extends ConsumerWidget {
  const VoiceStagePanelPrompt({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool barShown = ref.watch(stageBarShownProvider(channelId));
    if (barShown) {
      return const SizedBox.shrink();
    }
    final StageRole role = ref.watch(stageSelfRoleProvider(guildId, channelId));
    final bool handlesRequests = ref.watch(
      stagePermissionsProvider(channelId).select((p) => p.handlesRequests),
    );
    final int requestCount = handlesRequests
        ? ref.watch(
            stageCountsProvider(channelId).select((c) => c.requestCount),
          )
        : 0;
    final bool showInvite = role == StageRole.invited;
    final bool showRequests = requestCount > 0;
    if (!showInvite && !showRequests) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(top: context.layout.s2),
      child: Semantics(
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s2,
          children: <Widget>[
            if (showInvite)
              VoiceStageInvitePrompt(guildId: guildId, channelId: channelId),
            if (showRequests)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FluxerTappable(
                  onTap: () => unawaited(
                    showVoiceStageAudience(
                      context,
                      guildId: guildId,
                      channelId: channelId,
                    ),
                  ),
                  builder: (BuildContext context, Set<WidgetState> states) =>
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: states.contains(WidgetState.hovered)
                              ? context.colors.backgroundModifierHover
                              : context.colors.backgroundTertiary,
                          borderRadius: context.layout.radiusMd,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.layout.s1,
                            horizontal: context.layout.s2,
                          ),
                          child: VoiceStageMetaItem(
                            icon: PhosphorIconsFill.handPalm,
                            label: FluxerLocalizations.of(
                              context,
                            ).stageRequestCount(requestCount),
                            gap: context.layout.s2,
                            style: context.textStyles.smallText.copyWith(
                              color: context.colors.textPrimary,
                              fontSize: 13,
                              height: 18 / 13,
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
}
