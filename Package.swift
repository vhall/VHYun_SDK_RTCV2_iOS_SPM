// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHRTCV2_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "VHRTCV2_SPM",
            targets: ["VHRTCV2","VHWebRTC"]
        ),
        .library(
            name: "VHPublish_DEP",
            targets: ["TencentWrapper"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/Tencent-RTC/Professional_SwiftPM.git",
            exact: "13.7.21978"
        )
    ],
    targets: [
        .binaryTarget(
            name: "VHRTCV2",
            url: "https://github.com/vhall/VHYun_SDK_RTCV2_iOS_SPM/releases/download/3.2.30/VHRTCV2.xcframework.zip",
            checksum: "daef13d09c2129edcbd043672cff4817784a81017caedb89c44f488014ab74c7"
        ),
      .binaryTarget(
            name: "VHWebRTC",
            url: "https://github.com/vhall/VHYun_SDK_RTCV2_iOS_SPM/releases/download/3.2.30/VHWebRTC.xcframework.zip",
            checksum: "094b0ed4a8764a492cfe21dda5409c8908cc193892b865dc60567c003ac620e9"
        ),
        .target(
            name: "TencentWrapper",
            dependencies: [
                .product(
                    name: "Professional_SwiftPM",
                    package: "Professional_SwiftPM"
                )
            ],
            path: "Sources/TencentWrapper"
        )
    ]
)