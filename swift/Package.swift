
// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "PurchaseCalculator",
    products: [
        .library(
            name: "PurchaseCalculator",
            targets: ["PurchaseCalculator"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "PurchaseCalculator",
            dependencies: []),
        .testTarget(
            name: "PurchaseCalculatorTests",
            dependencies: ["PurchaseCalculator"]),
    ]
)
