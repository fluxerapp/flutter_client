import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_mark.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class SelfAssignableGroupedRoleRow extends StatelessWidget {
  const SelfAssignableGroupedRoleRow({
    required this.role,
    required this.description,
    required this.single,
    required this.selected,
    required this.enabled,
    required this.onToggle,
    super.key,
  });

  static const double _kMinHeight = 56;
  static const double _kGap = 12;

  final MemberRole role;
  final String description;
  final bool single;
  final bool selected;
  final bool enabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final bool hasDescription = description.isNotEmpty;
    return FluxerTappable(
      inMutuallyExclusiveGroup: single,
      onTap: onToggle,
      enabled: enabled,
      button: false,
      container: true,
      checked: selected,
      semanticLabel: role.name,
      semanticHint: hasDescription ? description : null,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        constraints: const BoxConstraints(minHeight: _kMinHeight),
        color: enabled && states.contains(WidgetState.pressed)
            ? context.colors.backgroundModifierHover
            : Colors.transparent,
        padding: EdgeInsets.symmetric(
          horizontal: context.layout.groupRowInset,
          vertical: 12,
        ),
        child: Row(
          children: <Widget>[
            Opacity(
              opacity: !enabled && !selected ? 0.5 : 1,
              child: SelfAssignableRoleSwatch(role: role),
            ),
            const SizedBox(width: _kGap),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    role.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textDirection: firstStrongTextDirection(role.name),
                    style: context.textStyles.username.copyWith(
                      color: enabled
                          ? context.colors.textPrimary
                          : context.colors.textSecondary,
                    ),
                  ),
                  if (hasDescription) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      description,
                      textDirection: firstStrongTextDirection(description),
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: _kGap),
            PollVoteMark(checked: selected, square: !single, enabled: enabled),
          ],
        ),
      ),
    );
  }
}
