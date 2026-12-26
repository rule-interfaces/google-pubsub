import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestionDataSourceSettings: Hashable, Sendable, JSON.Coded {
        @Named("awsKinesis")
        public var awsKinesis: Google.Pubsub.AwsKinesis?
        @Named("awsMsk")
        public var awsMsk: Google.Pubsub.AwsMsk?
        @Named("azureEventHubs")
        public var azureEventHubs: Google.Pubsub.AzureEventHubs?
        @Named("cloudStorage")
        public var cloudStorage: Google.Pubsub.CloudStorage?
        @Named("confluentCloud")
        public var confluentCloud: Google.Pubsub.ConfluentCloud?
        @Named("platformLogsSettings")
        public var platformLogsSettings: Google.Pubsub.PlatformLogsSettings?

        public init(
            awsKinesis: Google.Pubsub.AwsKinesis? = nil,
            awsMsk: Google.Pubsub.AwsMsk? = nil,
            azureEventHubs: Google.Pubsub.AzureEventHubs? = nil,
            cloudStorage: Google.Pubsub.CloudStorage? = nil,
            confluentCloud: Google.Pubsub.ConfluentCloud? = nil,
            platformLogsSettings: Google.Pubsub.PlatformLogsSettings? = nil
        ) {
            self.awsKinesis = awsKinesis
            self.awsMsk = awsMsk
            self.azureEventHubs = azureEventHubs
            self.cloudStorage = cloudStorage
            self.confluentCloud = confluentCloud
            self.platformLogsSettings = platformLogsSettings
        }
    }
}
