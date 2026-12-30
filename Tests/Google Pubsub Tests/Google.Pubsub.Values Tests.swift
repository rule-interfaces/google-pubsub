import Google_Pubsub
import Testing

@Suite struct `Google.Pubsub.Values Tests` {

    @Test(arguments: ["3.5s", "-3.5s", "1.000000001s"])
    func `a duration is made, written and read with the package's one import`(text: String) throws {
        let ttl = Coder.Text<Google.ProtocolBuffers.Duration>(text: text)
        #expect(ttl.value != nil)
        let policy = Google.Pubsub.ExpirationPolicy(ttl: ttl)
        let again = try Google.Pubsub.ExpirationPolicy.coder.parse(json: try Google.Pubsub.ExpirationPolicy.coder.json(policy))
        #expect(again.ttl?.text == text)
        #expect(again.ttl?.value == ttl.value)
    }

    @Test
    func `a duration that does not fit is still read, without a value`() throws {
        let policy = try Google.Pubsub.ExpirationPolicy(jsonString: #"{"ttl": "soon"}"#)
        #expect(policy.ttl?.text == "soon")
        #expect(policy.ttl?.value == nil)
    }

    @Test
    func `a mask of two paths is made and sent`() throws {
        let mask = try #require(Google.ProtocolBuffers.FieldMask(jsonPaths: ["labels", "messageRetentionDuration"]))
        let text = try Coder.Text(mask).text
        #expect(text == "labels,messageRetentionDuration")
        #expect(Coder.Text<Google.ProtocolBuffers.FieldMask>(text: text).value == mask)
        let duration = try #require(Google.ProtocolBuffers.Duration(seconds: 3, nanoseconds: 500_000_000))
        #expect(try Coder.Text(duration).text == "3.500s")
    }
}
