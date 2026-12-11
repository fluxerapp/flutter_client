import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/presentation/widgets/role_color_dot.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class SelfAssignableRoleSwatch extends StatelessWidget {
  const SelfAssignableRoleSwatch({required this.role, super.key});

  static const double kSize = 10;

  final MemberRole role;

  @override
  Widget build(BuildContext context) =>
      MemberRoleColorDot(color: role.color, size: kSize);
}

class SelfAssignableRoleChipLabel extends StatelessWidget {
  const SelfAssignableRoleChipLabel({
    required this.role,
    required this.name,
    this.style,
    super.key,
  });

  final MemberRole? role;
  final String name;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final MemberRole? role = this.role;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (role != null) ...<Widget>[
          SelfAssignableRoleSwatch(role: role),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: Text(
            name,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            textDirection: firstStrongTextDirection(name),
            style:
                style ??
                context.textStyles.bodySmall.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 20 / 14,
                  color: context.colors.textPrimary,
                ),
          ),
        ),
      ],
    );
  }
}
