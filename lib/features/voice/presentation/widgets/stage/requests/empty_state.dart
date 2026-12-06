import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRequestsEmptyState extends StatelessWidget {
  const VoiceStageRequestsEmptyState({super.key});

  static const double _kDiscSize = 56;
  static const double _kIconSize = 32;
  static const double _kTitleSize = 15;
  static const double _kBodySize = 13;
  static const double _kBodyMaxWidth = 256;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.layout.s4,
        context.layout.s8,
        context.layout.s4,
        0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ExcludeSemantics(
            child: Container(
              width: _kDiscSize,
              height: _kDiscSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.backgroundTertiary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                PhosphorIconsFill.handPalm,
                size: _kIconSize,
                color: context.colors.textSecondary,
              ),
            ),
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
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kBodyMaxWidth),
            child: Text(
              l10n.stageNoRequestsDescription,
              textAlign: TextAlign.center,
              textWidthBasis: TextWidthBasis.longestLine,
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textSecondary,
                fontSize: _kBodySize,
                height: 18 / _kBodySize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
