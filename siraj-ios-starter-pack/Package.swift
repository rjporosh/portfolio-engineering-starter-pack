// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SirajCore",
    platforms: [.iOS(.v16)],
    products: [.library(name: "SirajCore", targets: ["SirajCore"])],
    targets: [
        .target(name: "SirajCore"),
        .testTarget(name: "SirajCoreTests", dependencies: ["SirajCore"])
    ]
)
