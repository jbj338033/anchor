import SwiftUI
import CommonInterface
import Common
import Settings

@main
struct AnchorApp: App {
    @State private var registry = FeatureRegistry()
    
    init() {
        registry.register(SettingsFeatureImpl())
    }
    
    var body: some Scene {
        MenuBarExtra("Anchor", systemImage: "wrench.and.screwdriver") {
            MenuBarContent()
                .environment(registry)
        }
        .menuBarExtraStyle(.menu)
        
        Settings {
            SettingsView()
                .environment(registry)
        }
    }
}
