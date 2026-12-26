public import Google_Pubsub

extension Google.Pubsub.API {
    public enum Laws {}
}

extension Google.Pubsub.API.Laws {
    public static func reads(_ call: Google.Pubsub.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Pubsub.API.router)
    }
}
