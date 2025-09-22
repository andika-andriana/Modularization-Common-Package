// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "Common",
  defaultLocalization: "en",
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(
      name: "Common",
      targets: ["Common"]
    )
  ],
  targets: [
    .target(
      name: "Common",
      resources: [
        .process("Resources")
      ]
    ),
    .testTarget(
      name: "CommonTests",
      dependencies: ["Common"]
    )
  ]
)
