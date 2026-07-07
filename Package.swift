// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "InstanceHelper",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(name: "InstanceHelperObjectiveC", targets: ["InstanceHelperObjectiveC"]),
        .library(name: "InstanceHelper", targets: ["InstanceHelper"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "InstanceHelperObjectiveC",
            path: "Source/Main/ObjectiveC",
            publicHeadersPath: "include",
        ),
        .target(
            name: "InstanceHelper",
            dependencies: ["InstanceHelperObjectiveC"],
            path: "Source/Main/Swift",
        ),
    ]
)
