import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceParticipantStatusIcons extends StatelessWidget {
  const VoiceParticipantStatusIcons({
    required this.selfVideo,
    required this.showMic,
    required this.micDanger,
    required this.showDeaf,
    required this.deafDanger,
    required this.selfStream,
    this.hasPriority = false,
    this.desktop = false,
    super.key,
  });

  final bool desktop;
  final bool selfVideo;
  final bool showMic;
  final bool micDanger;
  final bool showDeaf;
  final bool deafDanger;
  final bool selfStream;
  final bool hasPriority;

  Widget _buildDesktop(BuildContext context) {
    final Color muted = context.colors.textPrimaryMuted;
    const Color guildAction = Color(0xFFEF4444);
    final List<Widget> icons = <Widget>[
      if (hasPriority)
        PhosphorIcon(
          PhosphorIconsFill.megaphoneSimple,
          size: 16,
          color: context.colors.textPrimary,
        ),
      if (selfVideo)
        PhosphorIcon(PhosphorIconsFill.videoCamera, size: 16, color: muted),
      if (showMic)
        PhosphorIcon(
          PhosphorIconsFill.microphoneSlash,
          size: 16,
          color: micDanger ? guildAction : muted,
        ),
      if (showDeaf)
        PhosphorIcon(
          FluxerIconsFill.headphonesSlash,
          size: 16,
          color: deafDanger ? guildAction : muted,
        ),
      if (selfStream) const FluxerLiveBadge(),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < icons.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: 4),
          icons[i],
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (desktop) {
      return _buildDesktop(context);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (hasPriority)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: PhosphorIcon(
              PhosphorIconsFill.megaphoneSimple,
              size: 14,
              color: context.colors.textPrimary,
            ),
          ),
        if (selfVideo)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: PhosphorIcon(
              PhosphorIconsFill.videoCamera,
              size: 14,
              color: context.colors.textSecondary,
            ),
          ),
        if (showMic)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: PhosphorIcon(
              PhosphorIconsFill.microphoneSlash,
              size: 14,
              color: micDanger
                  ? context.colors.statusDanger
                  : context.colors.textSecondary,
            ),
          ),
        if (showDeaf)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: PhosphorIcon(
              FluxerIconsFill.headphonesSlash,
              size: 14,
              color: deafDanger
                  ? context.colors.statusDanger
                  : context.colors.textSecondary,
            ),
          ),
        if (selfStream) const FluxerLiveBadge(),
      ],
    );
  }
}
