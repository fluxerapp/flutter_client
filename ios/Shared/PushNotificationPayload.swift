import Foundation
import UserNotifications

struct PushConversationIdentity: Equatable {
  let senderName: String
  let groupName: String?
}

enum PushNotificationPayload {
  static let messageReplyCategoryId = "fluxer_message"
  static let groupDmTitleSuffix = " (Group DM)"
  static let messageReplyActionId = "fluxer_reply"
  static let messageMarkReadActionId = "fluxer_mark_read"

  static func canReply(from userInfo: [AnyHashable: Any]) -> Bool {
    if isClearPayload(from: userInfo) || isCallRingPayload(from: userInfo) {
      return false
    }
    return resolveChannelId(from: userInfo) != nil && replyMessageId(from: userInfo) != nil
  }

  static func resolveSenderIdentifier(from userInfo: [AnyHashable: Any]) -> String? {
    if let authorId = nonEmptyText(userInfo["author_id"]) {
      return authorId
    }
    if let data = userInfo["data"] as? [AnyHashable: Any],
      let authorId = nonEmptyText(data["author_id"])
    {
      return authorId
    }
    if let avatarUrl = NotificationPayloadMedia.resolveAvatarUrl(from: userInfo) {
      return senderId(fromAvatarUrl: avatarUrl)
    }
    return nil
  }

  static func senderId(fromAvatarUrl url: URL) -> String? {
    let parts = url.path.split(separator: "/").map(String.init)
    guard let avatarsIndex = parts.firstIndex(of: "avatars"),
      avatarsIndex + 1 < parts.count
    else {
      return nil
    }
    let candidate = parts[avatarsIndex + 1]
    if candidate.isEmpty || candidate.contains(".") {
      return nil
    }
    return candidate
  }

  static func replyMessageId(from userInfo: [AnyHashable: Any]) -> String? {
    if let messageId = nonEmptyText(userInfo["message_id"]) {
      return messageId
    }
    if let data = userInfo["data"] as? [AnyHashable: Any],
      let messageId = nonEmptyText(data["message_id"])
    {
      return messageId
    }
    return nil
  }

  static func resolveThreadIdentifier(from userInfo: [AnyHashable: Any]) -> String? {
    resolveChannelThreadIdentifier(from: userInfo)
  }

  static func resolveChannelThreadIdentifier(from userInfo: [AnyHashable: Any]) -> String? {
    if let aps = userInfo["aps"] as? [AnyHashable: Any],
      let threadId = nonEmptyText(aps["thread-id"])
    {
      return threadId
    }
    if let notificationTag = nonEmptyText(userInfo["notification_tag"]) {
      return notificationTag
    }
    if let data = userInfo["data"] as? [AnyHashable: Any],
      let notificationTag = nonEmptyText(data["notification_tag"])
    {
      return notificationTag
    }
    if let channelId = rawChannelId(from: userInfo) {
      return "channel:\(channelId)"
    }
    return nil
  }

  static func resolveConversationIdentity(
    from userInfo: [AnyHashable: Any],
    title: String,
    groupDmNames: [String: Any]? = storedGroupDmNames()
  ) -> PushConversationIdentity? {
    if payloadText("preview_kind", in: userInfo) == "mature" {
      return nil
    }
    let storedName = resolveStoredGroupDmName(from: userInfo, groupDmNames: groupDmNames)
    if let author = payloadText("author_name", in: userInfo) {
      return PushConversationIdentity(
        senderName: author,
        groupName: structuredGroupName(from: userInfo, storedGroupDmName: storedName)
      )
    }
    let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else {
      return nil
    }
    let groupName = trimmed.hasSuffix(groupDmTitleSuffix)
      ? storedName ?? groupDmLabel
      : resolveSpeakableGroupName(title: trimmed, userInfo: userInfo)
    guard groupName != nil, let open = trimmed.range(of: " (", options: .backwards) else {
      return PushConversationIdentity(senderName: trimmed, groupName: nil)
    }
    return PushConversationIdentity(
      senderName: String(trimmed[..<open.lowerBound]),
      groupName: groupName
    )
  }

