import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/add_role_button.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/remove_button.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/text/fluxer_field_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRequiredRolesField extends StatelessWidget {
  const SelfAssignableRequiredRolesField({
    required this.rolesById,
    required this.sectionNumber,
    required this.roleIds,
    required this.cantOpen,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  final Map<String, MemberRole> rolesById;
  final int sectionNumber;
  final List<String> roleIds;
  final bool cantOpen;
  final ValueChanged<Rect> onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        FluxerFieldLabel(l10n.selfAssignableRolesRequiredRolesLabel),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            for (final String roleId in roleIds)
              Builder(
                builder: (BuildContext context) {
                  final MemberRole? role = rolesById[roleId];
                  final String name =
                      role?.name ?? l10n.channelSettingsUnknownRole;
                  return Container(
                    constraints: const BoxConstraints(minHeight: 28),
                    padding: const EdgeInsetsDirectional.only(start: 8, end: 2),
                    decoration: BoxDecoration(
                      color: colors.row,
                      borderRadius: context.layout.radiusMd,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Flexible(
                          child: SelfAssignableRoleChipLabel(
                            role: role,
                            name: name,
                            style: context.textStyles.bodySmall.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 18 / 13,
                              color: context.colors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        SelfAssignableRemoveButton(
                          semanticLabel: l10n
                              .selfAssignableRolesStopRequiringRole(name),
                          enabled: !(cantOpen && roleIds.length == 1),
                          onPressed: () => onRemove(roleId),
                        ),
                      ],
                    ),
                  );
                },
              ),
            SelfAssignableAddRoleButton(
              semanticLabel: l10n.selfAssignableRolesAddRequiredRoleToSection(
                sectionNumber,
              ),
              enabled:
                  !cantOpen &&
                  roleIds.length < kMaxSelfAssignableRolesPerSection,
              onPressed: onAdd,
            ),
          ],
        ),
        if (roleIds.isEmpty) ...<Widget>[
          const SizedBox(height: 8),
          SelfAssignableRoleSectionHint(l10n.selfAssignableRolesEveryoneCanSee),
        ],
        if (cantOpen) ...<Widget>[
          const SizedBox(height: 8),
          SelfAssignableRoleSectionHint(
            l10n.selfAssignableRolesCantOpenSection,
          ),
        ],
      ],
    );
  }
}
