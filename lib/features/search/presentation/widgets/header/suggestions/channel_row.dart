import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchChannelRow extends StatelessWidget {
  const HeaderSearchChannelRow({
    required this.label,
    required this.type,
    required this.textColor,
    required this.mutedColor,
    super.key,
  });

  final String label;
  final ChannelType? type;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final ChannelType? type = this.type;
    return Row(
      children: <Widget>[
        if (type != null)
          ChannelIcon(type: type, size: 16, color: mutedColor)
        else
          PhosphorIcon(PhosphorIconsBold.hash, size: 16, color: mutedColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 15,
              height: 1.25,
              color: textColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
