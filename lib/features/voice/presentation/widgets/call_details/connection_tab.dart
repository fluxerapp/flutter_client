import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/ping_graph.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/stats_grid.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/rtc_regions_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/diagnostics_report.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:intl/intl.dart';

class CallConnectionTab extends ConsumerWidget {
  const CallConnectionTab({super.key});

  static const double _kGap = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceConnectionStats stats = ref.watch(voiceConnectionStatsProvider);
    final EngineCallQuality? quality = stats.quality;
    final EngineVideoQuality? video = quality?.video;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        CallPingGraph(history: stats.latencyHistory),
        CallStatsGrid(
          isPending: ref.watch(
            voiceSessionProvider.select(
              (VoiceSessionState s) => s.isConnecting || s.isReconnecting,
            ),
          ),
          stats: <CallStat>[
            (
              label: l10n.voiceConnectionPingLabel,
              value: _milliseconds(l10n, stats.currentLatencyMs),
            ),
            (
              label: l10n.voiceStatsAveragePing,
              value: _milliseconds(l10n, stats.averageLatencyMs),
            ),
            (
              label: l10n.voiceStatsPacketLoss,
              value: _percent(context, l10n, quality?.packetLoss),
            ),
            (label: l10n.voiceStatsRegion, value: _region(ref)),
            if (quality != null) ...<CallStat>[
              (
                label: l10n.voiceStatsAudioDelay,
                value: _milliseconds(l10n, quality.audioDelayMs),
              ),
              (
                label: l10n.voiceStatsAudioDropouts,
                value: _percent(context, l10n, quality.audioDropouts),
              ),
            ],
            if (video != null) ...<CallStat>[
              (
                label: l10n.voiceStatsVideoFreezes,
                value: video.freezes.toString(),
              ),
              (
                label: l10n.voiceStatsVideoFramerate,
                value: switch (video.framerate) {
                  final double framerate => l10n.voiceStatsFramerate(
                    framerate.round(),
                  ),
                  null => null,
                },
              ),
            ],
            if (stats.encoders.camera case final EngineVideoEncoder encoder)
              (
                label: l10n.voiceConnectionCameraEncoderLabel,
                value: _encoder(l10n, encoder),
              ),
            if (stats.encoders.screen case final EngineVideoEncoder encoder)
              (
                label: l10n.voiceConnectionScreenEncoderLabel,
                value: _encoder(l10n, encoder),
              ),
          ],
        ),
        FluxerButton.secondary(
          label: l10n.voiceDiagnosticsCopy,
          size: FluxerButtonSize.compact,
          onPressedAsync: () => copyVoiceDiagnostics(context),
        ),
      ],
    );
  }

  String? _region(WidgetRef ref) {
    final String? id = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine?.region),
    );
    if (id == null) {
      return null;
    }
    final List<RtcRegionResponse> regions =
        ref.watch(voiceRtcRegionsProvider).value ?? const <RtcRegionResponse>[];
    return regions
            .where((RtcRegionResponse region) => region.id == id)
            .firstOrNull
            ?.name ??
        id;
  }

  String? _milliseconds(FluxerLocalizations l10n, int? value) =>
      value == null ? null : l10n.voiceConnectionLatencyMs(value);

  String? _percent(
    BuildContext context,
    FluxerLocalizations l10n,
    double? value,
  ) => value == null
      ? null
      : l10n.voiceStatsPercent(
          NumberFormat.decimalPatternDigits(
            locale: Localizations.localeOf(context).toLanguageTag(),
            decimalDigits: 1,
          ).format(value),
        );

  String _encoder(FluxerLocalizations l10n, EngineVideoEncoder encoder) =>
      encoder.hardware
      ? l10n.voiceConnectionEncoderHardware(encoder.codec.label)
      : l10n.voiceConnectionEncoderSoftware(encoder.codec.label);
}
