import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience_list.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showVoiceStageAudience(
  BuildContext context, {
  required String guildId,
  required String channelId,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (usesDesktopPointerUi(context) && !isMobileLayout(context)) {
    await FluxerModal.show<void>(
      context,
      title: l10n.stageAudienceHeading,
      centered: true,
      builder: (BuildContext dialogContext, VoidCallback close) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: <Widget>[
          VoiceStageListeningHeading(channelId: channelId),
          SizedBox(
            height: (MediaQuery.sizeOf(dialogContext).height * 0.5).clamp(
              0,
              VoiceStageAudienceList.desktopMaxHeight,
            ),
            child: VoiceStageAudienceList(
              guildId: guildId,
              channelId: channelId,
            ),
          ),
        ],
      ),
    );
    return;
  }
  await FluxerBottomSheet.showScrollable<void>(
    context,
    title: l10n.stageAudienceHeading,
    initialChildSize: FluxerBottomSheet.scrollableSheetHalfSize,
    builder:
        (
          BuildContext sheetContext,
          ScrollController scrollController,
          VoidCallback close,
        ) => VoiceStageAudienceList(
          guildId: guildId,
          channelId: channelId,
          scrollController: scrollController,
          grouped: true,
          padding: FluxerBottomSheet.scrollViewPadding(
            sheetContext,
            padding: EdgeInsets.symmetric(horizontal: sheetContext.layout.s4),
          ),
          rowPadding: EdgeInsets.symmetric(
            vertical: sheetContext.layout.s1,
            horizontal: sheetContext.layout.s4,
          ),
          header: Padding(
            padding: EdgeInsets.fromLTRB(
              sheetContext.layout.s4,
              sheetContext.layout.s3,
              sheetContext.layout.s4,
              sheetContext.layout.s1,
            ),
            child: Semantics(
              header: true,
              child: VoiceStageListeningHeading(
                channelId: channelId,
                color: sheetContext.colors.textPrimaryMuted,
              ),
            ),
          ),
        ),
  );
}

class VoiceStageListeningHeading extends ConsumerWidget {
  const VoiceStageListeningHeading({
    required this.channelId,
    this.color,
    super.key,
  });

  final String channelId;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int listeners = ref.watch(
      stageCountsProvider(channelId).select((counts) => counts.listenerCount),
    );
    return Text(
      FluxerLocalizations.of(context).stageListeningCount(listeners),
      style: context.textStyles.categoryName.copyWith(
        color: color ?? context.colors.textSecondary,
        height: 20 / 14,
      ),
    );
  }
}
