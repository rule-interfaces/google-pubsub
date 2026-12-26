import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvroConfig: Hashable, Sendable, JSON.Coded {
        @Named("useTopicSchema")
        public var useTopicSchema: Bool?
        @Named("writeMetadata")
        public var writeMetadata: Bool?

        public init(useTopicSchema: Bool? = nil, writeMetadata: Bool? = nil) {
            self.useTopicSchema = useTopicSchema
            self.writeMetadata = writeMetadata
        }
    }
}
