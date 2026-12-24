// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusMacOS", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusMacOS", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.13/NucleusMacOS.xcframework.zip", checksum: "91366b423b35aa77effff35a266faf6561364a30169e5ad486cbe00311412abb"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "NucleusShaders", targets: ["NucleusShaders"]), .library(name: "Nucleus", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusDesktop", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusSessionProtocol", targets: ["NucleusLinux", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusLinux", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.13/NucleusLinux.xcframework.zip", checksum: "6feeb44d707f68795411adc7c9c9b76b21d0b65415c58624c69c1b752041d2a1"),
    .binaryTarget(name: "slangc", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.13/NucleusSlang.artifactbundle.zip", checksum: "ad5e435d6316087d0cd93c29911b05bf24f28140ff0d72bd74cfd4668dd25a62"),
    .target(name: "NucleusLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("NucleusLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "NucleusShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusWindows", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusWindows", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.13/NucleusWindows.xcframework.zip", checksum: "de682c84bbbbf157a44c7e436de031181580628062093272a29ed7547974ee40"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Nucleus SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "NucleusSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
