// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Spinner",
    products: [
        .library(name: "Spinner", targets: ["Spinner"])
    ],
    dependencies: [
        .package(url: "https://github.com/dominicegginton/Nanoseconds", from: "1.1.3"),
        .package(url: "https://github.com/onevcat/Rainbow", from: "4.2.2"),
        .package(url: "https://github.com/IBM-Swift/BlueSignals.git", from: "2.1.1")
    ],
    targets: [
        .target(name: "Spinner", dependencies: ["Nanoseconds", "Rainbow", .product(name: "Signals", package: "BlueSignals")]),
        .executableTarget(name: "Example", dependencies: ["Spinner"]),
    ]
)
