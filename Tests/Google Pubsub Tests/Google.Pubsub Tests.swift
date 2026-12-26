import Byte
import Google_Pubsub
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Testing

@Suite struct `Google.Pubsub Tests` {}

extension `Google.Pubsub Tests` {
    static func read<Value: JSON.Coded>(_ text: String, as type: Value.Type) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Pubsub.Path {
        Google.Pubsub.Path(
            Google.Pubsub.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the policy that the description gives as its example is read, written and read again`() throws {
        let policy = try Self.read(
            """
            {"bindings": [
              {"role": "roles/resourcemanager.organizationAdmin", "members": ["user:mike@example.com", "group:admins@example.com",
               "domain:google.com", "serviceAccount:my-project-id@appspot.gserviceaccount.com"]},
              {"role": "roles/resourcemanager.organizationViewer", "members": ["user:eve@example.com"],
               "condition": {"title": "expirable access", "description": "Does not grant access after Sep 2020",
                             "expression": "request.time < timestamp('2020-10-01T00:00:00.000Z')"}}],
             "etag": "BwWWja0YfJA=", "version": 3}
            """,
            as: Google.Pubsub.Policy.self
        )
        #expect(policy.version == 3)
        #expect(policy.etag?.bytes.map(\.bitPattern) == [0x07, 0x05, 0x96, 0x8D, 0xAD, 0x18, 0x7C, 0x90])
        #expect(policy.bindings?.last?.condition?.title == "expirable access")
        let again = try Google.Pubsub.Policy.coder.parse(json: try Google.Pubsub.Policy.coder.json(policy))
        #expect(again == policy)
    }

    @Test
    func `a pulled message gives its bytes, its attributes and its time`() async throws {
        let pubsub = Self.answering(
            .ok,
            """
            {"receivedMessages": [{"ackId": "a", "deliveryAttempt": 2, "message": {
              "data": "SGVsbG8=", "attributes": {"kind": "greeting"}, "messageId": "1",
              "publishTime": "2026-12-25T10:30:00.123Z"}}]}
            """
        )
        let reply = try await pubsub.project("p").subscription("s").pull(maxMessages: 1)
        let received = try #require(reply.receivedMessages?.first)
        #expect(received.ackId == "a")
        #expect(received.message?.data == .init(bytes: "Hello".utf8.map(Byte.init(bitPattern:))))
        #expect(received.message?.attributes == ["kind": "greeting"])
        #expect(received.message?.publishTime?.value != nil)
    }

    @Test
    func `an acknowledgement that Google answers with an empty object gives nothing back`() async throws {
        await #expect(throws: Never.self) {
            try await Self.answering(.ok, "{}").project("p").subscription("s").acknowledge(ackIds: ["a"])
        }
    }
}
