import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Anchor",
    targets: [
        .target(
            name: "Anchor",
            destinations: .macOS,
            product: .app,
            bundleId: "kr.jmo.anchor",
            deploymentTargets: .macOS("14.0"),
            infoPlist: .extendingDefault(with: [
                "LSUIElement": true,
                "CFBundleDisplayName": "Anchor"
            ]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "CommonInterface", path: "../Core/Common"),
                .project(target: "Common", path: "../Core/Common"),
                .project(target: "DesignSystemInterface", path: "../Core/DesignSystem"),
                .project(target: "Settings", path: "../Features/Settings")
            ]
        )
    ]
)
