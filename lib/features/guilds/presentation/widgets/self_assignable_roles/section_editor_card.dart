import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/add_role_button.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/editor_role_row.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/required_roles_field.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/touch_role_row.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_role_editor_provider.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/look_and_feel_step_slider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

List<int> selfAssignableRoleLimitStops(int roleCount, int? current) {
  final int max = <int>[
    1,
    roleCount - 1,
    current ?? 0,
  ].reduce((int a, int b) => a > b ? a : b);
  return List<int>.generate(max + 1, (int index) => index);
}

String formatSelfAssignableRoleLimit(FluxerLocalizations l10n, int limit) {
  if (limit == 0) {
    return l10n.selfAssignableRolesRoleLimitAny;
  }
  if (limit == 1) {
    return l10n.selfAssignableRolesRoleLimitOne;
  }
  return l10n.selfAssignableRolesRoleLimitUpTo(limit);
}

class SelfAssignableSectionEditorCard extends StatelessWidget {
  const SelfAssignableSectionEditorCard({
    required this.state,
    required this.section,
    required this.index,
    required this.sectionCount,
    required this.contentController,
    required this.descriptionControllerFor,
    required this.enabled,
    required this.cantOpen,
    required this.onMove,
    required this.onDelete,
    required this.onReorderRole,
    required this.onRemoveRole,
    required this.onAddRole,
    required this.onMaxRolesChanged,
    required this.onAddRequiredRole,
    required this.onRemoveRequiredRole,
    super.key,
  });

  final SelfAssignableRolesState state;
  final SelfAssignableRoleDraftSection section;
  final int index;
  final int sectionCount;
  final TextEditingController contentController;
  final TextEditingController Function(String roleId) descriptionControllerFor;
  final bool enabled;
  final bool cantOpen;
  final ValueChanged<int> onMove;
  final VoidCallback onDelete;
  final void Function(int oldIndex, int newIndex) onReorderRole;
  final ValueChanged<String> onRemoveRole;
  final ValueChanged<Rect> onAddRole;
  final ValueChanged<int?> onMaxRolesChanged;
  final ValueChanged<Rect> onAddRequiredRole;
  final ValueChanged<String> onRemoveRequiredRole;

