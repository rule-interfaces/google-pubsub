import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoWrapper: Hashable, Sendable, JSON.Coded {
        @Named("writeMetadata")
        public var writeMetadata: Bool?

        public init(writeMetadata: Bool? = nil) {
            self.writeMetadata = writeMetadata
        }
    }
}
