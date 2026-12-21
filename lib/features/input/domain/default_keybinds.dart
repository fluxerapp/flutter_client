import 'dart:io' show Platform;

import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/defaults_shortcut_display_kind.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/domain/keyboard_layout_hints.dart';

const KeybindCombo kDefaultShortcutsOverlayCombo = KeybindCombo(
  key: '/',
  ctrlOrMeta: true,
);

const KeybindCombo kShiftedSlashShortcutsOverlayFallbackCombo = KeybindCombo(
  key: '.',
  ctrlOrMeta: true,
);

const String kDefaultStartDmCallKey = "'";

KeybindCombo shortcutsOverlayComboForPlatform([KeyboardLayoutHints? hints]) {
  final KeyboardLayoutHints resolved =
      hints ?? KeyboardLayoutHints.current.value;
  return resolved.hasDirectSlashKey == false
      ? kShiftedSlashShortcutsOverlayFallbackCombo
      : kDefaultShortcutsOverlayCombo;
}

KeybindCombo startDmCallComboForLayout([KeyboardLayoutHints? hints]) {
  final KeyboardLayoutHints resolved =
      hints ?? KeyboardLayoutHints.current.value;
  return KeybindCombo(
    key: resolved.quoteKey ?? kDefaultStartDmCallKey,
    code: 'Quote',
    ctrl: true,
  );
}

bool get isDesktopKeybindPlatform =>
    Platform.isMacOS || Platform.isWindows || Platform.isLinux;

const int kVoiceDeclineCallPriority = 100;
const int kMessageFocusTextareaPriority = 50;
const int kChatMarkChannelReadPriority = 10;

