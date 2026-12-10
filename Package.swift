// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXPubMaticSDKAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXPubMaticSDKAdapter",
            targets: ["CloudXPubMaticSDKAdapterPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.14.0"
        ),
        .package(
            url: "https://github.com/PubMatic/OpenWrapSDK-Swift-Package.git",
            exact: "5.5.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXPubMaticSDKAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-pubmaticsdk/releases/download/binary/5050000.0.0/CloudXPubMaticSDKAdapter.xcframework.zip",
            checksum: "19a106dc58611cdb368349b2dab5c920f2c21839bab4e0a197488965319c557a"
        ),
        .target(
            name: "CloudXPubMaticSDKAdapterPackage",
            dependencies: [
                "CloudXPubMaticSDKAdapter",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "OpenWrapSDK", package: "openwrapsdk-swift-package"),
            ]
        ),
        .testTarget(
            name: "CloudXPubMaticSDKAdapterSwiftTests",
            dependencies: ["CloudXPubMaticSDKAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXPubMaticSDKAdapterObjCTests",
            dependencies: ["CloudXPubMaticSDKAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
