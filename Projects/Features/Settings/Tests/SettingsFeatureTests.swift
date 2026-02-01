import Testing
@testable import Settings
@testable import SettingsTesting

@Test func settingsFeatureConformsToProtocol() {
    let feature = SettingsFeatureImpl()
    #expect(feature.id == "kr.jmo.anchor.settings")
    #expect(feature.name == "General")
    #expect(feature.icon == "gear")
}

@Test func mockSettingsFeatureWorks() {
    let mock = MockSettingsFeature()
    #expect(mock.id == "kr.jmo.anchor.settings.mock")
    #expect(mock.name == "Mock Settings")
}
