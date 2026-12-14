import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/vote_mark.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

enum SelfAssignableRoleToggleLayout { chip, card }

class SelfAssignableRoleToggle extends StatelessWidget {
  const SelfAssignableRoleToggle({
    required this.role,
    required this.description,
    required this.layout,
    required this.single,
    required this.selected,
    required this.enabled,
    required this.onToggle,
    super.key,
  });

  static const Duration _kColorDuration = Duration(milliseconds: 120);

  final MemberRole role;
  final String description;
  final SelfAssignableRoleToggleLayout layout;
  final bool single;
  final bool selected;
  final bool enabled;
  final VoidCallback onToggle;

  bool get _card => layout == SelfAssignableRoleToggleLayout.card;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      inMutuallyExclusiveGroup: single,
      onTap: onToggle,
      enabled: enabled,
      button: false,
      container: true,
      checked: selected,
      semanticLabel: role.name,
      semanticHint: _card && description.isNotEmpty ? description : null,
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusLg,
      builder: _buildSurface,
    );
  }

  Color _background(SelfAssignableRoleColors colors, Set<WidgetState> states) {
    final bool active =
        enabled &&
        (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed));
    if (selected) {
      return active ? colors.selectedHover : colors.selected;
    }
    if (!enabled) {
      return colors.row;
    }
    if (states.contains(WidgetState.pressed)) {
      return colors.rowPressed;
    }
    return states.contains(WidgetState.hovered) ? colors.rowHover : colors.row;
  }

  Widget _buildSurface(BuildContext context, Set<WidgetState> states) {
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _kColorDuration;
    final BorderRadius radius = context.layout.radiusLg;
    final bool hasDescription = _card && description.isNotEmpty;
    final CrossAxisAlignment alignment = _card
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.center;
    return AnimatedContainer(
      duration: duration,
      curve: Curves.ease,
      constraints: BoxConstraints(minHeight: _card ? 48 : 44),
      padding: _card
          ? const EdgeInsets.symmetric(horizontal: 14, vertical: 10)
          : const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _background(colors, states),
        borderRadius: radius,
        border: Border.all(
          color: selected
              ? colors.selectedBorder
              : colors.selectedBorder.withValues(alpha: 0),
        ),
      ),
      child: Row(
        crossAxisAlignment: alignment,
        children: <Widget>[
          Padding(
            padding: EdgeInsetsDirectional.only(top: _card ? 5 : 0),
            child: Opacity(
              opacity: !enabled && !selected ? 0.5 : 1,
              child: SelfAssignableRoleSwatch(role: role),
            ),
          ),
          const SizedBox(width: 10),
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
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 20 / 15,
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
                      fontSize: 13,
                      height: 18 / 13,
                      color: colors.meta,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Padding(
            padding: EdgeInsetsDirectional.only(top: _card ? 1 : 0),
            child: PollVoteMark(
              checked: selected,
              square: !single,
              enabled: enabled,
            ),
          ),
        ],
      ),
    );
  }
}
