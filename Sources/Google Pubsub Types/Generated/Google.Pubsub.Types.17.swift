import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushConfig: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]?
        @Named("noWrapper")
        public var noWrapper: Google.Pubsub.NoWrapper?
        @Named("oidcToken")
        public var oidcToken: Google.Pubsub.OidcToken?
        @Named("pubsubWrapper")
        public var pubsubWrapper: JSON?
        @Named("pushEndpoint")
        public var pushEndpoint: String?

        public init(
            attributes: [String: String]? = nil,
            noWrapper: Google.Pubsub.NoWrapper? = nil,
            oidcToken: Google.Pubsub.OidcToken? = nil,
            pubsubWrapper: JSON? = nil,
            pushEndpoint: String? = nil
        ) {
            self.attributes = attributes
            self.noWrapper = noWrapper
            self.oidcToken = oidcToken
            self.pubsubWrapper = pubsubWrapper
            self.pushEndpoint = pushEndpoint
        }
    }
}
