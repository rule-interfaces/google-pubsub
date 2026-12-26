public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GooglePubsubContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GooglePubsubContracts.API.Projects { get }
        }
    }
}

extension GooglePubsubContracts.API: HTTP.Interface {}
