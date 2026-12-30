#if os(macOS)
  import FlutterMacOS
  import ScreenCaptureKit

  final class ScreenCursor: ScreenCursorHostApi {
    private static var visible = true

    private static let installed: Void = {
      guard #available(macOS 13.0, *) else {
        return
      }
      typealias Setter = @convention(c) (AnyObject, Selector, Bool) -> Void
      let selector = #selector(setter: SCStreamConfiguration.showsCursor)
      guard let method = class_getInstanceMethod(SCStreamConfiguration.self, selector) else {
        return
      }
      let original = unsafeBitCast(method_getImplementation(method), to: Setter.self)
      let replacement: @convention(block) (AnyObject, Bool) -> Void = { configuration, shows in
        original(configuration, selector, shows && visible)
      }
      method_setImplementation(method, imp_implementationWithBlock(replacement))
    }()

    init(messenger: FlutterBinaryMessenger) {
      ScreenCursorHostApiSetup.setUp(binaryMessenger: messenger, api: self)
    }

    func setVisible(visible: Bool) {
      Self.visible = visible
      if !visible {
        _ = Self.installed
      }
    }
  }
#endif
