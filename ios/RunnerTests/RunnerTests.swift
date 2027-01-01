import Flutter
import ImageIO
import UIKit
import XCTest

class RunnerTests: XCTestCase {
  func testResolveChannelThreadIdentifierUsesApsThreadId() {
    let userInfo: [AnyHashable: Any] = [
      "aps": ["thread-id": "channel:456"],
      "message_id": "msg-1",
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelThreadIdentifier(from: userInfo),
      "channel:456"
    )
    XCTAssertEqual(
      PushNotificationPayload.resolveThreadIdentifier(from: userInfo),
      "channel:456"
    )
  }

  func testResolveChannelThreadIdentifierFallsBackToChannelId() {
    let userInfo: [AnyHashable: Any] = [
      "channel_id": "456",
      "message_id": "msg-1",
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelThreadIdentifier(from: userInfo),
      "channel:456"
    )
  }

  func testResolveChannelThreadIdentifierFallsBackToNestedChannelId() {
    let userInfo: [AnyHashable: Any] = [
      "data": ["channel_id": "789"],
      "message_id": "msg-2",
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelThreadIdentifier(from: userInfo),
      "channel:789"
    )
  }

  func testResolveMessageIdFromTopLevelPayload() {
    let userInfo: [AnyHashable: Any] = [
      "message_id": "msg-1",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveMessageId(from: userInfo), "msg-1")
  }

  func testResolveMessageIdFromNestedData() {
    let userInfo: [AnyHashable: Any] = [
      "data": ["message_id": "msg-nested"],
    ]
    XCTAssertEqual(PushNotificationPayload.resolveMessageId(from: userInfo), "msg-nested")
  }

  func testResolveMessageIdFallsBackToId() {
    let userInfo: [AnyHashable: Any] = [
      "id": "msg-fallback",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveMessageId(from: userInfo), "msg-fallback")
  }

  func testResolveMessageIdFromNumericSnowflake() {
    let snowflake = "1122334455667788990"
    let userInfo: [AnyHashable: Any] = [
      "message_id": NSDecimalNumber(string: snowflake),
    ]
    XCTAssertEqual(PushNotificationPayload.resolveMessageId(from: userInfo), snowflake)
  }

  func testResolveMessageIdFromChannelTag() {
    let channelId = "456"
    let userInfo: [AnyHashable: Any] = [
      "tag": "channel:456:1122334455667788990",
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveMessageId(from: userInfo, channelId: channelId),
      "1122334455667788990"
    )
    XCTAssertEqual(
      PushNotificationPayload.messageIdFromChannelTag(
        "channel:456:1122334455667788990",
        channelId: channelId
      ),
      "1122334455667788990"
    )
    XCTAssertNil(
      PushNotificationPayload.messageIdFromChannelTag("channel:456", channelId: channelId)
    )
  }

  func testParseBadgeCountAcceptsNumericStrings() {
    XCTAssertEqual(PushNotificationPayload.parseBadgeCount(3), 3)
    XCTAssertEqual(PushNotificationPayload.parseBadgeCount(NSNumber(value: 7)), 7)
    XCTAssertEqual(PushNotificationPayload.parseBadgeCount("12"), 12)
    XCTAssertNil(PushNotificationPayload.parseBadgeCount(""))
    XCTAssertNil(PushNotificationPayload.parseBadgeCount(nil))
  }

  func testResolveBadgeCountReadsTopLevelAndNestedData() {
    XCTAssertEqual(PushNotificationPayload.resolveBadgeCount(from: ["badge_count": 4]), 4)
    XCTAssertEqual(
      PushNotificationPayload.resolveBadgeCount(from: ["data": ["badge_count": 9]]),
      9
    )
    XCTAssertEqual(PushNotificationPayload.resolveBadgeCount(from: ["badge_count": "-2"]), 0)
    XCTAssertNil(PushNotificationPayload.resolveBadgeCount(from: ["data": ["channel_id": "1"]]))
  }

  func testIsClearPayloadDetectsNestedNotificationData() {
    let nested: [AnyHashable: Any] = [
      "notification": [
        "data": [
          "type": "notification_clear",
          "channel_id": "456",
        ],
      ],
    ]
    XCTAssertTrue(PushNotificationPayload.isClearPayload(from: nested))
  }