List<DefaultKeybind> buildDefaultKeybinds({
  bool favorites = false,
  bool tabs = false,
  bool accounts = false,
}) {
  return <DefaultKeybind>[
    DefaultKeybind(
      action: KeybindAction.systemToggleShortcutsOverlay,
      combo: shortcutsOverlayComboForPlatform(),
      section: KeybindSection.defaults,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageEdit,
      combo: KeybindCombo(key: 'e'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageDelete,
      combo: KeybindCombo(key: 'Backspace'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messagePin,
      combo: KeybindCombo(key: 'p'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageReact,
      combo: KeybindCombo(key: '+'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageReply,
      combo: KeybindCombo(key: 'r'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageReplyPrev,
      combo: KeybindCombo(key: 'ArrowUp', ctrlOrMeta: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageReplyNext,
      combo: KeybindCombo(key: 'ArrowDown', ctrlOrMeta: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageEditPrev,
      combo: KeybindCombo(key: 'ArrowUp', ctrlOrMeta: true, shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageEditNext,
      combo: KeybindCombo(key: 'ArrowDown', ctrlOrMeta: true, shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageForward,
      combo: KeybindCombo(key: 'f'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageSpeak,
      combo: KeybindCombo(key: 's'),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageCopyText,
      combo: KeybindCombo(key: 'c', ctrlOrMeta: true),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageMarkUnread,
      combo: KeybindCombo(key: 'Enter', alt: true),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageFocusTextarea,
      combo: KeybindCombo(key: 'Escape'),
      requiresKeyboardMode: true,
      section: KeybindSection.messages,
      conflictPriority: kMessageFocusTextareaPriority,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildPrev,
      combo: KeybindCombo(key: 'ArrowUp', ctrlOrMeta: true, alt: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildNext,
      combo: KeybindCombo(key: 'ArrowDown', ctrlOrMeta: true, alt: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navChannelPrev,
      combo: KeybindCombo(key: 'ArrowUp', alt: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navChannelNext,
      combo: KeybindCombo(key: 'ArrowDown', alt: true),
      section: KeybindSection.navigation,
    ),
    DefaultKeybind(
      action: KeybindAction.navHistoryBack,
      combo: isMacOsKeybindPlatform
          ? const KeybindCombo(key: '[', ctrlOrMeta: true)
          : const KeybindCombo(key: 'ArrowLeft', alt: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      ignoreWhileTyping: true,
      section: KeybindSection.navigation,
    ),
    DefaultKeybind(
      action: KeybindAction.navHistoryForward,
      combo: isMacOsKeybindPlatform
          ? const KeybindCombo(key: ']', ctrlOrMeta: true)
          : const KeybindCombo(key: 'ArrowRight', alt: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      ignoreWhileTyping: true,
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navUnreadPrev,
      combo: KeybindCombo(key: 'ArrowUp', alt: true, shift: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navUnreadNext,
      combo: KeybindCombo(key: 'ArrowDown', alt: true, shift: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navMentionPrev,
      combo: KeybindCombo(
        key: 'ArrowUp',
        alt: true,
        shift: true,
        ctrlOrMeta: true,
      ),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navMentionNext,
      combo: KeybindCombo(
        key: 'ArrowDown',
        alt: true,
        shift: true,
        ctrlOrMeta: true,
      ),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navCurrentCall,
      combo: KeybindCombo(key: 'v', alt: true, shift: true, ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navToggleLastGuildDms,
      combo: KeybindCombo(key: 'ArrowRight', alt: true, ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    DefaultKeybind(
      action: KeybindAction.navGuildTabPrev,
      combo: tabs
          ? const KeybindCombo(key: '')
          : const KeybindCombo(key: 'Tab', ctrl: true, shift: true),
      section: KeybindSection.navigation,
    ),
    DefaultKeybind(
      action: KeybindAction.navGuildTabNext,
      combo: tabs
          ? const KeybindCombo(key: '')
          : const KeybindCombo(key: 'Tab', ctrl: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot1,
      combo: KeybindCombo(key: '1', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot2,
      combo: KeybindCombo(key: '2', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot3,
      combo: KeybindCombo(key: '3', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot4,
      combo: KeybindCombo(key: '4', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot5,
      combo: KeybindCombo(key: '5', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot6,
      combo: KeybindCombo(key: '6', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot7,
      combo: KeybindCombo(key: '7', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot8,
      combo: KeybindCombo(key: '8', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navGuildSlot9,
      combo: KeybindCombo(key: '9', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navQuickSwitcher,
      combo: KeybindCombo(key: 'k', ctrlOrMeta: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.navAddGuild,
      combo: KeybindCombo(key: 'n', ctrlOrMeta: true, shift: true),
      section: KeybindSection.navigation,
    ),
    const DefaultKeybind(
      action: KeybindAction.dndStart,
      combo: KeybindCombo(key: 'd', ctrlOrMeta: true),
      informationalOnly: true,
      section: KeybindSection.dragAndDrop,
    ),
    const DefaultKeybind(
      action: KeybindAction.dndMoveUp,
      combo: KeybindCombo(key: 'ArrowUp'),
      informationalOnly: true,
      section: KeybindSection.dragAndDrop,
    ),
    const DefaultKeybind(
      action: KeybindAction.dndMoveDown,
      combo: KeybindCombo(key: 'ArrowDown'),
      informationalOnly: true,
      section: KeybindSection.dragAndDrop,
    ),
    const DefaultKeybind(
      action: KeybindAction.dndDrop,
      combo: KeybindCombo(key: ' '),
      informationalOnly: true,
      defaultsShortcutDisplayKind: DefaultsShortcutDisplayKind.spaceOrEnter,
      section: KeybindSection.dragAndDrop,
    ),
    const DefaultKeybind(
      action: KeybindAction.dndCancel,
      combo: KeybindCombo(key: 'Escape'),
      informationalOnly: true,
      section: KeybindSection.dragAndDrop,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatMarkGuildRead,
      combo: KeybindCombo(key: 'Escape', shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatMarkChannelRead,
      combo: KeybindCombo(key: 'Escape'),
      section: KeybindSection.chat,
      conflictPriority: kChatMarkChannelReadPriority,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatNewDm,
      combo: KeybindCombo(key: 't', ctrlOrMeta: true, shift: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatTogglePins,
      combo: KeybindCombo(key: 'p', ctrlOrMeta: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatToggleInbox,
      combo: KeybindCombo(key: 'i', ctrlOrMeta: true),
      editableFocusBehavior: EditableFocusBehavior.allowWhenEmpty,
      ignoreWhileTyping: true,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatMarkInboxRead,
      combo: KeybindCombo(key: 'e', ctrlOrMeta: true, shift: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatMarkAllInboxRead,
      combo: KeybindCombo(key: ''),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatToggleMemberList,
      combo: KeybindCombo(key: 'u', ctrlOrMeta: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatToggleEmoji,
      combo: KeybindCombo(key: 'e', ctrlOrMeta: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatToggleGif,
      combo: KeybindCombo(key: 'g', ctrlOrMeta: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatToggleSticker,
      combo: KeybindCombo(key: 's', ctrlOrMeta: true),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatScrollUp,
      combo: KeybindCombo(key: 'PageUp'),
      editableFocusBehavior: EditableFocusBehavior.allowWhenEmpty,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatScrollDown,
      combo: KeybindCombo(key: 'PageDown'),
      editableFocusBehavior: EditableFocusBehavior.allowWhenEmpty,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatJumpOldestUnread,
      combo: KeybindCombo(key: 'PageUp', shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatFocusTextarea,
      combo: KeybindCombo(key: 'Tab'),
      defaultsShortcutDisplayKind: DefaultsShortcutDisplayKind.anyKey,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatUpload,
      combo: KeybindCombo(key: 'u', ctrlOrMeta: true, shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatCopyChannelLink,
      combo: KeybindCombo(key: 'l', ctrlOrMeta: true, shift: true),
      section: KeybindSection.chat,
    ),
    DefaultKeybind(
      action: KeybindAction.chatToggleSavedMedia,
      combo: KeybindCombo(
        key: favorites ? 'f' : 'g',
        ctrlOrMeta: true,
        shift: true,
      ),
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.chatSendVoiceMessage,
      combo: KeybindCombo(key: 'v', code: 'KeyV', ctrlOrMeta: true, alt: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      section: KeybindSection.chat,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleMute,
      combo: KeybindCombo(key: 'm', ctrlOrMeta: true, shift: true),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleDeafen,
      combo: KeybindCombo(key: 'd', ctrlOrMeta: true, shift: true),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleScreenShare,
      combo: KeybindCombo(key: 's', ctrlOrMeta: true, shift: true),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceAnswerCall,
      combo: KeybindCombo(key: 'Enter', ctrlOrMeta: true),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceDeclineCall,
      combo: KeybindCombo(key: 'Escape'),
      section: KeybindSection.voiceAndVideo,
      conflictPriority: kVoiceDeclineCallPriority,
    ),
    DefaultKeybind(
      action: KeybindAction.voiceStartDmCall,
      combo: startDmCallComboForLayout(),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleSoundboard,
      combo: KeybindCombo(key: 'b', ctrlOrMeta: true, shift: true),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleCompactCallView,
      combo: KeybindCombo(
        key: 'v',
        code: 'KeyV',
        ctrlOrMeta: true,
        shift: true,
      ),
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voicePushToTalk,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      informationalOnly: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voicePushToMute,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      informationalOnly: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleVad,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      informationalOnly: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voicePushToTalkPriority,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      informationalOnly: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voicePriorityVad,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      informationalOnly: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.miscHelp,
      combo: KeybindCombo(key: 'h', ctrlOrMeta: true, shift: true),
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.miscSearch,
      combo: KeybindCombo(key: 'f', ctrlOrMeta: true),
      section: KeybindSection.misc,
    ),
    if (isDesktopKeybindPlatform)
      const DefaultKeybind(
        action: KeybindAction.systemToggleDownloads,
        combo: KeybindCombo(key: ''),
        section: KeybindSection.misc,
      ),
    const DefaultKeybind(
      action: KeybindAction.miscOpenContextMenu,
      combo: KeybindCombo(key: 'F10', shift: true),
      informationalOnly: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemToggleSettings,
      combo: KeybindCombo(key: ',', ctrlOrMeta: true),
      hideFromDefaults: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemOpenThemeStudioPopout,
      combo: KeybindCombo(key: 't', ctrlOrMeta: true, alt: true, shift: true),
      editableFocusBehavior: EditableFocusBehavior.allow,
      ignoreWhileTyping: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageBookmark,
      combo: KeybindCombo(key: ''),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      hideFromDefaults: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageToggleEmbeds,
      combo: KeybindCombo(key: ''),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      hideFromDefaults: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageCopyLink,
      combo: KeybindCombo(key: ''),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      hideFromDefaults: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.messageCopyId,
      combo: KeybindCombo(key: ''),
      requiresKeyboardMode: true,
      requiresMessageFocus: true,
      hideFromDefaults: true,
      section: KeybindSection.messages,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemZoomIn,
      combo: KeybindCombo(key: '=', ctrlOrMeta: true),
      hideFromDefaults: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemZoomOut,
      combo: KeybindCombo(key: '-', ctrlOrMeta: true),
      hideFromDefaults: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemZoomReset,
      combo: KeybindCombo(key: '0', ctrlOrMeta: true),
      hideFromDefaults: true,
      section: KeybindSection.misc,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceToggleVideo,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceSwitchChannel,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      section: KeybindSection.voiceAndVideo,
    ),
    const DefaultKeybind(
      action: KeybindAction.voiceDisconnect,
      combo: KeybindCombo(key: ''),
      hideFromDefaults: true,
      section: KeybindSection.voiceAndVideo,
    ),
    ...buildAccountKeybindDefaults(
      applePlatform: isMacOsKeybindPlatform,
      tabs: tabs,
      accounts: accounts,
    ),
    if (tabs) ...buildTabKeybindDefaults(),
  ];
}

List<DefaultKeybind> buildTabKeybindDefaults() => <DefaultKeybind>[
  const DefaultKeybind(
    action: KeybindAction.tabsNew,
    combo: KeybindCombo(key: 't', ctrlOrMeta: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsClose,
    combo: KeybindCombo(key: 'w', ctrlOrMeta: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsNext,
    combo: KeybindCombo(key: 'Tab', ctrl: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsPrev,
    combo: KeybindCombo(key: 'Tab', ctrl: true, shift: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsTogglePin,
    combo: KeybindCombo(key: 'p', ctrlOrMeta: true, shift: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsMoveLeft,
    combo: KeybindCombo(key: 'PageUp', ctrl: true, shift: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsMoveRight,
    combo: KeybindCombo(key: 'PageDown', ctrl: true, shift: true),
    section: KeybindSection.navigation,
  ),
  const DefaultKeybind(
    action: KeybindAction.tabsToggleSplit,
    combo: KeybindCombo(
      key: '',
      code: 'Backslash',
      ctrlOrMeta: true,
      shift: true,
    ),
    section: KeybindSection.navigation,
  ),
  for (int i = 0; i < kTabSlotActions.length; i++)
    DefaultKeybind(
      action: kTabSlotActions[i],
      combo: KeybindCombo(
        key: '',
        code: 'Digit${i + 1}',
        ctrl: true,
        shift: true,
      ),
      section: KeybindSection.navigation,
    ),
];

List<DefaultKeybind> buildAccountKeybindDefaults({
  required bool applePlatform,
  bool tabs = false,
  bool accounts = false,
}) {
  final bool usesAlt = applePlatform || tabs || accounts;
  return <DefaultKeybind>[
    const DefaultKeybind(
      action: KeybindAction.systemOpenAccountSwitcher,
      combo: KeybindCombo(key: '', code: 'KeyO', ctrlOrMeta: true, shift: true),
      section: KeybindSection.accounts,
    ),
    if (accounts)
      const DefaultKeybind(
        action: KeybindAction.tabsToggleAccountBar,
        combo: KeybindCombo(key: 'b', ctrlOrMeta: true, alt: true),
        section: KeybindSection.accounts,
      ),
    const DefaultKeybind(
      action: KeybindAction.systemSwitchAccountNext,
      combo: KeybindCombo(
        key: '',
        code: 'BracketRight',
        ctrlOrMeta: true,
        shift: true,
      ),
      section: KeybindSection.accounts,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemSwitchAccountPrev,
      combo: KeybindCombo(
        key: '',
        code: 'BracketLeft',
        ctrlOrMeta: true,
        shift: true,
      ),
      section: KeybindSection.accounts,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemSwitchAccountRecent,
      combo: KeybindCombo(key: '', code: 'KeyJ', ctrlOrMeta: true),
      section: KeybindSection.accounts,
    ),
    const DefaultKeybind(
      action: KeybindAction.systemJumpAccountMention,
      combo: KeybindCombo(key: '', code: 'KeyJ', ctrlOrMeta: true, shift: true),
      section: KeybindSection.accounts,
    ),
    const DefaultKeybind(
      action: KeybindAction.navQuickSwitcherAccounts,
      combo: KeybindCombo(key: '', code: 'KeyK', ctrlOrMeta: true, shift: true),
      section: KeybindSection.accounts,
    ),
    for (int i = 0; i < kAccountSwitcherSlotActions.length; i++)
      DefaultKeybind(
        action: kAccountSwitcherSlotActions[i],
        combo: KeybindCombo(
          key: '',
          code: 'Digit${i + 1}',
          ctrlOrMeta: applePlatform || !usesAlt,
          alt: usesAlt,
          shift: !usesAlt,
        ),
        section: KeybindSection.accounts,
      ),
  ];
}

bool get isMacOsKeybindPlatform => Platform.isMacOS || Platform.isIOS;
