// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusMacOS", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusMacOS", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.5/NucleusMacOS.xcframework.zip", checksum: "ae74bd9856f9e92ca175d1ec0b50e10bd6f0f7c5da5d30e32ce77fa03750f965"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "NucleusShaders", targets: ["NucleusShaders"]), .library(name: "Nucleus", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusDesktop", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusSessionProtocol", targets: ["NucleusLinux", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusLinux", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.5/NucleusLinux.xcframework.zip", checksum: "0297fa2237a2d76467e8f818be951b5147e0cfc4421a2aec629ae28edc032fb9"),
    .binaryTarget(name: "slangc", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.5/NucleusSlang.artifactbundle.zip", checksum: "ad5e435d6316087d0cd93c29911b05bf24f28140ff0d72bd74cfd4668dd25a62"),
    .target(name: "NucleusLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("NucleusLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "NucleusShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusWindows", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusWindows", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.5/NucleusWindows.xcframework.zip", checksum: "285d804b92026ca69b1bb1151f2ed4ec174b3e1054be4de6420173f65d16bb85"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Nucleus SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "NucleusSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
