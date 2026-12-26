#if HTTPClient
    import Byte
    import Google_Pubsub
    import Google_Pubsub_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Pubsub Client Tests` {}

    extension `Google.Pubsub Client Tests` {
        @Test(
            arguments: [
                (origin: nil, address: "https://pubsub.googleapis.com"),
                (origin: "https://pubsub.europe-west4.rep.googleapis.com", address: "https://pubsub.europe-west4.rep.googleapis.com"),
            ] as [(origin: String?, address: String)]
        )
        func `a publish is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"messageIds":["7"]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let origin {
                    try Google.Pubsub.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
                } else {
                    try Google.Pubsub.client(access: access, over: network)
                }

            let reply = try await Google.Pubsub.Path(Google.Pubsub.API(over: client)).project("p").topic("t")
                .publish(messages: [.init(attributes: ["kind": "greeting"], data: .init(bytes: "Hello".utf8.map(Byte.init(bitPattern:))))])

            #expect(reply.messageIds == ["7"])
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/v1/projects/p/topics/t:publish")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"messages":[{"attributes":{"kind":"greeting"},"data":"SGVsbG8="}]}"#
            )
        }
    }
#endif
