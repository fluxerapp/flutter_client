import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/requests.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRequestsButton extends ConsumerWidget {
  const VoiceStageRequestsButton({
    required this.channel,
    required this.mobile,
    super.key,
  });

  final Channel channel;
  final bool mobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int raised = ref.watch(
      stageAudienceViewProvider(channel.id).select(stageRaisedHandCount),
    );
    final bool open =
        ref.watch(stageOpenPanelProvider(channel.id)) ==
        StagePanelKind.requests;
    final String label = mobile
        ? l10n.stageRequestsToSpeak
        : open
        ? l10n.stageHideRequests
        : l10n.stageShowRequests;
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        VoiceStageHeaderButton(
          icon: PhosphorIconsFill.handPalm,
          label: label,
          semanticLabel: raised > 0
              ? l10n.stageA11yHeadingCount(l10n.stageRequestsToSpeak, raised)
              : l10n.stageRequestsToSpeak,
          mobile: mobile,
          selected: open,
          expanded: mobile ? null : open,
          onPressed: () {
            if (mobile) {
              unawaited(showVoiceStageRequestsSheet(context, channel: channel));
              return;
            }
            ref
                .read(stagePanelsProvider.notifier)
                .toggle(channel.id, StagePanelKind.requests);
          },
        ),
        if (raised > 0)
          PositionedDirectional(
            top: 0,
            end: 0,
            child: IgnorePointer(
              child: FractionalTranslation(
                translation: const Offset(0.4, -0.3),
                child: FluxerBadge.count(
                  count: raised,
                  cutoutColor: VoiceStageSurface.kCanvas,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