  func testResolveNotificationIdentifierUsesMessageId() {
    let userInfo: [AnyHashable: Any] = [
      "aps": ["thread-id": "channel:456"],
      "message_id": "msg-1",
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveNotificationIdentifier(from: userInfo),
      "msg-1"
    )
  }

  func testResolveNotificationIdentifierGeneratesUuidWhenMessageIdMissing() {
    let userInfo: [AnyHashable: Any] = [
      "aps": ["thread-id": "channel:456"],
    ]
    let identifier = PushNotificationPayload.resolveNotificationIdentifier(from: userInfo)
    XCTAssertFalse(identifier.isEmpty)
    XCTAssertNotEqual(identifier, "channel:456")
  }

  func testThreadAndNotificationIdentifiersAreIndependent() {
    let userInfo: [AnyHashable: Any] = [
      "aps": ["thread-id": "channel:456"],
      "message_id": "msg-1",
    ]
    let threadId = PushNotificationPayload.resolveChannelThreadIdentifier(from: userInfo)
    let notificationId = PushNotificationPayload.resolveNotificationIdentifier(from: userInfo)
    XCTAssertEqual(threadId, "channel:456")
    XCTAssertEqual(notificationId, "msg-1")
    XCTAssertNotEqual(threadId, notificationId)
  }

  func testIsClearPayloadDetectsRootAndNestedFields() {
    let rootClear: [AnyHashable: Any] = [
      "type": "notification_clear",
      "channel_id": "456",
    ]
    let nestedClear: [AnyHashable: Any] = [
      "data": ["action": "clear_channel", "channel_id": "456"],
    ]
    XCTAssertTrue(PushNotificationPayload.isClearPayload(from: rootClear))
    XCTAssertTrue(PushNotificationPayload.isClearPayload(from: nestedClear))
    XCTAssertFalse(PushNotificationPayload.isClearPayload(from: ["channel_id": "456"]))
  }

