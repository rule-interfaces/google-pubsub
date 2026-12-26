import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcToken: Hashable, Sendable, JSON.Coded {
        public var audience: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?

        public init(audience: String? = nil, serviceAccountEmail: String? = nil) {
            self.audience = audience
            self.serviceAccountEmail = serviceAccountEmail
        }
    }
}
