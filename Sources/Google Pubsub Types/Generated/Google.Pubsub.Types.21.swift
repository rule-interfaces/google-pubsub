import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTopicSnapshotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var snapshots: [String]?

        public init(nextPageToken: String? = nil, snapshots: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.snapshots = snapshots
        }
    }
}
