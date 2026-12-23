import 'dart:async';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/desktop/linux/desktop_integration.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

const String _kSniInterface = 'org.kde.StatusNotifierItem';
const String _kMenuInterface = 'com.canonical.dbusmenu';
const List<String> _kWatcherNames = <String>[
  'org.kde.StatusNotifierWatcher',
  'com.canonical.StatusNotifierWatcher',
];
final DBusObjectPath _kSniPath = DBusObjectPath('/StatusNotifierItem');
final DBusObjectPath _kMenuPath = DBusObjectPath('/StatusNotifierItem/Menu');
final DBusObjectPath _kNoMenuPath = DBusObjectPath('/NO_DBUSMENU');
final DBusObjectPath _kWatcherPath = DBusObjectPath('/StatusNotifierWatcher');
const int _kMaxPixmapEdge = 64;

/// Decodes a PNG into network-byte-order ARGB32 bytes for SNI `IconPixmap`.
({int width, int height, Uint8List argb})? decodeSniPixmap(Uint8List pngBytes) {
  final img.Image? decoded = img.decodePng(pngBytes);
  if (decoded == null || decoded.width <= 0 || decoded.height <= 0) {
    return null;
  }
  final img.Image scaled =
      decoded.width > _kMaxPixmapEdge || decoded.height > _kMaxPixmapEdge
      ? img.copyResize(
          decoded,
          width: _kMaxPixmapEdge,
          height: _kMaxPixmapEdge,
          interpolation: img.Interpolation.average,
        )
      : decoded;
  final img.Image rgba = scaled.convert(numChannels: 4);
  final Uint8List argb = Uint8List(rgba.width * rgba.height * 4);
  int offset = 0;
  for (final img.Pixel pixel in rgba) {
    argb[offset++] = pixel.a.toInt();
    argb[offset++] = pixel.r.toInt();
    argb[offset++] = pixel.g.toInt();
    argb[offset++] = pixel.b.toInt();
  }
  return (width: rgba.width, height: rgba.height, argb: argb);
}

String _escapeDbusMenuLabel(String label) => label.replaceAll('_', '__');

/// Linux StatusNotifierItem implementation over a dedicated D-Bus connection.
///
/// Registers `/StatusNotifierItem` using the connection's unique name rather
/// than claiming `org.kde.StatusNotifierItem-<pid>-<n>`, which Flatpak's D-Bus
/// proxy denies and which collides across sandboxes sharing PID 2.
class LinuxStatusNotifierIcon implements StatusIcon {
  LinuxStatusNotifierIcon._({
    required VoidCallback onActivated,
    required String id,
    DBusClient Function()? createClient,
    Future<Uint8List> Function(String path)? readIconBytes,
  }) : _id = id,
       _createClient = createClient ?? DBusClient.session,
       _readIconBytes = readIconBytes ?? _defaultReadIconBytes {
    _menuObject = _DbusMenuObject();
    _sniObject = _StatusNotifierItemObject(
      id: _id,
      onActivated: onActivated,
      hasMenu: () => _menuObject.hasItems,
    );
    _enqueue(_connectAndRegister);
  }

  static StatusIcon create({required VoidCallback onActivated}) =>
      LinuxStatusNotifierIcon._(
        onActivated: onActivated,
        id: linuxApplicationId(),
      );

  @visibleForTesting
  static LinuxStatusNotifierIcon createForTest({
    required VoidCallback onActivated,
    required String id,
    required DBusClient Function() createClient,
    Future<Uint8List> Function(String path)? readIconBytes,
  }) => LinuxStatusNotifierIcon._(
    onActivated: onActivated,
    id: id,
    createClient: createClient,
    readIconBytes: readIconBytes,
  );

  final String _id;
  final DBusClient Function() _createClient;
  final Future<Uint8List> Function(String path) _readIconBytes;
  late final _DbusMenuObject _menuObject;
  late final _StatusNotifierItemObject _sniObject;

  DBusClient? _client;
  StreamSubscription<DBusNameOwnerChangedEvent>? _watcherSub;
  Future<void> _queue = Future<void>.value();
  bool _disposed = false;
  bool _registeredOnce = false;

  static Future<Uint8List> _defaultReadIconBytes(String path) async {
    if (p.isAbsolute(path)) {
      return File(path).readAsBytes();
    }
    final ByteData data = await rootBundle.load(path);
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }

