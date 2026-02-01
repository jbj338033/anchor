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
            
            SettingsLink {
                Text("Settings...")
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
}