  private static var groupDmLabel: String {
    NativeStrings.text("PUSH_GROUP_DM", "Group DM")
  }

  private static func structuredGroupName(
    from userInfo: [AnyHashable: Any],
    storedGroupDmName: String?
  ) -> String? {
    let name = payloadText("conversation_name", in: userInfo)
    switch payloadText("conversation_kind", in: userInfo) {
    case "guild":
      guard let name else {
        return payloadText("guild_name", in: userInfo)
      }
      guard let guild = payloadText("guild_name", in: userInfo) else {
        return "#\(name)"
      }
      return NativeStrings.format("PUSH_CHANNEL_IN_COMMUNITY", "#%1$@, %2$@", name, guild)
    case "group_dm":
      return name ?? storedGroupDmName ?? groupDmLabel
    default:
      return nil
    }
  }

  static func localizedPreviewBody(from userInfo: [AnyHashable: Any]) -> String? {
    let arg = payloadText("preview_arg", in: userInfo)
    switch payloadText("preview_kind", in: userInfo) {
    case "sticker":
      return arg.map { NativeStrings.format("PUSH_PREVIEW_STICKER_NAMED", "Sticker: %@", $0) }
        ?? NativeStrings.text("PUSH_PREVIEW_STICKER", "Sticker")
    case "stickers":
      return arg.map {
        NativeStrings.format(
          "PUSH_PREVIEW_STICKERS_NAMED",
          "Stickers: %@",
          ListFormatter.localizedString(byJoining: $0.components(separatedBy: "\n"))
        )
      } ?? NativeStrings.text("PUSH_PREVIEW_STICKERS", "Stickers")
    case "attachment":
      return arg.map { NativeStrings.format("PUSH_PREVIEW_ATTACHMENT_NAMED", "Attachment: %@", $0) }
        ?? NativeStrings.text("PUSH_PREVIEW_ATTACHMENT", "Attachment")
    case "mature":
      if payloadText("conversation_kind", in: userInfo) == "group_dm" {
        return NativeStrings.text("PUSH_PREVIEW_MATURE_GROUP_DM", "Message in an 18+ group DM")
      }
      return NativeStrings.text("PUSH_PREVIEW_MATURE", "Message in an 18+ channel")
    default:
      return isMediaWithoutText(userInfo)
        ? NativeStrings.text("PUSH_PREVIEW_ATTACHMENT", "Attachment")
        : nil
    }
  }

  static func resolveSpeakableGroupName(
    title: String,
    userInfo: [AnyHashable: Any]
  ) -> String? {
    if payloadText("parent_id", in: userInfo) != nil,
      let channelName = payloadText("channel_name", in: userInfo)
    {
      if title.hasSuffix(")"), let open = title.range(of: " (#\(channelName), ") {
        return String(
          title[title.index(open.lowerBound, offsetBy: 2)..<title.index(before: title.endIndex)])
      }
      return channelName
    }
    return resolveSpeakableGroupName(title: title)
  }

  static func resolveSpeakableGroupName(title: String) -> String? {
    if title.hasSuffix(groupDmTitleSuffix) {
      return groupDmLabel
    }
    guard let open = title.range(of: " (#", options: .backwards),
      let comma = title.range(of: ", ", range: open.upperBound..<title.endIndex),
      title.hasSuffix(")")
    else {
      return nil
    }
    let channelName = title[open.upperBound..<comma.lowerBound]
    if channelName.isEmpty {
      return nil
    }
    return String(channelName)
  }

  static func resolveMessageSentDate(from userInfo: [AnyHashable: Any]) -> Date? {
    guard let messageId = replyMessageId(from: userInfo) ?? resolveMessageId(from: userInfo),
      let sentMs = SnowflakeTime.timestampMs(from: messageId)
    else {
      return nil
    }
    let nowMs = Int64(Date().timeIntervalSince1970 * 1000)
    guard sentMs <= nowMs + 60_000 else {
      return nil
    }
    return Date(timeIntervalSince1970: TimeInterval(sentMs) / 1000)
  }

