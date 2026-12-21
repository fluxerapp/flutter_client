import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_sheet/row.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountSheetList extends ConsumerStatefulWidget {
  const AccountSheetList({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  ConsumerState<AccountSheetList> createState() => _AccountSheetListState();
}

class _AccountSheetListState extends ConsumerState<AccountSheetList> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(accountSessionsProvider)?.preconnect();
      }
    });
  }

  void _select(AccountEntry entry) {
    final BuildContext context = this.context;
    unawaited(openAccountEntry(context, ref, entry));
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final List<AccountEntry> entries = ref.watch(accountEntriesProvider);
    return ReorderableListView.builder(
      shrinkWrap: true,
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      proxyDecorator: (Widget child, _, _) =>
          Material(type: MaterialType.transparency, child: child),
      itemCount: entries.length,
      onReorderItem: (int from, int to) =>
          moveAccountEntry(ref, entries[from], to - from),
      itemBuilder: (BuildContext context, int index) => AccountSheetRow(
        key: ValueKey<String>(entries[index].account.userId),
        entry: entries[index],
        index: index,
        onSelect: () => _select(entries[index]),
      ),
    );
  }
}
