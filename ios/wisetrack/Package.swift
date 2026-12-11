// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "wisetrack",
    platforms: [.iOS(.v15)],
    products: [.library(name: "wisetrack", targets: ["wisetrack"])],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/wisetrack-io/ios-sdk-spm.git", exact: "3.0.1"),
    ],
    targets: [
        .target(
            name: "wisetrack",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "WiseTrackLib", package: "ios-sdk-spm"),
            ]
        ),
    ]
)
