import 'dart:async';

import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';

const String _kPortalBusName = 'org.freedesktop.portal.Desktop';
final DBusObjectPath _kPortalPath = DBusObjectPath(
  '/org/freedesktop/portal/desktop',
);
const String _kGlobalShortcutsInterface =
    'org.freedesktop.portal.GlobalShortcuts';
const String _kRequestInterface = 'org.freedesktop.portal.Request';
const String _kSessionInterface = 'org.freedesktop.portal.Session';
const Duration _kPortalCallTimeout = Duration(seconds: 5);

const Map<String, String> _kDomCodeToXkb = <String, String>{
  'Space': 'space',
  'Enter': 'Return',
  'NumpadEnter': 'KP_Enter',
  'Escape': 'Escape',
  'Tab': 'Tab',
  'Backspace': 'BackSpace',
  'Delete': 'Delete',
  'Insert': 'Insert',
  'Home': 'Home',
  'End': 'End',
  'PageUp': 'Page_Up',
  'PageDown': 'Page_Down',
  'ArrowUp': 'Up',
  'ArrowDown': 'Down',
  'ArrowLeft': 'Left',
  'ArrowRight': 'Right',
  'Minus': 'minus',
  'Equal': 'equal',
  'BracketLeft': 'bracketleft',
  'BracketRight': 'bracketright',
  'Backslash': 'backslash',
  'Semicolon': 'semicolon',
  'Quote': 'apostrophe',
  'Backquote': 'grave',
  'Comma': 'comma',
  'Period': 'period',
  'Slash': 'slash',
  'CapsLock': 'Caps_Lock',
  'ScrollLock': 'Scroll_Lock',
  'Pause': 'Pause',
  'PrintScreen': 'Print',
  'NumpadAdd': 'KP_Add',
  'NumpadSubtract': 'KP_Subtract',
  'NumpadMultiply': 'KP_Multiply',
  'NumpadDivide': 'KP_Divide',
  'NumpadDecimal': 'KP_Decimal',
};

/// Formats a [GlobalShortcutBinding] into XDG Shortcuts Specification
/// `preferred_trigger` syntax (e.g. `CTRL+SHIFT+m`, `F13`, `grave`).
/// Returns null for mouse buttons or triggers the portal cannot pre-fill.
String? formatXdgPreferredTrigger(GlobalShortcutBinding binding) {
  final List<String> parts = <String>[
    if (binding.modifiers.contains(KeybindModifier.ctrl)) 'CTRL',
    if (binding.modifiers.contains(KeybindModifier.alt)) 'ALT',
    if (binding.modifiers.contains(KeybindModifier.shift)) 'SHIFT',
    if (binding.modifiers.contains(KeybindModifier.meta)) 'LOGO',
  ];
  switch (binding.trigger) {
    case KeyShortcutTrigger(:final String code):
      final String? keysym = domCodeToXkbKeysym(code);
      if (keysym == null) {
        return null;
      }
      parts.add(keysym);
      return parts.join('+');
    case MouseShortcutTrigger():
    case ModifierShortcutTrigger():
      return null;
  }
}

String? domCodeToXkbKeysym(String code) {
  if (_kDomCodeToXkb.containsKey(code)) {
    return _kDomCodeToXkb[code];
  }
  if (code.startsWith('Key') && code.length == 4) {
    return code.substring(3).toLowerCase();
  }
  if (code.startsWith('Digit') && code.length == 6) {
    return code.substring(5);
  }
  if (code.startsWith('Numpad') && code.length == 7) {
    final String digit = code.substring(6);
    if (digit.codeUnitAt(0) >= 0x30 && digit.codeUnitAt(0) <= 0x39) {
      return 'KP_$digit';
    }
  }
  if (RegExp(r'^F([1-9]|1[0-9]|2[0-4])$').hasMatch(code)) {
    return code;
  }
  return null;
}

String linuxGlobalShortcutDescription(KeybindAction action) => switch (action) {
  KeybindAction.voiceToggleMute => 'Toggle Mute',
  KeybindAction.voiceToggleDeafen => 'Toggle Deafen',
  KeybindAction.voicePushToTalk => 'Push to Talk',
  KeybindAction.voicePushToTalkPriority => 'Push to Talk (Priority)',
  KeybindAction.voicePushToMute => 'Push to Mute',
  KeybindAction.voicePriorityVad => 'Priority Voice Activity',
  KeybindAction.voiceToggleVad => 'Toggle Voice Activity / Push to Talk',
  KeybindAction.voiceToggleVideo => 'Toggle Camera',
  KeybindAction.voiceSwitchChannel => 'Switch Voice Channel',
  KeybindAction.voiceDisconnect => 'Disconnect from Voice',
  KeybindAction.systemOpenAccountSwitcher => 'Open Account Switcher',
  _ => action.name,
};

