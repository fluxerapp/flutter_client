import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/everyone_switch.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/request_row.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/requests.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;

class VoiceStageRequestsBody extends ConsumerWidget {
  const VoiceStageRequestsBody({
    required this.channel,
    this.touch = false,
    this.shrinkWrap = false,
    super.key,
  });

  final Channel channel;
  final bool touch;
  final bool shrinkWrap;

  static const double _kSectionSize = 14;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<StageAudienceRow> rows = stageRequestRows(
      ref.watch(stageAudienceListProvider(channel.id)),
    );
    final TextStyle sectionStyle = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textSecondary,
      fontSize: _kSectionSize,
      fontWeight: FontWeight.w600,
      height: 18 / _kSectionSize,
    );
    final bool canEditEveryone = ref.watch(
      stagePermissionsProvider(
        channel.id,
      ).select((StagePermissions p) => p.canEditRequestAccess),
    );
    final int leading = canEditEveryone ? 2 : 1;
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      padding: EdgeInsets.fromLTRB(
        context.layout.s2,
        0,
        context.layout.s2,
        context.layout.s4,
      ),
      itemCount: leading + (rows.isEmpty ? 1 : rows.length),
      findChildIndexCallback: (Key key) {
        if (key is! ValueKey<String>) {
          return null;
        }
        final int index = rows.indexWhere(
          (StageAudienceRow row) => row.connectionId == key.value,
        );
        return index < 0 ? null : leading + index;
      },
      itemBuilder: (BuildContext context, int index) {
        if (canEditEveryone && index == 0) {
          return VoiceStageEveryoneSwitch(channel: channel);
        }
        if (index == leading - 1) {
          return Padding(
            padding: EdgeInsets.fromLTRB(
              context.layout.s2,
              context.layout.s4,
              context.layout.s2,
              context.layout.s2,
            ),
            child: Semantics(
              header: true,
              label: l10n.stageA11yHeadingCount(
                l10n.stageRequestsToSpeak,
                rows.length,
              ),
              excludeSemantics: true,
              child: Row(
                spacing: context.layout.s1_5,
                children: <Widget>[
                  Text(l10n.stageRequestsToSpeak, style: sectionStyle),
                  Text(
                    NumberFormat.decimalPattern(
                      l10n.localeName,
                    ).format(rows.length),
                    style: sectionStyle.copyWith(
                      color: context.colors.textTertiary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        if (rows.isEmpty) {
          return const VoiceStageRequestsEmptyState();
        }
        final StageAudienceRow row = rows[index - leading];
        return VoiceStageRequestRow(
          key: ValueKey<String>(row.connectionId),
          guildId: channel.guildId,
          channelId: channel.id,
          row: row,
          touch: touch,
        );
      },
    );
  }
}
