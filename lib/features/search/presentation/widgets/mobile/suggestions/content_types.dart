import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/icon.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchContentSuggestions extends StatelessWidget {
  const ChannelSearchContentSuggestions({
    required this.query,
    required this.onPick,
    super.key,
  });

  final String query;
  final ValueChanged<SearchToken> onPick;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final MessageSearchContentFilter filter in searchHasSuggestions(
          query,
          (MessageSearchContentFilter filter) =>
              searchContentLabel(l10n, filter),
        ))
          ChannelSearchSuggestionRow(
            key: ValueKey<String>('search-has-${filter.name}'),
            leading: ChannelSearchSuggestionIcon(searchContentIcon(filter)),
            title: searchContentLabel(l10n, filter),
            subtitle: searchContentDescription(l10n, filter),
            onTap: () => onPick(SearchToken.has(filter)),
          ),
      ],
    );
  }
}
