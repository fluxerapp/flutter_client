import 'dart:ffi';

final int Function(int) _isIconic = DynamicLibrary.open(
  'user32.dll',
).lookupFunction<Int32 Function(IntPtr), int Function(int)>('IsIconic');

bool isWindowMinimized(String sourceId) {
  final int? window = int.tryParse(sourceId);
  return window != null && _isIconic(window) != 0;
}
