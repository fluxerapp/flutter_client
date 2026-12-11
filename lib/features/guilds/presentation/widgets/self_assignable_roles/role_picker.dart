import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/presentation/widgets/role_checkbox_item.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef SelfAssignableRolePickerChange =
    void Function(String roleId, bool checked);

Future<void> showSelfAssignableRolePicker(
  BuildContext context, {
  required String guildId,
  required Rect anchorRect,
  required Set<String> unavailableRoleIds,
  required List<String> selectedRoleIds,
  required SelfAssignableRolePickerChange onChange,
  bool allowUnmanageable = false,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerActionMenu.showReactive(
    context,
    position: anchorRect.bottomLeft,
    anchorRect: anchorRect,
    sheetTitle: l10n.selfAssignableRolesPageTitle,
    builder: (BuildContext menuContext, WidgetRef ref, VoidCallback close) =>
        <Widget>[
          _SelfAssignableRolePickerContent(
            guildId: guildId,
            unavailableRoleIds: unavailableRoleIds,
            initialSelectedRoleIds: selectedRoleIds,
            allowUnmanageable: allowUnmanageable,
            isBottomSheet: !usesDesktopPointerUi(menuContext),
            onChange: onChange,
          ),
        ],
  );
}

class _SelfAssignableRolePickerContent extends ConsumerStatefulWidget {
  const _SelfAssignableRolePickerContent({
    required this.guildId,
    required this.unavailableRoleIds,
    required this.initialSelectedRoleIds,
    required this.allowUnmanageable,
    required this.isBottomSheet,
    required this.onChange,
  });

  final String guildId;
  final Set<String> unavailableRoleIds;
  final List<String> initialSelectedRoleIds;
  final bool allowUnmanageable;
  final bool isBottomSheet;
  final SelfAssignableRolePickerChange onChange;

  @override
  ConsumerState<_SelfAssignableRolePickerContent> createState() =>
      _SelfAssignableRolePickerContentState();
}

class _SelfAssignableRolePickerContentState
    extends ConsumerState<_SelfAssignableRolePickerContent> {
  late final Set<String> _selected = widget.initialSelectedRoleIds.toSet();

  bool _locked(
    SelfAssignableRolesState state,
    MemberRole role, {
    required bool checked,
  }) {
    if (checked) {
      return false;
    }
    final bool full = _selected.length >= kMaxSelfAssignableRolesPerSection;
    if (widget.allowUnmanageable) {
      return full;
    }
    return !state.canManageRole(role) || state.blockFor(role) != null || full;
  }

  void _toggle(String roleId, {required bool checked}) {
    setState(() {
      if (checked) {
        _selected.remove(roleId);
      } else {
        _selected.add(roleId);
      }
    });
    widget.onChange(roleId, !checked);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRolesState? state = ref.watch(
      selfAssignableRolesProvider(widget.guildId),
    );
    final List<MemberRole> options = <MemberRole>[
      for (final MemberRole role
          in state?.assignableRoles ?? const <MemberRole>[])
        if (!widget.unavailableRoleIds.contains(role.id)) role,
    ];
    if (state == null || options.isEmpty) {
      return widget.isBottomSheet
          ? FluxerBottomSheetMenuItem(
              label: l10n.selfAssignableRolesNoRolesToAdd,
              enabled: false,
              onTap: () {},
            )
          : FluxerMenuItem(
              label: l10n.selfAssignableRolesNoRolesToAdd,
              enabled: false,
              onPressed: () {},
            );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final MemberRole role in options) _option(state, role),
      ],
    );
  }

  Widget _option(SelfAssignableRolesState state, MemberRole role) {
    final bool checked = _selected.contains(role.id);
    final bool locked = _locked(state, role, checked: checked);
    return MemberRoleCheckboxItem(
      key: ValueKey<String>(role.id),
      label: role.name,
      roleColor: role.color,
      isChecked: checked,
      enabled: !locked,
      isBottomSheet: widget.isBottomSheet,
      onTap: () {
        if (!locked) {
          _toggle(role.id, checked: checked);
        }
      },
    );
  }
}
