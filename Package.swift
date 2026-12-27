// swift-tools-version:5.9
// Swift Package for the HiTechCloud Domains & DNS SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudDomain",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudDomain", targets: ["HiTechCloudDomain"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudDomain",
            path: "swift/Sources/HiTechCloudDomain"
        ),
        .testTarget(
            name: "HiTechCloudDomainTests",
            dependencies: ["HiTechCloudDomain"],
            path: "swift/Tests/HiTechCloudDomainTests"
        ),
        .executableTarget(
            name: "HiTechCloudDomainExample",
            dependencies: ["HiTechCloudDomain"],
            path: "swift/Examples/Basic"
        ),
    ]
)
