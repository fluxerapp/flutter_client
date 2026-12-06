import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class UserProfileHoverActions extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool screenReaderActive = ref.watch(screenReaderActiveProvider);
    final String? trimmedNote = note?.trim();
    final bool hasNote = trimmedNote != null && trimmedNote.isNotEmpty;
    return ValueListenableBuilder<bool>(
      valueListenable: visible,
      builder: (BuildContext context, bool hovered, Widget? child) {
        final bool shown = hovered || screenReaderActive;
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
            excludeFromSemantics: true,
            child: _ActionIcon(
              icon: PhosphorIconsRegular.listPlus,
              semanticLabel: hasNote
                  ? l10n.userProfileEditNoteLabel
                  : l10n.userMenuAddNote,
              semanticValue: hasNote ? trimmedNote : null,
              onTap: onNoteTap,
            ),
          ),
          FluxerTooltip(
            message: l10n.userProfileCopyUserId,
            maxWidth: FluxerTooltipMaxWidth.none,
            excludeFromSemantics: true,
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
    this.semanticValue,
  });

  final IconData icon;
  final String semanticLabel;
  final String? semanticValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      semanticValue: semanticValue,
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
