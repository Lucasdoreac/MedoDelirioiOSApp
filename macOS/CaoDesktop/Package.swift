// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CaoDesktop",
    platforms: [.macOS(.v14)],
    products: [.executable(name: "CaoDesktop", targets: ["CaoDesktop"])],
    targets: [
        .executableTarget(name: "CaoDesktop"),
        .testTarget(name: "CaoDesktopTests", dependencies: ["CaoDesktop"])
    ]
)
