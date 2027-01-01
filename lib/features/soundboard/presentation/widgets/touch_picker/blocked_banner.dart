import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/utils/send_block_label.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundBlockedBanner extends StatelessWidget {
  static const double _kRadius = 14;
  static const double _kIconSize = 20;
  static const double _kGap = 10;
  static const EdgeInsets _kPadding = EdgeInsets.all(12);

  const SoundBlockedBanner({required this.block, super.key});

  final SoundSendBlock block;

  @override
  Widget build(BuildContext context) {
    final FluxerColorTheme colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: _kPadding,
        decoration: BoxDecoration(
          color: FluxerBottomSheet.cardColorOf(context),
          borderRadius: BorderRadius.circular(_kRadius),
        ),
        child: Row(
          spacing: _kGap,
          children: <Widget>[
            PhosphorIcon(
              switch (block) {
                SoundSendBlock.permission => PhosphorIconsFill.lockSimple,
                SoundSendBlock.voice => PhosphorIconsFill.speakerSlash,
              },
              size: _kIconSize,
              color: colors.statusWarning,
            ),
            Expanded(
              child: Text(
                soundSendBlockLabel(FluxerLocalizations.of(context), block)!,
                style: context.textStyles.bodySmall.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
