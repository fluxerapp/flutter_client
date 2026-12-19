import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/notifications_empty_state.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/groups.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class OtherAccountsInboxSheet extends ConsumerWidget {
  const OtherAccountsInboxSheet({
    required this.scrollController,
    required this.onClose,
    super.key,
  });

  static Future<void> show(BuildContext context) =>
      FluxerBottomSheet.showScrollable<void>(
        context,
        title: FluxerLocalizations.of(context).inboxOtherAccounts,
        useRootNavigator: true,
        builder:
            (
              BuildContext context,
              ScrollController scrollController,
              VoidCallback close,
            ) => OtherAccountsInboxSheet(
              scrollController: scrollController,
              onClose: close,
            ),
      );

  final ScrollController scrollController;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<AccountEntry> entries = ref.watch(
      otherAccountsWithActivityProvider,
    );
    if (entries.isEmpty) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      return NotificationsEmptyState(
        icon: PhosphorIconsBold.sparkle,
        title: l10n.notificationsNoUnreadTitle,
        body: l10n.inboxOtherAccountsEmpty,
      );
    }
    return SingleChildScrollView(
      controller: scrollController,
      padding: FluxerBottomSheet.scrollViewPadding(
        context,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      ),
      child: OtherAccountsGroups(
        entries: entries,
        onOpen: (AccountEntry entry, String? path) {
          unawaited(openAccountEntry(context, ref, entry, path: path));
          onClose();
        },
      ),
    );
  }
}
