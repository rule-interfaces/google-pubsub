import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageTransform: Hashable, Sendable, JSON.Coded {
        @Named("aiInference")
        public var aiInference: Google.Pubsub.AIInference?
        public var compression: Google.Pubsub.Compression?
        public var disabled: Bool?
        public var enabled: Bool?
        @Named("javascriptUdf")
        public var javascriptUdf: Google.Pubsub.JavaScriptUDF?

        public init(
            aiInference: Google.Pubsub.AIInference? = nil,
            compression: Google.Pubsub.Compression? = nil,
            disabled: Bool? = nil,
            enabled: Bool? = nil,
            javascriptUdf: Google.Pubsub.JavaScriptUDF? = nil
        ) {
            self.aiInference = aiInference
            self.compression = compression
            self.disabled = disabled
            self.enabled = enabled
            self.javascriptUdf = javascriptUdf
        }
    }
}
