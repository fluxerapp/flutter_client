import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageNoSpeakers extends StatelessWidget {
  const VoiceStageNoSpeakers({super.key});

  static const double _kIconSize = 40;

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.textSecondary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s3,
      children: <Widget>[
        Icon(PhosphorIconsFill.microphoneStage, size: _kIconSize, color: color),
        Text(
          FluxerLocalizations.of(context).stageNoSpeakers,
          textAlign: TextAlign.center,
          style: context.textStyles.bodyMedium.copyWith(color: color),
        ),
      ],
    );
  }
}
