// swift-tools-version: 6.4.4
import PackageDescription
#if os(macOS)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusMacOS", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusMacOS", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusMacOS", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.9/NucleusMacOS.xcframework.zip", checksum: "dcd0eaaa0adbe39ad3ce81bb80d3c1903b43437ebdacb69ad96efeb9cdb704d0"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("c++"), .linkedFramework("Metal"), .linkedFramework("Foundation"), .linkedFramework("CoreFoundation"), .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("ApplicationServices"), .linkedFramework("AppKit"), .linkedLibrary("dl"), .linkedFramework("QuartzCore")])
]
#elseif os(Linux)
let sdkProducts: [Product] = [.plugin(name: "NucleusShaders", targets: ["NucleusShaders"]), .library(name: "Nucleus", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusDesktop", targets: ["NucleusLinux", "NucleusLink"]), .library(name: "NucleusSessionProtocol", targets: ["NucleusLinux", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusLinux", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.9/NucleusLinux.xcframework.zip", checksum: "fa5abeea87fe86684378b44a5490d416e514825bde154ffac9a9c7381adb44c8"),
    .binaryTarget(name: "slangc", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.9/NucleusSlang.artifactbundle.zip", checksum: "ad5e435d6316087d0cd93c29911b05bf24f28140ff0d72bd74cfd4668dd25a62"),
    .target(name: "NucleusLink", swiftSettings: [.interoperabilityMode(.Cxx)], linkerSettings: [.linkedLibrary("NucleusLinkage"), .linkedLibrary("stdc++")]),
    .plugin(name: "NucleusShaders", capability: .buildTool(), dependencies: ["slangc"])
]
#elseif os(Windows)
let sdkProducts: [Product] = [.library(name: "Nucleus", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPU", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusFoundation", targets: ["NucleusWindows", "NucleusLink"]), .library(name: "NucleusGPUView", targets: ["NucleusWindows", "NucleusLink"])]
let sdkDependencies: [Package.Dependency] = []
let sdkTargets: [Target] = [
    .binaryTarget(name: "NucleusWindows", url: "https://github.com/nucleus-os/nucleus-sdk/releases/download/0.0.9/NucleusWindows.xcframework.zip", checksum: "d473dcbf90842641de460302189a642fc260e1efa5d0c0be97223d1fac7c5d76"),
    .target(name: "NucleusLink", linkerSettings: [.linkedLibrary("vulkan"), .linkedLibrary("dwrite"), .linkedLibrary("user32"), .linkedLibrary("gdi32"), .linkedLibrary("ole32"), .linkedLibrary("advapi32"), .linkedLibrary("delayimp")])
]
#else
#error("This Nucleus SDK supports macOS and Linux and Windows")
#endif
let package = Package(name: "NucleusSDK", platforms: [.macOS("27")], products: sdkProducts, dependencies: sdkDependencies, targets: sdkTargets, swiftLanguageModes: [.v6], cxxLanguageStandard: .cxx20)
