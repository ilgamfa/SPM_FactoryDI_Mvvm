// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Wishlist",
    platforms: [.iOS(.v18)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Wishlist",
            targets: ["Wishlist"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/hmlongco/Factory", from: Version("2.5.3")),
        .package(path: "../../Infrastructure/Navigation")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Wishlist",
            dependencies: [
                .product(name: "FactoryKit", package: "Factory"),
                .product(name: "Navigation", package: "Navigation")
            ]
        )
    ]
)
