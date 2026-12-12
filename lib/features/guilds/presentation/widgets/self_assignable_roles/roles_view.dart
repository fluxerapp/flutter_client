import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/self_assignable_role_colors.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/providers/guild/composer_access_provider.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/empty_state.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/grouped_role_row.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/profile_card.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_toggle.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/sections_editor.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/verification_notice.dart';
import 'package:fluxer_app/features/guilds/providers/own_role_edits_provider.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_role_editor_provider.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

enum SelfAssignableRolesViewVariant { page, sheet }

class SelfAssignableRolesView extends ConsumerStatefulWidget {
  const SelfAssignableRolesView({
    required this.guildId,
    this.variant = SelfAssignableRolesViewVariant.page,
    this.scrollController,
    super.key,
  });

  static const double kWideBreakpoint = 800;
  static const double kPageMaxWidth = 720;
  static const double kWidePageMaxWidth = 1088;

  final String guildId;
  final SelfAssignableRolesViewVariant variant;
  final ScrollController? scrollController;

  @override
  ConsumerState<SelfAssignableRolesView> createState() =>
      _SelfAssignableRolesViewState();
}

class _SelfAssignableRolesViewState
    extends ConsumerState<SelfAssignableRolesView> {
  static const double _kPagePaddingX = 20;
  static const double _kPagePaddingY = 24;
  static const double _kGap = 24;

  bool? _editingStartsWithNewSection;
  bool _takingOpenRequest = false;

  bool get _editing => _editingStartsWithNewSection != null;

  @override
  void initState() {
    super.initState();
    if (ref
        .read(selfAssignableRoleEditorProvider)
        .drafts
        .containsKey(widget.guildId)) {
      _editingStartsWithNewSection = false;
    }
  }

  void _startEditing({required bool startWithNewSection}) {
    setState(() => _editingStartsWithNewSection = startWithNewSection);
  }

  void _stopEditing() {
    setState(() => _editingStartsWithNewSection = null);
  }

  void _consumeOpenRequest(bool canEdit) {
    final bool requested = ref.watch(
      selfAssignableRoleEditorProvider.select(
        (SelfAssignableRoleEditorStore store) =>
            store.openRequests.contains(widget.guildId),
      ),
    );
    if (!requested || _takingOpenRequest) {
      return;
    }
    _takingOpenRequest = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _takingOpenRequest = false;
      if (!mounted) {
        return;
      }
      final bool taken = ref
          .read(selfAssignableRoleEditorProvider.notifier)
          .takeOpenRequest(widget.guildId);
      if (taken && canEdit && !_editing) {
        _startEditing(startWithNewSection: false);
      }
    });
  }

  GuildComposerAccess _verification() {
    final GuildComposerAccess? message = ref
        .watch(guildMemberComposerAccessProvider(widget.guildId))
        .value;
    if (message?.reason == GuildComposerBlockReason.timedOut) {
      return message!;
    }
    return ref
            .watch(guildVerificationLevelAccessProvider(widget.guildId))
            .value ??
        GuildComposerAccess.allowed;
  }

  @override
  Widget build(BuildContext context) {
    final SelfAssignableRolesState? state = ref.watch(
      selfAssignableRolesProvider(widget.guildId),
    );
    if (state == null) {
      return const SizedBox.shrink();
    }
    _consumeOpenRequest(state.canEdit);
    if (_editing && !state.canEdit) {
      _editingStartsWithNewSection = null;
    }
    final GuildComposerAccess verification = _verification();
    final List<Widget> roles = _buildRolesColumn(context, state, verification);
    final double gap = usesDesktopPointerUi(context) ? 16 : _kGap;
    if (widget.variant == SelfAssignableRolesViewVariant.sheet) {
      return ListView(
        controller: widget.scrollController,
        padding: FluxerBottomSheet.scrollViewPadding(
          context,
          padding: EdgeInsets.fromLTRB(
            context.layout.pageGutter,
            8,
            context.layout.pageGutter,
            16,
          ),
        ),
        children: _spaced(roles, gap),
      );
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= SelfAssignableRolesView.kWideBreakpoint) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: SelfAssignableRolesView.kWidePageMaxWidth,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: ListView(
                      controller: widget.scrollController,
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        _kPagePaddingX,
                        _kPagePaddingY,
                        _kGap / 2,
                        _kPagePaddingY,
                      ),
                      children: _spaced(roles, gap),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      _kGap / 2,
                      _kPagePaddingY,
                      _kPagePaddingX,
                      _kPagePaddingY,
                    ),
                    child: SelfAssignableRolesProfileCard(
                      guildId: widget.guildId,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        final bool touch = !usesDesktopPointerUi(context);
        return ListView(
          controller: widget.scrollController,
          padding: EdgeInsets.symmetric(
            horizontal:
                (touch ? context.layout.pageGutter : _kPagePaddingX) +
                ((constraints.maxWidth -
                            SelfAssignableRolesView.kPageMaxWidth) /
                        2)
                    .clamp(0, double.infinity),
            vertical: touch ? context.layout.pageGutter : _kPagePaddingY,
          ),
          children: _spaced(roles, gap),
        );
      },
    );
  }

  List<Widget> _spaced(List<Widget> children, double gap) => <Widget>[
    for (int i = 0; i < children.length; i++) ...<Widget>[
      if (i > 0) SizedBox(height: gap),
      children[i],
    ],
  ];

  List<Widget> _buildRolesColumn(
    BuildContext context,
    SelfAssignableRolesState state,
    GuildComposerAccess verification,
  ) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<ResolvedSelfAssignableRoleSection> sections =
        state.shownSections;
    final bool showIntro = !_editing && sections.isNotEmpty;
    final bool showEditButton = state.canEdit && !_editing;
    return <Widget>[
      if (showIntro || showEditButton)
        _Intro(
          showText: showIntro,
          editButton: !showEditButton
              ? null
              : usesDesktopPointerUi(context)
              ? FluxerTooltip(
                  message: l10n.selfAssignableRolesEditSections,
                  excludeFromSemantics: true,
                  child: FluxerButton.secondary(
                    icon: PhosphorIconsFill.pencilSimple,
                    size: FluxerButtonSize.compact,
                    isSquare: true,
                    semanticLabel: l10n.selfAssignableRolesEditSections,
                    onPressed: () => _startEditing(startWithNewSection: false),
                  ),
                )
              : FluxerButton.secondary(
                  label: l10n.selfAssignableRolesEditSections,
                  icon: PhosphorIconsFill.pencilSimple,
                  size: FluxerButtonSize.compact,
                  fitContent: true,
                  onPressed: () => _startEditing(startWithNewSection: false),
                ),
        ),
      if (!_editing && sections.isNotEmpty && !verification.canAccess)
        SelfAssignableRolesVerificationNotice(access: verification),
      if (_editing)
        SelfAssignableRoleSectionsEditor(
          guildId: widget.guildId,
          startWithNewSection: _editingStartsWithNewSection ?? false,
          onClose: _stopEditing,
        )
      else if (sections.isEmpty)
        SelfAssignableRolesEmptyState(
          message: state.canEdit
              ? l10n.selfAssignableRolesNoSectionsForEditors
              : l10n.selfAssignableRolesNoRolesToPick,
          action: state.canEdit
              ? FluxerButton.primary(
                  label: l10n.selfAssignableRolesAddSection,
                  icon: PhosphorIconsBold.plus,
                  size: FluxerButtonSize.compact,
                  fitContent: true,
                  onPressed: () => _startEditing(startWithNewSection: true),
                )
              : null,
        )
      else
        for (final ResolvedSelfAssignableRoleSection entry in sections)
          _SectionCard(
            key: ValueKey<String>(entry.section.id),
            guildId: widget.guildId,
            state: state,
            entry: entry,
            canAccess: verification.canAccess,
          ),
    ];
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.showText, required this.editButton});

  final bool showText;
  final Widget? editButton;

  @override
  Widget build(BuildContext context) {
    final Widget? editButton = this.editButton;
    final Widget? text = showText
        ? Text(
            FluxerLocalizations.of(context).selfAssignableRolesIntro,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 14,
              height: 20 / 14,
              color: SelfAssignableRoleColors.of(context).meta,
            ),
          )
        : null;
    if (!usesDesktopPointerUi(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ?text,
          if (text != null && editButton != null) const SizedBox(height: 12),
          ?editButton,
        ],
      );
    }
    return Row(
      children: <Widget>[
        Expanded(child: text ?? const SizedBox.shrink()),
        if (editButton != null) ...<Widget>[
          const SizedBox(width: 12),
          editButton,
        ],
      ],
    );
  }
}

