import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/counts.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageTitleRow extends ConsumerWidget {
  const VoiceStageTitleRow({
    required this.guildId,
    required this.channelId,
    required this.mobile,
    super.key,
  });

  final String guildId;
  final String channelId;
  final bool mobile;

  static const int _kMaxLines = 4;
  static const double _kTitleSize = 24;
  static const double _kMobileTitleSize = 20;
  static const double _kCountsHeight = 20;
  static const double _kCountsSize = 14;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageInstance? instance = ref.watch(stageInstanceProvider(channelId));
    final bool ended = ref.watch(stageHasEndedProvider(channelId));
    final String text =
        instance?.topic ?? (ended ? l10n.stageEnded : l10n.stageNotStarted);
    final double size = mobile ? _kMobileTitleSize : _kTitleSize;
    final TextStyle titleStyle = context.textStyles.heading.copyWith(
      color: context.colors.textPrimary,
      fontSize: size,
      fontWeight: FontWeight.w600,
      height: (mobile ? 26 : 30) / size,
    );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: context.layout.s1,
        children: <Widget>[
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final TextPainter painter = TextPainter(
                text: TextSpan(text: text, style: titleStyle),
                textDirection: Directionality.of(context),
                maxLines: _kMaxLines,
                textAlign: TextAlign.center,
              )..layout(maxWidth: constraints.maxWidth);
              final bool clamped = painter.didExceedMaxLines;
              painter.dispose();
              final Widget title = Semantics(
                header: true,
                child: Text(
                  text,
                  maxLines: _kMaxLines,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: titleStyle,
                ),
              );
              return clamped
                  ? FluxerTooltip(
                      message: text,
                      excludeFromSemantics: true,
                      child: title,
                    )
                  : title;
            },
          ),
          ExcludeSemantics(
            excluding: instance == null,
            child: Visibility.maintain(
              visible: instance != null,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _kCountsHeight),
                child: VoiceStageHeaderCounts(
                  guildId: guildId,
                  channelId: channelId,
                  fontSize: _kCountsSize,
                  divider: false,
                  gap: context.layout.s4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
