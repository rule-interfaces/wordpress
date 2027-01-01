// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "wordpress",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "WordPress", targets: ["WordPress"]),
        .library(name: "WordPress HTTP Client", targets: ["WordPress HTTP Client"]),
        .library(name: "WordPress Elementor", targets: ["WordPress Elementor"]),
        .library(name: "WordPress Test Support", targets: ["WordPress Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "WordPress HTTP Client: a site's origin over http-client"),
        .trait(name: "Elementor", description: "WordPress Elementor: the widgets of a page built with Elementor, over whatwg-html"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON", "Either"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_3986", "ISO_8601"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/operation", branch: "main", traits: [.defaults, "Walk"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "WordPress",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON ISO 8601", package: "json"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Operation", package: "operation"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "WordPress HTTP Client",
            dependencies: [
                .target(name: "WordPress"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "WordPress Elementor",
            dependencies: [
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["Elementor"])),
                .target(name: "WordPress"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Elementor"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Elementor"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["Elementor"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Elementor"])),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html", condition: .when(traits: ["Elementor"])),
            ]
        ),
        .target(
            name: "WordPress Test Support",
            dependencies: [
                .target(name: "WordPress")
            ]
        ),
        .testTarget(
            name: "WordPress Tests",
            dependencies: [
                .target(name: "WordPress"),
                .target(name: "WordPress HTTP Client"),
                .target(name: "WordPress Test Support"),
                .product(name: "JSON", package: "json"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Operation", package: "operation"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "WordPress Elementor Tests",
            dependencies: [
                .target(name: "WordPress"),
                .target(name: "WordPress Elementor"),
                .product(name: "JSON", package: "json"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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
