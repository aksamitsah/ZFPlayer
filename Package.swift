// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "ZFPlayer",
    platforms: [.iOS(.v9)],
    products: [
        .library(name: "ZFPlayer", targets: ["ZFPlayer", "ZFPlayerAVPlayer", "ZFPlayerControlView"]),
        .library(name: "ZFPlayerCore", targets: ["ZFPlayer"]),
        .library(name: "ZFPlayerAVPlayer", targets: ["ZFPlayerAVPlayer"]),
        .library(name: "ZFPlayerControlView", targets: ["ZFPlayerControlView"])
    ],
    targets: [
        .target(
            name: "ZFPlayer",
            path: "ZFPlayer/Classes/Core",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("SystemConfiguration")
            ]
        ),
        .target(
            name: "ZFPlayerAVPlayer",
            dependencies: ["ZFPlayer"],
            path: "ZFPlayer/Classes/AVPlayer",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("AVFoundation")]
        ),
        .target(
            name: "ZFPlayerControlView",
            dependencies: ["ZFPlayer"],
            path: "ZFPlayer/Classes/ControlView",
            resources: [.copy("ZFPlayer.bundle")],
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("AVKit"),
                .linkedFramework("CoreTelephony")
            ]
        )
    ]
)
