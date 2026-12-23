import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AgeBlockedNotice extends ConsumerWidget {
  const AgeBlockedNotice({required this.accountRemoved, super.key});

  final bool accountRemoved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      authInstanceRuntimeConfigProvider.select((config) => config.productName),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(
          title: strings.ageBlockedHeading(productName),
          description: accountRemoved
              ? strings.ageBlockedAccountDeletedDescription
              : strings.ageBlockedDescription,
        ),
        Center(
          child: FluxerTextButton(
            label: strings.ageBlockedSignInExisting,
            onPressed: ref
                .read(loginViewModelProvider.notifier)
                .dismissAgeNotice,
          ),
        ),
      ],
    );
  }
}
