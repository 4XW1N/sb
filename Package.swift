// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SoundButtonApp",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .executable(
            name: "SoundButtonApp",
            targets: ["SoundButtonApp"]
        )
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "SoundButtonApp",
            dependencies: [],
            path: "Sources/SoundButtonApp",
            resources: [.process("Info.plist")]
        )
    ]
)
