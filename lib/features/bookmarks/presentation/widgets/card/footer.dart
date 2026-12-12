import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/utils/saved_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarkFooter extends StatelessWidget {
  const BookmarkFooter({
    required this.item,
    required this.inset,
    this.top = _kTopPadding,
    super.key,
  });

  final BookmarkItem item;
  final double inset;
  final double top;

  static const double _kFontSize = 12;
  static const double _kLineHeight = 16;
  static const double _kIconSize = 12;
  static const double _kIconGap = 4;
  static const double _kColumnGap = 12;
  static const double _kRowGap = 4;
  static const double _kTopPadding = 4;
  static const double _kEndPadding = 12;

  static bool hasContent(FluxerLocalizations l10n, BookmarkItem item) =>
      (item.name?.isNotEmpty ?? false) ||
      bookmarkSavedLine(l10n, item) != null ||
      !item.available ||
      (item.editedSinceSaved ?? false);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      fontSize: _kFontSize,
      height: _kLineHeight / _kFontSize,
      fontWeight: FontWeight.w400,
      color: colors.textPrimaryMuted,
    );
    final String? label = item.name;
    final String? savedLine = bookmarkSavedLine(l10n, item);
    final bool edited = item.editedSinceSaved ?? false;
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: inset,
        end: _kEndPadding,
        top: top,
      ),
      child: Wrap(
        spacing: _kColumnGap,
        runSpacing: _kRowGap,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          if (label != null && label.isNotEmpty)
            Semantics(
              label: l10n.bookmarksLabel(label),
              excludeSemantics: true,
              child: _FooterEntry(
                icon: PhosphorIconsFill.tag,
                iconColor: colors.textPrimaryMuted,
                text: label,
                style: style.copyWith(fontWeight: FontWeight.w500),
                ellipsize: true,
              ),
            ),
          if (savedLine != null) Text(savedLine, style: style),
          if (!item.available)
            _FooterEntry(
              icon: PhosphorIconsFill.warningCircle,
              iconColor: colors.statusWarning,
              text: l10n.bookmarksNoLongerAvailable,
              style: style,
            ),
          if (edited)
            _FooterEntry(
              icon: PhosphorIconsFill.pencilSimple,
              iconColor: colors.textPrimaryMuted,
              text: l10n.bookmarksEditedAfterSave,
              style: style,
            ),
        ],
      ),
    );
  }
}

class _FooterEntry extends StatelessWidget {
  const _FooterEntry({
    required this.icon,
    required this.iconColor,
    required this.text,
    required this.style,
    this.ellipsize = false,
  });

  final IconData icon;
  final Color iconColor;
  final String text;
  final TextStyle style;
  final bool ellipsize;

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(
      text,
      style: style,
      maxLines: ellipsize ? 1 : null,
      overflow: ellipsize ? TextOverflow.ellipsis : null,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ExcludeSemantics(
          child: Icon(icon, size: BookmarkFooter._kIconSize, color: iconColor),
        ),
        const SizedBox(width: BookmarkFooter._kIconGap),
        Flexible(child: label),
      ],
    );
  }
}
