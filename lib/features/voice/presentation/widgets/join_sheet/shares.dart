import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/join_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/share_preview.dart';
import 'package:fluxer_app/features/voice/providers/channel_shares_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_audio_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetShares extends ConsumerWidget {
  const VoiceJoinSheetShares({
    required this.channelId,
    required this.shares,
    required this.canWatch,
    super.key,
  });

  final String channelId;
  final List<ChannelShare> shares;
  final bool canWatch;

  static const double _kAspectRatio = 16 / 9;
  static const double _kMaxHeight = 240;
  static const double _kListHeight = 162;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool gated =
        ref.watch(shouldShowMatureContentGateProvider(channelId)).value ?? true;
    final String? baseUrl = gated ? null : ref.watch(fluxerBaseUrlProvider);
    Widget preview(ChannelShare share) => VoiceJoinSheetSharePreview(
      key: ValueKey<String>(voiceParticipantIdentity(share.voice)),
      share: share,
      previewUrl: buildViewerStreamPreviewUrl(
        baseUrl: baseUrl,
        voice: share.voice,
        isScreenShareTile: true,
      ),
      onWatch: canWatch
          ? () => VoiceJoinSheetBar.join(
              context,
              ref.read(joinAudioProvider),
              watchTileId: voiceParticipantTileId(
                voice: share.voice,
                userId: share.voice.userId,
                source: VoiceParticipantTileSource.screenShare,
              ),
            )
          : null,
    );
    if (shares case <ChannelShare>[final ChannelShare share]) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: _kMaxHeight),
        child: AspectRatio(aspectRatio: _kAspectRatio, child: preview(share)),
      );
    }
    final double inset = context.layout.s3;
    return SizedBox(
      height: _kListHeight + inset,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        primary: false,
        padding: EdgeInsets.fromLTRB(inset, inset, inset, 0),
        itemCount: shares.length,
        separatorBuilder: (BuildContext context, int _) =>
            SizedBox(width: context.layout.s2),
        itemBuilder: (BuildContext context, int index) => AspectRatio(
          aspectRatio: _kAspectRatio,
          child: ClipRRect(
            borderRadius: context.layout.radiusLg,
            child: preview(shares[index]),
          ),
        ),
      ),
    );
  }
}
