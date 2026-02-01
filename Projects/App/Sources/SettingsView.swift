import SwiftUI
import CommonInterface
import Common

struct SettingsView: View {
    @Environment(FeatureRegistry.self) var registry
    @State private var selectedFeature: String?
    
    var body: some View {
        NavigationSplitView {
            List(selection: $selectedFeature) {
                Section("Features") {
                    if registry.features.isEmpty {
                        Text("No features installed")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(registry.features, id: \.id) { feature in
                            Label(feature.name, systemImage: feature.icon)
                                .tag(feature.id)
                        }
                    }
                }
            }
            .listStyle(.sidebar)
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
        } detail: {
            if let id = selectedFeature,
               let feature = registry.features.first(where: { $0.id == id }),
               let view = feature.settingsView {
                view
            } else {
                ContentUnavailableView(
                    "Select a Feature",
                    systemImage: "sidebar.left",
                    description: Text("Choose a feature from the sidebar to view its settings")
                )
            }
        }
        .frame(minWidth: 600, minHeight: 400)
    }
}
