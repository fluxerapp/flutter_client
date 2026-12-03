import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/body.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const double _kMinHeight = 192;
const double _kMaxHeightFraction = 0.7;

Future<void> showVoiceStageRequestsSheet(
  BuildContext context, {
  required Channel channel,
}) {
  return FluxerBottomSheet.show<void>(
    context,
    title: FluxerLocalizations.of(context).stageRequestsToSpeak,
    useRootNavigator: true,
    builder: (BuildContext sheetContext, VoidCallback close) => ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: _kMinHeight,
        maxHeight: MediaQuery.sizeOf(sheetContext).height * _kMaxHeightFraction,
      ),
      child: VoiceStageRequestsBody(
        channel: channel,
        touch: true,
        shrinkWrap: true,
      ),
    ),
  );
}
