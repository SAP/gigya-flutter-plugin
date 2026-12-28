// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "gigya_flutter_plugin",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "gigya-flutter-plugin", targets: ["gigya_flutter_plugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/SAP/gigya-swift-sdk", from: "1.8.5"),
    ],
    targets: [
        .target(
            name: "gigya_flutter_plugin",
            dependencies: [
                .product(name: "Gigya", package: "gigya-swift-sdk"),
                .product(name: "GigyaAuth", package: "gigya-swift-sdk"),
            ],
            path: "Sources/gigya_flutter_plugin",
            cSettings: [
                .headerSearchPath("include/gigya_flutter_plugin")
            ]
        )
    ]
)
