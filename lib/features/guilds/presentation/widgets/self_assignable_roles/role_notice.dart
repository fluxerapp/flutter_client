import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_rules.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRoleNotice extends ConsumerWidget {
  const SelfAssignableRoleNotice({
    required this.guildId,
    required this.role,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String guildId;
  final MemberRole role;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SelfAssignableRolesState? state = ref.watch(
      selfAssignableRolesProvider(guildId),
    );
    if (state == null || !state.isRoleSelfAssignable(role.id)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRoleBlock? block = state.blockFor(role);
    return Padding(
      padding: padding,
      child: FluxerWarningAlert(
        variant: block == null
            ? FluxerAlertVariant.info
            : FluxerAlertVariant.warning,
        message: switch (block) {
          null => l10n.selfAssignableRolesRoleIsSelfAssignable,
          SelfAssignableRoleBlock.elevatedPermissions =>
            l10n.selfAssignableRolesRoleBlockedElevated,
          SelfAssignableRoleBlock.aboveModeratorRoles =>
            l10n.selfAssignableRolesRoleBlockedAboveModerators,
        },
      ),
    );
  }
}
