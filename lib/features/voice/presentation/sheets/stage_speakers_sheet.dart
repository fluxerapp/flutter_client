import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/join_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speaker_row.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_order.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<bool> showStageSpeakersSheet(
  BuildContext context, {
  required String guildId,
  required String channelId,
}) async {
  final NavigatorState navigator = Navigator.of(context);
  final bool? join = await FluxerBottomSheet.showScrollable<bool>(
    context,
    useRootNavigator: false,
    title: FluxerLocalizations.of(context).stageSpeakersHeading,
    subtitle: _SpeakerCount(guildId: guildId, channelId: channelId),
    onBack: navigator.pop,
    builder: (BuildContext _, ScrollController scroll, VoidCallback _) =>
        _StageSpeakersList(
          guildId: guildId,
          channelId: channelId,
          scroll: scroll,
        ),
  );
  return join ?? false;
}

class _SpeakerCount extends ConsumerWidget {
  const _SpeakerCount({required this.guildId, required this.channelId});

  final String guildId;
  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Text(
      FluxerLocalizations.of(context).stageJoinSheetPeopleCount(
        ref.watch(stageSpeakersProvider(guildId, channelId)).length,
      ),
      style: context.textStyles.bodySmall,
    );
  }
}

class _StageSpeakersList extends ConsumerWidget {
  const _StageSpeakersList({
    required this.guildId,
    required this.channelId,
    required this.scroll,
  });

  final String guildId;
  final String channelId;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<StageSpeaker> speakers = orderStageSpeakers(
      ref.watch(stageSpeakersProvider(guildId, channelId)),
    );
    final bool canJoin =
        ref.watch(voiceJoinEligibilityProvider(channelId)).value?.canJoin ??
        true;
    final double gutter = context.layout.pageGutter;
    return Column(
      children: <Widget>[
        Expanded(
          child: ListView(
            controller: scroll,
            padding: EdgeInsets.fromLTRB(
              gutter,
              context.layout.s2,
              gutter,
              context.layout.s4,
            ),
            children: <Widget>[
              FluxerMenuGroup(
                children: <Widget>[
                  for (final StageSpeaker speaker in speakers)
                    VoiceJoinSheetSpeakerRow(
                      key: ValueKey<String>(speaker.userId),
                      speaker: speaker,
                    ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: FluxerBottomSheet.scrollViewPadding(
            context,
            padding: EdgeInsets.fromLTRB(gutter, context.layout.s3, gutter, 0),
          ),
          child: VoiceJoinSheetJoinButton(
            label: FluxerLocalizations.of(context).stageJoin,
            onPressed: canJoin ? () => Navigator.of(context).pop(true) : null,
          ),
        ),
      ],
    );
  }
}
