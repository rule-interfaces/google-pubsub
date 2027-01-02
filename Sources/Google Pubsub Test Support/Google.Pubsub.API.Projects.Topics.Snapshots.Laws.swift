public import Google_Pubsub

extension Google.Pubsub.API.Projects.Topics.Snapshots {
    public enum Laws {}
}

extension Google.Pubsub.API.Projects.Topics.Snapshots.Laws {
    public static func reads(_ call: Google.Pubsub.API.Projects.Topics.Snapshots.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Pubsub.API.Projects.Topics.Snapshots.router)
    }
}
