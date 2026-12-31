public import Coder
public import Google_Pubsub_Types
public import IETF_RFC_3339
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
        view: GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSchemasResponse {
        try await self.contract.projects.schemas.list(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, view: view, fields: fields)
        )
    }

    public func create(
        schemaId: String? = nil,
        fields: String? = nil,
        compiledProtoSchema: Google.Pubsub.CompiledProtoSchema? = nil,
        definition: String? = nil,
        name: String? = nil,
        revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionId: String? = nil,
        type: GooglePubsubContracts.API.Projects.Schemas.Request.Create.TypeValue? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.create(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Schemas.Request.CreateQuery(schemaId: schemaId, fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.Create(
                compiledProtoSchema: compiledProtoSchema,
                definition: definition,
                name: name,
                revisionCreateTime: revisionCreateTime,
                revisionId: revisionId,
                type: type
            )
        )
    }

    public func validate(schema: Google.Pubsub.Schema, fields: String? = nil) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.schemas.validate(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Schemas.Request.ValidateQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.Validate(schema: schema)
        )
    }

    public func validateMessage(
        fields: String? = nil,
        encoding: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding? = nil,
        message: IETF.RFC.`4648`.Base64.Bytes? = nil,
        name: String? = nil,
        schema: Google.Pubsub.Schema? = nil
    ) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.schemas.validateMessage(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessageQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage(encoding: encoding, message: message, name: name, schema: schema)
        )
    }
}
