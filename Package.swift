// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HoldOnToMyTextsSwift",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "HoldOnToMyTextsSwift", targets: ["HoldOnToMyTextsSwift"])
    ],
    targets: [
        .executableTarget(
            name: "HoldOnToMyTextsSwift",
            path: "Sources"
        )
    ]
)
