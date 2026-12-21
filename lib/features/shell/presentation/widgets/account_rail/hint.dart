import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_labels.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/text/fluxer_elapsed_builder.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/clock_duration.dart';

class AccountRailHint extends StatelessWidget {
  const AccountRailHint({required this.tone, this.entry, super.key});

  static const double _kMaxWidth = 260;

  final AccountRailTone tone;
  final AccountEntry? entry;

  List<String> _lines(FluxerLocalizations l10n, Duration? inCallFor) {
    final AccountEntry? entry = this.entry;
    if (entry == null) {
      return <String>[l10n.accountAdd];
    }
    return <String>[
      entry.account.displayName,
      l10n.accountsRailNameOnHost(
        entry.account.identifier,
        entry.account.instanceDomain,
      ),
      if (inCallFor != null)
        l10n.accountsRailInCallFor(formatClockDuration(inCallFor))
      else
        ?accountEntryStateLabel(entry, l10n),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final DateTime? callSince = entry?.callSince;
    return callSince == null
        ? _buildBubble(context, null)
        : FluxerElapsedBuilder(since: callSince, builder: _buildBubble);
  }

  Widget _buildBubble(BuildContext context, Duration? inCallFor) {
    final List<String> lines = _lines(
      FluxerLocalizations.of(context),
      inCallFor,
    );
    final bool isLight = tone == AccountRailTone.light;
    return ExcludeSemantics(
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(maxWidth: _kMaxWidth),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: tone.hint,
            borderRadius: BorderRadius.circular(6),
            boxShadow: <BoxShadow>[
              if (isLight)
                const BoxShadow(
                  color: Color(0x29000000),
                  offset: Offset(0, 2),
                  blurRadius: 8,
                ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: <Widget>[
              for (final (int index, String line) in lines.indexed)
                Text(
                  line,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: index == 0 ? tone.text : tone.muted,
                    fontSize: 13,
                    height: 16 / 13,
                    fontWeight: index == 0 ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