  static func resolveMessageId(
    from userInfo: [AnyHashable: Any],
    channelId: String? = nil
  ) -> String? {
    if let messageId = replyMessageId(from: userInfo) {
      return messageId
    }
    if let id = nonEmptyText(userInfo["id"]) {
      return id
    }
    if let data = userInfo["data"] as? [AnyHashable: Any],
      let id = nonEmptyText(data["id"])
    {
      return id
    }
    if let channelId, !channelId.isEmpty {
      if let messageId = messageIdFromPayloadTags(in: userInfo, channelId: channelId) {
        return messageId
      }
      if let threadId = resolveChannelThreadIdentifier(from: userInfo),
        let messageId = messageIdFromChannelTag(threadId, channelId: channelId)
      {
        return messageId
      }
    }
    return nil
  }

  static func messageIdFromChannelTag(_ tag: String, channelId: String) -> String? {
    let channelTag = "channel:\(channelId)"
    let prefix = "\(channelTag):"
    guard tag.hasPrefix(prefix) else {
      return nil
    }
    let messageId = String(tag.dropFirst(prefix.count))
    return messageId.isEmpty ? nil : messageId
  }

  static func deliveredNotificationIdentifiersToRemove(
    from notifications: [UNNotification],
    channelId: String,
    upToMessageId: String?
  ) -> [String] {
    let matched = notifications.filter {
      notificationMatchesChannel($0, channelId: channelId)
    }
    let entries = matched.map { notification -> (identifier: String, messageId: String?) in
      let messageId = resolveMessageIdForDeliveredNotification(
        notification.request.content,
        channelId: channelId
      )
      return (notification.request.identifier, messageId)
    }
    let unreadRemain = entries.contains { entry in
      !messageIsCoveredByAck(messageId: entry.messageId, upToMessageId: upToMessageId)
    }
    return entries.compactMap { entry in
      if entry.messageId == nil {
        return unreadRemain ? nil : entry.identifier
      }
      guard messageIsCoveredByAck(messageId: entry.messageId, upToMessageId: upToMessageId) else {
        return nil
      }
      return entry.identifier
    }
  }

  static func deliveredNotificationIdentifiers(
    from notifications: [UNNotification],
    channelId: String,
    messageIds: Set<String>
  ) -> [String] {
    notifications.compactMap { notification in
      guard notificationMatchesChannel(notification, channelId: channelId),
        let messageId = resolveMessageIdForDeliveredNotification(
          notification.request.content,
          channelId: channelId
        ),
        messageIds.contains(messageId)
      else {
        return nil
      }
      return notification.request.identifier
    }
  }

  private static func resolveMessageIdForDeliveredNotification(
    _ content: UNNotificationContent,
    channelId: String
  ) -> String? {
    if let messageId = resolveMessageId(from: content.userInfo, channelId: channelId) {
      return messageId
    }
    let threadId = content.threadIdentifier
    if !threadId.isEmpty,
      let messageId = messageIdFromChannelTag(threadId, channelId: channelId)
    {
      return messageId
    }
    return nil
  }

  static func resolveNotificationIdentifier(from userInfo: [AnyHashable: Any]) -> String {
    resolveMessageId(from: userInfo) ?? UUID().uuidString
  }

  static func hasApsAlert(_ userInfo: [AnyHashable: Any]) -> Bool {
    guard let aps = userInfo["aps"] as? [AnyHashable: Any] else {
      return false
    }
    return aps["alert"] != nil
  }

  static func isCallRingPayload(from userInfo: [AnyHashable: Any]) -> Bool {
    if isCallRingValue(userInfo["type"]) {
      return true
    }
    if let data = userInfo["data"] as? [AnyHashable: Any], isCallRingValue(data["type"]) {
      return true
    }
    return false
  }

