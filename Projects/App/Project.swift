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
            infoPlist: .default,
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "CommonInterface", path: "../Core/Common"),
                .project(target: "Common", path: "../Core/Common"),
                .project(target: "DesignSystemInterface", path: "../Core/DesignSystem")
            ]
        )
    ]
)
