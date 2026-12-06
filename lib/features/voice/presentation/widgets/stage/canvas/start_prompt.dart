import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/option_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageStartPrompt extends ConsumerWidget {
  const VoiceStageStartPrompt({required this.channel, super.key});

  final Channel channel;

  static double reserveFor(TextScaler scaler) =>
      scaler.scale(_kReserve).ceilToDouble();

  static const double _kReserve = 96;
  static const double _kWidth = 416;
  static const double _kHeight = 64;
  static const List<BoxShadow> _kShadow = <BoxShadow>[
    BoxShadow(color: Color(0x47000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _kWidth),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: context.layout.radiusXl,
              boxShadow: _kShadow,
            ),
            child: VoiceStageOptionRow(
              icon: PhosphorIconsFill.broadcast,
              title: l10n.stageStart,
              description: l10n.stageStartDescription,
              primary: true,
              height: MediaQuery.textScalerOf(context).scale(_kHeight),
              onPressed: () =>
                  unawaited(openStartStageDraft(context, ref, channel)),
            ),
          ),
        ),
      ),
    );
  }
}
