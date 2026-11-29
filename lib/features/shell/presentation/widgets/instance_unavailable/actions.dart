import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/offline_account_switcher_link.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class InstanceUnavailableActions extends ConsumerWidget {
  const InstanceUnavailableActions({required this.onRetry, super.key});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FluxerButton.primary(
          onPressedAsync: onRetry,
          label: l10n.gatewayReconnectTryAgain,
        ),
        SizedBox(height: context.layout.s3),
        FluxerButton.secondary(
          onPressed: () => unawaited(openOfflineInstanceEscape(context, ref)),
          label: l10n.profileTabMenuSwitchAccounts,
        ),
      ],
    );
  }
}
