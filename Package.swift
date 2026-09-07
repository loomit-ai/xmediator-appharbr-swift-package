// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorAppHarbr",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorAppHarbr", targets: ["XMediatorAppHarbrTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", exact: "1.35.0"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.163.0")),
    ],
    targets: [
        .target(
            name: "XMediatorAppHarbrTarget",
            dependencies: [
                .target(name: "XMediatorAppHarbr"),
                .product(name: "XMediator", package: "xmediator-swift-package"),
                .product(name: "AppHarbrSDK", package: "AppHarbrSDK"),
            ],
            path: "XMediatorAppHarbrTarget",
            linkerSettings: []
        ),
        .binaryTarget(
            name: "XMediatorAppHarbr",
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorAppHarbr/XMediatorAppHarbr-1.35.0.0.zip",
            checksum: "891631c6f73c5cc5a1c2798bea569a0b8d2336c05141dea8784951aace2c8615"
        ),
    ]
)
