#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import OneSignal

    extension OneSignal {
        public static func client(token: OneSignal.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.onesignal.com"))
                .header(IETF.RFC.`9110`.Field(name: OneSignal.Token.field, value: try .init("Key \(token)")))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
