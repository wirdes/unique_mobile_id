// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "unique_mobile_id",
    platforms: [
        .iOS("12.0"),
    ],
    products: [
        .library(name: "unique-mobile-id", targets: ["unique_mobile_id"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "unique_mobile_id",
            dependencies: [],
            resources: []
        ),
    ]
)