/// XDG Desktop Portal `org.freedesktop.portal.GlobalShortcuts` client for
/// Wayland/Linux (KDE Plasma, Hyprland, GNOME, etc.).
class LinuxGlobalShortcutsClient {
  LinuxGlobalShortcutsClient({DBusClient Function()? createClient})
    : _createClient = createClient ?? DBusClient.session;

  final DBusClient Function() _createClient;
  DBusClient? _client;
  DBusObjectPath? _sessionHandle;
  int _portalVersion = 0;
  int _tokenCounter = 0;
  final Map<String, KeybindAction> _actionsById = <String, KeybindAction>{};
  final Set<String> _pressedIds = <String>{};
  final List<StreamSubscription<DBusSignal>> _signalSubs =
      <StreamSubscription<DBusSignal>>[];
  void Function(GlobalShortcutTransition transition)? _onTransition;
  bool Function() _shouldIgnorePress = () => false;

  bool get isRunning => _sessionHandle != null;

  bool get supportsConfigure => _portalVersion >= 2 && _sessionHandle != null;

  Future<bool> sync({
    required List<GlobalShortcutBinding> bindings,
    required void Function(GlobalShortcutTransition transition) onTransition,
    required bool Function() shouldIgnorePress,
  }) async {
    _onTransition = onTransition;
    _shouldIgnorePress = shouldIgnorePress;

    final Map<String, KeybindAction> nextActions = <String, KeybindAction>{
      for (final GlobalShortcutBinding binding in bindings)
        binding.sourceId: binding.action,
    };
    _releaseRemoved(nextActions);
    _actionsById
      ..clear()
      ..addAll(nextActions);

    if (bindings.isEmpty) {
      await stop();
      return false;
    }

    if (_sessionHandle == null) {
      final bool created = await _openSession();
      if (!created) {
        return false;
      }
    }

    final Set<String> existingIds = await _listShortcutIds();
    final bool needsBind = bindings.any(
      (GlobalShortcutBinding binding) => !existingIds.contains(binding.sourceId),
    );
    if (needsBind) {
      await _bindShortcuts(bindings);
    }
    return _sessionHandle != null;
  }

  /// Opens the desktop environment's native shortcut configuration dialog
  /// (GlobalShortcuts portal v2, e.g. KDE Plasma System Settings).
  Future<bool> configureShortcuts() async {
    final DBusClient? client = _client;
    final DBusObjectPath? session = _sessionHandle;
    if (client == null || session == null || _portalVersion < 2) {
      return false;
    }
    try {
      final DBusRemoteObject portal = DBusRemoteObject(
        client,
        name: _kPortalBusName,
        path: _kPortalPath,
      );
      await portal.callMethod(
        _kGlobalShortcutsInterface,
        'ConfigureShortcuts',
        <DBusValue>[
          session,
          const DBusString(''),
          DBusDict.stringVariant(const <String, DBusValue>{}),
        ],
      );
      return true;
    } on Object catch (error) {
      talker.warning(
        '[GlobalShortcuts][Linux] ConfigureShortcuts failed: $error',
      );
      return false;
    }
  }

  List<GlobalShortcutTransition> releaseAll() {
    if (_pressedIds.isEmpty) {
      return const <GlobalShortcutTransition>[];
    }
    final List<GlobalShortcutTransition> transitions =
        <GlobalShortcutTransition>[
          for (final String id in _pressedIds.toList(growable: false))
            if (_actionsById[id] case final KeybindAction action)
              GlobalShortcutTransition(
                sourceId: id,
                action: action,
                phase: GlobalShortcutPhase.release,
              ),
        ];
    _pressedIds.clear();
    return transitions;
  }

