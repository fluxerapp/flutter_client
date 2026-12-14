import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/providers/guild/composer_access_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/editor_role_row.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/grouped_role_row.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/role_toggle.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/touch_role_row.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/members/data/guild_member_role_repository.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/presentation/widgets/role_checkbox_item.dart';
import 'package:fluxer_app/features/members/providers/guild_member_role_repository_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/test_l10n.dart';

const String _guildId = '100';

class _FakeRoleRepository implements GuildMemberRoleRepository {
  final List<(String, bool)> calls = <(String, bool)>[];

  @override
  Future<void> setOwnRole({
    required String guildId,
    required String roleId,
    required bool hasRole,
  }) async {
    calls.add((roleId, hasRole));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

SelfAssignableRolesState _state({
  required List<SelfAssignableRoleSection> sections,
  bool canEdit = false,
  Set<String> memberRoleIds = const <String>{},
}) {
  const List<MemberRole> roles = <MemberRole>[
    MemberRole(id: _guildId, name: '@everyone', color: 0),
    MemberRole(id: '201', name: 'Red', color: 0xFFFF0000, position: 1),
    MemberRole(id: '202', name: 'Blue', color: 0xFF0000FF, position: 2),
    MemberRole(id: '203', name: 'Green', color: 0xFF00FF00, position: 3),
  ];
  return SelfAssignableRolesState(
    guild: Guild(
      id: _guildId,
      name: 'Guild',
      features: const <String>[GuildFeatures.selfAssignableRolesEnabled],
      selfAssignableRoleSections: sections,
    ),
    rolesById: <String, MemberRole>{
      for (final MemberRole role in roles) role.id: role,
    },
    memberRoleIds: memberRoleIds,
    canManage: canEdit,
    canEdit: canEdit,
    isOwner: canEdit,
    permissions: 0,
    roleOverwrites: const <RoleOverwriteAllow>[],
  );
}

Widget _app(
  SelfAssignableRolesState state, {
  GuildMemberRoleRepository? repository,
  bool touch = false,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [
      inputModalityOverride(touch: touch),
      selfAssignableRolesProvider.overrideWith((ref, guildId) => state),
      currentUserIdProvider.overrideWithValue(null),
      currentUserMemberIdentityProvider.overrideWith(
        (ref, guildId) => Stream<CurrentUserMemberIdentity?>.value(null),
      ),
      guildMemberComposerAccessProvider.overrideWith(
        (ref, guildId) =>
            Future<GuildComposerAccess>.value(GuildComposerAccess.allowed),
      ),
      guildVerificationLevelAccessProvider.overrideWith(
        (ref, guildId) =>
            Future<GuildComposerAccess>.value(GuildComposerAccess.allowed),
      ),
      if (repository != null)
        guildMemberRoleRepositoryProvider.overrideWithValue(repository),
    ],
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: const Scaffold(body: SelfAssignableRolesView(guildId: _guildId)),
    ),
  );
}

void main() {
  const SelfAssignableRoleSection pickOne = SelfAssignableRoleSection(
    id: 's1',
    roles: <SelfAssignableRole>[
      SelfAssignableRole(id: '201'),
      SelfAssignableRole(id: '202'),
    ],
    maxRoles: 1,
  );

  testWidgets('members see their roles and can pick one', (
    WidgetTester tester,
  ) async {
    final _FakeRoleRepository repository = _FakeRoleRepository();
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne]),
        repository: repository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(testL10n.selfAssignableRolesIntro), findsOneWidget);
    expect(find.text(testL10n.selfAssignableRolesPickOne), findsOneWidget);
    expect(find.byType(SelfAssignableRoleToggle), findsNWidgets(2));
    expect(find.byIcon(PhosphorIconsFill.pencilSimple), findsNothing);

    await tester.tap(find.text('Blue'));
    await tester.pumpAndSettle();

