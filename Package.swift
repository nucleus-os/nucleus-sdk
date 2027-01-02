// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Bitmeadow", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowMacOS", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowMacOS", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.1/BitmeadowMacOS.xcframework.zip", checksum: "8aefcb0ee827497ca87a837b2a4132c127a10aa8778d1de4efecc219dd6cdc84"),
    .target(name: "BitmeadowLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "BitmeadowShaders", targets: ["BitmeadowShaders"]), .library(name: "Bitmeadow", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowDesktop", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowSessionProtocol", targets: ["BitmeadowLinux", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowLinux", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.1/BitmeadowLinux.xcframework.zip", checksum: "48ea3b31ad6145803a57d483351effd44492702badb095d38d0b1d1807294b13"),
    .binaryTarget(name: "slangc", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.1/BitmeadowSlang.artifactbundle.zip", checksum: "4f2bd79d0395d9c61cbf7ce8a5e5c51ef44536839ef0310994345497a3a024dd"),
    .target(name: "BitmeadowLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("BitmeadowLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "BitmeadowShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Bitmeadow", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowWindows", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowWindows", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.1/BitmeadowWindows.xcframework.zip", checksum: "83f43ba82277bc17c5858c04db10c78f95341f15b631630a377bb4dbdb6b1e78"),
    .target(name: "BitmeadowLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Bitmeadow SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "BitmeadowSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
