import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/panel_header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/body.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/requests.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const double _kMinHeight = 192;
const double _kMaxHeightFraction = 0.7;

Future<void> showVoiceStageRequestsSheet(
  BuildContext context, {
  required Channel channel,
}) {
  return FluxerBottomSheet.show<void>(
    context,
    useRootNavigator: true,
    builder: (BuildContext sheetContext, VoidCallback close) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? _) =>
              VoiceStagePanelHeader(
                title: FluxerLocalizations.of(context).stageRequestsToSpeak,
                icon: PhosphorIconsFill.handPalm,
                count: ref.watch(
                  stageAudienceViewProvider(
                    channel.id,
                  ).select((list) => stageRequestRows(list).length),
                ),
                onClose: close,
              ),
        ),
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: _kMinHeight,
              maxHeight:
                  MediaQuery.sizeOf(sheetContext).height * _kMaxHeightFraction,
            ),
            child: VoiceStageRequestsBody(
              channel: channel,
              touch: true,
              shrinkWrap: true,
            ),
          ),
        ),
      ],
    ),
  );
}
