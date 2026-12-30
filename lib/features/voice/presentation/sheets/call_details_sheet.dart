import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/call_details.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showCallDetailsSheet(BuildContext context) =>
    FluxerBottomSheet.show<void>(
      context,
      useRootNavigator: true,
      title: FluxerLocalizations.of(context).voiceDetailsOpen,
      builder: (_, _) => const VoiceCallDetails(),
    );
