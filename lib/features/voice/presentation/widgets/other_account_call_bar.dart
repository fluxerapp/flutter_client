import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class OtherAccountCallBar extends ConsumerWidget {
  const OtherAccountCallBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? accountId = ref.watch(otherAccountInCallProvider);
    if (accountId == null) {
      return const SizedBox.shrink();
    }
    final AccountEntry? entry = ref
        .watch(accountEntriesProvider)
        .where((AccountEntry entry) => entry.account.userId == accountId)
        .firstOrNull;
    final AccountSession? session = ref
        .read(accountSessionsProvider)
        ?.sessionFor(accountId);
    if (entry == null || session == null) {
      return const SizedBox.shrink();
    }
    return _CallBar(key: ObjectKey(session), entry: entry, session: session);
  }
}

class _CallBar extends ConsumerStatefulWidget {
  const _CallBar({required this.entry, required this.session, super.key});

  final AccountEntry entry;
  final AccountSession session;

  @override
  ConsumerState<_CallBar> createState() => _CallBarState();
}

class _CallBarState extends ConsumerState<_CallBar> {
  static const double _kTouch = 48;

  late final ProviderSubscription<bool> _muted = widget.session.container
      .listen<bool>(
        localVoiceStateProvider.select((state) => state.selfMute),
        (_, _) => setState(() {}),
      );

  @override
  void initState() {
    super.initState();
    _muted.read();
  }

  @override
  void dispose() {
    _muted.close();
    super.dispose();
  }

  VoiceSession get _voice =>
      widget.session.container.read(voiceSessionProvider.notifier);

  Widget _button({
    required PhosphorIconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) => FluxerTappable(
    onTap: onTap,
    semanticLabel: label,
    excludeChildSemantics: true,
    builder: (BuildContext context, _) => SizedBox.square(
      dimension: _kTouch,
      child: Center(child: PhosphorIcon(icon, size: 20, color: color)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool muted = _muted.read();
    final String title = l10n.callOtherAccount(
      widget.entry.account.displayName,
    );
    return Material(
      color: context.colors.backgroundSecondary,
      child: Row(
        children: <Widget>[
          Expanded(
            child: FluxerTappable(
              onTap: () =>
                  unawaited(openAccountEntry(context, ref, widget.entry)),
              semanticLabel: title,
              semanticHint: l10n.callOtherAccountReturn,
              excludeChildSemantics: true,
              builder: (BuildContext context, _) => Container(
                constraints: const BoxConstraints(minHeight: _kTouch),
                padding: const EdgeInsetsDirectional.only(start: 16),
                child: Row(
                  spacing: 10,
                  children: <Widget>[
                    PhosphorIcon(
                      PhosphorIconsFill.speakerHigh,
                      size: 18,
                      color: context.colors.statusOnline,
                    ),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodySmall.copyWith(
                          color: context.colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          _button(
            icon: muted
                ? PhosphorIconsFill.microphoneSlash
                : PhosphorIconsFill.microphone,
            label: muted ? l10n.desktopTrayUnmuteMic : l10n.desktopTrayMuteMic,
            color: muted
                ? context.colors.statusDanger
                : context.colors.textSecondary,
            onTap: () => unawaited(_voice.toggleSelfMute()),
          ),
          _button(
            icon: PhosphorIconsFill.phoneX,
            label: l10n.callLeaveConfirm,
            color: context.colors.statusDanger,
            onTap: () => unawaited(_voice.leaveVoice()),
          ),
        ],
      ),
    );
  }
}
