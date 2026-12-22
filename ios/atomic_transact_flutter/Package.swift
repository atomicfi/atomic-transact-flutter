// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "atomic_transact_flutter",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "atomic-transact-flutter", targets: ["atomic_transact_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "atomic_transact_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "AtomicTransact",
                "MuppetIOS",
                "Uplink"
            ],
            cSettings: [
                .headerSearchPath("include/atomic_transact_flutter")
            ]
        ),
        .binaryTarget(
            name: "AtomicTransact",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/AtomicTransact.xcframework.zip",
            checksum: "97dc31260c55c590d30208ce305ff51ba238301cd1eb909ebe05e539d40072ca"
        ),
        .binaryTarget(
            name: "MuppetIOS",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/MuppetIOS.xcframework.zip",
            checksum: "30c38a0748de1897096d8ab435b750fac710b2a9f4ced64c2c02198fd7096c59"
        ),
        .binaryTarget(
            name: "Uplink",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/Uplink.xcframework.zip",
            checksum: "15bfc0fdc95a6b7b7eea53fc8dc8704c3c369cc9e4b2f8f870d08640c0a2c246"
        ),
    ]
)
