import SwiftUI
import CommonInterface
import SettingsInterface

public struct MockSettingsFeature: SettingsFeatureProtocol {
    public let id: String
    public let name: String
    public let icon: String
    public let settingsView: AnyView?
    public let menuItems: [AnyView]
    
    public init(
        id: String = "kr.jmo.anchor.settings.mock",
        name: String = "Mock Settings",
        icon: String = "gear.circle",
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
