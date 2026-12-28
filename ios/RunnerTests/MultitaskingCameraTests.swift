import AVFoundation
import WebRTC
import XCTest
import flutter_webrtc
@testable import fluxer_voice

private final class FakeCaptureSession: AVCaptureSession {
  let supported: Bool
  private(set) var enabled = false

  init(supported: Bool) {
    self.supported = supported
    super.init()
  }

  override var isMultitaskingCameraAccessSupported: Bool { supported }

  override var isMultitaskingCameraAccessEnabled: Bool {
    get { enabled }
    set { enabled = newValue }
  }
}

final class MultitaskingCameraTests: XCTestCase {
  func testEveryNewCameraStaysOnWhileMultitasking() {
    let plugin = FlutterWebRTCPlugin()
    let camera = MultitaskingCamera(plugin: plugin)
    withExtendedLifetime(camera) {
      for _ in 0..<2 {
        let session = FakeCaptureSession(supported: true)
        plugin.videoCapturer = RTCCameraVideoCapturer(delegate: nil, captureSession: session)
        XCTAssertTrue(session.enabled)
        plugin.videoCapturer = nil
      }
    }
  }

  func testUnsupportedDevicesKeepTheDefault() {
    let plugin = FlutterWebRTCPlugin()
    let camera = MultitaskingCamera(plugin: plugin)
    withExtendedLifetime(camera) {
      let session = FakeCaptureSession(supported: false)
      plugin.videoCapturer = RTCCameraVideoCapturer(delegate: nil, captureSession: session)
      XCTAssertFalse(session.enabled)
    }
  }

  func testTheAppMayUseTheCameraWhileMultitasking() throws {
    guard #available(iOS 18.0, *) else {
      throw XCTSkip("Needs iOS 18")
    }
    XCTAssertTrue(AVCaptureSession().isMultitaskingCameraAccessSupported)
  }
}
