import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:intl/intl.dart';

const Duration _kMaxPollTimerDelay = Duration(days: 24);

final RegExp _kPollSubtextMarker = RegExp(r'^-#\s+');

({String text, bool subtext}) splitPollSubtext(String text) {
  final Match? marker = _kPollSubtextMarker.firstMatch(text);
  return marker == null
      ? (text: text, subtext: false)
      : (text: text.substring(marker.end), subtext: true);
}

String pollPlainText(
  String text,
  FluxerLocalizations l10n, {
  MessageMentionNameResolver? userName,
  MessageMentionNameResolver? roleName,
  MessageMentionNameResolver? channelName,
  bool readSpoilers = false,
}) => plainTextFromMessageContent(
  splitPollSubtext(text).text,
  l10n,
  userName: userName,
  roleName: roleName,
  channelName: channelName,
  readSpoilers: readSpoilers,
  stripBlocks: false,
);

double pollPercent(int votes, int total) => total > 0 ? votes / total * 100 : 0;

String formatPollPercent(String locale, double percent) =>
    NumberFormat.percentPattern(locale).format(percent.round() / 100);

String formatPollTimeLeft(FluxerLocalizations l10n, Duration remaining) {
  if (remaining < const Duration(minutes: 1)) {
    return l10n.pollLessThanAMinuteLeft;
  }
  if (remaining < const Duration(hours: 1)) {
    return l10n.pollMinutesLeft(remaining.inMinutes);
  }
  if (remaining < const Duration(days: 1)) {
    return l10n.pollHoursLeft(remaining.inHours);
  }
  return l10n.pollDaysLeft(remaining.inDays);
}

Duration pollTimerDelay(Duration remaining) {
  const Duration margin = Duration(milliseconds: 1);
  if (remaining <= const Duration(minutes: 1)) {
    return (remaining.isNegative ? Duration.zero : remaining) + margin;
  }
  final Duration unit = remaining < const Duration(hours: 1)
      ? const Duration(minutes: 1)
      : remaining < const Duration(days: 1)
      ? const Duration(hours: 1)
      : const Duration(days: 1);
  final Duration delay =
      Duration(microseconds: remaining.inMicroseconds % unit.inMicroseconds) +
      margin;
  return delay > _kMaxPollTimerDelay ? _kMaxPollTimerDelay : delay;
}

String formatPollDuration(FluxerLocalizations l10n, int hours) {
  if (hours % 168 == 0) {
    return l10n.pollDurationWeeks(hours ~/ 168);
  }
  if (hours % 24 == 0) {
    return l10n.pollDurationDays(hours ~/ 24);
  }
  return l10n.pollDurationHours(hours);
}