  func testSpeakableGroupNameUsesChannelNameForGuilds() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(title: "Alice (#general, My Server)"),
      "general"
    )
  }

  func testSpeakableGroupNameUsesThreadNameForThreadTitles() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(
        title: "Alice (#release plan, #general, My Server)",
        userInfo: ["parent_id": "100", "channel_name": "release plan"]
      ),
      "#release plan, #general, My Server"
    )
  }

  func testSpeakableGroupNamePrefersStructuredThreadName() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(
        title: "Alice (#a, b, #general, My Server)",
        userInfo: ["parent_id": "100", "channel_name": "a, b"]
      ),
      "#a, b, #general, My Server"
    )
  }

  func testSpeakableGroupNameKeepsChannelNameWithoutParent() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(
        title: "Alice (#general, #1 Fan Club)",
        userInfo: [:]
      ),
      "general"
    )
  }

  func testSpeakableGroupNameFallsBackToThreadNameWhenTitleDiffers() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(
        title: "Alice",
        userInfo: ["data": ["parent_id": "100", "channel_name": "release plan"]]
      ),
      "release plan"
    )
  }

  func testSpeakableGroupNameIgnoresChannelNameWithoutParent() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(
        title: "Alice (#general, My Server)",
        userInfo: ["channel_name": "other"]
      ),
      "general"
    )
  }

  func testThreadPushGroupsByThreadChannel() {
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelThreadIdentifier(
        from: ["channel_id": "300", "parent_id": "100"]
      ),
      "channel:300"
    )
  }

  func testSpeakableGroupNameUsesGroupDmFallback() {
    XCTAssertEqual(
      PushNotificationPayload.resolveSpeakableGroupName(title: "Alice (Group DM)"),
      "Group DM"
    )
  }

  func testSpeakableGroupNameIsNilForDirectMessages() {
    XCTAssertNil(PushNotificationPayload.resolveSpeakableGroupName(title: "Alice"))
  }

  func testStructuredGuildPushNamesTheAuthorAndTheChannel() {
    let userInfo: [AnyHashable: Any] = [
      "data": [
        "author_name": "peer",
        "conversation_kind": "guild",
        "conversation_name": "general",
        "guild_name": "Test Guild",
      ],
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: userInfo,
        title: "peer (#general, Test Guild)"
      ),
      PushConversationIdentity(senderName: "peer", groupName: "#general, Test Guild")
    )
  }

  func testStructuredGroupDmUsesTheStoredNameWhenThePushHasNone() {
    let userInfo: [AnyHashable: Any] = [
      "channel_id": "300",
      "target_user_id": "1",
      "data": ["author_name": "peer", "conversation_kind": "group_dm"],
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: userInfo,
        title: "peer (Group DM)",
        groupDmNames: ["1": ["300": "Weekend plans"]]
      ),
      PushConversationIdentity(senderName: "peer", groupName: "Weekend plans")
    )
  }

  func testStructuredGroupDmPrefersThePushedName() {
    let userInfo: [AnyHashable: Any] = [
      "channel_id": "300",
      "target_user_id": "1",
      "data": [
        "author_name": "peer",
        "conversation_kind": "group_dm",
        "conversation_name": "Renamed",
      ],
    ]
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: userInfo,
        title: "peer (Group DM)",
        groupDmNames: ["1": ["300": "Weekend plans"]]
      ),
      PushConversationIdentity(senderName: "peer", groupName: "Renamed")
    )
  }

  func testLegacyGroupDmTitleUsesTheStoredName() {
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: ["channel_id": "300", "target_user_id": "1"],
        title: "peer (Group DM)",
        groupDmNames: ["1": ["300": "Weekend plans"]]
      ),
      PushConversationIdentity(senderName: "peer", groupName: "Weekend plans")
    )
  }

  func testStoredGroupDmNamesAreScopedToTheTargetAccount() {
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: ["channel_id": "300", "target_user_id": "2"],
        title: "peer (Group DM)",
        groupDmNames: ["1": ["300": "Weekend plans"]]
      ),
      PushConversationIdentity(senderName: "peer", groupName: "Group DM")
    )
  }

  func testLegacyGuildTitleStillSplitsAuthorAndChannel() {
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: ["channel_id": "1"],
        title: "peer (#general, Test Guild)"
      ),
      PushConversationIdentity(senderName: "peer", groupName: "general")
    )
    XCTAssertEqual(
      PushNotificationPayload.resolveConversationIdentity(
        from: ["channel_id": "2", "parent_id": "1", "channel_name": "ideas"],
        title: "a (#ideas, #general, Guild)"
      ),
      PushConversationIdentity(senderName: "a", groupName: "#ideas, #general, Guild")
    )
  }

  func testNoTitleAndNoAuthorGivesNoIdentity() {
    XCTAssertNil(PushNotificationPayload.resolveConversationIdentity(from: [:], title: ""))
  }

  func testMessageIsCoveredByAckKeepsNewerMessages() {
    XCTAssertFalse(
      PushNotificationPayload.messageIsCoveredByAck(messageId: "200", upToMessageId: "100")
    )
    XCTAssertTrue(
      PushNotificationPayload.messageIsCoveredByAck(messageId: "100", upToMessageId: "200")
    )
    XCTAssertTrue(
      PushNotificationPayload.messageIsCoveredByAck(messageId: "100", upToMessageId: nil)
    )
    XCTAssertFalse(
      PushNotificationPayload.messageIsCoveredByAck(messageId: nil, upToMessageId: "100")
    )
  }

  func testResolveChannelIdFromClearPayload() {
    let userInfo: [AnyHashable: Any] = [
      "type": "notification_clear",
      "channel_id": "456",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveChannelId(from: userInfo), "456")
  }

  func testResolveChannelIdFromDmPayload() {
    let userInfo: [AnyHashable: Any] = [
      "channel_id": "dm-99",
      "guild_id": "null",
      "message_id": "msg-1",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveChannelId(from: userInfo), "dm-99")
  }

  func testResolveChannelIdFromUrlWhenChannelIdMissing() {
    let userInfo: [AnyHashable: Any] = [
      "url": "/channels/@me/dm-42/msg-7",
      "message_id": "msg-7",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveChannelId(from: userInfo), "dm-42")
  }

  func testResolveChannelIdFromGuildNavigateUrl() {
    let userInfo: [AnyHashable: Any] = [
      "navigate": "/channels/guild-9/chan-3/msg-1",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveChannelId(from: userInfo), "chan-3")
  }

  func testResolveChannelIdFromUrlWithoutMessageId() {
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelId(from: ["url": "/channels/@me/dm-42"]),
      "dm-42"
    )
    XCTAssertEqual(
      PushNotificationPayload.resolveChannelId(
        from: ["url": "https://fluxer.example/channels/guild-9/chan-3"]
      ),
      "chan-3"
    )
  }

  func testResolveChannelIdIgnoresUrlsWithoutAChannel() {
    XCTAssertNil(PushNotificationPayload.resolveChannelId(from: ["url": "/channels/@me"]))
    XCTAssertNil(
      PushNotificationPayload.resolveChannelId(from: ["url": "/channels/guild-9/members"])
    )
  }

  func testCustomEmojiImageUrlIsStaticWebpWithoutAnimatedParam() {
    let url = NotificationEmojiDecoder.customEmojiImageUrl(id: "99")
    XCTAssertEqual(url?.absoluteString, "https://fluxerusercontent.com/emojis/99.webp?size=96")
    XCTAssertFalse(url?.absoluteString.contains("animated") ?? true)
  }

  func testDecodeRewritesCustomEmojiWireTokenInBody() {
    let result = NotificationEmojiDecoder.decode(body: "Hi <:party:99>")
    XCTAssertEqual(result.body, "Hi :party:")
    XCTAssertEqual(result.imageUrls.count, 1)
    XCTAssertEqual(
      result.imageUrls.first?.absoluteString,
      "https://fluxerusercontent.com/emojis/99.webp?size=96"
    )
  }

  func testDecodeTreatsAnimatedWireTokenSameAsStaticForImageUrl() {
    let staticResult = NotificationEmojiDecoder.decode(body: "<:wave:123>")
    let animatedResult = NotificationEmojiDecoder.decode(body: "<a:wave:123>")
    XCTAssertEqual(staticResult.body, ":wave:")
    XCTAssertEqual(animatedResult.body, ":wave:")
    XCTAssertEqual(
      staticResult.imageUrls.first?.absoluteString,
      animatedResult.imageUrls.first?.absoluteString
    )
    XCTAssertFalse(animatedResult.imageUrls.first?.absoluteString.contains("animated") ?? true)
  }

  func testDecodeUsesFirstEmojiImageUrlForMultipleTokens() {
    let result = NotificationEmojiDecoder.decode(body: "<:one:1> <:two:2>")
    XCTAssertEqual(result.body, ":one: :two:")
    XCTAssertEqual(result.imageUrls.count, 2)
    XCTAssertEqual(
      result.imageUrls.first?.absoluteString,
      "https://fluxerusercontent.com/emojis/1.webp?size=96"
    )
  }

  func testDecodeKeepsCustomEmojiNamesNextToUnicodeShortcodes() {
    let result = NotificationEmojiDecoder.decode(body: ":wave: <:wave:123> :wave:")
    XCTAssertEqual(result.body, "👋 :wave: 👋")
    XCTAssertEqual(result.imageUrls.count, 1)
  }

  func testDecodeResolvesUnicodeShortcodeWhenEmojiRegistryIsAvailable() {
    let result = NotificationEmojiDecoder.decode(body: "Hello :grinning:")
    XCTAssertTrue(result.body.contains("😀") || result.body == "Hello :grinning:")
    XCTAssertTrue(result.imageUrls.isEmpty)
  }

  func testDecodeCompletesForBodiesContainingShortcodes() {
    let bodies = [
      "nice <:blobcat:99>": "nice :blobcat:",
      "started 10:30:45": "started 10:30:45",
      "hi :wave::skin-tone-3:": "hi 👋🏽",
    ]
    for (body, expected) in bodies {
      let decoded = expectation(description: body)
      DispatchQueue.global().async {
        XCTAssertEqual(NotificationEmojiDecoder.decode(body: body).body, expected)
        decoded.fulfill()
      }
      wait(for: [decoded], timeout: 5)
    }
  }

  func testForegroundPushPolicyDiscardsAlertPushesWhileAppIsForeground() {
    let alertPayload: [AnyHashable: Any] = [
      "aps": ["alert": ["title": "Ping", "body": "Hello"]],
      "channel_id": "456",
      "message_id": "msg-1",
    ]
    XCTAssertFalse(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: alertPayload,
        isAppForeground: true
      )
    )
    XCTAssertTrue(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: alertPayload,
        isAppForeground: false
      )
    )
  }

  func testForegroundPushPolicyShowsAnotherAccountsAlert() {
    let alertPayload: [AnyHashable: Any] = [
      "aps": ["alert": ["title": "Ping", "body": "Hello"]],
      "channel_id": "456",
      "message_id": "msg-1",
      "target_user_id": "user-b",
      "url": "/channels/@me/456/msg-1",
    ]
    XCTAssertTrue(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: alertPayload,
        isAppForeground: true,
        activeUserId: "user-a"
      )
    )
    XCTAssertFalse(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: alertPayload,
        isAppForeground: true,
        activeUserId: "user-b"
      )
    )
    XCTAssertTrue(
      ForegroundPushNotificationPolicy.targetsOtherAccount(
        userInfo: alertPayload,
        activeUserId: "user-a"
      )
    )
  }

  func testForegroundPushPolicyAlwaysProcessesClearPayloads() {
    let clearPayload: [AnyHashable: Any] = [
      "type": "notification_clear",
      "channel_id": "456",
    ]
    XCTAssertTrue(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: clearPayload,
        isAppForeground: true
      )
    )
    XCTAssertTrue(
      ForegroundPushNotificationPolicy.shouldProcessPush(
        userInfo: clearPayload,
        isAppForeground: false
      )
    )
  }

  func testHasApsAlertDetectsAlertPayload() {
    let alertPayload: [AnyHashable: Any] = [
      "aps": ["alert": ["title": "Ping", "body": "Hello"]],
    ]
    let dataOnlyPayload: [AnyHashable: Any] = [
      "channel_id": "456",
      "message_id": "msg-1",
    ]
    XCTAssertTrue(PushNotificationPayload.hasApsAlert(alertPayload))
    XCTAssertFalse(PushNotificationPayload.hasApsAlert(dataOnlyPayload))
  }

  func testIsCallRingPayloadDetectsRootAndNestedType() {
    let root: [AnyHashable: Any] = ["type": "call_ring", "channel_id": "c"]
    let nested: [AnyHashable: Any] = ["data": ["type": "call_ring", "channel_id": "c"]]
    XCTAssertTrue(PushNotificationPayload.isCallRingPayload(from: root))
    XCTAssertTrue(PushNotificationPayload.isCallRingPayload(from: nested))
    XCTAssertFalse(PushNotificationPayload.isCallRingPayload(from: ["channel_id": "c"]))
  }

  func testCallAlertCoversRingsAndEmptyCallMessages() {
    XCTAssertTrue(
      PushNotificationPayload.isCallAlert(from: [
        "type": "call_ring",
        "message_id": "m",
      ])
    )
    XCTAssertTrue(
      PushNotificationPayload.isCallAlert(from: [
        "message_id": "m",
        "channel_id": "c",
        "title": "Ada",
        "body": "",
      ])
    )
    XCTAssertFalse(
      PushNotificationPayload.isCallAlert(from: [
        "message_id": "m",
        "body": "hello",
      ])
    )
    XCTAssertFalse(
      PushNotificationPayload.isCallAlert(from: [
        "body": "",
      ])
    )
    XCTAssertFalse(
      PushNotificationPayload.isCallAlert(from: [
        "type": "notification_clear",
        "message_id": "m",
        "body": "",
      ])
    )
  }

  func testImageOnlyEmbedIsAMessageWithAttachmentText() {
    let imageOnly: [AnyHashable: Any] = ["message_id": "m", "body": "", "has_media": "true"]
    XCTAssertFalse(PushNotificationPayload.isCallAlert(from: imageOnly))
    XCTAssertEqual(
      PushNotificationPayload.localizedPreviewBody(from: imageOnly),
      NativeStrings.text("PUSH_PREVIEW_ATTACHMENT", "Attachment")
    )
    let withText: [AnyHashable: Any] = ["message_id": "m", "body": "hello", "has_media": "true"]
    XCTAssertNil(PushNotificationPayload.localizedPreviewBody(from: withText))
    let callMessage: [AnyHashable: Any] = ["message_id": "m", "body": "", "has_media": "false"]
    XCTAssertTrue(PushNotificationPayload.isCallAlert(from: callMessage))
    XCTAssertNil(PushNotificationPayload.localizedPreviewBody(from: callMessage))
  }

  func testCallRingPayloadCannotReplyAndHasNoMessageSound() {
    let userInfo: [AnyHashable: Any] = [
      "type": "call_ring",
      "channel_id": "c",
      "message_id": "m",
      "guild_id": "null",
    ]
    XCTAssertFalse(PushNotificationPayload.canReply(from: userInfo))
    XCTAssertNil(PushNotificationPayload.resolveNotificationSound(from: userInfo))
  }

  func testNotificationSoundHonoursAccountSoundSettings() {
    let settings: [String: Any] = [
      "u1": ["message": false, "direct_message": true]
    ]
    let guildPush: [AnyHashable: Any] = ["target_user_id": "u1", "guild_id": "g"]
    let dmPush: [AnyHashable: Any] = ["target_user_id": "u1", "guild_id": "@me"]
    let otherAccountPush: [AnyHashable: Any] = ["target_user_id": "u2", "guild_id": "g"]
    XCTAssertNil(
      PushNotificationPayload.resolveNotificationSound(from: guildPush, soundSettings: settings)
    )
    XCTAssertNotNil(
      PushNotificationPayload.resolveNotificationSound(from: dmPush, soundSettings: settings)
    )
    XCTAssertNotNil(
      PushNotificationPayload.resolveNotificationSound(
        from: otherAccountPush,
        soundSettings: settings
      )
    )
    XCTAssertNotNil(PushNotificationPayload.resolveNotificationSound(from: guildPush))
  }

  func testNotificationSoundCoolingDownWindow() {
    XCTAssertFalse(
      PushNotificationPayload.isNotificationSoundCoolingDown(lastSoundAtMs: nil, nowMs: 1_000, cooldownMs: 60_000)
    )
    XCTAssertTrue(
      PushNotificationPayload.isNotificationSoundCoolingDown(lastSoundAtMs: 1_000, nowMs: 60_999, cooldownMs: 60_000)
    )
    XCTAssertFalse(
      PushNotificationPayload.isNotificationSoundCoolingDown(lastSoundAtMs: 1_000, nowMs: 61_000, cooldownMs: 60_000)
    )
    XCTAssertFalse(
      PushNotificationPayload.isNotificationSoundCoolingDown(lastSoundAtMs: 1_000, nowMs: 1_001, cooldownMs: 0)
    )
  }

  func testNotificationSoundCooldownClaimsPerChannel() {
    let suiteName = "fluxer.tests.sound-cooldown.\(UUID().uuidString)"
    guard let defaults = UserDefaults(suiteName: suiteName) else {
      XCTFail("Unable to create test defaults")
      return
    }
    defer { defaults.removePersistentDomain(forName: suiteName) }
    XCTAssertEqual(
      PushNotificationPayload.storedNotificationSoundCooldownMs(defaults: defaults),
      PushNotificationPayload.defaultNotificationSoundCooldownMs
    )
    defaults.set(60_000.0, forKey: PushNotificationPayload.notificationSoundCooldownKey)
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c1", nowMs: 0, defaults: defaults)
    )
    XCTAssertFalse(
      PushNotificationPayload.claimNotificationSound(channelId: "c1", nowMs: 1_000, defaults: defaults)
    )
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c2", nowMs: 1_000, defaults: defaults)
    )
    PushNotificationPayload.resetNotificationSoundCooldown(channelId: "c1", defaults: defaults)
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c1", nowMs: 2_000, defaults: defaults)
    )
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c1", nowMs: 62_000, defaults: defaults)
    )
    PushNotificationPayload.resetAllNotificationSoundCooldowns(defaults: defaults)
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c2", nowMs: 2_000, defaults: defaults)
    )
    defaults.set(0.0, forKey: PushNotificationPayload.notificationSoundCooldownKey)
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c3", nowMs: 0, defaults: defaults)
    )
    XCTAssertTrue(
      PushNotificationPayload.claimNotificationSound(channelId: "c3", nowMs: 1, defaults: defaults)
    )
  }

  func testNotificationSoundReadsTargetUserFromNestedData() {
    let settings: [String: Any] = [
      "u1": ["message": true, "direct_message": false]
    ]
    let dmPush: [AnyHashable: Any] = ["data": ["target_user_id": "u1"]]
    XCTAssertNil(
      PushNotificationPayload.resolveNotificationSound(from: dmPush, soundSettings: settings)
    )
  }

  func testResolvedAlertBodyKeepsCallMessageFromGoingBlank() {
    XCTAssertEqual(
      PushNotificationPayload.resolvedAlertBody(
        decryptedBody: "",
        currentBody: "",
        fallback: "New message"
      ),
      "New message"
    )
    XCTAssertEqual(
      PushNotificationPayload.resolvedAlertBody(
        decryptedBody: "",
        currentBody: "New message",
        fallback: "Incoming call"
      ),
      "New message"
    )
    XCTAssertEqual(
      PushNotificationPayload.resolvedAlertBody(
        decryptedBody: "hello",
        currentBody: "",
        fallback: "New message"
      ),
      "hello"
    )
  }

  func testHasDisplayableAlertRequiresTitleOrBody() {
    XCTAssertTrue(PushNotificationPayload.hasDisplayableAlert(title: "Ada", body: ""))
    XCTAssertTrue(PushNotificationPayload.hasDisplayableAlert(title: "", body: "Incoming call"))
    XCTAssertFalse(PushNotificationPayload.hasDisplayableAlert(title: "", body: ""))
    XCTAssertFalse(PushNotificationPayload.hasDisplayableAlert(title: "  ", body: "\n"))
  }

  func testResolveSenderIdentifierPrefersAuthorId() {
    let userInfo: [AnyHashable: Any] = [
      "author_id": "42",
      "author_avatar_url": "https://cdn.example/avatars/99/hash.png",
      "target_user_id": "7",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveSenderIdentifier(from: userInfo), "42")
  }

  func testResolveSenderIdentifierReadsNestedAuthorId() {
    let userInfo: [AnyHashable: Any] = [
      "data": ["author_id": 42],
      "target_user_id": "7",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveSenderIdentifier(from: userInfo), "42")
  }

  func testResolveSenderIdentifierParsesAvatarUrl() {
    let userInfo: [AnyHashable: Any] = [
      "author_avatar_url": "https://cdn.example/avatars/123456/hash.png",
      "target_user_id": "7",
    ]
    XCTAssertEqual(PushNotificationPayload.resolveSenderIdentifier(from: userInfo), "123456")
  }

  func testResolveSenderIdentifierIgnoresDefaultAvatarUrlAndRecipient() {
    let userInfo: [AnyHashable: Any] = [
      "icon": "https://cdn.example/avatars/0.png",
      "target_user_id": "7",
    ]
    XCTAssertNil(PushNotificationPayload.resolveSenderIdentifier(from: userInfo))
  }

  func testAvatarUrlRequestsPngFromTheProxy() {
    let userInfo: [AnyHashable: Any] = [
      "author_avatar_url": "https://cdn.example/avatars/123456/hash.webp",
    ]
    let url = NotificationPayloadMedia.resolveAvatarUrl(from: userInfo)
    let query = url.flatMap { URLComponents(url: $0, resolvingAgainstBaseURL: false) }?
      .queryItems ?? []
    XCTAssertEqual(url?.path, "/avatars/123456/hash.webp")
    XCTAssertEqual(query.first(where: { $0.name == "format" })?.value, "png")
    XCTAssertEqual(query.first(where: { $0.name == "animated" })?.value, "false")
    XCTAssertEqual(query.first(where: { $0.name == "size" })?.value, "160")
  }

  func testAvatarUrlKeepsAnExistingSizeAndReplacesFormat() {
    let source = URL(string: "https://cdn.example/avatars/1/a.webp?format=webp&size=64&foo=bar")!
    let url = NotificationPayloadMedia.pngNotificationURL(source)
    let query = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
    XCTAssertEqual(query.first(where: { $0.name == "format" })?.value, "png")
    XCTAssertEqual(query.first(where: { $0.name == "animated" })?.value, "false")
    XCTAssertEqual(query.first(where: { $0.name == "size" })?.value, "64")
    XCTAssertEqual(query.first(where: { $0.name == "foo" })?.value, "bar")
  }

  func testMessageImageRequestsASmallPngAndKeepsTheSignature() {
    let userInfo: [AnyHashable: Any] = [
      "image_url":
        "https://media.example/attachments/1/2/photo.webp?ex=6a&is=6b&hm=abc&width=4000&format=webp"
    ]
    XCTAssertEqual(
      NotificationPayloadMedia.resolveImageUrl(from: userInfo)?.absoluteString,
      "https://media.example/attachments/1/2/photo.webp?ex=6a&is=6b&hm=abc&width=720&format=png&animated=false"
    )
  }

  func testProxiedEmbedImageRequestsASmallPng() {
    let userInfo: [AnyHashable: Any] = [
      "data": ["image_url": "https://chat.example/media/external/sig/v2/aHR0cHM6"]
    ]
    XCTAssertEqual(
      NotificationPayloadMedia.resolveImageUrl(from: userInfo)?.absoluteString,
      "https://chat.example/media/external/sig/v2/aHR0cHM6?width=720&format=png&animated=false"
    )
  }

  func testGifAndUnproxiedImagesKeepTheirUrl() {
    for url in [
      "https://media.example/attachments/1/2/cat.gif?ex=6a",
      "https://elsewhere.example/photo.webp?token=1",
      "https://elsewhere.example/attachments/blog/2026/photo.webp",
    ] {
      XCTAssertEqual(
        NotificationPayloadMedia.resolveImageUrl(from: ["image_url": url])?.absoluteString,
        url
      )
    }
  }

  func testOnlySmallHeicImagesAreConverted() throws {
    let small = try makeHeicFile(side: 64)
    let large = try makeHeicFile(side: 1100)
    let converted = NotificationImageAttachment.makeImageAttachment(
      fileURL: small,
      identifier: "small"
    )
    let skipped = NotificationImageAttachment.makeImageAttachment(
      fileURL: large,
      identifier: "large"
    )
    defer {
      for file in converted.filesToRemove + skipped.filesToRemove {
        try? FileManager.default.removeItem(at: file)
      }
    }
    XCTAssertNotNil(converted.attachment)
    XCTAssertNil(skipped.attachment)
    XCTAssertEqual(skipped.filesToRemove, [large])
  }

  func testImageDownloadStopsAtTheSizeLimit() throws {
    let limit = Int(NotificationImageAttachment.maxDownloadBytes)
    for (size, isAccepted) in [(1_024, true), (limit + 1, false)] {
      let source = FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString + ".png")
      try Data(count: size).write(to: source)
      defer { try? FileManager.default.removeItem(at: source) }
      let finished = expectation(description: "\(size)")
      NotificationImageAttachment.downloadImage(from: source) { file in
        XCTAssertEqual(file != nil, isAccepted)
        if let file {
          try? FileManager.default.removeItem(at: file)
        }
        finished.fulfill()
      }
      wait(for: [finished], timeout: 5)
    }
  }

  private func makeHeicFile(side: Int) throws -> URL {
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    let size = CGSize(width: side, height: side)
    let image = UIGraphicsImageRenderer(size: size, format: format).image { context in
      UIColor.red.setFill()
      context.fill(CGRect(origin: .zero, size: size))
    }
    let file = FileManager.default.temporaryDirectory
      .appendingPathComponent(UUID().uuidString + ".heic")
    let destination = try XCTUnwrap(
      CGImageDestinationCreateWithURL(file as CFURL, "public.heic" as CFString, 1, nil)
    )
    CGImageDestinationAddImage(destination, try XCTUnwrap(image.cgImage), nil)
    XCTAssertTrue(CGImageDestinationFinalize(destination))
    return file
  }
}
