import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchPageLimitNotice extends StatelessWidget {
  const ChannelSearchPageLimitNotice({required this.pageLimit, super.key});

  final int pageLimit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        FluxerLocalizations.of(context).channelSearchPageLimitNotice(pageLimit),
        textAlign: TextAlign.center,
        style: context.textStyles.bodyMedium.copyWith(
          color: context.colors.textPrimaryMuted,
        ),
      ),
    );
  }
}
