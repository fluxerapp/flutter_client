import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_reply_preference_utils.dart';
import 'package:fluxer_dart/export.dart';

void main() {
  group('resolveMentionReplyFlags', () {
    test('uses guild member override when set', () {
      expect(
        resolveMentionReplyFlags(memberMentionFlags: 6, userMentionFlags: 1),
        6,
      );
    });

    test('falls back to user preference when member has no preference', () {
      expect(
        resolveMentionReplyFlags(memberMentionFlags: 0, userMentionFlags: 5),
        5,
      );
      expect(
        resolveMentionReplyFlags(memberMentionFlags: null, userMentionFlags: 2),
        2,
      );
    });

    test('is zero when nothing is stored', () {
      expect(
        resolveMentionReplyFlags(
          memberMentionFlags: null,
          userMentionFlags: null,
        ),
        0,
      );
    });
  });

  group('MentionReplyRule', () {
    test('reads every defined preference from its bitfield', () {
      final Map<MentionReplyPreferences, (bool?, bool)> expected =
          <MentionReplyPreferences, (bool?, bool)>{
            MentionReplyPreferences.noPreference: (null, false),
            MentionReplyPreferences.preferMention: (true, true),
            MentionReplyPreferences.preferNoMention: (false, true),
            MentionReplyPreferences.preferMentionNoWarning: (true, false),
            MentionReplyPreferences.preferNoMentionNoWarning: (false, false),
          };
      for (final MapEntry<MentionReplyPreferences, (bool?, bool)> entry
          in expected.entries) {
        final MentionReplyRule rule = MentionReplyRule.fromFlags(
          entry.key.json!,
        );
        expect(
          (rule.defaultMention, rule.strict),
          entry.value,
          reason: '${entry.key}',
        );
      }
    });

    test('a lone no-warning bit has no preference', () {
      final MentionReplyRule rule = MentionReplyRule.fromFlags(
        MentionReplyFlags.noWarning,
      );
      expect(rule.defaultMention, isNull);
      expect(rule.strict, isFalse);
    });

    test('only strict preferences conflict with the opposite toggle', () {
      expect(
        MentionReplyRule.fromFlags(1).conflictsWith(mentioning: false),
        isTrue,
      );
      expect(
        MentionReplyRule.fromFlags(1).conflictsWith(mentioning: true),
        isFalse,
      );
      expect(
        MentionReplyRule.fromFlags(2).conflictsWith(mentioning: true),
        isTrue,
      );
      expect(
        MentionReplyRule.fromFlags(5).conflictsWith(mentioning: false),
        isFalse,
      );
      expect(
        MentionReplyRule.fromFlags(6).conflictsWith(mentioning: true),
        isFalse,
      );
      expect(
        MentionReplyRule.fromFlags(0).conflictsWith(mentioning: false),
        isFalse,
      );
    });
  });

  group('getDefaultReplyMention', () {
    test('returns false for own messages', () {
      expect(
        getDefaultReplyMention(isOwnMessage: true, guildId: '1', flags: 1),
        isFalse,
      );
    });

    test('returns false for direct messages', () {
      expect(
        getDefaultReplyMention(isOwnMessage: false, guildId: null, flags: 1),
        isFalse,
      );
    });

    test('follows the recipient default with or without a warning', () {
      for (final (int flags, bool mention) in <(int, bool)>[
        (1, true),
        (5, true),
        (2, false),
        (6, false),
      ]) {
        expect(
          getDefaultReplyMention(
            isOwnMessage: false,
            guildId: '1',
            flags: flags,
          ),
          mention,
          reason: 'flags $flags',
        );
      }
    });

    test('mentions when there is no preference', () {
      expect(
        getDefaultReplyMention(isOwnMessage: false, guildId: '1', flags: 0),
        isTrue,
      );
    });
  });

  group('mentionReplyPreferenceFromFlags', () {
    test('maps stored flags to settings values', () {
      expect(
        mentionReplyPreferenceFromFlags(5),
        MentionReplyPreferences.preferMentionNoWarning,
      );
      expect(
        mentionReplyPreferenceFromFlags(null),
        MentionReplyPreferences.noPreference,
      );
      expect(
        mentionReplyPreferenceFromFlags(3),
        MentionReplyPreferences.noPreference,
      );
    });
  });
}
