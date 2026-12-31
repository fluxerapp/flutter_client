import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/action_button.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ConnectionFailureActions extends ConsumerWidget {
  const ConnectionFailureActions({required this.failure, super.key});

  static const double _kFontSize = 12;
  static const double _kRetryIconSize = 16;

  final VoiceConnectFailure? failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Row(
      spacing: context.layout.s2,
      children: <Widget>[
        Expanded(
          child: ExcludeSemantics(
            child: Text(
              connectFailureReason(l10n, failure),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.timestamp.copyWith(
                fontSize: _kFontSize,
                height: 16 / _kFontSize,
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ),
        ConnectionPanelActionButton(
          icon: const PhosphorIcon(
            PhosphorIconsBold.arrowClockwise,
            size: _kRetryIconSize,
          ),
          label: l10n.voiceConnectionRetry,
          text: l10n.voiceConnectionRetry,
          tone: PanelActionTone.brand,
          onPressed: (_) => unawaited(
            ref
                .read(voiceSessionProvider.notifier)
                .retryFailedVoiceConnection(),
          ),
        ),
      ],
    );
  }
}
