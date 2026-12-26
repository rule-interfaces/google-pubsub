import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIInference: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("unstructuredInference")
        public var unstructuredInference: Google.Pubsub.UnstructuredInference?

        public init(endpoint: String? = nil, serviceAccountEmail: String? = nil, unstructuredInference: Google.Pubsub.UnstructuredInference? = nil) {
            self.endpoint = endpoint
            self.serviceAccountEmail = serviceAccountEmail
            self.unstructuredInference = unstructuredInference
        }
    }
}
