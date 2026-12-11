import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SelfAssignableTouchRoleRow extends StatelessWidget {
  const SelfAssignableTouchRoleRow({
    required this.role,
    required this.index,
    required this.descriptionController,
    required this.reorderable,
    required this.blocked,
    required this.onRemove,
    super.key,
  });

  static const double _kMinHeight = 52;

  final MemberRole role;
  final int index;
  final TextEditingController descriptionController;
  final bool reorderable;
  final bool blocked;
  final VoidCallback onRemove;

  Future<void> _openDetails(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerBottomSheet.show<void>(
      context,
      title: role.name,
      useRootNavigator: true,
      builder: (BuildContext sheetContext, VoidCallback close) => Padding(
        padding: FluxerBottomSheet.scrollViewPadding(
          sheetContext,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            FluxerInput(
              controller: descriptionController,
              label: l10n.selfAssignableRolesRoleDescriptionLabel(role.name),
              hint: l10n.selfAssignableRolesRoleDescriptionPlaceholder,
              autofocus: true,
              maxLength: kSelfAssignableRoleDescriptionMaxLength,
              showCounter: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => close(),
              inputFormatters: <TextInputFormatter>[
                LengthLimitingTextInputFormatter(
                  kSelfAssignableRoleDescriptionMaxLength,
                ),
              ],
            ),
            const SizedBox(height: 16),
            FluxerButton.dangerSecondary(
              label: l10n.selfAssignableRolesRemoveRoleFromSection(role.name),
              icon: PhosphorIconsBold.x,
              onPressed: () {
                close();
                onRemove();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRoleColors colors = SelfAssignableRoleColors.of(
      context,
    );
    return ReorderableDelayedDragStartListener(
      index: index,
      enabled: reorderable,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: descriptionController,
        builder: (BuildContext context, TextEditingValue value, _) {
          final String description = value.text.trim();
          return FluxerTappable(
            onTap: () => unawaited(_openDetails(context)),
            semanticLabel: role.name,
            semanticValue: description.isEmpty ? null : description,
            semanticHint: l10n.selfAssignableRolesEditRoleHint,
            customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: l10n.selfAssignableRolesRemoveRoleFromSection(role.name),
              ): onRemove,
            },
            excludeChildSemantics: true,
            focusRingRadius: context.layout.radiusLg,
            builder: (BuildContext context, Set<WidgetState> states) =>
                _buildSurface(context, colors, states, description, l10n),
          );
        },
      ),
    );
  }

  Widget _buildSurface(
    BuildContext context,
    SelfAssignableRoleColors colors,
    Set<WidgetState> states,
    String description,
    FluxerLocalizations l10n,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 12, 8),
      decoration: BoxDecoration(
        color: states.contains(WidgetState.pressed)
            ? colors.rowPressed
            : colors.row,
        borderRadius: context.layout.radiusLg,
        border: Border.all(
          color: blocked ? context.colors.statusDanger : Colors.transparent,
        ),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 28,
            child: Opacity(
              opacity: reorderable ? 1 : 0.4,
              child: PhosphorIcon(
                PhosphorIconsBold.dotsSixVertical,
                size: 16,
                color: context.colors.textTertiary,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SelfAssignableRoleChipLabel(role: role, name: role.name),
                const SizedBox(height: 2),
                Text(
                  description.isEmpty
                      ? l10n.selfAssignableRolesRoleDescriptionPlaceholder
                      : description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodySmall.copyWith(
                    fontSize: 13,
                    height: 18 / 13,
                    color: description.isEmpty
                        ? context.colors.textTertiaryMuted
                        : colors.meta,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          PhosphorIcon(
            PhosphorIconsBold.caretRight,
            size: 16,
            color: context.colors.textTertiary,
          ),
        ],
      ),
    );
  }
}
