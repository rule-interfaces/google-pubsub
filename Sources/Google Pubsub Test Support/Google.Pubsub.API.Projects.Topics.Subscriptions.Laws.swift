public import Google_Pubsub

extension Google.Pubsub.API.Projects.Topics.Subscriptions {
    public enum Laws {}
}

extension Google.Pubsub.API.Projects.Topics.Subscriptions.Laws {
    public static func reads(_ call: Google.Pubsub.API.Projects.Topics.Subscriptions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Pubsub.API.Projects.Topics.Subscriptions.router)
    }
}
