public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormat: Hashable, Sendable, JSON.Coded {
        public var delimiter: String?

        public init(delimiter: String? = nil) {
            self.delimiter = delimiter
        }
    }
}
