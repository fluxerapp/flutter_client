import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewer_row.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

Future<void> showStreamViewersSheet(
  BuildContext context, {
  required VoiceState stream,
}) => FluxerBottomSheet.show<void>(
  context,
  useRootNavigator: true,
  title: FluxerLocalizations.of(context).voiceStreamSpectators,
  variant: FluxerBottomSheetVariant.menu,
  builder: (_, _) => _StreamViewersSheetBody(stream: stream),
);

class _StreamViewersSheetBody extends ConsumerWidget {
  const _StreamViewersSheetBody({required this.stream});

  final VoiceState stream;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StreamViewers viewers = ref.watch(
      streamViewersProvider(stream.connectionId!),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerBottomSheetContent(
      child: viewers.isEmpty
          ? Padding(
              padding: EdgeInsets.all(context.layout.s4),
              child: Text(
                l10n.voicePrivacyStreamNoViewers,
                textAlign: TextAlign.center,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            )
          : FluxerMenuGroup(
              children: <Widget>[
                for (final VoiceChannelParticipantData person in viewers.people)
                  VoiceStreamViewerRow(
                    key: ValueKey<String?>(person.voice.connectionId),
                    person: person,
                    guildId: stream.guildId,
                    channelId: stream.channelId!,
                  ),
              ],
            ),
    );
  }
}
