import SwiftUI
import CommonInterface
import Common

struct MenuBarView: View {
    @Environment(FeatureRegistry.self) var registry
    
    var body: some View {
        VStack(spacing: 0) {
            if registry.features.isEmpty {
                Text("No features installed")
                    .foregroundStyle(.secondary)
                    .padding()
            } else {
                ForEach(registry.features, id: \.id) { feature in
                    Text(feature.name)
                        .padding(.horizontal)
                }
            }
            
            Divider()
            
            Button("Settings...") {
                openSettings()
            }
            .keyboardShortcut(",", modifiers: .command)
            
            Button("Quit Anchor") {
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q", modifiers: .command)
        }
        .frame(width: 280)
        .padding(.vertical, 8)
    }
    
    private func openSettings() {
        NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
