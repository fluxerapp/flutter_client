import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/live_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/speakers_line.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageLiveCard extends ConsumerWidget {
  const VoiceStageLiveCard({required this.guildId, super.key});

  final String guildId;

  static const double _kTopicSize = 16;
  static const double _kMetaSize = 13;
  static const double _kMetaIconSize = 16;
  static const double _kSeparatorSize = 3;
  static const double _kButtonHeight = 32;

  void _open(BuildContext context, String channelId) {
    DrawerNavigationCoordinator.openImmersiveGuildVoiceCall(
      ProviderScope.containerOf(context),
      guildId: guildId,
      channelId: channelId,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StageLiveCardCandidate? candidate = ref.watch(
      stageLiveCardProvider(guildId),
    );
    if (candidate == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String channelId = candidate.instance.channelId;
    ref.watch(stageWatchSubscriptionProvider(guildId, channelId));
    final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
    if (channel == null) {
      return const SizedBox.shrink();
    }
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(guildId, channelId),
    );
    final bool connecting = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isConnecting),
    );
    final bool canConnect = ref.watch(
      stagePermissionsProvider(channelId).select((p) => p.canConnect),
    );
    void dismiss() => ref
        .read(stageLiveCardDismissalsProvider.notifier)
        .dismiss(candidate.instance.id);
    final VoidCallback? listenIn = connecting || !canConnect
        ? null
        : () => unawaited(() async {
            final VoiceJoinResult result =
                await joinVoiceChannelWithConfirmation(
                  ref: ref,
                  context: context,
                  guildId: guildId,
                  channelId: channelId,
                  channel: channel,
                  skipConfirmation: true,
                );
            if (result.shouldOpenChannel && context.mounted) {
              _open(context, channelId);
            }
          }());
    final String semanticLabel = <String>[
      l10n.stageA11yLiveCard(candidate.instance.topic, channel.name),
      l10n.stageAudienceCount(candidate.counts.listeners),
      stageLiveCardSpeakerLine(l10n, <String>[
        for (final StageSpeaker s in speakers) s.displayName,
      ]),
    ].where((String part) => part.isNotEmpty).join(', ');
    final TextStyle metaStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      fontSize: _kMetaSize,
      height: 20 / _kMetaSize,
    );
    final Widget card = Container(
      margin: EdgeInsetsDirectional.only(start: context.layout.s2),
      padding: EdgeInsets.symmetric(
        vertical: context.layout.s3,
        horizontal: context.layout.s2,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierHover),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.layout.s1,
        children: <Widget>[
          VoiceStageLiveRow(onDismiss: dismiss),
          FluxerTappable(
            onTap: () => _open(context, channelId),
            semanticLabel: candidate.instance.topic,
            builder: (BuildContext context, Set<WidgetState> _) => Text(
              candidate.instance.topic,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textPrimary,
                fontSize: _kTopicSize,
                fontWeight: FontWeight.w700,
                height: 20 / _kTopicSize,
              ),
            ),
          ),
          Row(
            spacing: context.layout.s1,
            children: <Widget>[
              ChannelIcon(
                type: channel.type,
                channel: channel,
                size: _kMetaIconSize,
                color: context.colors.textTertiary,
              ),
              Flexible(
                child: Text(
                  channel.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: metaStyle,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
                child: Container(
                  width: _kSeparatorSize,
                  height: _kSeparatorSize,
                  decoration: BoxDecoration(
                    color: context.colors.textTertiary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Icon(
                PhosphorIconsFill.headphones,
                size: _kMetaIconSize,
                color: context.colors.textSecondary,
              ),
              Flexible(
                child: Text(
                  l10n.stageAudienceCount(candidate.counts.listeners),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: metaStyle,
                ),
              ),
            ],
          ),
          VoiceStageLiveSpeakersLine(speakers: speakers),
          Padding(
            padding: EdgeInsets.only(top: context.layout.s2),
            child: VoiceStageLiveButton(
              label: l10n.stageListenIn,
              height: _kButtonHeight,
              expand: true,
              onPressed: listenIn,
            ),
          ),
        ],
      ),
    );
    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: () => _open(context, channelId),
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        CustomSemanticsAction(label: l10n.stageListenIn): ?listenIn,
        CustomSemanticsAction(label: l10n.stageLiveCardDismiss): dismiss,
      },
      child: ExcludeSemantics(child: card),
    );
  }
}
