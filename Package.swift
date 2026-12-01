// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorInAppReview",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorInAppReview",
            targets: ["CapgoInAppReviewPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoInAppReviewPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoInAppReviewPlugin"),
        .testTarget(
            name: "CapgoInAppReviewPluginTests",
            dependencies: ["CapgoInAppReviewPlugin"],
            path: "ios/Tests/CapgoInAppReviewPluginTests")
    ]
)
