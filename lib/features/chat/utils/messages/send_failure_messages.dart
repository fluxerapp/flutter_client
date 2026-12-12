import 'package:fluxer_app/features/threads/data/api_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

const String apiErrorCodeCannotSendMessagesToUser =
    'CANNOT_SEND_MESSAGES_TO_USER';
const String apiErrorCodeUnclaimedAccountCannotSendDirectMessages =
    'UNCLAIMED_ACCOUNT_CANNOT_SEND_DIRECT_MESSAGES';
const String apiErrorCodeUnclaimedAccountCannotSendMessages =
    'UNCLAIMED_ACCOUNT_CANNOT_SEND_MESSAGES';
const String apiErrorCodeContentBlocked = 'CONTENT_BLOCKED';
const String apiErrorCodeNsfwEmojiStickerBlocked = 'NSFW_EMOJI_STICKER_BLOCKED';
const String apiErrorCodeNewConversationsLimited = 'NEW_CONVERSATIONS_LIMITED';
const String apiErrorCodeAccountLimited = 'ACCOUNT_LIMITED';
const String apiErrorCodePollsUnavailable = 'POLLS_UNAVAILABLE';

String formatPrivacyCommunicationSettingsPath(FluxerLocalizations l10n) {
  return '${l10n.quickSwitcherUserSettingsLabel} > '
      '${l10n.userSettingsNavPrivacyDashboard} > '
      '${l10n.privacyDashboardCommunicationSection}';
}

String? clientSystemMessageForSendError({
  required String? apiErrorCode,
  required FluxerLocalizations l10n,
  required bool selfHosted,
  String? apiMessage,
}) {
  switch (apiErrorCode) {
    case apiErrorCodeCannotSendMessagesToUser:
      return l10n.chatSendFailureDmRestricted(
        formatPrivacyCommunicationSettingsPath(l10n),
      );
    case apiErrorCodeUnclaimedAccountCannotSendDirectMessages:
      return l10n.chatSendFailureUnclaimedDm;
    case apiErrorCodeUnclaimedAccountCannotSendMessages:
      return l10n.chatSendFailureUnclaimedGeneral;
    case apiErrorCodeContentBlocked:
      return selfHosted
          ? l10n.chatSendFailureContentBlockedSelfHosted
          : l10n.chatSendFailureContentBlocked;
    case apiErrorCodeNsfwEmojiStickerBlocked:
      return l10n.chatSendFailureNsfwEmojiSticker;
    case apiErrorCodePollsUnavailable:
      return l10n.pollsUnavailable;
    case 'THREAD_LOCKED':
    case 'THREAD_ARCHIVED':
    case 'MAX_ACTIVE_THREADS':
      return threadApiErrorMessage(apiErrorCode: apiErrorCode, l10n: l10n);
    case apiErrorCodeNewConversationsLimited:
    case apiErrorCodeAccountLimited:
      return apiMessage == null || apiMessage.isEmpty ? null : apiMessage;
    default:
      return null;
  }
}
