public import Google_Pubsub

extension Google.Pubsub.API.Projects.Topics {
    public enum Laws {}
}

extension Google.Pubsub.API.Projects.Topics.Laws {
    public static func reads(_ call: Google.Pubsub.API.Projects.Topics.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Pubsub.API.Projects.Topics.router)
    }
}
