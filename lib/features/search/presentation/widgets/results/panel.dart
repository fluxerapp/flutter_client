import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/body.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/bar.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchResultsPanel extends StatelessWidget {
  const ChannelSearchResultsPanel({
    required this.channelId,
    required this.guildId,
    required this.onClose,
    super.key,
  });

  static const double _kWidth = 420;

  final String channelId;
  final String? guildId;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _kWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.backgroundSecondary,
          border: BorderDirectional(
            start: BorderSide(color: context.colors.backgroundModifierHover),
          ),
        ),
        child: Column(
          children: <Widget>[
            ChannelSearchResultsHeader(channelId: channelId, guildId: guildId),
            Expanded(
              child: ChannelSearchResultsBody(
                channelId: channelId,
                guildId: guildId,
                onClose: onClose,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
