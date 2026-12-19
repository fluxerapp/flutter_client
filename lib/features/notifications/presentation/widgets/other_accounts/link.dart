import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/notification_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/sheet.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/summary.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class OtherAccountsInboxLink extends ConsumerWidget {
  const OtherAccountsInboxLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<AccountEntry> entries = ref.watch(
      otherAccountsWithActivityProvider,
    );
    if (entries.isEmpty) {
      return const SizedBox.shrink();
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundHeaderSecondary),
        ),
      ),
      child: OtherAccountsSummary(
        entries: entries,
        horizontalPadding: kNotificationRowHorizontalPadding,
        semanticHint: FluxerLocalizations.of(context).inboxOtherAccountsShow,
        onTap: () => unawaited(OtherAccountsInboxSheet.show(context)),
        trailing: PhosphorIcon(
          Directionality.of(context) == TextDirection.rtl
              ? PhosphorIconsBold.caretLeft
              : PhosphorIconsBold.caretRight,
          size: 16,
          color: context.colors.textPrimaryMuted,
        ),
      ),
    );
  }
}
