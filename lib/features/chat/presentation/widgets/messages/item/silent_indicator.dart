import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MessageSilentIndicator extends ConsumerWidget {
  const MessageSilentIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String message = FluxerLocalizations.of(context).chatMessageSilent;
    return Semantics(
      button: true,
      label: message,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => ref
            .read(toastProvider.notifier)
            .show(FluxerToast(message: message)),
        child: Tooltip(
          message: message,
          child: ExcludeSemantics(
            child: PhosphorIcon(
              PhosphorIconsFill.bellSlash,
              size: 14,
              color: context.textStyles.timestamp.color,
            ),
          ),
        ),
      ),
    );
  }
}
