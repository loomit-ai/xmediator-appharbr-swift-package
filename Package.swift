// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorAppHarbr",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorAppHarbr", targets: ["XMediatorAppHarbrTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", exact: "1.39.0"),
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
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorAppHarbr/XMediatorAppHarbr-1.39.0.0.zip",
            checksum: "86c728b1ecd14c6a4abf36183da94ff868205f31c14ece037e13942c294f4435"
        ),
    ]
)
