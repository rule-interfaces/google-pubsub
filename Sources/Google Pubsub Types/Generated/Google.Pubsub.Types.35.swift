import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JavaScriptUDF: Hashable, Sendable, JSON.Coded {
        public var code: String?
        @Named("functionName")
        public var functionName: String?

        public init(code: String? = nil, functionName: String? = nil) {
            self.code = code
            self.functionName = functionName
        }
    }
}
