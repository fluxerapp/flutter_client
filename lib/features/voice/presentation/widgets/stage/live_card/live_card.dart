import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_view.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/live_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/meta_line.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/speakers_line.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

class VoiceStageLiveCard extends ConsumerStatefulWidget {
  const VoiceStageLiveCard({
    required this.guildId,
    required this.view,
    required this.hidden,
    super.key,
  });

  final String guildId;
  final StageLiveCardView view;
  final bool hidden;

  static const double height = 130;

  static double heightOf(TextScaler scaler) {
    double grow(double fontSize, double base) =>
        max(0, scaler.scale(fontSize) * _kLineHeight / fontSize - base);
    return height +
        grow(_kTopicSize, _kLineHeight) +
        grow(_kMetaSize, _kLineHeight) * 2 +
        grow(_kActionFontSize, _kActionHeight);
  }

  static const double _kLineHeight = 20;
  static const double _kTopicSize = 16;
  static const double _kMetaSize = 13;
  static const double _kActionFontSize = 14;
  static const double _kPadding = 12;
  static const double _kGap = 2;
  static const double _kActionTop = 8;
  static const double _kActionHeight = 32;
  static const double _kActionRadius = 6;

  @override
  ConsumerState<VoiceStageLiveCard> createState() => _VoiceStageLiveCardState();
}

class _VoiceStageLiveCardState extends ConsumerState<VoiceStageLiveCard> {
  bool _rolePending = false;
  bool _joining = false;
  VoidCallback? _releaseOnCard;
  String? _onCardChannel;

  @override
  void initState() {
    super.initState();
    _syncOnCard();
  }

  @override
  void didUpdateWidget(VoiceStageLiveCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncOnCard();
  }

  @override
  void dispose() {
    _releaseOnCardSoon();
    super.dispose();
  }

  void _syncOnCard() {
    final String? wanted = widget.hidden ? null : widget.view.channelId;
    if (wanted == _onCardChannel) {
      return;
    }
    _releaseOnCardSoon();
    _onCardChannel = wanted;
    if (wanted == null) {
      return;
    }
    final StageLiveCardDismissals notifier = ref.read(
      stageLiveCardDismissalsProvider.notifier,
    );
    scheduleMicrotask(() {
      if (!mounted || _onCardChannel != wanted || _releaseOnCard != null) {
        return;
      }
      _releaseOnCard = notifier.showOnCard(wanted);
    });
  }

  void _releaseOnCardSoon() {
    final VoidCallback? release = _releaseOnCard;
    _releaseOnCard = null;
    if (release != null) {
      scheduleMicrotask(release);
    }
  }

  void _open() => DrawerNavigationCoordinator.openImmersiveGuildVoiceCall(
    ProviderScope.containerOf(context),
    guildId: widget.guildId,
    channelId: widget.view.channelId,
  );

  Future<void> _join(Channel channel) async {
    setState(() => _joining = true);
    try {
      final VoiceJoinResult result = await joinVoiceChannelWithConfirmation(
        ref: ref,
        context: context,
        guildId: widget.guildId,
        channelId: channel.id,
        channel: channel,
        skipConfirmation: true,
      );
      if (result.shouldOpenChannel && mounted) {
        _open();
      }
    } finally {
      if (mounted) {
        setState(() => _joining = false);
      }
    }
  }

  Future<void> _start(Channel channel, {required bool inStage}) async {
    _open();
    if (inStage) {
      await showVoiceStageTopic(
        context,
        ref,
        channel: channel,
        mode: StageTopicMode.start,
      );
      return;
    }
    await openStartStageDraft(context, ref, channel);
  }

  VoidCallback _role(
    Future<bool> Function(String guildId, String channelId) command,
  ) => () {
    setState(() => _rolePending = true);
    unawaited(
      command(widget.guildId, widget.view.channelId).whenComplete(() {
        if (mounted) {
          setState(() => _rolePending = false);
        }
      }),
    );
  };

