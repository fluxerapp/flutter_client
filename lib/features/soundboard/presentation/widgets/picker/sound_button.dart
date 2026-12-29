import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/cooldown_sweep.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/glyph.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundButton extends ConsumerWidget {
  static const double kFontSize = 13;
  static const double _kRadius = 6;
  static const double _kGlyphSize = 16;
  static const double _kImageSize = 18;
  static const double _kGlyphGap = 6;
  static const double _kSelectedOutline = 2;
  static const EdgeInsetsDirectional _kPadding = EdgeInsetsDirectional.only(
    start: 8,
    end: 32,
  );

  const SoundButton({
    required this.entry,
    required this.selected,
    required this.onHover,
    required this.onSend,
    required this.onPreview,
    super.key,
  });

  final SoundPickerEntry entry;
  final bool selected;
  final VoidCallback onHover;
  final VoidCallback onSend;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SoundboardSound sound = entry.sound;
    final Widget button = FluxerTappable(
      onTap: onSend,
      enabled: entry.sendable,
      semanticLabel: sound.name,
      semanticHint: entry.sendable
          ? l10n.soundboardPlayHint
          : entry.coolingDown
          ? null
          : l10n.soundboardUnavailable,
      excludeChildSemantics: true,
      focusRingRadius: BorderRadius.circular(_kRadius),
      builder: (BuildContext context, Set<WidgetState> states) =>
          _buildFace(context, ref),
    );
    return MouseRegion(
      onEnter: (_) => onHover(),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (entry.sendable || entry.coolingDown)
            button
          else
            FluxerTooltip(
              message: l10n.soundboardUnavailable,
              excludeFromSemantics: true,
              child: button,
            ),
          PositionedDirectional(
            top: 0,
            bottom: 0,
            end: 4,
            child: Center(
              child: _PreviewButton(
                label: l10n.soundboardPreviewSound(sound.name),
                tooltip: l10n.soundboardPreview,
                onTap: onPreview,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFace(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final BorderRadius radius = BorderRadius.circular(_kRadius);
    final SoundCooldown? cooldown = entry.coolingDown
        ? ref.watch(activeSoundCooldownProvider)
        : null;
    return ClipRRect(
      borderRadius: radius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected && entry.sendable
              ? colors.backgroundModifierAccent
              : colors.backgroundModifierHover,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            if (cooldown != null)
              SoundCooldownSweep(
                cooldown: cooldown,
                color: colors.backgroundModifierAccent,
              ),
            if (selected && !entry.sendable)
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(
                    color: colors.backgroundModifierAccent,
                    width: _kSelectedOutline,
                  ),
                ),
              ),
            Padding(
              padding: _kPadding,
              child: Row(
                spacing: _kGlyphGap,
                children: <Widget>[
                  SoundGlyph(
                    emojiId: entry.sound.emojiId,
                    emojiName: entry.sound.emojiName,
                    size: _kGlyphSize,
                    imageSize: _kImageSize,
                  ),
                  Expanded(
                    child: Text(
                      entry.sound.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: kFontSize,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewButton extends StatelessWidget {
  static const double _kSize = 24;
  static const double _kIconSize = 14;
  static const double _kRadius = 4;

  const _PreviewButton({
    required this.label,
    required this.tooltip,
    required this.onTap,
  });

  final String label;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FluxerTooltip(
    message: tooltip,
    excludeFromSemantics: true,
    child: FluxerTappable(
      onTap: onTap,
      semanticLabel: label,
      focusRingRadius: BorderRadius.circular(_kRadius),
      builder: (BuildContext context, Set<WidgetState> states) =>
          SizedBox.square(
            dimension: _kSize,
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsFill.speakerHigh,
                size: _kIconSize,
                color: states.contains(WidgetState.hovered)
                    ? context.colors.textPrimary
                    : context.colors.textTertiary,
              ),
            ),
          ),
    ),
  );
}
