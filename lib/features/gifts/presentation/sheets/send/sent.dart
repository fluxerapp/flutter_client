import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/link_box.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftSentView extends StatelessWidget {
  const GiftSentView({required this.url, required this.delivered, super.key});

  final String url;
  final bool delivered;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.layout.s3,
      children: <Widget>[
        if (!delivered)
          Text(
            l10n.giftSendNotDelivered,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        GiftLinkBox(url: url),
      ],
    );
  }
}
