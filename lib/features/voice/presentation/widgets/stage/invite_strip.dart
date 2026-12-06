import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageInviteStrip extends ConsumerStatefulWidget {
  const VoiceStageInviteStrip({
    required this.guildId,
    required this.channelId,
    required this.mobile,
    super.key,
  });

  final String guildId;
  final String channelId;
  final bool mobile;

  @override
  ConsumerState<VoiceStageInviteStrip> createState() =>
      _VoiceStageInviteStripState();
}

class _VoiceStageInviteStripState extends ConsumerState<VoiceStageInviteStrip> {
  static const double _kIconSize = 20;
  static const double _kTextSize = 15;
  static const double _kAcceptHeight = 32;
  static const double _kAcceptFontSize = 13;
  static const Duration _kFadeIn = Duration(milliseconds: 140);

  bool _pending = false;

  Future<void> _respond(
    Future<bool> Function(StageCommands commands) action,
  ) async {
    setState(() => _pending = true);
    try {
      await action(StageCommands(ref));
    } finally {
      if (mounted) {
        setState(() => _pending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool mobile = widget.mobile;
    final VoidCallback? decline = _pending
        ? null
        : () => unawaited(
            _respond(
              (StageCommands c) =>
                  c.declineSpeakerInvite(widget.guildId, widget.channelId),
            ),
          );
    final VoidCallback? accept = _pending
        ? null
        : () => unawaited(
            _respond(
              (StageCommands c) =>
                  c.acceptSpeakerInvite(widget.guildId, widget.channelId),
            ),
          );
    final Widget icon = Icon(
      PhosphorIconsFill.microphoneStage,
      size: _kIconSize,
      color: context.colors.textSecondary,
    );
    final Widget text = Semantics(
      liveRegion: true,
      child: Text(
        l10n.stageInvitedNotice,
        maxLines: mobile ? null : 1,
        overflow: mobile ? null : TextOverflow.ellipsis,
        style: context.textStyles.bodyMedium.copyWith(
          color: context.colors.textPrimary,
          fontSize: _kTextSize,
          fontWeight: FontWeight.w500,
          height: 20 / _kTextSize,
        ),
      ),
    );
    final Widget declineButton = mobile
        ? FluxerButton.secondary(
            label: l10n.stageDeclineInvite,
            onPressed: decline,
          )
        : FluxerButton.secondary(
            label: l10n.stageDeclineInvite,
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressed: decline,
          );
    final double acceptHeight = mobile
        ? context.layout.touchTargetMin
        : _kAcceptHeight;
    final Widget acceptButton = SizedBox(
      height: acceptHeight,
      child: mobile
          ? VoiceStageLiveButton(
              label: l10n.stageAcceptInvite,
              onPressed: accept,
              height: acceptHeight,
              expand: true,
            )
          : VoiceStageLiveButton(
              label: l10n.stageAcceptInvite,
              onPressed: accept,
              height: acceptHeight,
              horizontalPadding: context.layout.s3,
              fontSize: _kAcceptFontSize,
            ),
    );
    final Widget content = mobile
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.layout.s2,
            children: <Widget>[
              Row(
                spacing: context.layout.s3,
                children: <Widget>[
                  icon,
                  Expanded(child: text),
                ],
              ),
              Row(
                spacing: context.layout.s2,
                children: <Widget>[
                  Expanded(child: declineButton),
                  Expanded(child: acceptButton),
                ],
              ),
            ],
          )
        : Row(
            spacing: context.layout.s3,
            children: <Widget>[
              icon,
              Expanded(child: text),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: context.layout.s2,
                children: <Widget>[declineButton, acceptButton],
              ),
            ],
          );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : _kFadeIn,
        curve: Curves.easeOut,
        builder: (BuildContext context, double opacity, Widget? child) =>
            Opacity(opacity: opacity, child: child),
        child: Container(
          padding: mobile
              ? EdgeInsets.symmetric(
                  horizontal: context.layout.s3,
                  vertical: context.layout.s2,
                )
              : EdgeInsetsDirectional.only(
                  start: context.layout.s3,
                  end: context.layout.s2,
                ),
          decoration: BoxDecoration(
            color: context.colors.backgroundTertiary,
            borderRadius: context.layout.radiusLg,
            border: Border.all(color: context.colors.backgroundModifierAccent),
          ),
          child: content,
        ),
      ),
    );
  }
}