class SelfAssignableRoleSectionCard extends StatelessWidget {
  const SelfAssignableRoleSectionCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: SelfAssignableRoleColors.of(context).card,
        borderRadius: context.layout.radiusXl,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (int i = 0; i < children.length; i++) ...<Widget>[
              if (i > 0) const SizedBox(height: 12),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

class SelfAssignableRoleSectionHint extends StatelessWidget {
  const SelfAssignableRoleSectionHint(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyles.bodySmall.copyWith(
        fontSize: 14,
        height: 20 / 14,
        color: SelfAssignableRoleColors.of(context).meta,
        fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
      ),
    );
  }
}

class _SectionCard extends ConsumerWidget {
  const _SectionCard({
    required this.guildId,
    required this.state,
    required this.entry,
    required this.canAccess,
    super.key,
  });

  static const int _kSplitAfter = 6;
  static const double _kSplitMinWidth = 448;
  static const double _kOptionGap = 8;
  static const double _kContentHintGap = 4;

  final String guildId;
  final SelfAssignableRolesState state;
  final ResolvedSelfAssignableRoleSection entry;
  final bool canAccess;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Map<String, bool> pending = ref.watch(ownRoleEditsProvider(guildId));
    final SelfAssignableRoleSection section = entry.section;
    final List<ResolvedSelfAssignableRole> roles = entry.roles;
    final int? maxRoles = section.maxRoles;
    final int? limit = maxRoles != null && maxRoles < roles.length
        ? maxRoles
        : null;
    final bool single = maxRoles == 1;
    final Set<String> confirmed = state.memberRoleIds;
    bool wants(String roleId) => pending[roleId] ?? confirmed.contains(roleId);
    String? pendingPick;
    if (single) {
      for (final SelfAssignableRole role in section.roles) {
        if (wants(role.id) && !confirmed.contains(role.id)) {
          pendingPick = role.id;
          break;
        }
      }
    }
    bool hasRole(String roleId) =>
        pendingPick == null ? wants(roleId) : roleId == pendingPick;
    final bool usable = canUseSelfAssignableRoleSection(
      section.requiredRoleIds,
      confirmed,
    );
    final List<String> sectionRoleIds = <String>[
      for (final SelfAssignableRole role in section.roles) role.id,
    ];
    bool canPick(MemberRole role) =>
        usable &&
        state.blockFor(role) == null &&
        evaluateSelfAssignableRolePick(
              sectionRoleIds: sectionRoleIds,
              maxRoles: maxRoles,
              roleId: role.id,
              hasRole: hasRole,
            )
            is SelfAssignableRolePickAllowed;
    void toggle(String roleId) {
      unawaited(HapticFeedback.selectionClick());
      final bool wanted = !hasRole(roleId);
      final OwnRoleEdits edits = ref.read(
        ownRoleEditsProvider(guildId).notifier,
      );
      void onError(Object error) => unawaited(
        showApiErrorFromRoot(ApiErrorAction.updateMemberRoles, error),
      );
      if (wanted && single) {
        for (final SelfAssignableRole other in section.roles) {
          if (other.id != roleId &&
              wants(other.id) &&
              !confirmed.contains(other.id)) {
            edits.submit(other.id, hasRole: false, onError: onError);
          }
        }
      }
      edits.submit(roleId, hasRole: wanted, onError: onError);
    }

