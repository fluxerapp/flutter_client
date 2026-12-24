import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/talker.dart';

const MethodChannel _kLinuxRuntimeChannel = MethodChannel(
  'com.fluxer.oxygen/linux_runtime',
);

bool _linuxWebViewPluginLoaded = false;
Future<bool>? _linuxWebViewPluginLoadInFlight;

/// True when the native WebView plugin is ready to instantiate an InAppWebView.
/// On non-Linux platforms this is always true.
bool get isLinuxWebViewPluginReady =>
    kIsWeb || !Platform.isLinux || _linuxWebViewPluginLoaded;

/// Lazy-loads `libflutter_inappwebview_linux_plugin.so` (and WPE WebKit) on
/// first use so idle desktop sessions do not pay ~58 MiB for an unused WebView.
Future<bool> ensureLinuxWebViewPlugin() async {
  if (isLinuxWebViewPluginReady) {
    return true;
  }
  return _linuxWebViewPluginLoadInFlight ??= _loadLinuxWebViewPlugin();
}

Future<bool> _loadLinuxWebViewPlugin() async {
  try {
    final bool loaded =
        await _kLinuxRuntimeChannel.invokeMethod<bool>('ensureWebViewPlugin') ??
        false;
    _linuxWebViewPluginLoaded = loaded;
    return loaded;
  } on MissingPluginException {
    // Non-local runner builds link the plugin eagerly at startup.
    _linuxWebViewPluginLoaded = true;
    return true;
  } on Object catch (error) {
    talker.warning('[LinuxRuntime] Failed to lazy-load WebView plugin: $error');
    return false;
  } finally {
    _linuxWebViewPluginLoadInFlight = null;
  }
}

/// Asks glibc to return unused heap pages back to the OS.
Future<void> trimLinuxNativeHeap() async {
  if (kIsWeb || !Platform.isLinux) {
    return;
  }
  try {
    await _kLinuxRuntimeChannel.invokeMethod<bool>('mallocTrim');
  } on MissingPluginException {
    // Ignored on runners without the runtime channel (e.g. unit tests).
  } on Object catch (error) {
    talker.debug('[LinuxRuntime] mallocTrim failed: $error');
  }
}

@visibleForTesting
void resetLinuxRuntimeForTesting() {
  _linuxWebViewPluginLoaded = false;
  _linuxWebViewPluginLoadInFlight = null;
}
