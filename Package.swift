// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ServerGoblin",
    products: [
        .library(
            name: "ServerGoblinCore",
            targets: ["ServerGoblinCore"]
        ),
        .executable(
            name: "servergoblin",
            targets: ["ServerGoblinCLI"]
        ),
    ],
    targets: [
        .target(
            name: "ServerGoblinCore",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .executableTarget(
            name: "ServerGoblinCLI",
            dependencies: ["ServerGoblinCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "ServerGoblinCoreTests",
            dependencies: ["ServerGoblinCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)