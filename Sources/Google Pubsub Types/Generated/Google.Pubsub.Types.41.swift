import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureEventHubs: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("eventHub")
        public var eventHub: String?
        @Named("gcpServiceAccount")
        public var gcpServiceAccount: String?
        public var namespace: String?
        @Named("resourceGroup")
        public var resourceGroup: String?
        public var state: Google.Pubsub.AzureEventHubs.State?
        @Named("subscriptionId")
        public var subscriptionId: String?
        @Named("tenantId")
        public var tenantId: String?

        public init(
            clientId: String? = nil,
            eventHub: String? = nil,
            gcpServiceAccount: String? = nil,
            namespace: String? = nil,
            resourceGroup: String? = nil,
            state: Google.Pubsub.AzureEventHubs.State? = nil,
            subscriptionId: String? = nil,
            tenantId: String? = nil
        ) {
            self.clientId = clientId
            self.eventHub = eventHub
            self.gcpServiceAccount = gcpServiceAccount
            self.namespace = namespace
            self.resourceGroup = resourceGroup
            self.state = state
            self.subscriptionId = subscriptionId
            self.tenantId = tenantId
        }
    }
}

extension Google.Pubsub.AzureEventHubs.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "EVENT_HUBS_PERMISSION_DENIED": .eventHubsPermissionDenied
            case "PUBLISH_PERMISSION_DENIED": .publishPermissionDenied
            case "NAMESPACE_NOT_FOUND": .namespaceNotFound
            case "EVENT_HUB_NOT_FOUND": .eventHubNotFound
            case "SUBSCRIPTION_NOT_FOUND": .subscriptionNotFound
            case "RESOURCE_GROUP_NOT_FOUND": .resourceGroupNotFound
            case "CONFLICTING_REGION_CONSTRAINTS": .conflictingRegionConstraints
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .eventHubsPermissionDenied: "EVENT_HUBS_PERMISSION_DENIED"
        case .publishPermissionDenied: "PUBLISH_PERMISSION_DENIED"
        case .namespaceNotFound: "NAMESPACE_NOT_FOUND"
        case .eventHubNotFound: "EVENT_HUB_NOT_FOUND"
        case .subscriptionNotFound: "SUBSCRIPTION_NOT_FOUND"
        case .resourceGroupNotFound: "RESOURCE_GROUP_NOT_FOUND"
        case .conflictingRegionConstraints: "CONFLICTING_REGION_CONSTRAINTS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.AzureEventHubs {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case eventHubsPermissionDenied
        case publishPermissionDenied
        case namespaceNotFound
        case eventHubNotFound
        case subscriptionNotFound
        case resourceGroupNotFound
        case conflictingRegionConstraints
        case other(String)
    }
}
