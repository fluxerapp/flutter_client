import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/data/self_assignable_role_repository.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/empty_state.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_picker.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/section_editor_card.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_role_editor_provider.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

class SelfAssignableRoleSectionsEditor extends ConsumerStatefulWidget {
  const SelfAssignableRoleSectionsEditor({
    required this.guildId,
    required this.startWithNewSection,
    required this.onClose,
    super.key,
  });

  final String guildId;
  final bool startWithNewSection;
  final VoidCallback onClose;

  @override
  ConsumerState<SelfAssignableRoleSectionsEditor> createState() =>
      _SelfAssignableRoleSectionsEditorState();
}

class _SelfAssignableRoleSectionsEditorState
    extends ConsumerState<SelfAssignableRoleSectionsEditor> {
  late List<SelfAssignableRoleDraftSection> _initial;
  late List<SelfAssignableRoleDraftSection> _draft;
  int _nextKey = 0;
  bool _saving = false;
  String? _saveError;
  final Map<String, TextEditingController> _contentControllers =
      <String, TextEditingController>{};
  final Map<String, TextEditingController> _descriptionControllers =
      <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    final SelfAssignableRoleDraft? stored = ref
        .read(selfAssignableRoleEditorProvider)
        .drafts[widget.guildId];
    if (stored != null) {
      _initial = stored.initial;
      _draft = stored.sections;
      _nextKey = stored.nextKey;
      return;
    }
    final SelfAssignableRolesState? state = ref.read(
      selfAssignableRolesProvider(widget.guildId),
    );
    _initial = state == null
        ? <SelfAssignableRoleDraftSection>[]
        : _fromState(state);
    _draft = widget.startWithNewSection && _initial.isEmpty
        ? <SelfAssignableRoleDraftSection>[_createSection()]
        : List<SelfAssignableRoleDraftSection>.of(_initial);
  }

  @override
  void dispose() {
    for (final TextEditingController controller in <TextEditingController>[
      ..._contentControllers.values,
      ..._descriptionControllers.values,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  List<SelfAssignableRoleDraftSection> _fromState(
    SelfAssignableRolesState state,
  ) {
    return <SelfAssignableRoleDraftSection>[
      for (final ResolvedSelfAssignableRoleSection entry in state.sections)
        SelfAssignableRoleDraftSection(
          key: entry.section.id,
          id: entry.section.id,
          content: entry.section.content,
          roles: <SelfAssignableRole>[
            for (final ResolvedSelfAssignableRole role in entry.roles)
              SelfAssignableRole(
                id: role.role.id,
                description: role.description,
              ),
          ],
          maxRoles: entry.section.maxRoles,
          requiredRoleIds: entry.section.requiredRoleIds,
        ),
    ];
  }

  SelfAssignableRoleDraftSection _createSection() {
    _nextKey += 1;
    return SelfAssignableRoleDraftSection(key: 'new-$_nextKey', id: null);
  }

  bool get _dirty => !sameSelfAssignableDraftPayload(_draft, _initial);

  void _update(List<SelfAssignableRoleDraftSection> next) {
    setState(() {
      _draft = next;
      _saveError = null;
    });
    final SelfAssignableRoleEditor store = ref.read(
      selfAssignableRoleEditorProvider.notifier,
    );
    if (_dirty) {
      store.keepDraft(
        widget.guildId,
        SelfAssignableRoleDraft(
          initial: _initial,
          sections: _draft,
          nextKey: _nextKey,
        ),
      );
    } else {
      store.discardDraft(widget.guildId);
    }
  }

  void _updateSection(
    String key,
    SelfAssignableRoleDraftSection Function(SelfAssignableRoleDraftSection)
    update,
  ) {
    _update(<SelfAssignableRoleDraftSection>[
      for (final SelfAssignableRoleDraftSection section in _draft)
        if (section.key == key) update(section) else section,
    ]);
  }

  TextEditingController _contentController(
    SelfAssignableRoleDraftSection section,
  ) {
    return _contentControllers.putIfAbsent(section.key, () {
      final TextEditingController controller = TextEditingController(
        text: section.content,
      );
      controller.addListener(() {
        final SelfAssignableRoleDraftSection? current = _sectionByKey(
          section.key,
        );
        if (current != null && current.content != controller.text) {
          _updateSection(
            section.key,
            (SelfAssignableRoleDraftSection s) =>
                s.copyWith(content: controller.text),
          );
        }
      });
      return controller;
    });
  }

  TextEditingController _descriptionController(
    SelfAssignableRoleDraftSection section,
    String roleId,
  ) {
    final String id = '${section.key}:$roleId';
    return _descriptionControllers.putIfAbsent(id, () {
      final SelfAssignableRole? role = section.roles
          .where((SelfAssignableRole r) => r.id == roleId)
          .firstOrNull;
      final TextEditingController controller = TextEditingController(
        text: role?.description ?? '',
      );
      controller.addListener(() {
        final SelfAssignableRoleDraftSection? current = _sectionByKey(
          section.key,
        );
        final SelfAssignableRole? currentRole = current?.roles
            .where((SelfAssignableRole r) => r.id == roleId)
            .firstOrNull;
        if (current == null ||
            currentRole == null ||
            currentRole.description == controller.text) {
          return;
        }
        _updateSection(
          section.key,
          (SelfAssignableRoleDraftSection s) => s.copyWith(
            roles: <SelfAssignableRole>[
              for (final SelfAssignableRole r in s.roles)
                if (r.id == roleId)
                  r.copyWith(description: controller.text)
                else
                  r,
            ],
          ),
        );
      });
      return controller;
    });
  }

  SelfAssignableRoleDraftSection? _sectionByKey(String key) => _draft
      .where((SelfAssignableRoleDraftSection s) => s.key == key)
      .firstOrNull;

  void _setRole(String key, String roleId, {required bool checked}) {
    _updateSection(key, (SelfAssignableRoleDraftSection section) {
      if (checked) {
        if (section.roleIds.contains(roleId) ||
            section.roles.length >= kMaxSelfAssignableRolesPerSection) {
          return section;
        }
        return section.copyWith(
          roles: <SelfAssignableRole>[
            ...section.roles,
            SelfAssignableRole(id: roleId),
          ],
        );
      }
      _descriptionControllers.remove('$key:$roleId')?.dispose();
      return section.copyWith(
        roles: <SelfAssignableRole>[
          for (final SelfAssignableRole role in section.roles)
            if (role.id != roleId) role,
        ],
      );
    });
  }

  void _setRequiredRole(String key, String roleId, {required bool checked}) {
    _updateSection(key, (SelfAssignableRoleDraftSection section) {
      if (!checked) {
        return section.copyWith(
          requiredRoleIds: <String>[
            for (final String id in section.requiredRoleIds)
              if (id != roleId) id,
          ],
        );
      }
      if (section.requiredRoleIds.contains(roleId) ||
          section.requiredRoleIds.length >= kMaxSelfAssignableRolesPerSection) {
        return section;
      }
      return section.copyWith(
        requiredRoleIds: <String>[...section.requiredRoleIds, roleId],
      );
    });
  }

  void _moveSection(int index, int offset) {
    final int target = index + offset;
    if (target < 0 || target >= _draft.length) {
      return;
    }
    final List<SelfAssignableRoleDraftSection> next =
        List<SelfAssignableRoleDraftSection>.of(_draft);
    final SelfAssignableRoleDraftSection moved = next.removeAt(index);
    next.insert(target, moved);
    _update(next);
  }

  void _deleteSection(String key) {
    _contentControllers.remove(key)?.dispose();
    _descriptionControllers.removeWhere((String id, TextEditingController c) {
      final bool remove = id.startsWith('$key:');
      if (remove) {
        c.dispose();
      }
      return remove;
    });
    _update(<SelfAssignableRoleDraftSection>[
      for (final SelfAssignableRoleDraftSection section in _draft)
        if (section.key != key) section,
    ]);
  }

  void _reorderRole(String key, int oldIndex, int newIndex) {
    _updateSection(key, (SelfAssignableRoleDraftSection section) {
      final List<SelfAssignableRole> roles = List<SelfAssignableRole>.of(
        section.roles,
      );
      final SelfAssignableRole moved = roles.removeAt(oldIndex);
      roles.insert(newIndex.clamp(0, roles.length), moved);
      return section.copyWith(roles: roles);
    });
  }

  bool _cantOpen(
    SelfAssignableRolesState state,
    SelfAssignableRoleDraftSection section,
  ) {
    final String? id = section.id;
    if (id == null) {
      return false;
    }
    final List<String> stored =
        state.guild.selfAssignableRoleSections
            .where((SelfAssignableRoleSection s) => s.id == id)
            .firstOrNull
            ?.requiredRoleIds ??
        const <String>[];
    if (stored.isEmpty) {
      return false;
    }
    return resolveSelfAssignableRoles(
      guildId: state.guild.id,
      rolesById: state.rolesById,
      roles: section.roles,
    ).any((ResolvedSelfAssignableRole row) => !state.canManageRole(row.role));
  }

  bool _invalid(SelfAssignableRolesState state) {
    return _draft.any((SelfAssignableRoleDraftSection section) {
      if (section.roles.isEmpty ||
          section.content.length > kSelfAssignableRoleSectionContentMaxLength) {
        return true;
      }
      return resolveSelfAssignableRoles(
        guildId: state.guild.id,
        rolesById: state.rolesById,
        roles: section.roles,
      ).any(
        (ResolvedSelfAssignableRole row) => state.blockFor(row.role) != null,
      );
    });
  }

  void _close() {
    ref
        .read(selfAssignableRoleEditorProvider.notifier)
        .discardDraft(widget.guildId);
    widget.onClose();
  }

  Future<void> _save() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      await ref
          .read(selfAssignableRoleRepositoryProvider)
          .updateSections(widget.guildId, <SelfAssignableRoleSectionInput>[
            for (final SelfAssignableRoleDraftSection section in _draft)
              section.toInput(),
          ]);
      if (mounted) {
        _close();
      }
    } on Object catch (error) {
      if (mounted) {
        setState(
          () => _saveError = presentApiErrorFrom(
            l10n,
            ApiErrorAction.generic,
            error,
          ).body,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  void _openRolePicker(
    SelfAssignableRoleDraftSection section,
    Rect anchor, {
    required bool required,
  }) {
    final Set<String> unavailable = required
        ? <String>{}
        : <String>{
            for (final SelfAssignableRoleDraftSection other in _draft)
              if (other.key != section.key) ...other.roleIds,
          };
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    unawaited(
      showSelfAssignableRolePicker(
        context,
        guildId: widget.guildId,
        title: required
            ? l10n.selfAssignableRolesRequiredRolesLabel
            : l10n.selfAssignableRolesAddRole,
        anchorRect: anchor,
        unavailableRoleIds: unavailable,
        allowUnmanageable: required,
        selectedRoleIds: required ? section.requiredRoleIds : section.roleIds,
        onChange: (String roleId, bool checked) => required
            ? _setRequiredRole(section.key, roleId, checked: checked)
            : _setRole(section.key, roleId, checked: checked),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRolesState? state = ref.watch(
      selfAssignableRolesProvider(widget.guildId),
    );
    if (state == null) {
      return const SizedBox.shrink();
    }
    final bool enabled = !_saving;
    final List<Widget> children = <Widget>[
      if (_draft.isEmpty)
        SelfAssignableRolesEmptyState(
          message: l10n.selfAssignableRolesNoSectionsYet,
        ),
      for (int i = 0; i < _draft.length; i++)
        SelfAssignableSectionEditorCard(
          key: ValueKey<String>(_draft[i].key),
          state: state,
          section: _draft[i],
          index: i,
          sectionCount: _draft.length,
          contentController: _contentController(_draft[i]),
          descriptionControllerFor: (String roleId) =>
              _descriptionController(_draft[i], roleId),
          enabled: enabled,
          cantOpen: _cantOpen(state, _draft[i]),
          onMove: (int offset) => _moveSection(i, offset),
          onDelete: () => _deleteSection(_draft[i].key),
          onReorderRole: (int oldIndex, int newIndex) =>
              _reorderRole(_draft[i].key, oldIndex, newIndex),
          onRemoveRole: (String roleId) =>
              _setRole(_draft[i].key, roleId, checked: false),
          onAddRole: (Rect anchor) =>
              _openRolePicker(_draft[i], anchor, required: false),
          onMaxRolesChanged: (int? limit) => _updateSection(
            _draft[i].key,
            (SelfAssignableRoleDraftSection s) =>
                s.copyWith(maxRoles: () => limit),
          ),
          onAddRequiredRole: (Rect anchor) =>
              _openRolePicker(_draft[i], anchor, required: true),
          onRemoveRequiredRole: (String roleId) =>
              _setRequiredRole(_draft[i].key, roleId, checked: false),
        ),
      _Footer(
        canAddSection:
            enabled && _draft.length < kMaxSelfAssignableRoleSections,
        canSave: _dirty && !_invalid(state) && enabled,
        canCancel: enabled,
        saving: _saving,
        onAddSection: () => _update(<SelfAssignableRoleDraftSection>[
          ..._draft,
          _createSection(),
        ]),
        onCancel: _close,
        onSave: () => unawaited(_save()),
      ),
      if (_saveError case final String error)
        Semantics(
          liveRegion: true,
          child: Text(
            error,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.statusDanger,
            ),
          ),
        ),
    ];
    final double gap = usesDesktopPointerUi(context) ? 16 : 32;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int i = 0; i < children.length; i++) ...<Widget>[
          if (i > 0) SizedBox(height: gap),
          children[i],
        ],
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.canAddSection,
    required this.canSave,
    required this.canCancel,
    required this.saving,
    required this.onAddSection,
    required this.onCancel,
    required this.onSave,
  });

  final bool canAddSection;
  final bool canSave;
  final bool canCancel;
  final bool saving;
  final VoidCallback onAddSection;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool touch = !usesDesktopPointerUi(context);
    final FluxerButtonSize size = touch
        ? FluxerButtonSize.regular
        : FluxerButtonSize.compact;
    final Widget addSection = FluxerButton.secondary(
      label: l10n.selfAssignableRolesAddSection,
      icon: PhosphorIconsBold.plus,
      size: size,
      fitContent: !touch,
      onPressed: canAddSection ? onAddSection : null,
    );
    final Widget cancel = FluxerButton.secondary(
      label: l10n.cancel,
      size: size,
      fitContent: !touch,
      onPressed: canCancel ? onCancel : null,
    );
    final Widget save = FluxerButton.primary(
      label: l10n.uiSaveChanges,
      size: size,
      fitContent: !touch,
      isLoading: saving,
      onPressed: canSave ? onSave : null,
    );
    if (touch) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          addSection,
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: cancel),
              const SizedBox(width: 8),
              Expanded(child: save),
            ],
          ),
        ],
      );
    }
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        addSection,
        Wrap(spacing: 8, runSpacing: 8, children: <Widget>[cancel, save]),
      ],
    );
  }
}
