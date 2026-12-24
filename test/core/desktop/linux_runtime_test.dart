import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/linux_runtime.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel(
    'com.fluxer.oxygen/linux_runtime',
  );

  late List<String> calls;

  setUp(() {
    calls = <String>[];
    resetLinuxRuntimeForTesting();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
          calls.add(call.method);
          return true;
        });
  });

  tearDown(() {
    resetLinuxRuntimeForTesting();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('ensureLinuxWebViewPlugin loads lazily once and caches ready state', () async {
    expect(isLinuxWebViewPluginReady, isFalse);

    expect(await ensureLinuxWebViewPlugin(), isTrue);
    expect(isLinuxWebViewPluginReady, isTrue);
    expect(await ensureLinuxWebViewPlugin(), isTrue);

    expect(calls, <String>['ensureWebViewPlugin']);
  });

  test('trimLinuxNativeHeap invokes mallocTrim on Linux', () async {
    await trimLinuxNativeHeap();
    expect(calls, <String>['mallocTrim']);
  });
}