  Future<void> stop() async {
    final List<GlobalShortcutTransition> released = releaseAll();
    final void Function(GlobalShortcutTransition)? onTransition = _onTransition;
    if (onTransition != null) {
      released.forEach(onTransition);
    }
    for (final StreamSubscription<DBusSignal> sub in _signalSubs) {
      await sub.cancel().catchError((_) {});
    }
    _signalSubs.clear();

    final DBusClient? client = _client;
    final DBusObjectPath? session = _sessionHandle;
    _sessionHandle = null;
    _client = null;
    _portalVersion = 0;

    if (client != null && session != null) {
      try {
        final DBusRemoteObject sessionObj = DBusRemoteObject(
          client,
          name: _kPortalBusName,
          path: session,
        );
        await sessionObj
            .callMethod(_kSessionInterface, 'Close', const <DBusValue>[])
            .timeout(const Duration(seconds: 1));
      } on Object {
        // Ignore teardown races if the portal already closed the session.
      }
    }
    await client?.close().catchError((_) {});
  }

  void _releaseRemoved(Map<String, KeybindAction> nextActions) {
    final void Function(GlobalShortcutTransition)? onTransition = _onTransition;
    for (final String id in _pressedIds.toList(growable: false)) {
      if (nextActions[id] == _actionsById[id]) {
        continue;
      }
      _pressedIds.remove(id);
      final KeybindAction? oldAction = _actionsById[id];
      if (oldAction != null && onTransition != null) {
        onTransition(
          GlobalShortcutTransition(
            sourceId: id,
            action: oldAction,
            phase: GlobalShortcutPhase.release,
          ),
        );
      }
    }
  }

  String _nextToken(String prefix) =>
      '${prefix}_${++_tokenCounter}_${DateTime.now().microsecondsSinceEpoch}';

  DBusObjectPath _expectedRequestPath(DBusClient client, String token) {
    final String sender = client.uniqueName
        .replaceFirst(':', '')
        .replaceAll('.', '_');
    return DBusObjectPath('/org/freedesktop/portal/desktop/request/$sender/$token');
  }

  Future<({int code, Map<String, DBusValue> results})?> _callPortalRequest(
    DBusClient client,
    String method,
    List<DBusValue> Function(String token) buildArgs, {
    Duration timeout = _kPortalCallTimeout,
  }) async {
    final String token = _nextToken('fluxer_gs');
    final DBusObjectPath expectedPath = _expectedRequestPath(client, token);
    final Completer<({int code, Map<String, DBusValue> results})> completer =
        Completer<({int code, Map<String, DBusValue> results})>();

    DBusObjectPath activePath = expectedPath;
    late final StreamSubscription<DBusSignal> sub;
    sub = DBusSignalStream(
      client,
      sender: _kPortalBusName,
      interface: _kRequestInterface,
      name: 'Response',
    ).listen((DBusSignal signal) {
      if (signal.path != activePath || completer.isCompleted) {
        return;
      }
      if (signal.values.length >= 2) {
        completer.complete((
          code: signal.values[0].asUint32(),
          results: signal.values[1].asStringVariantDict(),
        ));
      }
    });

    try {
      final DBusRemoteObject portal = DBusRemoteObject(
        client,
        name: _kPortalBusName,
        path: _kPortalPath,
      );
      final DBusMethodSuccessResponse reply = await portal
          .callMethod(
            _kGlobalShortcutsInterface,
            method,
            buildArgs(token),
            replySignature: DBusSignature('o'),
          )
          .timeout(timeout);
      if (reply.values.isNotEmpty) {
        activePath = reply.values.first.asObjectPath();
      }
      return await completer.future.timeout(timeout);
    } on Object catch (error) {
      talker.debug('[GlobalShortcuts][Linux] $method failed: $error');
      return null;
    } finally {
      await sub.cancel().catchError((_) {});
    }
  }

