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
        MenuBarExtra("Anchor", systemImage: "anchor") {
            MenuBarView()
                .environment(registry)
        }
        .menuBarExtraStyle(.window)
        
        Settings {
            SettingsView()
                .environment(registry)
        }
    }
}
