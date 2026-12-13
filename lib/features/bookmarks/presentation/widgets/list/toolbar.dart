import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarksToolbar extends StatelessWidget {
  const BookmarksToolbar({
    required this.controller,
    required this.mobile,
    required this.page,
    required this.scrolled,
    required this.onlyWithFiles,
    required this.onQueryChanged,
    required this.onToggleFiles,
    this.maxWidth,
    super.key,
  });

  final TextEditingController controller;
  final bool mobile;
  final bool page;
  final bool scrolled;
  final bool onlyWithFiles;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onToggleFiles;
  final double? maxWidth;

  static const double _kTopPadding = 12;
  static const double _kPageTopPadding = 16;
  static const double _kBottomPadding = 8;
  static const double _kDesktopSidePadding = 12;
  static const double _kMobileSidePadding = 16;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final double side = mobile ? _kMobileSidePadding : _kDesktopSidePadding;
    final double? maxWidth = this.maxWidth;
    final Widget inner = PickerSearchInput.inline(
      controller: controller,
      hintText: l10n.bookmarksSearchPlaceholder,
      onChanged: onQueryChanged,
      trailingAddon: PickerSearchAddonButton(
        icon: PhosphorIconsBold.paperclip,
        label: l10n.bookmarksOnlyWithFiles,
        active: onlyWithFiles,
        pressed: onlyWithFiles,
        onPressed: (Rect _) => onToggleFiles(),
      ),
    );
    return AnimatedContainer(
      duration: context.motion.fast,
      padding: EdgeInsets.fromLTRB(
        side,
        page ? _kPageTopPadding : _kTopPadding,
        side,
        _kBottomPadding,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: scrolled
                ? colors.backgroundModifierAccent
                : colors.backgroundModifierAccent.withValues(alpha: 0),
          ),
        ),
      ),
      child: maxWidth == null
          ? inner
          : Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: inner,
              ),
            ),
    );
  }
}
