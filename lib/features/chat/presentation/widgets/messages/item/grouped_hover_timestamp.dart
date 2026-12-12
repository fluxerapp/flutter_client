import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_row_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/timestamp/timestamp_tooltip.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

class MessageGroupedHoverTimestamp extends ConsumerWidget {
  const MessageGroupedHoverTimestamp({super.key, required this.msg});

  final Message msg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return ExcludeSemantics(
      child: SizedBox(
        width: kMessageAvatarSize,
        height: kCompactMessageLineHeight,
        child: Transform.translate(
          offset: Offset(rtl ? -8 : 8, 0),
          child: OverflowBox(
            alignment: AlignmentDirectional.centerEnd,
            maxWidth: double.infinity,
            child: MessageTimestampTooltip(
              timestamp: msg.timestamp,
              child: Text(
                formatUserTime(
                  msg.timestamp.toLocal(),
                  Localizations.localeOf(context).toString(),
                  use12Hour: ref.watch(use12HourTimeFormatProvider),
                ),
                softWrap: false,
                maxLines: 1,
                style: context.textStyles.timestamp.copyWith(
                  color: context.colors.textPrimaryMuted,
                  fontSize: kCompactTimestampFontSize,
                  fontWeight: FontWeight.w500,
                  height: kCompactMessageLineHeight / kCompactTimestampFontSize,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
