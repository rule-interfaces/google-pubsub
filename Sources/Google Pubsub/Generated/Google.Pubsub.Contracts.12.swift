public import Google_Pubsub_Types
public import IETF_RFC_4648
public import JSON

extension Google.Pubsub.Path.Project {
    public struct Schemas: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
    }
}

extension Google.Pubsub.Path.Project {
    public var schemas: Google.Pubsub.Path.Project.Schemas { .init(contract: contract, projectId: projectId) }
}

extension Google.Pubsub.Path.Project.Schemas {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSchemasResponse {
        try await self.contract.projects.schemas.list(projectId: self.projectId, GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, view: view))
    }

    public func create(
        _ query: GooglePubsubContracts.API.Projects.Schemas.Request.CreateQuery,
        _ request: GooglePubsubContracts.API.Projects.Schemas.Request.Create
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.create(projectId: self.projectId, query, request)
    }

    public func validate(schema: Google.Pubsub.Schema) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.schemas.validate(projectId: self.projectId, GooglePubsubContracts.API.Projects.Schemas.Request.Validate(schema: schema))
    }

    public func validateMessage(
        encoding: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding? = nil,
        message: IETF.RFC.`4648`.Base64.Bytes? = nil,
        name: String? = nil,
        schema: Google.Pubsub.Schema? = nil
    ) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.schemas.validateMessage(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage(encoding: encoding, message: message, name: name, schema: schema)
        )
    }
}
