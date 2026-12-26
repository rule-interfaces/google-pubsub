public import Coder
public import Google_Protocol_Buffers
public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Snapshot: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let snapshotId: String
    }
}

extension Google.Pubsub.Path.Project {
    public func snapshot(_ snapshotId: String) -> Google.Pubsub.Path.Project.Snapshot { .init(contract: contract, projectId: projectId, snapshotId: snapshotId) }
}

extension Google.Pubsub.Path.Project.Snapshot {
    public func get() async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot { try await self.contract.projects.snapshots.get(projectId: self.projectId, snapshotId: self.snapshotId) }

    public func create(subscription: String, labels: [String: String]? = nil, tags: [String: String]? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot {
        try await self.contract.projects.snapshots.create(
            projectId: self.projectId,
            snapshotId: self.snapshotId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.Create(subscription: subscription, labels: labels, tags: tags)
        )
    }

    public func update(snapshot: Google.Pubsub.Snapshot, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot {
        try await self.contract.projects.snapshots.update(
            projectId: self.projectId,
            snapshotId: self.snapshotId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.Update(snapshot: snapshot, updateMask: updateMask)
        )
    }

    public func delete() async throws(Google.Pubsub.Failure) { try await self.contract.projects.snapshots.delete(projectId: self.projectId, snapshotId: self.snapshotId) }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.snapshots.getIamPolicy(
            projectId: self.projectId,
            snapshotId: self.snapshotId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.Pubsub.Policy) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.snapshots.setIamPolicy(
            projectId: self.projectId,
            snapshotId: self.snapshotId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse {
        try await self.contract.projects.snapshots.testIamPermissions(
            projectId: self.projectId,
            snapshotId: self.snapshotId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
