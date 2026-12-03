import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRequestsEmptyState extends StatelessWidget {
  const VoiceStageRequestsEmptyState({super.key});

  static const double _kIconSize = 32;
  static const double _kTitleSize = 16;
  static const double _kBodySize = 14;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(top: context.layout.s8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            PhosphorIconsFill.handPalm,
            size: _kIconSize,
            color: context.colors.textTertiary,
          ),
          SizedBox(height: context.layout.s3),
          Text(
            l10n.stageNoRequests,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(
              color: context.colors.textPrimary,
              fontSize: _kTitleSize,
              fontWeight: FontWeight.w600,
              height: 20 / _kTitleSize,
            ),
          ),
          SizedBox(height: context.layout.s1),
          Text(
            l10n.stageNoRequestsDescription,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(
              color: context.colors.textTertiary,
              fontSize: _kBodySize,
              height: 18 / _kBodySize,
            ),
          ),
        ],
      ),
    );
  }
}
