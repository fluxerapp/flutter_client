// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "fluxer_handoff",
    platforms: [
        .iOS("16.0"),
        .macOS("12.0")
    ],
    products: [
        .library(name: "fluxer-handoff", targets: ["fluxer_handoff"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "fluxer_handoff",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        )
    ]
)
