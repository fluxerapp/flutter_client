import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/groups.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/summary.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_scroller.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class OtherAccountsInboxSection extends ConsumerStatefulWidget {
  const OtherAccountsInboxSection({
    required this.maxHeight,
    this.onClose,
    super.key,
  });

  final double maxHeight;
  final VoidCallback? onClose;

  @override
  ConsumerState<OtherAccountsInboxSection> createState() =>
      _OtherAccountsInboxSectionState();
}

class _OtherAccountsInboxSectionState
    extends ConsumerState<OtherAccountsInboxSection> {
  late bool _collapsed = ref
      .read(localSettingsStoreProvider)
      .read(LocalSettingKeys.otherAccountsInboxCollapsed);

  void _toggle() {
    setState(() => _collapsed = !_collapsed);
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.otherAccountsInboxCollapsed, _collapsed);
  }

  void _open(AccountEntry entry, String? path) {
    unawaited(openAccountEntry(context, ref, entry, path: path));
    widget.onClose?.call();
  }

  double _caretTurns(BuildContext context) {
    if (!_collapsed) {
      return 0;
    }
    return Directionality.of(context) == TextDirection.rtl ? 0.25 : -0.25;
  }

  @override
  Widget build(BuildContext context) {
    final List<AccountEntry> entries = ref.watch(
      otherAccountsWithActivityProvider,
    );
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.inboxOtherAccounts,
      child: Container(
        constraints: BoxConstraints(maxHeight: math.max(0, widget.maxHeight)),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: context.colors.backgroundModifierAccent),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            OtherAccountsSummary(
              entries: entries,
              expanded: !_collapsed,
              semanticHint: _collapsed
                  ? l10n.inboxOtherAccountsShow
                  : l10n.inboxOtherAccountsHide,
              onTap: _toggle,
              trailing: AnimatedRotation(
                turns: _caretTurns(context),
                duration: context.motion.normal,
                curve: Curves.ease,
                child: PhosphorIcon(
                  PhosphorIconsBold.caretDown,
                  size: 16,
                  color: context.colors.textPrimaryMuted,
                ),
              ),
            ),
            if (!_collapsed)
              Flexible(
                child: FluxerScroller(
                  child: SingleChildScrollView(
                    primary: true,
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    child: OtherAccountsGroups(entries: entries, onOpen: _open),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
