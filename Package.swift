// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "onesignal-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "OneSignal", targets: ["OneSignal"]),
        .library(name: "OneSignal HTTP Client", targets: ["OneSignal HTTP Client"]),
        .library(name: "OneSignal Test Support", targets: ["OneSignal Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "OneSignal HTTP Client: the origin and the key header over http-client"),
        .trait(name: "Generator", description: "OneSignal Generator: writes Sources/OneSignal/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "Macros"]),
        .package(url: "https://github.com/rule-codes/openapi", branch: "main", traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]),
        .package(url: "https://github.com/rule-codes/http-client", branch: "main", traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_3339"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "OneSignal Types",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OneSignal",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "OneSignal Types"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "Coder", package: "coder"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
            ]
        ),
        .target(
            name: "OneSignal HTTP Client",
            dependencies: [
                .target(name: "OneSignal"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "OneSignal Test Support",
            dependencies: [
                .target(name: "OneSignal"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "OneSignal Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "OneSignal Test Support Tests",
            dependencies: [
                .target(name: "OneSignal"),
                .product(name: "Byte", package: "byte"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "OneSignal HTTP Client Tests",
            dependencies: [
                .target(name: "OneSignal"),
                .target(name: "OneSignal HTTP Client"),
                .target(name: "OneSignal Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "OneSignal Tests",
            dependencies: [
                .target(name: "OneSignal")
            ]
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
