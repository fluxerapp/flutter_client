import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/switcher_style.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/effective_keybind_chips.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class AccountSwitcherHeader extends ConsumerWidget {
  const AccountSwitcherHeader({
    required this.isManaging,
    required this.showSlotHint,
    super.key,
  });

  final bool isManaging;
  final bool showSlotHint;

  List<String> _openShortcut(FluxerLocalizations l10n, WidgetRef ref) {
    for (final DefaultKeybind entry in ref.watch(defaultKeybindsProvider)) {
      if (entry.action != KeybindAction.systemOpenAccountSwitcher) {
        continue;
      }
      final List<List<String>> groups = effectiveKeybindChipGroups(
        l10n: l10n,
        entry: entry,
        preferences: ref.watch(keybindPreferencesProvider),
      );
      return groups.isEmpty ? const <String>[] : groups.first;
    }
    return const <String>[];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle sublineStyle = accountSwitcherSublineStyle(context);
    final List<String> keys = _openShortcut(l10n, ref);
    final bool showKeys = !isTouchPrimaryInput(ref);
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: kAccountSwitcherHeaderMaxWidth,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Semantics(
            header: true,
            child: Text(
              isManaging ? l10n.accountManageTitle : l10n.accountSelectorTitle,
              textAlign: TextAlign.center,
              style: accountSwitcherHeadingStyle(context),
            ),
          ),
          const SizedBox(height: kAccountSwitcherHeaderGap),
          if (isManaging)
            Text(
              l10n.accountSwitcherManageHint,
              textAlign: TextAlign.center,
              style: sublineStyle,
            )
          else if (showKeys)
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: kAccountSwitcherSublineGap,
              runSpacing: kAccountSwitcherSublineGap,
              children: <Widget>[
                if (showSlotHint)
                  Text(l10n.accountSwitcherSlotHint, style: sublineStyle),
                if (keys.isNotEmpty) ...<Widget>[
                  Text(l10n.accountSwitcherOpenHint, style: sublineStyle),
                  const SizedBox(width: kAccountSwitcherSublineGap),
                  for (final String key in keys)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kAccountSwitcherKeyPadding,
                      ),
                      child: Text(
                        key,
                        style: accountSwitcherSublineStyle(
                          context,
                          color: kAccountSwitcherText,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