  void _enqueue(Future<void> Function() task) {
    _queue = _queue.then((_) async {
      if (_disposed) {
        return;
      }
      try {
        await task();
      } on Object catch (error, stackTrace) {
        talker.warning(
          '[DesktopTray] Linux SNI operation failed',
          error,
          stackTrace,
        );
      }
    });
  }

  Future<void> _connectAndRegister() async {
    final DBusClient client = _createClient();
    _client = client;
    await client.registerObject(_sniObject);
    await client.registerObject(_menuObject);
    _watcherSub = client.nameOwnerChanged
        .where(
          (DBusNameOwnerChangedEvent event) =>
              _kWatcherNames.contains(event.name) &&
              event.newOwner != null &&
              event.newOwner!.isNotEmpty,
        )
        .listen((_) => _enqueue(_registerWithWatcher));
    await _registerWithWatcher();
  }

  Future<void> _registerWithWatcher() async {
    final DBusClient? client = _client;
    if (client == null || _disposed) {
      return;
    }
    for (final String watcherName in _kWatcherNames) {
      try {
        final DBusRemoteObject watcher = DBusRemoteObject(
          client,
          name: watcherName,
          path: _kWatcherPath,
        );
        await watcher.callMethod(
          watcherName,
          'RegisterStatusNotifierItem',
          <DBusValue>[DBusString(_kSniPath.value)],
          replySignature: DBusSignature(''),
        );
        if (!_registeredOnce) {
          _registeredOnce = true;
          talker.info(
            '[DesktopTray] Registered Linux SNI with $watcherName '
            '(${client.uniqueName}${_kSniPath.value})',
          );
        }
        return;
      } on Object {
        // Try next watcher name.
      }
    }
    talker.warning('[DesktopTray] No StatusNotifierWatcher accepted SNI');
  }

  @override
  void setIcon(String path, {required bool template}) {
    _enqueue(() async {
      final Uint8List bytes = await _readIconBytes(path);
      if (_disposed) {
        return;
      }
      final ({int width, int height, Uint8List argb})? pixmap = decodeSniPixmap(
        bytes,
      );
      if (pixmap == null) {
        talker.warning('[DesktopTray] Unable to decode tray icon $path');
        return;
      }
      _sniObject.setPixmap(pixmap);
      await _sniObject.emitSignal(_kSniInterface, 'NewIcon');
    });
  }

  @override
  void setTooltip(String? tooltip) {
    final String value = tooltip ?? '';
    _enqueue(() async {
      _sniObject.setTooltip(value);
      await _sniObject.emitSignal(_kSniInterface, 'NewTitle');
      await _sniObject.emitSignal(_kSniInterface, 'NewToolTip');
    });
  }

  @override
  void setMenu(List<StatusMenuEntry> entries) {
    _enqueue(() async {
      final bool hadMenu = _menuObject.hasItems;
      final int revision = _menuObject.replaceEntries(entries);
      if (_menuObject.hasItems != hadMenu) {
        await _sniObject.emitPropertiesChanged(
          _kSniInterface,
          changedProperties: <String, DBusValue>{'Menu': _sniObject.menuPath},
        );
      }
      await _menuObject.emitSignal(_kMenuInterface, 'LayoutUpdated', <DBusValue>[
        DBusUint32(revision),
        const DBusInt32(0),
      ]);
    });
  }

  @override
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    final StreamSubscription<DBusNameOwnerChangedEvent>? sub = _watcherSub;
    _watcherSub = null;
    final DBusClient? client = _client;
    _client = null;
    unawaited(_shutdown(sub, client));
  }

  Future<void> _shutdown(
    StreamSubscription<DBusNameOwnerChangedEvent>? sub,
    DBusClient? client,
  ) async {
    await sub?.cancel().catchError((_) {});
    if (client != null) {
      await client.unregisterObject(_menuObject).catchError((_) {});
      await client.unregisterObject(_sniObject).catchError((_) {});
      await client.close().catchError((_) {});
    }
  }
}

class _StatusNotifierItemObject extends DBusObject {
  _StatusNotifierItemObject({
    required this.id,
    required this.onActivated,
    required this.hasMenu,
  }) : super(_kSniPath);