    final List<Widget> hints = <Widget>[
      if (state.canEdit && section.requiredRoleIds.isNotEmpty)
        SelfAssignableRoleSectionHint(
          l10n.selfAssignableRolesLockedSectionHint,
        ),
      if (limit != null)
        SelfAssignableRoleSectionHint(
          limit == 1
              ? l10n.selfAssignableRolesPickOne
              : l10n.selfAssignableRolesPickUpTo(limit),
        ),
    ];
    final Widget? content = section.content.isEmpty
        ? null
        : MessageMarkdown(
            data: section.content,
            guildId: guildId,
            markdownContext: FluxerMarkdownContext.standardWithoutJumbo,
            baseStyle: context.textStyles.messageText.copyWith(
              fontSize: 15,
              height: 22 / 15,
              color: context.colors.textPrimary,
            ),
          );
    if (!usesDesktopPointerUi(context)) {
      return _GroupedSection(
        content: content,
        hints: <Widget>[
          if (roles.isEmpty)
            SelfAssignableRoleSectionHint(
              l10n.selfAssignableRolesEmptySectionHint,
            ),
          ...hints,
        ],
        rows: <Widget>[
          for (final ResolvedSelfAssignableRole role in roles)
            SelfAssignableGroupedRoleRow(
              key: ValueKey<String>(role.role.id),
              role: role.role,
              description: role.description,
              single: single,
              selected: hasRole(role.role.id),
              enabled: canAccess && canPick(role.role),
              onToggle: () => toggle(role.role.id),
            ),
        ],
      );
    }
    final SelfAssignableRoleToggleLayout layout =
        roles.any((ResolvedSelfAssignableRole r) => r.description.isNotEmpty)
        ? SelfAssignableRoleToggleLayout.card
        : SelfAssignableRoleToggleLayout.chip;
    final List<Widget> options = <Widget>[
      for (final ResolvedSelfAssignableRole role in roles)
        SelfAssignableRoleToggle(
          key: ValueKey<String>(role.role.id),
          role: role.role,
          description: role.description,
          layout: layout,
          single: single,
          selected: hasRole(role.role.id),
          enabled: canAccess && canPick(role.role),
          onToggle: () => toggle(role.role.id),
        ),
    ];
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: SelfAssignableRoleSectionCard(
        children: <Widget>[
          if (content != null && hints.isNotEmpty) ...<Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                content,
                const SizedBox(height: _kContentHintGap),
                hints.first,
              ],
            ),
            ...hints.skip(1),
          ] else ...<Widget>[?content, ...hints],
          if (roles.isEmpty)
            SelfAssignableRoleSectionHint(
              l10n.selfAssignableRolesEmptySectionHint,
            )
          else
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final bool split =
                    layout == SelfAssignableRoleToggleLayout.chip &&
                    roles.length > _kSplitAfter &&
                    constraints.maxWidth >= _kSplitMinWidth;
                if (!split) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _gapped(options),
                  );
                }
                final int rows = (options.length + 1) ~/ 2;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _gapped(options.sublist(0, rows)),
                      ),
                    ),
                    const SizedBox(width: _kOptionGap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _gapped(options.sublist(rows)),
                      ),
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  List<Widget> _gapped(List<Widget> children) => <Widget>[
    for (int i = 0; i < children.length; i++) ...<Widget>[
      if (i > 0) const SizedBox(height: _kOptionGap),
      children[i],
    ],
  ];
}

class _GroupedSection extends StatelessWidget {
  const _GroupedSection({
    required this.content,
    required this.hints,
    required this.rows,
  });

  final Widget? content;
  final List<Widget> hints;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final Widget? content = this.content;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (content != null)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                context.layout.s1,
                0,
                context.layout.s1,
                context.layout.s2,
              ),
              child: content,
            ),
          if (rows.isNotEmpty) FluxerMenuGroup(children: rows),
          for (final Widget hint in hints)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                context.layout.s1,
                context.layout.s2,
                context.layout.s1,
                0,
              ),
              child: hint,
            ),
        ],
      ),
    );
  }
}
