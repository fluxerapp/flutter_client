import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/switcher_style.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherSearchField extends StatefulWidget {
  const AccountSwitcherSearchField({
    required this.controller,
    required this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  State<AccountSwitcherSearchField> createState() =>
      _AccountSwitcherSearchFieldState();
}

class _AccountSwitcherSearchFieldState
    extends State<AccountSwitcherSearchField> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_handleFocus);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_handleFocus);
    super.dispose();
  }

  void _handleFocus() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final bool focused = widget.focusNode.hasFocus;
    final String placeholder = FluxerLocalizations.of(
      context,
    ).accountSwitcherSearch;
    final TextStyle textStyle = accountSwitcherSublineStyle(
      context,
      color: kAccountSwitcherText,
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: kAccountSwitcherSearchMaxWidth,
      ),
      child: AnimatedContainer(
        duration: context.motion.fast,
        height: kAccountSwitcherSearchHeight,
        padding: kAccountSwitcherSearchPadding,
        decoration: BoxDecoration(
          color: focused
              ? kAccountSwitcherSearchFillFocused
              : kAccountSwitcherSubtleFill,
          borderRadius: BorderRadius.circular(kAccountSwitcherSearchHeight / 2),
          border: Border.all(
            color: focused
                ? kAccountSwitcherSearchBorderFocused
                : kAccountSwitcherSearchBorder,
          ),
        ),
        child: Row(
          children: <Widget>[
            PhosphorIcon(
              PhosphorIconsBold.magnifyingGlass,
              size: kAccountSwitcherSearchIconSize,
              color: focused ? kAccountSwitcherText : kAccountSwitcherTextMuted,
            ),
            SizedBox(width: context.layout.s2),
            Expanded(
              child: Semantics(
                textField: true,
                label: placeholder,
                child: TextField(
                  controller: widget.controller,
                  focusNode: widget.focusNode,
                  autocorrect: false,
                  enableSuggestions: false,
                  cursorColor: kAccountSwitcherText,
                  style: textStyle,
                  decoration: InputDecoration.collapsed(
                    hintText: placeholder,
                    hintStyle: textStyle.copyWith(
                      color: kAccountSwitcherTextMuted,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
