import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class UserProfileHoverActions extends StatelessWidget {
  const UserProfileHoverActions({
    required this.visible,
    required this.userId,
    required this.note,
    required this.onNoteTap,
    super.key,
  });

  final ValueListenable<bool> visible;
  final String userId;
  final String? note;
  final VoidCallback onNoteTap;

  static const double _kIconSize = 20;
  static const double _kIconTopPadding = 4;
  static const double _kNoteTooltipWidth = 208;
  static const Duration _kFade = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? trimmedNote = note?.trim();
    final bool hasNote = trimmedNote != null && trimmedNote.isNotEmpty;
    return ValueListenableBuilder<bool>(
      valueListenable: visible,
      builder: (BuildContext context, bool shown, Widget? child) {
        return IgnorePointer(
          ignoring: !shown,
          child: AnimatedOpacity(
            opacity: shown ? 1 : 0,
            duration: _kFade,
            curve: Curves.easeInOut,
            child: child,
          ),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          FluxerTooltip(
            message: hasNote ? null : l10n.userMenuAddNote,
            richMessage: hasNote
                ? ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: _kNoteTooltipWidth,
                    ),
                    child: Text(trimmedNote, textAlign: TextAlign.center),
                  )
                : null,
            maxWidth: FluxerTooltipMaxWidth.none,
            child: _ActionIcon(
              icon: PhosphorIconsRegular.listPlus,
              semanticLabel: hasNote
                  ? l10n.userProfileEditNoteLabel
                  : l10n.userMenuAddNote,
              onTap: onNoteTap,
            ),
          ),
          FluxerTooltip(
            message: l10n.userProfileCopyUserId,
            maxWidth: FluxerTooltipMaxWidth.none,
            child: _ActionIcon(
              icon: PhosphorIconsBold.snowflake,
              semanticLabel: l10n.userProfileCopyUserId,
              onTap: () => copyToClipboard(context: context, value: userId),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) => Padding(
        padding: const EdgeInsets.only(
          top: UserProfileHoverActions._kIconTopPadding,
        ),
        child: PhosphorIcon(
          icon,
          size: UserProfileHoverActions._kIconSize,
          color: context.colors.textPrimaryMuted,
        ),
      ),
    );
  }
}
