// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "link",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Link", targets: ["Link"]),

        .library(name: "Link Foundation Integration", targets: ["Link Foundation Integration"]),
        .library(name: "Link Test Support", targets: ["Link Test Support"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/indexed",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Link",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Indexed", package: "indexed"),
            ],
            path: "Sources/Link"
        ),

        .target(
            name: "Link Foundation Integration",
            dependencies: [
                .target(name: "Link")
            ],
            path: "Sources/Link Foundation Integration"
        ),
        .target(
            name: "Link Test Support",
            dependencies: [
                .target(name: "Link"),
                .product(name: "Index Test Support", package: "index"),
                .product(name: "Indexed Test Support", package: "indexed"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Link Tests",
            dependencies: [
                .target(name: "Link"),
                .target(name: "Link Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Link Tests"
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
