import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/data/history_repository.dart';
import 'package:fluxer_app/features/search/domain/history_entry.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/landing/recent_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/icon.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/section_header.dart';
import 'package:fluxer_app/features/search/providers/repositories_provider.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchLanding extends ConsumerStatefulWidget {
  const ChannelSearchLanding({
    required this.contextKey,
    required this.guildId,
    required this.isGuildChannel,
    required this.hidePersonalInformation,
    required this.onRestore,
    required this.onStartFilter,
    super.key,
  });

  final String contextKey;
  final String? guildId;
  final bool isGuildChannel;
  final bool hidePersonalInformation;
  final ValueChanged<SearchHistoryEntry> onRestore;
  final ValueChanged<SearchTokenKind> onStartFilter;

  @override
  ConsumerState<ChannelSearchLanding> createState() =>
      _ChannelSearchLandingState();
}

class _ChannelSearchLandingState extends ConsumerState<ChannelSearchLanding> {
  static const int _kRecentLimit = 5;

  List<SearchHistoryEntry> _recents = const <SearchHistoryEntry>[];

  @override
  void initState() {
    super.initState();
    final SearchHistoryRepository? repository = ref
        .read(searchHistoryRepositoryProvider)
        .value;
    if (repository != null) {
      _recents = repository.readForContext(widget.contextKey);
    } else {
      unawaited(_update((_) async {}));
    }
  }

  Future<void> _update(
    Future<void> Function(SearchHistoryRepository repository) change,
  ) async {
    final SearchHistoryRepository repository = await ref.read(
      searchHistoryRepositoryProvider.future,
    );
    await change(repository);
    if (mounted) {
      setState(() => _recents = repository.readForContext(widget.contextKey));
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final List<SearchHistoryEntry> recents = _recents
        .take(_kRecentLimit)
        .toList();
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(layout.s4, 0, layout.s4, layout.s4),
      children: <Widget>[
        if (recents.isNotEmpty) ...<Widget>[
          ChannelSearchSectionHeader(
            title: l10n.channelHeaderSearchRecentTitle,
            actionLabel: l10n.channelHeaderSearchClearHistory,
            onAction: () => unawaited(
              _update(
                (SearchHistoryRepository repository) =>
                    repository.clearForContext(widget.contextKey),
              ),
            ),
          ),
          for (final SearchHistoryEntry entry in recents)
            ChannelSearchRecentRow(
              key: ValueKey<String>('recent-${entry.signature}'),
              entry: entry,
              guildId: widget.guildId,
              onTap: () => widget.onRestore(entry),
              onRemove: () => unawaited(
                _update(
                  (SearchHistoryRepository repository) =>
                      repository.removeEntry(entry),
                ),
              ),
            ),
        ],
        ChannelSearchSectionHeader(title: l10n.channelHeaderSearchFiltersTitle),
        for (final SearchTokenKind kind in searchMenuFilters(
          isGuildChannel: widget.isGuildChannel,
          hidePersonalInformation: widget.hidePersonalInformation,
        ))
          ChannelSearchSuggestionRow(
            key: ValueKey<String>('search-filter-${kind.key}'),
            leading: ChannelSearchSuggestionIcon(searchFilterIcon(kind)),
            title: searchFilterLabel(l10n, kind),
            trailing: '${kind.key}:',
            onTap: () => widget.onStartFilter(kind),
          ),
      ],
    );
  }
}