  SelfAssignableRoleBlock? _sectionBlock(
    List<ResolvedSelfAssignableRole> rows,
  ) {
    final List<SelfAssignableRoleBlock?> blocks = <SelfAssignableRoleBlock?>[
      for (final ResolvedSelfAssignableRole row in rows)
        state.blockFor(row.role),
    ];
    if (blocks.contains(SelfAssignableRoleBlock.elevatedPermissions)) {
      return SelfAssignableRoleBlock.elevatedPermissions;
    }
    return blocks.whereType<SelfAssignableRoleBlock>().firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int sectionNumber = index + 1;
    final List<ResolvedSelfAssignableRole> rows = resolveSelfAssignableRoles(
      guildId: state.guild.id,
      rolesById: state.rolesById,
      roles: section.roles,
    );
    final SelfAssignableRoleBlock? block = _sectionBlock(rows);
    final bool touch = !usesDesktopPointerUi(context);
    final VoidCallback? moveUp = enabled && index > 0 ? () => onMove(-1) : null;
    final VoidCallback? moveDown = enabled && index < sectionCount - 1
        ? () => onMove(1)
        : null;
    final TextStyle errorStyle = context.textStyles.bodySmall.copyWith(
      fontSize: 14,
      height: 20 / 14,
      color: context.colors.statusDanger,
    );
    return SelfAssignableRoleSectionCard(
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  l10n.selfAssignableRolesSectionNumber(sectionNumber),
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 20 / 14,
                    color: context.colors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (touch)
              _SectionMenuButton(
                sectionNumber: sectionNumber,
                enabled: enabled,
                onMoveUp: moveUp,
                onMoveDown: moveDown,
                onDelete: onDelete,
              )
            else ...<Widget>[
              _SquareButton(
                icon: PhosphorIconsBold.arrowUp,
                label: l10n.selfAssignableRolesMoveSectionUp(sectionNumber),
                onPressed: moveUp,
              ),
              const SizedBox(width: 4),
              _SquareButton(
                icon: PhosphorIconsBold.arrowDown,
                label: l10n.selfAssignableRolesMoveSectionDown(sectionNumber),
                onPressed: moveDown,
              ),
              const SizedBox(width: 4),
              _SquareButton(
                icon: PhosphorIconsFill.trash,
                label: l10n.selfAssignableRolesDeleteSection(sectionNumber),
                onPressed: enabled ? onDelete : null,
              ),
            ],
          ],
        ),
        FluxerInput.multiline(
          controller: contentController,
          label: l10n.selfAssignableRolesSectionDescriptionLabel,
          hint: l10n.selfAssignableRolesSectionTextPlaceholder,
          enabled: enabled,
          maxLength: kSelfAssignableRoleSectionContentMaxLength,
          showCounter: true,
          minLines: 2,
          maxLines: 8,
          inputFormatters: <TextInputFormatter>[
            LengthLimitingTextInputFormatter(
              kSelfAssignableRoleSectionContentMaxLength,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            FluxerFieldLabel(l10n.selfAssignableRolesRolesLabel),
            const SizedBox(height: 8),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: rows.length,
              onReorderItem: onReorderRole,
              itemBuilder: (BuildContext context, int rowIndex) {
                final ResolvedSelfAssignableRole row = rows[rowIndex];
                final TextEditingController controller =
                    descriptionControllerFor(row.role.id);
                final bool reorderable = enabled && rows.length > 1;
                final bool blocked = state.blockFor(row.role) != null;
                void remove() => onRemoveRole(row.role.id);
                return Padding(
                  key: ValueKey<String>(row.role.id),
                  padding: const EdgeInsets.only(bottom: 6),
                  child: touch
                      ? SelfAssignableTouchRoleRow(
                          role: row.role,
                          index: rowIndex,
                          descriptionController: controller,
                          reorderable: reorderable,
                          blocked: blocked,
                          onRemove: remove,
                        )
                      : SelfAssignableEditorRoleRow(
                          role: row.role,
                          index: rowIndex,
                          descriptionController: controller,
                          reorderable: reorderable,
                          blocked: blocked,
                          onRemove: remove,
                        ),
                );
              },
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SelfAssignableAddRoleButton(
                semanticLabel: l10n.selfAssignableRolesAddRoleToSection(
                  sectionNumber,
                ),
                enabled:
                    enabled && rows.length < kMaxSelfAssignableRolesPerSection,
                onPressed: onAddRole,
              ),
            ),
            if (rows.isEmpty) ...<Widget>[
              const SizedBox(height: 8),
              if (section.id == null)
                SelfAssignableRoleSectionHint(
                  l10n.selfAssignableRolesAddAtLeastOneRole,
                )
              else
                Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.selfAssignableRolesAddAtLeastOneRole,
                    style: errorStyle,
                  ),
                ),
            ],
            if (block != null) ...<Widget>[
              const SizedBox(height: 8),
              Semantics(
                liveRegion: true,
                child: Text(
                  block == SelfAssignableRoleBlock.elevatedPermissions
                      ? l10n.selfAssignableRolesRoleElevated
                      : l10n.selfAssignableRolesRoleAboveModerators,
                  style: errorStyle,
                ),
              ),
            ],
          ],
        ),
        LookAndFeelStepSlider(
          label: l10n.selfAssignableRolesRoleLimitLabel,
          stops: selfAssignableRoleLimitStops(rows.length, section.maxRoles),
          value: section.maxRoles ?? 0,
          defaultValue: 0,
          labelledStops: const <int>[],
          formatValue: (int limit) =>
              formatSelfAssignableRoleLimit(l10n, limit),
          semanticValue: (int limit) =>
              formatSelfAssignableRoleLimit(l10n, limit),
          onChanged: (int limit) =>
              onMaxRolesChanged(limit == 0 ? null : limit),
        ),
        SelfAssignableRequiredRolesField(
          rolesById: state.rolesById,
          sectionNumber: sectionNumber,
          roleIds: section.requiredRoleIds,
          cantOpen: cantOpen,
          onAdd: onAddRequiredRole,
          onRemove: onRemoveRequiredRole,
        ),
      ],
    );
  }
}

class _SquareButton extends StatelessWidget {
  const _SquareButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerButton.secondary(
        icon: icon,
        size: FluxerButtonSize.compact,
        isSquare: true,
        semanticLabel: label,
        onPressed: onPressed,
      ),
    );
  }
}

class _SectionMenuButton extends StatelessWidget {
  const _SectionMenuButton({
    required this.sectionNumber,
    required this.enabled,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onDelete,
  });

  final int sectionNumber;
  final bool enabled;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onDelete;

  void _open(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    final Offset position = box == null
        ? Offset.zero
        : box.localToGlobal(box.size.bottomRight(Offset.zero));
    unawaited(
      FluxerActionMenu.show(
        context,
        position: position,
        sheetTitle: l10n.selfAssignableRolesSectionNumber(sectionNumber),
        builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
          FluxerMenuItem(
            label: l10n.selfAssignableRolesMoveSectionUp(sectionNumber),
            icon: PhosphorIconsBold.arrowUp,
            enabled: onMoveUp != null,
            onPressed: () {
              close();
              onMoveUp?.call();
            },
          ),
          FluxerMenuItem(
            label: l10n.selfAssignableRolesMoveSectionDown(sectionNumber),
            icon: PhosphorIconsBold.arrowDown,
            enabled: onMoveDown != null,
            onPressed: () {
              close();
              onMoveDown?.call();
            },
          ),
          FluxerMenuItem(
            label: l10n.selfAssignableRolesDeleteSection(sectionNumber),
            icon: PhosphorIconsFill.trash,
            isDanger: true,
            onPressed: () {
              close();
              onDelete();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (BuildContext anchorContext) => FluxerButton.secondary(
        icon: PhosphorIconsBold.dotsThree,
        size: FluxerButtonSize.small,
        isSquare: true,
        semanticLabel: FluxerLocalizations.of(
          context,
        ).selfAssignableRolesSectionOptions(sectionNumber),
        onPressed: enabled ? () => _open(anchorContext) : null,
      ),
    );
  }
}
