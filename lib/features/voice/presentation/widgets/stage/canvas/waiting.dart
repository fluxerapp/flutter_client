import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_prejoin.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/waiting_line.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/option_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageWaiting extends ConsumerWidget {
  const VoiceStageWaiting({
    required this.guildId,
    required this.channel,
    this.prejoin,
    super.key,
  });

  final String guildId;
  final Channel channel;
  final StageWaitingPrejoin? prejoin;

  static Color floorColor(BuildContext context) => fluxerCssColorMix(
    context.colors.brandPrimary,
    VoiceStageSurface.kCanvas,
    _kFloorMix,
  );

  static const double _kGlowMix = 0.3;
  static const double _kHazeMix = 0.12;
  static const double _kFloorMix = 0.07;
  static const double _kGlowWidth = 0.7;
  static const double _kGlowHeight = 0.6;
  static const double _kGlowCenterY = 0.38;
  static const double _kGlowStop = 0.72;
  static const double _kBoxWidth = 440;
  static const double _kNarrowWidth = 700;
  static const double _kTitleSize = 24;
  static const double _kTitleLine = 32;
  static const double _kNarrowTitleSize = 20;
  static const double _kNarrowTitleLine = 26;
  static const double _kSubtitleSize = 15;
  static const double _kSubtitleLine = 20;
  static const double _kPrejoinBottom = 80;
  static const double _kJoinHeight = 40;
  static const double _kJoinMinWidth = 128;
  static const double _kJoinFontSize = 15;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageWaitingPrejoin? prejoin = this.prejoin;
    final bool moderator =
        prejoin != null &&
        ref.watch(
          stagePermissionsProvider(channel.id).select((p) => p.canModerate),
        );
    final bool ended =
        prejoin != null && ref.watch(stageHasEndedProvider(channel.id));
    final bool disabled =
        prejoin == null || prejoin.locked || prejoin.submitting;
    final String subtitle = moderator
        ? l10n.stageWaitingModerator
        : prejoin != null && !ended
        ? l10n.stageJoinAndWait
        : !ended
        ? l10n.stageWaitingListener
        : '';
    const Color canvas = VoiceStageSurface.kCanvas;
    final Color glow = fluxerCssColorMix(
      context.colors.brandPrimary,
      canvas,
      _kGlowMix,
    );
    final Color haze = fluxerCssColorMix(
      context.colors.brandPrimaryLight,
      canvas,
      _kHazeMix,
    );
    final double bottomInset = prejoin == null
        ? context.layout.s6
        : _kPrejoinBottom + MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[haze, floorColor(context)],
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool narrow = constraints.maxWidth <= _kNarrowWidth;
          final double titleSize = narrow ? _kNarrowTitleSize : _kTitleSize;
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, _kGlowCenterY * 2 - 1),
                colors: <Color>[glow, glow.withValues(alpha: 0)],
                stops: const <double>[0, _kGlowStop],
                transform: const _VoiceStageEllipseTransform(
                  center: Alignment(0, _kGlowCenterY * 2 - 1),
                  widthFactor: _kGlowWidth,
                  heightFactor: _kGlowHeight,
                ),
              ),
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                context.layout.s4,
                context.layout.s6,
                context.layout.s4,
                bottomInset,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight:
                      (constraints.maxHeight - context.layout.s6 - bottomInset)
                          .clamp(0, double.infinity),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _kBoxWidth),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Semantics(
                          header: true,
                          child: Text(
                            ended ? l10n.stageEnded : l10n.stageWaitingTitle,
                            textAlign: TextAlign.center,
                            textWidthBasis: TextWidthBasis.longestLine,
                            style: context.textStyles.heading.copyWith(
                              color: context.colors.textPrimary,
                              fontSize: titleSize,
                              fontWeight: FontWeight.w700,
                              height:
                                  (narrow ? _kNarrowTitleLine : _kTitleLine) /
                                  titleSize,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: context.layout.s2),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              minHeight: _kSubtitleLine,
                            ),
                            child: Text(
                              subtitle,
                              textAlign: TextAlign.center,
                              style: context.textStyles.bodyMedium.copyWith(
                                color: context.colors.textSecondary,
                                fontSize: _kSubtitleSize,
                                height: _kSubtitleLine / _kSubtitleSize,
                              ),
                            ),
                          ),
                        ),
                        if (moderator)
                          Padding(
                            padding: EdgeInsets.only(top: context.layout.s6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: context.layout.s2,
                              children: <Widget>[
                                VoiceStageOptionRow(
                                  icon: PhosphorIconsFill.broadcast,
                                  title: l10n.stageStart,
                                  description: l10n.stageStartDescription,
                                  primary: true,
                                  waiting: true,
                                  onPressed: disabled
                                      ? null
                                      : () => unawaited(
                                          openStartStageDraft(
                                            context,
                                            ref,
                                            channel,
                                          ),
                                        ),
                                ),
                                VoiceStageOptionRow(
                                  icon: PhosphorIconsFill.microphone,
                                  title: l10n.stageJoinWithoutStarting,
                                  description:
                                      l10n.stageJoinWithoutStartingDescription,
                                  waiting: true,
                                  onPressed: disabled ? null : prejoin.onJoin,
                                ),
                              ],
                            ),
                          ),
                        if (!moderator && prejoin != null && !ended)
                          Padding(
                            padding: EdgeInsets.only(top: context.layout.s6),
                            child: Semantics(
                              label: l10n.stageJoinChannelLabel(channel.name),
                              button: true,
                              enabled: !disabled,
                              onTap: disabled ? null : prejoin.onJoin,
                              excludeSemantics: true,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  VoiceStageLiveButton(
                                    label: l10n.stageJoin,
                                    onPressed: disabled ? null : prejoin.onJoin,
                                    height: _kJoinHeight,
                                    minWidth: _kJoinMinWidth,
                                    horizontalPadding: context.layout.s6,
                                    radius: context.layout.radiusMd.topLeft.x,
                                    fontSize: _kJoinFontSize,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        Padding(
                          padding: EdgeInsets.only(
                            top: moderator
                                ? context.layout.s4
                                : context.layout.s6,
                          ),
                          child: VoiceStageWaitingLine(
                            guildId: guildId,
                            channelId: channel.id,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _VoiceStageEllipseTransform extends GradientTransform {
  const _VoiceStageEllipseTransform({
    required this.center,
    required this.widthFactor,
    required this.heightFactor,
  });

  final Alignment center;
  final double widthFactor;
  final double heightFactor;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final Offset origin = center.withinRect(bounds);
    final double radius = bounds.shortestSide / 2;
    return Matrix4.identity()
      ..translateByDouble(origin.dx, origin.dy, 0, 1)
      ..scaleByDouble(
        bounds.width * widthFactor / radius,
        bounds.height * heightFactor / radius,
        1,
        1,
      )
      ..translateByDouble(-origin.dx, -origin.dy, 0, 1);
  }
}
