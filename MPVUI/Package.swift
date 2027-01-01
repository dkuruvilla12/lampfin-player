// swift-tools-version: 6.3
// MPVUI 0.11.0 (github.com/LePips/MPVUI), cut down to what Lampfin needs on Apple TV, iPhone and iPad, with a player that has no GPL parts.
// The Swift code is unchanged. ../build.sh makes the player in Libmpv.xcframework.zip.
import PackageDescription

let package = Package(
    name: "MPVUI",
    platforms: [.tvOS(.v18), .iOS(.v18)],
    products: [.library(name: "MPVUI", targets: ["MPVUI"])],
    targets: [
        .binaryTarget(name: "Libmpv", path: "Libmpv.xcframework.zip"),
        .target(name: "CMPV", dependencies: ["Libmpv"], path: "Sources/CMPV", publicHeadersPath: "include"),
        .target(name: "MPVCore", dependencies: ["CMPV"], path: "Sources/MPVCore", resources: [.process("PrivacyInfo.xcprivacy")]),
        .target(
            name: "MPVUI",
            dependencies: ["Libmpv", "MPVCore"],
            path: "Sources",
            exclude: ["MPVCore", "CMPV"],
            sources: ["Engine", "Models", "Player", "Views", "MPVCoreExports.swift"],
            resources: [.process("PrivacyInfo.xcprivacy")],
            linkerSettings: [
                "AVFoundation", "AVKit", "CoreImage", "AudioToolbox", "CoreAudio", "CoreFoundation", "CoreGraphics", "CoreMedia", "CoreText",
                "CoreVideo", "Foundation", "IOSurface", "Metal", "QuartzCore", "Security", "VideoToolbox", "UIKit",
            ].map { .linkedFramework($0) } + ["bz2", "iconv", "expat", "resolv", "xml2", "z", "c++"].map { .linkedLibrary($0) }
        ),
    ],
    swiftLanguageModes: [.v6]
)
