import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/remove_button.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SelfAssignableEditorRoleRow extends StatelessWidget {
  const SelfAssignableEditorRoleRow({
    required this.role,
    required this.index,
    required this.descriptionController,
    required this.reorderable,
    required this.blocked,
    required this.onRemove,
    super.key,
  });

  static const double _kNameMaxWidth = 192;
  static const double _kStackBelowWidth = 512;

  final MemberRole role;
  final int index;
  final TextEditingController descriptionController;
  final bool reorderable;
  final bool blocked;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    final Widget handle = ReorderableDragStartListener(
      index: index,
      enabled: reorderable,
      child: Semantics(
        label: l10n.selfAssignableRolesMoveRole(role.name),
        child: MouseRegion(
          cursor: reorderable ? SystemMouseCursors.grab : MouseCursor.defer,
          child: SizedBox(
            width: 24,
            child: Center(
              child: Opacity(
                opacity: reorderable ? 1 : 0.4,
                child: PhosphorIcon(
                  PhosphorIconsBold.dotsSixVertical,
                  size: 16,
                  color: context.colors.textTertiary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final Widget name = SelfAssignableRoleChipLabel(
      role: role,
      name: role.name,
    );
    final Widget description = FluxerInput(
      controller: descriptionController,
      hint: l10n.selfAssignableRolesRoleDescriptionPlaceholder,
      semanticHint: l10n.selfAssignableRolesRoleDescriptionLabel(role.name),
      maxLength: kSelfAssignableRoleDescriptionMaxLength,
      inputFormatters: <TextInputFormatter>[
        LengthLimitingTextInputFormatter(
          kSelfAssignableRoleDescriptionMaxLength,
        ),
      ],
    );
    final Widget remove = SelfAssignableRemoveButton(
      semanticLabel: l10n.selfAssignableRolesRemoveRoleFromSection(role.name),
      onPressed: onRemove,
    );
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.row,
        borderRadius: context.layout.radiusLg,
        border: Border.all(
          color: blocked ? context.colors.statusDanger : Colors.transparent,
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth < _kStackBelowWidth) {
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  handle,
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: name,
                              ),
                            ),
                            const SizedBox(width: 8),
                            remove,
                          ],
                        ),
                        const SizedBox(height: 4),
                        description,
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                handle,
                const SizedBox(width: 8),
                SizedBox(
                  width: _kNameMaxWidth,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: name,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Center(child: description)),
                const SizedBox(width: 8),
                Center(child: remove),
              ],
            ),
          );
        },
      ),
    );
  }
}
