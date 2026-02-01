import SwiftUI
import CommonInterface
import SettingsInterface

public struct SettingsFeatureImpl: SettingsFeatureProtocol {
    public let id = "kr.jmo.anchor.settings"
    public let name = "General"
    public let icon = "gear"
    
    public init() {}
    
    @MainActor
    public var settingsView: AnyView? {
        AnyView(GeneralSettingsView())
    }
    
    @MainActor
    public var menuItems: [AnyView] { [] }
}

struct GeneralSettingsView: View {
    var body: some View {
        Form {
            Text("General settings will appear here")
                .foregroundStyle(.secondary)
        }
        .formStyle(.grouped)
        .padding()
    }
}
