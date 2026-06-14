// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "HuangdiHealthClock",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "HuangdiHealthClockCore",
            targets: ["HuangdiHealthClockCore"]
        ),
        .executable(
            name: "HuangdiHealthClock",
            targets: ["HuangdiHealthClock"]
        )
    ],
    targets: [
        .target(
            name: "HuangdiHealthClockCore"
        ),
        .executableTarget(
            name: "HuangdiHealthClock",
            dependencies: ["HuangdiHealthClockCore"]
        ),
        .testTarget(
            name: "HuangdiHealthClockCoreTests",
            dependencies: ["HuangdiHealthClockCore"]
        )
    ]
)
