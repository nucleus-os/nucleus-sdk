// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Bitmeadow", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowMacOS", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowMacOS", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowMacOS", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.2/BitmeadowMacOS.xcframework.zip", checksum: "45f9e867b8c73d7d0c22eeb45dfdbf24c90cadf9e3e9378d46fd15bbe724feee"),
    .target(name: "BitmeadowLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "BitmeadowShaders", targets: ["BitmeadowShaders"]), .library(name: "Bitmeadow", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowDesktop", targets: ["BitmeadowLinux", "BitmeadowLink"]), .library(name: "BitmeadowSessionProtocol", targets: ["BitmeadowLinux", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowLinux", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.2/BitmeadowLinux.xcframework.zip", checksum: "ea93f85ebae2fecdea4182c0311710bc61d9bd6e564a2082de424fbca711d603"),
    .binaryTarget(name: "slangc", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.2/BitmeadowSlang.artifactbundle.zip", checksum: "4f2bd79d0395d9c61cbf7ce8a5e5c51ef44536839ef0310994345497a3a024dd"),
    .target(name: "BitmeadowLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("BitmeadowLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "BitmeadowShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Bitmeadow", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowGPU", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowFoundation", targets: ["BitmeadowWindows", "BitmeadowLink"]), .library(name: "BitmeadowGPUView", targets: ["BitmeadowWindows", "BitmeadowLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "BitmeadowWindows", url: "https://github.com/bitmeadowhq/bitmeadow-sdk/releases/download/0.0.2/BitmeadowWindows.xcframework.zip", checksum: "35b9b5632150f810d0ba442a79ada04bf44b30409e9986a6585ea464d396568d"),
    .target(name: "BitmeadowLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Bitmeadow SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "BitmeadowSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
