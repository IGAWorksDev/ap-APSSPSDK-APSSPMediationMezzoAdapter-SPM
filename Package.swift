// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "APSSPMediationMezzo",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "APSSPMediationMezzo", targets: ["APSSPMediationMezzo"]),
    ],
    dependencies: [
        .package(url: "https://github.com/IGAWorksDev/ap-APSSPSDK-SPM.git", from: "3.4.0"),
    ],
    targets: [
        .binaryTarget(name: "LibADPlus",
                      path: "xcframework/LibADPlus.xcframework"),
        .binaryTarget(name: "OMSDK_Cjnet",
                      path: "xcframework/OMSDK_Cjnet.xcframework"),
        .target(name: "APSSPMediationMezzo",
                dependencies: [
                    .product(name: "APSSPSDK", package: "ap-APSSPSDK-SPM"),
                    "LibADPlus",
                    "OMSDK_Cjnet",
                ],
                path: "Sources/MediationMezzo"),
    ]
)
