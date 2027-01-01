import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/empty_mark.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/shares.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_shares_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/utils/people_names.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetPeopleCard extends ConsumerWidget {
  const VoiceJoinSheetPeopleCard({
    required this.guildId,
    required this.channelId,
    required this.eligibility,
    super.key,
  });

  final String guildId;
  final String channelId;
  final VoiceJoinEligibility? eligibility;

  static const int _kFaces = 3;
  static const double _kFaceSize = 36;
  static const double _kFaceOverlap = -8;
  static const double _kFaceOutline = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<VoiceSidebarParticipant> people = ref.watch(
      voiceChannelSidebarParticipantsProvider('$guildId|$channelId'),
    );
    if (people.isEmpty) {
      return FluxerMenuGroup(
        children: <Widget>[
          VoiceJoinSheetRow(
            leading: const VoiceJoinSheetEmptyMark(),
            title: l10n.voiceJoinSheetEmpty,
          ),
        ],
      );
    }
    final List<ChannelShare> shares =
        eligibility?.blockReason == VoiceJoinBlockReason.noPermission
        ? const <ChannelShare>[]
        : ref.watch(channelSharesProvider(guildId, channelId));
    return FluxerMenuGroup(
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (shares.isNotEmpty)
              VoiceJoinSheetShares(
                channelId: channelId,
                shares: shares,
                canWatch: eligibility?.canJoin ?? true,
              ),
            MergeSemantics(
              child: VoiceJoinSheetRow(
                leading: FluxerAvatarStack(
                  size: _kFaceSize,
                  overlap: _kFaceOverlap,
                  outlineWidth: _kFaceOutline,
                  avatars: <Widget>[
                    for (final VoiceSidebarParticipant person in people.take(
                      _kFaces,
                    ))
                      FluxerAvatar.user(
                        userId: person.userId,
                        imageUrl: person.avatarUrl,
                        fallbackText: person.displayName,
                        avatarColor: person.avatarColor,
                        size: _kFaceSize,
                        showStatus: false,
                      ),
                  ],
                ),
                title: joinedPeopleNames(l10n, <String>[
                  for (final VoiceSidebarParticipant person in people)
                    person.displayName,
                ]),
                subtitle: _status(ref, l10n),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _status(WidgetRef ref, FluxerLocalizations l10n) {
    if (eligibility?.blockReason != VoiceJoinBlockReason.userLimit) {
      return l10n.voiceJoinSheetPeopleNow;
    }
    final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
    final int limit = channel?.userLimit ?? 0;
    if (limit <= 0) {
      return l10n.voiceJoinSheetPeopleNow;
    }
    return l10n.channelA11yVoiceCountWithLimit(
      ref.watch(voiceStatesInChannelProvider(guildId, channelId)).length,
      limit,
    );
  }
}
