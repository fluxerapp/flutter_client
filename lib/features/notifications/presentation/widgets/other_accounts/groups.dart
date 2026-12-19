import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/group.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_list.dart';
import 'package:fluxer_app/material_ui.dart';

typedef OtherAccountOpener = void Function(AccountEntry entry, String? path);

class OtherAccountsGroups extends ConsumerStatefulWidget {
  const OtherAccountsGroups({
    required this.entries,
    required this.onOpen,
    super.key,
  });

  final List<AccountEntry> entries;
  final OtherAccountOpener onOpen;

  @override
  ConsumerState<OtherAccountsGroups> createState() =>
      _OtherAccountsGroupsState();
}

class _OtherAccountsGroupsState extends ConsumerState<OtherAccountsGroups> {
  static const double _kGap = 4;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(
          ref.read(accountSessionsProvider)?.wakeAccounts(<String>[
            for (final AccountEntry entry in widget.entries)
              entry.account.userId,
          ]),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, AccountInboxActivity> activity = ref.watch(
      otherAccountsInboxProvider,
    );
    final OtherAccountsInbox inbox = ref.read(
      otherAccountsInboxProvider.notifier,
    );
    final bool showsInstance = accountsSpanSeveralInstances(
      ref.watch(switcherAccountsProvider),
    );
    return FluxerRovingFocusList(
      child: DefaultTextStyle(
        style: context.textStyles.bodyMedium,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _kGap,
          children: <Widget>[
            for (final (int index, AccountEntry entry)
                in widget.entries.indexed)
              DecoratedBox(
                key: ValueKey<String>(entry.account.userId),
                decoration: BoxDecoration(
                  border: index == 0
                      ? null
                      : Border(
                          top: BorderSide(
                            color: context.colors.backgroundModifierAccent,
                          ),
                        ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 8 : 9),
                  child: OtherAccountGroup(
                    entry: entry,
                    activity: activity[entry.account.userId],
                    showsInstance: showsInstance,
                    onOpen: (String? path) => widget.onOpen(entry, path),
                    onMarkRead: (AccountInboxChannel channel) =>
                        inbox.markRead(entry.account.userId, channel),
                    onRetryMentions: () =>
                        inbox.retryMentions(entry.account.userId),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
