import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/remove_button.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/section_editor_card.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/touch_role_row.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class SelfAssignableTouchSectionEditor extends StatelessWidget {
  const SelfAssignableTouchSectionEditor({
    required this.card,
    required this.rows,
    required this.block,
    super.key,
  });

  final SelfAssignableSectionEditorCard card;
  final List<ResolvedSelfAssignableRole> rows;
  final SelfAssignableRoleBlock? block;

  static String? blockMessage(
    FluxerLocalizations l10n,
    SelfAssignableRoleBlock? block,
  ) => switch (block) {
    null => null,
    SelfAssignableRoleBlock.elevatedPermissions =>
      l10n.selfAssignableRolesRoleElevated,
    SelfAssignableRoleBlock.aboveModeratorRoles =>
      l10n.selfAssignableRolesRoleAboveModerators,
  };

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double s2 = context.layout.s2;
    final double s6 = context.layout.s6;
    final int sectionNumber = card.index + 1;
    final bool canAddRole =
        card.enabled && rows.length < kMaxSelfAssignableRolesPerSection;
    final String? sectionError = blockMessage(l10n, block);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _SectionHeader(
            sectionNumber: sectionNumber,
            enabled: card.enabled,
            onMoveUp: card.enabled && card.index > 0
                ? () => card.onMove(-1)
                : null,
            onMoveDown: card.enabled && card.index < card.sectionCount - 1
                ? () => card.onMove(1)
                : null,
            onDelete: card.onDelete,
          ),
          SizedBox(height: s2),
          FluxerInput.multiline(
            controller: card.contentController,
            label: l10n.selfAssignableRolesSectionDescriptionLabel,
            hint: l10n.selfAssignableRolesSectionTextPlaceholder,
            enabled: card.enabled,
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
          SizedBox(height: s6),
          FluxerSettingsGroupLabel(title: l10n.selfAssignableRolesRolesLabel),
          SizedBox(height: s2),
          _RolesGroup(
            card: card,
            rows: rows,
            addRow: _AddRoleRow(
              semanticLabel: l10n.selfAssignableRolesAddRoleToSection(
                sectionNumber,
              ),
              enabled: canAddRole,
              onPressed: () => card.onAddRole(Rect.zero),
            ),
          ),
          if (rows.isEmpty)
            _Note(
              text: l10n.selfAssignableRolesAddAtLeastOneRole,
              error: card.section.id != null,
            ),
          if (sectionError != null) _Note(text: sectionError, error: true),
          SizedBox(height: s6),
          FluxerMenuGroup(
            children: <Widget>[
              FluxerSettingsCompactSelectRow<int>(
                label: l10n.selfAssignableRolesRoleLimitLabel,
                value: card.section.maxRoles ?? 0,
                enabled: card.enabled,
                forceSheet: true,
                items: <FluxerSelectItem<int>>[
                  for (final int limit in selfAssignableRoleLimitStops(
                    rows.length,
                    card.section.maxRoles,
                  ))
                    FluxerSelectItem<int>(
                      value: limit,
                      label: formatSelfAssignableRoleLimit(l10n, limit),
                    ),
                ],
                onChanged: (int limit) =>
                    card.onMaxRolesChanged(limit == 0 ? null : limit),
              ),
            ],
          ),
          SizedBox(height: s6),
          FluxerSettingsGroupLabel(
            title: l10n.selfAssignableRolesRequiredRolesLabel,
          ),
          SizedBox(height: s2),
          FluxerMenuGroup(
            children: <Widget>[
              for (final String roleId in card.section.requiredRoleIds)
                _RequiredRoleRow(
                  key: ValueKey<String>(roleId),
                  role: card.state.rolesById[roleId],
                  removable:
                      card.enabled &&
                      !(card.cantOpen &&
                          card.section.requiredRoleIds.length == 1),
                  onRemove: () => card.onRemoveRequiredRole(roleId),
                ),
              _AddRoleRow(
                semanticLabel: l10n.selfAssignableRolesAddRequiredRoleToSection(
                  sectionNumber,
                ),
                enabled:
                    card.enabled &&
                    !card.cantOpen &&
                    card.section.requiredRoleIds.length <
                        kMaxSelfAssignableRolesPerSection,
                onPressed: () => card.onAddRequiredRole(Rect.zero),
              ),
            ],
          ),
          if (card.section.requiredRoleIds.isEmpty)
            _Note(text: l10n.selfAssignableRolesEveryoneCanSee),
          if (card.cantOpen)
            _Note(text: l10n.selfAssignableRolesCantOpenSection),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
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
    unawaited(
      FluxerActionMenu.show(
        context,
        position: Offset.zero,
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
          const FluxerMenuDivider(),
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
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              l10n.selfAssignableRolesSectionNumber(sectionNumber),
              style: context.textStyles.heading.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                height: 24 / 18,
                color: context.colors.textPrimary,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        FluxerButton.ghost(
          icon: PhosphorIconsBold.dotsThree,
          isSquare: true,
          semanticLabel: l10n.selfAssignableRolesSectionOptions(sectionNumber),
          onPressed: enabled ? () => _open(context) : null,
        ),
      ],
    );
  }
}

