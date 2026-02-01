import Testing
@testable import Common
@testable import CommonTesting

@Test func registryStartsEmpty() {
    let registry = FeatureRegistry()
    #expect(registry.features.isEmpty)
}

@Test @MainActor func canRegisterFeature() {
    let registry = FeatureRegistry()
    let mock = MockFeaturePlugin()
    registry.register(mock)
    #expect(registry.features.count == 1)
}
