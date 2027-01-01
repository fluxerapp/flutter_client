import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/glyph.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class SoundSettingsRow extends StatelessWidget {
  static const double _kMinHeight = 48;
  static const double _kTouchMinHeight = 60;
  static const double _kListRadius = 8;
  static const double _kTouchListRadius = 16;
  static const double _kTouchGlyphBox = 40;
  static const double _kTouchGlyphRadius = 12;
  static const double _kTouchIndent = 64;
  static const double _kGap = 12;
  static const double _kActionGap = 4;
  static const double _kGlyphWidth = 24;
  static const double _kGlyphSize = 20;
  static const EdgeInsets _kPadding = EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 6,
  );

  const SoundSettingsRow({
    required this.sound,
    required this.onPreview,
    this.onEdit,
    this.onDelete,
    this.trailing,
    super.key,
  });

  final SoundboardSound sound;
  final VoidCallback onPreview;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final Widget? trailing;

  static BoxDecoration listDecorationOf(BuildContext context) =>
      usesDesktopPointerUi(context)
      ? BoxDecoration(
          border: Border.all(color: context.colors.backgroundModifierAccent),
          borderRadius: BorderRadius.circular(_kListRadius),
        )
      : BoxDecoration(
          color: FluxerBottomSheet.cardColorOf(context),
          borderRadius: BorderRadius.circular(_kTouchListRadius),
        );

  static Widget dividerOf(BuildContext context) => Divider(
    height: 1,
    indent: usesDesktopPointerUi(context) ? 0 : _kTouchIndent,
    color: context.colors.backgroundModifierAccent,
  );

  @override
  Widget build(BuildContext context) => usesDesktopPointerUi(context)
      ? _buildDesktop(context)
      : _buildTouch(context);

  Widget _buildDesktop(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      child: Padding(
        padding: _kPadding,
        child: Row(
          spacing: _kGap,
          children: <Widget>[
            _RowButton(
              icon: PhosphorIconsFill.speakerHigh,
              tooltip: l10n.soundboardPreview,
              label: l10n.soundboardPreviewSound(sound.name),
              onTap: onPreview,
            ),
            SizedBox(
              width: _kGlyphWidth,
              child: sound.hasEmoji
                  ? Center(
                      child: SoundGlyph(
                        emojiId: sound.emojiId,
                        emojiName: sound.emojiName,
                        size: _kGlyphSize,
                        imageSize: _kGlyphWidth,
                      ),
                    )
                  : null,
            ),
            Expanded(child: MergeSemantics(child: _buildText(context))),
            ?_buildActions(l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildTouch(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kTouchMinHeight),
      child: Row(
        children: <Widget>[
          Expanded(
            child: FluxerTappable(
              onTap: () {
                FluxerHaptics.light();
                onPreview();
              },
              semanticHint: l10n.soundboardPreview,
              builder: (BuildContext context, Set<WidgetState> states) =>
                  Padding(
                    padding: _kPadding,
                    child: Row(
                      spacing: _kGap,
                      children: <Widget>[
                        Container(
                          width: _kTouchGlyphBox,
                          height: _kTouchGlyphBox,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: context.colors.backgroundModifierHover,
                            borderRadius: BorderRadius.circular(
                              _kTouchGlyphRadius,
                            ),
                          ),
                          child: SoundGlyph(
                            emojiId: sound.emojiId,
                            emojiName: sound.emojiName,
                            size: _kGlyphWidth,
                          ),
                        ),
                        Expanded(child: _buildText(context)),
                      ],
                    ),
                  ),
            ),
          ),
          if (_buildActions(l10n) case final Widget actions)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: actions,
            ),
        ],
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    final String? addedBy = sound.userName;
    final String? meta = !sound.available
        ? l10n.soundboardOverSlots
        : addedBy == null
        ? null
        : l10n.soundboardAddedBy(addedBy);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          sound.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.bodyMedium.copyWith(
            fontSize: 15,
            height: 22 / 15,
            fontWeight: FontWeight.w500,
            color: colors.textPrimary,
          ),
        ),
        if (meta != null)
          Text(
            meta,
            maxLines: usesDesktopPointerUi(context) ? 1 : 2,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 13,
              height: 20 / 13,
              color: colors.textPrimaryMuted,
            ),
          ),
      ],
    );
  }

  Widget? _buildActions(FluxerLocalizations l10n) {
    if (onEdit == null && onDelete == null && trailing == null) {
      return null;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _kActionGap,
      children: <Widget>[
        ?trailing,
        if (onEdit case final VoidCallback edit)
          _RowButton(
            icon: PhosphorIconsRegular.pencilSimple,
            tooltip: l10n.connectionEdit,
            label: l10n.soundboardEditSoundLabel(sound.name),
            onTap: edit,
          ),
        if (onDelete case final VoidCallback delete)
          _RowButton(
            icon: PhosphorIconsRegular.trash,
            tooltip: l10n.delete,
            label: l10n.soundboardDeleteSoundLabel(sound.name),
            onTap: delete,
          ),
      ],
    );
  }
}

class _RowButton extends StatelessWidget {
  static const double _kSize = 32;
  static const double _kTouchSize = 44;
  static const double _kIconSize = 18;
  static const double _kTouchIconSize = 20;
  static const double _kRadius = 6;

  const _RowButton({
    required this.icon,
    required this.tooltip,
    required this.label,
    required this.onTap,
  });

  final PhosphorIconData icon;
  final String tooltip;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool desktop = usesDesktopPointerUi(context);
    final double size = desktop ? _kSize : _kTouchSize;
    return FluxerTooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: FluxerTappable(
        onTap: onTap,
        semanticLabel: label,
        focusRingRadius: BorderRadius.circular(_kRadius),
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hovered ? context.colors.backgroundModifierHover : null,
              borderRadius: BorderRadius.circular(_kRadius),
            ),
            child: PhosphorIcon(
              icon,
              size: desktop ? _kIconSize : _kTouchIconSize,
              color: hovered
                  ? context.colors.textPrimary
                  : context.colors.textTertiary,
            ),
          );
        },
      ),
    );
  }
}
