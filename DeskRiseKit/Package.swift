// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "DeskRiseKit",
    platforms: [.macOS(.v14)],
    products: [.library(name: "DeskRiseKit", targets: ["DeskRiseKit"])],
    targets: [
        .target(name: "DeskRiseKit"),
        .testTarget(name: "DeskRiseKitTests", dependencies: ["DeskRiseKit"]),
    ]
)
