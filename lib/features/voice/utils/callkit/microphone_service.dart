import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';

const MethodChannel _channel = MethodChannel('fluxer_app/voice_task_removed');

Future<void> refreshAndroidMicrophoneService() async {
  if (defaultTargetPlatform != TargetPlatform.android ||
      shouldDeferMobileCallKitStartCall(
        isMobileCallKitPlatform: true,
        lifecycleState: WidgetsBinding.instance.lifecycleState,
      )) {
    return;
  }
  try {
    await _channel.invokeMethod<void>('microphoneWanted');
  } on Object {
    return;
  }
}
