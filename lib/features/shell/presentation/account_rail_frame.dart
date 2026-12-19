import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/rail.dart';
import 'package:fluxer_app/features/shell/providers/account_rail_available_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountRailFrame extends ConsumerWidget {
  const AccountRailFrame({required this.child, this.header, super.key});

  final Widget child;
  final Widget? header;

  static bool isVisible(BuildContext context, WidgetRef ref) =>
      ref.watch(accountRailAvailableProvider) && isWideLayout(context);

  static bool canFocus(BuildContext context, WidgetRef ref) =>
      ref.read(accountRailAvailableProvider) && isWideLayout(context);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool visible = isVisible(context, ref);
    final EdgeInsets padding = MediaQuery.paddingOf(context);
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final double startInset = rtl ? padding.right : padding.left;
    final double width = visible ? AccountRail.kWidth + startInset : 0;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Padding(
          padding: EdgeInsetsDirectional.only(start: width),
          child: MediaQuery.removePadding(
            context: context,
            removeLeft: visible && !rtl,
            removeRight: visible && rtl,
            child: child,
          ),
        ),
        if (visible)
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: width,
            child: FocusTraversalGroup(
              child: AccountRail(
                header: header ?? SizedBox(height: padding.top + 8),
              ),
            ),
          ),
      ],
    );
  }
}
