import 'dart:math';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageLiveMetaLine extends StatelessWidget {
  const VoiceStageLiveMetaLine({
    required this.channel,
    required this.audience,
    required this.ended,
    super.key,
  });

  final Channel channel;
  final String audience;
  final bool ended;

  static const double _kHeight = 20;
  static const double _kFontSize = 13;
  static const double _kIconSlot = 20;
  static const double _kIconSize = 16;
  static const double _kSeparatorSize = 3;
  static const double _kSeparatorMargin = 2;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = context.colors.textTertiary;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      fontSize: _kFontSize,
      fontWeight: FontWeight.w400,
      height: _kHeight / _kFontSize,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    final double gap = context.layout.s1_5;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kHeight),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) => Row(
          spacing: gap,
          children: <Widget>[
            SizedBox.square(
              dimension: _kIconSlot,
              child: Center(
                child: ChannelIcon(
                  type: channel.type,
                  channel: channel,
                  size: _kIconSize,
                  color: iconColor,
                ),
              ),
            ),
            Flexible(
              child: Text(
                channel.name,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: style,
              ),
            ),
            Container(
              width: _kSeparatorSize,
              height: _kSeparatorSize,
              margin: const EdgeInsets.symmetric(horizontal: _kSeparatorMargin),
              decoration: BoxDecoration(
                color: iconColor,
                shape: BoxShape.circle,
              ),
            ),
            Icon(
              ended ? PhosphorIconsFill.clock : PhosphorIconsFill.headphones,
              size: _kIconSize,
              color: iconColor,
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: max(
                  0,
                  constraints.maxWidth -
                      _kIconSlot -
                      _kSeparatorSize -
                      _kSeparatorMargin * 2 -
                      _kIconSize -
                      gap * 4,
                ),
              ),
              child: Text(
                audience,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: style,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
