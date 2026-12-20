#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_9110
    public import WordPress

    extension WordPress {
        public static func client(origin: IETF.RFC.`3986`.URI, over client: HTTP.Client) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
