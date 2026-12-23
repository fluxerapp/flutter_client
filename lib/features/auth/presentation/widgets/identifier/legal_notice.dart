import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/legal_links.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierLegalNotice extends ConsumerWidget {
  const IdentifierLegalNotice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final InstanceConfigSnapshot instance = ref.watch(
      authInstanceLegalSnapshotProvider,
    );
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimary,
      height: 20 / 14,
    );
    if (instance.termsUrl == null && instance.privacyUrl == null) {
      return Text(strings.signUpBuiltInRulesNotice, style: style);
    }
    return InstanceLegalAgreementText(
      message: strings.signUpLegalNotice,
      textAlign: TextAlign.start,
      forSignIn: true,
      baseStyle: style,
      linkStyle: style.copyWith(
        color: context.colors.textLink,
        decoration: TextDecoration.underline,
        decorationColor: context.colors.textLink,
      ),
    );
  }
}
