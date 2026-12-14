import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/icon.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchValueSuggestions extends StatelessWidget {
  const ChannelSearchValueSuggestions({
    required this.kind,
    required this.query,
    required this.onPick,
    super.key,
  });

  final SearchTokenKind kind;
  final String query;
  final ValueChanged<SearchToken> onPick;

  String _label(FluxerLocalizations l10n, String value) =>
      kind == SearchTokenKind.pinned
      ? (value == 'true'
            ? l10n.channelDetailsSearchPinnedTrue
            : l10n.channelDetailsSearchPinnedFalse)
      : searchAuthorTypeLabel(l10n, value);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final String value in searchValueSuggestions(kind, query))
          ChannelSearchSuggestionRow(
            key: ValueKey<String>('search-value-${kind.key}-$value'),
            leading: ChannelSearchSuggestionIcon(searchFilterIcon(kind)),
            title: _label(l10n, value),
            trailing: '${kind.key}:$value',
            onTap: () => onPick(SearchToken(kind: kind, value: value)),
          ),
      ],
    );
  }
}
