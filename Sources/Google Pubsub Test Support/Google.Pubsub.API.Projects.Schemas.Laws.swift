public import Google_Pubsub

extension Google.Pubsub.API.Projects.Schemas {
    public enum Laws {}
}

extension Google.Pubsub.API.Projects.Schemas.Laws {
    public static func reads(_ call: Google.Pubsub.API.Projects.Schemas.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Pubsub.API.Projects.Schemas.router)
    }
}
