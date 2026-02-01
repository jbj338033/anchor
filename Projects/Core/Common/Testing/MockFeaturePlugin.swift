import SwiftUI
import CommonInterface

public struct MockFeaturePlugin: FeaturePlugin {
    public let id: String
    public let name: String
    public let icon: String
    @MainActor public let settingsView: AnyView?
    @MainActor public let menuItems: [AnyView]
    
    @MainActor
    public init(
        id: String = "com.test.mock",
        name: String = "Mock Feature",
        icon: String = "star.fill",
        settingsView: AnyView? = nil,
        menuItems: [AnyView] = []
    ) {
        self.id = id
        self.name = name
        self.icon = icon
        self.settingsView = settingsView
        self.menuItems = menuItems
    }
}
