import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/effect.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/glyph.dart';
import 'package:fluxer_app/features/soundboard/providers/effects_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundboardTileEffect extends ConsumerWidget {
  static const double kInset = 12;
  static const double _kSize = 40;
  static const double _kRadius = 12;
  static const double _kGlyphSize = 24;
  static const double _kImageSize = 28;
  static const double _kScaleFrom = 0.85;
  static const Duration _kDuration = Duration(milliseconds: 160);
  static const Color _kSurface = Color(0xC7000000);

  const SoundboardTileEffect({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SoundEffect? effect = ref.watch(
      soundEffectsProvider.select(
        (Map<String, SoundEffect> effects) => effects[userId],
      ),
    );
    if (effect == null) {
      return const SizedBox.shrink();
    }
    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : _kDuration,
        curve: Curves.easeOut,
        builder: (BuildContext context, double shown, Widget? child) => Opacity(
          opacity: shown,
          child: Transform.scale(
            scale: _kScaleFrom + (1 - _kScaleFrom) * shown,
            child: child,
          ),
        ),
        child: Container(
          width: _kSize,
          height: _kSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _kSurface,
            borderRadius: BorderRadius.circular(_kRadius),
          ),
          child: SoundGlyph(
            key: ValueKey<int>(effect.token),
            emojiId: effect.emoji?.id,
            emojiName: effect.emoji?.name,
            animated: effect.emoji?.animated ?? false,
            size: _kGlyphSize,
            imageSize: _kImageSize,
            fallbackColor: context.colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
