import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';

import '../../../../helpers/test_l10n.dart';

void main() {
  test('time left uses the largest whole unit', () {
    String left(Duration value) => formatPollTimeLeft(testL10n, value);

    expect(left(const Duration(seconds: 59)), testL10n.pollLessThanAMinuteLeft);
    expect(left(const Duration(minutes: 1)), testL10n.pollMinutesLeft(1));
    expect(
      left(const Duration(minutes: 59, seconds: 59)),
      testL10n.pollMinutesLeft(59),
    );
    expect(left(const Duration(hours: 1)), testL10n.pollHoursLeft(1));
    expect(left(const Duration(hours: 47)), testL10n.pollDaysLeft(1));
    expect(left(const Duration(days: 7)), testL10n.pollDaysLeft(7));
  });

  test('the clock wakes up when the label changes', () {
    const Duration margin = Duration(milliseconds: 1);
    expect(
      pollTimerDelay(const Duration(seconds: 30)),
      const Duration(seconds: 30) + margin,
    );
    expect(
      pollTimerDelay(const Duration(minutes: 5, seconds: 20)),
      const Duration(seconds: 20) + margin,
    );
    expect(
      pollTimerDelay(const Duration(days: 2, hours: 3)),
      const Duration(hours: 3) + margin,
    );
    expect(pollTimerDelay(const Duration(seconds: -5)), margin);
  });

  test('durations and percentages', () {
    expect(formatPollDuration(testL10n, 4), testL10n.pollDurationHours(4));
    expect(formatPollDuration(testL10n, 24), testL10n.pollDurationDays(1));
    expect(formatPollDuration(testL10n, 168), testL10n.pollDurationWeeks(1));
    expect(formatPollPercent('en', pollPercent(5, 8)), '63%');
    expect(formatPollPercent('en', pollPercent(0, 0)), '0%');
  });

  test('subtext poll text drops its marker', () {
    expect(splitPollSubtext('-# small print'), (
      text: 'small print',
      subtext: true,
    ));
    expect(splitPollSubtext('Lunch -# now'), (
      text: 'Lunch -# now',
      subtext: false,
    ));
  });

  test('plain poll text names emojis and hides spoilers', () {
    expect(
      pollPlainText('-# **Lunch** <:blob:123> at `noon`', testL10n),
      'Lunch :blob: at noon',
    );
    expect(
      pollPlainText('Who ||wins||?', testL10n),
      'Who ${testL10n.chatAttachmentSpoiler}?',
    );
  });

  test('plain poll text reads mention names', () {
    expect(
      pollPlainText(
        'Ask <@1> in <#2> or <@&3>',
        testL10n,
        userName: (String id) => 'Ana',
        channelName: (String id) => 'general',
        roleName: (String id) => 'Mods',
      ),
      'Ask @Ana in #general or @Mods',
    );
  });

  test('plain poll text keeps heading, list and quote markers', () {
    expect(pollPlainText('# Best **pizza**', testL10n), '# Best pizza');
    expect(pollPlainText('> quoted', testL10n), '> quoted');
    expect(pollPlainText('- item', testL10n), '- item');
    expect(pollPlainText('Lunch\n-# soon', testL10n), 'Lunch soon');
  });
}
