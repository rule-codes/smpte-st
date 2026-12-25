// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "smpte-st",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "SMPTE ST", targets: ["SMPTE ST"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/smpte-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "SMPTE ST",
            dependencies: [
                .product(name: "SMPTE", package: "smpte-publications")
            ]
        ),
        .testTarget(
            name: "SMPTE ST Tests",
            dependencies: [.target(name: "SMPTE ST")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