  Future<bool> _openSession() async {
    final DBusClient client = _createClient();
    _client = client;
    try {
      final DBusRemoteObject portal = DBusRemoteObject(
        client,
        name: _kPortalBusName,
        path: _kPortalPath,
      );
      final DBusValue versionVal = await portal
          .getProperty(
            _kGlobalShortcutsInterface,
            'version',
            signature: DBusSignature('u'),
          )
          .timeout(_kPortalCallTimeout);
      _portalVersion = versionVal.asUint32();
      if (_portalVersion < 1) {
        await stop();
        return false;
      }

      final String sessionToken = _nextToken('fluxer_sess');
      final ({int code, Map<String, DBusValue> results})? created =
          await _callPortalRequest(
            client,
            'CreateSession',
            (String handleToken) => <DBusValue>[
              DBusDict.stringVariant(<String, DBusValue>{
                'handle_token': DBusString(handleToken),
                'session_handle_token': DBusString(sessionToken),
              }),
            ],
          );
      if (created == null || created.code != 0) {
        await stop();
        return false;
      }
      final DBusValue? handleVal = created.results['session_handle'];
      if (handleVal == null) {
        await stop();
        return false;
      }
      final String handleStr = handleVal is DBusObjectPath
          ? handleVal.value
          : handleVal.asString();
      _sessionHandle = DBusObjectPath(handleStr);

      _signalSubs
        ..add(
          DBusSignalStream(
            client,
            sender: _kPortalBusName,
            interface: _kGlobalShortcutsInterface,
            name: 'Activated',
            path: _kPortalPath,
          ).listen(_handleActivated),
        )
        ..add(
          DBusSignalStream(
            client,
            sender: _kPortalBusName,
            interface: _kGlobalShortcutsInterface,
            name: 'Deactivated',
            path: _kPortalPath,
          ).listen(_handleDeactivated),
        );

      talker.info(
        '[GlobalShortcuts][Linux] Connected to portal v$_portalVersion '
        '(${_sessionHandle!.value})',
      );
      return true;
    } on Object catch (error) {
      talker.debug('[GlobalShortcuts][Linux] Portal unavailable: $error');
      await stop();
      return false;
    }
  }

  Future<Set<String>> _listShortcutIds() async {
    final DBusClient? client = _client;
    final DBusObjectPath? session = _sessionHandle;
    if (client == null || session == null) {
      return const <String>{};
    }
    final ({int code, Map<String, DBusValue> results})? reply =
        await _callPortalRequest(
          client,
          'ListShortcuts',
          (String handleToken) => <DBusValue>[
            session,
            DBusDict.stringVariant(<String, DBusValue>{
              'handle_token': DBusString(handleToken),
            }),
          ],
        );
    if (reply == null || reply.code != 0) {
      return const <String>{};
    }
    final DBusValue? raw = reply.results['shortcuts'];
    if (raw == null) {
      return const <String>{};
    }
    return <String>{
      for (final DBusValue item in raw.asArray())
        if (item.asStruct().isNotEmpty) item.asStruct().first.asString(),
    };
  }

  Future<void> _bindShortcuts(List<GlobalShortcutBinding> bindings) async {
    final DBusClient? client = _client;
    final DBusObjectPath? session = _sessionHandle;
    if (client == null || session == null) {
      return;
    }
    final List<DBusValue> items = <DBusValue>[
      for (final GlobalShortcutBinding binding in bindings)
        DBusStruct(<DBusValue>[
          DBusString(binding.sourceId),
          DBusDict.stringVariant(<String, DBusValue>{
            'description': DBusString(
              linuxGlobalShortcutDescription(binding.action),
            ),
            if (formatXdgPreferredTrigger(binding) case final String trigger)
              'preferred_trigger': DBusString(trigger),
          }),
        ]),
    ];
    // Give the user time if the desktop shows a confirmation dialog on first bind.
    await _callPortalRequest(
      client,
      'BindShortcuts',
      (String handleToken) => <DBusValue>[
        session,
        DBusArray(DBusSignature('(sa{sv})'), items),
        const DBusString(''),
        DBusDict.stringVariant(<String, DBusValue>{
          'handle_token': DBusString(handleToken),
        }),
      ],
      timeout: const Duration(seconds: 30),
    );
  }

  void _handleActivated(DBusSignal signal) {
    if (signal.values.length < 2) {
      return;
    }
    final DBusObjectPath session = signal.values[0].asObjectPath();
    if (session != _sessionHandle) {
      return;
    }
    if (_shouldIgnorePress()) {
      return;
    }
    final String id = signal.values[1].asString();
    final KeybindAction? action = _actionsById[id];
    if (action == null) {
      return;
    }
    _pressedIds.add(id);
    _onTransition?.call(
      GlobalShortcutTransition(
        sourceId: id,
        action: action,
        phase: GlobalShortcutPhase.press,
      ),
    );
  }

  void _handleDeactivated(DBusSignal signal) {
    if (signal.values.length < 2) {
      return;
    }
    final DBusObjectPath session = signal.values[0].asObjectPath();
    if (session != _sessionHandle) {
      return;
    }
    final String id = signal.values[1].asString();
    if (!_pressedIds.remove(id)) {
      return;
    }
    final KeybindAction? action = _actionsById[id];
    if (action == null) {
      return;
    }
    _onTransition?.call(
      GlobalShortcutTransition(
        sourceId: id,
        action: action,
        phase: GlobalShortcutPhase.release,
      ),
    );
  }
}
