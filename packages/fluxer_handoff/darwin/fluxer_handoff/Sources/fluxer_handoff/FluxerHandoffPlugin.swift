import Foundation

#if os(iOS)
  import Flutter
#elseif os(macOS)
  import FlutterMacOS
#endif

public final class FluxerHandoffPlugin: NSObject, FlutterPlugin, HandoffHostApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    #if os(iOS)
      let messenger = registrar.messenger()
    #else
      let messenger = registrar.messenger
    #endif
    HandoffHostApiSetup.setUp(binaryMessenger: messenger, api: FluxerHandoffPlugin())
  }

  func setHandoffTarget(target: HandoffTarget?) throws {
    HandoffActivityPublisher.shared.update(
      path: target?.path,
      instanceWebAppBase: target?.instanceWebAppBase
    )
  }
}
