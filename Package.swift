// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorAppHarbr",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorAppHarbr", targets: ["XMediatorAppHarbrTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", exact: "1.38.2"),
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
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorAppHarbr/XMediatorAppHarbr-1.38.2.0.zip",
            checksum: "2d95519e178622ff76c41ce4043f9783f0fd1da38abf16bd847b4095877129ac"
        ),
    ]
)
