import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/avatar.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_item.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class AccountRailEntry extends StatelessWidget {
  const AccountRailEntry({
    required this.entry,
    required this.tone,
    required this.onTap,
    required this.onMenu,
    required this.onHint,
    this.focusNode,
    this.showsInstance = false,
    this.sharesInstance = false,
    super.key,
  });

  static const double kHeight = 48;

  final AccountEntry entry;
  final AccountRailTone tone;
  final VoidCallback onTap;
  final ValueChanged<Offset> onMenu;
  final void Function(BuildContext context, {required bool visible}) onHint;
  final FocusNode? focusNode;
  final bool showsInstance;
  final bool sharesInstance;

  Widget _edgeMark({
    required double width,
    required double height,
    required double radius,
    required Color color,
  }) => PositionedDirectional(
    start: 0,
    top: (kHeight - height) / 2,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadiusDirectional.horizontal(
          end: Radius.circular(radius),
        ),
      ),
    ),
  );

  void _openMenu(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      FluxerHaptics.medium();
      onMenu(box.localToGlobal(box.size.center(Offset.zero)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerRovingFocusItem(
      child: MouseRegion(
        onEnter: (_) => onHint(context, visible: true),
        onExit: (_) => onHint(context, visible: false),
        child: FluxerTappable(
          focusNode: focusNode,
          onTap: onTap,
          onSecondaryTapUp: (TapUpDetails details) =>
              onMenu(details.globalPosition),
          onLongPress: () => _openMenu(context),
          onFocusChange: (bool focused) => onHint(context, visible: focused),
          selected: entry.isCurrent,
          semanticLabel: accountEntrySemanticLabel(entry, l10n),
          excludeChildSemantics: true,
          showFocusRing: false,
          builder: (BuildContext context, Set<WidgetState> states) => SizedBox(
            height: kHeight,
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                if (entry.isCurrent)
                  _edgeMark(width: 3, height: 24, radius: 3, color: tone.accent)
                else if (entry.hasUnread && entry.mentionCount == 0)
                  _edgeMark(width: 4, height: 8, radius: 4, color: tone.muted),
                FluxerFocusRing(
                  focused: states.contains(WidgetState.focused),
                  borderRadius: BorderRadius.circular(
                    AccountRailAvatar.kSize / 2,
                  ),
                  child: AccountRailAvatar(
                    entry: entry,
                    tone: tone,
                    hovered: states.contains(WidgetState.hovered),
                    showsInstance: showsInstance,
                    sharesInstance: sharesInstance,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
