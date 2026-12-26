#if HTTPClient
    public import Google_Pubsub
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Google.Pubsub {
        public static func client(
            access: IETF.RFC.`6750`.Bearer,
            origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: "https://pubsub.googleapis.com"),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(access)
        }
    }
#endif
