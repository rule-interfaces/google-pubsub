public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Schema: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let schemaId: String
    }
}

extension Google.Pubsub.Path.Project {
    public func schema(_ schemaId: String) -> Google.Pubsub.Path.Project.Schema { .init(contract: contract, projectId: projectId, schemaId: schemaId) }
}

extension Google.Pubsub.Path.Project.Schema {
    public func commit(schema: Google.Pubsub.Schema, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.commit(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.CommitQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.Commit(schema: schema)
        )
    }

    public func get(view: GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.View? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.get(projectId: self.projectId, schemaId: self.schemaId, GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery(view: view, fields: fields))
    }

    public func delete() async throws(Google.Pubsub.Failure) { try await self.contract.projects.schemas.delete(projectId: self.projectId, schemaId: self.schemaId) }

    public func deleteRevision(revisionId: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.deleteRevision(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.DeleteRevisionQuery(revisionId: revisionId, fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.schemas.getIamPolicy(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func listRevisions(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSchemaRevisionsResponse {
        try await self.contract.projects.schemas.listRevisions(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery(pageSize: pageSize, pageToken: pageToken, view: view, fields: fields)
        )
    }

    public func rollback(revisionId: String, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema {
        try await self.contract.projects.schemas.rollback(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.RollbackQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.Rollback(revisionId: revisionId)
        )
    }

    public func setIamPolicy(policy: Google.Pubsub.Policy, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.schemas.setIamPolicy(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicyQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse {
        try await self.contract.projects.schemas.testIamPermissions(
            projectId: self.projectId,
            schemaId: self.schemaId,
            GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissionsQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
