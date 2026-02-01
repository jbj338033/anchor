import Foundation
import Observation
import CommonInterface

@Observable
public final class FeatureRegistry {
    public private(set) var features: [any FeaturePlugin] = []
    
    public init() {}
    
    public func register(_ feature: any FeaturePlugin) {
        features.append(feature)
    }
}
