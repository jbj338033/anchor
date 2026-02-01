import SwiftUI
import CommonInterface
import Common

struct MenuBarContent: View {
    @Environment(FeatureRegistry.self) var registry
    
    var body: some View {
        if registry.features.isEmpty {
            Text("No features installed")
                .foregroundStyle(.secondary)
        } else {
            ForEach(registry.features, id: \.id) { feature in
                ForEach(feature.menuItems.indices, id: \.self) { index in
                    feature.menuItems[index]
                }
            }
        }
        
        Divider()
        
        SettingsLink {
            Text("Settings...")
        }
        .keyboardShortcut(",", modifiers: .command)
        
        Button("Quit Anchor") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }
}
