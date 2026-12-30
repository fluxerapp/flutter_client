import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showShareEndedModal(BuildContext context) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerModal.show<void>(
    context,
    useRootNavigator: true,
    centered: true,
    title: l10n.voiceShareEndedTitle,
    builder: (BuildContext context, _) => Text(
      l10n.voiceShareEndedDescription,
      style: context.textStyles.bodySmall.copyWith(height: 1.4),
    ),
    actionsBuilder: (void Function([void]) pop) => <Widget>[
      FluxerButton.primary(label: l10n.okay, onPressed: () => pop()),
    ],
  );
}
