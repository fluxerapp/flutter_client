import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/picker_search_input.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_mention_query.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/gifts/domain/recipient.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/recipient_picker/recipient_row.dart';
import 'package:fluxer_app/features/gifts/utils/recipient_candidates.dart';
import 'package:fluxer_app/features/members/data/guild_mention_member_search.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<GiftRecipient?> showGiftRecipientPicker(
  BuildContext context, {
  required String? guildId,
  required String? channelId,
  required String? excludedUserId,
}) {
  return FluxerBottomSheet.show<GiftRecipient>(
    context,
    title: FluxerLocalizations.of(context).giftSendChoosePerson,
    useRootNavigator: true,
    bottomGap: false,
    desktop: const FluxerDesktopPresentation(
      surface: FluxerDesktopSurface.modal,
      width: 400,
    ),
    builder: (BuildContext sheetContext, VoidCallback close) =>
        GiftRecipientPickerBody(
          guildId: guildId,
          channelId: channelId,
          excludedUserId: excludedUserId,
        ),
  );
}

class GiftRecipientPickerBody extends ConsumerStatefulWidget {
  const GiftRecipientPickerBody({
    required this.guildId,
    required this.channelId,
    required this.excludedUserId,
    super.key,
  });

  final String? guildId;
  final String? channelId;
  final String? excludedUserId;

  @override
  ConsumerState<GiftRecipientPickerBody> createState() =>
      _GiftRecipientPickerBodyState();
}

class _GiftRecipientPickerBodyState
    extends ConsumerState<GiftRecipientPickerBody> {
  static const Duration _kSearchDebounce = Duration(milliseconds: 300);
  static const double _kListMaxHeight = 360;
  static const int _kResultLimit = 25;

  List<GiftRecipient> _results = const <GiftRecipient>[];
  bool _loading = false;
  int _generation = 0;
  Timer? _debounce;
  late final GuildMentionMemberSearch _memberSearch = ref.read(
    guildMentionMemberSearchProvider,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_search(''));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    final String? guildId = widget.guildId;
    if (guildId != null) {
      _memberSearch.cancelGatewaySearch(guildId);
    }
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();
    if (widget.guildId == null) {
      unawaited(_search(query));
      return;
    }
    _debounce = Timer(_kSearchDebounce, () => unawaited(_search(query)));
  }

  Future<void> _search(String query) async {
    final int generation = ++_generation;
    final String? guildId = widget.guildId;
    if (guildId == null) {
      setState(() {
        _results = filterGiftRecipients(
          privateGiftRecipients(
            dms: ref.read(dmViewModelProvider),
            excludedUserId: widget.excludedUserId,
            channelId: widget.channelId,
          ),
          query,
        );
      });
      return;
    }
    setState(() => _loading = true);
    List<Member> members = const <Member>[];
    try {
      members = (await _memberSearch.searchCachedThenGateway(
        guildId: guildId,
        query: query,
        parsed: parseMentionQuery(query),
      )).members;
    } on Object {
      members = const <Member>[];
    }
    if (!mounted || generation != _generation) {
      return;
    }
    setState(() {
      _loading = false;
      _results = members
          .where((Member member) => member.id != widget.excludedUserId)
          .take(_kResultLimit)
          .map(giftRecipientFromMember)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        PickerSearchInput(
          hintText: l10n.giftSendSearchPeople,
          autofocus: true,
          horizontalPadding: layout.s4,
          topPadding: 0,
          onChanged: _onQueryChanged,
          onCleared: () => _onQueryChanged(''),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: _kListMaxHeight),
          child: _buildResults(context, l10n),
        ),
      ],
    );
  }

  Widget _buildResults(BuildContext context, FluxerLocalizations l10n) {
    final layout = context.layout;
    if (_results.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(layout.s6),
        child: Center(
          child: _loading
              ? const FluxerLoadingSpinner()
              : Text(
                  l10n.giftSendNoPeople,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textPrimaryMuted,
                  ),
                ),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.fromLTRB(layout.s2, 0, layout.s2, layout.s4),
      itemCount: _results.length,
      itemBuilder: (BuildContext context, int index) {
        final GiftRecipient recipient = _results[index];
        return GiftRecipientRow(
          key: ValueKey<String>(recipient.id),
          recipient: recipient,
          onTap: () =>
              Navigator.of(context, rootNavigator: true).pop(recipient),
        );
      },
    );
  }
}
