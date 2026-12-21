part of 'guild_sidebar.dart';

class _GuildPageSidebarTile extends StatelessWidget {
  const _GuildPageSidebarTile({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (usesDesktopPointerUi(context)) {
      return _buildDesktop(context, l10n);
    }
    final Color textColor = isSelected
        ? context.colors.textPrimary
        : context.colors.textTertiaryMuted;
    return FluxerSelectableRow(
      isSelected: isSelected,
      selectedColor: context.colors.backgroundModifierSelected,
      borderRadius: context.layout.radiusLg,
      margin: EdgeInsets.symmetric(horizontal: context.layout.s2, vertical: 1),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      semanticLabel: navigationItemSemanticLabel(l10n: l10n, name: label),
      onTap: onTap,
      child: Row(
        children: <Widget>[
          PhosphorIcon(icon, size: 20, color: textColor),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: context.textStyles.channelName.copyWith(
                color: textColor,
                fontWeight: FontWeight.w500,
                height: 20 / 16,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktop(BuildContext context, FluxerLocalizations l10n) {
    final Color idle = _desktopSidebarRowTextColor(
      context,
      selected: isSelected,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: FluxerSelectableRow(
        isSelected: isSelected,
        selectedColor: context.colors.surfaceInteractiveSelectedBg,
        borderRadius: context.layout.radiusMd,
        desktopSidebar: true,
        semanticLabel: navigationItemSemanticLabel(l10n: l10n, name: label),
        onTap: onTap,
        childBuilder: (BuildContext context, Set<WidgetState> states) {
          final Color textColor = _desktopSidebarRowTextColor(
            context,
            hovered: states.contains(WidgetState.hovered),
            selected: isSelected,
          );
          return Row(
            children: <Widget>[
              PhosphorIcon(icon, size: 20, color: idle),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: context.textStyles.channelName.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w500,
                    height: 20 / 16,
                  ),
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
