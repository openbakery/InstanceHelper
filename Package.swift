// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "InstanceHelper",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(name: "InstanceHelper", targets: ["InstanceHelper"]),
        .library(name: "InstanceHelperSwift", targets: ["InstanceHelperSwift"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "InstanceHelper",
            path: "Source/Main/ObjectiveC",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("./InstanceHelper")
            ]

        ),
        .target(
            name: "InstanceHelperSwift",
            dependencies: ["InstanceHelper"],
            path: "Source/Main/Swift",
        ),
    ]
)
