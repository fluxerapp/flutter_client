import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/meta_item.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSidebarSummary extends ConsumerWidget {
  const VoiceStageSidebarSummary({required this.channelId, super.key});

  static const double _kStartInset = 36;
  static const double _kEndInset = 8;

  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? topic = ref.watch(
      stageInstanceProvider(channelId).select((instance) => instance?.topic),
    );
    final int listeners = ref.watch(
      stageCountsProvider(channelId).select((c) => c.listenerCount),
    );
    if (topic == null && listeners == 0) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: _kStartInset,
        end: _kEndInset,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: <Widget>[
          if (topic != null)
            FluxerTooltip(
              message: topic,
              child: Text(
                topic,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                  fontSize: 13,
                  height: 18 / 13,
                ),
              ),
            ),
          if (listeners > 0)
            VoiceStageMetaItem(
              icon: PhosphorIconsFill.headphones,
              label: FluxerLocalizations.of(
                context,
              ).stageListeningCount(listeners),
              style: context.textStyles.timestamp.copyWith(
                color: context.colors.textTertiary,
                height: 16 / 12,
              ),
            ),
        ],
      ),
    );
  }
}