  static func isCallAlert(from userInfo: [AnyHashable: Any]) -> Bool {
    if isCallRingPayload(from: userInfo) {
      return true
    }
    if isClearPayload(from: userInfo) || replyMessageId(from: userInfo) == nil {
      return false
    }
    return payloadText("body", in: userInfo) == nil && !isMediaWithoutText(userInfo)
  }

  private static func isMediaWithoutText(_ userInfo: [AnyHashable: Any]) -> Bool {
    guard payloadText("body", in: userInfo) == nil,
      let hasMedia = payloadText("has_media", in: userInfo)?.lowercased()
    else {
      return false
    }
    return hasMedia == "true" || hasMedia == "1"
  }

  static func hasDisplayableAlert(title: String, body: String) -> Bool {
    return !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
      || !body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
  }

  static func resolvedAlertBody(
    decryptedBody: String?,
    currentBody: String,
    fallback: String
  ) -> String {
    if let decryptedBody {
      let trimmed = decryptedBody.trimmingCharacters(in: .whitespacesAndNewlines)
      if !trimmed.isEmpty {
        return decryptedBody
      }
    }
    let trimmedCurrent = currentBody.trimmingCharacters(in: .whitespacesAndNewlines)
    if !trimmedCurrent.isEmpty {
      return currentBody
    }
    let trimmedFallback = fallback.trimmingCharacters(in: .whitespacesAndNewlines)
    return trimmedFallback.isEmpty ? currentBody : fallback
  }

  static func isClearPayload(from userInfo: [AnyHashable: Any]) -> Bool {
    if isClearValue(userInfo["type"]) || isClearValue(userInfo["action"]) {
      return true
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      if isClearValue(data["type"]) || isClearValue(data["action"]) {
        return true
      }
    }
    if let notification = userInfo["notification"] as? [AnyHashable: Any] {
      if isClearValue(notification["type"]) || isClearValue(notification["action"]) {
        return true
      }
      if let data = notification["data"] as? [AnyHashable: Any] {
        if isClearValue(data["type"]) || isClearValue(data["action"]) {
          return true
        }
      }
    }
    return false
  }

  static let messageNotificationSoundFileName = "message.caf"
  static let directMessageNotificationSoundFileName = "direct_message.caf"

  static func isDmPayload(from userInfo: [AnyHashable: Any]) -> Bool {
    guard let guildId = resolveGuildId(from: userInfo) else {
      return true
    }
    return guildId == "@me" || guildId == "null"
  }

  static func resolveGuildId(from userInfo: [AnyHashable: Any]) -> String? {
    if let guildId = userInfo["guild_id"] as? String, !guildId.isEmpty {
      return guildId
    }
    if let data = userInfo["data"] as? [AnyHashable: Any],
      let guildId = data["guild_id"] as? String, !guildId.isEmpty
    {
      return guildId
    }
    return nil
  }

  static let appGroupSuiteName = "group.com.fluxer"
  static let notificationSoundSettingsKey = "fluxer_push_notification_sounds"
  static let messageSoundSettingKey = "message"
  static let directMessageSoundSettingKey = "direct_message"

  static func targetUserId(from userInfo: [AnyHashable: Any]) -> String? {
    if let userId = nonEmptyText(userInfo["target_user_id"]) {
      return userId
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      return nonEmptyText(data["target_user_id"])
    }
    return nil
  }

  static func isNotificationSoundEnabled(
    from userInfo: [AnyHashable: Any],
    soundSettings: [String: Any]?
  ) -> Bool {
    guard let userId = targetUserId(from: userInfo),
      let account = soundSettings?[userId] as? [String: Any]
    else {
      return true
    }
    let key = isDmPayload(from: userInfo)
      ? directMessageSoundSettingKey
      : messageSoundSettingKey
    return account[key] as? Bool ?? true
  }

