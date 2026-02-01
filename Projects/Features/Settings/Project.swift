import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Settings",
    type: .feature,
    dependencies: [
        .project(target: "CommonInterface", path: "../../Core/Common")
    ]
)
