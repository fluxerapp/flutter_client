import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'
    show FutureProviderFamily, ProviderFamily;
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/notifications/data/account_inbox_loader.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/notifications/providers/stream_providers.dart';

final FutureProvider<List<AccountInboxChannel>> accountInboxChannelsProvider =
    FutureProvider.autoDispose<List<AccountInboxChannel>>((Ref ref) async {
      final FluxerDatabase db = ref.watch(fluxerDatabaseProvider);
      final List<UnreadInboxEntry> entries = await ref.watch(
        unreadInboxChannelListProvider.future,
      );
      return await loadAccountInboxChannels(db, entries);
    });

final FutureProviderFamily<List<AccountInboxMention>, MentionFilters>
accountInboxMentionsProvider = FutureProvider.autoDispose
    .family<List<AccountInboxMention>, MentionFilters>((
      Ref ref,
      MentionFilters filters,
    ) async {
      final FluxerDatabase db = ref.watch(fluxerDatabaseProvider);
      final Set<String> blocked = ref.watch(blockedUserIdsProvider);
      final String? mediaBaseUrl = ref.watch(instanceMediaBaseUrlProvider);
      final List<NotificationMentionFeedData> feed = await ref.watch(
        notificationMentionFeedStreamProvider.future,
      );
      return await loadAccountInboxMentions(
        db,
        feed,
        filters: filters,
        blockedUserIds: blocked,
        mediaBaseUrl: mediaBaseUrl,
        isHidden: (String channelId) async {
          try {
            return !ref.mounted ||
                await ref.watch(matureChannelLockedProvider(channelId).future);
          } on Object {
            return true;
          }
        },
      );
    });

final ProviderFamily<AccountInboxActivity, MentionFilters>
accountInboxActivityProvider = Provider.autoDispose
    .family<AccountInboxActivity, MentionFilters>((
      Ref ref,
      MentionFilters filters,
    ) {
      final AsyncValue<List<AccountInboxMention>> mentions = ref.watch(
        accountInboxMentionsProvider(filters),
      );
      final MentionFeedUiState feed = ref.watch(mentionFeedCoordinatorProvider);
      final bool loading =
          !feed.fetched ||
          feed.busy ||
          (mentions.isLoading && !mentions.hasValue);
      return AccountInboxActivity(
        channels:
            ref.watch(accountInboxChannelsProvider).value ??
            const <AccountInboxChannel>[],
        mentions: mentions.value ?? const <AccountInboxMention>[],
        mentionsState: (mentions.value?.isNotEmpty ?? false)
            ? AccountMentionsState.ready
            : loading
            ? AccountMentionsState.loading
            : feed.lastError != null || mentions.hasError
            ? AccountMentionsState.failed
            : AccountMentionsState.ready,
        hidesMentions: !ref
            .watch(mentionFiltersPreferencesProvider)
            .covers(filters),
      );
    });
