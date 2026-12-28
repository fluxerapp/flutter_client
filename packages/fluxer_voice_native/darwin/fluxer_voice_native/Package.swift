// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "fluxer_voice_native",
    platforms: [
        .iOS("16.0"),
        .macOS("12.0")
    ],
    products: [
        .library(name: "fluxer-voice-native", targets: ["fluxer_voice_native"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(name: "fluxer_voice", path: "../fluxer_voice"),
        .package(name: "flutter_webrtc", path: "../flutter_webrtc")
    ],
    targets: [
        .target(
            name: "fluxer_voice_native",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(
                    name: "fluxer-voice", package: "fluxer_voice",
                    condition: .when(platforms: [.iOS])),
                .product(name: "flutter-webrtc", package: "flutter_webrtc"),
                .product(name: "WebRTC", package: "flutter_webrtc")
            ],
            linkerSettings: [
                .linkedFramework("VideoToolbox"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("ScreenCaptureKit", .when(platforms: [.macOS]))
            ]
        )
    ]
)
