import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/cooldown_sweep.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/glyph.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundTile extends StatelessWidget {
  static const double _kRadius = 16;
  static const double _kGlyphSize = 32;
  static const double _kGlyphGap = 8;
  static const double _kTopInset = 14;
  static const double _kBottomInset = 8;
  static const double _kSideInset = 8;
  static const double _kFontSize = 13;
  static const double _kLineHeight = 1.25;
  static const int _kNameLines = 2;
  static const double _kBadgeSize = 14;
  static const double _kBadgeInset = 8;
  static const double _kBorder = 2;
  static const double _kPressedScale = 0.94;
  static const double _kBlockedOpacity = 0.4;
  static const double _kWaitingOpacity = 0.65;
  static const double _kSentOpacity = 0.28;
  static const double _kPopScale = 1.35;
  static const Duration _kPopDuration = Duration(milliseconds: 420);

  static double heightOf(BuildContext context) =>
      _kTopInset +
      _kBottomInset +
      _kGlyphSize +
      _kGlyphGap +
      MediaQuery.textScalerOf(context).scale(_kFontSize) *
          _kLineHeight *
          _kNameLines;

  const SoundTile({
    required this.entry,
    required this.previewing,
    required this.locked,
    required this.onTap,
    required this.onPreview,
    this.sent,
    super.key,
  });

  final SoundPickerEntry entry;
  final bool previewing;
  final bool locked;
  final SoundCooldown? sent;
  final VoidCallback onTap;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerTappable(
      onTap: onTap,
      onLongPress: onPreview,
      semanticLabel: entry.sound.name,
      semanticHint: entry.playable
          ? l10n.soundboardPlayHint
          : l10n.soundboardUnavailable,
      excludeChildSemantics: true,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        CustomSemanticsAction(label: l10n.soundboardPreview): onPreview,
      },
      focusRingRadius: BorderRadius.circular(_kRadius),
      builder: (BuildContext context, Set<WidgetState> states) => AnimatedScale(
        scale: states.contains(WidgetState.pressed) ? _kPressedScale : 1,
        duration: context.motion.fast,
        curve: context.motion.curve,
        child: _buildFace(context),
      ),
    );
  }

  Widget _buildFace(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    final BorderRadius radius = BorderRadius.circular(_kRadius);
    final SoundCooldown? sent = this.sent;
    final bool lit = previewing || sent != null;
    return AnimatedContainer(
      duration: context.motion.normal,
      curve: context.motion.curve,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: FluxerBottomSheet.cardColorOf(context),
        borderRadius: radius,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: colors.brandPrimaryLight.withValues(alpha: previewing ? 1 : 0),
          width: _kBorder,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (sent != null)
            SoundCooldownSweep(
              cooldown: sent,
              color: colors.brandPrimaryLight.withValues(alpha: _kSentOpacity),
            ),
          AnimatedOpacity(
            opacity: entry.sendable || lit
                ? 1
                : entry.playable
                ? _kWaitingOpacity
                : _kBlockedOpacity,
            duration: context.motion.normal,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                _kSideInset,
                _kTopInset,
                _kSideInset,
                _kBottomInset,
              ),
              child: Column(
                spacing: _kGlyphGap,
                children: <Widget>[
                  _pop(
                    context,
                    child: SoundGlyph(
                      emojiId: entry.sound.emojiId,
                      emojiName: entry.sound.emojiName,
                      size: _kGlyphSize,
                    ),
                  ),
                  Flexible(
                    child: Text(
                      entry.sound.name,
                      maxLines: _kNameLines,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: _kFontSize,
                        height: _kLineHeight,
                        fontWeight: FontWeight.w500,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (previewing || locked)
            PositionedDirectional(
              top: _kBadgeInset,
              end: _kBadgeInset,
              child: PhosphorIcon(
                previewing
                    ? PhosphorIconsFill.headphones
                    : PhosphorIconsBold.lockSimple,
                size: _kBadgeSize,
                color: previewing
                    ? colors.brandPrimaryLight
                    : colors.textTertiary,
              ),
            ),
        ],
      ),
    );
  }

  Widget _pop(BuildContext context, {required Widget child}) {
    final SoundCooldown? sent = this.sent;
    if (sent == null || MediaQuery.disableAnimationsOf(context)) {
      return child;
    }
    return TweenAnimationBuilder<double>(
      key: ObjectKey(sent),
      tween: Tween<double>(begin: _kPopScale, end: 1),
      duration: _kPopDuration,
      curve: Curves.elasticOut,
      builder: (BuildContext context, double scale, Widget? child) =>
          Transform.scale(scale: scale, child: child),
      child: child,
    );
  }
}
