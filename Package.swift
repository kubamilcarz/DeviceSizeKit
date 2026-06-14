// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "DeviceSizeKit",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "DeviceSizeKit",
            targets: ["DeviceSizeKit"]
        ),
    ],
    targets: [
        .target(
            name: "DeviceSizeKit"
        ),
        .testTarget(
            name: "DeviceSizeKitTests",
            dependencies: ["DeviceSizeKit"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
