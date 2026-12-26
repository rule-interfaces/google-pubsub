public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GooglePubsubContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var schemas: GooglePubsubContracts.API.Projects.Schemas { get }
            var snapshots: GooglePubsubContracts.API.Projects.Snapshots { get }
            var subscriptions: GooglePubsubContracts.API.Projects.Subscriptions { get }
            var topics: GooglePubsubContracts.API.Projects.Topics { get }
        }
    }
}

extension GooglePubsubContracts.API.Projects: HTTP.Interface {}
