import ProjectDescription

public enum ModuleType {
    case app
    case feature
    case core
}

public extension Project {
    static func module(
        name: String,
        type: ModuleType,
        dependencies: [TargetDependency] = []
    ) -> Project {
        let interfaceTarget = Target.target(
            name: "\(name)Interface",
            destinations: .macOS,
            product: .framework,
            bundleId: "kr.jmo.anchor.\(name.lowercased()).interface",
            deploymentTargets: .macOS("14.0"),
            sources: ["Interface/**"],
            dependencies: []
        )
        
        let sourcesTarget = Target.target(
            name: name,
            destinations: .macOS,
            product: .framework,
            bundleId: "kr.jmo.anchor.\(name.lowercased())",
            deploymentTargets: .macOS("14.0"),
            sources: ["Sources/**"],
            dependencies: [
                .target(name: "\(name)Interface")
            ] + dependencies
        )
        
        let testingTarget = Target.target(
            name: "\(name)Testing",
            destinations: .macOS,
            product: .framework,
            bundleId: "kr.jmo.anchor.\(name.lowercased()).testing",
            deploymentTargets: .macOS("14.0"),
            sources: ["Testing/**"],
            dependencies: [
                .target(name: "\(name)Interface")
            ]
        )
        
        let testsTarget = Target.target(
            name: "\(name)Tests",
            destinations: .macOS,
            product: .unitTests,
            bundleId: "kr.jmo.anchor.\(name.lowercased()).tests",
            deploymentTargets: .macOS("14.0"),
            sources: ["Tests/**"],
            dependencies: [
                .target(name: name),
                .target(name: "\(name)Testing")
            ]
        )
        
        return Project(
            name: name,
            targets: [
                interfaceTarget,
                sourcesTarget,
                testingTarget,
                testsTarget
            ]
        )
    }
}