  final String id;
  final VoidCallback onActivated;
  final bool Function() hasMenu;

  String _tooltip = '';
  ({int width, int height, Uint8List argb})? _pixmap;

  void setPixmap(({int width, int height, Uint8List argb}) pixmap) {
    _pixmap = pixmap;
  }

  void setTooltip(String tooltip) {
    _tooltip = tooltip;
  }

  DBusObjectPath get menuPath => hasMenu() ? _kMenuPath : _kNoMenuPath;

  DBusArray _emptyPixmaps() =>
      DBusArray(DBusSignature('(iiay)'), const <DBusValue>[]);

  DBusArray _iconPixmaps() {
    final ({int width, int height, Uint8List argb})? pixmap = _pixmap;
    if (pixmap == null) {
      return _emptyPixmaps();
    }
    return DBusArray(DBusSignature('(iiay)'), <DBusValue>[
      DBusStruct(<DBusValue>[
        DBusInt32(pixmap.width),
        DBusInt32(pixmap.height),
        DBusArray.byte(pixmap.argb),
      ]),
    ]);
  }

  Map<String, DBusValue> _properties() => <String, DBusValue>{
    'Category': const DBusString('Communications'),
    'Id': DBusString(id),
    'Title': DBusString(_tooltip),
    'Status': const DBusString('Active'),
    'WindowId': const DBusInt32(0),
    'IconName': const DBusString(''),
    'IconPixmap': _iconPixmaps(),
    'OverlayIconName': const DBusString(''),
    'OverlayIconPixmap': _emptyPixmaps(),
    'AttentionIconName': const DBusString(''),
    'AttentionIconPixmap': _emptyPixmaps(),
    'AttentionMovieName': const DBusString(''),
    'ToolTip': DBusStruct(<DBusValue>[
      const DBusString(''),
      _emptyPixmaps(),
      DBusString(_tooltip),
      const DBusString(''),
    ]),
    'ItemIsMenu': const DBusBoolean(false),
    'Menu': menuPath,
    'XAyatanaLabel': const DBusString(''),
    'XAyatanaLabelGuide': const DBusString(''),
  };

