import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/failure_callout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/ping_sparkline.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_connection_provider.dart';
import 'package:fluxer_app/features/voice/providers/rtc_regions_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/direct_status.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class CallConnectionCard extends ConsumerWidget {
  const CallConnectionCard({
    required this.display,
    required this.color,
    required this.failureAction,
    super.key,
  });

  static const double _kMinHeight = 100;

  final ConnectionDisplay display;
  final Color color;
  final Widget failureAction;

  String? _note(FluxerLocalizations l10n, WidgetRef ref) {
    final EngineDirect? direct = ref.watch(directConnectionProvider);
    if (display.isLive &&
        direct != null &&
        direct.mode != EngineDirectMode.hosted) {
      return directStatusLabel(l10n, direct);
    }
    final String? id = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine?.region),
    );
    if (id == null) {
      return null;
    }
    return ref
            .watch(voiceRtcRegionsProvider)
            .value
            ?.where((RtcRegionResponse region) => region.id == id)
            .firstOrNull
            ?.name ??
        id;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return CallDetailsCard(
      title: l10n.voiceDetailsConnection,
      note: _note(l10n, ref),
      children: <Widget>[
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          child: FluxerFadeSwitcher(
            value: display.isFailed,
            child: display.isFailed
                ? CallFailureCallout(
                    advice: connectFailureAdvice(l10n, display.failure),
                    action: failureAction,
                  )
                : _Readings(
                    stats: display.isLive
                        ? ref.watch(voiceConnectionStatsProvider)
                        : const VoiceConnectionStats(),
                    display: display,
                    color: color,
                  ),
          ),
        ),
      ],
    );
  }
}

class _Readings extends StatelessWidget {
  const _Readings({
    required this.stats,
    required this.display,
    required this.color,
  });

  static const double _kPingWidth = 84;
  static const double _kPingSize = 24;
  static const double _kLabelSize = 12;
  static const int _kJitterWarning = 30;
  static const String _kUnknown = '…';

  final VoiceConnectionStats stats;
  final ConnectionDisplay display;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final int? ping = display.isLive
        ? display.quality?.pingMs ?? stats.currentLatencyMs
        : null;
    final double? loss = display.isLive
        ? display.quality?.lossPercent ?? stats.quality?.packetLoss
        : null;
    final int? jitter = stats.quality?.jitterMs;
    final int? average = stats.averageLatencyMs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s2,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: layout.s3,
          children: <Widget>[
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: _kPingWidth),
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    FluxerFadeSwitcher(
                      value: (ping == null, display.quality?.level),
                      child: Text(
                        ping == null
                            ? _kUnknown
                            : l10n.voiceConnectionLatencyMs(ping),
                        style: context.textStyles.bodyMedium.copyWith(
                          fontSize: _kPingSize,
                          height: 28 / _kPingSize,
                          fontWeight: FontWeight.w700,
                          color: ping == null ? colors.textTertiary : color,
                          fontFeatures: const <FontFeature>[
                            FontFeature.tabularFigures(),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      l10n.voiceConnectionPingLabel,
                      style: context.textStyles.timestamp.copyWith(
                        fontSize: _kLabelSize,
                        height: 16 / _kLabelSize,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: CallPingSparkline(
                history: stats.latencyHistory,
                color: color,
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.only(top: layout.s2),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: colors.backgroundModifierAccent),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: layout.s3,
            children: <Widget>[
              for (final Widget stat in <Widget>[
                _Stat(
                  label: l10n.voiceDetailsAverage,
                  value: average == null
                      ? null
                      : l10n.voiceConnectionLatencyMs(average),
                ),
                _Stat(
                  label: l10n.voiceStatsPacketLoss,
                  value: loss == null ? null : formatLossPercent(l10n, loss),
                  warning: display.quality?.isLossy ?? false ? color : null,
                ),
                _Stat(
                  label: l10n.voiceConnectionJitterLabel,
                  value: jitter == null
                      ? null
                      : l10n.voiceConnectionLatencyMs(jitter),
                  warning: (jitter ?? 0) >= _kJitterWarning ? color : null,
                ),
              ])
                Expanded(child: stat),
            ],
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.warning});

  static const double _kLabelSize = 11;
  static const double _kValueSize = 14;

  final String label;
  final String? value;
  final Color? warning;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String? value = this.value;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.smallText.copyWith(
              fontSize: _kLabelSize,
              height: 16 / _kLabelSize,
              fontWeight: FontWeight.w400,
              color: colors.textSecondary,
            ),
          ),
          Text(
            value ?? _Readings._kUnknown,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.bodyMedium.copyWith(
              fontSize: _kValueSize,
              height: 20 / _kValueSize,
              fontWeight: FontWeight.w600,
              color: value == null
                  ? colors.textTertiary
                  : warning ?? colors.textPrimary,
              fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
