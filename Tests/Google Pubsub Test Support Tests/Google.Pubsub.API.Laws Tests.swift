import Google_Pubsub
import Google_Pubsub_Test_Support
import Testing

@Suite struct `Google.Pubsub.API.Laws Tests` {}

extension `Google.Pubsub.API.Laws Tests` {
    static let calls: [(call: Google.Pubsub.API.Call, method: HTTP.Method, target: String)] = [
        (
            .projects(.topics(.publish(.init(projectId: "p", topicId: "t", .init(), .init(messages: [.init(data: .init(bytes: [Byte](utf8: "Hello")))]))))),
            .post,
            "/v1/projects/p/topics/t:publish"
        ),
        (.projects(.topics(.get(.init(projectId: "p", topicId: "t", .init())))), .get, "/v1/projects/p/topics/t"),
        (.projects(.topics(.list(.init(projectId: "p", .init(pageSize: 2))))), .get, "/v1/projects/p/topics?pageSize=2"),
        (.projects(.topics(.create(.init(projectId: "p", topicId: "t", .init(), .init())))), .put, "/v1/projects/p/topics/t"),
        (.projects(.subscriptions(.detach(.init(projectId: "p", subscriptionId: "s", .init())))), .post, "/v1/projects/p/subscriptions/s:detach"),
        (
            .projects(.schemas(.getIamPolicy(.init(projectId: "p", schemaId: "s", .init(optionsRequestedPolicyVersion: 3))))),
            .get,
            "/v1/projects/p/schemas/s:getIamPolicy?options.requestedPolicyVersion=3"
        ),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Pubsub.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Pubsub.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Pubsub.API.Laws.reads(call))
    }
}

extension `Google.Pubsub.API.Laws Tests` {
    @Test
    func `a call of each nested interface is read back by its own router`() throws {
        #expect(try Google.Pubsub.API.Projects.Laws.reads(.topics(.get(.init(projectId: "p", topicId: "t", .init())))))
        #expect(try Google.Pubsub.API.Projects.Schemas.Laws.reads(.get(.init(projectId: "p", schemaId: "s", .init()))))
        #expect(try Google.Pubsub.API.Projects.Snapshots.Laws.reads(.getIamPolicy(.init(projectId: "p", snapshotId: "s", .init()))))
        #expect(try Google.Pubsub.API.Projects.Subscriptions.Laws.reads(.get(.init(projectId: "p", subscriptionId: "s", .init()))))
        #expect(try Google.Pubsub.API.Projects.Topics.Laws.reads(.get(.init(projectId: "p", topicId: "t", .init()))))
        #expect(try Google.Pubsub.API.Projects.Topics.Snapshots.Laws.reads(.list(.init(projectId: "p", topicId: "t", .init()))))
        #expect(try Google.Pubsub.API.Projects.Topics.Subscriptions.Laws.reads(.list(.init(projectId: "p", topicId: "t", .init()))))
    }
}