class _RolesGroup extends StatelessWidget {
  const _RolesGroup({
    required this.card,
    required this.rows,
    required this.addRow,
  });

  final SelfAssignableSectionEditorCard card;
  final List<ResolvedSelfAssignableRole> rows;
  final Widget addRow;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool reorderable = card.enabled && rows.length > 1;
    return FluxerReorderableMenuGroup(
      itemCount: rows.length,
      onReorderItem: card.onReorderRole,
      footer: <Widget>[addRow],
      itemBuilder: (BuildContext context, int rowIndex) {
        final ResolvedSelfAssignableRole row = rows[rowIndex];
        return SelfAssignableTouchRoleRow(
          key: ValueKey<String>(row.role.id),
          role: row.role,
          index: rowIndex,
          descriptionController: card.descriptionControllerFor(row.role.id),
          reorderable: reorderable,
          error: SelfAssignableTouchSectionEditor.blockMessage(
            l10n,
            card.state.blockFor(row.role),
          ),
          onRemove: () => card.onRemoveRole(row.role.id),
        );
      },
    );
  }
}

class _RequiredRoleRow extends StatelessWidget {
  const _RequiredRoleRow({
    required this.role,
    required this.removable,
    required this.onRemove,
    super.key,
  });

  static const double _kMinHeight = 56;

  final MemberRole? role;
  final bool removable;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MemberRole? role = this.role;
    final String name = role?.name ?? l10n.channelSettingsUnknownRole;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: context.layout.groupRowInset,
          end: context.layout.s2,
        ),
        child: Row(
          children: <Widget>[
            if (role != null) ...<Widget>[
              SelfAssignableRoleSwatch(role: role),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: firstStrongTextDirection(name),
                style: context.textStyles.username.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            SelfAssignableRemoveButton(
              semanticLabel: l10n.selfAssignableRolesStopRequiringRole(name),
              enabled: removable,
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddRoleRow extends StatelessWidget {
  const _AddRoleRow({
    required this.semanticLabel,
    required this.enabled,
    required this.onPressed,
  });

  final String semanticLabel;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final Color color = enabled
        ? context.colors.textLink
        : context.colors.textTertiary;
    return FluxerBottomSheetMenuItem(
      label: FluxerLocalizations.of(context).selfAssignableRolesAddRole,
      semanticLabel: semanticLabel,
      icon: PhosphorIconsBold.plus,
      iconColor: color,
      labelColor: color,
      enabled: enabled,
      onTap: onPressed,
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text, this.error = false});

  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final Widget child = error
        ? Text(
            text,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.statusDanger,
            ),
          )
        : SelfAssignableRoleSectionHint(text);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        context.layout.s1,
        context.layout.s2,
        context.layout.s1,
        0,
      ),
      child: error ? Semantics(liveRegion: true, child: child) : child,
    );
  }
}
