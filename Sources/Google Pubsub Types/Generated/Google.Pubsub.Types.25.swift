import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageStoragePolicy: Hashable, Sendable, JSON.Coded {
        @Named("allowedPersistenceRegions")
        public var allowedPersistenceRegions: [String]?
        @Named("enforceInTransit")
        public var enforceInTransit: Bool?

        public init(allowedPersistenceRegions: [String]? = nil, enforceInTransit: Bool? = nil) {
            self.allowedPersistenceRegions = allowedPersistenceRegions
            self.enforceInTransit = enforceInTransit
        }
    }
}