  static func storedNotificationSoundSettings() -> [String: Any]? {
    return UserDefaults(suiteName: appGroupSuiteName)?
      .dictionary(forKey: notificationSoundSettingsKey)
  }

  static func storeNotificationSoundSettings(
    userId: String,
    message: Bool,
    directMessage: Bool
  ) {
    guard let defaults = UserDefaults(suiteName: appGroupSuiteName) else {
      return
    }
    var settings = defaults.dictionary(forKey: notificationSoundSettingsKey) ?? [:]
    settings[userId] = [
      messageSoundSettingKey: message,
      directMessageSoundSettingKey: directMessage,
    ]
    defaults.set(settings, forKey: notificationSoundSettingsKey)
  }

  static let notificationSoundCooldownKey = "fluxer_push_sound_cooldown_ms"
  static let notificationSoundLastAtKey = "fluxer_push_sound_last_at"
  static let defaultNotificationSoundCooldownMs: Double = 120_000
  private static let notificationSoundLastAtLock = NSLock()

  static func storeNotificationSoundCooldown(ms: Double) {
    UserDefaults(suiteName: appGroupSuiteName)?
      .set(ms, forKey: notificationSoundCooldownKey)
  }

  static func storedNotificationSoundCooldownMs(
    defaults: UserDefaults? = UserDefaults(suiteName: appGroupSuiteName)
  ) -> Double {
    guard let value = defaults?.object(forKey: notificationSoundCooldownKey) as? NSNumber else {
      return defaultNotificationSoundCooldownMs
    }
    return value.doubleValue
  }

  static func isNotificationSoundCoolingDown(
    lastSoundAtMs: Double?,
    nowMs: Double,
    cooldownMs: Double
  ) -> Bool {
    guard cooldownMs > 0, let lastSoundAtMs else {
      return false
    }
    let elapsedMs = nowMs - lastSoundAtMs
    return elapsedMs >= 0 && elapsedMs < cooldownMs
  }

  static func claimNotificationSound(
    channelId: String,
    nowMs: Double = Date().timeIntervalSince1970 * 1000,
    defaults: UserDefaults? = UserDefaults(suiteName: appGroupSuiteName)
  ) -> Bool {
    guard let defaults else {
      return true
    }
    let cooldownMs = storedNotificationSoundCooldownMs(defaults: defaults)
    guard cooldownMs > 0 else {
      return true
    }
    notificationSoundLastAtLock.lock()
    defer { notificationSoundLastAtLock.unlock() }
    var lastSoundAt = defaults.dictionary(forKey: notificationSoundLastAtKey) as? [String: Double] ?? [:]
    if isNotificationSoundCoolingDown(
      lastSoundAtMs: lastSoundAt[channelId],
      nowMs: nowMs,
      cooldownMs: cooldownMs
    ) {
      return false
    }
    lastSoundAt = lastSoundAt.filter { nowMs - $0.value < cooldownMs }
    lastSoundAt[channelId] = nowMs
    defaults.set(lastSoundAt, forKey: notificationSoundLastAtKey)
    return true
  }

  static func resetNotificationSoundCooldown(
    channelId: String,
    defaults: UserDefaults? = UserDefaults(suiteName: appGroupSuiteName)
  ) {
    guard let defaults else {
      return
    }
    notificationSoundLastAtLock.lock()
    defer { notificationSoundLastAtLock.unlock() }
    guard var lastSoundAt = defaults.dictionary(forKey: notificationSoundLastAtKey),
      lastSoundAt[channelId] != nil
    else {
      return
    }
    lastSoundAt.removeValue(forKey: channelId)
    defaults.set(lastSoundAt, forKey: notificationSoundLastAtKey)
  }

  static func resetAllNotificationSoundCooldowns(
    defaults: UserDefaults? = UserDefaults(suiteName: appGroupSuiteName)
  ) {
    notificationSoundLastAtLock.lock()
    defer { notificationSoundLastAtLock.unlock() }
    defaults?.removeObject(forKey: notificationSoundLastAtKey)
  }

