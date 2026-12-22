import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierPendingApprovalStep extends ConsumerWidget {
  const IdentifierPendingApprovalStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(title: strings.signInCreateAccountHeading),
        Semantics(
          liveRegion: true,
          child: Text(
            strings.registerPendingApproval,
            textAlign: TextAlign.center,
            style: context.textStyles.timestamp.copyWith(
              color: context.colors.textTertiary,
              height: 16 / 12,
            ),
          ),
        ),
        IdentifierQuietActions(
          children: [
            FluxerTextButton(
              label: strings.signInUseDifferentEmail,
              onPressed: ref
                  .read(loginViewModelProvider.notifier)
                  .backToIdentifierEmail,
            ),
          ],
        ),
      ],
    );
  }
}
