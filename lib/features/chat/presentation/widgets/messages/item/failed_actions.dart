import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_action_bar.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MessageFailedActions extends StatelessWidget {
  const MessageFailedActions({
    super.key,
    required this.onRetry,
    required this.onDeleteFailed,
  });

  final VoidCallback? onRetry;
  final VoidCallback? onDeleteFailed;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return MessageActionBar(
      children: <Widget>[
        MessageActionBarButton(
          label: l10n.retry,
          onTap: onRetry,
          child: const PhosphorIcon(PhosphorIconsFill.arrowsClockwise),
        ),
        MessageActionBarButton(
          label: l10n.chatMessageDeleteFailed,
          danger: true,
          onTap: onDeleteFailed,
          child: const PhosphorIcon(PhosphorIconsFill.trash),
        ),
      ],
    );
  }
}
