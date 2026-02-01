import SwiftUI

public protocol FeaturePlugin: Identifiable {
    var id: String { get }
    var name: String { get }
    var icon: String { get }  // SF Symbol name
    @MainActor var settingsView: AnyView? { get }
    @MainActor var menuItems: [AnyView] { get }
}