  static let groupDmNamesKey = "fluxer_push_group_dm_names"

  static func storedGroupDmNames() -> [String: Any]? {
    return UserDefaults(suiteName: appGroupSuiteName)?
      .dictionary(forKey: groupDmNamesKey)
  }

  static func storeGroupDmNames(userId: String, names: [String: String]) {
    guard let defaults = UserDefaults(suiteName: appGroupSuiteName) else {
      return
    }
    var stored = defaults.dictionary(forKey: groupDmNamesKey) ?? [:]
    stored[userId] = names
    defaults.set(stored, forKey: groupDmNamesKey)
  }

  static func resolveStoredGroupDmName(
    from userInfo: [AnyHashable: Any],
    groupDmNames: [String: Any]?
  ) -> String? {
    guard let userId = targetUserId(from: userInfo),
      let channelId = resolveChannelId(from: userInfo),
      let names = groupDmNames?[userId] as? [String: String]
    else {
      return nil
    }
    return nonEmptyText(names[channelId])
  }

  static func resolveNotificationSound(
    from userInfo: [AnyHashable: Any],
    soundSettings: [String: Any]? = nil
  ) -> UNNotificationSound? {
    if isClearPayload(from: userInfo) || isCallRingPayload(from: userInfo) {
      return nil
    }
    if !isNotificationSoundEnabled(from: userInfo, soundSettings: soundSettings) {
      return nil
    }
    let soundFileName = isDmPayload(from: userInfo)
      ? directMessageNotificationSoundFileName
      : messageNotificationSoundFileName
    return UNNotificationSound(named: UNNotificationSoundName(rawValue: soundFileName))
  }

  static func resolveChannelId(from userInfo: [AnyHashable: Any]) -> String? {
    if let channelId = rawChannelId(from: userInfo) {
      return channelId
    }
    if let threadId = resolveChannelThreadIdentifier(from: userInfo),
      threadId.hasPrefix("channel:")
    {
      let suffix = String(threadId.dropFirst("channel:".count))
      let channelPart = suffix.split(separator: ":", maxSplits: 1).first.map(String.init) ?? ""
      if !channelPart.isEmpty {
        return channelPart
      }
    }
    if let url = resolveNavigationUrl(from: userInfo) {
      return extractChannelId(from: url)
    }
    return nil
  }

  static func resolveNavigationUrl(from userInfo: [AnyHashable: Any]) -> String? {
    if let url = userInfo["url"] as? String, !url.isEmpty {
      return url
    }
    if let navigate = userInfo["navigate"] as? String, !navigate.isEmpty {
      return navigate
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      if let url = data["url"] as? String, !url.isEmpty {
        return url
      }
      if let navigate = data["navigate"] as? String, !navigate.isEmpty {
        return navigate
      }
    }
    return nil
  }

  static func extractChannelId(from path: String) -> String? {
    var normalized = path.trimmingCharacters(in: .whitespacesAndNewlines)
    if normalized.hasPrefix("http://") || normalized.hasPrefix("https://"),
      let url = URL(string: normalized)
    {
      normalized = url.path
    }
    if !normalized.hasPrefix("/") {
      normalized = "/\(normalized)"
    }
    guard normalized.hasPrefix("/channels/") else {
      return nil
    }
    let parts = normalized.split(separator: "/").map(String.init)
    guard parts.count >= 3 else {
      return nil
    }
    if parts[1] == "@me" || parts[1] == "@favorites" {
      return parts[2]
    }
    if parts[2] == "members" {
      return nil
    }
    return parts[2]
  }

  static func messageIsCoveredByAck(messageId: String?, upToMessageId: String?) -> Bool {
    guard let upToMessageId, !upToMessageId.isEmpty else {
      return true
    }
    guard let messageId, !messageId.isEmpty else {
      return false
    }
    return compareNumericIds(messageId, upToMessageId) <= 0
  }

