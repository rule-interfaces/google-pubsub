#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Pubsub
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Commit.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Commit.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.List.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Create.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Create.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Get.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Get.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Delete.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Delete.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.DeleteRevision.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.DeleteRevision.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.GetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.GetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.ListRevisions.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.ListRevisions.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Rollback.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Rollback.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.SetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.SetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.TestIamPermissions.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.TestIamPermissions.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.Validate.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.Validate.route) }
            Self.record("GooglePubsubContracts.API.Projects.Schemas.ValidateMessage.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Schemas.ValidateMessage.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.Get.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.Get.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.Create.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.Create.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.Update.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.Update.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.Delete.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.Delete.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.GetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.GetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.List.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.SetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.SetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Snapshots.TestIamPermissions.route", expected: 3) {
                Benchmark.consume(GooglePubsubContracts.API.Projects.Snapshots.TestIamPermissions.route)
            }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Acknowledge.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Acknowledge.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Get.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Get.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Create.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Create.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Update.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Update.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Delete.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Detach.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Detach.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.GetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.GetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.List.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.ModifyAckDeadline.route", expected: 3) {
                Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.ModifyAckDeadline.route)
            }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.ModifyPushConfig.route", expected: 3) {
                Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.ModifyPushConfig.route)
            }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Pull.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Pull.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.Seek.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.Seek.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.SetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.SetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Subscriptions.TestIamPermissions.route", expected: 3) {
                Benchmark.consume(GooglePubsubContracts.API.Projects.Subscriptions.TestIamPermissions.route)
            }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Snapshots.List.route", expected: 4) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Snapshots.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Subscriptions.List.route", expected: 4) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Subscriptions.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Get.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Get.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Create.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Create.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Update.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Update.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Delete.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Delete.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.GetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.GetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.List.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.List.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.Publish.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.Publish.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.SetIamPolicy.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.SetIamPolicy.route) }
            Self.record("GooglePubsubContracts.API.Projects.Topics.TestIamPermissions.route", expected: 3) { Benchmark.consume(GooglePubsubContracts.API.Projects.Topics.TestIamPermissions.route) }
        }
    }
#endif
