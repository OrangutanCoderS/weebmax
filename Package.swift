// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WeebMax",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        // Core libraries
        .library(
            name: "WeebMaxCoreModels",
            targets: ["WeebMaxCoreModels"]
        ),
        .library(
            name: "WeebMaxDomain",
            targets: ["WeebMaxDomain"]
        ),
        .library(
            name: "WeebMaxPersistence",
            targets: ["WeebMaxPersistence"]
        ),
        .library(
            name: "WeebMaxSources",
            targets: ["WeebMaxSources"]
        ),
        .library(
            name: "WeebMaxUpdateEngine",
            targets: ["WeebMaxUpdateEngine"]
        ),
        .library(
            name: "WeebMaxUtilities",
            targets: ["WeebMaxUtilities"]
        )
    ],
    dependencies: [
        // Database
        .package(
            url: "https://github.com/groue/GRDB.swift.git",
            from: "6.0.0"
        )
    ],
    targets: [

        // MARK: - Core Models (pure data)
        .target(
            name: "WeebMaxCoreModels",
            path: "Modules/WeebMaxCoreModels"
        ),

        // MARK: - Domain (pure logic)
        .target(
            name: "WeebMaxDomain",
            dependencies: [
                "WeebMaxCoreModels"
            ],
            path: "Modules/WeebMaxDomain"
        ),

        // MARK: - Persistence (SQLite / GRDB)
        .target(
            name: "WeebMaxPersistence",
            dependencies: [
                "WeebMaxCoreModels",
                .product(name: "GRDB", package: "GRDB.swift")
            ],
            path: "Modules/WeebMaxPersistence"
        ),

        // MARK: - Sources (Suwayomi + mocks)
        .target(
            name: "WeebMaxSources",
            dependencies: [
                "WeebMaxCoreModels",
                "WeebMaxDomain"
            ],
            path: "Modules/WeebMaxSources"
        ),

        // MARK: - Update Engine
        .target(
            name: "WeebMaxUpdateEngine",
            dependencies: [
                "WeebMaxDomain",
                "WeebMaxPersistence",
                "WeebMaxSources"
            ],
            path: "Modules/WeebMaxUpdateEngine"
        ),

        // MARK: - Utilities
        .target(
            name: "WeebMaxUtilities",
            path: "Modules/WeebMaxUtilities"
        ),

        // MARK: - Tests
        .testTarget(
            name: "DomainTests",
            dependencies: ["WeebMaxDomain"],
            path: "Tests/DomainTests"
        ),
        .testTarget(
            name: "PersistenceTests",
            dependencies: ["WeebMaxPersistence"],
            path: "Tests/PersistenceTests"
        ),
        .testTarget(
            name: "UpdateEngineTests",
            dependencies: ["WeebMaxUpdateEngine"],
            path: "Tests/UpdateEngineTests"
        )
    ]
)