    expect(repository.calls, <(String, bool)>[('202', true)]);
    final SelfAssignableRoleToggle blue = tester.widget(
      find.byWidgetPredicate(
        (Widget w) => w is SelfAssignableRoleToggle && w.role.id == '202',
      ),
    );
    expect(blue.selected, isTrue);
  });

  testWidgets('touch shows each section as a grouped list', (
    WidgetTester tester,
  ) async {
    final _FakeRoleRepository repository = _FakeRoleRepository();
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne]),
        repository: repository,
        touch: true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FluxerMenuGroup), findsOneWidget);
    expect(find.byType(SelfAssignableGroupedRoleRow), findsNWidgets(2));
    expect(find.byType(SelfAssignableRoleToggle), findsNothing);
    expect(find.text(testL10n.selfAssignableRolesPickOne), findsOneWidget);

    await tester.tap(find.text('Red'));
    await tester.pumpAndSettle();

    expect(repository.calls, <(String, bool)>[('201', true)]);
  });

  testWidgets('touch rows announce as radio choices', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        _state(
          sections: <SelfAssignableRoleSection>[pickOne],
          memberRoleIds: <String>{'202'},
        ),
        touch: true,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(find.bySemanticsLabel('Blue')),
      isSemantics(
        label: 'Blue',
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('touch editor rows offer reorder and remove actions', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne], canEdit: true),
        touch: true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.selfAssignableRolesEditSections));
    await tester.pumpAndSettle();

    List<String> actionsOf(Finder finder) => <String>[
      for (final int id
          in tester
                  .getSemantics(finder)
                  .getSemanticsData()
                  .customSemanticsActionIds ??
              const <int>[])
        CustomSemanticsAction.getAction(id)!.label!,
    ];
    expect(
      actionsOf(find.bySemanticsLabel('Red')),
      contains(testL10n.selfAssignableRolesRemoveRoleFromSection('Red')),
    );
    expect(
      actionsOf(find.byType(SelfAssignableTouchRoleRow).first),
      isNotEmpty,
    );
    expect(
      find.bySemanticsLabel(testL10n.selfAssignableRolesSectionOptions(1)),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('touch editor adds roles from the picker sheet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne], canEdit: true),
        touch: true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.selfAssignableRolesEditSections));
    await tester.pumpAndSettle();
    expect(find.byType(SelfAssignableTouchRoleRow), findsNWidgets(2));

    await tester.tap(
      find.bySemanticsLabel(testL10n.selfAssignableRolesAddRoleToSection(1)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(MemberRoleCheckboxItem), findsNWidgets(3));

    await tester.tap(find.text('Green'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();

    expect(find.byType(MemberRoleCheckboxItem), findsNothing);
    expect(find.byType(SelfAssignableTouchRoleRow), findsNWidgets(3));
  });

  testWidgets('touch editor sets the role limit from a sheet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne], canEdit: true),
        touch: true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.selfAssignableRolesEditSections));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.selfAssignableRolesRoleLimitOne), findsOne);

    await tester.tap(find.text(testL10n.selfAssignableRolesRoleLimitLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.selfAssignableRolesRoleLimitAny));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.selfAssignableRolesRoleLimitAny), findsOne);
    expect(find.text(testL10n.selfAssignableRolesRoleLimitOne), findsNothing);
  });

  testWidgets('desktop editor adds roles from the picker menu', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne], canEdit: true),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(PhosphorIconsFill.pencilSimple));
    await tester.pumpAndSettle();
    expect(find.byType(SelfAssignableEditorRoleRow), findsNWidgets(2));

    await tester.tap(
      find.bySemanticsLabel(testL10n.selfAssignableRolesAddRoleToSection(1)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Green'));
    await tester.pumpAndSettle();

    expect(find.byType(SelfAssignableEditorRoleRow), findsNWidgets(3));
  });

  testWidgets('members without sections see the empty state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(_state(sections: const <SelfAssignableRoleSection>[])),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.selfAssignableRolesNoRolesToPick),
      findsOneWidget,
    );
    expect(find.text(testL10n.selfAssignableRolesAddSection), findsNothing);
  });

  testWidgets('managers open the section editor', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        _state(sections: <SelfAssignableRoleSection>[pickOne], canEdit: true),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(PhosphorIconsFill.pencilSimple));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.selfAssignableRolesSectionNumber(1)), findsOne);
    expect(find.text(testL10n.selfAssignableRolesRoleLimitOne), findsOne);
    expect(find.text(testL10n.uiSaveChanges), findsOne);
    expect(find.text(testL10n.selfAssignableRolesIntro), findsNothing);

    await tester.tap(find.text(testL10n.cancel));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.selfAssignableRolesIntro), findsOne);
  });
}
