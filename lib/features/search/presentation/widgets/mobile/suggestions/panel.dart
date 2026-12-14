import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/channels.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/content_types.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/dates.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/section_header.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/users.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/values.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchFilterSuggestions extends StatelessWidget {
  const ChannelSearchFilterSuggestions({
    required this.filter,
    required this.channelId,
    required this.guildId,
    required this.onPick,
    required this.onPickDate,
    this.scope = MessageSearchScopeFilter.current,
    this.hidePersonalInformation = false,
    super.key,
  });

  final SearchActiveFilter filter;
  final String channelId;
  final String? guildId;
  final MessageSearchScopeFilter scope;
  final bool hidePersonalInformation;
  final ValueChanged<SearchToken> onPick;
  final ValueChanged<SearchTokenKind> onPickDate;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SearchTokenKind kind = filter.kind;
    final String query = filter.query;
    final (String title, Widget rows) = switch (kind) {
      SearchTokenKind.from || SearchTokenKind.mentions => (
        l10n.channelHeaderSearchUsersTitle,
        ChannelSearchUserSuggestions(
          kind: kind,
          query: query,
          channelId: channelId,
          guildId: guildId,
          scope: scope,
          onPick: onPick,
        ),
      ),
      SearchTokenKind.channel => (
        l10n.channelHeaderSearchChannelsTitle,
        ChannelSearchChannelSuggestions(
          query: query,
          channelId: channelId,
          guildId: guildId,
          scope: scope,
          hidePersonalInformation: hidePersonalInformation,
          onPick: onPick,
        ),
      ),
      SearchTokenKind.has => (
        l10n.channelHeaderSearchValuesTitle,
        ChannelSearchContentSuggestions(query: query, onPick: onPick),
      ),
      SearchTokenKind.before ||
      SearchTokenKind.during ||
      SearchTokenKind.after => (
        l10n.channelHeaderSearchDatesTitle,
        ChannelSearchDateSuggestions(
          kind: kind,
          query: query,
          onPick: onPick,
          onPickDate: onPickDate,
        ),
      ),
      SearchTokenKind.pinned || SearchTokenKind.authorType => (
        l10n.channelHeaderSearchValuesTitle,
        ChannelSearchValueSuggestions(kind: kind, query: query, onPick: onPick),
      ),
    };
    final layout = context.layout;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(layout.s4, 0, layout.s4, layout.s4),
      children: <Widget>[
        ChannelSearchSectionHeader(title: title),
        rows,
      ],
    );
  }
}
