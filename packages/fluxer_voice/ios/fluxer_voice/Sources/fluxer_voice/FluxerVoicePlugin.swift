import Flutter
import UIKit
import flutter_webrtc

public final class FluxerVoicePlugin: NSObject, FlutterPlugin {
  private let activeRoute = VoiceActiveRouteBridge()
  private let callGuard = SystemVoiceCallGuard()
  private let camera: MultitaskingCamera
  private let noiseFilter = VoiceNoiseFilter()
  private let pip: VoicePipController

  private init(registrar: FlutterPluginRegistrar) {
    camera = MultitaskingCamera(
      plugin: FlutterWebRTCPlugin.instance(for: registrar.messenger()))
    pip = VoicePipController { [weak registrar] in
      registrar?.viewController?.view
    }
    super.init()
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let messenger = registrar.messenger()
    let plugin = FluxerVoicePlugin(registrar: registrar)
    plugin.activeRoute.register(messenger: messenger)
    SystemVoiceCallGuardHostApiSetup.setUp(binaryMessenger: messenger, api: plugin.callGuard)
    VoiceNoiseFilterHostApiSetup.setUp(binaryMessenger: messenger, api: plugin.noiseFilter)
    VoicePipHostApiSetup.setUp(binaryMessenger: messenger, api: plugin.pip)
    VoicePipEventsStreamHandler.register(with: messenger, streamHandler: plugin.pip.events)
    registrar.register(
      VoiceRoutePickerViewFactory(messenger: messenger),
      withId: "fluxer_app/voice_route_picker"
    )
    registrar.publish(plugin)
  }
}
