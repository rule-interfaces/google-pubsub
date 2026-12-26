public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnstructuredInference: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: JSON]?

        public init(parameters: [String: JSON]? = nil) {
            self.parameters = parameters
        }
    }
}
