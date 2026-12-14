import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/overview_update.dart';
import 'package:fluxer_app/features/threads/domain/thread_channel.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;

void main() {
  const String guildId = 'guild-1';
  const Channel textChannel = Channel(
    id: 'text-1',
    guildId: guildId,
    name: 'general',
    topic: 'old topic',
  );
  const Channel voiceChannel = Channel(
    id: 'voice-1',
    guildId: guildId,
    name: 'voice',
    type: ChannelType.guildVoice,
    bitrate: 64000,
    userLimit: 0,
    voiceConnectionLimit: 5,
    rtcRegion: 'us-east',
  );

  group('ChannelOverviewFormState.copyWith', () {
    test('can clear nsfwOverride to inherit', () {
      const ChannelOverviewFormState original = ChannelOverviewFormState(
        name: 'category',
        topic: '',
        url: '',
        slowmode: 0,
        nsfwOverride: true,
        contentWarningLevel: 0,
        contentWarningText: '',
        bitrateKbps: 64,
        userLimit: 0,
        voiceConnectionLimit: 5,
        rtcRegion: null,
      );

      final ChannelOverviewFormState updated = original.copyWith(
        nsfwOverride: null,
      );

      expect(updated.nsfwOverride, isNull);
    });
  });

  group('buildChannelOverviewPatchBody', () {
    const Channel categoryChannel = Channel(
      id: 'cat-1',
      guildId: guildId,
      name: 'Category',
      type: ChannelType.guildCategory,
      nsfwOverride: true,
    );

    test('includes nsfw_override null when clearing to inherit', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(categoryChannel);
      final ChannelOverviewFormState current = original.copyWith(
        nsfwOverride: null,
      );
      final Map<String, dynamic> body = buildChannelOverviewPatchBody(
        channel: categoryChannel,
        current: current,
        original: original,
        canManageChannel: true,
        canUpdateRtcRegion: false,
      );
      expect(body.containsKey('nsfw_override'), isTrue);
      expect(body['nsfw_override'], isNull);
    });

    test('omits nsfw_override when unchanged', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(categoryChannel);
      final Map<String, dynamic> body = buildChannelOverviewPatchBody(
        channel: categoryChannel,
        current: original,
        original: original,
        canManageChannel: true,
        canUpdateRtcRegion: false,
      );
      expect(body.containsKey('nsfw_override'), isFalse);
    });

    test('includes thread default fields when dirty on text channel', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(textChannel);
      final ChannelOverviewFormState current = original.copyWith(
        defaultThreadRateLimitPerUser: 60,
        defaultAutoArchiveDuration: threadAutoArchiveDurations.first,
      );
      final Map<String, dynamic> body = buildChannelOverviewPatchBody(
        channel: textChannel,
        current: current,
        original: original,
        canManageChannel: true,
        canUpdateRtcRegion: false,
      );
      expect(body['default_thread_rate_limit_per_user'], 60);
      expect(
        body['default_auto_archive_duration'],
        threadAutoArchiveDurations.first,
      );
    });
  });

  group('moderators_see_anonymous_votes', () {
    Map<String, dynamic> patch(
      Channel channel, {
      bool canManageChannel = true,
    }) {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(channel);
      return buildChannelOverviewPatchBody(
        channel: channel,
        current: original.copyWith(moderatorsSeeAnonymousVotes: true),
        original: original,
        canManageChannel: canManageChannel,
        canUpdateRtcRegion: false,
      );
    }

    test('is sent for text and voice channels when changed', () {
      expect(patch(textChannel)['moderators_see_anonymous_votes'], isTrue);
      expect(patch(voiceChannel)['moderators_see_anonymous_votes'], isTrue);
    });

    test('is left out without manage channel or on other types', () {
      expect(
        patch(
          textChannel,
          canManageChannel: false,
        ).containsKey('moderators_see_anonymous_votes'),
        isFalse,
      );
      expect(
        patch(
          const Channel(
            id: 'cat',
            guildId: guildId,
            name: 'cat',
            type: ChannelType.guildCategory,
          ),
        ).containsKey('moderators_see_anonymous_votes'),
        isFalse,
      );
    });

    test('marks the form dirty and starts from the channel', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(
            textChannel.copyWith(moderatorsSeeAnonymousVotes: true),
          );
      expect(original.moderatorsSeeAnonymousVotes, isTrue);
      expect(
        original
            .copyWith(moderatorsSeeAnonymousVotes: false)
            .isDirtyComparedTo(original),
        isTrue,
      );
    });
  });

  group('buildChannelOverviewUpdate', () {
    test('includes only dirty text fields when user can manage channel', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(textChannel);
      final ChannelOverviewFormState current = ChannelOverviewFormState(
        name: 'renamed',
        topic: 'new topic',
        url: original.url,
        slowmode: 60,
        nsfwOverride: original.nsfwOverride,
        contentWarningLevel: original.contentWarningLevel,
        contentWarningText: original.contentWarningText,
        bitrateKbps: original.bitrateKbps,
        userLimit: original.userLimit,
        voiceConnectionLimit: original.voiceConnectionLimit,
        rtcRegion: original.rtcRegion,
      );
      final ChannelUpdateRequestBodyVariant1 request =
          buildChannelOverviewUpdate(
            channel: textChannel,
            current: current,
            original: original,
            canManageChannel: true,
            canUpdateRtcRegion: false,
          );
      final Map<String, dynamic> body = channelUpdateRequestToPatchBody(
        request,
      );
      expect(body['name'], 'renamed');
      expect(body['topic'], 'new topic');
      expect(body['rate_limit_per_user'], 60);
      expect(body.containsKey('bitrate'), isFalse);
    });

    test('omits fields when user cannot manage channel', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(textChannel);
      final ChannelOverviewFormState current = ChannelOverviewFormState(
        name: 'renamed',
        topic: 'new topic',
        url: original.url,
        slowmode: original.slowmode,
        nsfwOverride: original.nsfwOverride,
        contentWarningLevel: original.contentWarningLevel,
        contentWarningText: original.contentWarningText,
        bitrateKbps: original.bitrateKbps,
        userLimit: original.userLimit,
        voiceConnectionLimit: original.voiceConnectionLimit,
        rtcRegion: original.rtcRegion,
      );
      final ChannelUpdateRequestBodyVariant1 request =
          buildChannelOverviewUpdate(
            channel: textChannel,
            current: current,
            original: original,
            canManageChannel: false,
            canUpdateRtcRegion: false,
          );
      final Map<String, dynamic> body = channelUpdateRequestToPatchBody(
        request,
      );
      expect(body.containsKey('name'), isFalse);
      expect(body.containsKey('topic'), isFalse);
    });

    test('allows rtc region update without manageChannels', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(voiceChannel);
      final ChannelOverviewFormState current = ChannelOverviewFormState(
        name: original.name,
        topic: original.topic,
        url: original.url,
        slowmode: original.slowmode,
        nsfwOverride: original.nsfwOverride,
        contentWarningLevel: original.contentWarningLevel,
        contentWarningText: original.contentWarningText,
        bitrateKbps: original.bitrateKbps,
        userLimit: original.userLimit,
        voiceConnectionLimit: original.voiceConnectionLimit,
        rtcRegion: 'eu-west',
      );
      final ChannelUpdateRequestBodyVariant1 request =
          buildChannelOverviewUpdate(
            channel: voiceChannel,
            current: current,
            original: original,
            canManageChannel: false,
            canUpdateRtcRegion: true,
          );
      final Map<String, dynamic> body = channelUpdateRequestToPatchBody(
        request,
      );
      expect(body['rtc_region'], 'eu-west');
      expect(body.containsKey('bitrate'), isFalse);
    });

    test('includes voice fields when dirty and user can manage channel', () {
      final ChannelOverviewFormState original =
          ChannelOverviewFormState.fromChannel(voiceChannel);
      final ChannelOverviewFormState current = ChannelOverviewFormState(
        name: original.name,
        topic: original.topic,
        url: original.url,
        slowmode: original.slowmode,
        nsfwOverride: original.nsfwOverride,
        contentWarningLevel: original.contentWarningLevel,
        contentWarningText: original.contentWarningText,
        bitrateKbps: 128,
        userLimit: 10,
        voiceConnectionLimit: 8,
        rtcRegion: original.rtcRegion,
      );
      final ChannelUpdateRequestBodyVariant1 request =
          buildChannelOverviewUpdate(
            channel: voiceChannel,
            current: current,
            original: original,
            canManageChannel: true,
            canUpdateRtcRegion: false,
          );
      final Map<String, dynamic> body = channelUpdateRequestToPatchBody(
        request,
      );
      expect(body['bitrate'], 128000);
      expect(body['user_limit'], 10);
      expect(body['voice_connection_limit'], 8);
    });
  });

  group('snapSlowmodeSeconds', () {
    test('returns exact option when present', () {
      expect(snapSlowmodeSeconds(60), 60);
    });

    test('snaps to nearest option', () {
      expect(snapSlowmodeSeconds(58), 60);
      expect(snapSlowmodeSeconds(7), 5);
    });
  });

  group('isChannelTopicTooLong', () {
    test('returns false at limit and true above limit', () {
      expect(isChannelTopicTooLong('a' * kMaxChannelTopicLength), isFalse);
      expect(isChannelTopicTooLong('a' * (kMaxChannelTopicLength + 1)), isTrue);
    });
  });
}
