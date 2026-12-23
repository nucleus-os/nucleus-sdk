// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusMacOS", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusMacOS", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.7/NucleusMacOS.xcframework.zip", checksum: "96633e47042041f6a2db2a94a7130b5a80bf3245d0658cf3a10940e6723a9041"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "NucleusShaders", targets: ["NucleusShaders"]), .library(name: "Nucleus", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusDesktop", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusSessionProtocol", targets: ["NucleusLinux", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusLinux", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.7/NucleusLinux.xcframework.zip", checksum: "2a21a9e15f6e9535b3e533ab8a6627032087e79f7a145f94feb2cf8987e8f14e"),
    .binaryTarget(name: "slangc", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.7/NucleusSlang.artifactbundle.zip", checksum: "ad5e435d6316087d0cd93c29911b05bf24f28140ff0d72bd74cfd4668dd25a62"),
    .target(name: "NucleusLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("NucleusLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "NucleusShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusWindows", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusWindows", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.7/NucleusWindows.xcframework.zip", checksum: "11fdc52ae78cc3165c1b28d643f9205923c3f283d825384f38b2993a3faa17da"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Nucleus SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "NucleusSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
