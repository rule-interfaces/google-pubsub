import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSchemaRevisionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var schemas: [Google.Pubsub.Schema]?

        public init(nextPageToken: String? = nil, schemas: [Google.Pubsub.Schema]? = nil) {
            self.nextPageToken = nextPageToken
            self.schemas = schemas
        }
    }
}
