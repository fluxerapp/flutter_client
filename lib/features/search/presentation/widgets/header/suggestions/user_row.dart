import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchUserRow extends StatelessWidget {
  const HeaderSearchUserRow({
    required this.entry,
    required this.textColor,
    required this.mutedColor,
    super.key,
  });

  final HeaderSearchSuggestion entry;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final String? subtitle = entry.subtitle;
    return Row(
      children: <Widget>[
        FluxerAvatar.user(
          imageUrl: entry.avatarImageUrl,
          fallbackText: entry.label,
          userId: entry.userId ?? '',
          avatarColor: entry.avatarColor,
          size: 20,
          showStatus: false,
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            entry.label,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 15,
              height: 1.25,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (subtitle != null && subtitle.isNotEmpty) ...<Widget>[
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              subtitle,
              style: context.textStyles.bodySmall.copyWith(
                fontSize: 13,
                height: 1.25,
                color: mutedColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
