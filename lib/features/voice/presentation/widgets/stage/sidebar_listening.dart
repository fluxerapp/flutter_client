import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSidebarListening extends ConsumerWidget {
  const VoiceStageSidebarListening({required this.channelId, super.key});

  final String channelId;

  static const double _kStartInset = 34;
  static const double _kDiscSize = 20;
  static const double _kIconSize = 12;
  static const double _kFontSize = 13;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool live = ref.watch(stageLiveProvider(channelId));
    final int listeners = ref.watch(stageListenerCountProvider(channelId));
    if (!live && listeners == 0) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        _kStartInset,
        3,
        context.layout.s2,
        3,
      ),
      child: Row(
        spacing: context.layout.s1_5,
        children: <Widget>[
          Container(
            width: _kDiscSize,
            height: _kDiscSize,
            decoration: BoxDecoration(
              color: context.colors.backgroundTertiary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIconsFill.headphones,
              size: _kIconSize,
              color: context.colors.textTertiaryMuted,
            ),
          ),
          Expanded(
            child: Text(
              FluxerLocalizations.of(context).stageAudienceCount(listeners),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textTertiaryMuted,
                fontSize: _kFontSize,
                height: 20 / _kFontSize,
                fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
