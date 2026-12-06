import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_ranges.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

class VoiceStageWaitingLine extends ConsumerStatefulWidget {
  const VoiceStageWaitingLine({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  ConsumerState<VoiceStageWaitingLine> createState() =>
      _VoiceStageWaitingLineState();
}

class _VoiceStageWaitingLineState extends ConsumerState<VoiceStageWaitingLine> {
  static const double _kHeight = 24;
  static const double _kFontSize = 13;
  static const double _kAvatarSize = 20;
  static const double _kAvatarOverlap = -4;
  static const double _kAvatarRing = 2;
  static const int _kScanned = 3;
  static const int _kShown = 2;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _subscribe());
  }

  @override
  void didUpdateWidget(VoiceStageWaitingLine oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId) {
      _subscribe();
    }
  }

  void _subscribe() {
    if (!mounted) {
      return;
    }
    ref
        .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
        .setAudienceRanges(widget.channelId, buildStageAudienceRanges(0, 1));
  }

  String _text(
    FluxerLocalizations l10n,
    List<StageAudienceRow> people,
    int total,
  ) {
    if (people.isEmpty) {
      return '';
    }
    final StageAudienceRow first = people.first;
    if (total == 1) {
      return l10n.stageWaitingOne(first.displayName);
    }
    if (people.length > 1 && total == 2) {
      return l10n.stageWaitingTwo(first.displayName, people[1].displayName);
    }
    if (total > 1) {
      return l10n.stageWaitingMany(first.displayName, total - 1);
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String channelId = widget.channelId;
    final List<StageSpeaker> speakers = ref.watch(
      stageSpeakersProvider(widget.guildId, channelId),
    );
    final int listeners = ref.watch(stageListenerCountProvider(channelId));
    final StageAudienceList? audience = ref.watch(
      stageAudienceViewProvider(channelId),
    );
    final String? selfId = ref.watch(currentUserIdProvider);
    final bool inChannel = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.channelId == channelId,
      ),
    );
    final bool selfListening =
        inChannel && !speakers.any((StageSpeaker s) => s.userId == selfId);
    final Set<String> seen = <String>{
      ?selfId,
      for (final StageSpeaker s in speakers) s.userId,
    };
    final List<StageAudienceRow> people = <StageAudienceRow>[];
    for (int index = 0; index < _kScanned; index++) {
      final StageAudienceRow? row = audience?.rowAt(index);
      if (row == null || people.length == _kShown || !seen.add(row.userId)) {
        continue;
      }
      people.add(row);
    }
    final int total = math.max(
      listeners - (selfListening ? 1 : 0),
      people.length,
    );
    final String text = _text(l10n, people, total);
    return Semantics(
      liveRegion: true,
      child: Visibility.maintain(
        visible: text.isNotEmpty,
        child: SizedBox(
          height: _kHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: context.layout.s2,
            children: <Widget>[
              if (people.isNotEmpty)
                ExcludeSemantics(
                  child: FluxerAvatarStack(
                    avatars: <Widget>[
                      for (final StageAudienceRow row in people)
                        FluxerAvatar.user(
                          userId: row.userId,
                          imageUrl: resolveGuildMemberAvatarUrl(
                            guildId: widget.guildId,
                            userId: row.userId,
                            memberAvatar: row.memberAvatar,
                            userAvatarHash: row.userAvatar,
                          ),
                          fallbackText: row.displayName,
                          avatarColor: row.avatarColor,
                          size: _kAvatarSize,
                          showStatus: false,
                        ),
                    ],
                    size: _kAvatarSize,
                    overlap: _kAvatarOverlap,
                    outlineWidth: _kAvatarRing,
                    outlineColor: VoiceStageSurface.kCanvas,
                  ),
                ),
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: context.colors.textSecondary,
                    fontSize: _kFontSize,
                    height: 20 / _kFontSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