  String _label(FluxerLocalizations l10n, StageLiveCardAction action) =>
      switch (action) {
        StageLiveCardAction.join => l10n.stageJoin,
        StageLiveCardAction.joining => l10n.stageLiveCardJoining,
        StageLiveCardAction.open => l10n.stageLiveCardOpenStage,
        StageLiveCardAction.start => l10n.stageStart,
        StageLiveCardAction.request => l10n.stageRequestToSpeak,
        StageLiveCardAction.cancelRequest => l10n.stageCancelRequest,
        StageLiveCardAction.speak => l10n.stageSpeakOnStage,
        StageLiveCardAction.accept => l10n.stageAcceptInvite,
        StageLiveCardAction.viewing => l10n.stageLiveCardViewing,
        StageLiveCardAction.listening => l10n.stageLiveCardListening,
        StageLiveCardAction.onStage => l10n.stageLiveCardOnStage,
        StageLiveCardAction.show => l10n.stageLiveCardShowAgain,
      };

  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final StageLiveCardView view = widget.view;
    final String channelId = view.channelId;
    final bool hidden = widget.hidden;
    ref.watch(stageWatchSubscriptionProvider(guildId, channelId));
    final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
    if (channel == null) {
      return SizedBox(
        height: VoiceStageLiveCard.heightOf(MediaQuery.textScalerOf(context)),
      );
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageLiveCardKind kind = view.kind;
    final bool ended = kind == StageLiveCardKind.ended;
    final bool live = kind == StageLiveCardKind.live;
    final int listeners = ref.watch(
      stageShownListenerCountProvider(guildId, channelId),
    );
    final List<StageSpeaker> liveSpeakers = ref.watch(
      stageSpeakersProvider(guildId, channelId),
    );
    final List<StageSpeaker> speakers = ended
        ? const <StageSpeaker>[]
        : liveSpeakers;
    final ({bool inStage, bool connecting}) session = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          inStage:
              s.isConnected && s.guildId == guildId && s.channelId == channelId,
          connecting:
              s.isConnecting &&
              s.guildId == guildId &&
              s.channelId == channelId,
        ),
      ),
    );
    final bool inStage = session.inStage;
    final bool pending = !inStage && (_joining || session.connecting);
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channelId),
    );
    final StageRole role = inStage
        ? ref.watch(stageSelfRoleProvider(guildId, channelId))
        : StageRole.audience;
    final bool viewing = ref.watch(
      activeChannelIdProvider.select((String? id) => id == channelId),
    );
    final DateTime? endedAt = ended
        ? ref.watch(stageEndedAtProvider(channelId))
        : null;
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    final StageLiveCardAction action = resolveStageLiveCardAction(
      kind: kind,
      hidden: hidden,
      inStage: inStage,
      role: role,
      canConnect: permissions.canConnect,
      moderator: permissions.canModerate,
      pending: pending,
      viewing: viewing,
      canManageSpeakers: permissions.canManageSpeakers,
      canRequestToSpeak: permissions.canRequestToSpeak,
    );
    final StageCommands commands = StageCommands(ref);
    final StageLiveCardDismissals dismissals = ref.read(
      stageLiveCardDismissalsProvider.notifier,
    );
    final VoidCallback? onAction = switch (action) {
      StageLiveCardAction.show => () => dismissals.restore(view.dismissKey),
      StageLiveCardAction.start => () => unawaited(
        _start(channel, inStage: inStage),
      ),
      StageLiveCardAction.join => () => unawaited(_join(channel)),
      StageLiveCardAction.open => _open,
      StageLiveCardAction.cancelRequest => _role(commands.lowerHand),
      StageLiveCardAction.accept => _role(commands.acceptSpeakerInvite),
      StageLiveCardAction.speak => _role(commands.speakOnStage),
      StageLiveCardAction.request => _role(commands.raiseHand),
      StageLiveCardAction.joining ||
      StageLiveCardAction.viewing ||
      StageLiveCardAction.listening ||
      StageLiveCardAction.onStage => null,
    };
    final bool busy =
        action == StageLiveCardAction.joining ||
        (_rolePending && onAction != null && !hidden);
    final bool inactive = onAction == null || busy;
    final String status = hidden
        ? l10n.stageLiveCardHidden
        : switch (kind) {
            StageLiveCardKind.live => l10n.stageLiveNow,
            StageLiveCardKind.waiting => l10n.stageWaitingTitle,
            StageLiveCardKind.ended => l10n.stageEnded,
          };
    final String audience = endedAt != null
        ? l10n.stageLiveCardEndedAt(
            formatUserTime(
              endedAt.toLocal(),
              l10n.localeName,
              use12Hour: use12Hour,
            ),
          )
        : l10n.stageAudienceCount(listeners);
    final String label = _label(l10n, action);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: view.topic.isEmpty ? status : '$status, ${view.topic}',
      child: Container(
        height: VoiceStageLiveCard.heightOf(MediaQuery.textScalerOf(context)),
        padding: const EdgeInsets.all(VoiceStageLiveCard._kPadding),
        decoration: BoxDecoration(
          color: context.colors.panelControlBg,
          borderRadius: context.layout.radiusLg,
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: context.layout.radiusLg,
          border: Border.all(color: context.colors.floatingSurfaceRingColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: VoiceStageLiveCard._kGap,
          children: <Widget>[
            VoiceStageLiveRow(
              live: live,
              hidden: hidden,
              status: status,
              topic: view.topic,
              onDismiss: () => dismissals.dismiss(
                view.dismissKey,
                remember: view.rememberDismiss,
              ),
              onTopicTap: live && !viewing && !hidden ? _open : null,
            ),
            VoiceStageLiveMetaLine(
              channel: channel,
              audience: audience,
              ended: endedAt != null,
            ),
            VoiceStageLiveSpeakersLine(speakers: speakers),
            Padding(
              padding: const EdgeInsets.only(
                top: VoiceStageLiveCard._kActionTop,
              ),
              child: VoiceStageLiveButton(
                label: label,
                semanticLabel: action == StageLiveCardAction.join
                    ? l10n.stageJoinChannelLabel(channel.name)
                    : null,
                height: VoiceStageLiveCard._kActionHeight,
                horizontalPadding: context.layout.s3,
                radius: VoiceStageLiveCard._kActionRadius,
                expand: true,
                ariaDisabled: inactive,
                onPressed: onAction ?? () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