  static func notificationMatchesChannel(
    _ notification: UNNotification,
    channelId: String
  ) -> Bool {
    let userInfo = notification.request.content.userInfo
    if let resolvedChannelId = resolveChannelId(from: userInfo) {
      return resolvedChannelId == channelId
    }
    let channelTag = "channel:\(channelId)"
    let contentThread = notification.request.content.threadIdentifier
    if contentThread == channelTag ||
      contentThread == channelId ||
      contentThread.hasPrefix("\(channelTag):")
    {
      return true
    }
    if let threadId = resolveChannelThreadIdentifier(from: userInfo),
      threadId == channelTag ||
      threadId == channelId ||
      threadId.hasPrefix("\(channelTag):")
    {
      return true
    }
    if let tag = nonEmptyText(userInfo["tag"]) ?? nonEmptyText(userInfo["notification_tag"]) {
      if tag == channelTag || tag.hasPrefix("\(channelTag):") {
        return true
      }
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      if let tag = nonEmptyText(data["tag"]) ?? nonEmptyText(data["notification_tag"]) {
        if tag == channelTag || tag.hasPrefix("\(channelTag):") {
          return true
        }
      }
    }
    return false
  }

  private static func payloadText(_ key: String, in userInfo: [AnyHashable: Any]) -> String? {
    if let value = nonEmptyText(userInfo[key]) {
      return value
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      return nonEmptyText(data[key])
    }
    return nil
  }

  private static func messageIdFromPayloadTags(
    in userInfo: [AnyHashable: Any],
    channelId: String
  ) -> String? {
    for key in ["tag", "notification_tag"] {
      if let tag = nonEmptyText(userInfo[key]),
        let messageId = messageIdFromChannelTag(tag, channelId: channelId)
      {
        return messageId
      }
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      for key in ["tag", "notification_tag"] {
        if let tag = nonEmptyText(data[key]),
          let messageId = messageIdFromChannelTag(tag, channelId: channelId)
        {
          return messageId
        }
      }
    }
    return nil
  }

  private static func rawChannelId(from userInfo: [AnyHashable: Any]) -> String? {
    if let channelId = nonEmptyText(userInfo["channel_id"]) {
      return channelId
    }
    if let data = userInfo["data"] as? [AnyHashable: Any] {
      return nonEmptyText(data["channel_id"])
    }
    return nil
  }

  private static func compareNumericIds(_ lhs: String, _ rhs: String) -> Int {
    let left = stripLeadingZeros(lhs)
    let right = stripLeadingZeros(rhs)
    if left.count != right.count {
      return left.count < right.count ? -1 : 1
    }
    if left == right {
      return 0
    }
    return left < right ? -1 : 1
  }

  private static func stripLeadingZeros(_ value: String) -> String {
    let stripped = value.drop { $0 == "0" }
    return stripped.isEmpty ? "0" : String(stripped)
  }

  private static func isCallRingValue(_ value: Any?) -> Bool {
    guard let string = value as? String else {
      return false
    }
    return string == "call_ring"
  }

  private static func isClearValue(_ value: Any?) -> Bool {
    guard let string = nonEmptyText(value) else {
      return false
    }
    return string == "notification_clear" || string == "clear_channel"
  }

  static func parseBadgeCount(_ value: Any?) -> Int? {
    guard let text = nonEmptyText(value) else {
      return nil
    }
    return Int(text)
  }

  static func resolveBadgeCount(from userInfo: [AnyHashable: Any]) -> Int? {
    let raw = userInfo["badge_count"]
      ?? (userInfo["data"] as? [AnyHashable: Any])?["badge_count"]
    guard let count = parseBadgeCount(raw) else {
      return nil
    }
    return max(count, 0)
  }

  private static func nonEmptyText(_ value: Any?) -> String? {
    if let text = value as? String {
      let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
      return trimmed.isEmpty ? nil : trimmed
    }
    if let int = value as? Int {
      return String(int)
    }
    if let number = value as? NSNumber {
      return number.stringValue
    }
    return nil
  }
}
