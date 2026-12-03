import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageStateDisc extends StatelessWidget {
  const VoiceStageStateDisc({required this.channel, super.key});

  final Channel channel;

  static const double _kSize = 64;
  static const double _kIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    return ExcludeSemantics(
      child: Container(
        width: _kSize,
        height: _kSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: light
              ? context.colors.backgroundSecondary
              : context.colors.backgroundTertiary,
          shape: BoxShape.circle,
        ),
        child: ChannelIcon(
          type: channel.type,
          channel: channel,
          size: _kIconSize,
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
