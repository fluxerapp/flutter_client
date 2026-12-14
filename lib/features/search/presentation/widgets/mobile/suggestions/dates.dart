import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/icon.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/utils/date_format.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchDateSuggestions extends StatelessWidget {
  const ChannelSearchDateSuggestions({
    required this.kind,
    required this.query,
    required this.onPick,
    required this.onPickDate,
    super.key,
  });

  final SearchTokenKind kind;
  final String query;
  final ValueChanged<SearchToken> onPick;
  final ValueChanged<SearchTokenKind> onPickDate;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final DateTime now = DateTime.now();
    final DateTime? typed = parseSearchDate(query);
    final List<(String, DateTime)> options = <(String, DateTime)>[
      if (typed != null) (formatSearchDate(typed), typed),
      (l10n.channelSearchDateToday, now),
      (l10n.channelSearchDateYesterday, now.subtract(const Duration(days: 1))),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final (String label, DateTime date) in options)
          ChannelSearchSuggestionRow(
            leading: const ChannelSearchSuggestionIcon(
              PhosphorIconsFill.calendarBlank,
            ),
            title: label,
            trailing: formatSearchDate(date),
            onTap: () =>
                onPick(SearchToken(kind: kind, value: formatSearchDate(date))),
          ),
        ChannelSearchSuggestionRow(
          leading: const ChannelSearchSuggestionIcon(
            PhosphorIconsFill.calendarDots,
          ),
          title: l10n.channelDetailsSearchMoreFiltersPickDate,
          onTap: () => onPickDate(kind),
        ),
      ],
    );
  }
}
