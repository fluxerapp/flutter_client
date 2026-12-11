import 'dart:ffi';
import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:ffi/ffi.dart';

typedef SystemIdleTimeReader = Future<Duration?> Function();

const int _kCombinedSessionState = 0;
const int _kAnyInputEventType = 0xFFFFFFFF;
const int _kTickCountMask = 0xFFFFFFFF;
const String _kMutterIdleMonitor = 'org.gnome.Mutter.IdleMonitor';
const Duration _kBusTimeout = Duration(seconds: 5);

final class _LastInputInfo extends Struct {
  @Uint32()
  external int cbSize;

  @Uint32()
  external int dwTime;
}

final double Function(int, int) _secondsSinceLastEvent =
    DynamicLibrary.process().lookupFunction<
      Double Function(Int32, Uint32),
      double Function(int, int)
    >('CGEventSourceSecondsSinceLastEventType');

final int Function(Pointer<_LastInputInfo>) _getLastInputInfo =
    DynamicLibrary.open('user32.dll').lookupFunction<
      Int32 Function(Pointer<_LastInputInfo>),
      int Function(Pointer<_LastInputInfo>)
    >('GetLastInputInfo');

final int Function() _getTickCount = DynamicLibrary.open(
  'kernel32.dll',
).lookupFunction<Uint32 Function(), int Function()>('GetTickCount');

Future<Duration?> readSystemIdleTime() async {
  try {
    if (Platform.isMacOS) {
      return _readMacIdleTime();
    }
    if (Platform.isWindows) {
      return _readWindowsIdleTime();
    }
    if (Platform.isLinux) {
      return await _readMutterIdleTime();
    }
  } on Object {
    return null;
  }
  return null;
}

Duration? _readMacIdleTime() {
  final double seconds = _secondsSinceLastEvent(
    _kCombinedSessionState,
    _kAnyInputEventType,
  );
  if (!seconds.isFinite || seconds < 0) {
    return null;
  }
  return Duration(
    microseconds: (seconds * Duration.microsecondsPerSecond).floor(),
  );
}

Duration? _readWindowsIdleTime() {
  return using((Arena arena) {
    final Pointer<_LastInputInfo> info = arena<_LastInputInfo>();
    info.ref.cbSize = sizeOf<_LastInputInfo>();
    if (_getLastInputInfo(info) == 0) {
      return null;
    }
    return Duration(
      milliseconds: (_getTickCount() - info.ref.dwTime) & _kTickCountMask,
    );
  });
}

Future<Duration?> _readMutterIdleTime() async {
  final DBusClient client = DBusClient.session();
  try {
    final DBusMethodSuccessResponse reply =
        await DBusRemoteObject(
              client,
              name: _kMutterIdleMonitor,
              path: DBusObjectPath('/org/gnome/Mutter/IdleMonitor/Core'),
            )
            .callMethod(
              _kMutterIdleMonitor,
              'GetIdletime',
              <DBusValue>[],
              replySignature: DBusSignature('t'),
              noAutoStart: true,
            )
            .timeout(_kBusTimeout);
    return Duration(milliseconds: reply.values.single.asUint64());
  } finally {
    client.close().ignore();
  }
}
