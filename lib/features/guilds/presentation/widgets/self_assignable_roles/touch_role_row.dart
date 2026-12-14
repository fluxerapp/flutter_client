import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_swatch.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class SelfAssignableTouchRoleRow extends StatelessWidget {
  const SelfAssignableTouchRoleRow({
    required this.role,
    required this.index,
    required this.descriptionController,
    required this.reorderable,
    required this.error,
    required this.onRemove,
    super.key,
  });

  static const double _kMinHeight = 56;
  static const double _kHandleWidth = 40;
  static const double _kGap = 12;

  final MemberRole role;
  final int index;
  final TextEditingController descriptionController;
  final bool reorderable;
  final String? error;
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
          padding: EdgeInsets.fromLTRB(
            sheetContext.layout.pageGutter,
            8,
            sheetContext.layout.pageGutter,
            16,
          ),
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
    return ReorderableDelayedDragStartListener(
      index: index,
      enabled: reorderable,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: descriptionController,
        builder: (BuildContext context, TextEditingValue value, _) {
          final String description = value.text.trim();
          final String? error = this.error;
          return FluxerTappable(
            onTap: () => unawaited(_openDetails(context)),
            semanticLabel: role.name,
            semanticValue: description.isEmpty && error == null
                ? null
                : <String>[
                    if (description.isNotEmpty) description,
                    ?error,
                  ].join('. '),
            semanticHint: l10n.selfAssignableRolesEditRoleHint,
            customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: l10n.selfAssignableRolesRemoveRoleFromSection(role.name),
              ): onRemove,
            },
            excludeChildSemantics: true,
            builder: (BuildContext context, Set<WidgetState> states) =>
                _buildSurface(context, states, description, l10n),
          );
        },
      ),
    );
  }

  Widget _buildSurface(
    BuildContext context,
    Set<WidgetState> states,
    String description,
    FluxerLocalizations l10n,
  ) {
    final double inset = context.layout.groupRowInset;
    return ColoredBox(
      color: states.contains(WidgetState.pressed)
          ? context.colors.listItemPressedBg
          : Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: _kMinHeight),
            child: Row(
              children: <Widget>[
                if (reorderable)
                  ReorderableDragStartListener(
                    index: index,
                    child: SizedBox(
                      width: _kHandleWidth,
                      height: _kMinHeight,
                      child: Center(
                        child: PhosphorIcon(
                          PhosphorIconsBold.dotsSixVertical,
                          size: 18,
                          color: context.colors.textTertiary,
                        ),
                      ),
                    ),
                  )
                else
                  SizedBox(width: inset),
                SelfAssignableRoleSwatch(role: role),
                const SizedBox(width: _kGap),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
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
                            color: context.colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          description.isEmpty
                              ? l10n.selfAssignableRolesRoleDescriptionPlaceholder
                              : description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodySmall.copyWith(
                            color: description.isEmpty
                                ? context.colors.textTertiary
                                : context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (error != null) ...<Widget>[
                  const SizedBox(width: _kGap),
                  PhosphorIcon(
                    PhosphorIconsFill.warningCircle,
                    size: 18,
                    color: context.colors.statusDanger,
                  ),
                ],
                const SizedBox(width: _kGap),
                PhosphorIcon(
                  PhosphorIconsBold.caretRight,
                  size: 16,
                  color: context.colors.textSecondary,
                ),
                SizedBox(width: inset),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: inset),
            child: Divider(
              height: 1,
              thickness: 1,
              color: context.colors.backgroundModifierAccent,
            ),
          ),
        ],
      ),
    );
  }
}
