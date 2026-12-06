// ignore_for_file: document_ignores, one_member_abstracts

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'fluxer_handoff',
    dartOut: 'lib/src/messages.g.dart',
    kotlinOut: 'android/src/main/kotlin/com/fluxer/handoff/Messages.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.fluxer.handoff',
      errorClassName: 'FluxerHandoffError',
    ),
    swiftOut: 'darwin/fluxer_handoff/Sources/fluxer_handoff/Messages.g.swift',
    swiftOptions: SwiftOptions(errorClassName: 'FluxerHandoffError'),
  ),
)
class HandoffTarget {
  HandoffTarget({required this.path, required this.instanceWebAppBase});

  String path;
  String instanceWebAppBase;
}

@HostApi()
abstract class HandoffHostApi {
  void setHandoffTarget(HandoffTarget? target);
}