  @override
  List<DBusIntrospectInterface> introspect() => <DBusIntrospectInterface>[
    DBusIntrospectInterface(
      _kSniInterface,
      methods: <DBusIntrospectMethod>[
        DBusIntrospectMethod(
          'Activate',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'x',
            ),
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'y',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'SecondaryActivate',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'x',
            ),
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'y',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'ContextMenu',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'x',
            ),
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'y',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'Scroll',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'delta',
            ),
            DBusIntrospectArgument(
              DBusSignature('s'),
              DBusArgumentDirection.in_,
              name: 'orientation',
            ),
          ],
        ),
      ],
      signals: <DBusIntrospectSignal>[
        DBusIntrospectSignal('NewTitle'),
        DBusIntrospectSignal('NewIcon'),
        DBusIntrospectSignal('NewAttentionIcon'),
        DBusIntrospectSignal('NewOverlayIcon'),
        DBusIntrospectSignal('NewToolTip'),
        DBusIntrospectSignal(
          'NewStatus',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('s'),
              DBusArgumentDirection.out,
              name: 'status',
            ),
          ],
        ),
      ],
      properties: <DBusIntrospectProperty>[
        DBusIntrospectProperty(
          'Category',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'Id',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'Title',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'Status',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'WindowId',
          DBusSignature('i'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'IconName',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'IconPixmap',
          DBusSignature('a(iiay)'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'OverlayIconName',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'OverlayIconPixmap',
          DBusSignature('a(iiay)'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'AttentionIconName',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'AttentionIconPixmap',
          DBusSignature('a(iiay)'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'AttentionMovieName',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'ToolTip',
          DBusSignature('(sa(iiay)ss)'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'ItemIsMenu',
          DBusSignature('b'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'Menu',
          DBusSignature('o'),
          access: DBusPropertyAccess.read,
        ),
      ],
    ),
  ];

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    if (interface != _kSniInterface) {
      return DBusMethodErrorResponse.unknownInterface();
    }
    final DBusValue? value = _properties()[name];
    return value == null
        ? DBusMethodErrorResponse.unknownProperty()
        : DBusGetPropertyResponse(value);
  }

  @override
  Future<DBusMethodResponse> getAllProperties(String interface) async {
    if (interface != _kSniInterface) {
      return DBusGetAllPropertiesResponse(const <String, DBusValue>{});
    }
    return DBusGetAllPropertiesResponse(_properties());
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    if (methodCall.interface != _kSniInterface) {
      return DBusMethodErrorResponse.unknownInterface();
    }
    switch (methodCall.name) {
      case 'Activate':
        onActivated();
        return DBusMethodSuccessResponse();
      case 'SecondaryActivate':
      case 'ContextMenu':
      case 'Scroll':
        return DBusMethodSuccessResponse();
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

class _MenuNode {
  _MenuNode({
    required this.id,
    required this.properties,
    this.children = const <_MenuNode>[],
    this.onSelected,
  });

  final int id;
  final Map<String, DBusValue> properties;
  final List<_MenuNode> children;
  final VoidCallback? onSelected;
}

class _DbusMenuObject extends DBusObject {
  _DbusMenuObject() : super(_kMenuPath) {
    _resetRoot();
  }

  int _revision = 1;
  late _MenuNode _root;
  final Map<int, _MenuNode> _nodes = <int, _MenuNode>{};

  bool get hasItems => _root.children.isNotEmpty;

  void _resetRoot() {
    _root = _MenuNode(
      id: 0,
      properties: const <String, DBusValue>{
        'children-display': DBusString('submenu'),
      },
    );
    _nodes
      ..clear()
      ..[0] = _root;
  }

  int replaceEntries(List<StatusMenuEntry> entries) {
    int nextId = 1;
    final Map<int, _MenuNode> nodes = <int, _MenuNode>{};

    List<_MenuNode> buildList(List<StatusMenuEntry> source) {
      final List<_MenuNode> result = <_MenuNode>[];
      for (final StatusMenuEntry entry in source) {
        final int id = nextId++;
        late final _MenuNode node;
        switch (entry) {
          case StatusMenuSeparator():
            node = _MenuNode(
              id: id,
              properties: const <String, DBusValue>{
                'type': DBusString('separator'),
                'visible': DBusBoolean(true),
                'enabled': DBusBoolean(true),
              },
            );
          case StatusMenuSubmenu(:final String label, :final entries):
            final List<_MenuNode> children = buildList(entries);
            node = _MenuNode(
              id: id,
              properties: <String, DBusValue>{
                'label': DBusString(_escapeDbusMenuLabel(label)),
                'children-display': const DBusString('submenu'),
                'visible': const DBusBoolean(true),
                'enabled': const DBusBoolean(true),
              },
              children: children,
            );
          case StatusMenuAction(
            :final String label,
            :final bool? checked,
            :final VoidCallback onSelected,
          ):
            node = _MenuNode(
              id: id,
              properties: <String, DBusValue>{
                'label': DBusString(_escapeDbusMenuLabel(label)),
                'visible': const DBusBoolean(true),
                'enabled': const DBusBoolean(true),
                if (checked != null) ...<String, DBusValue>{
                  'toggle-type': const DBusString('checkmark'),
                  'toggle-state': DBusInt32(checked ? 1 : 0),
                },
              },
              onSelected: onSelected,
            );
        }
        nodes[id] = node;
        result.add(node);
      }
      return result;
    }

    final List<_MenuNode> rootChildren = buildList(entries);
    _root = _MenuNode(
      id: 0,
      properties: const <String, DBusValue>{
        'children-display': DBusString('submenu'),
      },
      children: rootChildren,
    );
    nodes[0] = _root;
    _nodes
      ..clear()
      ..addAll(nodes);
    return ++_revision;
  }

  Map<String, DBusValue> _filterProperties(
    Map<String, DBusValue> props,
    Set<String> requested,
  ) {
    if (requested.isEmpty) {
      return props;
    }
    return <String, DBusValue>{
      for (final MapEntry<String, DBusValue> e in props.entries)
        if (requested.contains(e.key)) e.key: e.value,
    };
  }

  DBusStruct _encodeNode(
    _MenuNode node,
    int depth,
    Set<String> requestedProps,
  ) {
    final List<DBusValue> encodedChildren = depth == 0
        ? const <DBusValue>[]
        : <DBusValue>[
            for (final _MenuNode child in node.children)
              DBusVariant(
                _encodeNode(
                  child,
                  depth < 0 ? -1 : depth - 1,
                  requestedProps,
                ),
              ),
          ];
    return DBusStruct(<DBusValue>[
      DBusInt32(node.id),
      DBusDict.stringVariant(_filterProperties(node.properties, requestedProps)),
      DBusArray(DBusSignature('v'), encodedChildren),
    ]);
  }

  bool _handleEvent(int id, String eventId) {
    final _MenuNode? node = _nodes[id];
    if (node == null) {
      return false;
    }
    if (eventId == 'clicked') {
      node.onSelected?.call();
    }
    return true;
  }

  @override
  List<DBusIntrospectInterface> introspect() => <DBusIntrospectInterface>[
    DBusIntrospectInterface(
      _kMenuInterface,
      methods: <DBusIntrospectMethod>[
        DBusIntrospectMethod(
          'GetLayout',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'parentId',
            ),
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'recursionDepth',
            ),
            DBusIntrospectArgument(
              DBusSignature('as'),
              DBusArgumentDirection.in_,
              name: 'propertyNames',
            ),
            DBusIntrospectArgument(
              DBusSignature('u'),
              DBusArgumentDirection.out,
              name: 'revision',
            ),
            DBusIntrospectArgument(
              DBusSignature('(ia{sv}av)'),
              DBusArgumentDirection.out,
              name: 'layout',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'GetGroupProperties',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('ai'),
              DBusArgumentDirection.in_,
              name: 'ids',
            ),
            DBusIntrospectArgument(
              DBusSignature('as'),
              DBusArgumentDirection.in_,
              name: 'propertyNames',
            ),
            DBusIntrospectArgument(
              DBusSignature('a(ia{sv})'),
              DBusArgumentDirection.out,
              name: 'properties',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'GetProperty',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'id',
            ),
            DBusIntrospectArgument(
              DBusSignature('s'),
              DBusArgumentDirection.in_,
              name: 'name',
            ),
            DBusIntrospectArgument(
              DBusSignature('v'),
              DBusArgumentDirection.out,
              name: 'value',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'Event',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'id',
            ),
            DBusIntrospectArgument(
              DBusSignature('s'),
              DBusArgumentDirection.in_,
              name: 'eventId',
            ),
            DBusIntrospectArgument(
              DBusSignature('v'),
              DBusArgumentDirection.in_,
              name: 'data',
            ),
            DBusIntrospectArgument(
              DBusSignature('u'),
              DBusArgumentDirection.in_,
              name: 'timestamp',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'EventGroup',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('a(isvu)'),
              DBusArgumentDirection.in_,
              name: 'events',
            ),
            DBusIntrospectArgument(
              DBusSignature('ai'),
              DBusArgumentDirection.out,
              name: 'idErrors',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'AboutToShow',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.in_,
              name: 'id',
            ),
            DBusIntrospectArgument(
              DBusSignature('b'),
              DBusArgumentDirection.out,
              name: 'needUpdate',
            ),
          ],
        ),
        DBusIntrospectMethod(
          'AboutToShowGroup',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('ai'),
              DBusArgumentDirection.in_,
              name: 'ids',
            ),
            DBusIntrospectArgument(
              DBusSignature('ai'),
              DBusArgumentDirection.out,
              name: 'updatesNeeded',
            ),
            DBusIntrospectArgument(
              DBusSignature('ai'),
              DBusArgumentDirection.out,
              name: 'idErrors',
            ),
          ],
        ),
      ],
      signals: <DBusIntrospectSignal>[
        DBusIntrospectSignal(
          'LayoutUpdated',
          args: <DBusIntrospectArgument>[
            DBusIntrospectArgument(
              DBusSignature('u'),
              DBusArgumentDirection.out,
              name: 'revision',
            ),
            DBusIntrospectArgument(
              DBusSignature('i'),
              DBusArgumentDirection.out,
              name: 'parent',
            ),
          ],
        ),
      ],
      properties: <DBusIntrospectProperty>[
        DBusIntrospectProperty(
          'Version',
          DBusSignature('u'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'TextDirection',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'Status',
          DBusSignature('s'),
          access: DBusPropertyAccess.read,
        ),
        DBusIntrospectProperty(
          'IconThemePath',
          DBusSignature('as'),
          access: DBusPropertyAccess.read,
        ),
      ],
    ),
  ];

  Map<String, DBusValue> _menuProperties() => <String, DBusValue>{
    'Version': const DBusUint32(3),
    'TextDirection': const DBusString('ltr'),
    'Status': const DBusString('normal'),
    'IconThemePath': DBusArray.string(const <String>[]),
  };

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    if (interface != _kMenuInterface) {
      return DBusMethodErrorResponse.unknownInterface();
    }
    final DBusValue? value = _menuProperties()[name];
    return value == null
        ? DBusMethodErrorResponse.unknownProperty()
        : DBusGetPropertyResponse(value);
  }

  @override
  Future<DBusMethodResponse> getAllProperties(String interface) async {
    if (interface != _kMenuInterface) {
      return DBusGetAllPropertiesResponse(const <String, DBusValue>{});
    }
    return DBusGetAllPropertiesResponse(_menuProperties());
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    if (methodCall.interface != _kMenuInterface) {
      return DBusMethodErrorResponse.unknownInterface();
    }
    switch (methodCall.name) {
      case 'GetLayout':
        if (methodCall.values.length != 3) {
          return DBusMethodErrorResponse.invalidArgs();
        }
        final int parentId = methodCall.values[0].asInt32();
        final int depth = methodCall.values[1].asInt32();
        final Set<String> propNames = methodCall.values[2]
            .asStringArray()
            .toSet();
        final _MenuNode? parent = _nodes[parentId];
        if (parent == null) {
          return DBusMethodErrorResponse.invalidArgs('Unknown menu id');
        }
        return DBusMethodSuccessResponse(<DBusValue>[
          DBusUint32(_revision),
          _encodeNode(parent, depth, propNames),
        ]);
      case 'GetGroupProperties':
        if (methodCall.values.length != 2) {
          return DBusMethodErrorResponse.invalidArgs();
        }
        final List<int> ids = methodCall.values[0].asInt32Array().toList();
        final Set<String> propNames = methodCall.values[1]
            .asStringArray()
            .toSet();
        final Iterable<int> targetIds = ids.isEmpty ? _nodes.keys : ids;
        final List<DBusValue> items = <DBusValue>[
          for (final int id in targetIds)
            if (_nodes[id] case final _MenuNode node)
              DBusStruct(<DBusValue>[
                DBusInt32(id),
                DBusDict.stringVariant(
                  _filterProperties(node.properties, propNames),
                ),
              ]),
        ];
        return DBusMethodSuccessResponse(<DBusValue>[
          DBusArray(DBusSignature('(ia{sv})'), items),
        ]);
      case 'GetProperty':
        if (methodCall.values.length != 2) {
          return DBusMethodErrorResponse.invalidArgs();
        }
        final int id = methodCall.values[0].asInt32();
        final String name = methodCall.values[1].asString();
        final DBusValue? value = _nodes[id]?.properties[name];
        return value == null
            ? DBusMethodErrorResponse.unknownProperty()
            : DBusMethodSuccessResponse(<DBusValue>[DBusVariant(value)]);
      case 'Event':
        if (methodCall.values.length != 4) {
          return DBusMethodErrorResponse.invalidArgs();
        }
        _handleEvent(
          methodCall.values[0].asInt32(),
          methodCall.values[1].asString(),
        );
        return DBusMethodSuccessResponse();
      case 'EventGroup':
        if (methodCall.values.length != 1) {
          return DBusMethodErrorResponse.invalidArgs();
        }
        final List<int> errors = <int>[];
        for (final DBusValue entry in methodCall.values[0].asArray()) {
          final List<DBusValue> fields = entry.asStruct();
          final int id = fields[0].asInt32();
          final String eventId = fields[1].asString();
          if (!_handleEvent(id, eventId)) {
            errors.add(id);
          }
        }
        return DBusMethodSuccessResponse(<DBusValue>[DBusArray.int32(errors)]);
      case 'AboutToShow':
        return DBusMethodSuccessResponse(const <DBusValue>[DBusBoolean(false)]);
      case 'AboutToShowGroup':
        return DBusMethodSuccessResponse(<DBusValue>[
          DBusArray.int32(const <int>[]),
          DBusArray.int32(const <int>[]),
        ]);
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}
