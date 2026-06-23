// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TokenCostCalc",
    defaultLocalization: "en",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "TokenCostCalc",
            path: "TokenCostCalc",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
