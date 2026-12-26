import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSnapshotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var snapshots: [Google.Pubsub.Snapshot]?

        public init(nextPageToken: String? = nil, snapshots: [Google.Pubsub.Snapshot]? = nil) {
            self.nextPageToken = nextPageToken
            self.snapshots = snapshots
        }
    }
}
