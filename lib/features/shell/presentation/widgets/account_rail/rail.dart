import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/add_button.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/entry.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/hint.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_list.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_edge_fade_scroll_view.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountRail extends ConsumerStatefulWidget {
  const AccountRail({required this.header, super.key});

  static const double kWidth = 56;

  final Widget header;

  static final ValueNotifier<int> _focusRequests = ValueNotifier<int>(0);

  static void requestFocus() => _focusRequests.value += 1;

  @override
  ConsumerState<AccountRail> createState() => _AccountRailState();
}

class _AccountRailState extends ConsumerState<AccountRail> {
  static const double _kGroupGap = 12;
  static const double _kHintGap = 8;

  final GlobalKey _railKey = GlobalKey();
  final ScrollController _scroll = ScrollController();
  final FocusNode _currentNode = FocusNode(debugLabel: 'AccountRail.current');
  ({String? userId, double center})? _hint;

  @override
  void initState() {
    super.initState();
    AccountRail._focusRequests.addListener(_focusCurrent);
    _scroll.addListener(_hideHint);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(accountManagerProvider.notifier).loadAccounts());
      }
    });
  }

  @override
  void dispose() {
    AccountRail._focusRequests.removeListener(_focusCurrent);
    _scroll.dispose();
    _currentNode.dispose();
    super.dispose();
  }

  void _focusCurrent() => _currentNode.requestFocus();

  void _hideHint() {
    if (_hint != null) {
      setState(() => _hint = null);
    }
  }

  void _showHint(BuildContext target, String? userId, {required bool visible}) {
    if (!visible) {
      if (_hint?.userId == userId) {
        setState(() => _hint = null);
      }
      return;
    }
    final RenderObject? box = target.findRenderObject();
    final RenderObject? rail = _railKey.currentContext?.findRenderObject();
    if (box is! RenderBox || rail is! RenderBox || !box.hasSize) {
      return;
    }
    final double center = box
        .localToGlobal(Offset(0, box.size.height / 2), ancestor: rail)
        .dy;
    setState(() => _hint = (userId: userId, center: center));
  }

  Widget _buildList(
    List<AccountEntry> entries,
    AccountRailTone tone, {
    required bool showsInstances,
  }) {
    final Map<String, String> labels = instanceGroupLabels(entries);
    final List<List<AccountEntry>> groups = groupAccountEntries(entries);
    return Column(
      children: <Widget>[
        for (final (int index, List<AccountEntry> group)
            in groups.indexed) ...<Widget>[
          if (index > 0) const SizedBox(height: _kGroupGap),
          if (labels[group.first.account.instanceDomain]
              case final String label)
            ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 2),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(
                    color: tone.muted,
                    fontSize: 10,
                    height: 12 / 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          for (final AccountEntry entry in group)
            AccountRailEntry(
              key: ValueKey<String>(entry.account.userId),
              entry: entry,
              tone: tone,
              focusNode: entry.isCurrent ? _currentNode : null,
              showsInstance: showsInstances,
              sharesInstance: group.length > 1,
              onTap: () => unawaited(openAccountEntry(context, ref, entry)),
              onMenu: (Offset position) => unawaited(
                showAccountEntryMenu(
                  ref,
                  entry,
                  position: position,
                  inRail: true,
                ),
              ),
              onHint: (BuildContext target, {required bool visible}) =>
                  _showHint(target, entry.account.userId, visible: visible),
            ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<AccountEntry> entries = ref.watch(accountEntriesProvider);
    final AccountRailTone tone = AccountRailTone.of(
      context,
      ref.watch(themePreferenceProvider.select((state) => state.mode)),
    );
    final ({String? userId, double center})? hint = _hint;
    final AccountEntry? hinted = entries
        .where((AccountEntry entry) => entry.account.userId == hint?.userId)
        .firstOrNull;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: FluxerLocalizations.of(context).accountsRailLabel,
      child: Stack(
        key: _railKey,
        clipBehavior: Clip.none,
        children: <Widget>[
          ColoredBox(
            color: tone.background,
            child: CallbackShortcuts(
              bindings: <ShortcutActivator, VoidCallback>{
                const SingleActivator(LogicalKeyboardKey.escape): () =>
                    FocusManager.instance.primaryFocus?.unfocus(),
              },
              child: FluxerRovingFocusList(
                child: Column(
                  children: <Widget>[
                    ColoredBox(
                      color: tone.titlebar,
                      child: SizedBox(
                        width: double.infinity,
                        child: widget.header,
                      ),
                    ),
                    Flexible(
                      child: FluxerEdgeFadeScrollView(
                        controller: _scroll,
                        child: _buildList(
                          entries,
                          tone,
                          showsInstances: ref.watch(
                            deviceFlagProvider(
                              LocalSettingKeys.accountBarInstanceIcons,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 8),
                      child: AccountRailAddButton(
                        tone: tone,
                        onTap: () => unawaited(openAddAccountScreen()),
                        onHint:
                            (BuildContext target, {required bool visible}) =>
                                _showHint(target, null, visible: visible),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (hint != null && (hint.userId == null || hinted != null))
            PositionedDirectional(
              start: AccountRail.kWidth + _kHintGap,
              top: hint.center,
              child: FractionalTranslation(
                translation: const Offset(0, -0.5),
                child: AccountRailHint(tone: tone, entry: hinted),
              ),
            ),
        ],
      ),
    );
  }
}
