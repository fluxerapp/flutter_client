import 'package:fluxer_dart/constants.dart';

bool isFriendlyBot(int userFlags) {
  return (userFlags & UserFlagBits.friendlyBot) != 0;
}

bool isFriendlyBotManualApproval(int userFlags) {
  return (userFlags & UserFlagBits.friendlyBotManualApproval) != 0;
}

int applyFriendlyBotFlags({
  required int flags,
  required bool friendlyBot,
  required bool manualApproval,
}) {
  var next = flags;
  if (friendlyBot) {
    next |= UserFlagBits.friendlyBot;
  } else {
    next &= ~UserFlagBits.friendlyBot;
  }
  if (manualApproval && friendlyBot) {
    next |= UserFlagBits.friendlyBotManualApproval;
  } else {
    next &= ~UserFlagBits.friendlyBotManualApproval;
  }
  return next;
}

bool isServerSpammer(int userFlags) {
  return (userFlags & UserFlagBits.spammer) != 0;
}
